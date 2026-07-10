//Course_homework_stack_parentheses_check.c
#include <assert.h>
#include <stdbool.h>
#define MAX_SIZE 1000
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    char input[MAX_SIZE];
    int n;
    int i;
    int top;
    bool valid;
    // pre-conditions
    assume(n >= 0);
    assume(n <= MAX_SIZE);
    for(i = 0; i < n; i++){
        input[i] = '(';
    }
    i = 0;
    top = 0;
    valid = true;
    // loop body
    while(i < n){
        if(input[i] == '('){
            top = top + 1;
        } else {
            if(top == 0){
                valid = false;
            } else {
                top = top - 1;
            }
        }
        i = i + 1;
    }
    // post-conditions
    assert(top == n);
    assert(valid == true);
    return 0;
}
