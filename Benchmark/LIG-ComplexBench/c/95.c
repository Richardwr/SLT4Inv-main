//Course_homework_float_recurrence.c
#include <assert.h>
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int i;
    int n;
    double x;
    // pre-conditions
    assume(n >= 0);
    assume(n <= 1000);
    i = 0;
    x = 1.0;
    // loop body
    while(i < n){
        x = x + 0.5;
        i = i + 1;
    }
    // post-conditions
    assert(x >= 1.0);
    return 0;
}
