//GPT-5.5_generation_complex_linked_list.c
#include <assert.h>
#include <stdlib.h>
#include <stdbool.h>
#define MAX_SIZE 1000
void assume(int cond){
    if(!cond) while(1);
}
struct Node{
    int data;
    int tag;
    bool marked;
    struct Node *next;
};
int mark_rule(int x){
    return x % 2 == 1;
}
int main(){
    // variable declarations
    struct Node nodes[MAX_SIZE];
    struct Node *head;
    struct Node *p;
    int n;
    int i;
    int count;
    int marked;
    int sum;
    bool ok;
    // pre-conditions
    assume(n >= 0);
    assume(n <= MAX_SIZE);
    for(i=0;i<n;i++){
        nodes[i].data=i;
        nodes[i].tag=0;
        nodes[i].marked=false;
        nodes[i].next=(i+1<n)?&nodes[i+1]:NULL;
    }
    head=(n>0)?&nodes[0]:NULL;
    p=head;
    count=0;
    marked=0;
    sum=0;
    ok=true;
    // loop body
    while(p!=NULL){
        p->tag=count;
        if(mark_rule(p->data)){
            p->marked=true;
            marked=marked+1;
        }
        count=count+1;
        p=p->next;
    }
    p=head;
    while(p!=NULL){
        if(p->tag < 0){
            ok=false;
        }
        if(p->marked){
            sum=sum+p->data;
        }
        p=p->next;
    }
    // post-conditions
    assert(count == n);
    assert(marked >= 0);
    assert(marked <= n);
    assert(sum >= 0);
    assert(ok == true);
    return 0;
}
