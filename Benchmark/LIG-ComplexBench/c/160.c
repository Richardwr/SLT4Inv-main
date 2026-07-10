//Course_homework_float_array_max.c
#include <assert.h>
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int n;
    int i;
    double a[1000];
    double max;
    // pre-conditions
    assume(n > 0);
    assume(n <= 1000);
    for(i = 0; i < n; i++){
        a[i] = (double)i;
    }
    max = a[0];
    i = 1;
    // loop body
    while(i < n){
        if(a[i] > max){
            max = a[i];
        }
        i = i + 1;
    }
    // post-conditions
    for(i = 0; i < n; i++){
        assert(max >= a[i]);
    }
    return 0;
}
