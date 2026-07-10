//Course_homework_string_length_count.c
#include <assert.h>
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    char s[1000];
    int n;
    int i;
    int len;
    // pre-conditions
    assume(n >= 0);
    assume(n < 1000);
    for(i = 0; i < n; i++){
        s[i] = 'a';
    }
    s[n] = '\0';
    len = 0;
    // loop body
    while(s[len] != '\0'){
        len = len + 1;
    }
    // post-conditions
    assert(len == n);
    return 0;
}
