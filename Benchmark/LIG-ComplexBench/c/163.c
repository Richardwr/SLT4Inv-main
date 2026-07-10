//Course_homework_bool_array_all_true.c
#include <assert.h>
#include <stdbool.h>
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int n;
    int i;
    bool b[1000];
    bool all_true;
    // pre-conditions
    assume(n >= 0);
    assume(n <= 1000);
    for(i = 0; i < n; i++){
        b[i] = true;
    }
    i = 0;
    all_true = true;
    // loop body
    while(i < n){
        if(b[i] == false){
            all_true = false;
        }
        i = i + 1;
    }
    // post-conditions
    assert(all_true == true);
    return 0;
}
