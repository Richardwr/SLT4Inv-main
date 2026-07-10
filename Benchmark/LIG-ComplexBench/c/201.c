//Github_linked_stack_simulation.c
#include <assert.h>
#include <stdlib.h>
#define MAX_SIZE 1000
void assume(int cond){
    if(!cond) while(1);
}
struct StackNode{
    int data;
    struct StackNode *next;
};
int node_value(int x){
    return x + 1;
}
int main(){
    // variable declarations
    struct StackNode nodes[MAX_SIZE];
    struct StackNode *top;
    struct StackNode *p;
    int n;
    int i;
    int push_count;
    int pop_count;
    int sum;
    // pre-conditions
    assume(n >= 0);
    assume(n <= MAX_SIZE);
    top=NULL;
    i=0;
    push_count=0;
    // loop body
    while(i<n){
        nodes[i].data=node_value(i);
        nodes[i].next=top;
        top=&nodes[i];
        push_count=push_count+1;
        i=i+1;
    }
    pop_count=0;
    sum=0;
    p=top;
    while(p != NULL){
        sum=sum+p->data;
        pop_count=pop_count+1;
        p=p->next;
    }
    // post-conditions
    assert(push_count == n);
    assert(pop_count == n);
    assert(sum >= n);
    return 0;
}
