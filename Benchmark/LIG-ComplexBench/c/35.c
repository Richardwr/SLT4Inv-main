//svcomp_loop_lit_hh2012-ex1b.c
int main() {
    // variable declarations
    int i,j;
    // pre-conditions
    i = 0;
    // loop body
    while (i < 100) {
        int j = 0;
        while (j < 100) {
            j++;
            assert(j <= 100);
        }
        i++;
        assert(i <= 100);
    }
    // post-conditions
    assert(i == 100);
}
