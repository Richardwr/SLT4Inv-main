//Course_homework_array_linear_search.c
#include <assert.h>
#include <stdbool.h>
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int n;
    int i;
    int target;
    int a[1000];
    bool found;
    // pre-conditions
    assume(n >= 0);
    assume(n <= 1000);
    target = 7;
    for(i = 0; i < n; i++){
        a[i] = i;
    }
    i = 0;
    found = false;
    // loop body
    while(i < n){
        if(a[i] == target){
            found = true;
        }
        i = i + 1;
    }
    // post-conditions
    if(n > 7){
        assert(found == true);
    }
    return 0;
}
