import json
import argparse
import subprocess
from pathlib import Path
from decimal import Decimal
from fractions import Fraction


SPLIT = "SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop"


class C2SMTConverter:
    def __init__(self):
        self.state_vars = []
        self.var_sorts = {}

        self.scalars = []
        self.pointers = []
        self.arrays = []
        self.field_arrays = []

        self.pre_items = []
        self.loop_items = []
        self.post_conditions = []
        self.post_assertion = None

        self.loop_condition = None
        self.loop_if_condition = None

        self.ssa_vars = []
        self.ssa_sorts = {}
        self.ssa_counter = {}
        self.uses_shift = False

    def clang_to_json_ast(self, c_file, ast_file):
        c_path = Path(c_file)
        original_code = c_path.read_text(encoding="utf-8")

        prelude = """
int unknown();
void assume(int);
void assert(int);
"""

        tmp_file = c_path.with_name(c_path.stem + "_tmp_for_clang.c")
        tmp_file.write_text(prelude + "\n" + original_code, encoding="utf-8")

        cmd = [
            "clang",
            "-std=c99",
            "-Wno-implicit-function-declaration",
            "-Xclang",
            "-ast-dump=json",
            "-fsyntax-only",
            str(tmp_file)
        ]

        result = subprocess.run(
            cmd,
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True
        )

        tmp_file.unlink(missing_ok=True)

        if result.returncode != 0:
            raise RuntimeError(result.stderr)

        Path(ast_file).write_text(result.stdout, encoding="utf-8")

    def load_ast(self, ast_file):
        with open(ast_file, "r", encoding="utf-8") as f:
            return json.load(f)

    def add_state_var(self, name, sort):
        if not name:
            return

        if name not in self.state_vars:
            self.state_vars.append(name)

        self.var_sorts[name] = sort

    def add_scalar(self, name):
        if name not in self.scalars:
            self.scalars.append(name)
        self.add_state_var(name, "Int")

    def add_pointer(self, name):
        if name not in self.pointers:
            self.pointers.append(name)
        self.add_state_var(name, "Int")

    def add_array(self, name):
        if name not in self.arrays:
            self.arrays.append(name)
        self.add_state_var(name, "( Array Int Int )")

    def add_field_array(self, field):
        name = f"field_{field}"

        if name not in self.field_arrays:
            self.field_arrays.append(name)

        self.add_state_var(name, "( Array Int Int )")
        return name

    def smt_sort(self, name):
        """
        Return the SMT-LIB2 sort of a variable.

        This function must also recognize primed variables such as a!, b!,
        heap!, field_x!, etc. Otherwise, array variables will be incorrectly
        declared as Int in trans-f.
        """
        if name in self.ssa_sorts:
            return self.ssa_sorts[name]

        if name in self.var_sorts:
            return self.var_sorts[name]

        # Important fix: handle primed state variables.
        # Example: a! should have the same sort as a, namely (Array Int Int).
        if isinstance(name, str) and name.endswith("!"):
            base_name = name[:-1]
            if base_name in self.var_sorts:
                return self.var_sorts[base_name]

        return "Int"

    def prime(self, name):
        return f"{name}!"

    def params(self, names):
        return "".join([f"( {x} {self.smt_sort(x)} )" for x in names])

    def args(self, names):
        return " ".join(names)

    def get_type(self, node):
        return node.get("type", {}).get("qualType", "")

    def add_real(self, name):
        if name not in self.scalars:
            self.scalars.append(name)
        self.add_state_var(name, "Real")

    def add_var_by_type(self, name, typ):
        if not name:
            return

        typ = (typ or "").strip()

        if "[" in typ and "]" in typ:
            self.add_array(name)
        elif "*" in typ:
            self.add_pointer(name)
        elif typ.startswith("struct "):
            self.add_pointer(name)
        elif typ in ["double", "float", "long double"]:
            # C floating-point variables are modeled as SMT Real.
            # This is an abstract mathematical-real model, not IEEE-754 FP semantics.
            self.add_real(name)
        elif typ == "int":
            self.add_scalar(name)
        elif "int" in typ:
            self.add_scalar(name)
        elif "double" in typ or "float" in typ:
            self.add_real(name)

    def new_ssa(self, base):
        if base not in self.ssa_counter:
            self.ssa_counter[base] = 0

        name = f"{base}_{self.ssa_counter[base]}"
        self.ssa_counter[base] += 1

        if name not in self.ssa_vars:
            self.ssa_vars.append(name)
            self.ssa_sorts[name] = self.smt_sort(base)

        return name

    def collect_record_fields(self, node):
        if node.get("kind") == "RecordDecl":
            for child in node.get("inner", []):
                if child.get("kind") == "FieldDecl":
                    field = child.get("name")
                    self.add_field_array(field)

        for child in node.get("inner", []):
            self.collect_record_fields(child)

    def get_decl_name(self, node):
        if node is None:
            return None

        kind = node.get("kind")

        if kind == "DeclRefExpr":
            return node.get("referencedDecl", {}).get("name", node.get("name"))

        if kind in ["ImplicitCastExpr", "ParenExpr"]:
            inner = node.get("inner", [])
            if inner:
                return self.get_decl_name(inner[0])

        return None

    def get_callee_name(self, node):
        return self.get_decl_name(node)

    def smt_real_literal(self, value):
        """Convert clang floating literal text to SMT-LIB Real literal.

        Z3 accepts decimals such as 5.5, but scientific notation is not
        portable SMT-LIB syntax. Therefore 1.100000e+01 is converted to
        (/ 11 1), 0.25 to (/ 1 4), etc.
        """
        if value is None:
            return "0.0"

        text = str(value).strip()
        try:
            frac = Fraction(Decimal(text))
            if frac.denominator == 1:
                return f"{frac.numerator}.0"
            return f"(/ {frac.numerator} {frac.denominator})"
        except Exception:
            # Fallback: keep a decimal-looking Real literal if possible.
            if "." not in text and "e" not in text.lower():
                return text + ".0"
            return text

    def convert_expr(self, node, env=None):
        if env is None:
            env = {}

        if node is None:
            return "true"

        kind = node.get("kind")

        if kind == "IntegerLiteral":
            return str(node.get("value"))

        if kind == "FloatingLiteral":
            return self.smt_real_literal(node.get("value"))

        if kind == "DeclRefExpr":
            name = self.get_decl_name(node)
            return env.get(name, name)

        if kind in ["ImplicitCastExpr", "ParenExpr"]:
            inner = node.get("inner", [])
            if inner:
                return self.convert_expr(inner[0], env)
            return "true"

        if kind == "UnaryOperator":
            opcode = node.get("opcode")
            inner = node.get("inner", [])
            expr_node = inner[0] if inner else None

            if opcode == "-":
                return f"( - {self.convert_expr(expr_node, env)} )"

            if opcode == "!":
                return f"( not {self.convert_expr(expr_node, env)} )"

            if opcode == "&":
                base = self.convert_lvalue(expr_node, env)
                if isinstance(base, str):
                    return f"addr_{base}"
                return "0"

            if opcode == "*":
                ptr = self.convert_expr(expr_node, env)
                return f"( select heap {ptr} )"

            if opcode == "++":
                v = self.convert_expr(expr_node, env)
                return f"( + {v} 1 )"

            if opcode == "--":
                v = self.convert_expr(expr_node, env)
                return f"( - {v} 1 )"

            raise NotImplementedError(f"Unsupported unary operator: {opcode}")

        if kind == "BinaryOperator":
            opcode = node.get("opcode")
            inner = node.get("inner", [])

            left = self.convert_expr(inner[0], env)
            right = self.convert_expr(inner[1], env)

            if opcode == "=":
                return f"( = {left} {right} )"

            if opcode == "!=":
                return f"( not ( = {left} {right} ) )"

            op_map = {
                "+": "+",
                "-": "-",
                "*": "*",
                "%": "mod",
                "<": "<",
                "<=": "<=",
                ">": ">",
                ">=": ">=",
                "==": "=",
                "&&": "and",
                "||": "or"
            }

            if opcode == "/":
                # Use real division when the expression syntactically contains a Real variable
                # or Real literal; otherwise keep integer division.
                text = f" {left} {right} "
                contains_real_var = any(
                    self.smt_sort(v) == "Real" and f" {env.get(v, v)} " in text
                    for v in self.state_vars
                )
                contains_real_lit = ".0" in text or "(/ " in text
                op = "/" if contains_real_var or contains_real_lit else "div"
                return f"( {op} {left} {right} )"

            if opcode == "<<":
                # C integer left shift is modeled over mathematical integers.
                # For non-negative shift counts, x << y is x * 2^y.
                self.uses_shift = True
                return f"( * {left} ( pow2 {right} ) )"

            if opcode == ">>":
                # C integer right shift is modeled as integer division by 2^y.
                # This keeps the converter in the same Int theory used elsewhere.
                self.uses_shift = True
                return f"( div {left} ( pow2 {right} ) )"

            if opcode not in op_map:
                raise NotImplementedError(f"Unsupported binary operator: {opcode}")

            return f"( {op_map[opcode]} {left} {right} )"

        if kind == "ArraySubscriptExpr":
            inner = node.get("inner", [])
            arr = self.convert_expr(inner[0], env)
            idx = self.convert_expr(inner[1], env)
            return f"( select {arr} {idx} )"

        if kind == "MemberExpr":
            field = node.get("name")
            field_arr = self.add_field_array(field)
            base = self.convert_expr(node.get("inner", [None])[0], env)
            return f"( select {env.get(field_arr, field_arr)} {base} )"

        if kind == "CallExpr":
            inner = node.get("inner", [])
            if not inner:
                return "true"

            callee = self.get_callee_name(inner[0])

            if callee == "unknown":
                return "true"

            if callee in ["assume", "assert"]:
                if len(inner) >= 2:
                    return self.convert_expr(inner[1], env)
                return "true"

            return "true"

        return "true"

    def convert_lvalue(self, node, env=None):
        if env is None:
            env = {}

        if node is None:
            return ""

        kind = node.get("kind")

        if kind == "DeclRefExpr":
            name = self.get_decl_name(node)
            return name

        if kind in ["ImplicitCastExpr", "ParenExpr"]:
            inner = node.get("inner", [])
            if inner:
                return self.convert_lvalue(inner[0], env)

        if kind == "ArraySubscriptExpr":
            inner = node.get("inner", [])
            arr_name = self.get_decl_name(inner[0])
            arr = env.get(arr_name, arr_name)
            idx = self.convert_expr(inner[1], env)
            return ("array", arr_name, arr, idx)

        if kind == "MemberExpr":
            field = node.get("name")
            field_arr_name = self.add_field_array(field)
            field_arr = env.get(field_arr_name, field_arr_name)
            base = self.convert_expr(node.get("inner", [None])[0], env)
            return ("field", field_arr_name, field_arr, base)

        if kind == "UnaryOperator" and node.get("opcode") == "*":
            ptr = self.convert_expr(node.get("inner", [None])[0], env)
            if "heap" not in self.state_vars:
                self.add_array("heap")
            return ("deref", "heap", env.get("heap", "heap"), ptr)

        return self.convert_expr(node, env)

    def visit(self, node, context="global"):
        if node is None:
            return

        kind = node.get("kind")

        if kind == "FunctionDecl" and node.get("name") != "main":
            return

        if kind == "VarDecl":
            self.add_var_by_type(node.get("name"), self.get_type(node))

        elif kind == "BinaryOperator":
            if node.get("opcode") == "=":
                inner = node.get("inner", [])
                lhs_node = inner[0]
                rhs_node = inner[1]

                if context == "pre":
                    self.pre_items.append(("assign", lhs_node, rhs_node))
                elif context == "loop":
                    self.loop_items.append(("assign", lhs_node, rhs_node))

        elif kind == "UnaryOperator":
            if node.get("opcode") in ["++", "--"] and context == "loop":
                self.loop_items.append(("inc", node))

        elif kind == "CallExpr":
            inner = node.get("inner", [])
            if inner:
                callee = self.get_callee_name(inner[0])

                if callee == "assume":
                    if len(inner) >= 2 and context == "pre":
                        self.pre_items.append(("assume", inner[1]))

                elif callee == "assert":
                    if len(inner) >= 2:
                        self.post_assertion = inner[1]

        elif kind == "ForStmt":
            inner = node.get("inner", [])

            def is_null_node(n):
                return n is None or n.get("kind") in [None, "<<<NULL>>>"]

            # Clang JSON commonly stores ForStmt children as:
            #   0: init, 1: optional condition variable, 2: condition, 3: increment, 4: body
            # Some simpler dumps may omit the optional condition variable and use:
            #   0: init, 1: condition, 2: increment, 3: body
            init_node = inner[0] if len(inner) > 0 else None
            if not is_null_node(init_node):
                self.visit(init_node, context="pre")

            cond_node = None
            inc_node = None
            body_node = None

            if len(inner) >= 5:
                cond_node = inner[2]
                inc_node = inner[3]
                body_node = inner[4]
            elif len(inner) >= 4:
                cond_node = inner[1]
                inc_node = inner[2]
                body_node = inner[3]

            if not is_null_node(cond_node):
                self.loop_condition = cond_node

            if not is_null_node(body_node):
                self.visit(body_node, context="loop")

            if not is_null_node(inc_node):
                # for-loop increment is part of the loop transition after the body
                self.visit(inc_node, context="loop")

        elif kind == "WhileStmt":
            inner = node.get("inner", [])
            if len(inner) >= 2:
                self.loop_condition = inner[0]
                self.visit(inner[1], context="loop")

        elif kind == "IfStmt":
            inner = node.get("inner", [])

            if context == "loop":
                if len(inner) >= 1:
                    self.loop_if_condition = inner[0]
                if len(inner) >= 2:
                    self.visit(inner[1], context="loop")
                if len(inner) >= 3:
                    self.visit(inner[2], context="loop")
            else:
                if len(inner) >= 1:
                    self.post_conditions.append(inner[0])
                if len(inner) >= 2:
                    self.visit(inner[1], context="post")
                if len(inner) >= 3:
                    self.visit(inner[2], context="post")

        for child in node.get("inner", []):
            if kind in ["FunctionDecl", "WhileStmt", "ForStmt", "IfStmt"]:
                if kind == "FunctionDecl" and node.get("name") == "main":
                    self.visit(child, context="pre")
                continue

            if context == "global":
                self.visit(child, context="pre")
            else:
                self.visit(child, context=context)

    def build_initial_ssa(self):
        self.ssa_vars = []
        self.ssa_sorts = {}
        self.ssa_counter = {}

        current = {}

        for v in self.state_vars:
            current[v] = self.new_ssa(v)

        return current

    def assign_to_env(self, lhs_node, rhs_node, env, lines):
        lhs = self.convert_lvalue(lhs_node, env)
        rhs = self.convert_expr(rhs_node, env)

        if isinstance(lhs, str):
            nxt = self.new_ssa(lhs)
            lines.append(f"\t\t( = {nxt} {rhs} )")
            env[lhs] = nxt
            return lhs

        if isinstance(lhs, tuple):
            kind = lhs[0]

            if kind == "array":
                _, arr_name, arr_current, idx = lhs
                nxt = self.new_ssa(arr_name)
                lines.append(f"\t\t( = {nxt} ( store {arr_current} {idx} {rhs} ) )")
                env[arr_name] = nxt
                return arr_name

            if kind == "field":
                _, field_name, field_current, base = lhs
                nxt = self.new_ssa(field_name)
                lines.append(f"\t\t( = {nxt} ( store {field_current} {base} {rhs} ) )")
                env[field_name] = nxt
                return field_name

            if kind == "deref":
                _, heap_name, heap_current, ptr = lhs
                nxt = self.new_ssa(heap_name)
                lines.append(f"\t\t( = {nxt} ( store {heap_current} {ptr} {rhs} ) )")
                env[heap_name] = nxt
                return heap_name

        return None

    def generate_pre_fun(self):
        current = self.build_initial_ssa()
        params = self.state_vars + self.ssa_vars

        body_lines = []

        for item in self.pre_items:
            if item[0] == "assign":
                _, lhs_node, rhs_node = item
                self.assign_to_env(lhs_node, rhs_node, current, body_lines)

            elif item[0] == "assume":
                _, expr_node = item
                body_lines.append(f"\t\t{self.convert_expr(expr_node, current)}")

        for v in self.state_vars:
            body_lines.append(f"\t\t( = {v} {current[v]} )")

        params = self.state_vars + self.ssa_vars

        lines = []
        lines.append(f"( define-fun pre-f ( {self.params(params)} ) Bool")
        lines.append("\t( and")
        lines.extend(body_lines)
        lines.append("\t)")
        lines.append(")")
        return "\n".join(lines)

    def latest_pre_env(self):
        current = {}
        counter_backup = dict(self.ssa_counter)

        for v in self.state_vars:
            current[v] = f"{v}_0"

        local_counter = {v: 1 for v in self.state_vars}

        for item in self.pre_items:
            if item[0] == "assign":
                lhs = self.convert_lvalue(item[1], current)

                if isinstance(lhs, str):
                    if lhs not in local_counter:
                        # Defensive repair: if a declaration was missed by the AST/type collector,
                        # register it as Int to avoid KeyError. Normal paths should not use this.
                        self.add_scalar(lhs)
                        current[lhs] = f"{lhs}_0"
                        local_counter[lhs] = 1
                    current[lhs] = f"{lhs}_{local_counter[lhs]}"
                    local_counter[lhs] += 1

                elif isinstance(lhs, tuple):
                    if lhs[0] == "array":
                        arr = lhs[1]
                        current[arr] = f"{arr}_{local_counter[arr]}"
                        local_counter[arr] += 1
                    elif lhs[0] == "field":
                        field = lhs[1]
                        current[field] = f"{field}_{local_counter[field]}"
                        local_counter[field] += 1
                    elif lhs[0] == "deref":
                        heap = lhs[1]
                        current[heap] = f"{heap}_{local_counter[heap]}"
                        local_counter[heap] += 1

        self.ssa_counter = counter_backup
        return current

    def generate_trans_fun(self):
        pre_env = self.latest_pre_env()

        loop_env = dict(pre_env)
        for v in self.state_vars:
            loop_env[v] = v

        base_vars = self.state_vars
        primed_vars = [self.prime(v) for v in base_vars]
        params = base_vars + primed_vars + self.ssa_vars

        normal_lines = []
        assigned = set()

        if self.loop_condition is not None:
            cond = self.convert_expr(self.loop_condition, loop_env)
            if cond != "true":
                normal_lines.append(f"\t\t\t{cond}")

        if self.loop_if_condition is not None:
            if_cond = self.convert_expr(self.loop_if_condition, loop_env)
            normal_lines.append(f"\t\t\t{if_cond}")

        for item in self.loop_items:
            if item[0] == "assign":
                _, lhs_node, rhs_node = item
                lhs = self.convert_lvalue(lhs_node, loop_env)
                rhs = self.convert_expr(rhs_node, loop_env)

                if isinstance(lhs, str):
                    normal_lines.append(f"\t\t\t( = {self.prime(lhs)} {rhs} )")
                    assigned.add(lhs)

                elif isinstance(lhs, tuple):
                    if lhs[0] == "array":
                        _, arr_name, arr_current, idx = lhs
                        normal_lines.append(
                            f"\t\t\t( = {self.prime(arr_name)} ( store {arr_current} {idx} {rhs} ) )"
                        )
                        assigned.add(arr_name)

                    elif lhs[0] == "field":
                        _, field_name, field_current, base = lhs
                        normal_lines.append(
                            f"\t\t\t( = {self.prime(field_name)} ( store {field_current} {base} {rhs} ) )"
                        )
                        assigned.add(field_name)

                    elif lhs[0] == "deref":
                        _, heap_name, heap_current, ptr = lhs
                        normal_lines.append(
                            f"\t\t\t( = {self.prime(heap_name)} ( store {heap_current} {ptr} {rhs} ) )"
                        )
                        assigned.add(heap_name)

            elif item[0] == "inc":
                _, inc_node = item
                inner = inc_node.get("inner", [])
                if inner:
                    lhs = self.convert_lvalue(inner[0], loop_env)
                    opcode = inc_node.get("opcode")

                    if isinstance(lhs, str):
                        if opcode == "++":
                            normal_lines.append(f"\t\t\t( = {self.prime(lhs)} ( + {lhs} 1 ) )")
                        elif opcode == "--":
                            normal_lines.append(f"\t\t\t( = {self.prime(lhs)} ( - {lhs} 1 ) )")
                        assigned.add(lhs)

        for v in base_vars:
            if v not in assigned:
                normal_lines.append(f"\t\t\t( = {self.prime(v)} {v} )")

        lines = []
        lines.append(f"( define-fun trans-f ( {self.params(params)} ) Bool")
        lines.append("\t( or")

        lines.append("\t\t( and")
        for v in base_vars:
            lines.append(f"\t\t\t( = {self.prime(v)} {v} )")
        lines.append("\t\t)")

        lines.append("\t\t( and")
        lines.extend(normal_lines)
        lines.append("\t\t)")

        if self.loop_if_condition is not None:
            lines.append("\t\t( and")

            if self.loop_condition is not None:
                cond = self.convert_expr(self.loop_condition, loop_env)
                if cond != "true":
                    lines.append(f"\t\t\t{cond}")

            if_cond = self.convert_expr(self.loop_if_condition, loop_env)
            lines.append(f"\t\t\t( not {if_cond} )")

            for v in base_vars:
                lines.append(f"\t\t\t( = {self.prime(v)} {v} )")

            lines.append("\t\t)")

        lines.append("\t)")
        lines.append(")")
        return "\n".join(lines)

    def generate_post_fun(self):
        pre_env = self.latest_pre_env()

        env = dict(pre_env)
        for v in self.state_vars:
            env[v] = v

        params = self.state_vars + self.ssa_vars

        lines = []
        lines.append(f"( define-fun post-f ( {self.params(params)} ) Bool")
        lines.append("\t( or")

        lines.append("\t\t( not")
        lines.append("\t\t\t( and")
        for v in self.state_vars:
            lines.append(f"\t\t\t\t( = {v} {env[v]} )")
        lines.append("\t\t\t)")
        lines.append("\t\t)")

        lines.append("\t\t( not")
        lines.append("\t\t\t( and")

        if self.loop_condition is not None:
            cond = self.convert_expr(self.loop_condition, env)
            if cond != "true":
                lines.append(f"\t\t\t\t( not {cond} )")

        for cond_node in self.post_conditions:
            lines.append(f"\t\t\t\t{self.convert_expr(cond_node, env)}")

        if self.post_assertion is not None:
            assertion = self.convert_expr(self.post_assertion, env)
            lines.append(f"\t\t\t\t( not {assertion} )")

        lines.append("\t\t\t)")
        lines.append("\t\t)")
        lines.append("\t)")
        lines.append(")")
        return "\n".join(lines)

    def generate_smt2(self):
        pre_fun = self.generate_pre_fun()
        trans_fun = self.generate_trans_fun()
        post_fun = self.generate_post_fun()

        state_vars = self.state_vars
        primed_vars = [self.prime(v) for v in state_vars]

        lines = []
        lines.append("(set-logic ALL)")
        lines.append("")

        lines.append("( declare-const NULL Int )")
        lines.append("( assert ( = NULL 0 ) )")
        lines.append("")

        if self.uses_shift:
            lines.append("( define-fun-rec pow2 ( ( n Int ) ) Int")
            lines.append("\t( ite ( <= n 0 ) 1 ( * 2 ( pow2 ( - n 1 ) ) ) )")
            lines.append(")")
            lines.append("")

        for v in state_vars:
            lines.append(f"( declare-const {v} {self.smt_sort(v)} )")
            lines.append(f"( declare-const {self.prime(v)} {self.smt_sort(v)} )")

        lines.append("")

        for s in self.ssa_vars:
            lines.append(f"( declare-const {s} {self.smt_sort(s)} )")

        lines.append("")

        lines.append(f"( define-fun inv-f( {self.params(state_vars)} ) Bool")
        lines.append(SPLIT)
        lines.append(")")
        lines.append("")

        lines.append(pre_fun)
        lines.append("")
        lines.append(trans_fun)
        lines.append("")
        lines.append(post_fun)
        lines.append("")

        args = self.args(state_vars)
        prime_args = self.args(primed_vars)

        pre_args = self.args(state_vars + self.ssa_vars)
        trans_args = self.args(state_vars + primed_vars + self.ssa_vars)
        post_args = self.args(state_vars + self.ssa_vars)

        lines.append(SPLIT)
        lines.append("( assert ( not")
        lines.append("\t( =>")
        lines.append(f"\t\t( pre-f {pre_args}  )")
        lines.append(f"\t\t( inv-f {args} )")
        lines.append("\t)")
        lines.append("))")
        lines.append("")

        lines.append(SPLIT)
        lines.append("( assert ( not")
        lines.append("\t( =>")
        lines.append("\t\t( and")
        lines.append(f"\t\t\t( inv-f {args} )")
        lines.append(f"\t\t\t( trans-f {trans_args} )")
        lines.append("\t\t)")
        lines.append(f"\t\t( inv-f {prime_args} )")
        lines.append("\t)")
        lines.append("))")
        lines.append("")

        lines.append(SPLIT)
        lines.append("( assert ( not")
        lines.append("\t( =>")
        lines.append(f"\t\t( inv-f {args}  )")
        lines.append(f"\t\t( post-f {post_args} )")
        lines.append("\t)")
        lines.append("))")

        return "\n".join(lines)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("input_c")
    parser.add_argument("-o", "--output", default="output.smt2")
    parser.add_argument("--keep-ast", action="store_true")
    args = parser.parse_args()

    ast_file = "ast.json"

    converter = C2SMTConverter()
    converter.clang_to_json_ast(args.input_c, ast_file)

    ast = converter.load_ast(ast_file)
    converter.collect_record_fields(ast)
    converter.visit(ast, context="global")

    smt_code = converter.generate_smt2()
    Path(args.output).write_text(smt_code, encoding="utf-8")

    if not args.keep_ast:
        Path(ast_file).unlink(missing_ok=True)

    print(f"[OK] generated: {args.output}")


if __name__ == "__main__":
    main()

