//Course_homework_bool_flag_propagation.c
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
    bool seen_true;
    bool b[1000];
    // pre-conditions
    assume(n >= 0);
    assume(n <= 1000);
    for(i = 0; i < n; i++){
        b[i] = false;
    }
    flag = true;
    if(n > 0){
        b[0] = true;
    }
    i = 0;
    seen_true = false;
    // loop body
    while(i < n){
        if(b[i] == flag){
            seen_true = true;
        }
        i = i + 1;
    }
    // post-conditions
    if(n > 0){
        assert(seen_true == true);
    }
    return 0;
}
