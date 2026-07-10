//Course_homework_binary_tree_weight_sum.c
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
    bool valid;
};
int main(){
    // variable declarations
    struct TreeNode tree[MAX_SIZE];
    int n;
    int i;
    int sum;
    // pre-conditions
    assume(n >= 0);
    assume(n <= MAX_SIZE);
    for(i = 0; i < n; i++){
        tree[i].value = 1;
        tree[i].left = 2 * i + 1;
        tree[i].right = 2 * i + 2;
        tree[i].valid = true;
    }
    for(i = n; i < MAX_SIZE; i++){
        tree[i].value = 0;
        tree[i].left = -1;
        tree[i].right = -1;
        tree[i].valid = false;
    }
    i = 0;
    sum = 0;
    // loop body
    while(i < n){
        if(tree[i].valid){
            sum = sum + tree[i].value;
        }
        i = i + 1;
    }
    // post-conditions
    assert(sum == n);
    return 0;
}
