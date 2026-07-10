# C 程序 AST、IR 与控制流图 CFG 生成器

本工程实现完整处理流程：

```text
input.c
  -> Clang AST JSON
  -> Verification-oriented IR JSON
  -> AST DOT / PNG
  -> CFG JSON / DOT / PNG
  -> LoopTree JSON / DOT / PNG
```

## 环境要求

- Python 3.8 及以上版本
- Clang：负责解析 C 程序并输出 JSON AST
- Graphviz：负责将 AST 与 CFG 的 DOT 文件渲染为 PNG 图片

检查安装：

```bash
clang --version
dot -V
python --version
```

在 CentOS 7 上可使用：

```bash
sudo yum install graphviz
```

在 Ubuntu/Debian 上可使用：

```bash
sudo apt install graphviz
```

## 文件说明

| 文件 | 功能 |
| --- | --- |
| `generate_ast.py` | 调用 Clang 生成 `.ast.json` |
| `ast_to_ir.py` | 从 AST 中抽取变量、循环、条件和断言，生成 `.ir.json` |
| `visualize_ast.py` | 将目标函数的 AST 生成 `.ast.dot` 与 `.ast.png` |
| `generate_cfg.py` | 基于 IR 构造 CFG，并生成 `.cfg.json`、`.cfg.dot` 与 `.cfg.png` |
| `generate_loop_tree.py` | 基于 IR 中的 `loops` 构建循环摘要与循环树，并生成 `.looptree.json`、`.looptree.dot` 与 `.looptree.png` |
| `graph_utils.py` | DOT 导出与 Graphviz 渲染公共函数 |
| `run_pipeline.py` | 一条命令运行完整流程 |
| `verification_stubs.h` | `assume`、`assert`、非确定函数等验证桩声明 |
| `examples/` | 示例 C 程序 |

## 一条命令运行完整流程

```bash
python run_pipeline.py examples/simple_while.c -d output
python run_pipeline.py examples/array_for.c -d output
python run_pipeline.py examples/nested_loop.c -d output
python run_pipeline.py examples/sequential_loops.c -d output
python run_pipeline.py examples/do_while.c -d output
```

每个源程序的所有生成结果会放入独立文件夹：

```text
output/
├── simple_while/
│   ├── simple_while.ast.json
│   ├── simple_while.ir.json
│   ├── simple_while.ast.dot
│   ├── simple_while.ast.png
│   ├── simple_while.cfg.json
│   ├── simple_while.cfg.dot
│   ├── simple_while.cfg.png
│   ├── simple_while.looptree.json
│   ├── simple_while.looptree.dot
│   └── simple_while.looptree.png
├── array_for/
│   └── ...
└── nested_loop/
    └── ...
```

## 分步运行

### 1. C 程序生成 AST JSON

```bash
python generate_ast.py examples/simple_while.c \
  -o output/simple_while/simple_while.ast.json
```

### 2. AST JSON 生成 IR JSON

```bash
python ast_to_ir.py output/simple_while/simple_while.ast.json \
  -o output/simple_while/simple_while.ir.json \
  --source examples/simple_while.c
```

### 3. 绘制 AST

```bash
python visualize_ast.py output/simple_while/simple_while.ast.json \
  -o output/simple_while/simple_while.ast.png \
  --dot output/simple_while/simple_while.ast.dot \
  --function main
```

AST 图片绘制目标函数的子树，而 `.ast.json` 仍保存完整 Clang AST。这样能够避免自动加载的桩函数声明占据图片主要空间。

### 4. 构建并绘制 CFG

```bash
python generate_cfg.py output/simple_while/simple_while.ir.json \
  -o output/simple_while/simple_while.cfg.json \
  --dot output/simple_while/simple_while.cfg.dot \
  --image output/simple_while/simple_while.cfg.png
```

### 5. 基于 IR 构建并绘制循环树

```bash
python generate_loop_tree.py output/nested_loop/nested_loop.ir.json \
  -o output/nested_loop/nested_loop.looptree.json \
  --dot output/nested_loop/nested_loop.looptree.dot \
  --image output/nested_loop/nested_loop.looptree.png
```

循环树以 `ir.json` 中 `loops` 列表为循环注册表，并通过每个循环体内部保留的嵌套结构推导 `Parent_i` 和 `Children_i`。顺序多循环被识别为多个根节点；嵌套循环被识别为父子节点。

