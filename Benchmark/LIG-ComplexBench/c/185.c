//Course_homework_heap_find_max_root.c
#include <assert.h>
#define MAX_SIZE 1000
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int heap[MAX_SIZE];
    int n;
    int i;
    int max;
    // pre-conditions
    assume(n > 0);
    assume(n <= MAX_SIZE);
    for(i = 0; i < n; i++){
        heap[i] = n - i;
    }
    max = heap[0];
    i = 1;
    // loop body
    while(i < n){
        if(heap[i] > max){
            max = heap[i];
        }
        i = i + 1;
    }
    // post-conditions
    assert(max == heap[0]);
    return 0;
}
