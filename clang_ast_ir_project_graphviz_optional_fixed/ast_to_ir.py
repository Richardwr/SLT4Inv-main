#!/usr/bin/env python3
"""Convert a Clang JSON AST into a verification-oriented intermediate representation (IR).

Supported constructs:
- scalar/array/pointer declarations and initialized declarations
- assignments, compound assignments, ++/--
- assume/assert/__VERIFIER_* calls
- while / for / do-while / if / nested loops
- scalar expressions, array reads, calls, casts and ternary expressions
"""
from __future__ import annotations

import argparse
import json
import re
import sys
from pathlib import Path
from typing import Any, Dict, Iterable, List, Optional, Tuple

JSON = Dict[str, Any]
WRAPPER_KINDS = {
    "ImplicitCastExpr", "ParenExpr", "CStyleCastExpr", "ConstantExpr",
    "ExprWithCleanups", "MaterializeTemporaryExpr", "FullExpr"
}
ASSUME_NAMES = {"assume", "__VERIFIER_assume", "__CPROVER_assume"}
ASSERT_NAMES = {"assert", "__VERIFIER_assert", "__CPROVER_assert"}


def child_nodes(node: JSON, keep_empty: bool = False) -> List[JSON]:
    nodes = [x for x in node.get("inner", []) if isinstance(x, dict)]
    return nodes if keep_empty else [x for x in nodes if x.get("kind")]


def unwrap(node: Optional[JSON]) -> JSON:
    current = node or {}
    while current.get("kind") in WRAPPER_KINDS:
        children = child_nodes(current)
        if not children:
            break
        current = children[0]
    return current


def location(node: JSON) -> Optional[JSON]:
    loc = node.get("loc") or node.get("range", {}).get("begin", {})
    if not loc:
        return None
    answer = {k: loc[k] for k in ("file", "line", "col") if k in loc}
    return answer or None


def map_scalar_sort(ctype: str) -> str:
    lower = ctype.lower()
    if "float" in lower or "double" in lower:
        return "Real"
    if "bool" in lower or "_bool" in lower:
        return "Bool"
    return "Int"


def type_to_ir(qual_type: str) -> JSON:
    cleaned = " ".join(qual_type.split())
    array_match = re.match(r"^(.*?)\s*\[(.*?)\]$", cleaned)
    if array_match:
        element_ctype = array_match.group(1).strip()
        length = array_match.group(2).strip() or None
        return {
            "kind": "array", "ctype": cleaned, "element_ctype": element_ctype,
            "index_sort": "Int", "element_sort": map_scalar_sort(element_ctype),
            "length": length, "smt_sort": f"(Array Int {map_scalar_sort(element_ctype)})"
        }
    if "*" in cleaned:
        target = cleaned.replace("*", "").strip()
        return {
            "kind": "pointer", "ctype": cleaned, "target_ctype": target,
            "index_sort": "Int", "element_sort": map_scalar_sort(target),
            "smt_sort": f"(Array Int {map_scalar_sort(target)})"
        }
    sort = map_scalar_sort(cleaned)
    return {"kind": "scalar", "ctype": cleaned, "smt_sort": sort}


def expr_text(expr: JSON) -> str:
    kind = expr.get("kind")
    if kind == "var":
        return expr["name"]
    if kind in {"int_literal", "real_literal", "bool_literal"}:
        return str(expr["value"])
    if kind == "string_literal":
        return repr(expr["value"])
    if kind == "binary":
        return f"({expr_text(expr['left'])} {expr['op']} {expr_text(expr['right'])})"
    if kind == "unary":
        return f"({expr['op']}{expr_text(expr['operand'])})"
    if kind == "array_access":
        return f"{expr_text(expr['array'])}[{expr_text(expr['index'])}]"
    if kind == "member_access":
        return f"{expr_text(expr['base'])}{expr['op']}{expr['member']}"
    if kind == "call":
        return f"{expr['function']}({', '.join(expr_text(a) for a in expr['args'])})"
    if kind == "conditional":
        return f"({expr_text(expr['condition'])} ? {expr_text(expr['then'])} : {expr_text(expr['else'])})"
    if kind == "unknown_expr":
        return expr.get("clang_kind", "unknown")
    return kind or "unknown"


