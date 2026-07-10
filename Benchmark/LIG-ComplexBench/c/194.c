//Course_homework_tree_struct_bfs_depth_sum.c
#include <assert.h>
#include <stdbool.h>
#define MAX_SIZE 1000
void assume(int cond){
    if(!cond) while(1);
}
struct TreeNode{
    int value;
    int left;
    int right;
    int depth;
    bool valid;
};
int child_depth(int parent_depth){
    return parent_depth + 1;
}
int main(){
    // variable declarations
    struct TreeNode tree[MAX_SIZE];
    int queue[MAX_SIZE];
    int n;
    int i;
    int front;
    int rear;
    int idx;
    int left;
    int right;
    int count;
    int depth_sum;
    // pre-conditions
    assume(n >= 0);
    assume(n < MAX_SIZE);
    for(i=0;i<n;i++){
        tree[i].value=i;
        tree[i].left=2*i+1;
        tree[i].right=2*i+2;
        tree[i].depth=0;
        tree[i].valid=true;
    }
    front=0;
    rear=0;
    count=0;
    depth_sum=0;
    if(n>0){
        queue[rear]=0;
        rear=rear+1;
        tree[0].depth=0;
    }
    // loop body
    while(front<rear){
        idx=queue[front];
        front=front+1;
        count=count+1;
        depth_sum=depth_sum+tree[idx].depth;
        left=tree[idx].left;
        right=tree[idx].right;
        if(left<n){
            tree[left].depth=child_depth(tree[idx].depth);
            queue[rear]=left;
            rear=rear+1;
        }
        if(right<n){
            tree[right].depth=child_depth(tree[idx].depth);
            queue[rear]=right;
            rear=rear+1;
        }
    }
    // post-conditions
    assert(count == n);
    assert(depth_sum >= 0);
    for(i=0;i<n;i++){
        assert(tree[i].depth >= 0);
    }
    return 0;
}
