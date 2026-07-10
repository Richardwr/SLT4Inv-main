//GPT-5.5_generation_complex_tree_array.c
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
    int subtree_size;
    bool valid;
};
int child_depth(int d){
    return d+1;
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
    int count;
    int depth_sum;
    bool ok;
    // pre-conditions
    assume(n >= 0);
    assume(n < MAX_SIZE);
    for(i=0;i<n;i++){
        tree[i].value=1;
        tree[i].left=2*i+1;
        tree[i].right=2*i+2;
        tree[i].depth=0;
        tree[i].subtree_size=1;
        tree[i].valid=true;
    }
    front=0;
    rear=0;
    count=0;
    depth_sum=0;
    ok=true;
    if(n>0){
        queue[rear]=0;
        rear=rear+1;
    }
    // loop body
    while(front<rear){
        idx=queue[front];
        front=front+1;
        count=count+1;
        depth_sum=depth_sum+tree[idx].depth;
        if(tree[idx].left<n){
            tree[tree[idx].left].depth=child_depth(tree[idx].depth);
            queue[rear]=tree[idx].left;
            rear=rear+1;
        }
        if(tree[idx].right<n){
            tree[tree[idx].right].depth=child_depth(tree[idx].depth);
            queue[rear]=tree[idx].right;
            rear=rear+1;
        }
    }
    i=n-1;
    while(i>=0){
        tree[i].subtree_size=1;
        if(tree[i].left<n){
            tree[i].subtree_size=tree[i].subtree_size+tree[tree[i].left].subtree_size;
        }
        if(tree[i].right<n){
            tree[i].subtree_size=tree[i].subtree_size+tree[tree[i].right].subtree_size;
        }
        if(tree[i].subtree_size<=0){
            ok=false;
        }
        i=i-1;
    }
    // post-conditions
    assert(count == n);
    assert(depth_sum >= 0);
    assert(ok == true);
    if(n>0){
        assert(tree[0].subtree_size == n);
    }
    return 0;
}
