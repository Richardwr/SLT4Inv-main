//Course_homework_array_all_even.c
#include <assert.h>
#include <stdbool.h>
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int n;
    int i;
    int a[1000];
    bool all_even;
    // pre-conditions
    assume(n >= 0);
    assume(n <= 1000);
    for(i = 0; i < n; i++){
        a[i] = 2 * i;
    }
    i = 0;
    all_even = true;
    // loop body
    while(i < n){
        if(a[i] % 2 != 0){
            all_even = false;
        }
        i = i + 1;
    }
    // post-conditions
    assert(all_even == true);
    return 0;
}
