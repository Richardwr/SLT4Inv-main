#!/usr/bin/env python3
"""Render existing DOT graph files to PNG after Graphviz becomes available."""
from __future__ import annotations

import argparse
import sys
from pathlib import Path
from typing import List

from graph_utils import render_dot_file


def collect_dot_files(target: Path, recursive: bool) -> List[Path]:
    if target.is_file():
        if target.suffix.lower() != ".dot":
            raise ValueError(f"输入文件不是 DOT 文件: {target}")
        return [target]
    if not target.exists():
        raise FileNotFoundError(f"未找到目录或 DOT 文件: {target}")
    pattern = "**/*.dot" if recursive else "*.dot"
    return sorted(target.glob(pattern))


def main() -> int:
    parser = argparse.ArgumentParser(description="将已有 DOT 文件补渲染为 PNG 图片")
    parser.add_argument("target", type=Path, help="DOT 文件或包含 DOT 文件的目录")
    parser.add_argument("-r", "--recursive", action="store_true", help="递归处理所有子目录")
    parser.add_argument("--engine", default="dot", help="Graphviz 渲染命令，默认 dot")
    args = parser.parse_args()

    try:
        dot_files = collect_dot_files(args.target, args.recursive)
        if not dot_files:
            print(f"未发现 DOT 文件: {args.target}")
            return 0
        for dot_path in dot_files:
            image_path = dot_path.with_suffix(".png")
            render_dot_file(dot_path, image_path, engine=args.engine, strict=True)
            print(f"已生成: {image_path}")
    except (OSError, ValueError, RuntimeError) as exc:
        print(f"[错误] {exc}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
