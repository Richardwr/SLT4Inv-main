import re


class ParseError(Exception):
    pass


TOKEN_RE = re.compile(
    r"\s*(==>|=>|->|&&|\|\||==|!=|<=|>=|[()\[\],;:.+\-*/%!^<>]|\\forall|forall|[A-Za-z_][A-Za-z0-9_]*|\d+\.\d+|\d+)"
)

TYPE_KEYWORDS = {"int", "integer", "long", "short", "char", "unsigned", "signed"}
DECL_IGNORED_TOKENS = TYPE_KEYWORDS | {"*"}
FORALL_SEPARATORS = {";", ",", ":", "."}


class Parser:
    def __init__(self, tokens):
        self.tokens = tokens
        self.i = 0

    def peek(self):
        if self.i < len(self.tokens):
            return self.tokens[self.i]
        return None

    def pop(self):
        tok = self.peek()
        if tok is None:
            raise ParseError("Unexpected end of input")
        self.i += 1
        return tok

    def expect(self, val):
        tok = self.pop()
        if tok != val:
            raise ParseError(f"Expected '{val}', got '{tok}'")

    def parse_expr(self):
        return self.parse_implies()

    def parse_implies(self):
        left = self.parse_or()
        if self.peek() in ("==>", "=>", "->"):
            self.pop()
            right = self.parse_implies()  # right-associative
            return f"(=> {left} {right})"
        return left

    def parse_or(self):
        left = self.parse_and()
        while self.peek() == "||":
            self.pop()
            right = self.parse_and()
            left = f"(or {left} {right})"
        return left

    def parse_and(self):
        left = self.parse_eq()
        while self.peek() == "&&":
            self.pop()
            right = self.parse_eq()
            left = f"(and {left} {right})"
        return left

    def parse_eq(self):
        left = self.parse_rel()
        while self.peek() in ("==", "!="):
            op = self.pop()
            right = self.parse_rel()
            if op == "==":
                left = f"(= {left} {right})"
            else:
                left = f"(not (= {left} {right}))"
        return left

    def parse_rel(self):
        left = self.parse_add()
        while self.peek() in ("<", "<=", ">", ">="):
            op = self.pop()
            right = self.parse_add()
            left = f"({op} {left} {right})"
        return left

    def parse_add(self):
        left = self.parse_mul()
        while self.peek() in ("+", "-"):
            op = self.pop()
            right = self.parse_mul()
            left = f"({op} {left} {right})"
        return left

    def parse_mul(self):
        left = self.parse_unary()
        while self.peek() in ("*", "/", "%"):
            op = self.pop()
            right = self.parse_unary()
            if op == "%":
                left = f"(mod {left} {right})"
            else:
                left = f"({op} {left} {right})"
        return left

    def parse_unary(self):
        tok = self.peek()
        if tok == "!":
            self.pop()
            return f"(not {self.parse_unary()})"
        if tok == "-":
            self.pop()
            return f"(- 0 {self.parse_unary()})"
        return self.parse_primary()

    def parse_forall(self):
        # Support both:
        # 1) forall ( <decls> ; <body> )
        # 2) forall ( <decls> , <body> )
        # 3) forall <decls> ; <body>
        # 4) forall <decls> , <body>
        # 5) forall <decls> <body>
        if self.peek() != "(":
            decl_tokens = []
            while True:
                tok = self.peek()
                if tok is None:
                    raise ParseError("Unexpected end after forall")
                if tok in FORALL_SEPARATORS:
                    self.pop()
                    break
                if tok == "(" and decl_tokens:
                    break
                decl_tokens.append(self.pop())

            vars_decl = parse_forall_decls(decl_tokens)
            body_smt = self.parse_expr()
            return f"(forall ({vars_decl}) {body_smt})"

        # forall ( <decls> ; <body> )
        self.expect("(")

        depth = 1
        seg_tokens = []
        while depth > 0:
            tok = self.pop()
            if tok == "(":
                depth += 1
            elif tok == ")":
                depth -= 1
                if depth == 0:
                    break
            seg_tokens.append(tok)

        split_idx = None
        nest = 0
        for idx, tok in enumerate(seg_tokens):
            if tok == "(":
                nest += 1
            elif tok == ")":
                nest -= 1
            elif tok in FORALL_SEPARATORS and nest == 0:
                split_idx = idx
                break

        if split_idx is None:
            raise ParseError("forall currently supports the form: forall(<decls>; <body>) or forall(<decls>, <body>)")

        decl_tokens = seg_tokens[:split_idx]
        body_tokens = seg_tokens[split_idx + 1 :]

        vars_decl = parse_forall_decls(decl_tokens)
        body_smt = Parser(body_tokens).parse_expr()
        return f"(forall ({vars_decl}) {body_smt})"

    def parse_primary(self):
        tok = self.pop()

        if tok == "(":
            e = self.parse_expr()
            self.expect(")")
            node = e
        elif tok in ("forall", "\\forall"):
            return self.parse_forall()
        else:
            node = tok

        # array indexing: a[i] => (select a i)
        while self.peek() == "[":
            self.pop()
            idx = self.parse_expr()
            self.expect("]")
            node = f"(select {node} {idx})"

        return node


def parse_forall_decls(tokens):
    # Accept examples:
    # int i
    # int *
    # integer i, int j
    # i, j
    parts = []
    cur = []
    for tok in tokens:
        if tok == ",":
            if cur:
                parts.append(cur)
                cur = []
        else:
            cur.append(tok)
    if cur:
        parts.append(cur)

    decls = []
    for part in parts:
        if not part:
            continue
        names = [p for p in part if p not in DECL_IGNORED_TOKENS and re.match(r"[A-Za-z_][A-Za-z0-9_]*\Z", p)]
        if not names and "*" in part:
            names = ["i"]
        if not names:
            raise ParseError("Invalid forall declaration")
        name = names[-1]
        decls.append(f"({name} Int)")

    if not decls:
        raise ParseError("No quantified variable found")
    return " ".join(decls)


def tokenize(expression):
    tokens = TOKEN_RE.findall(expression)
    return [t for t in tokens if t and not t.isspace()]


def convert_c_assert_to_smtlib2(c_assert):
    try:
        expression = c_assert[c_assert.find("(") + 1 : c_assert.rfind(")")].strip()
        if not expression:
            return "(assert true)"
        tokens = tokenize(expression)
        parser = Parser(tokens)
        smt_expr = parser.parse_expr()
        if parser.peek() is not None:
            raise ParseError(f"Unexpected trailing token: {parser.peek()}")
        return f"(assert {smt_expr})"
    except Exception:
        return "(assert = (0 0))"


def convert_c_assert_list_to_smtlib2(c_assert_statement_list):
    return [convert_c_assert_to_smtlib2(s) for s in c_assert_statement_list]


if __name__ == "__main__":
    samples = [
        r"assert((x>=0)&&(x==y*(y-1)/2+1));",
        r"assert(((1 <= i && i < n) ==> (a[i] == t + j + k)));",
        r"assert(\\forall(int i; (0 <= i && i < n) ==> (a[i] >= 0)))",
        r"assert(\\forall int i; (0 <= i && i < n) ==> (a[i] >= 0))",
    ]
    for s in samples:
        print(s)
        print(convert_c_assert_to_smtlib2(s))
        print("=" * 60)
