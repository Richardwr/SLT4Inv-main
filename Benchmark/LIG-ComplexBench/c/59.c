//svcomp_loops_terminator_02-2.c
#include <stdbool.h>
int main()
{
    // variable declarations
    int x;
    int z;
    bool tmp;
    // loop body
    while(x<100 && z>100)
    {

        if (tmp) {
            x++;
        } else {
            x--;
            z--;
        }
    }
    // post-conditions
    assert(x>=100 || z<=100);
}
