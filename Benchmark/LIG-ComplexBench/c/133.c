//Course_homework_linked_list_reverse.c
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
    struct Node *prev;
    struct Node *curr;
    struct Node *next;
    int n;
    int i;
    int count;
    // pre-conditions
    assume(n >= 0);
    assume(n <= 1000);
    for(i = 0; i < n; i++){
        nodes[i].data = i;
        nodes[i].next = (i + 1 < n) ? &nodes[i + 1] : NULL;
    }
    head = (n > 0) ? &nodes[0] : NULL;
    prev = NULL;
    curr = head;
    count = 0;
    // loop body
    while(curr != NULL){
        next = curr->next;
        curr->next = prev;
        prev = curr;
        curr = next;
        count = count + 1;
    }
    head = prev;
    // post-conditions
    assert(count == n);
    return 0;
}
