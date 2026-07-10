//Github_graph_adjacency_matrix_degree.c
#include <assert.h>
#include <stdbool.h>
#define MAX_N 100
void assume(int cond){
    if(!cond) while(1);
}
struct GraphInfo{
    int out_degree[MAX_N];
    int edge_count;
    bool symmetric;
};
int edge_exists(int x){
    return x != 0;
}
int main(){
    // variable declarations
    int adj[MAX_N][MAX_N];
    int n;
    int i;
    int j;
    struct GraphInfo info;
    // pre-conditions
    assume(n >= 0);
    assume(n <= MAX_N);
    for(i=0;i<n;i++){
        for(j=0;j<n;j++){
            adj[i][j]=(i==j)?0:1;
        }
    }
    for(i=0;i<n;i++){
        info.out_degree[i]=0;
    }
    info.edge_count=0;
    info.symmetric=true;
    i=0;
    // loop body
    while(i<n){
        j=0;
        while(j<n){
            if(edge_exists(adj[i][j])){
                info.out_degree[i]=info.out_degree[i]+1;
                info.edge_count=info.edge_count+1;
            }
            if(adj[i][j] != adj[j][i]){
                info.symmetric=false;
            }
            j=j+1;
        }
        i=i+1;
    }
    // post-conditions
    for(i=0;i<n;i++){
        assert(info.out_degree[i] == n - 1);
    }
    assert(info.edge_count == n * (n - 1));
    assert(info.symmetric == true);
    return 0;
}
