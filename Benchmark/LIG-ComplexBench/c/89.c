//Course_homework_array_init_linear.c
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
    assume(n > 0);
    assume(n <= 1000);
    i = 0;
    // loop body
    while(i < n){
        a[i] = i + 1;
        i = i + 1;
    }
    // post-conditions
    for(i = 0; i < n; i++){
        assert(a[i] >= 1);
        assert(a[i] == i + 1);
    }
    return 0;
}
