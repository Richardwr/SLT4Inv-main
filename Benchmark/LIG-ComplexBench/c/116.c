//Course_homework_array_reverse_swap.c
#include <assert.h>
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int n;
    int left;
    int right;
    int temp;
    int a[1000];
    // pre-conditions
    assume(n >= 0);
    assume(n <= 1000);
    for(left = 0; left < n; left++){
        a[left] = left;
    }
    left = 0;
    right = n - 1;
    // loop body
    while(left < right){
        temp = a[left];
        a[left] = a[right];
        a[right] = temp;
        left = left + 1;
        right = right - 1;
    }
    // post-conditions
    assert(left >= right);
    return 0;
}
