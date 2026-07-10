//Course_homework_tree_height_approx.c
#include <assert.h>
#define MAX_SIZE 1000
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int n;
    int nodes_at_level;
    int total;
    int height;
    // pre-conditions
    assume(n >= 0);
    assume(n <= MAX_SIZE);
    nodes_at_level = 1;
    total = 0;
    height = 0;
    // loop body
    while(total < n){
        total = total + nodes_at_level;
        nodes_at_level = nodes_at_level * 2;
        height = height + 1;
    }
    // post-conditions
    if(n > 0){
        assert(height > 0);
    }
    assert(total >= n);
    return 0;
}
