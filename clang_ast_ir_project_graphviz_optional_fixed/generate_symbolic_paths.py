#!/usr/bin/env python3
"""Bounded symbolic execution over the verification-oriented IR.

The module consumes ``*.ir.json`` and optionally ``*.looptree.json``.  It
produces execution paths, a verification-oriented path summary, and a path
exploration graph.  When ``z3-solver`` is installed, infeasible branches are
pruned and assertions are checked with SMT; without Z3 the executor remains a
conservative path enumerator and clearly marks unproved outcomes.
"""
from __future__ import annotations

import argparse
import copy
import json
import re
from dataclasses import dataclass, field
from pathlib import Path
from typing import Any, Dict, Iterable, List, Optional, Sequence, Tuple

from graph_utils import dot_escape, write_dot_and_render
from generate_loop_tree import loop_key

try:  # Optional at import time so the rest of the project remains usable.
    import z3  # type: ignore
except ImportError:  # pragma: no cover - exercised when dependency is absent.
    z3 = None

JSON = Dict[str, Any]
LOOP_KINDS = {"while", "for", "do_while"}


def collect_vars(expr: Optional[JSON]) -> List[str]:
    result: List[str] = []
    if not expr:
        return result
    kind = expr.get("kind")
    if kind == "var":
        result.append(expr.get("name", ""))
    elif kind == "array_access":
        result.extend(collect_vars(expr.get("array")))
        result.extend(collect_vars(expr.get("index")))
    elif kind == "field_access":
        result.extend(collect_vars(expr.get("base")))
    else:
        for key in ("left", "right", "operand", "callee"):
            result.extend(collect_vars(expr.get(key)))
        for arg in expr.get("args", []) or []:
            result.extend(collect_vars(arg))
    return sorted({name for name in result if name})


def c_not(text: str) -> str:
    return f"!({text})"


