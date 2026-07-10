//Course_homework_stack_of_struct_tasks.c
#include <assert.h>
#include <stdbool.h>
#define MAX_SIZE 1000
void assume(int cond){
    if(!cond) while(1);
}
struct Task{
    int id;
    int cost;
    bool processed;
};
int task_score(struct Task t){
    return t.id + t.cost;
}
int main(){
    // variable declarations
    struct Task stack[MAX_SIZE];
    int n;
    int i;
    int top;
    int total_score;
    struct Task cur;
    // pre-conditions
    assume(n >= 0);
    assume(n <= MAX_SIZE);
    i=0;
    top=0;
    // loop body
    while(i<n){
        stack[top].id=i;
        stack[top].cost=1;
        stack[top].processed=false;
        top=top+1;
        i=i+1;
    }
    total_score=0;
    while(top>0){
        top=top-1;
        cur=stack[top];
        total_score=total_score+task_score(cur);
        stack[top].processed=true;
    }
    // post-conditions
    assert(top == 0);
    assert(total_score >= 0);
    for(i=0;i<n;i++){
        assert(stack[i].processed == true);
    }
    return 0;
}
