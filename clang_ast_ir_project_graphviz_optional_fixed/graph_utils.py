#!/usr/bin/env python3
"""Shared helpers for exporting DOT graphs and optionally rendering PNG images.

DOT generation is part of the analysis pipeline. PNG rendering is optional because
Graphviz is a system-level dependency that may not be installed in a server or
container environment.
"""
from __future__ import annotations

import shutil
import subprocess
import sys
from pathlib import Path
from typing import Optional, Tuple


def dot_escape(text: object) -> str:
    """Escape text for a quoted Graphviz DOT label."""
    value = str(text).replace('\\', '\\\\').replace('"', '\\"')
    return value.replace('\n', '\\n').replace('\r', '')


def find_graphviz(engine: str = "dot") -> Optional[str]:
    """Return the Graphviz executable path when available."""
    return shutil.which(engine)


def render_dot_file(
    dot_path: Path,
    image_path: Path,
    engine: str = "dot",
    strict: bool = False,
) -> Optional[Path]:
    """Render an existing DOT file to PNG.

    When ``strict`` is False, absence of Graphviz only emits a warning and the
    analysis pipeline can continue with JSON/DOT artifacts. Set ``strict`` to
    True when explicitly rendering images and a missing renderer is fatal.
    """
    executable = find_graphviz(engine)
    if executable is None:
        message = (
            f"未找到 Graphviz 渲染命令 '{engine}'；已保留 DOT 文件 {dot_path}，"
            "跳过 PNG 图片生成。安装 Graphviz 后可运行 render_dot_files.py 补生成图片。"
        )
        if strict:
            raise FileNotFoundError(message)
        print(f"[警告] {message}", file=sys.stderr)
        return None

    image_path.parent.mkdir(parents=True, exist_ok=True)
    completed = subprocess.run(
        [executable, "-Tpng", str(dot_path), "-o", str(image_path)],
        capture_output=True,
        text=True,
        encoding="utf-8",
    )
    if completed.returncode != 0:
        message = f"Graphviz 无法生成图片 {image_path}: {completed.stderr.strip()}"
        if strict:
            raise RuntimeError(message)
        print(f"[警告] {message}；DOT 文件仍已生成: {dot_path}", file=sys.stderr)
        return None
    return image_path


def write_dot_and_render(
    dot_text: str,
    dot_path: Path,
    image_path: Path,
    engine: str = "dot",
    strict: bool = False,
) -> Tuple[Path, Optional[Path]]:
    """Write DOT content and render PNG when Graphviz is available.

    JSON/IR/graph construction should not fail just because ``dot`` is absent;
    therefore rendering is non-strict by default.
    """
    dot_path.parent.mkdir(parents=True, exist_ok=True)
    dot_path.write_text(dot_text, encoding="utf-8")
    rendered = render_dot_file(dot_path, image_path, engine=engine, strict=strict)
    return dot_path, rendered
