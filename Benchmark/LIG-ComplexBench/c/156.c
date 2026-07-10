//Course_homework_string_uppercase_to_lowercase.c
#include <assert.h>
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    char s[1000];
    int n;
    int i;
    // pre-conditions
    assume(n >= 0);
    assume(n < 1000);
    for(i = 0; i < n; i++){
        s[i] = 'A';
    }
    s[n] = '\0';
    i = 0;
    // loop body
    while(s[i] != '\0'){
        if(s[i] >= 'A' && s[i] <= 'Z'){
            s[i] = s[i] + 32;
        }
        i = i + 1;
    }
    // post-conditions
    for(i = 0; i < n; i++){
        assert(s[i] == 'a');
    }
    return 0;
}
