//Github_polynomial_evaluation_struct.c
#include <assert.h>
#define MAX_DEGREE 1000
void assume(int cond){
    if(!cond) while(1);
}
struct Polynomial{
    int coef[MAX_DEGREE];
    int degree;
};
long long multiply_add(long long acc,int x,int c){
    return acc * x + c;
}
int main(){
    // variable declarations
    struct Polynomial p;
    int n;
    int i;
    int x;
    long long value;
    long long abs_value;
    // pre-conditions
    assume(n >= 0);
    assume(n < MAX_DEGREE);
    assume(x >= 0);
    assume(x <= 2);
    p.degree=n;
    for(i=0;i<=n;i++){
        p.coef[i]=1;
    }
    i=n;
    value=0;
    // loop body
    while(i>=0){
        value=multiply_add(value,x,p.coef[i]);
        i=i-1;
    }
    abs_value=value;
    if(abs_value<0){
        abs_value=-abs_value;
    }
    // post-conditions
    assert(value >= 1);
    assert(abs_value >= 0);
    return 0;
}