def declref_name(node: JSON) -> str:
    return node.get("referencedDecl", {}).get("name") or node.get("name", "")


def expression(node: Optional[JSON]) -> JSON:
    node = unwrap(node)
    kind = node.get("kind", "")
    children = child_nodes(node)
    ctype = node.get("type", {}).get("qualType")
    base: JSON
    if kind == "DeclRefExpr":
        base = {"kind": "var", "name": declref_name(node)}
    elif kind == "IntegerLiteral":
        base = {"kind": "int_literal", "value": int(node.get("value", 0))}
    elif kind == "FloatingLiteral":
        base = {"kind": "real_literal", "value": node.get("value", "0.0")}
    elif kind == "CXXBoolLiteralExpr":
        base = {"kind": "bool_literal", "value": bool(node.get("value", False))}
    elif kind == "StringLiteral":
        base = {"kind": "string_literal", "value": node.get("value", "")}
    elif kind in {"BinaryOperator", "CompoundAssignOperator"} and len(children) >= 2:
        base = {"kind": "binary", "op": node.get("opcode", ""),
                "left": expression(children[0]), "right": expression(children[1])}
    elif kind == "UnaryOperator" and children:
        base = {"kind": "unary", "op": node.get("opcode", ""),
                "operand": expression(children[0]), "postfix": bool(node.get("isPostfix", False))}
    elif kind == "ArraySubscriptExpr" and len(children) >= 2:
        base = {"kind": "array_access", "array": expression(children[0]), "index": expression(children[1])}
    elif kind == "MemberExpr" and children:
        base = {"kind": "member_access", "base": expression(children[0]),
                "member": node.get("name", ""), "op": "->" if node.get("isArrow") else "."}
    elif kind == "CallExpr":
        callee = expression(children[0]) if children else {"kind": "var", "name": "unknown_call"}
        fn = callee.get("name") if callee.get("kind") == "var" else expr_text(callee)
        base = {"kind": "call", "function": fn, "args": [expression(x) for x in children[1:]]}
    elif kind == "ConditionalOperator" and len(children) >= 3:
        base = {"kind": "conditional", "condition": expression(children[0]),
                "then": expression(children[1]), "else": expression(children[2])}
    else:
        base = {"kind": "unknown_expr", "clang_kind": kind}
        if children:
            base["children"] = [expression(x) for x in children]
    if ctype:
        base["ctype"] = ctype
    base["text"] = expr_text(base)
    return base


def call_name_and_args(node: JSON) -> Tuple[str, List[JSON]]:
    e = expression(node)
    if e.get("kind") != "call":
        return "", []
    return e.get("function", ""), e.get("args", [])


def canonical_update(target: JSON, op: str, value: Optional[JSON] = None) -> JSON:
    if op == "=":
        result = value or {"kind": "unknown_expr", "clang_kind": "missing_rhs", "text": "missing_rhs"}
    elif op in {"+=", "-=", "*=", "/=", "%="}:
        result = {"kind": "binary", "op": op[0], "left": target, "right": value}
        result["text"] = expr_text(result)
    elif op in {"++", "--"}:
        one = {"kind": "int_literal", "value": 1, "text": "1"}
        result = {"kind": "binary", "op": "+" if op == "++" else "-", "left": target, "right": one}
        result["text"] = expr_text(result)
    else:
        result = value or target
    return result


