//svcomp_loop_lit_gsv2008.c
int main() {
    // variable declarations
    int x,y,LARGE_INT;
    // pre-conditions
    x = -50;
    assert(-1000 < y && y < LARGE_INT);
    // loop body
    while (x < 0) {
	    x = x + y;
	    y++;
    }
    // post-conditions
    assert(y > 0);
}
