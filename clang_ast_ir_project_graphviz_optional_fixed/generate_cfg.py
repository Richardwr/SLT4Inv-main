#!/usr/bin/env python3
"""Build and draw a control-flow graph (CFG) from verification-oriented IR JSON."""
from __future__ import annotations

import argparse
import json
import sys
from dataclasses import dataclass
from pathlib import Path
from typing import Any, Dict, List, Optional, Tuple

from graph_utils import dot_escape, write_dot_and_render

JSON = Dict[str, Any]
Tail = Tuple[str, Optional[str]]


@dataclass
class Fragment:
    entry: Optional[str]
    tails: List[Tail]


class CFGBuilder:
    def __init__(self, function_name: str) -> None:
        self.function_name = function_name
        self.nodes: List[JSON] = []
        self.edges: List[JSON] = []
        self.counter = 0
        self.entry = self.add_node("ENTRY", "entry")
        self.exit = self.add_node("EXIT", "exit")

    def add_node(self, label: str, kind: str) -> str:
        node_id = f"N{self.counter}"
        self.counter += 1
        self.nodes.append({"id": node_id, "kind": kind, "label": label})
        return node_id

    def add_edge(self, source: str, target: str, label: Optional[str] = None) -> None:
        edge: JSON = {"source": source, "target": target}
        if label:
            edge["label"] = label
        self.edges.append(edge)

    def connect_tails(self, tails: List[Tail], target: str) -> None:
        for source, label in tails:
            self.add_edge(source, target, label)

    @staticmethod
    def statement_label(stmt: JSON) -> str:
        kind = stmt.get("kind", "unknown")
        if kind == "declaration":
            parts = []
            for decl in stmt.get("declarations", []):
                name = decl.get("name", "?")
                ctype = decl.get("type", {}).get("ctype", "")
                init = decl.get("initializer", {}).get("text")
                parts.append(f"{ctype} {name}" + (f" = {init}" if init else ""))
            return "decl: " + "; ".join(parts)
        if kind == "assignment":
            return stmt.get("text", "assignment")
        if kind == "assume":
            return f"assume({stmt.get('text', '')})"
        if kind == "assert":
            return f"assert({stmt.get('text', '')})"
        if kind == "call":
            return stmt.get("text", "call")
        if kind == "return":
            value = stmt.get("value") or {}
            return "return" + (f" {value.get('text')}" if value.get("text") else "")
        return kind

    def build_stmt(self, stmt: Optional[JSON]) -> Fragment:
        if not stmt:
            return Fragment(None, [])
        kind = stmt.get("kind")
        if kind == "block":
            return self.build_sequence(stmt.get("statements", []))
        if kind in {"declaration", "assignment", "assume", "assert", "call", "unhandled"}:
            node = self.add_node(self.statement_label(stmt), kind)
            return Fragment(node, [(node, None)])
        if kind == "return":
            node = self.add_node(self.statement_label(stmt), "return")
            self.add_edge(node, self.exit)
            return Fragment(node, [])
        if kind == "if":
            cond = self.add_node(f"if {stmt.get('condition_text', '')}", "condition")
            then_frag = self.build_stmt(stmt.get("then"))
            else_frag = self.build_stmt(stmt.get("else"))
            tails: List[Tail] = []
            if then_frag.entry:
                self.add_edge(cond, then_frag.entry, "true")
                tails.extend(then_frag.tails)
            else:
                tails.append((cond, "true"))
            if else_frag.entry:
                self.add_edge(cond, else_frag.entry, "false")
                tails.extend(else_frag.tails)
            else:
                tails.append((cond, "false"))
            return Fragment(cond, tails)
        if kind == "while":
            cond = self.add_node(f"while {stmt.get('condition_text', '')}", "condition")
            body = self.build_stmt(stmt.get("body"))
            if body.entry:
                self.add_edge(cond, body.entry, "true")
                self.connect_tails(body.tails, cond)
            else:
                self.add_edge(cond, cond, "true")
            return Fragment(cond, [(cond, "false")])
        if kind == "do_while":
            body = self.build_stmt(stmt.get("body"))
            cond = self.add_node(f"do-while {stmt.get('condition_text', '')}", "condition")
            if body.entry:
                self.connect_tails(body.tails, cond)
                self.add_edge(cond, body.entry, "true")
                entry = body.entry
            else:
                self.add_edge(cond, cond, "true")
                entry = cond
            return Fragment(entry, [(cond, "false")])
        if kind == "for":
            init = self.build_stmt(stmt.get("init"))
            cond_text = stmt.get("condition_text") or "true"
            cond = self.add_node(f"for-cond {cond_text}", "condition")
            if init.entry:
                self.connect_tails(init.tails, cond)
                entry = init.entry
            else:
                entry = cond
            body = self.build_stmt(stmt.get("body"))
            inc = self.build_stmt(stmt.get("increment"))
            loop_start = body.entry or inc.entry or cond
            self.add_edge(cond, loop_start, "true")
            if body.entry and inc.entry:
                self.connect_tails(body.tails, inc.entry)
                self.connect_tails(inc.tails, cond)
            elif body.entry:
                self.connect_tails(body.tails, cond)
            elif inc.entry:
                self.connect_tails(inc.tails, cond)
            return Fragment(entry, [(cond, "false")])
        node = self.add_node(self.statement_label(stmt), kind or "unknown")
        return Fragment(node, [(node, None)])

    def build_sequence(self, statements: List[JSON]) -> Fragment:
        entry: Optional[str] = None
        tails: List[Tail] = []
        for stmt in statements:
            frag = self.build_stmt(stmt)
            if not frag.entry:
                continue
            if entry is None:
                entry = frag.entry
            if tails:
                self.connect_tails(tails, frag.entry)
            tails = frag.tails
        return Fragment(entry, tails)

    def build(self, ir: JSON) -> JSON:
        fragment = self.build_stmt(ir.get("body"))
        if fragment.entry:
            self.add_edge(self.entry, fragment.entry)
            self.connect_tails(fragment.tails, self.exit)
        else:
            self.add_edge(self.entry, self.exit)
        return {
            "cfg_version": "1.0",
            "source_file": ir.get("source_file"),
            "function": self.function_name,
            "entry": self.entry,
            "exit": self.exit,
            "nodes": self.nodes,
            "edges": self.edges,
        }


