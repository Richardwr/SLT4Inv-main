//Course_homework_matrix_init.c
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
    // pre-conditions
    assume(n >= 0);
    assume(n <= 100);
    assume(m >= 0);
    assume(m <= 100);
    i = 0;
    // loop body
    while(i < n){
        j = 0;
        while(j < m){
            a[i][j] = i + j;
            j = j + 1;
        }
        i = i + 1;
    }
    // post-conditions
    for(i = 0; i < n; i++){
        for(j = 0; j < m; j++){
            assert(a[i][j] >= 0);
        }
    }
    return 0;
}
