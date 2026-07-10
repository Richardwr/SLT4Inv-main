//Course_homework_tree_weight_sum_again.c
#include <assert.h>
#define MAX_SIZE 1000
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int n;
    int i;
    int value[MAX_SIZE];
    int sum;
    // pre-conditions
    assume(n >= 0);
    assume(n <= MAX_SIZE);
    for(i = 0; i < n; i++){
        value[i] = 1;
    }
    i = 0;
    sum = 0;
    // loop body
    while(i < n){
        sum = sum + value[i];
        i = i + 1;
    }
    // post-conditions
    assert(sum == n);
    return 0;
}
