//Course_homework_difference_array_restore.c
#include <assert.h>
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int n;
    int i;
    int diff[1000];
    int a[1000];
    // pre-conditions
    assume(n > 0);
    assume(n <= 1000);
    diff[0] = 1;
    for(i = 1; i < n; i++){
        diff[i] = 1;
    }
    a[0] = diff[0];
    i = 1;
    // loop body
    while(i < n){
        a[i] = a[i - 1] + diff[i];
        i = i + 1;
    }
    // post-conditions
    for(i = 0; i < n; i++){
        assert(a[i] == i + 1);
    }
    return 0;
}
