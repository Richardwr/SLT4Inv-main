import argparse
import re
from dataclasses import dataclass, field
from pathlib import Path
from typing import Dict, List, Optional


SUCCESS_MARK = "Verification Successfully"
TIME_PATTERN = re.compile(
    r"the\s+total\s+time\s+cost\s*:\s*([0-9]+(?:\.[0-9]+)?)\s*([a-zA-Z]*)",
    re.IGNORECASE,
)
PROGRAM_FILE_PATTERN = re.compile(r"^([0-9]+)\.c(?:\.txt)?$")
DATASET_PARTS = (
    ("SV-comp", 1, 74),
    ("Course_homework", 75, 194),
    ("Github", 195, 230),
    ("GPT-generation", 231, 388),
)
ITERATION_PATTERN = re.compile(
    r"Iteration\s+Num\.?\s*:\s*([0-9]+)",
    re.IGNORECASE,
)


@dataclass
class SuccessfulFile:
    path: Path
    time_seconds: Optional[float]
    iteration_count: Optional[int]


@dataclass
class ModelStats:
    total_files: int = 0
    successful_files: List[SuccessfulFile] = field(default_factory=list)
    missing_time_files: List[Path] = field(default_factory=list)
    unreadable_files: List[Path] = field(default_factory=list)

    @property
    def success_count(self) -> int:
        return len(self.successful_files)

    @property
    def parsed_times(self) -> List[float]:
        return [
            item.time_seconds
            for item in self.successful_files
            if item.time_seconds is not None
        ]

    @property
    def parsed_iterations(self) -> List[int]:
        return [
            item.iteration_count
            for item in self.successful_files
            if item.iteration_count is not None
        ]

    @property
    def average_time(self) -> Optional[float]:
        times = self.parsed_times
        if not times:
            return None
        return sum(times) / len(times)

    @property
    def total_success_time(self) -> float:
        return sum(self.parsed_times)

    @property
    def average_iterations(self) -> Optional[float]:
        iterations = self.parsed_iterations
        if not iterations:
            return None
        return sum(iterations) / len(iterations)

    @property
    def total_success_iterations(self) -> int:
        return sum(self.parsed_iterations)

    @property
    def success_count_by_dataset_part(self) -> Dict[str, int]:
        counts = {name: 0 for name, _, _ in DATASET_PARTS}
        for item in self.successful_files:
            dataset_part = get_dataset_part_name(item.path)
            if dataset_part is not None:
                counts[dataset_part] += 1
        return counts


def read_text(path: Path) -> str:
    for encoding in ("utf-8", "utf-8-sig", "gbk"):
        try:
            return path.read_text(encoding=encoding)
        except UnicodeDecodeError:
            continue
    return path.read_text(encoding="utf-8", errors="ignore")


def convert_to_seconds(value: str, unit: str) -> float:
    seconds = float(value)
    normalized_unit = unit.strip().lower()

    if normalized_unit in ("ms", "millisecond", "milliseconds"):
        return seconds / 1000
    if normalized_unit in ("m", "min", "mins", "minute", "minutes"):
        return seconds * 60
    if normalized_unit in ("h", "hr", "hrs", "hour", "hours"):
        return seconds * 3600
    return seconds


def extract_total_time_seconds(text: str) -> Optional[float]:
    matches = TIME_PATTERN.findall(text)
    if not matches:
        return None

    value, unit = matches[-1]
    return convert_to_seconds(value, unit)


def extract_iteration_count(text: str) -> Optional[int]:
    matches = ITERATION_PATTERN.findall(text)
    if not matches:
        return None

    return int(matches[-1])


def extract_program_index(path: Path) -> Optional[int]:
    match = PROGRAM_FILE_PATTERN.match(path.name)
    if not match:
        return None
    return int(match.group(1))


def get_dataset_part_name(path: Path) -> Optional[str]:
    program_index = extract_program_index(path)
    if program_index is None:
        return None

    for part_name, start, end in DATASET_PARTS:
        if start <= program_index <= end:
            return part_name
    return None


def get_model_name(result_dir: Path, file_path: Path) -> str:
    relative_path = file_path.relative_to(result_dir)
    if len(relative_path.parts) == 1:
        return "(root)"
    return relative_path.parts[0]


