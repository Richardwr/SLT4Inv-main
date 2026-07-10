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
    while (unknown()) {
        if (unknown()) {
            if (m < 60) {
                m = m + 1;
            }
            else {
                assert(m == 60);
                m = 0;
            }
        }
    }
    // post-conditions
    assert( m >= 0 && m <= 60);
}