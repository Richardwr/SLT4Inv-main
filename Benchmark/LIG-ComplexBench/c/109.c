//Course_homework_array_reverse_init.c
#include <assert.h>
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int n;
    int i;
    int a[1000];
    // pre-conditions
    assume(n >= 0);
    assume(n <= 1000);
    i = n - 1;
    // loop body
    while(i >= 0){
        a[i] = n - i;
        i = i - 1;
    }
    // post-conditions
    for(i = 0; i < n; i++){
        assert(a[i] >= 1);
    }
    return 0;
}
