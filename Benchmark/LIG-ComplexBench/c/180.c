//Course_homework_tree_parent_index_check.c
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
    int parent[MAX_SIZE];
    bool ok;
    // pre-conditions
    assume(n > 0);
    assume(n <= MAX_SIZE);
    parent[0] = -1;
    for(i = 1; i < n; i++){
        parent[i] = (i - 1) / 2;
    }
    i = 1;
    ok = true;
    // loop body
    while(i < n){
        if(parent[i] < 0 || parent[i] >= i){
            ok = false;
        }
        i = i + 1;
    }
    // post-conditions
    assert(ok == true);
    return 0;
}
