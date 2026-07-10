//Course_homework_array_copy.c
#include <assert.h>
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int n;
    int i;
    int src[1000];
    int dst[1000];
    // pre-conditions
    assume(n >= 0);
    assume(n <= 1000);
    for(i = 0; i < n; i++){
        src[i] = i * 2;
        dst[i] = 0;
    }
    i = 0;
    // loop body
    while(i < n){
        dst[i] = src[i];
        i = i + 1;
    }
    // post-conditions
    for(i = 0; i < n; i++){
        assert(dst[i] == src[i]);
    }
    return 0;
}
