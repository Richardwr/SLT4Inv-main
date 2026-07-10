//Course_homework_array_two_pointer_sum.c
#include <assert.h>
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int n;
    int left;
    int right;
    int a[1000];
    int sum;
    int i;
    // pre-conditions
    assume(n >= 0);
    assume(n <= 1000);
    for(i = 0; i < n; i++){
        a[i] = 1;
    }
    left = 0;
    right = n - 1;
    sum = 0;
    // loop body
    while(left <= right){
        if(left == right){
            sum = sum + a[left];
        } else {
            sum = sum + a[left] + a[right];
        }
        left = left + 1;
        right = right - 1;
    }
    // post-conditions
    assert(sum == n);
    return 0;
}
