//Course_homework_matrix_border_count.c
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
    int count;
    // pre-conditions
    assume(n > 0);
    assume(n <= 100);
    assume(m > 0);
    assume(m <= 100);
    i = 0;
    count = 0;
    // loop body
    while(i < n){
        j = 0;
        while(j < m){
            if(i == 0 || j == 0 || i == n - 1 || j == m - 1){
                count = count + 1;
            }
            j = j + 1;
        }
        i = i + 1;
    }
    // post-conditions
    assert(count >= 1);
    assert(count <= n * m);
    return 0;
}
