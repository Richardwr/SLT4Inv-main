//Course_homework_heap_sift_down.c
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
    int left;
    int right;
    int largest;
    int temp;
    int i;
    // pre-conditions
    assume(n > 0);
    assume(n <= MAX_SIZE);
    for(i = 0; i < n; i++){
        heap[i] = n - i;
    }
    idx = 0;
    // loop body
    while(idx < n){
        left = 2 * idx + 1;
        right = 2 * idx + 2;
        largest = idx;
        if(left < n && heap[left] > heap[largest]){
            largest = left;
        }
        if(right < n && heap[right] > heap[largest]){
            largest = right;
        }
        if(largest != idx){
            temp = heap[idx];
            heap[idx] = heap[largest];
            heap[largest] = temp;
            idx = largest;
        } else {
            idx = n;
        }
    }
    // post-conditions
    assert(idx >= n || idx >= 0);
    return 0;
}
