//Course_homework_array_even_odd_count.c
#include <assert.h>
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int n;
    int i;
    int even_count;
    int odd_count;
    int a[1000];
    // pre-conditions
    assume(n >= 0);
    assume(n <= 1000);
    for(i = 0; i < n; i++){
        a[i] = i;
    }
    i = 0;
    even_count = 0;
    odd_count = 0;
    // loop body
    while(i < n){
        if(a[i] % 2 == 0){
            even_count = even_count + 1;
        } else {
            odd_count = odd_count + 1;
        }
        i = i + 1;
    }
    // post-conditions
    assert(even_count + odd_count == n);
    return 0;
}
