//Course_homework_binary_tree_array_count.c
#include <assert.h>
#include <stdbool.h>
#define MAX_SIZE 1000
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int tree[MAX_SIZE];
    bool exists[MAX_SIZE];
    int n;
    int i;
    int count;
    // pre-conditions
    assume(n >= 0);
    assume(n <= MAX_SIZE);
    for(i = 0; i < n; i++){
        tree[i] = i;
        exists[i] = true;
    }
    for(i = n; i < MAX_SIZE; i++){
        exists[i] = false;
    }
    i = 0;
    count = 0;
    // loop body
    while(i < n){
        if(exists[i]){
            count = count + 1;
        }
        i = i + 1;
    }
    // post-conditions
    assert(count == n);
    return 0;
}
