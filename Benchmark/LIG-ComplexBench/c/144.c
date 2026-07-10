//Course_homework_array_count_zero.c
#include <assert.h>
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int n;
    int i;
    int a[1000];
    int zero_count;
    // pre-conditions
    assume(n >= 0);
    assume(n <= 1000);
    for(i = 0; i < n; i++){
        a[i] = i % 3;
    }
    i = 0;
    zero_count = 0;
    // loop body
    while(i < n){
        if(a[i] == 0){
            zero_count = zero_count + 1;
        }
        i = i + 1;
    }
    // post-conditions
    assert(zero_count >= 0);
    assert(zero_count <= n);
    return 0;
}
