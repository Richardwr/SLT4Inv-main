//Course_homework_string_count_a.c
#include <assert.h>
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    char s[1000];
    int n;
    int i;
    int count;
    // pre-conditions
    assume(n >= 0);
    assume(n < 1000);
    for(i = 0; i < n; i++){
        s[i] = 'a';
    }
    s[n] = '\0';
    i = 0;
    count = 0;
    // loop body
    while(s[i] != '\0'){
        if(s[i] == 'a'){
            count = count + 1;
        }
        i = i + 1;
    }
    // post-conditions
    assert(count == n);
    return 0;
}
