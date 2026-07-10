//svcomp_loop_lit_bh2017-ex-add.c
int main(){
    // variable declarations
    int m;
    int n;
    int i;
    int j;
    // pre-conditions
    i = 0;
    j = 0;
    // loop body
    while (1) {
        if (unknown()) {
            if (unknown()) {
                if (n < 60) {
                    n = n + 1;
                }
                else {
                    assert(n == 60);
                    n = 0;
                }
            }
        }

    }
    // post-conditions
    assert( n >= 0 && n <= 60);
}