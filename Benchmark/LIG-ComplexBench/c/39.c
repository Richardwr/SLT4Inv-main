//svcomp_loop_lit_count_by_nondet.c
int main() {
    // variable declarations
    int i, j, k, n;
    // pre-conditions
    i = 0;
    k = 0;
    assume( n > 0);
    assume( j > 0);
    // loop body
    while(i < n) {
        k = k + 1;
        i = i + j;
    }
    // post-conditions
    assert(k <= n);
}


