//Course_homework_linked_list_max.c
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
    int max;
    // pre-conditions
    assume(n > 0);
    assume(n <= 1000);
    for(i = 0; i < n; i++){
        nodes[i].data = i;
        nodes[i].next = (i + 1 < n) ? &nodes[i + 1] : NULL;
    }
    head = &nodes[0];
    p = head;
    max = p->data;
    // loop body
    while(p != NULL){
        if(p->data > max){
            max = p->data;
        }
        p = p->next;
    }
    // post-conditions
    for(i = 0; i < n; i++){
        assert(max >= nodes[i].data);
    }
    return 0;
}
