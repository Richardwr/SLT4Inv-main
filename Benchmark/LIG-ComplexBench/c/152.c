//Course_homework_array_palindrome_check.c
#include <assert.h>
#include <stdbool.h>
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int n;
    int left;
    int right;
    int a[1000];
    bool palindrome;
    int i;
    // pre-conditions
    assume(n >= 0);
    assume(n <= 1000);
    for(i = 0; i < n; i++){
        a[i] = 1;
    }
    left = 0;
    right = n - 1;
    palindrome = true;
    // loop body
    while(left < right){
        if(a[left] != a[right]){
            palindrome = false;
        }
        left = left + 1;
        right = right - 1;
    }
    // post-conditions
    assert(palindrome == true);
    return 0;
}
