//Course_homework_tree_leaf_weight_sum.c
#include <assert.h>
#define MAX_SIZE 1000
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int n;
    int i;
    int left;
    int right;
    int value[MAX_SIZE];
    int leaf_sum;
    // pre-conditions
    assume(n >= 0);
    assume(n <= MAX_SIZE);
    for(i = 0; i < n; i++){
        value[i] = 1;
    }
    i = 0;
    leaf_sum = 0;
    // loop body
    while(i < n){
        left = 2 * i + 1;
        right = 2 * i + 2;
        if(left >= n && right >= n){
            leaf_sum = leaf_sum + value[i];
        }
        i = i + 1;
    }
    // post-conditions
    assert(leaf_sum >= 0);
    assert(leaf_sum <= n);
    return 0;
}
