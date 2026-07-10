//Course_homework_float_error_accumulation.c
#include <assert.h>
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int n;
    int i;
    double x;
    double eps;
    // pre-conditions
    assume(n >= 0);
    assume(n <= 1000);
    x = 0.0;
    eps = 0.001;
    i = 0;
    // loop body
    while(i < n){
        x = x + eps;
        i = i + 1;
    }
    // post-conditions
    assert(x >= 0.0);
    return 0;
}
