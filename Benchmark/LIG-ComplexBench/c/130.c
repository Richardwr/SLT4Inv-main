//Course_homework_linked_list_nonnegative.c
#include <assert.h>
#include <stdlib.h>
#include <stdbool.h>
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
    bool ok;
    // pre-conditions
    assume(n >= 0);
    assume(n <= 1000);
    for(i = 0; i < n; i++){
        nodes[i].data = i;
        nodes[i].next = (i + 1 < n) ? &nodes[i + 1] : NULL;
    }
    head = (n > 0) ? &nodes[0] : NULL;
    p = head;
    ok = true;
    // loop body
    while(p != NULL){
        if(p->data < 0){
            ok = false;
        }
        p = p->next;
    }
    // post-conditions
    assert(ok == true);
    return 0;
}
