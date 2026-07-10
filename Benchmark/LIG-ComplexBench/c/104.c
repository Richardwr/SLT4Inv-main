//Course_homework_linked_list_sum.c
#include <assert.h>
#include <stdlib.h>
void assume(int cond){
    if(!cond) while(1);
}
struct Node{
    int data;
    struct Node *next;
};
int main(){
    // variable declarations
    struct Node nodes[1000];
    struct Node *head;
    struct Node *p;
    int n;
    int i;
    int sum;
    // pre-conditions
    assume(n >= 0);
    assume(n <= 1000);
    for(i = 0; i < n; i++){
        nodes[i].data = 1;
        nodes[i].next = (i + 1 < n) ? &nodes[i + 1] : NULL;
    }
    head = (n > 0) ? &nodes[0] : NULL;
    p = head;
    sum = 0;
    // loop body
    while(p != NULL){
        sum = sum + p->data;
        p = p->next;
    }
    // post-conditions
    assert(sum == n);
    return 0;
}
