//Github_path_constraints_grid_walk.c
#include <assert.h>
#include <stdbool.h>
#define MAX_SIZE 100
void assume(int cond){
    if(!cond) while(1);
}
struct Point{
    int x;
    int y;
};
int inside_grid(struct Point p,int n,int m){
    return p.x >= 0 && p.x < n && p.y >= 0 && p.y < m;
}
int main(){
    // variable declarations
    struct Point path[MAX_SIZE * MAX_SIZE];
    bool visited[MAX_SIZE][MAX_SIZE];
    int n;
    int m;
    int steps;
    int i;
    int x;
    int y;
    bool ok;
    // pre-conditions
    assume(n > 0);
    assume(n <= MAX_SIZE);
    assume(m > 0);
    assume(m <= MAX_SIZE);
    assume(steps >= 0);
    assume(steps <= n * m);
    for(x=0;x<n;x++){
        for(y=0;y<m;y++){
            visited[x][y]=false;
        }
    }
    for(i=0;i<steps;i++){
        path[i].x=i/m;
        path[i].y=i%m;
    }
    i=0;
    ok=true;
    // loop body
    while(i<steps){
        if(inside_grid(path[i],n,m)){
            visited[path[i].x][path[i].y]=true;
        } else {
            ok=false;
        }
        i=i+1;
    }
    // post-conditions
    assert(ok == true);
    for(i=0;i<steps;i++){
        assert(visited[path[i].x][path[i].y] == true);
    }
    return 0;
}
