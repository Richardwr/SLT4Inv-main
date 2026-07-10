#!/usr/bin/env python3
"""Draw the AST of a selected function from a Clang JSON AST file."""
from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, Iterable, List, Optional, Tuple

from graph_utils import dot_escape, write_dot_and_render

JSON = Dict[str, Any]


def child_nodes(node: JSON) -> List[JSON]:
    return [c for c in node.get("inner", []) if isinstance(c, dict) and c.get("kind")]


def find_function(root: JSON, function_name: str) -> JSON:
    stack = [root]
    while stack:
        node = stack.pop()
        if node.get("kind") == "FunctionDecl" and node.get("name") == function_name:
            if any(c.get("kind") == "CompoundStmt" for c in child_nodes(node)):
                return node
        stack.extend(reversed(child_nodes(node)))
    raise ValueError(f"AST 中未找到带函数体的函数: {function_name}")


def node_label(node: JSON) -> str:
    kind = node.get("kind", "Unknown")
    extras: List[str] = []
    if kind in {"FunctionDecl", "VarDecl", "ParmVarDecl", "MemberExpr"} and node.get("name"):
        extras.append(str(node["name"]))
    if kind in {"BinaryOperator", "CompoundAssignOperator", "UnaryOperator"} and node.get("opcode"):
        extras.append(str(node["opcode"]))
    if kind in {"IntegerLiteral", "FloatingLiteral", "StringLiteral"} and "value" in node:
        extras.append(str(node["value"]))
    if kind == "DeclRefExpr":
        name = node.get("referencedDecl", {}).get("name") or node.get("name")
        if name:
            extras.append(str(name))
    if kind == "CallExpr":
        extras.append("call")
    ctype = node.get("type", {}).get("qualType")
    if ctype and kind in {"FunctionDecl", "VarDecl", "ParmVarDecl"}:
        extras.append(str(ctype))
    return kind if not extras else f"{kind}\n" + " | ".join(extras)


def ast_to_dot(root: JSON, function_name: str = "main") -> str:
    target = find_function(root, function_name)
    lines = [
        "digraph AST {",
        '  graph [rankdir=TB, bgcolor="white", fontname="Helvetica", nodesep=0.28, ranksep=0.40];',
        '  node [shape=box, style="rounded,filled", fillcolor="#EAF2FF", color="#4E79A7", fontname="Helvetica", fontsize=10];',
        '  edge [color="#6B7280", arrowsize=0.65];',
        f'  label="AST of {dot_escape(function_name)}"; labelloc="t"; fontsize=18;',
    ]
    counter = 0

    def visit(node: JSON, parent: Optional[str] = None) -> None:
        nonlocal counter
        current = f"n{counter}"
        counter += 1
        lines.append(f'  {current} [label="{dot_escape(node_label(node))}"];')
        if parent is not None:
            lines.append(f"  {parent} -> {current};")
        for child in child_nodes(node):
            visit(child, current)

    visit(target)
    lines.append("}")
    return "\n".join(lines) + "\n"


def draw_ast(ast_path: Path, dot_path: Path, image_path: Path, function_name: str = "main") -> Tuple[Path, Path]:
    root = json.loads(ast_path.read_text(encoding="utf-8"))
    return write_dot_and_render(ast_to_dot(root, function_name), dot_path, image_path)


def main() -> int:
    parser = argparse.ArgumentParser(description="将 Clang AST JSON 绘制为 AST 图片")
    parser.add_argument("ast", type=Path, help="输入 AST JSON 文件")
    parser.add_argument("-o", "--output", required=True, type=Path, help="输出 PNG 文件")
    parser.add_argument("--dot", type=Path, default=None, help="输出 DOT 文件，默认与图片同名")
    parser.add_argument("--function", default="main", help="绘制函数，默认 main")
    args = parser.parse_args()
    dot_path = args.dot or args.output.with_suffix(".dot")
    try:
        draw_ast(args.ast, dot_path, args.output, args.function)
    except (OSError, ValueError, json.JSONDecodeError, RuntimeError) as exc:
        print(f"[错误] {exc}", file=sys.stderr)
        return 1
    print(f"AST DOT : {dot_path.resolve()}")
    print(f"AST 图片: {args.output.resolve()}" if args.output.exists() else "AST 图片: 未生成（缺少 Graphviz dot；DOT 文件已保留）")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
