//GPT-5.5_generation_complex_linked_tree_parent_chain.c
#include <assert.h>
#include <stdlib.h>
#include <stdbool.h>
#define MAX_SIZE 1000
void assume(int cond){
    if(!cond) while(1);
}
struct Node{
    int id;
    int parent;
    int depth;
    struct Node *next;
    bool valid;
};
int parent_of(int i){
    return (i-1)/2;
}
int main(){
    // variable declarations
    struct Node nodes[MAX_SIZE];
    struct Node *head;
    struct Node *p;
    int n;
    int i;
    int count;
    int max_depth;
    bool ok;
    // pre-conditions
    assume(n > 0);
    assume(n <= MAX_SIZE);
    nodes[0].id=0;
    nodes[0].parent=-1;
    nodes[0].depth=0;
    nodes[0].valid=true;
    nodes[0].next=(n>1)?&nodes[1]:NULL;
    i=1;
    // loop body
    while(i<n){
        nodes[i].id=i;
        nodes[i].parent=parent_of(i);
        nodes[i].depth=nodes[nodes[i].parent].depth+1;
        nodes[i].valid=true;
        nodes[i].next=(i+1<n)?&nodes[i+1]:NULL;
        i=i+1;
    }
    head=&nodes[0];
    p=head;
    count=0;
    max_depth=0;
    ok=true;
    while(p!=NULL){
        if(p->id!=0 && p->parent>=p->id){
            ok=false;
        }
        if(p->depth>max_depth){
            max_depth=p->depth;
        }
        count=count+1;
        p=p->next;
    }
    // post-conditions
    assert(count == n);
    assert(max_depth >= 0);
    assert(ok == true);
    return 0;
}
