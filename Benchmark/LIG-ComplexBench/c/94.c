//Course_homework_float_array_scale.c
#include <assert.h>
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int n;
    int i;
    double a[1000];
    double factor;
    // pre-conditions
    assume(n >= 0);
    assume(n <= 1000);
    factor = 2.0;
    for(i = 0; i < n; i++){
        a[i] = (double)i;
    }
    i = 0;
    // loop body
    while(i < n){
        a[i] = a[i] * factor;
        i = i + 1;
    }
    // post-conditions
    for(i = 0; i < n; i++){
        assert(a[i] >= 0.0);
    }
    return 0;
}
