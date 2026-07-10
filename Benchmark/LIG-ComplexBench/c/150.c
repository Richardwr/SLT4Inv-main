//Course_homework_array_sliding_window_sum.c
#include <assert.h>
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int n;
    int k;
    int i;
    int a[1000];
    int window_sum;
    // pre-conditions
    assume(n >= 0);
    assume(n <= 1000);
    assume(k >= 0);
    assume(k <= n);
    for(i = 0; i < n; i++){
        a[i] = 1;
    }
    i = 0;
    window_sum = 0;
    // loop body
    while(i < k){
        window_sum = window_sum + a[i];
        i = i + 1;
    }
    // post-conditions
    assert(window_sum == k);
    return 0;
}
