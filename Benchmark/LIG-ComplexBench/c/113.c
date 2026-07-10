//Course_homework_array_prefix_max.c
#include <assert.h>
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int n;
    int i;
    int a[1000];
    int max_prefix[1000];
    int current_max;
    // pre-conditions
    assume(n > 0);
    assume(n <= 1000);
    for(i = 0; i < n; i++){
        a[i] = i;
    }
    i = 0;
    current_max = a[0];
    // loop body
    while(i < n){
        if(a[i] > current_max){
            current_max = a[i];
        }
        max_prefix[i] = current_max;
        i = i + 1;
    }
    // post-conditions
    for(i = 0; i < n; i++){
        assert(max_prefix[i] >= a[i]);
    }
    return 0;
}