def analyze_results(result_dir: Path, pattern: str) -> Dict[str, ModelStats]:
    stats_by_model: Dict[str, ModelStats] = {}

    for file_path in sorted(result_dir.rglob(pattern)):
        if not file_path.is_file():
            continue

        model_name = get_model_name(result_dir, file_path)
        stats = stats_by_model.setdefault(model_name, ModelStats())
        stats.total_files += 1

        try:
            text = read_text(file_path)
        except OSError:
            stats.unreadable_files.append(file_path)
            continue

        if SUCCESS_MARK not in text:
            continue

        time_seconds = extract_total_time_seconds(text)
        iteration_count = extract_iteration_count(text)
        stats.successful_files.append(
            SuccessfulFile(file_path, time_seconds, iteration_count)
        )
        if time_seconds is None:
            stats.missing_time_files.append(file_path)

    return stats_by_model


def print_model_stats(model_name: str, stats: ModelStats, show_files: bool) -> None:
    print(f"Model: {model_name}")
    print(f"  Total result files: {stats.total_files}")
    print(f"  Correct loop invariants: {stats.success_count}")
    print(f"  Correct files with parsed time: {len(stats.parsed_times)}")
    print(f"  Total time for correct results: {stats.total_success_time:.2f}s")
    print(f"  Correct files with parsed iterations: {len(stats.parsed_iterations)}")
    print(f"  Total iterations for correct results: {stats.total_success_iterations}")
    print("  Correct loop invariants by dataset part:")
    part_counts = stats.success_count_by_dataset_part
    for part_name, start, end in DATASET_PARTS:
        print(f"    {part_name} ({start}.c.txt-{end}.c.txt): {part_counts[part_name]}")

    if stats.average_time is None:
        print("  Average time for correct results: N/A")
    else:
        print(f"  Average time for correct results: {stats.average_time:.2f}s")

    if stats.average_iterations is None:
        print("  Average iterations for correct results: N/A")
    else:
        print(f"  Average iterations for correct results: {stats.average_iterations:.2f}")

    if stats.missing_time_files:
        print(f"  Warning: {len(stats.missing_time_files)} correct files have no time record")
    if stats.unreadable_files:
        print(f"  Warning: {len(stats.unreadable_files)} files could not be read")

    if show_files and stats.successful_files:
        print("  Correct result files:")
        for item in stats.successful_files:
            time_text = "N/A" if item.time_seconds is None else f"{item.time_seconds:.2f}s"
            iteration_text = (
                "N/A" if item.iteration_count is None else str(item.iteration_count)
            )
            print(f"    {item.path} -> {time_text}, iterations: {iteration_text}")


def print_summary(stats_by_model: Dict[str, ModelStats], show_files: bool) -> None:
    if not stats_by_model:
        print("No result files found.")
        return

    grand_total = ModelStats()
    for model_name in sorted(stats_by_model):
        stats = stats_by_model[model_name]
        print_model_stats(model_name, stats, show_files)
        print()

        grand_total.total_files += stats.total_files
        grand_total.successful_files.extend(stats.successful_files)
        grand_total.missing_time_files.extend(stats.missing_time_files)
        grand_total.unreadable_files.extend(stats.unreadable_files)

    print("Overall:")
    print(f"  Total result files: {grand_total.total_files}")
    print(f"  Correct loop invariants: {grand_total.success_count}")
    print(f"  Correct files with parsed time: {len(grand_total.parsed_times)}")
    print(f"  Total time for correct results: {grand_total.total_success_time:.2f}s")
    print(f"  Correct files with parsed iterations: {len(grand_total.parsed_iterations)}")
    print(f"  Total iterations for correct results: {grand_total.total_success_iterations}")
    print("  Correct loop invariants by dataset part:")
    part_counts = grand_total.success_count_by_dataset_part
    for part_name, start, end in DATASET_PARTS:
        print(f"    {part_name} ({start}.c.txt-{end}.c.txt): {part_counts[part_name]}")

    if grand_total.average_time is None:
        print("  Average time for correct results: N/A")
    else:
        print(f"  Average time for correct results: {grand_total.average_time:.2f}s")

    if grand_total.average_iterations is None:
        print("  Average iterations for correct results: N/A")
    else:
        print(
            f"  Average iterations for correct results: "
            f"{grand_total.average_iterations:.2f}"
        )


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description=(
            "Count correct loop invariants in result files and compute the "
            "average time cost and iteration count for successful verification results."
        )
    )
    parser.add_argument(
        "--result-dir",
        default="result",
        help="Directory containing model result files. Default: result",
    )
    parser.add_argument(
        "--pattern",
        default="*.txt",
        help="File glob pattern used under result-dir. Default: *.txt",
    )
    parser.add_argument(
        "--show-files",
        action="store_true",
        help="Print every successful result file with parsed time and iteration count.",
    )
    return parser.parse_args()


