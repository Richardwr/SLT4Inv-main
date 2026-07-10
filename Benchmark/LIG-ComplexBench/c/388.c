//GPT-5.5_generation_complex_dp_grid_paths.c
#include <assert.h>
#include <stdbool.h>
#define MAX_N 60
void assume(int cond){
    if(!cond) while(1);
}
struct Cell{
    int ways;
    int blocked;
};
struct DPStats{
    int computed;
    int reachable;
    bool ok;
};
int combine(int a,int b){
    return a+b;
}
int main(){
    // variable declarations
    struct Cell grid[MAX_N][MAX_N];
    int n;
    int m;
    int i;
    int j;
    struct DPStats st;
    // pre-conditions
    assume(n > 0);
    assume(n <= MAX_N);
    assume(m > 0);
    assume(m <= MAX_N);
    for(i=0;i<n;i++){
        for(j=0;j<m;j++){
            grid[i][j].ways=0;
            grid[i][j].blocked=0;
        }
    }
    grid[0][0].ways=1;
    st.computed=0;
    st.reachable=0;
    st.ok=true;
    i=0;
    // loop body
    while(i<n){
        j=0;
        while(j<m){
            if(!(i==0 && j==0)){
                grid[i][j].ways=0;
                if(i>0){
                    grid[i][j].ways=combine(grid[i][j].ways,grid[i-1][j].ways);
                }
                if(j>0){
                    grid[i][j].ways=combine(grid[i][j].ways,grid[i][j-1].ways);
                }
            }
            if(grid[i][j].ways<0){
                st.ok=false;
            }
            if(grid[i][j].ways>0){
                st.reachable=st.reachable+1;
            }
            st.computed=st.computed+1;
            j=j+1;
        }
        i=i+1;
    }
    // post-conditions
    assert(st.computed == n*m);
    assert(st.reachable == n*m);
    assert(st.ok == true);
    return 0;
}
