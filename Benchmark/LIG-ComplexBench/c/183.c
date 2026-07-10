//Course_homework_tree_dfs_stack_count.c
#include <assert.h>
#include <stdbool.h>
#define MAX_SIZE 1000
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int n;
    int stack[MAX_SIZE];
    int top;
    int idx;
    int left;
    int right;
    int count;
    // pre-conditions
    assume(n >= 0);
    assume(n < MAX_SIZE);
    top = 0;
    count = 0;
    if(n > 0){
        stack[top] = 0;
        top = top + 1;
    }
    // loop body
    while(top > 0){
        top = top - 1;
        idx = stack[top];
        count = count + 1;
        left = 2 * idx + 1;
        right = 2 * idx + 2;
        if(left < n){
            stack[top] = left;
            top = top + 1;
        }
        if(right < n){
            stack[top] = right;
            top = top + 1;
        }
    }
    // post-conditions
    assert(count == n);
    return 0;
}
