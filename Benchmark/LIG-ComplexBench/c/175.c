//Course_homework_linked_list_to_array.c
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
    int a[1000];
    int n;
    int i;
    // pre-conditions
    assume(n >= 0);
    assume(n <= 1000);
    for(i = 0; i < n; i++){
        nodes[i].data = i;
        nodes[i].next = i + 1 < n ? &nodes[i + 1] : NULL;
    }
    head = n > 0 ? &nodes[0] : NULL;
    p = head;
    i = 0;
    // loop body
    while(p != NULL){
        a[i] = p->data;
        p = p->next;
        i = i + 1;
    }
    // post-conditions
    assert(i == n);
    return 0;
}
