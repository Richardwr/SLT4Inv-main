//Course_homework_linked_list_array_cross_check.c
#include <assert.h>
#include <stdlib.h>
#include <stdbool.h>
#define MAX_SIZE 1000
void assume(int cond){
    if(!cond) while(1);
}
struct Node{
    int data;
    int index;
    struct Node *next;
};
int is_even(int x){
    return x % 2 == 0;
}
int main(){
    // variable declarations
    struct Node nodes[MAX_SIZE];
    struct Node *head;
    struct Node *p;
    int mirror[MAX_SIZE];
    int n;
    int i;
    int count;
    int even_count;
    bool index_ok;
    // pre-conditions
    assume(n >= 0);
    assume(n <= MAX_SIZE);
    for(i=0;i<n;i++){
        nodes[i].data=i;
        nodes[i].index=i;
        nodes[i].next=(i+1<n)?&nodes[i+1]:NULL;
        mirror[i]=-1;
    }
    head=(n>0)?&nodes[0]:NULL;
    p=head;
    count=0;
    even_count=0;
    index_ok=true;
    // loop body
    while(p != NULL){
        mirror[count]=p->data;
        if(p->index != count){
            index_ok=false;
        }
        if(is_even(p->data)){
            even_count=even_count+1;
        }
        count=count+1;
        p=p->next;
    }
    // post-conditions
    assert(count == n);
    assert(even_count >= 0);
    assert(even_count <= n);
    assert(index_ok == true);
    for(i=0;i<n;i++){
        assert(mirror[i] == i);
    }
    return 0;
}
