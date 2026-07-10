//svcomp_loops_for_bounded_loop1.c
int main() {
    // variable declarations
    int i, j, k, n, x, y;
    // pre-conditions
    i=0;
    x=0;
    y=0;
    assume(n > 0);
    // loop body
    for(i=0; i<n; i++)
    {
        x = x-y;
        x = x+y;
    }
    // post-conditions
    assert(x==0);
}
