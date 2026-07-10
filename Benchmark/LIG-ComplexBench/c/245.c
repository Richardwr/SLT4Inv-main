//GPT-5.5_generation_complex_matrix_nested.c
#include <assert.h>
#include <stdbool.h>
#define MAX_N 100
void assume(int cond){
    if(!cond) while(1);
}
struct MatrixStats{
    int row_sum[MAX_N];
    int col_sum[MAX_N];
    int total;
    bool nonnegative;
};
int cell_value(int i,int j){
    return i + j + 2;
}
int main(){
    // variable declarations
    int a[MAX_N][MAX_N];
    int n;
    int m;
    int i;
    int j;
    struct MatrixStats st;
    // pre-conditions
    assume(n >= 0);
    assume(n <= MAX_N);
    assume(m >= 0);
    assume(m <= MAX_N);
    for(i=0;i<n;i++){
        st.row_sum[i]=0;
    }
    for(j=0;j<m;j++){
        st.col_sum[j]=0;
    }
    st.total=0;
    st.nonnegative=true;
    i=0;
    // loop body
    while(i<n){
        j=0;
        while(j<m){
            a[i][j]=cell_value(i,j);
            st.row_sum[i]=st.row_sum[i]+a[i][j];
            st.col_sum[j]=st.col_sum[j]+a[i][j];
            st.total=st.total+a[i][j];
            if(a[i][j]<0){
                st.nonnegative=false;
            }
            j=j+1;
        }
        i=i+1;
    }
    i=0;
    while(i<n){
        assert(st.row_sum[i] >= 0);
        i=i+1;
    }
    // post-conditions
    assert(st.nonnegative == true);
    assert(st.total >= 0);
    return 0;
}
