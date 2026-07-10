//Course_homework_queue_dequeue.c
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
    int n;
    int i;
    int value;
    bool empty;
    // pre-conditions
    assume(n >= 0);
    assume(n <= MAX_SIZE);
    for(i = 0; i < n; i++){
        queue[i] = i;
    }
    front = 0;
    rear = n;
    empty = false;
    // loop body
    while(front < rear){
        value = queue[front];
        assert(value >= 0);
        front = front + 1;
    }
    // post-conditions
    assert(front == rear);
    assert(empty == false);
    return 0;
}
