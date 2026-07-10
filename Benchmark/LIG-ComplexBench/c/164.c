//Course_homework_bool_array_exists_true.c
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
    bool exists_true;
    // pre-conditions
    assume(n > 0);
    assume(n <= 1000);
    for(i = 0; i < n; i++){
        b[i] = false;
    }
    b[n - 1] = true;
    i = 0;
    exists_true = false;
    // loop body
    while(i < n){
        if(b[i] == true){
            exists_true = true;
        }
        i = i + 1;
    }
    // post-conditions
    assert(exists_true == true);
    return 0;
}