def main() -> None:
    args = parse_args()
    result_dir = Path(args.result_dir)

    if not result_dir.exists():
        raise FileNotFoundError(f"Result directory does not exist: {result_dir}")
    if not result_dir.is_dir():
        raise NotADirectoryError(f"Result path is not a directory: {result_dir}")

    stats_by_model = analyze_results(result_dir, args.pattern)
    print_summary(stats_by_model, args.show_files)


if __name__ == "__main__":
    main()


# import argparse
# import re
# from dataclasses import dataclass, field
# from pathlib import Path
# from typing import Dict, List, Optional


# SUCCESS_MARK = "Verification Successfully"
# TIME_PATTERN = re.compile(
#     r"the\s+total\s+time\s+cost\s*:\s*([0-9]+(?:\.[0-9]+)?)\s*([a-zA-Z]*)",
#     re.IGNORECASE,
# )
# ITERATION_PATTERN = re.compile(
#     r"Iteration\s+Num\.?\s*:\s*([0-9]+)",
#     re.IGNORECASE,
# )


# @dataclass
# class SuccessfulFile:
#     path: Path
#     time_seconds: Optional[float]
#     iteration_count: Optional[int]


# @dataclass
# class ModelStats:
#     total_files: int = 0
#     successful_files: List[SuccessfulFile] = field(default_factory=list)
#     missing_time_files: List[Path] = field(default_factory=list)
#     unreadable_files: List[Path] = field(default_factory=list)

#     @property
#     def success_count(self) -> int:
#         return len(self.successful_files)

#     @property
#     def parsed_times(self) -> List[float]:
#         return [
#             item.time_seconds
#             for item in self.successful_files
#             if item.time_seconds is not None
#         ]

#     @property
#     def parsed_iterations(self) -> List[int]:
#         return [
#             item.iteration_count
#             for item in self.successful_files
#             if item.iteration_count is not None
#         ]

#     @property
#     def average_time(self) -> Optional[float]:
#         times = self.parsed_times
#         if not times:
#             return None
#         return sum(times) / len(times)

#     @property
#     def total_success_time(self) -> float:
#         return sum(self.parsed_times)

#     @property
#     def average_iterations(self) -> Optional[float]:
#         iterations = self.parsed_iterations
#         if not iterations:
#             return None
#         return sum(iterations) / len(iterations)

#     @property
#     def total_success_iterations(self) -> int:
#         return sum(self.parsed_iterations)


# def read_text(path: Path) -> str:
#     for encoding in ("utf-8", "utf-8-sig", "gbk"):
#         try:
#             return path.read_text(encoding=encoding)
#         except UnicodeDecodeError:
#             continue
#     return path.read_text(encoding="utf-8", errors="ignore")


# def convert_to_seconds(value: str, unit: str) -> float:
#     seconds = float(value)
#     normalized_unit = unit.strip().lower()

#     if normalized_unit in ("ms", "millisecond", "milliseconds"):
#         return seconds / 1000
#     if normalized_unit in ("m", "min", "mins", "minute", "minutes"):
#         return seconds * 60
#     if normalized_unit in ("h", "hr", "hrs", "hour", "hours"):
#         return seconds * 3600
#     return seconds


# def extract_total_time_seconds(text: str) -> Optional[float]:
#     matches = TIME_PATTERN.findall(text)
#     if not matches:
#         return None

#     value, unit = matches[-1]
#     return convert_to_seconds(value, unit)


# def extract_iteration_count(text: str) -> Optional[int]:
#     matches = ITERATION_PATTERN.findall(text)
#     if not matches:
#         return None

