//Course_homework_stack_pop.c
#include <assert.h>
#include <stdbool.h>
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
    int value;
    bool underflow;
    // pre-conditions
    assume(n >= 0);
    assume(n <= MAX_SIZE);
    for(i = 0; i < n; i++){
        stack[i] = i;
    }
    top = n;
    underflow = false;
    // loop body
    while(top > 0){
        top = top - 1;
        value = stack[top];
        assert(value >= 0);
    }
    // post-conditions
    assert(top == 0);
    assert(underflow == false);
    return 0;
}
