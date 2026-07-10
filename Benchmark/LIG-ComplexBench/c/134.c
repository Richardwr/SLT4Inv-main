//Course_homework_tree_level_order_count.c
#include <assert.h>
#include <stdbool.h>
#define MAX_SIZE 1000
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int tree[MAX_SIZE];
    bool valid[MAX_SIZE];
    int queue[MAX_SIZE];
    int front;
    int rear;
    int n;
    int count;
    int idx;
    int left;
    int right;
    int i;
    // pre-conditions
    assume(n >= 0);
    assume(n < MAX_SIZE);
    for(i = 0; i < n; i++){
        tree[i] = i;
        valid[i] = true;
    }
    for(i = n; i < MAX_SIZE; i++){
        valid[i] = false;
    }
    front = 0;
    rear = 0;
    count = 0;
    if(n > 0){
        queue[rear] = 0;
        rear = rear + 1;
    }
    // loop body
    while(front < rear){
        idx = queue[front];
        front = front + 1;
        if(valid[idx]){
            count = count + 1;
            left = 2 * idx + 1;
            right = 2 * idx + 2;
            if(left < n){
                queue[rear] = left;
                rear = rear + 1;
            }
            if(right < n){
                queue[rear] = right;
                rear = rear + 1;
            }
        }
    }
    // post-conditions
    assert(count == n);
    return 0;
}
