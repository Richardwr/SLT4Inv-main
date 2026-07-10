//svcomp_loop_lit_cggmp2005.c
int main() {
    // variable declarations
    int i,j;
    // pre-conditions
    i = 1;
    j = 10;
    // loop body
    while (j >= i) {
        i = i + 2;
        j = -1 + j;
    }
    // post-conditions
    assert(j == 6);
}
