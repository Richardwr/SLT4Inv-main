//svcomp_loop_lit_mcmillan2006.c
#include<stdio.h>
#include<stdlib.h>
int main() {
    // variable declarations
    int n;
    // pre-conditions
    assume(0 <= n && n <= 1000);
    int *x = malloc(n * sizeof(int));
    // loop body
    for (int i = 0; i < n; i++)
        x[i] = 0;
    // post-conditions
    for (int i = 0; i < n; i++)
        assert(x[i] == 0);
}
