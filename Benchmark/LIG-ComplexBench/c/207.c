//Github_double_linked_list_forward_backward.c
#include <assert.h>
#include <stdlib.h>
#include <stdbool.h>
#define MAX_SIZE 1000
void assume(int cond){
    if(!cond) while(1);
}
struct DNode{
    int data;
    struct DNode *prev;
    struct DNode *next;
};
int valid_value(int x){
    return x >= 0;
}
int main(){
    // variable declarations
    struct DNode nodes[MAX_SIZE];
    struct DNode *head;
    struct DNode *tail;
    struct DNode *p;
    int n;
    int i;
    int forward_count;
    int backward_count;
    bool values_ok;
    // pre-conditions
    assume(n >= 0);
    assume(n <= MAX_SIZE);
    for(i=0;i<n;i++){
        nodes[i].data=i;
        nodes[i].prev=(i>0)?&nodes[i-1]:NULL;
        nodes[i].next=(i+1<n)?&nodes[i+1]:NULL;
    }
    head=n>0?&nodes[0]:NULL;
    tail=n>0?&nodes[n-1]:NULL;
    p=head;
    forward_count=0;
    values_ok=true;
    // loop body
    while(p != NULL){
        if(!valid_value(p->data)){
            values_ok=false;
        }
        forward_count=forward_count+1;
        p=p->next;
    }
    p=tail;
    backward_count=0;
    while(p != NULL){
        backward_count=backward_count+1;
        p=p->prev;
    }
    // post-conditions
    assert(forward_count == n);
    assert(backward_count == n);
    assert(values_ok == true);
    return 0;
}
