//Course_homework_circular_queue_dequeue.c
#include <assert.h>
#include <stdbool.h>
#define MAX_SIZE 1000
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int queue[MAX_SIZE];
    int front;
    int rear;
    int size;
    int n;
    int i;
    int value;
    bool empty;
    // pre-conditions
    assume(n >= 0);
    assume(n < MAX_SIZE);
    for(i = 0; i < n; i++){
        queue[i] = i;
    }
    front = 0;
    rear = n;
    size = n;
    empty = false;
    // loop body
    while(size > 0){
        value = queue[front];
        assert(value >= 0);
        front = (front + 1) % MAX_SIZE;
        size = size - 1;
    }
    // post-conditions
    assert(size == 0);
    assert(empty == false);
    return 0;
}
