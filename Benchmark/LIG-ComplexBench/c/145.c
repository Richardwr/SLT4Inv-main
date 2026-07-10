//Course_homework_array_count_greater_than_threshold.c
#include <assert.h>
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int n;
    int i;
    int threshold;
    int a[1000];
    int count;
    // pre-conditions
    assume(n >= 0);
    assume(n <= 1000);
    threshold = 10;
    for(i = 0; i < n; i++){
        a[i] = i;
    }
    i = 0;
    count = 0;
    // loop body
    while(i < n){
        if(a[i] > threshold){
            count = count + 1;
        }
        i = i + 1;
    }
    // post-conditions
    assert(count >= 0);
    assert(count <= n);
    return 0;
}