#     return int(matches[-1])


# def get_model_name(result_dir: Path, file_path: Path) -> str:
#     relative_path = file_path.relative_to(result_dir)
#     if len(relative_path.parts) == 1:
#         return "(root)"
#     return relative_path.parts[0]


# def analyze_results(result_dir: Path, pattern: str) -> Dict[str, ModelStats]:
#     stats_by_model: Dict[str, ModelStats] = {}

#     for file_path in sorted(result_dir.rglob(pattern)):
#         if not file_path.is_file():
#             continue

#         model_name = get_model_name(result_dir, file_path)
#         stats = stats_by_model.setdefault(model_name, ModelStats())
#         stats.total_files += 1

#         try:
#             text = read_text(file_path)
#         except OSError:
#             stats.unreadable_files.append(file_path)
#             continue

#         if SUCCESS_MARK not in text:
#             continue

#         time_seconds = extract_total_time_seconds(text)
#         iteration_count = extract_iteration_count(text)
#         stats.successful_files.append(
#             SuccessfulFile(file_path, time_seconds, iteration_count)
#         )
#         if time_seconds is None:
#             stats.missing_time_files.append(file_path)

#     return stats_by_model


# def print_model_stats(model_name: str, stats: ModelStats, show_files: bool) -> None:
#     print(f"Model: {model_name}")
#     print(f"  Total result files: {stats.total_files}")
#     print(f"  Correct loop invariants: {stats.success_count}")
#     print(f"  Correct files with parsed time: {len(stats.parsed_times)}")
#     print(f"  Total time for correct results: {stats.total_success_time:.2f}s")
#     print(f"  Correct files with parsed iterations: {len(stats.parsed_iterations)}")
#     print(f"  Total iterations for correct results: {stats.total_success_iterations}")

#     if stats.average_time is None:
#         print("  Average time for correct results: N/A")
#     else:
#         print(f"  Average time for correct results: {stats.average_time:.2f}s")

#     if stats.average_iterations is None:
#         print("  Average iterations for correct results: N/A")
#     else:
#         print(f"  Average iterations for correct results: {stats.average_iterations:.2f}")

#     if stats.missing_time_files:
#         print(f"  Warning: {len(stats.missing_time_files)} correct files have no time record")
#     if stats.unreadable_files:
#         print(f"  Warning: {len(stats.unreadable_files)} files could not be read")

#     if show_files and stats.successful_files:
#         print("  Correct result files:")
#         for item in stats.successful_files:
#             time_text = "N/A" if item.time_seconds is None else f"{item.time_seconds:.2f}s"
#             iteration_text = (
#                 "N/A" if item.iteration_count is None else str(item.iteration_count)
#             )
#             print(f"    {item.path} -> {time_text}, iterations: {iteration_text}")


# def print_summary(stats_by_model: Dict[str, ModelStats], show_files: bool) -> None:
#     if not stats_by_model:
#         print("No result files found.")
#         return

#     grand_total = ModelStats()
#     for model_name in sorted(stats_by_model):
#         stats = stats_by_model[model_name]
#         print_model_stats(model_name, stats, show_files)
#         print()

#         grand_total.total_files += stats.total_files
#         grand_total.successful_files.extend(stats.successful_files)
#         grand_total.missing_time_files.extend(stats.missing_time_files)
#         grand_total.unreadable_files.extend(stats.unreadable_files)

#     print("Overall:")
#     print(f"  Total result files: {grand_total.total_files}")
#     print(f"  Correct loop invariants: {grand_total.success_count}")
#     print(f"  Correct files with parsed time: {len(grand_total.parsed_times)}")
#     print(f"  Total time for correct results: {grand_total.total_success_time:.2f}s")
#     print(f"  Correct files with parsed iterations: {len(grand_total.parsed_iterations)}")
#     print(f"  Total iterations for correct results: {grand_total.total_success_iterations}")

#     if grand_total.average_time is None:
#         print("  Average time for correct results: N/A")
#     else:
#         print(f"  Average time for correct results: {grand_total.average_time:.2f}s")

