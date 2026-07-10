//svcomp_loop_lit_bhmr2007.c
int main() {
    // variable declarations
    int i, n, a, b;
    // pre-conditions
    i = 0;
    a = 0;
    b = 0;
    assume(n > 0);
    // loop body
    while (i < n) {
        if (unknown()) {
            a = a + 1;
            b = b + 2;
        } else {
            a = a + 2;
            b = b + 1;
        }
        i = i + 1;
    }
    // post-conditions
    assert(a + b == 3*n);
}

