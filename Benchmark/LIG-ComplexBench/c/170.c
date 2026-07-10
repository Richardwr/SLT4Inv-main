//Course_homework_stack_max.c
#include <assert.h>
#define MAX_SIZE 1000
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int stack[MAX_SIZE];
    int n;
    int top;
    int max;
    int value;
    int i;
    // pre-conditions
    assume(n > 0);
    assume(n <= MAX_SIZE);
    for(i = 0; i < n; i++){
        stack[i] = i;
    }
    top = n;
    max = stack[n - 1];
    // loop body
    while(top > 0){
        top = top - 1;
        value = stack[top];
        if(value > max){
            max = value;
        }
    }
    // post-conditions
    for(i = 0; i < n; i++){
        assert(max >= stack[i]);
    }
    return 0;
}