#     if grand_total.average_iterations is None:
#         print("  Average iterations for correct results: N/A")
#     else:
#         print(
#             f"  Average iterations for correct results: "
#             f"{grand_total.average_iterations:.2f}"
#         )


# def parse_args() -> argparse.Namespace:
#     parser = argparse.ArgumentParser(
#         description=(
#             "Count correct loop invariants in result files and compute the "
#             "average time cost and iteration count for successful verification results."
#         )
#     )
#     parser.add_argument(
#         "--result-dir",
#         default="result",
#         help="Directory containing model result files. Default: result",
#     )
#     parser.add_argument(
#         "--pattern",
#         default="*.txt",
#         help="File glob pattern used under result-dir. Default: *.txt",
#     )
#     parser.add_argument(
#         "--show-files",
#         action="store_true",
#         help="Print every successful result file with parsed time and iteration count.",
#     )
#     return parser.parse_args()


# def main() -> None:
#     args = parse_args()
#     result_dir = Path(args.result_dir)

#     if not result_dir.exists():
#         raise FileNotFoundError(f"Result directory does not exist: {result_dir}")
#     if not result_dir.is_dir():
#         raise NotADirectoryError(f"Result path is not a directory: {result_dir}")

#     stats_by_model = analyze_results(result_dir, args.pattern)
#     print_summary(stats_by_model, args.show_files)


# if __name__ == "__main__":
#     main()


# # import argparse
# # import re
# # from dataclasses import dataclass, field
# # from pathlib import Path
# # from typing import Dict, List, Optional


# # SUCCESS_MARK = "Verification Successfully"
# # TIME_PATTERN = re.compile(
# #     r"the\s+total\s+time\s+cost\s*:\s*([0-9]+(?:\.[0-9]+)?)\s*([a-zA-Z]*)",
# #     re.IGNORECASE,
# # )


# # @dataclass
# # class SuccessfulFile:
# #     path: Path
# #     time_seconds: Optional[float]


# # @dataclass
# # class ModelStats:
# #     total_files: int = 0
# #     successful_files: List[SuccessfulFile] = field(default_factory=list)
# #     missing_time_files: List[Path] = field(default_factory=list)
# #     unreadable_files: List[Path] = field(default_factory=list)

# #     @property
# #     def success_count(self) -> int:
# #         return len(self.successful_files)

# #     @property
# #     def parsed_times(self) -> List[float]:
# #         return [
# #             item.time_seconds
# #             for item in self.successful_files
# #             if item.time_seconds is not None
# #         ]

# #     @property
# #     def average_time(self) -> Optional[float]:
# #         times = self.parsed_times
# #         if not times:
# #             return None
# #         return sum(times) / len(times)

# #     @property
# #     def total_success_time(self) -> float:
# #         return sum(self.parsed_times)


# # def read_text(path: Path) -> str:
# #     for encoding in ("utf-8", "utf-8-sig", "gbk"):
# #         try:
# #             return path.read_text(encoding=encoding)
# #         except UnicodeDecodeError:
# #             continue
# #     return path.read_text(encoding="utf-8", errors="ignore")


# # def convert_to_seconds(value: str, unit: str) -> float:
# #     seconds = float(value)
# #     normalized_unit = unit.strip().lower()

# #     if normalized_unit in ("ms", "millisecond", "milliseconds"):
# #         return seconds / 1000
# #     if normalized_unit in ("m", "min", "mins", "minute", "minutes"):
# #         return seconds * 60
# #     if normalized_unit in ("h", "hr", "hrs", "hour", "hours"):
# #         return seconds * 3600
# #     return seconds


# # def extract_total_time_seconds(text: str) -> Optional[float]:
# #     matches = TIME_PATTERN.findall(text)
# #     if not matches:
# #         return None

# #     value, unit = matches[-1]
# #     return convert_to_seconds(value, unit)


# # def get_model_name(result_dir: Path, file_path: Path) -> str:
# #     relative_path = file_path.relative_to(result_dir)
# #     if len(relative_path.parts) == 1:
# #         return "(root)"
# #     return relative_path.parts[0]


# # def analyze_results(result_dir: Path, pattern: str) -> Dict[str, ModelStats]:
# #     stats_by_model: Dict[str, ModelStats] = {}

