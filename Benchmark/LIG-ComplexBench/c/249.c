//GPT-5.5_generation_complex_graph_nested.c
#include <assert.h>
#include <stdbool.h>
#define MAX_N 100
void assume(int cond){
    if(!cond) while(1);
}
struct GraphStats{
    int degree[MAX_N];
    int edges;
    bool symmetric;
};
int edge(int i,int j){
    return i!=j;
}
int main(){
    // variable declarations
    int adj[MAX_N][MAX_N];
    bool visited[MAX_N];
    int queue[MAX_N];
    int n;
    int i;
    int j;
    int front;
    int rear;
    int u;
    int seen;
    struct GraphStats gs;
    // pre-conditions
    assume(n >= 0);
    assume(n <= MAX_N);
    for(i=0;i<n;i++){
        gs.degree[i]=0;
        visited[i]=false;
        for(j=0;j<n;j++){
            adj[i][j]=edge(i,j);
        }
    }
    gs.edges=0;
    gs.symmetric=true;
    i=0;
    // loop body
    while(i<n){
        j=0;
        while(j<n){
            if(adj[i][j]){
                gs.degree[i]=gs.degree[i]+1;
                gs.edges=gs.edges+1;
            }
            if(adj[i][j] != adj[j][i]){
                gs.symmetric=false;
            }
            j=j+1;
        }
        i=i+1;
    }
    front=0;
    rear=0;
    seen=0;
    if(n>0){
        queue[rear]=0;
        rear=rear+1;
        visited[0]=true;
    }
    while(front<rear){
        u=queue[front];
        front=front+1;
        seen=seen+1;
        j=0;
        while(j<n){
            if(adj[u][j] && !visited[j]){
                visited[j]=true;
                queue[rear]=j;
                rear=rear+1;
            }
            j=j+1;
        }
    }
    // post-conditions
    assert(gs.symmetric == true);
    assert(gs.edges == n*(n-1));
    if(n>0){
        assert(seen == n);
    }
    return 0;
}