def cfg_to_dot(cfg: JSON) -> str:
    lines = [
        "digraph CFG {",
        '  graph [rankdir=TB, bgcolor="white", fontname="Helvetica", nodesep=0.35, ranksep=0.48];',
        '  node [shape=box, style="rounded,filled", fillcolor="#E9F5E9", color="#3A7D44", fontname="Helvetica", fontsize=10];',
        '  edge [color="#4B5563", arrowsize=0.70, fontname="Helvetica", fontsize=9];',
        f'  label="CFG of {dot_escape(cfg.get("function", "main"))}"; labelloc="t"; fontsize=18;',
    ]
    for node in cfg.get("nodes", []):
        attrs = []
        if node.get("kind") in {"entry", "exit"}:
            attrs = ['shape=oval', 'fillcolor="#D9EAF7"', 'color="#2F5D87"']
        elif node.get("kind") == "condition":
            attrs = ['shape=diamond', 'fillcolor="#FFF2CC"', 'color="#B8860B"']
        elif node.get("kind") == "assert":
            attrs = ['fillcolor="#FCE4EC"', 'color="#AD1457"']
        attr_text = (", " + ", ".join(attrs)) if attrs else ""
        lines.append(f'  {node["id"]} [label="{dot_escape(node["label"])}"{attr_text}];')
    for edge in cfg.get("edges", []):
        label = edge.get("label")
        suffix = f' [label="{dot_escape(label)}"]' if label else ""
        lines.append(f'  {edge["source"]} -> {edge["target"]}{suffix};')
    lines.append("}")
    return "\n".join(lines) + "\n"


def generate_cfg(ir_path: Path, json_path: Path, dot_path: Path, image_path: Path) -> Tuple[Path, Path, Path]:
    ir = json.loads(ir_path.read_text(encoding="utf-8"))
    cfg = CFGBuilder(ir.get("function", "main")).build(ir)
    json_path.parent.mkdir(parents=True, exist_ok=True)
    json_path.write_text(json.dumps(cfg, ensure_ascii=False, indent=2), encoding="utf-8")
    write_dot_and_render(cfg_to_dot(cfg), dot_path, image_path)
    return json_path, dot_path, image_path


def main() -> int:
    parser = argparse.ArgumentParser(description="由 IR JSON 生成并绘制控制流图 CFG")
    parser.add_argument("ir", type=Path, help="输入 IR JSON 文件")
    parser.add_argument("-o", "--output", required=True, type=Path, help="输出 CFG JSON 文件")
    parser.add_argument("--dot", type=Path, default=None, help="输出 DOT 文件")
    parser.add_argument("--image", type=Path, default=None, help="输出 PNG 文件")
    args = parser.parse_args()
    dot_path = args.dot or args.output.with_suffix(".dot")
    image_path = args.image or args.output.with_suffix(".png")
    try:
        generate_cfg(args.ir, args.output, dot_path, image_path)
    except (OSError, json.JSONDecodeError, RuntimeError) as exc:
        print(f"[错误] {exc}", file=sys.stderr)
        return 1
    print(f"CFG JSON: {args.output.resolve()}")
    print(f"CFG DOT : {dot_path.resolve()}")
    print(f"CFG 图片: {image_path.resolve()}" if image_path.exists() else "CFG 图片: 未生成（缺少 Graphviz dot；DOT 文件已保留）")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
