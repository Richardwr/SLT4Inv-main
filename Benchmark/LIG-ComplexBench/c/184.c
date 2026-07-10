//Course_homework_heap_parent_child_check.c
#include <assert.h>
#include <stdbool.h>
#define MAX_SIZE 1000
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int heap[MAX_SIZE];
    int n;
    int i;
    int left;
    int right;
    bool ok;
    // pre-conditions
    assume(n >= 1);
    assume(n <= MAX_SIZE);
    for(i = 0; i < n; i++){
        heap[i] = n - i;
    }
    i = 0;
    ok = true;
    // loop body
    while(i < n){
        left = 2 * i + 1;
        right = 2 * i + 2;
        if(left < n && heap[i] < heap[left]){
            ok = false;
        }
        if(right < n && heap[i] < heap[right]){
            ok = false;
        }
        i = i + 1;
    }
    // post-conditions
    assert(ok == true);
    return 0;
}
