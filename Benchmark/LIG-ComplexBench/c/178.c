//Course_homework_linked_list_even_odd_sum.c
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
    int even_sum;
    int odd_sum;
    // pre-conditions
    assume(n >= 0);
    assume(n <= 1000);
    for(i = 0; i < n; i++){
        nodes[i].data = i;
        nodes[i].next = i + 1 < n ? &nodes[i + 1] : NULL;
    }
    p = n > 0 ? &nodes[0] : NULL;
    even_sum = 0;
    odd_sum = 0;
    // loop body
    while(p != NULL){
        if(p->data % 2 == 0){
            even_sum = even_sum + p->data;
        } else {
            odd_sum = odd_sum + p->data;
        }
        p = p->next;
    }
    // post-conditions
    assert(even_sum >= 0);
    assert(odd_sum >= 0);
    return 0;
}
