//Course_homework_array_multiply_two.c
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
    for(i = 0; i < n; i++){
        a[i] = i;
    }
    i = 0;
    // loop body
    while(i < n){
        a[i] = 2 * a[i];
        i = i + 1;
    }
    // post-conditions
    for(i = 0; i < n; i++){
        assert(a[i] == 2 * i);
    }
    return 0;
}
