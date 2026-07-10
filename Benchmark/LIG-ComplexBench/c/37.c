//svcomp_loop_lit_hh2012-ex3.c
int main() {
    // variable declarations
    int i,j;
    // pre-conditions
    i = 0;
    // loop body
    while (i < 4) {
        j = 0;
        while (j < 4) {
            i = i + 1;
            j = j + 1;

        }
        assert(0 <= j && j <= 4 && j <= i && i <= j + 3);
        i = i - j + 1;
    }
    // post-conditions
    assert(i <= j);
}
