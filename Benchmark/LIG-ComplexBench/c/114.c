//Course_homework_array_prefix_sum.c
#include <assert.h>
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int n;
    int i;
    int a[1000];
    int pref[1000];
    int sum;
    // pre-conditions
    assume(n >= 0);
    assume(n <= 1000);
    for(i = 0; i < n; i++){
        a[i] = 1;
    }
    i = 0;
    sum = 0;
    // loop body
    while(i < n){
        sum = sum + a[i];
        pref[i] = sum;
        i = i + 1;
    }
    // post-conditions
    for(i = 0; i < n; i++){
        assert(pref[i] == i + 1);
    }
    return 0;
}
