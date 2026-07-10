from __future__ import annotations

import argparse
import json
import multiprocessing as mp
import queue
import re
import sys
import time
from pathlib import Path
from typing import Optional
from chat_with_llm.convert_new import convert_c_assert_to_smtlib2
from chat_with_llm.spc_inputprompt import chat_with_LLM, prompt_gen_SLT,prompt_gen_base,prompt_rev,chat_with_glm,chat_with_deepseek


PROJECT_ROOT = Path(__file__).resolve().parent
# DEFAULT_DATASET = "benchmark_300_c"
# DEFAULT_SMT_DATASET = "benchmark_300_c"
DEFAULT_DATASET = "SV-comp"
DEFAULT_SMT_DATASET = "SV-comp"
BENCHMARK_ROOT = PROJECT_ROOT / "Benchmarks" / "complex_code" / "c"
PROGRAM_INFO_ROOT = (
    PROJECT_ROOT
    / "program_inforamtion"
    / "clang_ast_ir_project_graphviz_optional_fixed"
    / "output"
    / "complex_code"
    / "c"
)
SMT_ROOT = PROJECT_ROOT / "Benchmarks" / "complex_code" / "c_smt2"
RESULT_DIR = PROJECT_ROOT / "result"

MODEL = "gpt-4o"
MAX_ITERATIONS = 20
TIMEOUT_SECONDS = 300
MAX_LLM_CONTEXT_TOKENS = 128000
LLM_CONTEXT_SAFETY_TOKENS = 4000
LONG_PROMPT_SUMMARY_TOKEN_BUDGET = 12000
CONTENT = (
    "You are an expert in program verification and loop invariant reasoning, "
    "proficient in C language semantics, Hoare logic, inductive loop invariants, "
    "SMT-LIB2 constraint modeling, and Z3 counterexample analysis."
)
ITERATION_SEPARATOR = "-" * 113
SUCCESS_MARKER = "Verification Successfully"


if str(PROJECT_ROOT) not in sys.path:
    sys.path.insert(0, str(PROJECT_ROOT))


def natural_key(path: Path) -> tuple:
    parts = re.split(r"(\d+)", path.stem)
    return tuple(int(part) if part.isdigit() else part.lower() for part in parts)


def list_c_files(benchmark_dir: Path) -> list[Path]:
    return sorted(
        (path for path in benchmark_dir.glob("*.c") if path.is_file()),
        key=natural_key,
    )


def extract_file_number(path: Path) -> Optional[int]:
    match = re.search(r"\d+", path.stem)
    if not match:
        return None
    return int(match.group())


def filter_c_files_by_number(
    c_files: list[Path],
    start_file_number: Optional[int],
    end_file_number: Optional[int],
) -> list[Path]:
    if start_file_number is None and end_file_number is None:
        return c_files

    filtered_files = []
    for c_file in c_files:
        file_number = extract_file_number(c_file)
        if file_number is None:
            continue
        if start_file_number is not None and file_number < start_file_number:
            continue
        if end_file_number is not None and file_number > end_file_number:
            continue
        filtered_files.append(c_file)
    return filtered_files


def read_text(path: Path) -> str:
    return path.read_text(encoding="utf-8", errors="replace")


def read_json_as_string(path: Path) -> str:
    text = read_text(path)
    try:
        data = json.loads(text)
        return json.dumps(data, ensure_ascii=False, indent=2)
    except json.JSONDecodeError:
        return text


def find_required_json(folder: Path, suffix: str) -> Path:
    matches = sorted(folder.glob(f"*{suffix}"), key=natural_key)
    if not matches:
        raise FileNotFoundError(f"Missing {suffix} in {folder}")
    return matches[0]


def load_program_info(program_info_dir: Path, program_number: str) -> str:
    from program_inforamtion.program_information_conbine import program_info_conbine

    info_folder = program_info_dir / program_number
    if not info_folder.is_dir():
        raise FileNotFoundError(f"Missing program information folder: {info_folder}")

    ast = read_json_as_string(find_required_json(info_folder, ".ast.json"))
    cfg = read_json_as_string(find_required_json(info_folder, ".cfg.json"))
    ir = read_json_as_string(find_required_json(info_folder, ".ir.json"))
    looptree = read_json_as_string(find_required_json(info_folder, ".looptree.json"))
    return program_info_conbine(ast, cfg, ir, looptree)


def extract_balanced_assert(text: str, start: int) -> Optional[str]:
    assert_pos = text.find("assert", start)
    if assert_pos == -1:
        return None

    open_pos = text.find("(", assert_pos)
    if open_pos == -1:
        return None

    depth = 0
    for index in range(open_pos, len(text)):
        char = text[index]
        if char == "(":
            depth += 1
        elif char == ")":
            depth -= 1
            if depth == 0:
                invariant = text[assert_pos : index + 1].strip()
                return invariant.rstrip(";")
    return None


def parse_json_like_invariant(text: str) -> Optional[str]:
    candidates = [text]
    candidates.extend(re.findall(r"```(?:json)?\s*(.*?)```", text, flags=re.DOTALL | re.IGNORECASE))

    for candidate in candidates:
        stripped = candidate.strip()
        json_candidates = [stripped]
        if stripped.startswith('"invariant"'):
            json_candidates.append("{" + stripped.rstrip(",") + "}")

        for json_text in json_candidates:
            try:
                data = json.loads(json_text)
            except json.JSONDecodeError:
                continue
            if isinstance(data, dict) and data.get("invariant"):
                invariant = str(data["invariant"]).strip()
                if invariant.startswith("assert"):
                    return invariant.rstrip(";")

    match = re.search(r'"invariant"\s*:\s*', text)
    if match:
        invariant = extract_balanced_assert(text, match.end())
        if invariant:
            return invariant

    return extract_balanced_assert(text, 0)


def extract_candidate_invariant(response: str) -> str:
    invariant = parse_json_like_invariant(response)
    if not invariant:
        raise ValueError("No candidate invariant found in LLM response.")
    if not invariant.startswith("assert"):
        invariant = f"assert({invariant})"
    return invariant.rstrip(";")


def _llm_worker(prompt: str, model: str, content: str, output_queue: mp.Queue) -> None:
    try:
        output_queue.put(("ok", chat_with_LLM(prompt, model, content)))
        # output_queue.put(("ok", chat_with_glm(prompt, model, content)))
        # output_queue.put(("ok", chat_with_deepseek(prompt, model, content)))
    except Exception as exc:
        output_queue.put(("error", repr(exc)))


