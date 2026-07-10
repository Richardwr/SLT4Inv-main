import argparse
import tempfile
from pathlib import Path

from c2smt import C2SMTConverter


DEFAULT_INPUT_DIR = "/root/autodl-tmp/SPC-Inv_new/Benchmarks/complex_code/c/benchmark_300_c"
DEFAULT_OUTPUT_DIR = "/root/autodl-tmp/SPC-Inv_new/Benchmarks/complex_code/c_smt2/benchmark_300_c"
INPUT_ROOT = "/root/autodl-tmp/SPC-Inv_new/Benchmarks/complex_code/c"
OUTPUT_ROOT = "/root/autodl-tmp/SPC-Inv_new/Benchmarks/complex_code/c_smt"

def get_progress_iter(items, desc: str):
    try:
        from tqdm import tqdm

        return tqdm(items, total=len(items), desc=desc, unit="file")
    except Exception:
        total = len(items)

        def generator():
            for idx, item in enumerate(items, start=1):
                print(f"[{idx}/{total}] converting {item.name}")
                yield item

        return generator()


def convert_one(c_file: Path, output_file: Path, keep_ast: bool = False):
    converter = C2SMTConverter()

    with tempfile.TemporaryDirectory() as tmp_dir:
        ast_path = Path(tmp_dir) / f"{c_file.stem}.ast.json"

        converter.clang_to_json_ast(str(c_file), str(ast_path))
        ast = converter.load_ast(str(ast_path))
        converter.collect_record_fields(ast)
        converter.visit(ast, context="global")

        smt_code = converter.generate_smt2()
        output_file.write_text(smt_code, encoding="utf-8")

        if keep_ast:
            kept_ast = output_file.with_suffix(output_file.suffix + ".ast.json")
            kept_ast.write_text(ast_path.read_text(encoding="utf-8"), encoding="utf-8")


def main():
    parser = argparse.ArgumentParser(
        description="Batch convert C files to SMT using c2smt_converter_float_for_fixed.py"
    )
    parser.add_argument("--input-dir", default=DEFAULT_INPUT_DIR, help="Directory containing .c files")
    parser.add_argument("--output-dir", default=DEFAULT_OUTPUT_DIR, help="Directory to store .c.smt files")
    parser.add_argument("--keep-ast", action="store_true", help="Keep per-file AST JSON next to output")
    args = parser.parse_args()

    input_dir = Path(args.input_dir)
    output_dir = Path(args.output_dir)
    output_dir.mkdir(parents=True, exist_ok=True)

    c_files = sorted(input_dir.glob("*.c"), key=lambda p: p.name)
    if not c_files:
        raise FileNotFoundError(f"No .c files found in: {input_dir}")

    print(f"Found {len(c_files)} C files in {input_dir}")
    if len(c_files) != 88:
        print(f"[WARN] Expected 88 files, but found {len(c_files)} files.")

    failed = []
    for c_file in get_progress_iter(c_files, desc="Converting"):
        out_file = output_dir / f"{c_file.name}.smt"
        try:
            convert_one(c_file, out_file, keep_ast=args.keep_ast)
        except Exception as e:
            failed.append((c_file.name, str(e)))

    success_count = len(c_files) - len(failed)
    print(f"\nDone. Success: {success_count}/{len(c_files)}")
    if failed:
        print("Failed files:")
        for name, err in failed:
            print(f"  - {name}: {err}")


if __name__ == "__main__":
    main()
