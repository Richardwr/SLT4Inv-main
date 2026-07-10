//Course_homework_array_sorted_check.c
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
    bool sorted;
    // pre-conditions
    assume(n >= 0);
    assume(n <= 1000);
    for(i = 0; i < n; i++){
        a[i] = i;
    }
    sorted = true;
    i = 1;
    // loop body
    while(i < n){
        if(a[i] < a[i - 1]){
            sorted = false;
        }
        i = i + 1;
    }
    // post-conditions
    assert(sorted == true);
    return 0;
}
