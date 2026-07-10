//Course_homework_stack_copy.c
#include <assert.h>
#define MAX_SIZE 1000
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int stack1[MAX_SIZE];
    int stack2[MAX_SIZE];
    int n;
    int top1;
    int top2;
    int value;
    int i;
    // pre-conditions
    assume(n >= 0);
    assume(n <= MAX_SIZE);
    for(i = 0; i < n; i++){
        stack1[i] = i;
    }
    top1 = n;
    top2 = 0;
    // loop body
    while(top1 > 0){
        top1 = top1 - 1;
        value = stack1[top1];
        stack2[top2] = value;
        top2 = top2 + 1;
    }
    // post-conditions
    assert(top1 == 0);
    assert(top2 == n);
    return 0;
}
