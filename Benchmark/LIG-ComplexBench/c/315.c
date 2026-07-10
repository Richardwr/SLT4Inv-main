//GPT-5.5_generation_complex_sparse_table_range_max.c
#include <assert.h>
#define MAX_N 512
#define LOG 10
void assume(int cond){
    if(!cond) while(1);
}
struct SparseTable{
    int st[LOG][MAX_N];
    int built;
};
int max2(int a,int b){
    return a>b?a:b;
}
int main(){
    // variable declarations
    struct SparseTable sp;
    int a[MAX_N];
    int n;
    int i;
    int k;
    int len;
    // pre-conditions
    assume(n > 0);
    assume(n <= MAX_N);
    for(i=0;i<n;i++){
        a[i]=i;
        sp.st[0][i]=a[i];
    }
    sp.built=0;
    k=1;
    // loop body
    while(k<LOG){
        len=1<<k;
        i=0;
        while(i+len<=n){
            sp.st[k][i]=max2(sp.st[k-1][i],sp.st[k-1][i+(len>>1)]);
            sp.built=sp.built+1;
            i=i+1;
        }
        k=k+1;
    }
    i=0;
    while(i<n){
        assert(sp.st[0][i] == i);
        i=i+1;
    }
    // post-conditions
    assert(sp.built >= 0);
    return 0;
}