## 循环摘要与循环树模型

每个循环 `Loop_i` 输出以下字段：

```text
Loop_i = (Init_i, Cond_i, Body_i, Update_i, Exit_i, Parent_i, Children_i)
```

- `Init_i`：`for` 循环的初始化语句；`while/do-while` 标注为未显式给出。
- `Cond_i`：循环继续条件。
- `Body_i`：循环体；其中内层循环不展开，而替换为 `loop_summary_ref`。
- `Update_i`：`for` 循环保留增量角色；其他循环抽取循环体中的候选更新语句。
- `Exit_i`：继续条件的否定形式。
- `Parent_i` / `Children_i`：嵌套循环父子关系。

对 `for (init; cond; update) { body; }`，输出同时保留源角色并记录规范化规则：

```text
init; while (cond) { body; update; }
```

对内层循环，输出摘要转移关系：

```text
Summary(inner_loop) = (Pre_inner, Trans_inner*, Post_inner)
```

`Trans_inner*` 在 JSON 中表示为 `iterated_abstract_transition`，为后续基于循环不变式或抽象解释构造保守摘要预留接口。

## CFG 构造规则

CFG 中包含入口 `ENTRY` 与出口 `EXIT`，并支持：

- 变量声明、赋值、函数调用；
- `assume(...)` 与 `assert(...)`；
- `if` 分支的 `true` / `false` 边；
- `while` 循环条件、回边与退出边；
- `for` 初始化、条件、循环体、增量更新与回边；
- 嵌套循环；
- `return` 直接流向 `EXIT`。

例如程序：

```c
while (i < n) {
    i = i + 1;
}
```

对应 CFG 结构为：

```text
ENTRY -> while (i < n) --true--> i = i + 1 --back--> while (i < n)
                         \\--false--> EXIT
```

## 支持的 IR 语义结构

- 标量、数组与指针类型及建议的 SMT sort；
- 初始化、普通赋值、`+=` / `-=` / `++` / `--` 规范化更新；
- `assume` 与 `assert`；
- `while`、`for`、`do-while`、嵌套循环、顺序多循环和 `if`；
- 循环摘要与 `Parent_i` / `Children_i` 循环树关系；
- 数组读 `a[i]` 与数组赋值目标；
- `__VERIFIER_nondet_int()` 等函数调用表达式。

## 附加 Clang 参数与验证桩

使用自定义头文件或宏：

```bash
python run_pipeline.py input.c -d output -- -I./include -DMY_MACRO=1
```

若源码已声明验证辅助函数，可禁用自动桩头文件：

```bash
python run_pipeline.py input.c -d output --no-stubs
```

## 注意事项

Clang 的 JSON AST 可供机器读取，但不同 Clang 主版本间的输出字段可能存在差异。实验或论文复现实验中建议固定 Clang 版本。本解析器以 `kind` 等核心字段为主进行解析，对未知语句保留 `unhandled` 节点，避免静默丢失程序结构。

## 7. 符号执行路径与路径摘要生成

项目在 `generate_symbolic_paths.py` 中实现了基于 IR 与循环树的有界符号执行模块。对于每条可行路径，模块记录：

- 路径约束 `path_condition`；
- 符号状态变化轨迹 `trace`；
- 每个 `Loop_i` 的展开/迭代次数；
- 终止状态下的符号存储 `final_symbolic_store`；
- 断言在该路径上的验证状态与可选反例输入。

模块支持 `while`、`for`、`do-while`、条件分支和嵌套循环。`for` 循环沿用循环树中保留的初始化和更新角色：执行初始化后，以 `while(cond) { body; update; }` 的语义进行路径探索。嵌套循环的路径信息使用循环树编号记录，例如 `{"Loop_0": 2, "Loop_1": 3}`。

推荐安装 Z3 依赖，使路径探索能够剪除不可行分支，并判定路径上的断言：

```bash
pip install -r requirements.txt
```

若未安装 `z3-solver`，系统仍会保守枚举路径，但输出的 `solver_backend` 为 `conservative_without_z3`，断言状态可能为 `unchecked_without_z3`。

### 7.1 一键生成符号路径

```bash
python run_pipeline.py examples/symbolic_path_example.c -d output --max-loop-unroll 3
```

同一程序的输出目录新增：

