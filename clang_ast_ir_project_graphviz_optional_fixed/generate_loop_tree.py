#!/usr/bin/env python3
"""Build loop summaries and a loop tree from verification-oriented IR JSON.

The generated LoopTree models while/for/do-while loops, nested loops and
sequential independent loops.  A nested loop is represented in its parent's
body by a summary-transition reference instead of being expanded.
"""
from __future__ import annotations

import argparse
import copy
import json
import sys
from pathlib import Path
from typing import Any, Dict, Iterable, List, Optional, Set, Tuple

from graph_utils import dot_escape, write_dot_and_render

JSON = Dict[str, Any]
LOOP_KINDS = {"while", "for", "do_while"}


def stmt_text(stmt: Optional[JSON]) -> Optional[str]:
    if not stmt:
        return None
    kind = stmt.get("kind")
    if kind == "assignment":
        return stmt.get("text")
    if kind == "declaration":
        pieces = []
        for decl in stmt.get("declarations", []):
            piece = decl.get("name", "?")
            init = decl.get("initializer", {}).get("text")
            if init:
                piece += f" = {init}"
            pieces.append(piece)
        return "; ".join(pieces)
    if kind in {"assume", "assert", "call"}:
        return stmt.get("text")
    if kind == "return":
        value = stmt.get("value") or {}
        return "return" + (f" {value.get('text')}" if value.get("text") else "")
    return stmt.get("text") or kind


def loop_key(loop: JSON) -> str:
    """Create a stable identity for loop objects repeated in ir['loops'] and nested bodies."""
    loc = loop.get("location") or {}
    init = stmt_text(loop.get("init"))
    update = stmt_text(loop.get("increment"))
    key_data = {
        "kind": loop.get("kind"),
        "line": loc.get("line"),
        "col": loc.get("col"),
        "condition": loop.get("condition_text"),
        "init": init,
        "update": update,
    }
    return json.dumps(key_data, ensure_ascii=False, sort_keys=True)


def immediate_nested_loops(stmt: Optional[JSON]) -> List[JSON]:
    """Return loops directly nested inside a body; do not descend through a found loop."""
    if not stmt:
        return []
    kind = stmt.get("kind")
    if kind in LOOP_KINDS:
        return [stmt]
    found: List[JSON] = []
    if kind == "block":
        for child in stmt.get("statements", []):
            found.extend(immediate_nested_loops(child))
    elif kind == "if":
        found.extend(immediate_nested_loops(stmt.get("then")))
        found.extend(immediate_nested_loops(stmt.get("else")))
    return found


def collect_assignments(stmt: Optional[JSON], descend_nested: bool = False) -> List[JSON]:
    if not stmt:
        return []
    kind = stmt.get("kind")
    if kind == "assignment":
        return [stmt]
    if kind in LOOP_KINDS and not descend_nested:
        return []
    result: List[JSON] = []
    if kind == "block":
        for child in stmt.get("statements", []):
            result.extend(collect_assignments(child, descend_nested))
    elif kind == "if":
        result.extend(collect_assignments(stmt.get("then"), descend_nested))
        result.extend(collect_assignments(stmt.get("else"), descend_nested))
    return result


