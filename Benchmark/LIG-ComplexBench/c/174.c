//Course_homework_linked_list_count_greater.c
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
    int threshold;
    int count;
    // pre-conditions
    assume(n >= 0);
    assume(n <= 1000);
    threshold = 10;
    for(i = 0; i < n; i++){
        nodes[i].data = i;
        nodes[i].next = i + 1 < n ? &nodes[i + 1] : NULL;
    }
    head = n > 0 ? &nodes[0] : NULL;
    p = head;
    count = 0;
    // loop body
    while(p != NULL){
        if(p->data > threshold){
            count = count + 1;
        }
        p = p->next;
    }
    // post-conditions
    assert(count >= 0);
    assert(count <= n);
    return 0;
}
