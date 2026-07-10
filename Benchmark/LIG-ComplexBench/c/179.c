//Course_homework_tree_depth_array.c
#include <assert.h>
#define MAX_SIZE 1000
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int n;
    int i;
    int parent;
    int depth[MAX_SIZE];
    // pre-conditions
    assume(n > 0);
    assume(n <= MAX_SIZE);
    depth[0] = 0;
    i = 1;
    // loop body
    while(i < n){
        parent = (i - 1) / 2;
        depth[i] = depth[parent] + 1;
        i = i + 1;
    }
    // post-conditions
    for(i = 0; i < n; i++){
        assert(depth[i] >= 0);
    }
    return 0;
}
