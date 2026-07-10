//Course_homework_tree_leaf_count.c
#include <assert.h>
#include <stdbool.h>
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
    int leaf_count;
    bool valid[MAX_SIZE];
    // pre-conditions
    assume(n >= 0);
    assume(n <= MAX_SIZE);
    for(i = 0; i < n; i++){
        valid[i] = true;
    }
    i = 0;
    leaf_count = 0;
    // loop body
    while(i < n){
        left = 2 * i + 1;
        right = 2 * i + 2;
        if(left >= n && right >= n){
            leaf_count = leaf_count + 1;
        }
        i = i + 1;
    }
    // post-conditions
    assert(leaf_count >= 0);
    assert(leaf_count <= n);
    return 0;
}