class IRExtractor:
    def __init__(self, function_name: str = "main") -> None:
        self.function_name = function_name
        self.variables: Dict[str, JSON] = {}
        self.preconditions: List[JSON] = []
        self.assertions: List[JSON] = []
        self.loops: List[JSON] = []

    def find_function(self, root: JSON) -> JSON:
        stack = [root]
        while stack:
            node = stack.pop()
            if node.get("kind") == "FunctionDecl" and node.get("name") == self.function_name:
                if any(c.get("kind") == "CompoundStmt" for c in child_nodes(node)):
                    return node
            stack.extend(reversed(child_nodes(node)))
        raise ValueError(f"AST 中未找到带函数体的函数: {self.function_name}")

    def declare(self, node: JSON) -> JSON:
        name = node.get("name", "")
        type_ir = type_to_ir(node.get("type", {}).get("qualType", "int"))
        decl: JSON = {"name": name, "type": type_ir}
        loc = location(node)
        if loc:
            decl["location"] = loc
        init_children = child_nodes(node)
        if init_children:
            decl["initializer"] = expression(init_children[-1])
        if name:
            self.variables[name] = decl
        return decl

    def statement(self, node: JSON) -> Optional[JSON]:
        kind = node.get("kind", "")
        loc = location(node)
        stmt: Optional[JSON] = None
        children = child_nodes(node)

        if kind == "CompoundStmt":
            body = [x for x in (self.statement(c) for c in children) if x is not None]
            stmt = {"kind": "block", "statements": body}
        elif kind == "DeclStmt":
            decls = [self.declare(c) for c in children if c.get("kind") == "VarDecl"]
            stmt = {"kind": "declaration", "declarations": decls}
        elif kind == "BinaryOperator" and node.get("opcode") == "=":
            target, value = expression(children[0]), expression(children[1])
            stmt = {"kind": "assignment", "target": target, "value": value,
                    "text": f"{expr_text(target)} = {expr_text(value)}"}
        elif kind == "CompoundAssignOperator":
            target, raw_value = expression(children[0]), expression(children[1])
            value = canonical_update(target, node.get("opcode", ""), raw_value)
            stmt = {"kind": "assignment", "target": target, "value": value,
                    "source_operator": node.get("opcode"), "text": f"{expr_text(target)} = {expr_text(value)}"}
        elif kind == "UnaryOperator" and node.get("opcode") in {"++", "--"}:
            target = expression(children[0])
            value = canonical_update(target, node.get("opcode", ""))
            stmt = {"kind": "assignment", "target": target, "value": value,
                    "source_operator": node.get("opcode"), "text": f"{expr_text(target)} = {expr_text(value)}"}
        elif kind == "CallExpr":
            fn, args = call_name_and_args(node)
            if fn in ASSUME_NAMES and args:
                stmt = {"kind": "assume", "condition": args[0], "text": expr_text(args[0])}
                self.preconditions.append(stmt)
            elif fn in ASSERT_NAMES and args:
                stmt = {"kind": "assert", "condition": args[0], "text": expr_text(args[0])}
                self.assertions.append(stmt)
            else:
                call = expression(node)
                stmt = {"kind": "call", "expression": call, "text": expr_text(call)}
        elif kind == "WhileStmt" and len(children) >= 2:
            cond = expression(children[0])
            body = self.statement(children[-1])
            stmt = {"kind": "while", "condition": cond, "condition_text": expr_text(cond), "body": body}
        elif kind == "DoStmt" and len(children) >= 2:
            body = self.statement(children[0])
            cond = expression(children[-1])
            stmt = {"kind": "do_while", "condition": cond,
                    "condition_text": expr_text(cond), "body": body}
        elif kind == "ForStmt":
            raw = child_nodes(node, keep_empty=True)
            # Clang uses slots [init, condition-variable, condition, increment, body].
            # Empty optional slots are emitted as {}. Fall back conservatively if needed.
            if len(raw) >= 5:
                init_node = raw[0] if raw[0].get("kind") else None
                cond_node = raw[2] if raw[2].get("kind") else None
                inc_node = raw[3] if raw[3].get("kind") else None
                body_node = raw[4]
            else:
                body_node = raw[-1] if raw else {}
                executable = [n for n in raw[:-1] if n.get("kind")]
                init_node = executable[0] if len(executable) > 2 else None
                cond_node = executable[-2] if len(executable) >= 2 else None
                inc_node = executable[-1] if executable else None
            init = self.statement(init_node) if init_node else None
            cond = expression(cond_node) if cond_node else None
            inc = self.statement(inc_node) if inc_node else None
            body = self.statement(body_node)
            stmt = {"kind": "for", "init": init, "condition": cond,
                    "condition_text": expr_text(cond) if cond else None,
                    "increment": inc, "body": body}
        elif kind == "IfStmt" and children:
            cond = expression(children[0])
            then_branch = self.statement(children[1]) if len(children) > 1 else None
            else_branch = self.statement(children[2]) if len(children) > 2 else None
            stmt = {"kind": "if", "condition": cond, "condition_text": expr_text(cond),
                    "then": then_branch, "else": else_branch}
        elif kind == "ReturnStmt":
            value = expression(children[0]) if children else None
            stmt = {"kind": "return", "value": value}
        elif kind in {"NullStmt"}:
            return None
        else:
            # Keep unhandled statements visible rather than silently dropping semantics.
            stmt = {"kind": "unhandled", "clang_kind": kind}
            if children:
                stmt["children"] = [self.statement(c) or {"expression": expression(c)} for c in children]
        if stmt is not None and loc:
            stmt["location"] = loc
        return stmt

    def extract(self, root: JSON, source_file: Optional[str] = None) -> JSON:
        fn = self.find_function(root)
        body_node = next(c for c in child_nodes(fn) if c.get("kind") == "CompoundStmt")
        body = self.statement(body_node)
        self.loops = self.collect_loops(body)
        return {
            "ir_version": "1.0",
            "source_file": source_file,
            "function": self.function_name,
            "variables": self.variables,
            "preconditions": self.preconditions,
            "loops": self.loops,
            "assertions": self.assertions,
            "body": body,
        }

    def collect_loops(self, statement: Optional[JSON]) -> List[JSON]:
        """Return loops in lexical preorder while retaining nested structure in body."""
        if not statement:
            return []
        kind = statement.get("kind")
        found: List[JSON] = []
        if kind in {"while", "for", "do_while"}:
            found.append(statement)
            found.extend(self.collect_loops(statement.get("body")))
        elif kind == "block":
            for item in statement.get("statements", []):
                found.extend(self.collect_loops(item))
        elif kind == "if":
            found.extend(self.collect_loops(statement.get("then")))
            found.extend(self.collect_loops(statement.get("else")))
        return found


def convert_ast_to_ir(ast_path: Path, output_path: Path, function_name: str = "main", source_file: Optional[str] = None) -> Path:
    root = json.loads(ast_path.read_text(encoding="utf-8"))
    ir = IRExtractor(function_name).extract(root, source_file=source_file)
    output_path.parent.mkdir(parents=True, exist_ok=True)
    output_path.write_text(json.dumps(ir, ensure_ascii=False, indent=2), encoding="utf-8")
    return output_path


def main() -> int:
    parser = argparse.ArgumentParser(description="将 Clang JSON AST 转换为程序验证 IR")
    parser.add_argument("ast", type=Path, help="输入 AST JSON 文件")
    parser.add_argument("-o", "--output", required=True, type=Path, help="输出 IR JSON 文件")
    parser.add_argument("--function", default="main", help="待抽取函数名，默认 main")
    parser.add_argument("--source", default=None, help="写入 IR 的源文件名称")
    args = parser.parse_args()
    try:
        out = convert_ast_to_ir(args.ast, args.output, args.function, args.source)
    except (OSError, json.JSONDecodeError, ValueError) as exc:
        print(f"[错误] {exc}", file=sys.stderr)
        return 1
    print(f"IR JSON 已生成: {out.resolve()}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
