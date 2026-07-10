//Course_homework_factorial_loop.c
#include <assert.h>
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int n;
    int i;
    long long fact;
    // pre-conditions
    assume(n >= 0);
    assume(n <= 20);
    i = 1;
    fact = 1;
    // loop body
    while(i <= n){
        fact = fact * i;
        i = i + 1;
    }
    // post-conditions
    assert(fact >= 1);
    assert(i == n + 1);
    return 0;
}
