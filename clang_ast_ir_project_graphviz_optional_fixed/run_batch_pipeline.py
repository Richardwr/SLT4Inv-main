#!/usr/bin/env python3
"""Batch processing entry point for C benchmark directories.

The batch pipeline scans C source files, mirrors the selected source-directory
hierarchy below an output root, and creates one artifact directory per source:

    output/<mirrored source path>/<relative parent>/<source stem>/
        <source stem>.ast.json
        <source stem>.ir.json
        <source stem>.ast.dot / .png (PNG optional)
        <source stem>.cfg.json / .dot / .png (PNG optional)
        <source stem>.looptree.json / .dot / .png (PNG optional)

Example:
    python run_batch_pipeline.py \
      /root/autodl-tmp/SPC-Inv/Benchmarks/complex_code/c/SV-comp \
      -d /root/autodl-tmp/SPC-Inv/clang_ast_ir_project_modified/output \
      --relative-to /root/autodl-tmp/SPC-Inv/Benchmarks
"""
from __future__ import annotations

import argparse
import csv
import json
import sys
import time
from pathlib import Path
from typing import Any, Dict, List, Optional, Sequence

from ast_to_ir import convert_ast_to_ir
from generate_ast import DEFAULT_STUBS, generate_ast
from generate_cfg import CFGBuilder, generate_cfg
from generate_loop_tree import LoopTreeBuilder, generate_loop_tree
from visualize_ast import draw_ast

JSON = Dict[str, Any]


def collect_c_sources(source_dir: Path, recursive: bool = True) -> List[Path]:
    """Collect C files deterministically from *source_dir*."""
    pattern = "**/*" if recursive else "*"
    return sorted(
        path for path in source_dir.glob(pattern)
        if path.is_file() and path.suffix.lower() == ".c"
    )


def resolve_batch_root(source_dir: Path, output_dir: Path, relative_to: Optional[Path]) -> Path:
    """Determine where mirrored result folders for this batch start."""
    if relative_to is None:
        return output_dir / source_dir.name
    try:
        relative_source_dir = source_dir.relative_to(relative_to)
    except ValueError as exc:
        raise ValueError(
            f"输入目录 {source_dir} 不在 --relative-to 指定目录 {relative_to} 下，"
            "无法镜像输出层次。"
        ) from exc
    return output_dir / relative_source_dir


def artifact_paths(result_dir: Path, stem: str) -> JSON:
    """Return all artifact paths for one C source."""
    return {
        "result_dir": result_dir,
        "ast_json": result_dir / f"{stem}.ast.json",
        "ir_json": result_dir / f"{stem}.ir.json",
        "ast_dot": result_dir / f"{stem}.ast.dot",
        "ast_png": result_dir / f"{stem}.ast.png",
        "cfg_json": result_dir / f"{stem}.cfg.json",
        "cfg_dot": result_dir / f"{stem}.cfg.dot",
        "cfg_png": result_dir / f"{stem}.cfg.png",
        "looptree_json": result_dir / f"{stem}.looptree.json",
        "looptree_dot": result_dir / f"{stem}.looptree.dot",
        "looptree_png": result_dir / f"{stem}.looptree.png",
    }


def process_one_source(
    source: Path,
    source_dir: Path,
    batch_root: Path,
    function_name: str,
    clang: str,
    language_standard: str,
    include_stubs: bool,
    stubs_header: Path,
    extra_clang_args: Sequence[str],
    create_graphs: bool = True,
) -> JSON:
    """Generate AST, IR, CFG, and LoopTree artifacts for one C source."""
    rel_source = source.relative_to(source_dir)
    result_dir = batch_root / rel_source.parent / source.stem
    paths = artifact_paths(result_dir, source.stem)
    started = time.time()
    record: JSON = {
        "source": str(source),
        "relative_source": str(rel_source),
        "result_dir": str(result_dir),
        "status": "success",
        "error": None,
        "artifacts": {},
    }
    try:
        generate_ast(
            source=source,
            output=paths["ast_json"],
            clang=clang,
            language_standard=language_standard,
            include_stubs=include_stubs,
            stubs_header=stubs_header,
            extra_args=extra_clang_args,
        )
        convert_ast_to_ir(paths["ast_json"], paths["ir_json"], function_name, str(source))
        if create_graphs:
            draw_ast(paths["ast_json"], paths["ast_dot"], paths["ast_png"], function_name)
            generate_cfg(paths["ir_json"], paths["cfg_json"], paths["cfg_dot"], paths["cfg_png"])
            generate_loop_tree(
                paths["ir_json"], paths["looptree_json"], paths["looptree_dot"], paths["looptree_png"]
            )
        else:
            # JSON-only mode avoids DOT creation and never invokes Graphviz.
            ir = json.loads(paths["ir_json"].read_text(encoding="utf-8"))
            cfg = CFGBuilder(ir.get("function", function_name)).build(ir)
            tree = LoopTreeBuilder(ir).build()
            paths["cfg_json"].write_text(json.dumps(cfg, ensure_ascii=False, indent=2), encoding="utf-8")
            paths["looptree_json"].write_text(json.dumps(tree, ensure_ascii=False, indent=2), encoding="utf-8")
        record["artifacts"] = {
            key: str(value) if value.exists() else None
            for key, value in paths.items()
            if key != "result_dir"
        }
    except Exception as exc:  # Batch runs must continue past malformed/unsupported source files.
        record["status"] = "failed"
        record["error"] = str(exc)
        record["artifacts"] = {
            key: str(value) if value.exists() else None
            for key, value in paths.items()
            if key != "result_dir"
        }
    record["elapsed_seconds"] = round(time.time() - started, 4)
    return record


