//Course_homework_matrix_all_nonnegative.c
#include <assert.h>
#include <stdbool.h>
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
    bool ok;
    // pre-conditions
    assume(n >= 0);
    assume(n <= 100);
    assume(m >= 0);
    assume(m <= 100);
    for(i = 0; i < n; i++){
        for(j = 0; j < m; j++){
            a[i][j] = i + j;
        }
    }
    i = 0;
    ok = true;
    // loop body
    while(i < n){
        j = 0;
        while(j < m){
            if(a[i][j] < 0){
                ok = false;
            }
            j = j + 1;
        }
        i = i + 1;
    }
    // post-conditions
    assert(ok == true);
    return 0;
}
