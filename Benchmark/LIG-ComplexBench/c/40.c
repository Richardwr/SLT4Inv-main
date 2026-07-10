//svcomp_loop_lit_nested-1.c
int main() {
    // variable declarations
    int n, m, k, i, j;
    // pre-conditions
    k = 0;
    assume(10 <= n && n <= 10000);
    assume(10 <= m && m <= 10000);
    // loop body
    for (i = 0; i < n; i++) {
	    for (j = 0; j < m; j++) {
	        k = k + 1;
	    }
    }
    // post-conditions
    assert(k >= 100);
}