def estimate_token_count(text: str) -> int:
    """Estimate LLM input tokens without requiring an extra dependency."""
    if not text:
        return 0

    try:
        import tiktoken

        encoding = tiktoken.get_encoding("cl100k_base")
        return len(encoding.encode(text))
    except Exception:
        pass

    utf8_len = len(text.encode("utf-8"))
    lexical_tokens = len(re.findall(r"\w+|[^\s\w]", text, flags=re.UNICODE))
    return max((utf8_len + 3) // 4, lexical_tokens)


def estimate_chat_input_tokens(prompt: str, content: str) -> int:
    # Add a small fixed overhead for chat message wrappers and roles.
    return estimate_token_count(prompt) + estimate_token_count(content) + 32


def split_text_for_two_passes(text: str) -> tuple[str, str]:
    midpoint = len(text) // 2
    search_radius = min(10000, max(1000, len(text) // 20))
    start = max(0, midpoint - search_radius)
    end = min(len(text), midpoint + search_radius)
    window = text[start:end]

    newline_offset = window.rfind("\n", 0, midpoint - start)
    if newline_offset == -1:
        newline_offset = window.find("\n", midpoint - start)

    split_at = start + newline_offset + 1 if newline_offset != -1 else midpoint
    return text[:split_at], text[split_at:]


def trim_to_token_budget(text: str, token_budget: int) -> str:
    if estimate_token_count(text) <= token_budget:
        return text

    trimmed = text
    while estimate_token_count(trimmed) > token_budget and len(trimmed) > 1000:
        current_tokens = max(1, estimate_token_count(trimmed))
        keep_chars = max(1000, int(len(trimmed) * token_budget / current_tokens * 0.9))
        trimmed = trimmed[:keep_chars]

    return (
        trimmed.rstrip()
        + "\n\n[Summary truncated locally to keep the follow-up request within the model context limit.]"
    )


def build_long_prompt_summary_request(first_part: str) -> str:
    return f"""
The next text is the first part of an original prompt that is too long for one LLM request.
Do not answer the original task yet.
Extract and compress only the information needed for program verification and loop invariant generation/revision.
Keep variable names, loop structure, control-flow facts, IR/CFG/loop-tree facts, candidate invariants, failure type, and counterexamples if present.
Avoid natural-language filler.

### First Part Of Original Prompt ###
{first_part}

### Required Output ###
Return a concise technical summary that can be used together with the second part of the original prompt.
"""


def build_long_prompt_final_request(first_part_summary: str, second_part: str) -> str:
    return f"""
The original prompt was too long and has been sent in two passes.
Use the summary of the first part and the exact second part below to answer the original task.
Your final answer must follow the response format requested by the original prompt.

### Summary Of First Part ###
{first_part_summary}

### Second Part Of Original Prompt ###
{second_part}

### Final Answer ###
Now produce the final response for the original task.
"""


def call_llm_with_timeout(prompt: str, model: str, content: str, timeout_seconds: float) -> str:
    if timeout_seconds <= 0:
        raise TimeoutError("No time left for LLM call.")

    context = mp.get_context("spawn")
    output_queue = context.Queue()
    process = context.Process(target=_llm_worker, args=(prompt, model, content, output_queue))
    process.start()
    process.join(timeout_seconds)

    if process.is_alive():
        process.terminate()
        process.join()
        raise TimeoutError(f"LLM call exceeded {timeout_seconds:.1f} seconds.")

    try:
        status, payload = output_queue.get_nowait()
    except queue.Empty as exc:
        raise RuntimeError("LLM process exited without returning a response.") from exc

    if status == "ok":
        return payload
    raise RuntimeError(payload)


def call_llm_with_context_limit(prompt: str, model: str, content: str, timeout_seconds: float) -> str:
    input_tokens = estimate_chat_input_tokens(prompt, content)
    usable_context_tokens = MAX_LLM_CONTEXT_TOKENS - LLM_CONTEXT_SAFETY_TOKENS
    if input_tokens <= usable_context_tokens:
        return call_llm_with_timeout(prompt, model, content, timeout_seconds)

    first_part, second_part = split_text_for_two_passes(prompt)
    summary_prompt = build_long_prompt_summary_request(first_part)
    summary_tokens = estimate_chat_input_tokens(summary_prompt, content)
    if summary_tokens > usable_context_tokens:
        raise RuntimeError(
            "Prompt is too long even after splitting for the first pass: "
            f"estimated {summary_tokens} tokens, limit {usable_context_tokens}."
        )

    split_start = time.monotonic()
    first_part_summary = call_llm_with_timeout(summary_prompt, model, content, timeout_seconds)
    first_part_summary = trim_to_token_budget(first_part_summary, LONG_PROMPT_SUMMARY_TOKEN_BUDGET)

    time_left = timeout_seconds - (time.monotonic() - split_start)
    if time_left <= 0:
        raise TimeoutError("No time left for final LLM call after long prompt summary.")

    final_prompt = build_long_prompt_final_request(first_part_summary, second_part)
    final_tokens = estimate_chat_input_tokens(final_prompt, content)
    if final_tokens > usable_context_tokens:
        first_part_summary = trim_to_token_budget(first_part_summary, LONG_PROMPT_SUMMARY_TOKEN_BUDGET // 2)
        final_prompt = build_long_prompt_final_request(first_part_summary, second_part)
        final_tokens = estimate_chat_input_tokens(final_prompt, content)

    if final_tokens > usable_context_tokens:
        raise RuntimeError(
            "Prompt is too long even after two-pass compression: "
            f"estimated {final_tokens} tokens, limit {usable_context_tokens}."
        )

    return call_llm_with_timeout(final_prompt, model, content, time_left)


def result_log_path(model: str, dataset: str, c_file: Path) -> Path:
    dataset_dir = RESULT_DIR / model / dataset
    dataset_dir.mkdir(parents=True, exist_ok=True)
    return dataset_dir / f"{c_file.name}.txt"


def has_successful_record(log_path: Path) -> bool:
    return log_path.exists() and SUCCESS_MARKER in read_text(log_path)


def should_skip_program(model: str, dataset: str, c_file: Path) -> bool:
    log_path = RESULT_DIR / model / dataset / f"{c_file.name}.txt"
    return has_successful_record(log_path)


def append_log(log_path: Path, message: str) -> None:
    with log_path.open("a", encoding="utf-8") as file:
        file.write(message)
        if not message.endswith("\n"):
            file.write("\n")


def overwrite_log(log_path: Path, message: str) -> None:
    with log_path.open("w", encoding="utf-8") as file:
        file.write(message)
        if not message.endswith("\n"):
            file.write("\n")


def remaining_time(start_time: float, timeout_seconds: int) -> float:
    return max(0.0, timeout_seconds - (time.monotonic() - start_time))


def verify_candidate(smt_path: Path, candidate_invariant: str) -> tuple[Optional[str], bool, str, Optional[str]]:
    from verification.smt_test import verify_invariant

    smt_invariant = convert_c_assert_to_smtlib2(candidate_invariant)

    if smt_invariant.strip() == "(assert = (0 0))":
        return "Invariant conversion to SMT-LIB2 failed.", False, smt_invariant,None


    counterexample, istrue, failure_type = verify_invariant(str(smt_path), smt_invariant)
    return counterexample, bool(istrue), smt_invariant, failure_type


def process_program(
    c_file: Path,
    model: str,
    dataset: str,
    program_info_dir: Path,
    smt_dir: Path,
    max_iterations: int,
    timeout_seconds: int,
) -> None:
    if should_skip_program(model, dataset, c_file):
        print(f"Skip {c_file.name}: already verified successfully by {model}.")
        return

    log_path = result_log_path(model, dataset, c_file)
    run_start = time.monotonic()
    overwrite_log(
        log_path,
        (
            "=" * 80
            + f"\nModel: {model}\n"
            + f"Dataset: {dataset}\n"
            + f"Begin {c_file.name}...\n"
        ),
    )

    try:
        code = read_text(c_file)
        program_info = load_program_info(program_info_dir, c_file.stem)
        smt_path = smt_dir / f"{c_file.name}.smt"
        if not smt_path.is_file():
            raise FileNotFoundError(f"Missing SMT file: {smt_path}")

        prompt = prompt_gen_SLT(code, program_info)
        counterexample = None

        for iteration in range(1, max_iterations + 1):
            time_left = remaining_time(run_start, timeout_seconds)
            if time_left <= 0:
                append_log(log_path, f"Timeout: exceeded {timeout_seconds}s without success.")
                print(f"Timeout {c_file.name}.")
                return

            append_log(log_path, ITERATION_SEPARATOR)
            append_log(log_path, f"Iteration Num. : {iteration}")
            response = call_llm_with_context_limit(prompt, model, CONTENT, time_left)
            candidate_invariant = extract_candidate_invariant(response)
            append_log(log_path, f"Candidate Invariant:\n{candidate_invariant}")
            candidate_invariant_smtlib2 = convert_c_assert_to_smtlib2(candidate_invariant)
            append_log(log_path, f"Convert to SMT-Lib2:\n{candidate_invariant_smtlib2}")

            counterexample, istrue, smt_invariant, failure_type = verify_candidate(smt_path, candidate_invariant)
            append_log(log_path, f"Verification:\n{smt_invariant}")

            if istrue:
                total_time = time.monotonic() - run_start
                append_log(log_path, SUCCESS_MARKER)
                append_log(log_path, f"the total time cost:{total_time:.2f}s")
                print(f"Verified {c_file.name} in {total_time:.2f}s.")
                return

            counterexample_text = counterexample or "Verifier returned False without a counterexample."
            failure_type_text = failure_type or "UNKNOWN_FAILURE"
            append_log(log_path, f"Failure Type: {failure_type_text}")
            append_log(log_path, f"Verifiy Failed , the CounterExample :\n{counterexample_text}")
            prompt = prompt_rev(candidate_invariant, code, failure_type_text, counterexample_text)

        total_time = time.monotonic() - run_start
        append_log(log_path, f"Reach max iteration limit: {max_iterations}")
        append_log(log_path, f"the total time cost:{total_time:.2f}s")
        print(f"Failed {c_file.name}: reached max iterations.")
    except TimeoutError as exc:
        append_log(log_path, f"Timeout: {exc}")
        append_log(log_path, f"the total time cost:{time.monotonic() - run_start:.2f}s")
        print(f"Timeout {c_file.name}: {exc}")
    except Exception as exc:
        append_log(log_path, f"Error: {repr(exc)}")
        append_log(log_path, f"the total time cost:{time.monotonic() - run_start:.2f}s")
        print(f"Error {c_file.name}: {exc}")


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description="Generate and verify loop invariants for SV-comp C programs."
    )
    parser.add_argument("--model", default=MODEL, help="LLM model name.")
    parser.add_argument("--dataset", default=DEFAULT_DATASET, help="Dataset name under Benchmarks/complex_code/c.")
    parser.add_argument(
        "--smt-dataset",
        default=None,
        help="Dataset folder under Benchmarks/complex_code/c_smt2. Defaults to --dataset.",
    )
    parser.add_argument("--max-iterations", type=int, default=MAX_ITERATIONS)
    parser.add_argument("--timeout", type=int, default=TIMEOUT_SECONDS, help="Timeout per C file in seconds.")
    parser.add_argument(
        "--start-file-number",
        "--start-number",
        "--start",
        dest="start_file_number",
        type=int,
        default=None,
        help="Only process C files with number >= this value. Defaults to the first file.",
    )
    parser.add_argument(
        "--end-file-number",
        "--end-number",
        "--end",
        dest="end_file_number",
        type=int,
        default=None,
        help="Only process C files with number <= this value. Defaults to the last file.",
    )
    args = parser.parse_args()
    if (
        args.start_file_number is not None
        and args.end_file_number is not None
        and args.start_file_number > args.end_file_number
    ):
        parser.error("--start-file-number must be less than or equal to --end-file-number.")
    return args


def main() -> None:
    args = parse_args()
    benchmark_dir = BENCHMARK_ROOT / args.dataset
    program_info_dir = PROGRAM_INFO_ROOT / args.dataset
    smt_dataset = args.smt_dataset or (DEFAULT_SMT_DATASET if args.dataset == DEFAULT_DATASET else args.dataset)
    smt_dir = SMT_ROOT / smt_dataset

    all_c_files = list_c_files(benchmark_dir)
    c_files = filter_c_files_by_number(all_c_files, args.start_file_number, args.end_file_number)
    if not c_files:
        raise FileNotFoundError(f"No C files found in {benchmark_dir} for the requested file number range.")

    if args.start_file_number is None and args.end_file_number is None:
        range_text = "all file numbers"
    else:
        range_start = args.start_file_number if args.start_file_number is not None else "first"
        range_end = args.end_file_number if args.end_file_number is not None else "last"
        range_text = f"file numbers {range_start} to {range_end}"

    print(
        f"Found {len(c_files)} C files in dataset {args.dataset} "
        f"for {range_text} ({len(all_c_files)} total)."
    )
    for c_file in c_files:
        process_program(
            c_file,
            args.model,
            args.dataset,
            program_info_dir,
            smt_dir,
            args.max_iterations,
            args.timeout,
        )


if __name__ == "__main__":
    mp.freeze_support()
    main()

# from __future__ import annotations

# import argparse
# import json
# import multiprocessing as mp
# import queue
# import re
# import sys
# import time
# from pathlib import Path
# from typing import Optional
# from chat_with_llm.convert_new import convert_c_assert_to_smtlib2
# from chat_with_llm.spc_inputprompt import chat_with_LLM, prompt_gen, prompt_rev


# PROJECT_ROOT = Path(__file__).resolve().parent
# DEFAULT_DATASET = "SV-comp"
# DEFAULT_SMT_DATASET = "SV-comp"
# BENCHMARK_ROOT = PROJECT_ROOT / "Benchmarks" / "complex_code" / "c"
# PROGRAM_INFO_ROOT = (
#     PROJECT_ROOT
#     / "program_inforamtion"
#     / "clang_ast_ir_project_graphviz_optional_fixed"
#     / "output"
#     / "complex_code"
#     / "c"
# )
# SMT_ROOT = PROJECT_ROOT / "Benchmarks" / "complex_code" / "c_smt2"
# RESULT_DIR = PROJECT_ROOT / "result"

# MODEL = "claude-sonnet-4-6"
# MAX_ITERATIONS = 20
# TIMEOUT_SECONDS = 300
# MAX_LLM_CONTEXT_TOKENS = 128000
# LLM_CONTEXT_SAFETY_TOKENS = 4000
# LONG_PROMPT_SUMMARY_TOKEN_BUDGET = 12000
# CONTENT = (
#     "You are an expert in program verification and loop invariant reasoning, "
#     "proficient in C language semantics, Hoare logic, inductive loop invariants, "
#     "SMT-LIB2 constraint modeling, and Z3 counterexample analysis."
# )
# ITERATION_SEPARATOR = "-" * 113
# SUCCESS_MARKER = "Verification Successfully"


# if str(PROJECT_ROOT) not in sys.path:
#     sys.path.insert(0, str(PROJECT_ROOT))


# def natural_key(path: Path) -> tuple:
#     parts = re.split(r"(\d+)", path.stem)
#     return tuple(int(part) if part.isdigit() else part.lower() for part in parts)


# def list_c_files(benchmark_dir: Path) -> list[Path]:
#     return sorted(
#         (path for path in benchmark_dir.glob("*.c") if path.is_file()),
#         key=natural_key,
#     )


# def read_text(path: Path) -> str:
#     return path.read_text(encoding="utf-8", errors="replace")


# def read_json_as_string(path: Path) -> str:
#     text = read_text(path)
#     try:
#         data = json.loads(text)
#         return json.dumps(data, ensure_ascii=False, indent=2)
#     except json.JSONDecodeError:
#         return text


# def find_required_json(folder: Path, suffix: str) -> Path:
#     matches = sorted(folder.glob(f"*{suffix}"), key=natural_key)
#     if not matches:
#         raise FileNotFoundError(f"Missing {suffix} in {folder}")
#     return matches[0]


# def load_program_info(program_info_dir: Path, program_number: str) -> str:
#     from program_inforamtion.program_information_conbine import program_info_conbine

#     info_folder = program_info_dir / program_number
#     if not info_folder.is_dir():
#         raise FileNotFoundError(f"Missing program information folder: {info_folder}")

#     ast = read_json_as_string(find_required_json(info_folder, ".ast.json"))
#     cfg = read_json_as_string(find_required_json(info_folder, ".cfg.json"))
#     ir = read_json_as_string(find_required_json(info_folder, ".ir.json"))
#     looptree = read_json_as_string(find_required_json(info_folder, ".looptree.json"))
#     return program_info_conbine(ast, cfg, ir, looptree)


# def extract_balanced_assert(text: str, start: int) -> Optional[str]:
#     assert_pos = text.find("assert", start)
#     if assert_pos == -1:
#         return None

#     open_pos = text.find("(", assert_pos)
#     if open_pos == -1:
#         return None

#     depth = 0
#     for index in range(open_pos, len(text)):
#         char = text[index]
#         if char == "(":
#             depth += 1
#         elif char == ")":
#             depth -= 1
#             if depth == 0:
#                 invariant = text[assert_pos : index + 1].strip()
#                 return invariant.rstrip(";")
#     return None


# def parse_json_like_invariant(text: str) -> Optional[str]:
#     candidates = [text]
#     candidates.extend(re.findall(r"```(?:json)?\s*(.*?)```", text, flags=re.DOTALL | re.IGNORECASE))

#     for candidate in candidates:
#         stripped = candidate.strip()
#         json_candidates = [stripped]
#         if stripped.startswith('"invariant"'):
#             json_candidates.append("{" + stripped.rstrip(",") + "}")

#         for json_text in json_candidates:
#             try:
#                 data = json.loads(json_text)
#             except json.JSONDecodeError:
#                 continue
#             if isinstance(data, dict) and data.get("invariant"):
#                 invariant = str(data["invariant"]).strip()
#                 if invariant.startswith("assert"):
#                     return invariant.rstrip(";")

#     match = re.search(r'"invariant"\s*:\s*', text)
#     if match:
#         invariant = extract_balanced_assert(text, match.end())
#         if invariant:
#             return invariant

#     return extract_balanced_assert(text, 0)


# def extract_candidate_invariant(response: str) -> str:
#     invariant = parse_json_like_invariant(response)
#     if not invariant:
#         raise ValueError("No candidate invariant found in LLM response.")
#     if not invariant.startswith("assert"):
#         invariant = f"assert({invariant})"
#     return invariant.rstrip(";")


# def _llm_worker(prompt: str, model: str, content: str, output_queue: mp.Queue) -> None:
#     try:
#         output_queue.put(("ok", chat_with_LLM(prompt, model, content)))
#     except Exception as exc:
#         output_queue.put(("error", repr(exc)))


# def estimate_token_count(text: str) -> int:
#     """Estimate LLM input tokens without requiring an extra dependency."""
#     if not text:
#         return 0

#     try:
#         import tiktoken

#         encoding = tiktoken.get_encoding("cl100k_base")
#         return len(encoding.encode(text))
#     except Exception:
#         pass

#     utf8_len = len(text.encode("utf-8"))
#     lexical_tokens = len(re.findall(r"\w+|[^\s\w]", text, flags=re.UNICODE))
#     return max((utf8_len + 3) // 4, lexical_tokens)


# def estimate_chat_input_tokens(prompt: str, content: str) -> int:
#     # Add a small fixed overhead for chat message wrappers and roles.
#     return estimate_token_count(prompt) + estimate_token_count(content) + 32


# def split_text_for_two_passes(text: str) -> tuple[str, str]:
#     midpoint = len(text) // 2
#     search_radius = min(10000, max(1000, len(text) // 20))
#     start = max(0, midpoint - search_radius)
#     end = min(len(text), midpoint + search_radius)
#     window = text[start:end]

#     newline_offset = window.rfind("\n", 0, midpoint - start)
#     if newline_offset == -1:
#         newline_offset = window.find("\n", midpoint - start)

#     split_at = start + newline_offset + 1 if newline_offset != -1 else midpoint
#     return text[:split_at], text[split_at:]


# def trim_to_token_budget(text: str, token_budget: int) -> str:
#     if estimate_token_count(text) <= token_budget:
#         return text

#     trimmed = text
#     while estimate_token_count(trimmed) > token_budget and len(trimmed) > 1000:
#         current_tokens = max(1, estimate_token_count(trimmed))
#         keep_chars = max(1000, int(len(trimmed) * token_budget / current_tokens * 0.9))
#         trimmed = trimmed[:keep_chars]

#     return (
#         trimmed.rstrip()
#         + "\n\n[Summary truncated locally to keep the follow-up request within the model context limit.]"
#     )


# def build_long_prompt_summary_request(first_part: str) -> str:
#     return f"""
# The next text is the first part of an original prompt that is too long for one LLM request.
# Do not answer the original task yet.
# Extract and compress only the information needed for program verification and loop invariant generation/revision.
# Keep variable names, loop structure, control-flow facts, IR/CFG/loop-tree facts, candidate invariants, failure type, and counterexamples if present.
# Avoid natural-language filler.

# ### First Part Of Original Prompt ###
# {first_part}

# ### Required Output ###
# Return a concise technical summary that can be used together with the second part of the original prompt.
# """


# def build_long_prompt_final_request(first_part_summary: str, second_part: str) -> str:
#     return f"""
# The original prompt was too long and has been sent in two passes.
# Use the summary of the first part and the exact second part below to answer the original task.
# Your final answer must follow the response format requested by the original prompt.

# ### Summary Of First Part ###
# {first_part_summary}

# ### Second Part Of Original Prompt ###
# {second_part}

# ### Final Answer ###
# Now produce the final response for the original task.
# """


# def call_llm_with_timeout(prompt: str, model: str, content: str, timeout_seconds: float) -> str:
#     if timeout_seconds <= 0:
#         raise TimeoutError("No time left for LLM call.")

#     context = mp.get_context("spawn")
#     output_queue = context.Queue()
#     process = context.Process(target=_llm_worker, args=(prompt, model, content, output_queue))
#     process.start()
#     process.join(timeout_seconds)

#     if process.is_alive():
#         process.terminate()
#         process.join()
#         raise TimeoutError(f"LLM call exceeded {timeout_seconds:.1f} seconds.")

#     try:
#         status, payload = output_queue.get_nowait()
#     except queue.Empty as exc:
#         raise RuntimeError("LLM process exited without returning a response.") from exc

#     if status == "ok":
#         return payload
#     raise RuntimeError(payload)


# def call_llm_with_context_limit(prompt: str, model: str, content: str, timeout_seconds: float) -> str:
#     input_tokens = estimate_chat_input_tokens(prompt, content)
#     usable_context_tokens = MAX_LLM_CONTEXT_TOKENS - LLM_CONTEXT_SAFETY_TOKENS
#     if input_tokens <= usable_context_tokens:
#         return call_llm_with_timeout(prompt, model, content, timeout_seconds)

#     first_part, second_part = split_text_for_two_passes(prompt)
#     summary_prompt = build_long_prompt_summary_request(first_part)
#     summary_tokens = estimate_chat_input_tokens(summary_prompt, content)
#     if summary_tokens > usable_context_tokens:
#         raise RuntimeError(
#             "Prompt is too long even after splitting for the first pass: "
#             f"estimated {summary_tokens} tokens, limit {usable_context_tokens}."
#         )

#     split_start = time.monotonic()
#     first_part_summary = call_llm_with_timeout(summary_prompt, model, content, timeout_seconds)
#     first_part_summary = trim_to_token_budget(first_part_summary, LONG_PROMPT_SUMMARY_TOKEN_BUDGET)

#     time_left = timeout_seconds - (time.monotonic() - split_start)
#     if time_left <= 0:
#         raise TimeoutError("No time left for final LLM call after long prompt summary.")

#     final_prompt = build_long_prompt_final_request(first_part_summary, second_part)
#     final_tokens = estimate_chat_input_tokens(final_prompt, content)
#     if final_tokens > usable_context_tokens:
#         first_part_summary = trim_to_token_budget(first_part_summary, LONG_PROMPT_SUMMARY_TOKEN_BUDGET // 2)
#         final_prompt = build_long_prompt_final_request(first_part_summary, second_part)
#         final_tokens = estimate_chat_input_tokens(final_prompt, content)

#     if final_tokens > usable_context_tokens:
#         raise RuntimeError(
#             "Prompt is too long even after two-pass compression: "
#             f"estimated {final_tokens} tokens, limit {usable_context_tokens}."
#         )

#     return call_llm_with_timeout(final_prompt, model, content, time_left)


# def result_log_path(model: str, dataset: str, c_file: Path) -> Path:
#     dataset_dir = RESULT_DIR / model / dataset
#     dataset_dir.mkdir(parents=True, exist_ok=True)
#     return dataset_dir / f"{c_file.name}.txt"


# def has_successful_record(log_path: Path) -> bool:
#     return log_path.exists() and SUCCESS_MARKER in read_text(log_path)


# def should_skip_program(model: str, dataset: str, c_file: Path) -> bool:
#     log_path = RESULT_DIR / model / dataset / f"{c_file.name}.txt"
#     return has_successful_record(log_path)


# def append_log(log_path: Path, message: str) -> None:
#     with log_path.open("a", encoding="utf-8") as file:
#         file.write(message)
#         if not message.endswith("\n"):
#             file.write("\n")


# def overwrite_log(log_path: Path, message: str) -> None:
#     with log_path.open("w", encoding="utf-8") as file:
#         file.write(message)
#         if not message.endswith("\n"):
#             file.write("\n")


# def remaining_time(start_time: float, timeout_seconds: int) -> float:
#     return max(0.0, timeout_seconds - (time.monotonic() - start_time))


# def verify_candidate(smt_path: Path, candidate_invariant: str) -> tuple[Optional[str], bool, str, Optional[str]]:
#     from verification.smt_test import verify_invariant

#     smt_invariant = convert_c_assert_to_smtlib2(candidate_invariant)

#     if smt_invariant.strip() == "(assert = (0 0))":
#         return "Invariant conversion to SMT-LIB2 failed.", False, smt_invariant,None


#     counterexample, istrue, failure_type = verify_invariant(str(smt_path), smt_invariant)
#     return counterexample, bool(istrue), smt_invariant, failure_type


# def process_program(
#     c_file: Path,
#     model: str,
#     dataset: str,
#     program_info_dir: Path,
#     smt_dir: Path,
#     max_iterations: int,
#     timeout_seconds: int,
# ) -> None:
#     if should_skip_program(model, dataset, c_file):
#         print(f"Skip {c_file.name}: already verified successfully by {model}.")
#         return

#     log_path = result_log_path(model, dataset, c_file)
#     run_start = time.monotonic()
#     overwrite_log(
#         log_path,
#         (
#             "=" * 80
#             + f"\nModel: {model}\n"
#             + f"Dataset: {dataset}\n"
#             + f"Begin {c_file.name}...\n"
#         ),
#     )

#     try:
#         code = read_text(c_file)
#         program_info = load_program_info(program_info_dir, c_file.stem)
#         smt_path = smt_dir / f"{c_file.name}.smt"
#         if not smt_path.is_file():
#             raise FileNotFoundError(f"Missing SMT file: {smt_path}")

#         prompt = prompt_gen(code, program_info)
#         counterexample = None

#         for iteration in range(1, max_iterations + 1):
#             time_left = remaining_time(run_start, timeout_seconds)
#             if time_left <= 0:
#                 append_log(log_path, f"Timeout: exceeded {timeout_seconds}s without success.")
#                 print(f"Timeout {c_file.name}.")
#                 return

#             append_log(log_path, ITERATION_SEPARATOR)
#             append_log(log_path, f"Iteration Num. : {iteration}")
#             response = call_llm_with_context_limit(prompt, model, CONTENT, time_left)
#             candidate_invariant = extract_candidate_invariant(response)
#             append_log(log_path, f"Candidate Invariant:\n{candidate_invariant}")
#             candidate_invariant_smtlib2 = convert_c_assert_to_smtlib2(candidate_invariant)
#             append_log(log_path, f"Convert to SMT-Lib2:\n{candidate_invariant_smtlib2}")

#             counterexample, istrue, smt_invariant, failure_type = verify_candidate(smt_path, candidate_invariant)
#             append_log(log_path, f"Verification:\n{smt_invariant}")

#             if istrue:
#                 total_time = time.monotonic() - run_start
#                 append_log(log_path, SUCCESS_MARKER)
#                 append_log(log_path, f"the total time cost:{total_time:.2f}s")
#                 print(f"Verified {c_file.name} in {total_time:.2f}s.")
#                 return

#             counterexample_text = counterexample or "Verifier returned False without a counterexample."
#             failure_type_text = failure_type or "UNKNOWN_FAILURE"
#             append_log(log_path, f"Failure Type: {failure_type_text}")
#             append_log(log_path, f"Verifiy Failed , the CounterExample :\n{counterexample_text}")
#             prompt = prompt_rev(candidate_invariant, code, failure_type_text, counterexample_text)

#         total_time = time.monotonic() - run_start
#         append_log(log_path, f"Reach max iteration limit: {max_iterations}")
#         append_log(log_path, f"the total time cost:{total_time:.2f}s")
#         print(f"Failed {c_file.name}: reached max iterations.")
#     except TimeoutError as exc:
#         append_log(log_path, f"Timeout: {exc}")
#         append_log(log_path, f"the total time cost:{time.monotonic() - run_start:.2f}s")
#         print(f"Timeout {c_file.name}: {exc}")
#     except Exception as exc:
#         append_log(log_path, f"Error: {repr(exc)}")
#         append_log(log_path, f"the total time cost:{time.monotonic() - run_start:.2f}s")
#         print(f"Error {c_file.name}: {exc}")


# def parse_args() -> argparse.Namespace:
#     parser = argparse.ArgumentParser(
#         description="Generate and verify loop invariants for SV-comp C programs."
#     )
#     parser.add_argument("--model", default=MODEL, help="LLM model name.")
#     parser.add_argument("--dataset", default=DEFAULT_DATASET, help="Dataset name under Benchmarks/complex_code/c.")
#     parser.add_argument(
#         "--smt-dataset",
#         default=None,
#         help="Dataset folder under Benchmarks/complex_code/c_smt2. Defaults to --dataset.",
#     )
#     parser.add_argument("--max-iterations", type=int, default=MAX_ITERATIONS)
#     parser.add_argument("--timeout", type=int, default=TIMEOUT_SECONDS, help="Timeout per C file in seconds.")
#     return parser.parse_args()


# def main() -> None:
#     args = parse_args()
#     benchmark_dir = BENCHMARK_ROOT / args.dataset
#     program_info_dir = PROGRAM_INFO_ROOT / args.dataset
#     smt_dataset = args.smt_dataset or (DEFAULT_SMT_DATASET if args.dataset == DEFAULT_DATASET else args.dataset)
#     smt_dir = SMT_ROOT / smt_dataset

#     c_files = list_c_files(benchmark_dir)
#     if not c_files:
#         raise FileNotFoundError(f"No C files found in {benchmark_dir}")

#     print(f"Found {len(c_files)} C files in dataset {args.dataset}.")
#     for c_file in c_files:
#         process_program(
#             c_file,
#             args.model,
#             args.dataset,
#             program_info_dir,
#             smt_dir,
#             args.max_iterations,
#             args.timeout,
#         )


# if __name__ == "__main__":
#     mp.freeze_support()
#     main()

# # from __future__ import annotations

# # import argparse
# # import json
# # import multiprocessing as mp
# # import queue
# # import re
# # import sys
# # import time
# # from pathlib import Path
# # from typing import Optional
# # from chat_with_llm.convert_new import convert_c_assert_to_smtlib2
# # from chat_with_llm.spc_inputprompt import chat_with_LLM, prompt_gen, prompt_rev


# # PROJECT_ROOT = Path(__file__).resolve().parent
# # DEFAULT_DATASET = "benchmark_300_c"
# # DEFAULT_SMT_DATASET = "benchmark_300_c"
# # BENCHMARK_ROOT = PROJECT_ROOT / "Benchmarks" / "complex_code" / "c" 
# # PROGRAM_INFO_ROOT = (
# #     PROJECT_ROOT
# #     / "program_inforamtion"
# #     / "clang_ast_ir_project_graphviz_optional_fixed"
# #     / "output"
# #     / "complex_code"
# #     / "c"
# # )
# # SMT_ROOT = PROJECT_ROOT / "Benchmarks" / "complex_code" / "c_smt2"
# # RESULT_DIR = PROJECT_ROOT / "result"

# # MODEL = "gpt-4o"
# # MAX_ITERATIONS = 20
# # TIMEOUT_SECONDS = 300
# # CONTENT = (
# #     "You are an expert in program verification and loop invariant reasoning, "
# #     "proficient in C language semantics, Hoare logic, inductive loop invariants, "
# #     "SMT-LIB2 constraint modeling, and Z3 counterexample analysis."
# # )
# # ITERATION_SEPARATOR = "-" * 113
# # SUCCESS_MARKER = "Verification Successfully"


# # if str(PROJECT_ROOT) not in sys.path:
# #     sys.path.insert(0, str(PROJECT_ROOT))


# # def natural_key(path: Path) -> tuple:
# #     parts = re.split(r"(\d+)", path.stem)
# #     return tuple(int(part) if part.isdigit() else part.lower() for part in parts)


# # def list_c_files(benchmark_dir: Path) -> list[Path]:
# #     return sorted(
# #         (path for path in benchmark_dir.glob("*.c") if path.is_file()),
# #         key=natural_key,
# #     )


# # def read_text(path: Path) -> str:
# #     return path.read_text(encoding="utf-8", errors="replace")


# # def read_json_as_string(path: Path) -> str:
# #     text = read_text(path)
# #     try:
# #         data = json.loads(text)
# #         return json.dumps(data, ensure_ascii=False, indent=2)
# #     except json.JSONDecodeError:
# #         return text


# # def find_required_json(folder: Path, suffix: str) -> Path:
# #     matches = sorted(folder.glob(f"*{suffix}"), key=natural_key)
# #     if not matches:
# #         raise FileNotFoundError(f"Missing {suffix} in {folder}")
# #     return matches[0]


# # def load_program_info(program_info_dir: Path, program_number: str) -> str:
# #     from program_inforamtion.program_information_conbine import program_info_conbine

# #     info_folder = program_info_dir / program_number
# #     if not info_folder.is_dir():
# #         raise FileNotFoundError(f"Missing program information folder: {info_folder}")

# #     ast = read_json_as_string(find_required_json(info_folder, ".ast.json"))
# #     cfg = read_json_as_string(find_required_json(info_folder, ".cfg.json"))
# #     ir = read_json_as_string(find_required_json(info_folder, ".ir.json"))
# #     looptree = read_json_as_string(find_required_json(info_folder, ".looptree.json"))
# #     return program_info_conbine(ast, cfg, ir, looptree)


# # def extract_balanced_assert(text: str, start: int) -> Optional[str]:
# #     assert_pos = text.find("assert", start)
# #     if assert_pos == -1:
# #         return None

# #     open_pos = text.find("(", assert_pos)
# #     if open_pos == -1:
# #         return None

# #     depth = 0
# #     for index in range(open_pos, len(text)):
# #         char = text[index]
# #         if char == "(":
# #             depth += 1
# #         elif char == ")":
# #             depth -= 1
# #             if depth == 0:
# #                 invariant = text[assert_pos : index + 1].strip()
# #                 return invariant.rstrip(";")
# #     return None


# # def parse_json_like_invariant(text: str) -> Optional[str]:
# #     candidates = [text]
# #     candidates.extend(re.findall(r"```(?:json)?\s*(.*?)```", text, flags=re.DOTALL | re.IGNORECASE))

# #     for candidate in candidates:
# #         stripped = candidate.strip()
# #         json_candidates = [stripped]
# #         if stripped.startswith('"invariant"'):
# #             json_candidates.append("{" + stripped.rstrip(",") + "}")

# #         for json_text in json_candidates:
# #             try:
# #                 data = json.loads(json_text)
# #             except json.JSONDecodeError:
# #                 continue
# #             if isinstance(data, dict) and data.get("invariant"):
# #                 invariant = str(data["invariant"]).strip()
# #                 if invariant.startswith("assert"):
# #                     return invariant.rstrip(";")

# #     match = re.search(r'"invariant"\s*:\s*', text)
# #     if match:
# #         invariant = extract_balanced_assert(text, match.end())
# #         if invariant:
# #             return invariant

# #     return extract_balanced_assert(text, 0)


# # def extract_candidate_invariant(response: str) -> str:
# #     invariant = parse_json_like_invariant(response)
# #     if not invariant:
# #         raise ValueError("No candidate invariant found in LLM response.")
# #     if not invariant.startswith("assert"):
# #         invariant = f"assert({invariant})"
# #     return invariant.rstrip(";")


# # def _llm_worker(prompt: str, model: str, content: str, output_queue: mp.Queue) -> None:
# #     try:
# #         output_queue.put(("ok", chat_with_LLM(prompt, model, content)))
# #     except Exception as exc:
# #         output_queue.put(("error", repr(exc)))


# # def call_llm_with_timeout(prompt: str, model: str, content: str, timeout_seconds: float) -> str:
# #     if timeout_seconds <= 0:
# #         raise TimeoutError("No time left for LLM call.")

# #     context = mp.get_context("spawn")
# #     output_queue = context.Queue()
# #     process = context.Process(target=_llm_worker, args=(prompt, model, content, output_queue))
# #     process.start()
# #     process.join(timeout_seconds)

# #     if process.is_alive():
# #         process.terminate()
# #         process.join()
# #         raise TimeoutError(f"LLM call exceeded {timeout_seconds:.1f} seconds.")

# #     try:
# #         status, payload = output_queue.get_nowait()
# #     except queue.Empty as exc:
# #         raise RuntimeError("LLM process exited without returning a response.") from exc

# #     if status == "ok":
# #         return payload
# #     raise RuntimeError(payload)


# # def result_log_path(model: str, dataset: str, c_file: Path) -> Path:
# #     dataset_dir = RESULT_DIR / model / dataset
# #     dataset_dir.mkdir(parents=True, exist_ok=True)
# #     return dataset_dir / f"{c_file.name}.txt"


# # def has_successful_record(log_path: Path) -> bool:
# #     return log_path.exists() and SUCCESS_MARKER in read_text(log_path)


# # def should_skip_program(model: str, dataset: str, c_file: Path) -> bool:
# #     log_path = RESULT_DIR / model / dataset / f"{c_file.name}.txt"
# #     return has_successful_record(log_path)


# # def append_log(log_path: Path, message: str) -> None:
# #     with log_path.open("a", encoding="utf-8") as file:
# #         file.write(message)
# #         if not message.endswith("\n"):
# #             file.write("\n")


# # def overwrite_log(log_path: Path, message: str) -> None:
# #     with log_path.open("w", encoding="utf-8") as file:
# #         file.write(message)
# #         if not message.endswith("\n"):
# #             file.write("\n")


# # def remaining_time(start_time: float, timeout_seconds: int) -> float:
# #     return max(0.0, timeout_seconds - (time.monotonic() - start_time))


# # def verify_candidate(smt_path: Path, candidate_invariant: str) -> tuple[Optional[str], bool, str, Optional[str]]:
# #     from verification.smt_test import verify_invariant

# #     smt_invariant = convert_c_assert_to_smtlib2(candidate_invariant)

# #     if smt_invariant.strip() == "(assert = (0 0))":
# #         return "Invariant conversion to SMT-LIB2 failed.", False, smt_invariant,None


# #     counterexample, istrue, failure_type = verify_invariant(str(smt_path), smt_invariant)
# #     return counterexample, bool(istrue), smt_invariant, failure_type


# # def process_program(
# #     c_file: Path,
# #     model: str,
# #     dataset: str,
# #     program_info_dir: Path,
# #     smt_dir: Path,
# #     max_iterations: int,
# #     timeout_seconds: int,
# # ) -> None:
# #     if should_skip_program(model, dataset, c_file):
# #         print(f"Skip {c_file.name}: already verified successfully by {model}.")
# #         return

# #     log_path = result_log_path(model, dataset, c_file)
# #     run_start = time.monotonic()
# #     overwrite_log(
# #         log_path,
# #         (
# #             "=" * 80
# #             + f"\nModel: {model}\n"
# #             + f"Dataset: {dataset}\n"
# #             + f"Begin {c_file.name}...\n"
# #         ),
# #     )

# #     try:
# #         code = read_text(c_file)
# #         program_info = load_program_info(program_info_dir, c_file.stem)
# #         smt_path = smt_dir / f"{c_file.name}.smt"
# #         if not smt_path.is_file():
# #             raise FileNotFoundError(f"Missing SMT file: {smt_path}")

# #         prompt = prompt_gen(code, program_info)
# #         counterexample = None

# #         for iteration in range(1, max_iterations + 1):
# #             time_left = remaining_time(run_start, timeout_seconds)
# #             if time_left <= 0:
# #                 append_log(log_path, f"Timeout: exceeded {timeout_seconds}s without success.")
# #                 print(f"Timeout {c_file.name}.")
# #                 return

# #             append_log(log_path, ITERATION_SEPARATOR)
# #             append_log(log_path, f"Iteration Num. : {iteration}")
# #             response = call_llm_with_timeout(prompt, model, CONTENT, time_left)
# #             candidate_invariant = extract_candidate_invariant(response)
# #             append_log(log_path, f"Candidate Invariant:\n{candidate_invariant}")
# #             candidate_invariant_smtlib2 = convert_c_assert_to_smtlib2(candidate_invariant)
# #             append_log(log_path, f"Convert to SMT-Lib2:\n{candidate_invariant_smtlib2}")

# #             counterexample, istrue, smt_invariant, failure_type = verify_candidate(smt_path, candidate_invariant)
# #             append_log(log_path, f"Verification:\n{smt_invariant}")

# #             if istrue:
# #                 total_time = time.monotonic() - run_start
# #                 append_log(log_path, SUCCESS_MARKER)
# #                 append_log(log_path, f"the total time cost:{total_time:.2f}s")
# #                 print(f"Verified {c_file.name} in {total_time:.2f}s.")
# #                 return

# #             counterexample_text = counterexample or "Verifier returned False without a counterexample."
# #             failure_type_text = failure_type or "UNKNOWN_FAILURE"
# #             append_log(log_path, f"Failure Type: {failure_type_text}")
# #             append_log(log_path, f"Verifiy Failed , the CounterExample :\n{counterexample_text}")
# #             prompt = prompt_rev(candidate_invariant, code, failure_type_text, counterexample_text)

# #         total_time = time.monotonic() - run_start
# #         append_log(log_path, f"Reach max iteration limit: {max_iterations}")
# #         append_log(log_path, f"the total time cost:{total_time:.2f}s")
# #         print(f"Failed {c_file.name}: reached max iterations.")
# #     except TimeoutError as exc:
# #         append_log(log_path, f"Timeout: {exc}")
# #         append_log(log_path, f"the total time cost:{time.monotonic() - run_start:.2f}s")
# #         print(f"Timeout {c_file.name}: {exc}")
# #     except Exception as exc:
# #         append_log(log_path, f"Error: {repr(exc)}")
# #         append_log(log_path, f"the total time cost:{time.monotonic() - run_start:.2f}s")
# #         print(f"Error {c_file.name}: {exc}")


# # def parse_args() -> argparse.Namespace:
# #     parser = argparse.ArgumentParser(
# #         description="Generate and verify loop invariants for SV-comp C programs."
# #     )
# #     parser.add_argument("--model", default=MODEL, help="LLM model name.")
# #     parser.add_argument("--dataset", default=DEFAULT_DATASET, help="Dataset name under Benchmarks/complex_code/c.")
# #     parser.add_argument(
# #         "--smt-dataset",
# #         default=None,
# #         help="Dataset folder under Benchmarks/complex_code/c_smt2. Defaults to --dataset.",
# #     )
# #     parser.add_argument("--max-iterations", type=int, default=MAX_ITERATIONS)
# #     parser.add_argument("--timeout", type=int, default=TIMEOUT_SECONDS, help="Timeout per C file in seconds.")
# #     return parser.parse_args()


# # def main() -> None:
# #     args = parse_args()
# #     benchmark_dir = BENCHMARK_ROOT / args.dataset
# #     program_info_dir = PROGRAM_INFO_ROOT / args.dataset
# #     smt_dataset = args.smt_dataset or (DEFAULT_SMT_DATASET if args.dataset == DEFAULT_DATASET else args.dataset)
# #     smt_dir = SMT_ROOT / smt_dataset

# #     c_files = list_c_files(benchmark_dir)
# #     if not c_files:
# #         raise FileNotFoundError(f"No C files found in {benchmark_dir}")

# #     print(f"Found {len(c_files)} C files in dataset {args.dataset}.")
# #     for c_file in c_files:
# #         process_program(
# #             c_file,
# #             args.model,
# #             args.dataset,
# #             program_info_dir,
# #             smt_dir,
# #             args.max_iterations,
# #             args.timeout,
# #         )


# # if __name__ == "__main__":
# #     mp.freeze_support()
# #     main()
# # # from __future__ import annotations

# # # import argparse
# # # import json
# # # import multiprocessing as mp
# # # import queue
# # # import re
# # # import sys
# # # import time
# # # from pathlib import Path
# # # from typing import Optional
# # # from chat_with_llm.convert_new import convert_c_assert_to_smtlib2
# # # from chat_with_llm.spc_inputprompt import chat_with_LLM, prompt_gen, prompt_rev


# # # PROJECT_ROOT = Path(__file__).resolve().parent
# # # # BENCHMARK_DIR = PROJECT_ROOT / "Benchmarks" / "complex_code" / "c" / "SV-comp"
# # # BENCHMARK_DIR = PROJECT_ROOT / "Benchmarks" / "complex_code" / "c" / "benchmark_100_c"
# # # PROGRAM_INFO_DIR = (
# # #     PROJECT_ROOT
# # #     / "program_inforamtion"
# # #     / "clang_ast_ir_project_graphviz_optional_fixed"
# # #     / "output"
# # #     / "complex_code"
# # #     / "c"
# # #     / "benchmark_100_c"
# # #     # / "SV-comp"
# # # )
# # # # SMT_DIR = PROJECT_ROOT / "Benchmarks" / "complex_code" / "c_smt2" / "SV-Comp"
# # # SMT_DIR = PROJECT_ROOT / "Benchmarks" / "complex_code" / "c_smt2" / "benchmark_100_c"
# # # RESULT_DIR = PROJECT_ROOT / "result"

# # # MODEL = "gpt-4o"
# # # MAX_ITERATIONS = 20
# # # TIMEOUT_SECONDS = 300
# # # CONTENT = (
# # #     "You are an expert in program verification and loop invariant reasoning, "
# # #     "proficient in C language semantics, Hoare logic, inductive loop invariants, "
# # #     "SMT-LIB2 constraint modeling, and Z3 counterexample analysis."
# # # )
# # # ITERATION_SEPARATOR = "-" * 113
# # # SUCCESS_MARKER = "Verification Successfully"


# # # if str(PROJECT_ROOT) not in sys.path:
# # #     sys.path.insert(0, str(PROJECT_ROOT))


# # # def natural_key(path: Path) -> tuple:
# # #     parts = re.split(r"(\d+)", path.stem)
# # #     return tuple(int(part) if part.isdigit() else part.lower() for part in parts)


# # # def list_c_files(benchmark_dir: Path) -> list[Path]:
# # #     return sorted(
# # #         (path for path in benchmark_dir.glob("*.c") if path.is_file()),
# # #         key=natural_key,
# # #     )


# # # def read_text(path: Path) -> str:
# # #     return path.read_text(encoding="utf-8", errors="replace")


# # # def read_json_as_string(path: Path) -> str:
# # #     text = read_text(path)
# # #     try:
# # #         data = json.loads(text)
# # #         return json.dumps(data, ensure_ascii=False, indent=2)
# # #     except json.JSONDecodeError:
# # #         return text


# # # def find_required_json(folder: Path, suffix: str) -> Path:
# # #     matches = sorted(folder.glob(f"*{suffix}"), key=natural_key)
# # #     if not matches:
# # #         raise FileNotFoundError(f"Missing {suffix} in {folder}")
# # #     return matches[0]


# # # def load_program_info(program_number: str) -> str:
# # #     from program_inforamtion.program_information_conbine import program_info_conbine

# # #     info_folder = PROGRAM_INFO_DIR / program_number
# # #     if not info_folder.is_dir():
# # #         raise FileNotFoundError(f"Missing program information folder: {info_folder}")

# # #     ast = read_json_as_string(find_required_json(info_folder, ".ast.json"))
# # #     cfg = read_json_as_string(find_required_json(info_folder, ".cfg.json"))
# # #     ir = read_json_as_string(find_required_json(info_folder, ".ir.json"))
# # #     looptree = read_json_as_string(find_required_json(info_folder, ".looptree.json"))
# # #     return program_info_conbine(ast, cfg, ir, looptree)


# # # def extract_balanced_assert(text: str, start: int) -> Optional[str]:
# # #     assert_pos = text.find("assert", start)
# # #     if assert_pos == -1:
# # #         return None

# # #     open_pos = text.find("(", assert_pos)
# # #     if open_pos == -1:
# # #         return None

# # #     depth = 0
# # #     for index in range(open_pos, len(text)):
# # #         char = text[index]
# # #         if char == "(":
# # #             depth += 1
# # #         elif char == ")":
# # #             depth -= 1
# # #             if depth == 0:
# # #                 invariant = text[assert_pos : index + 1].strip()
# # #                 return invariant.rstrip(";")
# # #     return None


# # # def parse_json_like_invariant(text: str) -> Optional[str]:
# # #     candidates = [text]
# # #     candidates.extend(re.findall(r"```(?:json)?\s*(.*?)```", text, flags=re.DOTALL | re.IGNORECASE))

# # #     for candidate in candidates:
# # #         stripped = candidate.strip()
# # #         json_candidates = [stripped]
# # #         if stripped.startswith('"invariant"'):
# # #             json_candidates.append("{" + stripped.rstrip(",") + "}")

# # #         for json_text in json_candidates:
# # #             try:
# # #                 data = json.loads(json_text)
# # #             except json.JSONDecodeError:
# # #                 continue
# # #             if isinstance(data, dict) and data.get("invariant"):
# # #                 invariant = str(data["invariant"]).strip()
# # #                 if invariant.startswith("assert"):
# # #                     return invariant.rstrip(";")

# # #     match = re.search(r'"invariant"\s*:\s*', text)
# # #     if match:
# # #         invariant = extract_balanced_assert(text, match.end())
# # #         if invariant:
# # #             return invariant

# # #     return extract_balanced_assert(text, 0)


# # # def extract_candidate_invariant(response: str) -> str:
# # #     invariant = parse_json_like_invariant(response)
# # #     if not invariant:
# # #         raise ValueError("No candidate invariant found in LLM response.")
# # #     if not invariant.startswith("assert"):
# # #         invariant = f"assert({invariant})"
# # #     return invariant.rstrip(";")


# # # def _llm_worker(prompt: str, model: str, content: str, output_queue: mp.Queue) -> None:
# # #     try:
# # #         output_queue.put(("ok", chat_with_LLM(prompt, model, content)))
# # #     except Exception as exc:
# # #         output_queue.put(("error", repr(exc)))


# # # def call_llm_with_timeout(prompt: str, model: str, content: str, timeout_seconds: float) -> str:
# # #     if timeout_seconds <= 0:
# # #         raise TimeoutError("No time left for LLM call.")

# # #     context = mp.get_context("spawn")
# # #     output_queue = context.Queue()
# # #     process = context.Process(target=_llm_worker, args=(prompt, model, content, output_queue))
# # #     process.start()
# # #     process.join(timeout_seconds)

# # #     if process.is_alive():
# # #         process.terminate()
# # #         process.join()
# # #         raise TimeoutError(f"LLM call exceeded {timeout_seconds:.1f} seconds.")

# # #     try:
# # #         status, payload = output_queue.get_nowait()
# # #     except queue.Empty as exc:
# # #         raise RuntimeError("LLM process exited without returning a response.") from exc

# # #     if status == "ok":
# # #         return payload
# # #     raise RuntimeError(payload)


# # # def result_log_path(model: str, c_file: Path) -> Path:
# # #     model_dir = RESULT_DIR / model
# # #     model_dir.mkdir(parents=True, exist_ok=True)
# # #     return model_dir / f"{c_file.name}.txt"


# # # def has_successful_record(log_path: Path) -> bool:
# # #     return log_path.exists() and SUCCESS_MARKER in read_text(log_path)


# # # def should_skip_program(model: str, c_file: Path) -> bool:
# # #     log_path = RESULT_DIR / model / f"{c_file.name}.txt"
# # #     return has_successful_record(log_path)


# # # def append_log(log_path: Path, message: str) -> None:
# # #     with log_path.open("a", encoding="utf-8") as file:
# # #         file.write(message)
# # #         if not message.endswith("\n"):
# # #             file.write("\n")


# # # def overwrite_log(log_path: Path, message: str) -> None:
# # #     with log_path.open("w", encoding="utf-8") as file:
# # #         file.write(message)
# # #         if not message.endswith("\n"):
# # #             file.write("\n")


# # # def remaining_time(start_time: float, timeout_seconds: int) -> float:
# # #     return max(0.0, timeout_seconds - (time.monotonic() - start_time))


# # # def verify_candidate(smt_path: Path, candidate_invariant: str) -> tuple[Optional[str], bool, str, Optional[str]]:
# # #     from verification.smt_test import verify_invariant

# # #     smt_invariant = convert_c_assert_to_smtlib2(candidate_invariant)

# # #     if smt_invariant.strip() == "(assert = (0 0))":
# # #         return "Invariant conversion to SMT-LIB2 failed.", False, smt_invariant,None


# # #     counterexample, istrue, failure_type = verify_invariant(str(smt_path), smt_invariant)
# # #     return counterexample, bool(istrue), smt_invariant, failure_type


# # # def process_program(c_file: Path, model: str, max_iterations: int, timeout_seconds: int) -> None:
# # #     if should_skip_program(model, c_file):
# # #         print(f"Skip {c_file.name}: already verified successfully by {model}.")
# # #         return

# # #     log_path = result_log_path(model, c_file)
# # #     run_start = time.monotonic()
# # #     overwrite_log(
# # #         log_path,
# # #         (
# # #             "=" * 80
# # #             + f"\nModel: {model}\n"
# # #             + f"Begin {c_file.name}...\n"
# # #         ),
# # #     )

# # #     try:
# # #         code = read_text(c_file)
# # #         program_info = load_program_info(c_file.stem)
# # #         smt_path = SMT_DIR / f"{c_file.name}.smt"
# # #         if not smt_path.is_file():
# # #             raise FileNotFoundError(f"Missing SMT file: {smt_path}")

# # #         prompt = prompt_gen(code, program_info)
# # #         counterexample = None

# # #         for iteration in range(1, max_iterations + 1):
# # #             time_left = remaining_time(run_start, timeout_seconds)
# # #             if time_left <= 0:
# # #                 append_log(log_path, f"Timeout: exceeded {timeout_seconds}s without success.")
# # #                 print(f"Timeout {c_file.name}.")
# # #                 return

# # #             append_log(log_path, ITERATION_SEPARATOR)
# # #             append_log(log_path, f"Iteration Num. : {iteration}")
# # #             response = call_llm_with_timeout(prompt, model, CONTENT, time_left)
# # #             candidate_invariant = extract_candidate_invariant(response)
# # #             append_log(log_path, f"Candidate Invariant:\n{candidate_invariant}")
# # #             candidate_invariant_smtlib2 = convert_c_assert_to_smtlib2(candidate_invariant)
# # #             append_log(log_path, f"Convert to SMT-Lib2:\n{candidate_invariant_smtlib2}")

# # #             counterexample, istrue, smt_invariant, failure_type = verify_candidate(smt_path, candidate_invariant)
# # #             append_log(log_path, f"Verification:\n{smt_invariant}")

# # #             if istrue:
# # #                 total_time = time.monotonic() - run_start
# # #                 append_log(log_path, SUCCESS_MARKER)
# # #                 append_log(log_path, f"the total time cost:{total_time:.2f}s")
# # #                 print(f"Verified {c_file.name} in {total_time:.2f}s.")
# # #                 return

# # #             counterexample_text = counterexample or "Verifier returned False without a counterexample."
# # #             failure_type_text = failure_type or "UNKNOWN_FAILURE"
# # #             append_log(log_path, f"Failure Type: {failure_type_text}")
# # #             append_log(log_path, f"Verifiy Failed , the CounterExample :\n{counterexample_text}")
# # #             prompt = prompt_rev(candidate_invariant, code, failure_type_text, counterexample_text)

# # #         total_time = time.monotonic() - run_start
# # #         append_log(log_path, f"Reach max iteration limit: {max_iterations}")
# # #         append_log(log_path, f"the total time cost:{total_time:.2f}s")
# # #         print(f"Failed {c_file.name}: reached max iterations.")
# # #     except TimeoutError as exc:
# # #         append_log(log_path, f"Timeout: {exc}")
# # #         append_log(log_path, f"the total time cost:{time.monotonic() - run_start:.2f}s")
# # #         print(f"Timeout {c_file.name}: {exc}")
# # #     except Exception as exc:
# # #         append_log(log_path, f"Error: {repr(exc)}")
# # #         append_log(log_path, f"the total time cost:{time.monotonic() - run_start:.2f}s")
# # #         print(f"Error {c_file.name}: {exc}")


# # # def parse_args() -> argparse.Namespace:
# # #     parser = argparse.ArgumentParser(
# # #         # description="Generate and verify loop invariants for SV-comp C programs."
# # #         description="Generate and verify loop invariants for benchmark_100_c C programs."
# # #     )
# # #     parser.add_argument("--model", default=MODEL, help="LLM model name.")
# # #     parser.add_argument("--max-iterations", type=int, default=MAX_ITERATIONS)
# # #     parser.add_argument("--timeout", type=int, default=TIMEOUT_SECONDS, help="Timeout per C file in seconds.")
# # #     return parser.parse_args()


# # # def main() -> None:
# # #     args = parse_args()
# # #     c_files = list_c_files(BENCHMARK_DIR)
# # #     if not c_files:
# # #         raise FileNotFoundError(f"No C files found in {BENCHMARK_DIR}")

# # #     print(f"Found {len(c_files)} C files.")
# # #     for c_file in c_files:
# # #         process_program(c_file, args.model, args.max_iterations, args.timeout)


# # # if __name__ == "__main__":
# # #     mp.freeze_support()
# # #     main()
