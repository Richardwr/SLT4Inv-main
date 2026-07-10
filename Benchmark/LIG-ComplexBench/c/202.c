//Github_tree_subtree_size_dynamic.c
#include <assert.h>
#define MAX_SIZE 1000
void assume(int cond){
    if(!cond) while(1);
}
struct TreeNode{
    int left;
    int right;
    int size;
};
int main(){
    // variable declarations
    struct TreeNode tree[MAX_SIZE];
    int n;
    int i;
    int left;
    int right;
    // pre-conditions
    assume(n >= 0);
    assume(n <= MAX_SIZE);
    for(i=0;i<n;i++){
        tree[i].left=2*i+1;
        tree[i].right=2*i+2;
        tree[i].size=1;
    }
    i=n-1;
    // loop body
    while(i>=0){
        left=tree[i].left;
        right=tree[i].right;
        tree[i].size=1;
        if(left<n){
            tree[i].size=tree[i].size+tree[left].size;
        }
        if(right<n){
            tree[i].size=tree[i].size+tree[right].size;
        }
        i=i-1;
    }
    // post-conditions
    if(n>0){
        assert(tree[0].size == n);
    }
    for(i=0;i<n;i++){
        assert(tree[i].size >= 1);
    }
    return 0;
}
