//Course_homework_array_nonnegative_check.c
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
    bool ok;
    // pre-conditions
    assume(n >= 0);
    assume(n <= 1000);
    for(i = 0; i < n; i++){
        a[i] = i + 10;
    }
    i = 0;
    ok = true;
    // loop body
    while(i < n){
        if(a[i] < 0){
            ok = false;
        }
        i = i + 1;
    }
    // post-conditions
    assert(ok == true);
    return 0;
}