def write_report(batch_root: Path, source_dir: Path, records: List[JSON], settings: JSON) -> JSON:
    """Write machine-readable JSON and spreadsheet-friendly CSV batch reports."""
    success_count = sum(1 for record in records if record["status"] == "success")
    failure_count = len(records) - success_count
    report = {
        "batch_pipeline_version": "1.0",
        "source_directory": str(source_dir),
        "batch_output_directory": str(batch_root),
        "settings": settings,
        "summary": {
            "total_c_files": len(records),
            "success_count": success_count,
            "failure_count": failure_count,
        },
        "files": records,
    }
    batch_root.mkdir(parents=True, exist_ok=True)
    json_path = batch_root / "_batch_report.json"
    csv_path = batch_root / "_batch_report.csv"
    json_path.write_text(json.dumps(report, ensure_ascii=False, indent=2), encoding="utf-8")
    with csv_path.open("w", newline="", encoding="utf-8-sig") as handle:
        writer = csv.DictWriter(
            handle,
            fieldnames=["source", "relative_source", "result_dir", "status", "error", "elapsed_seconds"],
        )
        writer.writeheader()
        for record in records:
            writer.writerow({key: record.get(key) for key in writer.fieldnames})
    report["report_json"] = str(json_path)
    report["report_csv"] = str(csv_path)
    return report


def process_directory(
    source_dir: Path,
    output_dir: Path,
    relative_to: Optional[Path] = None,
    function_name: str = "main",
    clang: str = "clang",
    language_standard: str = "c11",
    include_stubs: bool = True,
    stubs_header: Path = DEFAULT_STUBS,
    extra_clang_args: Sequence[str] = (),
    recursive: bool = True,
    create_graphs: bool = True,
    fail_fast: bool = False,
) -> JSON:
    """Run AST/IR/CFG/LoopTree analysis on all C programs in a directory."""
    source_dir = source_dir.expanduser().resolve()
    output_dir = output_dir.expanduser().resolve()
    relative_to = relative_to.expanduser().resolve() if relative_to is not None else None
    if not source_dir.exists() or not source_dir.is_dir():
        raise FileNotFoundError(f"待处理 C 程序目录不存在: {source_dir}")
    batch_root = resolve_batch_root(source_dir, output_dir, relative_to)
    sources = collect_c_sources(source_dir, recursive=recursive)
    records: List[JSON] = []
    for index, source in enumerate(sources, start=1):
        record = process_one_source(
            source, source_dir, batch_root, function_name, clang, language_standard,
            include_stubs, stubs_header, extra_clang_args, create_graphs=create_graphs,
        )
        records.append(record)
        indicator = "成功" if record["status"] == "success" else "失败"
        print(f"[{index}/{len(sources)}] {indicator}: {record['relative_source']}")
        if record["status"] == "failed":
            print(f"    原因: {record['error']}", file=sys.stderr)
            if fail_fast:
                break
    settings: JSON = {
        "function": function_name,
        "clang": clang,
        "language_standard": language_standard,
        "include_stubs": include_stubs,
        "recursive": recursive,
        "create_graphs": create_graphs,
        "relative_to": str(relative_to) if relative_to else None,
        "extra_clang_args": list(extra_clang_args),
    }
    return write_report(batch_root, source_dir, records, settings)


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        description="批量为指定目录下的 C 程序生成 AST、IR、CFG 与 LoopTree 结果"
    )
    parser.add_argument("source_dir", type=Path, help="待扫描的 C 程序目录")
    parser.add_argument("-d", "--output-dir", type=Path, default=Path("output"), help="输出根目录")
    parser.add_argument(
        "--relative-to", type=Path, default=None,
        help="镜像输出层次的源根目录。例如设为 Benchmarks，则保留 complex_code/c/SV-comp 层次。",
    )
    parser.add_argument("--function", default="main", help="分析函数名，默认 main")
    parser.add_argument("--clang", default="clang", help="clang 程序路径")
    parser.add_argument("--std", default="c11", help="C 语言标准，默认 c11")
    parser.add_argument("--no-stubs", action="store_true", help="不自动加载 verification_stubs.h")
    parser.add_argument("--stubs", type=Path, default=DEFAULT_STUBS, help="验证程序桩声明文件")
    parser.add_argument("--no-recursive", action="store_true", help="只处理当前目录，不递归处理子目录")
    parser.add_argument("--no-graphs", action="store_true", help="只生成 JSON，不生成 DOT/PNG 图文件")
    parser.add_argument("--fail-fast", action="store_true", help="任一文件失败后立即停止；默认记录失败并继续")
    return parser


def main() -> int:
    parser = build_parser()
    args, extra = parser.parse_known_args()
    extra = extra[1:] if extra and extra[0] == "--" else extra
    try:
        report = process_directory(
            source_dir=args.source_dir,
            output_dir=args.output_dir,
            relative_to=args.relative_to,
            function_name=args.function,
            clang=args.clang,
            language_standard=args.std,
            include_stubs=not args.no_stubs,
            stubs_header=args.stubs,
            extra_clang_args=extra,
            recursive=not args.no_recursive,
            create_graphs=not args.no_graphs,
            fail_fast=args.fail_fast,
        )
    except (FileNotFoundError, ValueError) as exc:
        print(f"[错误] {exc}", file=sys.stderr)
        return 1
    summary = report["summary"]
    print("\n批处理完成")
    print(f"输入目录: {report['source_directory']}")
    print(f"输出目录: {report['batch_output_directory']}")
    print(f"C 文件数: {summary['total_c_files']}")
    print(f"成功: {summary['success_count']}；失败: {summary['failure_count']}")
    print(f"报告 JSON: {report['report_json']}")
    print(f"报告 CSV : {report['report_csv']}")
    return 0 if summary["failure_count"] == 0 else 2


if __name__ == "__main__":
    raise SystemExit(main())
