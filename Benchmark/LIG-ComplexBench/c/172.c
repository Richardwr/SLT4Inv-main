//Course_homework_queue_copy.c
#include <assert.h>
#define MAX_SIZE 1000
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int q1[MAX_SIZE];
    int q2[MAX_SIZE];
    int n;
    int front;
    int rear;
    int k;
    int i;
    // pre-conditions
    assume(n >= 0);
    assume(n <= MAX_SIZE);
    for(i = 0; i < n; i++){
        q1[i] = i;
    }
    front = 0;
    rear = n;
    k = 0;
    // loop body
    while(front < rear){
        q2[k] = q1[front];
        k = k + 1;
        front = front + 1;
    }
    // post-conditions
    assert(k == n);
    assert(front == rear);
    return 0;
}
