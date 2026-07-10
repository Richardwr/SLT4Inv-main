//Course_homework_fibonacci_array.c
#include <assert.h>
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int n;
    int i;
    int fib[1000];
    // pre-conditions
    assume(n >= 2);
    assume(n <= 1000);
    fib[0] = 0;
    fib[1] = 1;
    i = 2;
    // loop body
    while(i < n){
        fib[i] = fib[i - 1] + fib[i - 2];
        i = i + 1;
    }
    // post-conditions
    for(i = 2; i < n; i++){
        assert(fib[i] >= fib[i - 1]);
    }
    return 0;
}