class LoopTreeBuilder:
    def __init__(self, ir: JSON) -> None:
        self.ir = ir
        self.registry: Dict[str, JSON] = {}
        self.loop_ids: Dict[str, str] = {}
        self.nodes: Dict[str, JSON] = {}
        self.edges: List[JSON] = []
        self.child_keys: Set[str] = set()
        self._register_ir_loops()

    def _register_ir_loops(self) -> None:
        for loop in self.ir.get("loops", []):
            if loop.get("kind") in LOOP_KINDS:
                key = loop_key(loop)
                if key not in self.registry:
                    self.registry[key] = loop
                    self.loop_ids[key] = f"Loop_{len(self.loop_ids)}"

    def _role_init(self, loop: JSON) -> JSON:
        init = loop.get("init") if loop.get("kind") == "for" else None
        return {
            "role": "Init_i",
            "statements": [init] if init else [],
            "text": stmt_text(init),
            "source": "for_initializer" if init else "not_explicit"
        }

    def _role_update(self, loop: JSON) -> JSON:
        if loop.get("kind") == "for" and loop.get("increment"):
            update = loop["increment"]
            return {
                "role": "Update_i", "statements": [update],
                "text": stmt_text(update), "source": "for_increment"
            }
        candidates = collect_assignments(loop.get("body"), descend_nested=False)
        return {
            "role": "Update_i", "statements": candidates,
            "text": [stmt_text(x) for x in candidates],
            "source": "candidate_updates_extracted_from_body"
        }

    @staticmethod
    def _role_exit(loop: JSON) -> JSON:
        condition = loop.get("condition")
        cond_text = loop.get("condition_text") or "true"
        return {
            "role": "Exit_i",
            "kind": "negated_condition",
            "condition": condition,
            "text": f"!({cond_text})"
        }

    def _summarized_body(self, stmt: Optional[JSON]) -> Optional[JSON]:
        if not stmt:
            return stmt
        kind = stmt.get("kind")
        if kind in LOOP_KINDS:
            key = loop_key(stmt)
            loop_id = self.loop_ids.get(key, "UnregisteredLoop")
            return {
                "kind": "loop_summary_ref",
                "loop_id": loop_id,
                "summary_relation": f"Summary({loop_id})",
                "semantics": "Pre_inner ; Trans_inner* ; Post_inner"
            }
        result = copy.deepcopy(stmt)
        if kind == "block":
            result["statements"] = [self._summarized_body(x) for x in stmt.get("statements", [])]
        elif kind == "if":
            result["then"] = self._summarized_body(stmt.get("then"))
            result["else"] = self._summarized_body(stmt.get("else"))
        return result

    def _build_node(self, key: str, parent_id: Optional[str], depth: int) -> str:
        loop_id = self.loop_ids[key]
        if loop_id in self.nodes:
            return loop_id
        loop = self.registry[key]
        child_loops = immediate_nested_loops(loop.get("body"))
        child_ids: List[str] = []
        for child in child_loops:
            child_key = loop_key(child)
            if child_key not in self.registry:
                self.registry[child_key] = child
                self.loop_ids[child_key] = f"Loop_{len(self.loop_ids)}"
            self.child_keys.add(child_key)
            child_id = self._build_node(child_key, loop_id, depth + 1)
            child_ids.append(child_id)
            self.edges.append({"parent": loop_id, "child": child_id})

        cond = loop.get("condition")
        cond_text = loop.get("condition_text") or "true"
        exit_role = self._role_exit(loop)
        summarized_body = self._summarized_body(loop.get("body"))
        original_kind = loop.get("kind")
        if original_kind == "for":
            normalized_form = "while"
            normalization_rule = "init; while (cond) { body; update; }"
        elif original_kind == "do_while":
            normalized_form = "body; while"
            normalization_rule = "body; while (cond) { body; }"
        else:
            normalized_form = "while"
            normalization_rule = "identity"
        node = {
            "id": loop_id,
            "loop_type": original_kind,
            "normalized_form": normalized_form,
            "normalization": {
                "original": original_kind,
                "rule": normalization_rule
            },
            "Init_i": self._role_init(loop),
            "Cond_i": {"role": "Cond_i", "expression": cond, "text": cond_text},
            "Body_i": {"role": "Body_i", "statement": summarized_body},
            "Update_i": self._role_update(loop),
            "Exit_i": exit_role,
            "Parent_i": parent_id,
            "Children_i": child_ids,
            "nesting_depth": depth,
            "location": loop.get("location"),
            "summary_transition": {
                "name": f"Summary({loop_id})",
                "Pre_inner": {
                    "entry_context": f"inside {parent_id}" if parent_id else "function context",
                    "loop_condition": cond_text
                },
                "Trans_inner_star": {
                    "kind": "iterated_abstract_transition",
                    "body": summarized_body,
                    "uses_child_summaries": [f"Summary({x})" for x in child_ids],
                    "description": "由循环不变式或保守抽象近似求得的多步转移关系"
                },
                "Post_inner": {"exit_condition": exit_role}
            }
        }
        self.nodes[loop_id] = node
        return loop_id

    def build(self) -> JSON:
        # Parent-child edges are inferred from nested loop occurrences inside each registered loop body.
        for key, loop in list(self.registry.items()):
            for child in immediate_nested_loops(loop.get("body")):
                child_key = loop_key(child)
                self.child_keys.add(child_key)
        root_keys = [key for key in self.registry if key not in self.child_keys]
        roots = [self._build_node(key, None, 0) for key in root_keys]
        # Defensive completion for malformed IR whose nested occurrence was not reachable from roots.
        for key in list(self.registry):
            loop_id = self.loop_ids[key]
            if loop_id not in self.nodes:
                roots.append(self._build_node(key, None, 0))
        ordered_nodes = sorted(self.nodes.values(), key=lambda x: int(x["id"].split("_")[1]))
        return {
            "loop_tree_version": "1.0",
            "source_file": self.ir.get("source_file"),
            "function": self.ir.get("function"),
            "model": "LoopTree(P) = (Loops, Parent-Child Edges)",
            "loop_count": len(ordered_nodes),
            "roots": roots,
            "parent_child_edges": self.edges,
            "loops": ordered_nodes
        }


