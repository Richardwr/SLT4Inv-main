//Course_homework_float_average.c
#include <assert.h>
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int n;
    int i;
    double a[1000];
    double sum;
    double avg;
    // pre-conditions
    assume(n > 0);
    assume(n <= 1000);
    for(i = 0; i < n; i++){
        a[i] = 1.0;
    }
    i = 0;
    sum = 0.0;
    // loop body
    while(i < n){
        sum = sum + a[i];
        i = i + 1;
    }
    avg = sum / n;
    // post-conditions
    assert(avg == 1.0);
    return 0;
}
