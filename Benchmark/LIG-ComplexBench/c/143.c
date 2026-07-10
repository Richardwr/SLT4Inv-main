//Course_homework_array_min.c
#include <assert.h>
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int n;
    int i;
    int a[1000];
    int min;
    // pre-conditions
    assume(n > 0);
    assume(n <= 1000);
    for(i = 0; i < n; i++){
        a[i] = n - i;
    }
    min = a[0];
    i = 1;
    // loop body
    while(i < n){
        if(a[i] < min){
            min = a[i];
        }
        i = i + 1;
    }
    // post-conditions
    for(i = 0; i < n; i++){
        assert(min <= a[i]);
    }
    return 0;
}
