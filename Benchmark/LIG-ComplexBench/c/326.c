//GPT-5.5_generation_complex_graph_worklist_reachability.c
#include <assert.h>
#include <stdbool.h>
#define MAX_N 120
void assume(int cond){
    if(!cond) while(1);
}
struct Edge{
    int to;
    int next;
};
struct Graph{
    int head[MAX_N];
    struct Edge edge[MAX_N];
    int edge_count;
};
struct Worklist{
    int q[MAX_N];
    int front;
    int rear;
    int visited_count;
};
void add_edge(struct Graph *g,int u,int v){
    g->edge[g->edge_count].to=v;
    g->edge[g->edge_count].next=g->head[u];
    g->head[u]=g->edge_count;
    g->edge_count=g->edge_count+1;
}
int main(){
    // variable declarations
    struct Graph g;
    struct Worklist w;
    bool visited[MAX_N];
    int n;
    int i;
    int e;
    int u;
    int v;
    // pre-conditions
    assume(n >= 0);
    assume(n < MAX_N);
    for(i=0;i<n;i++){
        g.head[i]=-1;
        visited[i]=false;
    }
    g.edge_count=0;
    i=0;
    while(i+1<n){
        add_edge(&g,i,i+1);
        i=i+1;
    }
    w.front=0;
    w.rear=0;
    w.visited_count=0;
    if(n>0){
        w.q[w.rear]=0;
        w.rear=w.rear+1;
        visited[0]=true;
    }
    // loop body
    while(w.front<w.rear){
        u=w.q[w.front];
        w.front=w.front+1;
        w.visited_count=w.visited_count+1;
        e=g.head[u];
        while(e!=-1){
            v=g.edge[e].to;
            if(!visited[v]){
                visited[v]=true;
                w.q[w.rear]=v;
                w.rear=w.rear+1;
            }
            e=g.edge[e].next;
        }
    }
    // post-conditions
    assert(w.visited_count == n);
    assert(g.edge_count == (n>0 ? n-1 : 0));
    return 0;
}
