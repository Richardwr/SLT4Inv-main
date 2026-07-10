//Course_homework_string_reverse.c
#include <assert.h>
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    char s[1000];
    int n;
    int left;
    int right;
    char tmp;
    int i;
    // pre-conditions
    assume(n >= 0);
    assume(n < 1000);
    for(i = 0; i < n; i++){
        s[i] = 'a';
    }
    s[n] = '\0';
    left = 0;
    right = n - 1;
    // loop body
    while(left < right){
        tmp = s[left];
        s[left] = s[right];
        s[right] = tmp;
        left = left + 1;
        right = right - 1;
    }
    // post-conditions
    assert(left >= right);
    return 0;
}
