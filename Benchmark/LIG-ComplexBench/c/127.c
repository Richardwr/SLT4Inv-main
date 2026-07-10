//Course_homework_circular_queue_enqueue.c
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
    bool full;
    // pre-conditions
    assume(n >= 0);
    assume(n < MAX_SIZE);
    front = 0;
    rear = 0;
    size = 0;
    i = 0;
    full = false;
    // loop body
    while(i < n){
        if(size < MAX_SIZE){
            queue[rear] = i;
            rear = (rear + 1) % MAX_SIZE;
            size = size + 1;
        } else {
            full = true;
        }
        i = i + 1;
    }
    // post-conditions
    assert(size == n);
    assert(full == false);
    return 0;
}
