//svcomp_loop_lit_cggmp2005b.c
int main() {
    // variable declarations
    int i,j,k;
    // pre-conditions
    i = 0;
    k = 9;
    j = -100;
    // loop body
    while (i <= 100) {
	    i = i + 1;
	    while (j < 20) {
	        j = i + j;
	    }
	    k = 4;
	    while (k <= 3) {
	        k = k + 1;
	    }
    }
    // post-conditions
    assert(k == 4);
}
