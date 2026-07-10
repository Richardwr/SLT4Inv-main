//Course_homework_binary_tree_heap_property.c
#include <assert.h>
#include <stdbool.h>
#define MAX_SIZE 1000
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int tree[MAX_SIZE];
    int n;
    int i;
    int left;
    int right;
    bool heap_ok;
    // pre-conditions
    assume(n >= 1);
    assume(n <= MAX_SIZE);
    for(i = 0; i < n; i++){
        tree[i] = n - i;
    }
    i = 0;
    heap_ok = true;
    // loop body
    while(i < n){
        left = 2 * i + 1;
        right = 2 * i + 2;
        if(left < n && tree[i] < tree[left]){
            heap_ok = false;
        }
        if(right < n && tree[i] < tree[right]){
            heap_ok = false;
        }
        i = i + 1;
    }
    // post-conditions
    assert(heap_ok == true);
    return 0;
}
