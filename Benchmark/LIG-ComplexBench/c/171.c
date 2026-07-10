//Course_homework_queue_sum.c
#include <assert.h>
#define MAX_SIZE 1000
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int queue[MAX_SIZE];
    int n;
    int front;
    int rear;
    int sum;
    int i;
    // pre-conditions
    assume(n >= 0);
    assume(n <= MAX_SIZE);
    for(i = 0; i < n; i++){
        queue[i] = 1;
    }
    front = 0;
    rear = n;
    sum = 0;
    // loop body
    while(front < rear){
        sum = sum + queue[front];
        front = front + 1;
    }
    // post-conditions
    assert(sum == n);
    assert(front == rear);
    return 0;
}
