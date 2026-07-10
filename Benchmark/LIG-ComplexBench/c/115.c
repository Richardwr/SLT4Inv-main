//Course_homework_array_square_sum.c
#include <assert.h>
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int n;
    int i;
    int a[1000];
    long long sum_sq;
    // pre-conditions
    assume(n >= 0);
    assume(n <= 1000);
    for(i = 0; i < n; i++){
        a[i] = i;
    }
    i = 0;
    sum_sq = 0;
    // loop body
    while(i < n){
        sum_sq = sum_sq + 1LL * a[i] * a[i];
        i = i + 1;
    }
    // post-conditions
    assert(sum_sq >= 0);
    return 0;
}
