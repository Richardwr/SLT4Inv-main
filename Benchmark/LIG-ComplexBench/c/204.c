//Github_nested_loops_prefix_square_cube.c
#include <assert.h>
#define MAX_SIZE 1000
void assume(int cond){
    if(!cond) while(1);
}
struct NumberStats{
    int value;
    long long prefix_sum;
    long long prefix_square_sum;
    long long prefix_cube_sum;
};
long long square(int x){
    return 1LL * x * x;
}
long long cube(int x){
    return 1LL * x * x * x;
}
int main(){
    // variable declarations
    struct NumberStats stats[MAX_SIZE];
    int n;
    int i;
    long long s1;
    long long s2;
    long long s3;
    // pre-conditions
    assume(n >= 0);
    assume(n <= MAX_SIZE);
    for(i=0;i<n;i++){
        stats[i].value=i;
        stats[i].prefix_sum=0;
        stats[i].prefix_square_sum=0;
        stats[i].prefix_cube_sum=0;
    }
    i=0;
    s1=0;
    s2=0;
    s3=0;
    // loop body
    while(i<n){
        s1=s1+stats[i].value;
        s2=s2+square(stats[i].value);
        s3=s3+cube(stats[i].value);
        stats[i].prefix_sum=s1;
        stats[i].prefix_square_sum=s2;
        stats[i].prefix_cube_sum=s3;
        i=i+1;
    }
    // post-conditions
    for(i=0;i<n;i++){
        assert(stats[i].prefix_square_sum >= 0);
        assert(stats[i].prefix_cube_sum >= 0);
    }
    return 0;
}