def constant_eval(op: str, left: str, right: str) -> Optional[str]:
    try:
        lval = int(left)
        rval = int(right)
    except (TypeError, ValueError):
        return None
    if op == "+":
        return str(lval + rval)
    if op == "-":
        return str(lval - rval)
    if op == "*":
        return str(lval * rval)
    if op == "/" and rval != 0:
        return str(lval // rval)
    if op == "%" and rval != 0:
        return str(lval % rval)
    if op in {"<", "<=", ">", ">=", "==", "!="}:
        checks = {
            "<": lval < rval, "<=": lval <= rval, ">": lval > rval,
            ">=": lval >= rval, "==": lval == rval, "!=": lval != rval,
        }
        return "true" if checks[op] else "false"
    return None


def expr_to_text(expr: Optional[JSON], store: Dict[str, str]) -> str:
    if not expr:
        return "true"
    kind = expr.get("kind")
    if kind in {"int_literal", "float_literal", "char_literal"}:
        return str(expr.get("text", expr.get("value", "0")))
    if kind == "var":
        return store.get(expr.get("name", ""), expr.get("name", "?"))
    if kind == "array_access":
        return f"select({expr_to_text(expr.get('array'), store)}, {expr_to_text(expr.get('index'), store)})"
    if kind == "field_access":
        base = expr_to_text(expr.get("base"), store)
        return f"{base}->{expr.get('field', '?')}"
    if kind == "binary":
        op = expr.get("op", "?")
        left = expr_to_text(expr.get("left"), store)
        right = expr_to_text(expr.get("right"), store)
        folded = constant_eval(op, left, right)
        if folded is not None:
            return folded
        if op == "&&":
            if left == "false" or right == "false":
                return "false"
            if left == "true":
                return right
            if right == "true":
                return left
        if op == "||":
            if left == "true" or right == "true":
                return "true"
            if left == "false":
                return right
            if right == "false":
                return left
        return f"({left} {op} {right})"
    if kind == "unary":
        op = expr.get("op", expr.get("opcode", ""))
        value = expr_to_text(expr.get("operand"), store)
        if op == "!" and value in {"true", "false"}:
            return "false" if value == "true" else "true"
        return f"({op}{value})"
    if kind == "call":
        name = expr.get("name") or expr.get("function") or expr.get("text", "call")
        args = ", ".join(expr_to_text(arg, store) for arg in expr.get("args", []))
        return f"{name}({args})"
    return str(expr.get("text", kind or "?"))


class SolverBackend:
    """SMT-backed feasibility checker; degrades explicitly without z3-solver."""

    def __init__(self, variables: Dict[str, JSON]) -> None:
        self.available = z3 is not None
        self.variables = variables
        self.base_env: Dict[str, Any] = {}
        if self.available:
            for name, meta in variables.items():
                sort = meta.get("type", {}).get("smt_sort", "Int")
                if sort.startswith("(Array"):
                    self.base_env[name] = z3.Array(name, z3.IntSort(), z3.IntSort())
                elif sort == "Real":
                    self.base_env[name] = z3.Real(name)
                else:
                    self.base_env[name] = z3.Int(name)

    def initial_store(self) -> Dict[str, Any]:
        return dict(self.base_env) if self.available else {}

    def expr(self, node: Optional[JSON], store: Dict[str, Any]) -> Any:
        if not self.available:
            return None
        if not node:
            return z3.BoolVal(True)
        kind = node.get("kind")
        if kind == "int_literal":
            return z3.IntVal(str(node.get("value", node.get("text", 0))))
        if kind == "float_literal":
            return z3.RealVal(str(node.get("value", node.get("text", 0))))
        if kind == "var":
            return store.get(node.get("name"), self.base_env[node.get("name")])
        if kind == "array_access":
            return z3.Select(self.expr(node.get("array"), store), self.expr(node.get("index"), store))
        if kind == "binary":
            lhs = self.expr(node.get("left"), store)
            rhs = self.expr(node.get("right"), store)
            op = node.get("op")
            return {
                "+": lambda: lhs + rhs, "-": lambda: lhs - rhs, "*": lambda: lhs * rhs,
                "/": lambda: lhs / rhs, "%": lambda: lhs % rhs,
                "<": lambda: lhs < rhs, "<=": lambda: lhs <= rhs,
                ">": lambda: lhs > rhs, ">=": lambda: lhs >= rhs,
                "==": lambda: lhs == rhs, "!=": lambda: lhs != rhs,
                "&&": lambda: z3.And(lhs, rhs), "||": lambda: z3.Or(lhs, rhs),
            }[op]()
        if kind == "unary":
            val = self.expr(node.get("operand"), store)
            op = node.get("op", node.get("opcode"))
            return z3.Not(val) if op == "!" else -val
        # Unhandled calls and fields are represented by fresh uninterpreted integer values.
        return z3.Int(str(node.get("text", kind)).replace(" ", "_"))

    def feasible(self, constraints: Sequence[Any]) -> Tuple[bool, Optional[JSON]]:
        if not self.available:
            return True, None
        solver = z3.Solver()
        solver.add(*[c for c in constraints if c is not None])
        if solver.check() != z3.sat:
            return False, None
        model = solver.model()
        witness: JSON = {}
        for name, symbol in self.base_env.items():
            if not z3.is_array(symbol):
                value = model.eval(symbol, model_completion=True)
                witness[name] = str(value)
        return True, witness

    def assertion_status(self, constraints: Sequence[Any], assertion: Any) -> Tuple[str, Optional[JSON]]:
        if not self.available:
            return "unchecked_without_z3", None
        solver = z3.Solver()
        solver.add(*[c for c in constraints if c is not None])
        solver.add(z3.Not(assertion))
        if solver.check() == z3.sat:
            model = solver.model()
            witness = {name: str(model.eval(sym, model_completion=True))
                       for name, sym in self.base_env.items() if not z3.is_array(sym)}
            return "violation_possible", witness
        return "proved_on_path", None


@dataclass
class SymbolicState:
    store: Dict[str, str]
    solver_store: Dict[str, Any]
    pc_text: List[str] = field(default_factory=list)
    pc_solver: List[Any] = field(default_factory=list)
    trace: List[JSON] = field(default_factory=list)
    loop_iterations: Dict[str, int] = field(default_factory=dict)
    assertions: List[JSON] = field(default_factory=list)
    status: str = "active"
    witness: Optional[JSON] = None

    def fork(self) -> "SymbolicState":
        return copy.deepcopy(self)


class SymbolicExecutor:
    def __init__(self, ir: JSON, looptree: Optional[JSON], max_loop_unroll: int = 3, max_paths: int = 64) -> None:
        self.ir = ir
        self.looptree = looptree or {}
        self.max_loop_unroll = max_loop_unroll
        self.max_paths = max(1, max_paths)
        self.path_limit_hit = False
        self.backend = SolverBackend(ir.get("variables", {}))
        self.paths: List[SymbolicState] = []
        self.loop_ids: Dict[str, str] = {}
        for item in self.looptree.get("loops", []):
            source_loop = item.get("source_loop")
            if source_loop:
                self.loop_ids[loop_key(source_loop)] = item["id"]
        # Loop tree versions without source_loop can still align lexical ids.
        for idx, loop in enumerate(ir.get("loops", [])):
            self.loop_ids.setdefault(loop_key(loop), f"Loop_{idx}")
        self.step_counter = 0

    def _cap_states(self, states: List[SymbolicState]) -> List[SymbolicState]:
        """Limit retained path states to prevent path explosion in multi-loop programs."""
        if len(states) <= self.max_paths:
            return states
        self.path_limit_hit = True
        kept = states[:self.max_paths]
        marker = kept[-1].fork()
        marker.status = "path_limit_incomplete"
        self._new_step(marker, "path_limit", f"path exploration capped at {self.max_paths} retained states")
        kept[-1] = marker
        return kept

    def _new_step(self, state: SymbolicState, kind: str, text: str, **extra: Any) -> None:
        self.step_counter += 1
        step: JSON = {
            "step_id": f"T{self.step_counter}", "kind": kind, "text": text,
            "symbolic_store": dict(state.store), "path_condition": list(state.pc_text),
        }
        step.update(extra)
        state.trace.append(step)

    def _apply_condition(self, state: SymbolicState, expr: JSON, truth: bool, kind: str) -> Optional[SymbolicState]:
        out = state.fork()
        text = expr_to_text(expr, out.store)
        constraint_text = text if truth else c_not(text)
        if text == "true" and not truth or text == "false" and truth:
            return None
        if text not in {"true", "false"}:
            out.pc_text.append(constraint_text)
        solver_expr = self.backend.expr(expr, out.solver_store)
        if self.backend.available:
            out.pc_solver.append(solver_expr if truth else z3.Not(solver_expr))
            feasible, witness = self.backend.feasible(out.pc_solver)
            if not feasible:
                return None
            out.witness = witness
        self._new_step(out, kind, f"{constraint_text}", branch="true" if truth else "false")
        return out

    def _assignment(self, stmt: JSON, state: SymbolicState) -> SymbolicState:
        out = state.fork()
        target = stmt.get("target", {})
        value = stmt.get("value", {})
        rhs_text = expr_to_text(value, out.store)
        rhs_solver = self.backend.expr(value, out.solver_store)
        if target.get("kind") == "var":
            name = target.get("name")
            out.store[name] = rhs_text
            if self.backend.available:
                out.solver_store[name] = rhs_solver
        elif target.get("kind") == "array_access":
            array_node = target.get("array", {})
            array_name = array_node.get("name", expr_to_text(array_node, out.store))
            index_text = expr_to_text(target.get("index"), out.store)
            out.store[array_name] = f"store({out.store.get(array_name, array_name)}, {index_text}, {rhs_text})"
            if self.backend.available:
                arr = self.backend.expr(array_node, out.solver_store)
                index = self.backend.expr(target.get("index"), out.solver_store)
                out.solver_store[array_name] = z3.Store(arr, index, rhs_solver)
        self._new_step(out, "assignment", stmt.get("text", "assignment"))
        return out

    def execute_stmt(self, stmt: Optional[JSON], states: List[SymbolicState]) -> List[SymbolicState]:
        if not stmt:
            return states
        kind = stmt.get("kind")
        if kind == "block":
            current = states
            for child in stmt.get("statements", []):
                current = self._cap_states(self.execute_stmt(child, current))
            return current
        halted = [state for state in states if state.status != "active"]
        active = [state for state in states if state.status == "active"]
        if kind == "declaration":
            return states
        if kind == "assignment":
            return halted + [self._assignment(stmt, state) for state in active]
        if kind == "assume":
            result: List[SymbolicState] = list(halted)
            for state in active:
                constrained = self._apply_condition(state, stmt["condition"], True, "assume")
                if constrained:
                    result.append(constrained)
            return result
        if kind == "assert":
            results: List[SymbolicState] = list(halted)
            for state in active:
                out = state.fork()
                text = expr_to_text(stmt.get("condition"), out.store)
                solver_expr = self.backend.expr(stmt.get("condition"), out.solver_store)
                if text == "true":
                    status, witness = "proved_on_path", None
                elif text == "false":
                    status, witness = "violation_possible", out.witness
                else:
                    status, witness = self.backend.assertion_status(out.pc_solver, solver_expr)
                assertion = {"text": text, "status": status, "counterexample": witness}
                out.assertions.append(assertion)
                self._new_step(out, "assert", f"assert({text})", assertion_status=status)
                results.append(out)
            return results
        if kind == "return":
            for state in active:
                self._new_step(state, "return", "return")
                state.status = "terminated"
            return halted + active
        if kind == "if":
            result: List[SymbolicState] = list(halted)
            for state in active:
                true_state = self._apply_condition(state, stmt["condition"], True, "if_condition")
                if true_state:
                    result.extend(self.execute_stmt(stmt.get("then"), [true_state]))
                false_state = self._apply_condition(state, stmt["condition"], False, "if_condition")
                if false_state:
                    if stmt.get("else"):
                        result.extend(self.execute_stmt(stmt.get("else"), [false_state]))
                    else:
                        result.append(false_state)
            return self._cap_states(result)
        if kind in LOOP_KINDS:
            return self._cap_states(halted + self.execute_loop(stmt, active))
        return states

    def execute_loop(self, loop: JSON, states: List[SymbolicState]) -> List[SymbolicState]:
        loop_id = self.loop_ids.get(loop_key(loop), "Loop_unknown")
        initial_states = self.execute_stmt(loop.get("init"), states) if loop.get("kind") == "for" else states
        if loop.get("kind") == "do_while":
            after_body = self.execute_stmt(loop.get("body"), initial_states)
            return self._loop_guard(loop, loop_id, after_body, first_iteration_done=True)
        return self._loop_guard(loop, loop_id, initial_states, first_iteration_done=False)

    def _loop_guard(self, loop: JSON, loop_id: str, states: List[SymbolicState], first_iteration_done: bool) -> List[SymbolicState]:
        completed: List[SymbolicState] = []
        for state in states:
            iterations = state.loop_iterations.get(loop_id, 1 if first_iteration_done else 0)
            state.loop_iterations[loop_id] = iterations
            exit_state = self._apply_condition(state, loop.get("condition") or {"kind": "int_literal", "value": 1, "text": "1"}, False, "loop_exit")
            if exit_state:
                completed.append(exit_state)
            if iterations >= self.max_loop_unroll:
                enter_state = self._apply_condition(state, loop.get("condition") or {"kind": "int_literal", "value": 1, "text": "1"}, True, "loop_guard")
                if enter_state:
                    enter_state.status = "bounded_incomplete"
                    self._new_step(enter_state, "bound", f"{loop_id} reached unroll bound {self.max_loop_unroll}")
                    completed.append(enter_state)
                continue
            enter_state = self._apply_condition(state, loop.get("condition") or {"kind": "int_literal", "value": 1, "text": "1"}, True, "loop_guard")
            if not enter_state:
                continue
            enter_state.loop_iterations[loop_id] = iterations + 1
            after_body = self.execute_stmt(loop.get("body"), [enter_state])
            if loop.get("kind") == "for":
                after_body = self.execute_stmt(loop.get("increment"), after_body)
            completed.extend(self._loop_guard(loop, loop_id, after_body, first_iteration_done=False))
            completed = self._cap_states(completed)
            if self.path_limit_hit and len(completed) >= self.max_paths:
                return completed
        return self._cap_states(completed)

    def run(self) -> JSON:
        text_store = {name: name for name in self.ir.get("variables", {})}
        initial = SymbolicState(text_store, self.backend.initial_store())
        end_states = self.execute_stmt(self.ir.get("body"), [initial])
        paths: List[JSON] = []
        for idx, state in enumerate(end_states):
            assertion_statuses = [item["status"] for item in state.assertions]
            status = state.status
            if status == "terminated" and "violation_possible" in assertion_statuses:
                status = "assertion_violation"
            elif status == "terminated" and state.assertions and all(s == "proved_on_path" for s in assertion_statuses):
                status = "verified_terminal"
            paths.append({
                "path_id": f"P{idx}", "status": status,
                "path_condition": state.pc_text,
                "path_condition_text": " && ".join(state.pc_text) if state.pc_text else "true",
                "witness_input": state.witness,
                "loop_iterations": state.loop_iterations,
                "final_symbolic_store": state.store,
                "assertions": state.assertions,
                "trace": state.trace,
            })
        return {
            "symbolic_execution_version": "1.0",
            "source_file": self.ir.get("source_file"),
            "function": self.ir.get("function"),
            "solver_backend": "z3" if self.backend.available else "conservative_without_z3",
            "max_loop_unroll": self.max_loop_unroll,
            "max_paths": self.max_paths,
            "path_limit_hit": self.path_limit_hit,
            "paths": paths,
        }


def build_path_summary(paths_json: JSON, ir: JSON, looptree: Optional[JSON]) -> JSON:
    assertions = ir.get("assertions", [])
    seeds: List[str] = []
    for assertion in assertions:
        seeds.extend(collect_vars(assertion.get("condition")))
    paths = paths_json.get("paths", [])
    exits = [p for p in paths if p.get("status") != "bounded_incomplete"]
    bounded = [p for p in paths if p.get("status") == "bounded_incomplete"]
    capped = [p for p in paths if p.get("status") == "path_limit_incomplete"]
    loop_context = []
    for loop in (looptree or {}).get("loops", []):
        loop_context.append({
            "loop_id": loop.get("id"), "loop_type": loop.get("loop_type"),
            "condition": loop.get("Cond_i", {}).get("text"),
            "parent": loop.get("Parent_i"), "children": loop.get("Children_i", []),
        })
    path_summaries = []
    for path in paths:
        path_summaries.append({
            "path_id": path["path_id"], "path_condition": path["path_condition_text"],
            "loop_iterations": path["loop_iterations"], "final_symbolic_store": path["final_symbolic_store"],
            "assertions": path["assertions"], "status": path["status"], "witness_input": path.get("witness_input"),
        })
    return {
        "summary_version": "1.0",
        "source_file": ir.get("source_file"),
        "verification_target": {
            "assertions": [a.get("text") for a in assertions],
            "seed_variables": sorted(set(seeds)),
        },
        "loop_context": loop_context,
        "exploration": {
            "solver_backend": paths_json.get("solver_backend"),
            "max_loop_unroll": paths_json.get("max_loop_unroll"),
            "generated_paths": len(paths), "terminal_paths": len(exits),
            "bounded_incomplete_paths": len(bounded),
            "path_limit_incomplete_paths": len(capped),
            "max_paths": paths_json.get("max_paths"),
            "path_limit_hit": paths_json.get("path_limit_hit", False),
            "coverage_note": ("Path exploration was capped; use loop summaries/invariants for complete reasoning." if capped else ("No bounded-incomplete path remains." if not bounded else "Increase max_loop_unroll or use loop summaries/invariants for complete reasoning.")),
        },
        "path_summaries": path_summaries,
        "invariant_generation_context": {
            "purpose": "Use path constraints, state updates and loop contexts as semantic evidence for candidate invariant generation.",
            "relevant_variables": sorted(set(seeds)),
            "recommended_evidence": ["path_condition", "loop_iterations", "final_symbolic_store", "assertions"],
        },
    }


def path_graph_dot(paths_json: JSON) -> str:
    lines = ["digraph SymbolicPaths {", "  rankdir=LR;", "  graph [label=\"Symbolic Execution Paths\", labelloc=t, fontsize=18];", "  node [shape=box, fontname=\"Arial\", fontsize=10];"]
    lines.append('  START [shape=oval, label="START"];')
    for path in paths_json.get("paths", []):
        prev = "START"
        pid = path["path_id"]
        for index, step in enumerate(path.get("trace", [])):
            node_id = f"{pid}_{index}"
            label = f"{pid}: {step.get('kind')}\\n{step.get('text')}"
            lines.append(f'  "{node_id}" [label="{dot_escape(label)}"];')
            lines.append(f'  "{prev}" -> "{node_id}";')
            prev = node_id
        end_label = f"{pid}\\n{path.get('status')}"
        lines.append(f'  "{pid}_END" [shape=oval, label="{dot_escape(end_label)}"];')
        lines.append(f'  "{prev}" -> "{pid}_END";')
    lines.append("}")
    return "\n".join(lines)


def generate_symbolic_paths(ir_path: Path, looptree_path: Optional[Path], output_json: Path,
                            summary_json: Path, dot_path: Path, image_path: Path,
                            max_loop_unroll: int = 3, max_paths: int = 64) -> Tuple[Path, Path, Path, Path]:
    ir = json.loads(ir_path.read_text(encoding="utf-8"))
    looptree = json.loads(looptree_path.read_text(encoding="utf-8")) if looptree_path and looptree_path.exists() else None
    executor = SymbolicExecutor(ir, looptree, max_loop_unroll=max_loop_unroll, max_paths=max_paths)
    result = executor.run()
    summary = build_path_summary(result, ir, looptree)
    output_json.parent.mkdir(parents=True, exist_ok=True)
    output_json.write_text(json.dumps(result, ensure_ascii=False, indent=2), encoding="utf-8")
    summary_json.write_text(json.dumps(summary, ensure_ascii=False, indent=2), encoding="utf-8")
    write_dot_and_render(path_graph_dot(result), dot_path, image_path)
    return output_json, summary_json, dot_path, image_path


def main() -> int:
    parser = argparse.ArgumentParser(description="根据 IR 与 LoopTree 生成有界符号执行路径及路径摘要")
    parser.add_argument("ir", type=Path, help="程序 IR JSON")
    parser.add_argument("--looptree", type=Path, default=None, help="循环树 JSON")
    parser.add_argument("-o", "--output", type=Path, required=True, help="路径信息 JSON 输出")
    parser.add_argument("--summary", type=Path, required=True, help="路径摘要 JSON 输出")
    parser.add_argument("--dot", type=Path, required=True, help="路径树 DOT 输出")
    parser.add_argument("--image", type=Path, required=True, help="路径树 PNG 输出")
    parser.add_argument("--max-loop-unroll", type=int, default=3, help="每个循环最大展开次数，默认 3")
    parser.add_argument("--max-paths", type=int, default=64, help="最多保留的符号路径状态数，默认 64；防止多循环路径爆炸")
    args = parser.parse_args()
    generate_symbolic_paths(args.ir, args.looptree, args.output, args.summary, args.dot, args.image, args.max_loop_unroll, args.max_paths)
    print(f"符号执行路径: {args.output.resolve()}")
    print(f"路径摘要: {args.summary.resolve()}")
    print(f"路径图: {args.image.resolve()}" if args.image.exists() else "路径图: 未生成（缺少 Graphviz dot；DOT 文件已保留）")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
