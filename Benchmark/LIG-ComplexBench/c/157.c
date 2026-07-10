//Course_homework_string_copy.c
#include <assert.h>
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    char src[1000];
    char dst[1000];
    int n;
    int i;
    // pre-conditions
    assume(n >= 0);
    assume(n < 1000);
    for(i = 0; i < n; i++){
        src[i] = 'x';
    }
    src[n] = '\0';
    i = 0;
    // loop body
    while(src[i] != '\0'){
        dst[i] = src[i];
        i = i + 1;
    }
    dst[i] = '\0';
    // post-conditions
    assert(i == n);
    return 0;
}
