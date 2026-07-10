//Course_homework_matrix_col_sum.c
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
    int col_sum[100];
    // pre-conditions
    assume(n >= 0);
    assume(n <= 100);
    assume(m >= 0);
    assume(m <= 100);
    for(j = 0; j < m; j++){
        col_sum[j] = 0;
    }
    for(i = 0; i < n; i++){
        for(j = 0; j < m; j++){
            a[i][j] = 1;
        }
    }
    j = 0;
    // loop body
    while(j < m){
        i = 0;
        while(i < n){
            col_sum[j] = col_sum[j] + a[i][j];
            i = i + 1;
        }
        j = j + 1;
    }
    // post-conditions
    for(j = 0; j < m; j++){
        assert(col_sum[j] == n);
    }
    return 0;
}
