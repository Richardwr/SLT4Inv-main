//svcomp_loop_lit_gcnr2008.c
int main() {
    // variable declarations
    int x,y,z,w;
    // pre-conditions
    x = y = z = w = 0;
    // loop body
    while (y < 10000) {
	    if (unknown()) {
	        x = x + 1;
	        y = y + 100;
	    } else if (unknown()) {
	        if (x >= 4) {
		        x = x + 1;
		        y = y + 1;
	        }
	    } else if (y > 10*w && z >= 100*x) {
	        y = -y;
	    }
	    w = w + 1;
	    z = z + 10;
    }
    // post-conditions
    assert(x >= 4 && y <= 2);
}