def loop_tree_to_dot(tree: JSON) -> str:
    lines = [
        "digraph LoopTree {",
        '  graph [rankdir=TB, bgcolor="white", fontname="Helvetica", nodesep=0.45, ranksep=0.55];',
        '  node [shape=box, style="rounded,filled", fillcolor="#E8F1FB", color="#356A9A", fontname="Helvetica", fontsize=10];',
        '  edge [color="#475569", arrowsize=0.75, fontname="Helvetica", fontsize=9];',
        f'  label="Loop Tree of {dot_escape(tree.get("function", "main"))}"; labelloc="t"; fontsize=18;',
        '  ROOT [label="LoopTree(P)", shape=oval, fillcolor="#D9EAF7", color="#2F5D87"];'
    ]
    for loop in tree.get("loops", []):
        cond = loop.get("Cond_i", {}).get("text", "")
        init = loop.get("Init_i", {}).get("text") or "-"
        update = loop.get("Update_i", {}).get("text") or "-"
        if isinstance(update, list):
            update = "; ".join(x for x in update if x) or "-"
        label = (f"{loop['id']} [{loop.get('loop_type')}]\n"
                 f"Init: {init}\nCond: {cond}\nUpdate: {update}\n"
                 f"Exit: {loop.get('Exit_i', {}).get('text', '')}")
        attrs = 'fillcolor="#FFF2CC", color="#B8860B"' if loop.get("Children_i") else 'fillcolor="#E8F1FB", color="#356A9A"'
        lines.append(f'  {loop["id"]} [label="{dot_escape(label)}", {attrs}];')
    for root in tree.get("roots", []):
        lines.append(f'  ROOT -> {root} [label="root"];')
    for edge in tree.get("parent_child_edges", []):
        lines.append(f'  {edge["parent"]} -> {edge["child"]} [label="contains"];')
    lines.append("}")
    return "\n".join(lines) + "\n"


def generate_loop_tree(ir_path: Path, json_path: Path, dot_path: Path, image_path: Path) -> Tuple[Path, Path, Path]:
    ir = json.loads(ir_path.read_text(encoding="utf-8"))
    tree = LoopTreeBuilder(ir).build()
    json_path.parent.mkdir(parents=True, exist_ok=True)
    json_path.write_text(json.dumps(tree, ensure_ascii=False, indent=2), encoding="utf-8")
    write_dot_and_render(loop_tree_to_dot(tree), dot_path, image_path)
    return json_path, dot_path, image_path


def main() -> int:
    parser = argparse.ArgumentParser(description="由 IR JSON 构造循环摘要与循环树")
    parser.add_argument("ir", type=Path, help="输入 IR JSON 文件")
    parser.add_argument("-o", "--output", required=True, type=Path, help="输出 LoopTree JSON 文件")
    parser.add_argument("--dot", type=Path, default=None, help="输出 DOT 文件")
    parser.add_argument("--image", type=Path, default=None, help="输出 PNG 文件")
    args = parser.parse_args()
    dot_path = args.dot or args.output.with_suffix(".dot")
    image_path = args.image or args.output.with_suffix(".png")
    try:
        generate_loop_tree(args.ir, args.output, dot_path, image_path)
    except (OSError, json.JSONDecodeError, RuntimeError) as exc:
        print(f"[错误] {exc}", file=sys.stderr)
        return 1
    print(f"LoopTree JSON: {args.output.resolve()}")
    print(f"LoopTree DOT : {dot_path.resolve()}")
    print(f"LoopTree 图片: {image_path.resolve()}" if image_path.exists() else "LoopTree 图片: 未生成（缺少 Graphviz dot；DOT 文件已保留）")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
