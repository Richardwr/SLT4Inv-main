#!/usr/bin/env python3
"""One-command C -> Clang AST JSON -> IR JSON -> AST/CFG diagrams pipeline."""
from __future__ import annotations

import argparse
import sys
from pathlib import Path

from ast_to_ir import convert_ast_to_ir
from generate_ast import DEFAULT_STUBS, generate_ast
from generate_cfg import generate_cfg
from generate_loop_tree import generate_loop_tree
from generate_symbolic_paths import generate_symbolic_paths
from visualize_ast import draw_ast


def display_file(label: str, path: Path) -> None:
    """Print generated artifact status without claiming missing optional PNG files exist."""
    if path.exists():
        print(f"{label}: {path.resolve()}")
    elif path.suffix.lower() == ".png":
        print(f"{label}: 未生成（缺少 Graphviz dot；DOT 文件已保留，可后续补渲染）")
    else:
        print(f"{label}: 未生成")


def main() -> int:
    parser = argparse.ArgumentParser(description="生成 C 程序 AST、IR、CFG、LoopTree 以及对应可视化图")
    parser.add_argument("source", type=Path, help="C 源程序")
    parser.add_argument("-d", "--output-dir", type=Path, default=Path("output"), help="根输出目录")
    parser.add_argument("--function", default="main", help="提取并绘制的函数，默认 main")
    parser.add_argument("--clang", default="clang", help="clang 程序路径")
    parser.add_argument("--std", default="c11", help="C 标准，默认 c11")
    parser.add_argument("--no-stubs", action="store_true", help="不加载验证程序桩声明")
    parser.add_argument("--stubs", type=Path, default=DEFAULT_STUBS, help="验证程序桩声明文件")
    parser.add_argument("--max-loop-unroll", type=int, default=3, help="符号执行时每个循环最大展开次数，默认 3")
    parser.add_argument("--max-paths", type=int, default=64, help="符号执行最多保留的路径状态数，默认 64")
    args, extra = parser.parse_known_args()
    extra = extra[1:] if extra and extra[0] == "--" else extra

    stem = args.source.stem
    result_dir = args.output_dir / stem
    ast_path = result_dir / f"{stem}.ast.json"
    ir_path = result_dir / f"{stem}.ir.json"
    ast_dot_path = result_dir / f"{stem}.ast.dot"
    ast_image_path = result_dir / f"{stem}.ast.png"
    cfg_json_path = result_dir / f"{stem}.cfg.json"
    cfg_dot_path = result_dir / f"{stem}.cfg.dot"
    cfg_image_path = result_dir / f"{stem}.cfg.png"
    looptree_json_path = result_dir / f"{stem}.looptree.json"
    looptree_dot_path = result_dir / f"{stem}.looptree.dot"
    looptree_image_path = result_dir / f"{stem}.looptree.png"
    symbolic_paths_json_path = result_dir / f"{stem}.symbolic_paths.json"
    path_summary_json_path = result_dir / f"{stem}.path_summary.json"
    symbolic_paths_dot_path = result_dir / f"{stem}.symbolic_paths.dot"
    symbolic_paths_image_path = result_dir / f"{stem}.symbolic_paths.png"

    try:
        generate_ast(args.source, ast_path, args.clang, args.std,
                     not args.no_stubs, args.stubs, extra)
        convert_ast_to_ir(ast_path, ir_path, args.function, str(args.source))
        draw_ast(ast_path, ast_dot_path, ast_image_path, args.function)
        generate_cfg(ir_path, cfg_json_path, cfg_dot_path, cfg_image_path)
        generate_loop_tree(ir_path, looptree_json_path, looptree_dot_path, looptree_image_path)
        generate_symbolic_paths(ir_path, looptree_json_path, symbolic_paths_json_path,
                                path_summary_json_path, symbolic_paths_dot_path,
                                symbolic_paths_image_path, args.max_loop_unroll, args.max_paths)
    except Exception as exc:
        print(f"[错误] {exc}", file=sys.stderr)
        return 1

    print(f"结果目录: {result_dir.resolve()}")
    display_file("AST JSON ", ast_path)
    display_file("IR JSON  ", ir_path)
    display_file("AST DOT  ", ast_dot_path)
    display_file("AST 图片 ", ast_image_path)
    display_file("CFG JSON ", cfg_json_path)
    display_file("CFG DOT  ", cfg_dot_path)
    display_file("CFG 图片 ", cfg_image_path)
    display_file("循环树 JSON", looptree_json_path)
    display_file("循环树 DOT ", looptree_dot_path)
    display_file("循环树图片 ", looptree_image_path)
    display_file("符号路径 JSON", symbolic_paths_json_path)
    display_file("路径摘要 JSON", path_summary_json_path)
    display_file("符号路径 DOT ", symbolic_paths_dot_path)
    display_file("符号路径图片 ", symbolic_paths_image_path)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
