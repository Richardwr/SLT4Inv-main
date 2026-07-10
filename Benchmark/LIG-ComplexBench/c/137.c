//Course_homework_heap_sift_up.c
#include <assert.h>
#define MAX_SIZE 1000
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int heap[MAX_SIZE];
    int n;
    int idx;
    int parent;
    int temp;
    int i;
    // pre-conditions
    assume(n > 0);
    assume(n <= MAX_SIZE);
    for(i = 0; i < n; i++){
        heap[i] = i;
    }
    idx = n - 1;
    // loop body
    while(idx > 0){
        parent = (idx - 1) / 2;
        if(heap[parent] < heap[idx]){
            temp = heap[parent];
            heap[parent] = heap[idx];
            heap[idx] = temp;
            idx = parent;
        } else {
            idx = 0;
        }
    }
    // post-conditions
    assert(idx == 0);
    return 0;
}
