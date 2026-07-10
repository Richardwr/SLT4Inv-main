//Course_homework_array_to_linked_list_values.c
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
    int a[1000];
    struct Node nodes[1000];
    int n;
    int i;
    // pre-conditions
    assume(n >= 0);
    assume(n <= 1000);
    for(i = 0; i < n; i++){
        a[i] = i;
    }
    i = 0;
    // loop body
    while(i < n){
        nodes[i].data = a[i];
        nodes[i].next = i + 1 < n ? &nodes[i + 1] : NULL;
        i = i + 1;
    }
    // post-conditions
    for(i = 0; i < n; i++){
        assert(nodes[i].data == a[i]);
    }
    return 0;
}