```text
output/symbolic_path_example/
├── symbolic_path_example.symbolic_paths.json   # 每条路径的详细执行信息
├── symbolic_path_example.path_summary.json     # 面向不变式生成的路径摘要
├── symbolic_path_example.symbolic_paths.dot    # 路径树 DOT
└── symbolic_path_example.symbolic_paths.png    # 路径树图像
```

### 7.2 单独执行符号执行模块

```bash
python generate_symbolic_paths.py \
  output/symbolic_path_example/symbolic_path_example.ir.json \
  --looptree output/symbolic_path_example/symbolic_path_example.looptree.json \
  -o output/symbolic_path_example/symbolic_path_example.symbolic_paths.json \
  --summary output/symbolic_path_example/symbolic_path_example.path_summary.json \
  --dot output/symbolic_path_example/symbolic_path_example.symbolic_paths.dot \
  --image output/symbolic_path_example/symbolic_path_example.symbolic_paths.png \
  --max-loop-unroll 3
```

### 7.3 示例程序的路径摘要

`examples/symbolic_path_example.c` 使用符号输入 `n`，满足 `0 <= n && n <= 3`。在 Z3 后端与展开上界 3 下，系统自动得到四条终止路径：

| 路径 | 输入见证 | 循环次数 | 终止符号状态 | 断言结果 |
|---|---|---:|---|---|
| `P0` | `n = 0` | 0 | `i = 0, sum = 0` | `sum <= 1` 成立 |
| `P1` | `n = 1` | 1 | `i = 1, sum = 0` | `sum <= 1` 成立 |
| `P2` | `n = 2` | 2 | `i = 2, sum = -1` | `sum <= 1` 成立 |
| `P3` | `n = 3` | 3 | `i = 3, sum = 1` | `sum <= 1` 成立 |

当循环展开上界不足以覆盖所有可行迭代时，输出会标记 `bounded_incomplete`。后续不变式生成阶段可结合 `path_summary.json` 中的路径约束、循环上下文和终止状态，构造候选不变式或触发更高展开深度。

## Python 3.8 兼容性与多循环路径上限

本项目兼容 Python 3.8。代码中的类型注解使用 `typing.List` 与 `typing.Tuple`，避免在 Python 3.8 中加载 `tuple[...]` 或 `list[...]` 时触发 `TypeError: 'type' object is not subscriptable`。

多循环与嵌套循环在符号执行阶段可能发生路径爆炸。流水线提供 `--max-paths` 参数限制保留的符号路径状态数量；默认值为 64。达到上限后，路径状态标记为 `path_limit_incomplete`，路径摘要中的 `path_limit_hit` 为 `true`，表明分析结果需要结合循环摘要或不变式继续完成证明。

```bash
python run_pipeline.py examples/multi_nested_loop.c -d output --max-loop-unroll 20 --max-paths 64
```

对于仅需要 AST、IR、CFG 与循环树的场景，建议降低符号执行展开界限，或后续扩展 `--skip-symbolic-execution` 选项以跳过路径枚举。

## Graphviz 可选依赖与无 `dot` 环境运行

AST、CFG、循环树与符号路径图均先保存为 DOT 文本，再由 Graphviz 的 `dot` 命令渲染为 PNG。Graphviz 属于系统级可选依赖，并不等同于 Python 包 `graphviz`。

若当前服务器未安装 `dot`，流水线现在不会失败：所有 `.json` 与 `.dot` 文件仍正常生成，PNG 渲染步骤将输出警告并跳过。例如：

```bash
python run_pipeline.py examples/simple_while.c -d output --max-loop-unroll 20
```

安装 Graphviz 后，可不重新执行 Clang/IR/符号分析，直接为已有 DOT 文件补生成图片：

```bash
# Ubuntu / Debian
sudo apt-get update && sudo apt-get install -y graphviz

# CentOS 7 / RHEL
sudo yum install -y graphviz

# Conda 环境（无 sudo 权限时推荐）
conda install -c conda-forge graphviz

# 检查安装是否成功
dot -V

# 补生成 output 下所有 PNG
python render_dot_files.py output -r
```

仅执行 `pip install graphviz` 通常不会提供 `dot` 可执行命令；图像渲染仍需安装 Graphviz 系统程序或 Conda 包。

## 批量处理基准程序目录

