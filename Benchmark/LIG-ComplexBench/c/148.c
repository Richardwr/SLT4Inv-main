//Course_homework_array_adjacent_diff.c
#include <assert.h>
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int n;
    int i;
    int a[1000];
    int diff[1000];
    // pre-conditions
    assume(n > 0);
    assume(n <= 1000);
    for(i = 0; i < n; i++){
        a[i] = 2 * i;
    }
    i = 1;
    // loop body
    while(i < n){
        diff[i] = a[i] - a[i - 1];
        i = i + 1;
    }
    // post-conditions
    for(i = 1; i < n; i++){
        assert(diff[i] == 2);
    }
    return 0;
}
