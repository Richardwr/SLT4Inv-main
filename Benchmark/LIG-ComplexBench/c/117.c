//Course_homework_array_range_sum.c
#include <assert.h>
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int n;
    int l;
    int r;
    int i;
    int a[1000];
    int sum;
    // pre-conditions
    assume(n >= 0);
    assume(n <= 1000);
    assume(l >= 0);
    assume(r <= n);
    assume(l <= r);
    for(i = 0; i < n; i++){
        a[i] = 1;
    }
    i = l;
    sum = 0;
    // loop body
    while(i < r){
        sum = sum + a[i];
        i = i + 1;
    }
    // post-conditions
    assert(sum == r - l);
    return 0;
}
