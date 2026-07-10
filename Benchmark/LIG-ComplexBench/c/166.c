//Course_homework_matrix_diagonal_sum.c
#include <assert.h>
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int n;
    int i;
    int a[100][100];
    int sum;
    // pre-conditions
    assume(n >= 0);
    assume(n <= 100);
    for(i = 0; i < n; i++){
        a[i][i] = 1;
    }
    i = 0;
    sum = 0;
    // loop body
    while(i < n){
        sum = sum + a[i][i];
        i = i + 1;
    }
    // post-conditions
    assert(sum == n);
    return 0;
}
