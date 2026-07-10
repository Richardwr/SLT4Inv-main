//Course_homework_array_max.c
#include <assert.h>
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int n;
    int i;
    int a[1000];
    int max;
    // pre-conditions
    assume(n > 0);
    assume(n <= 1000);
    for(i = 0; i < n; i++){
        a[i] = i;
    }
    i = 1;
    max = a[0];
    // loop body
    while(i < n){
        if(a[i] > max){
            max = a[i];
        }
        i = i + 1;
    }
    // post-conditions
    for(i = 0; i < n; i++){
        assert(max >= a[i]);
    }
    return 0;
}
