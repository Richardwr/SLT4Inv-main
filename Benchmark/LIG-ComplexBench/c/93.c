//Course_homework_array_count_positive.c
#include <assert.h>
#include <stdbool.h>
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int n;
    int i;
    int count;
    int a[1000];
    bool all_nonnegative;
    // pre-conditions
    assume(n >= 0);
    assume(n <= 1000);
    for(i = 0; i < n; i++){
        a[i] = i + 1;
    }
    i = 0;
    count = 0;
    all_nonnegative = true;
    // loop body
    while(i < n){
        if(a[i] > 0){
            count = count + 1;
        }
        if(a[i] < 0){
            all_nonnegative = false;
        }
        i = i + 1;
    }
    // post-conditions
    assert(count == n);
    assert(all_nonnegative == true);
    return 0;
}
