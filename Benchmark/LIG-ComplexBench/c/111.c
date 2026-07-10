//Course_homework_array_even_index_count.c
#include <assert.h>
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int n;
    int i;
    int count;
    int a[1000];
    // pre-conditions
    assume(n >= 0);
    assume(n <= 1000);
    for(i = 0; i < n; i++){
        a[i] = i;
    }
    i = 0;
    count = 0;
    // loop body
    while(i < n){
        if(i % 2 == 0){
            count = count + 1;
        }
        i = i + 1;
    }
    // post-conditions
    assert(count >= 0);
    assert(count <= n);
    return 0;
}
