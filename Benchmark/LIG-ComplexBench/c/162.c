//Course_homework_bool_toggle_loop.c
#include <assert.h>
#include <stdbool.h>
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int n;
    int i;
    bool flag;
    // pre-conditions
    assume(n >= 0);
    assume(n <= 1000);
    i = 0;
    flag = false;
    // loop body
    while(i < n){
        flag = !flag;
        i = i + 1;
    }
    // post-conditions
    assert(i == n);
    return 0;
}