新增 `run_batch_pipeline.py`，用于批量扫描指定目录下的 C 源程序，并为每个文件分别生成：

```text
*.ast.json
*.ir.json
*.ast.dot / *.ast.png          # Graphviz 可用时生成 PNG
*.cfg.json / *.cfg.dot / *.cfg.png
*.looptree.json / *.looptree.dot / *.looptree.png
```

### 目标目录镜像示例

对于基准目录：

```text
/root/autodl-tmp/SPC-Inv/Benchmarks/complex_code/c/SV-comp/
```

要求输出到：

```text
/root/autodl-tmp/SPC-Inv/clang_ast_ir_project_modified/output/complex_code/c/SV-comp/
```

执行命令：

```bash
python run_batch_pipeline.py \
  /root/autodl-tmp/SPC-Inv/Benchmarks/complex_code/c/SV-comp \
  -d /root/autodl-tmp/SPC-Inv/clang_ast_ir_project_modified/output \
  --relative-to /root/autodl-tmp/SPC-Inv/Benchmarks
```

其中 `--relative-to` 指定需要从输出目录中保留层次结构的源根目录。本例将保留：

```text
complex_code/c/SV-comp
```

若源目录中包含：

```text
SV-comp/
├── loop_a.c
├── loop_b.c
└── arrays/
    └── loop_c.c
```

则生成：

```text
output/complex_code/c/SV-comp/
├── _batch_report.json
├── _batch_report.csv
├── loop_a/
│   ├── loop_a.ast.json
│   ├── loop_a.ir.json
│   ├── loop_a.ast.dot
│   ├── loop_a.ast.png             # dot 可用时存在
│   ├── loop_a.cfg.json
│   ├── loop_a.cfg.dot
│   ├── loop_a.cfg.png             # dot 可用时存在
│   ├── loop_a.looptree.json
│   ├── loop_a.looptree.dot
│   └── loop_a.looptree.png        # dot 可用时存在
├── loop_b/
│   └── ...
└── arrays/
    └── loop_c/
        └── ...
```

### 批处理参数

| 参数 | 说明 |
| --- | --- |
| `source_dir` | 必选，待处理的 C 源码目录 |
| `-d, --output-dir` | 输出根目录，默认 `output` |
| `--relative-to` | 用于镜像目录层级的源根目录 |
| `--function main` | 需要抽取的目标函数，默认 `main` |
| `--no-recursive` | 仅处理当前目录中的 `.c` 文件，不扫描子目录 |
| `--no-graphs` | 只生成 AST/IR/CFG/LoopTree JSON，不生成 DOT/PNG |
| `--no-stubs` | 不自动引入验证程序桩声明 |
| `--fail-fast` | 任一源码处理失败时立即停止；默认继续处理并记录失败原因 |
| `-- --clang-options` | 将附加参数传给 Clang，例如头文件目录或宏定义 |

例如为 SV-COMP 程序提供额外头文件搜索路径：

```bash
python run_batch_pipeline.py \
  /root/autodl-tmp/SPC-Inv/Benchmarks/complex_code/c/SV-comp \
  -d /root/autodl-tmp/SPC-Inv/clang_ast_ir_project_modified/output \
  --relative-to /root/autodl-tmp/SPC-Inv/Benchmarks \
  -- -I/root/autodl-tmp/SPC-Inv/Benchmarks/include -D__VERIFIER_assume=assume
```

### 批处理报告

批处理完成后，在镜像目录根部生成：

```text
_batch_report.json
_batch_report.csv
```

报告记录：

- 扫描到的 C 文件总数；
- 成功与失败文件数量；
- 每个源码对应的输出目录；
- 各结果文件是否成功生成；
- 单个文件处理失败时的 Clang 或解析错误信息；
- 每个文件的处理耗时。

批处理默认采用“失败隔离”方式：一个源程序存在语法错误、缺少宏定义或不受支持结构时，不会中止对其余源程序的处理。

### Graphviz 缺失时的行为

`dot` 未安装时，默认批处理仍会生成 AST、IR、CFG、LoopTree 的 JSON 和 DOT 文件，只跳过 PNG 文件。安装 Graphviz 后可执行：

```bash
python render_dot_files.py \
  /root/autodl-tmp/SPC-Inv/clang_ast_ir_project_modified/output/complex_code/c/SV-comp \
  -r
```

对已有 DOT 文件批量补生成 PNG。
