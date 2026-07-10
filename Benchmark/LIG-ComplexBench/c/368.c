//GPT-5.5_generation_complex_solver_trace_validation.c
#include <assert.h>
#include <stdbool.h>
#define MAX_SIZE 1000
void assume(int cond){
    if(!cond) while(1);
}
struct Obligation{
    bool init;
    bool consec;
    bool safety;
    bool valid;
    int score;
};
int score_obligation(struct Obligation o){
    return (o.init?1:0)+(o.consec?1:0)+(o.safety?1:0);
}
int main(){
    // variable declarations
    struct Obligation vc[MAX_SIZE];
    int n;
    int i;
    int valid_count;
    int score_sum;
    bool all_valid;
    // pre-conditions
    assume(n >= 0);
    assume(n <= MAX_SIZE);
    for(i=0;i<n;i++){
        vc[i].init=true;
        vc[i].consec=true;
        vc[i].safety=true;
        vc[i].valid=false;
        vc[i].score=0;
    }
    i=0;
    valid_count=0;
    score_sum=0;
    all_valid=true;
    // loop body
    while(i<n){
        vc[i].score=score_obligation(vc[i]);
        vc[i].valid=vc[i].init && vc[i].consec && vc[i].safety;
        if(vc[i].valid){
            valid_count=valid_count+1;
        } else {
            all_valid=false;
        }
        score_sum=score_sum+vc[i].score;
        i=i+1;
    }
    i=0;
    while(i<n){
        assert(vc[i].score == 3);
        i=i+1;
    }
    // post-conditions
    assert(valid_count == n);
    assert(score_sum == 3*n);
    assert(all_valid == true);
    return 0;
}
