//Course_homework_matrix_row_col_stats_with_struct.c
#include <assert.h>
#include <stdbool.h>
#define MAX_N 100
void assume(int cond){
    if(!cond) while(1);
}
struct MatrixStats{
    int row_sum[MAX_N];
    int col_sum[MAX_N];
    bool nonnegative;
};
void init_stats(struct MatrixStats *s,int n,int m){
    int i;
    for(i=0;i<n;i++){
        s->row_sum[i]=0;
    }
    for(i=0;i<m;i++){
        s->col_sum[i]=0;
    }
    s->nonnegative=true;
}
int main(){
    // variable declarations
    int a[MAX_N][MAX_N];
    int n;
    int m;
    int i;
    int j;
    struct MatrixStats stats;
    // pre-conditions
    assume(n >= 0);
    assume(n <= MAX_N);
    assume(m >= 0);
    assume(m <= MAX_N);
    for(i=0;i<n;i++){
        for(j=0;j<m;j++){
            a[i][j]=1;
        }
    }
    init_stats(&stats,n,m);
    i=0;
    // loop body
    while(i<n){
        j=0;
        while(j<m){
            stats.row_sum[i]=stats.row_sum[i]+a[i][j];
            stats.col_sum[j]=stats.col_sum[j]+a[i][j];
            if(a[i][j]<0){
                stats.nonnegative=false;
            }
            j=j+1;
        }
        i=i+1;
    }
    // post-conditions
    for(i=0;i<n;i++){
        assert(stats.row_sum[i] == m);
    }
    for(j=0;j<m;j++){
        assert(stats.col_sum[j] == n);
    }
    assert(stats.nonnegative == true);
    return 0;
}
