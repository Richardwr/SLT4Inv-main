#!/usr/bin/env python3
"""Generate a Clang JSON AST for a C source file.

Usage:
    python generate_ast.py examples/simple_while.c -o output/simple_while.ast.json
    python generate_ast.py input.c -o ast.json -- -Iinclude -DMACRO=1
"""
from __future__ import annotations

import argparse
import json
import shutil
import subprocess
import sys
from pathlib import Path
from typing import Sequence


PROJECT_DIR = Path(__file__).resolve().parent
DEFAULT_STUBS = PROJECT_DIR / "verification_stubs.h"


def generate_ast(
    source: Path,
    output: Path,
    clang: str = "clang",
    language_standard: str = "c11",
    include_stubs: bool = True,
    stubs_header: Path = DEFAULT_STUBS,
    extra_args: Sequence[str] = (),
) -> Path:
    """Invoke Clang and write its JSON AST output to *output*."""
    source = source.resolve()
    output = output.resolve()
    if not source.exists():
        raise FileNotFoundError(f"C 源文件不存在: {source}")
    if shutil.which(clang) is None and not Path(clang).exists():
        raise FileNotFoundError(f"未找到 Clang 可执行文件: {clang}")

    cmd = [clang, "-x", "c", f"-std={language_standard}", "-fsyntax-only"]
    if include_stubs:
        if not stubs_header.exists():
            raise FileNotFoundError(f"验证桩头文件不存在: {stubs_header}")
        cmd += ["-include", str(stubs_header.resolve())]
    cmd += ["-Xclang", "-ast-dump=json", str(source)]
    cmd += list(extra_args)

    completed = subprocess.run(cmd, capture_output=True, text=True, encoding="utf-8")
    if completed.returncode != 0:
        raise RuntimeError(
            "Clang 无法生成 AST。命令如下:\n"
            + " ".join(cmd)
            + "\n\n诊断信息:\n"
            + completed.stderr
        )

    try:
        ast_obj = json.loads(completed.stdout)
    except json.JSONDecodeError as exc:
        raise RuntimeError(f"Clang 输出不是有效 JSON: {exc}\n{completed.stderr}") from exc

    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text(json.dumps(ast_obj, ensure_ascii=False, indent=2), encoding="utf-8")
    if completed.stderr.strip():
        print("Clang 警告信息:\n" + completed.stderr, file=sys.stderr)
    return output


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(description="使用 Clang 为 C 程序生成 JSON AST")
    parser.add_argument("source", type=Path, help="输入 C 文件")
    parser.add_argument("-o", "--output", type=Path, required=True, help="输出 AST JSON 文件")
    parser.add_argument("--clang", default="clang", help="clang 可执行文件路径，默认 clang")
    parser.add_argument("--std", default="c11", help="C 语言标准，默认 c11")
    parser.add_argument("--no-stubs", action="store_true", help="不自动包含 verification_stubs.h")
    parser.add_argument("--stubs", type=Path, default=DEFAULT_STUBS, help="验证函数声明头文件")
    return parser


def main() -> int:
    args, extra = build_parser().parse_known_args()
    extra = extra[1:] if extra and extra[0] == "--" else extra
    try:
        path = generate_ast(
            source=args.source,
            output=args.output,
            clang=args.clang,
            language_standard=args.std,
            include_stubs=not args.no_stubs,
            stubs_header=args.stubs,
            extra_args=extra,
        )
    except (FileNotFoundError, RuntimeError) as exc:
        print(f"[错误] {exc}", file=sys.stderr)
        return 1
    print(f"AST JSON 已生成: {path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
