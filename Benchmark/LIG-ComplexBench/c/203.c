//Github_matrix_vector_multiply_struct.c
#include <assert.h>
#define MAX_N 100
void assume(int cond){
    if(!cond) while(1);
}
struct LinearSystem{
    int matrix[MAX_N][MAX_N];
    int vector[MAX_N];
    int result[MAX_N];
};
int multiply(int x,int y){
    return x * y;
}
int main(){
    // variable declarations
    struct LinearSystem sys;
    int n;
    int i;
    int j;
    // pre-conditions
    assume(n >= 0);
    assume(n <= MAX_N);
    for(i=0;i<n;i++){
        sys.vector[i]=1;
        sys.result[i]=0;
        for(j=0;j<n;j++){
            sys.matrix[i][j]=1;
        }
    }
    i=0;
    // loop body
    while(i<n){
        j=0;
        sys.result[i]=0;
        while(j<n){
            sys.result[i]=sys.result[i]+multiply(sys.matrix[i][j],sys.vector[j]);
            j=j+1;
        }
        i=i+1;
    }
    // post-conditions
    for(i=0;i<n;i++){
        assert(sys.result[i] == n);
    }
    return 0;
}