# #     for file_path in sorted(result_dir.rglob(pattern)):
# #         if not file_path.is_file():
# #             continue

# #         model_name = get_model_name(result_dir, file_path)
# #         stats = stats_by_model.setdefault(model_name, ModelStats())
# #         stats.total_files += 1

# #         try:
# #             text = read_text(file_path)
# #         except OSError:
# #             stats.unreadable_files.append(file_path)
# #             continue

# #         if SUCCESS_MARK not in text:
# #             continue

# #         time_seconds = extract_total_time_seconds(text)
# #         stats.successful_files.append(SuccessfulFile(file_path, time_seconds))
# #         if time_seconds is None:
# #             stats.missing_time_files.append(file_path)

# #     return stats_by_model


# # def print_model_stats(model_name: str, stats: ModelStats, show_files: bool) -> None:
# #     print(f"Model: {model_name}")
# #     print(f"  Total result files: {stats.total_files}")
# #     print(f"  Correct loop invariants: {stats.success_count}")
# #     print(f"  Correct files with parsed time: {len(stats.parsed_times)}")
# #     print(f"  Total time for correct results: {stats.total_success_time:.2f}s")

# #     if stats.average_time is None:
# #         print("  Average time for correct results: N/A")
# #     else:
# #         print(f"  Average time for correct results: {stats.average_time:.2f}s")

# #     if stats.missing_time_files:
# #         print(f"  Warning: {len(stats.missing_time_files)} correct files have no time record")
# #     if stats.unreadable_files:
# #         print(f"  Warning: {len(stats.unreadable_files)} files could not be read")

# #     if show_files and stats.successful_files:
# #         print("  Correct result files:")
# #         for item in stats.successful_files:
# #             time_text = "N/A" if item.time_seconds is None else f"{item.time_seconds:.2f}s"
# #             print(f"    {item.path} -> {time_text}")


# # def print_summary(stats_by_model: Dict[str, ModelStats], show_files: bool) -> None:
# #     if not stats_by_model:
# #         print("No result files found.")
# #         return

# #     grand_total = ModelStats()
# #     for model_name in sorted(stats_by_model):
# #         stats = stats_by_model[model_name]
# #         print_model_stats(model_name, stats, show_files)
# #         print()

# #         grand_total.total_files += stats.total_files
# #         grand_total.successful_files.extend(stats.successful_files)
# #         grand_total.missing_time_files.extend(stats.missing_time_files)
# #         grand_total.unreadable_files.extend(stats.unreadable_files)

# #     print("Overall:")
# #     print(f"  Total result files: {grand_total.total_files}")
# #     print(f"  Correct loop invariants: {grand_total.success_count}")
# #     print(f"  Correct files with parsed time: {len(grand_total.parsed_times)}")
# #     print(f"  Total time for correct results: {grand_total.total_success_time:.2f}s")

# #     if grand_total.average_time is None:
# #         print("  Average time for correct results: N/A")
# #     else:
# #         print(f"  Average time for correct results: {grand_total.average_time:.2f}s")


# # def parse_args() -> argparse.Namespace:
# #     parser = argparse.ArgumentParser(
# #         description=(
# #             "Count correct loop invariants in result files and compute the "
# #             "average time cost for successful verification results."
# #         )
# #     )
# #     parser.add_argument(
# #         "--result-dir",
# #         default="result",
# #         help="Directory containing model result files. Default: result",
# #     )
# #     parser.add_argument(
# #         "--pattern",
# #         default="*.txt",
# #         help="File glob pattern used under result-dir. Default: *.txt",
# #     )
# #     parser.add_argument(
# #         "--show-files",
# #         action="store_true",
# #         help="Print every successful result file and its parsed time.",
# #     )
# #     return parser.parse_args()


# # def main() -> None:
# #     args = parse_args()
# #     result_dir = Path(args.result_dir)

# #     if not result_dir.exists():
# #         raise FileNotFoundError(f"Result directory does not exist: {result_dir}")
# #     if not result_dir.is_dir():
# #         raise NotADirectoryError(f"Result path is not a directory: {result_dir}")

# #     stats_by_model = analyze_results(result_dir, args.pattern)
# #     print_summary(stats_by_model, args.show_files)


# # if __name__ == "__main__":
# #     main()
