//Course_homework_stack_push.c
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
    bool overflow;
    // pre-conditions
    assume(n >= 0);
    assume(n <= MAX_SIZE);
    top = 0;
    i = 0;
    overflow = false;
    // loop body
    while(i < n){
        if(top < MAX_SIZE){
            stack[top] = i;
            top = top + 1;
        } else {
            overflow = true;
        }
        i = i + 1;
    }
    // post-conditions
    assert(top == n);
    assert(overflow == false);
    return 0;
}
