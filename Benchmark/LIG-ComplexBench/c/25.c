//svcomp_loop_lit_as2013-hybrid.c
int main(){
    // variable declarations
    int i;
    int j;
    // pre-conditions
    i = 0;
    j = 0;
    // loop body
    while (1) {
        i = i + 1;
        while (j < 10) {
            j = j + 1;
        }
        assert(0 <= j && j <= 10);
        if (i > 9)
           i = 0;
        // post-conditions
        assert(j == 10);
    }
}