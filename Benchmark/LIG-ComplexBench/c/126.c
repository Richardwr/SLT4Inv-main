//Course_homework_stack_sum_pop.c
#include <assert.h>
#define MAX_SIZE 1000
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int stack[MAX_SIZE];
    int top;
    int n;
    int i;
    int sum;
    // pre-conditions
    assume(n >= 0);
    assume(n <= MAX_SIZE);
    for(i = 0; i < n; i++){
        stack[i] = 1;
    }
    top = n;
    sum = 0;
    // loop body
    while(top > 0){
        top = top - 1;
        sum = sum + stack[top];
    }
    // post-conditions
    assert(top == 0);
    assert(sum == n);
    return 0;
}
