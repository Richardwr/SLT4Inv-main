//Github_sparse_vector_dot_product.c
#include <assert.h>
#include <stdbool.h>
#define MAX_N 1000
void assume(int cond){
    if(!cond) while(1);
}
struct SparseEntry{
    int index;
    int value;
};
int safe_mul(int x,int y){
    return x * y;
}
int main(){
    // variable declarations
    struct SparseEntry entries[MAX_N];
    int dense[MAX_N];
    int n;
    int i;
    int dot;
    bool index_ok;
    // pre-conditions
    assume(n >= 0);
    assume(n <= MAX_N);
    for(i=0;i<n;i++){
        entries[i].index=i;
        entries[i].value=1;
        dense[i]=1;
    }
    i=0;
    dot=0;
    index_ok=true;
    // loop body
    while(i<n){
        if(entries[i].index < 0 || entries[i].index >= n){
            index_ok=false;
        } else {
            dot=dot+safe_mul(entries[i].value,dense[entries[i].index]);
        }
        i=i+1;
    }
    // post-conditions
    assert(dot == n);
    assert(index_ok == true);
    return 0;
}
