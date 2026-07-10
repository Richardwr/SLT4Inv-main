//Course_homework_matrix_diagonal_init.c
#include <assert.h>
void assume(int cond){
    if(!cond) while(1);
}
int main(){
    // variable declarations
    int n;
    int i;
    int j;
    int a[100][100];
    // pre-conditions
    assume(n >= 0);
    assume(n <= 100);
    i = 0;
    // loop body
    while(i < n){
        j = 0;
        while(j < n){
            if(i == j){
                a[i][j] = 1;
            } else {
                a[i][j] = 0;
            }
            j = j + 1;
        }
        i = i + 1;
    }
    // post-conditions
    for(i = 0; i < n; i++){
        assert(a[i][i] == 1);
    }
    return 0;
}
