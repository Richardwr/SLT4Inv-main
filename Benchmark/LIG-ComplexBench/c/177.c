//Course_homework_linked_list_filter_nonnegative_count.c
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
    struct Node *p;
    int n;
    int i;
    int kept;
    // pre-conditions
    assume(n >= 0);
    assume(n <= 1000);
    for(i = 0; i < n; i++){
        nodes[i].data = i;
        nodes[i].next = i + 1 < n ? &nodes[i + 1] : NULL;
    }
    p = n > 0 ? &nodes[0] : NULL;
    kept = 0;
    // loop body
    while(p != NULL){
        if(p->data >= 0){
            kept = kept + 1;
        }
        p = p->next;
    }
    // post-conditions
    assert(kept == n);
    return 0;
}
