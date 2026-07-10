//Course_homework_gcd_euclid_loop.c
#include <assert.h>
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int a;
    int b;
    int x;
    int y;
    int r;
    // pre-conditions
    assume(a > 0);
    assume(b > 0);
    x = a;
    y = b;
    // loop body
    while(y != 0){
        r = x % y;
        x = y;
        y = r;
    }
    // post-conditions
    assert(x > 0);
    assert(y == 0);
    return 0;
}
