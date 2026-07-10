//Course_homework_matrix_sum.c
#include <assert.h>
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int n;
    int m;
    int i;
    int j;
    int a[100][100];
    int sum;
    // pre-conditions
    assume(n >= 0);
    assume(n <= 100);
    assume(m >= 0);
    assume(m <= 100);
    for(i = 0; i < n; i++){
        for(j = 0; j < m; j++){
            a[i][j] = 1;
        }
    }
    i = 0;
    sum = 0;
    // loop body
    while(i < n){
        j = 0;
        while(j < m){
            sum = sum + a[i][j];
            j = j + 1;
        }
        i = i + 1;
    }
    // post-conditions
    assert(sum == n * m);
    return 0;
}
