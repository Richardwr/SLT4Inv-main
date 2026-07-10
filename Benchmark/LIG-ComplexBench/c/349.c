//GPT-5.5_generation_complex_interval_analysis_fixpoint.c
#include <assert.h>
#include <stdbool.h>
#define MAX_SIZE 1000
void assume(int cond){
    if(!cond) while(1);
}
struct Interval{
    int lo;
    int hi;
};
struct Analysis{
    struct Interval inv[MAX_SIZE];
    int updates;
    bool stable;
};
int min2(int a,int b){
    return a<b?a:b;
}
int max2(int a,int b){
    return a>b?a:b;
}
int main(){
    // variable declarations
    struct Analysis an;
    int n;
    int i;
    int round;
    int old_lo;
    int old_hi;
    int changed;
    // pre-conditions
    assume(n > 0);
    assume(n <= MAX_SIZE);
    for(i=0;i<n;i++){
        an.inv[i].lo=i;
        an.inv[i].hi=i;
    }
    an.updates=0;
    an.stable=false;
    round=0;
    // loop body
    while(round<3){
        changed=0;
        i=1;
        while(i<n){
            old_lo=an.inv[i].lo;
            old_hi=an.inv[i].hi;
            an.inv[i].lo=min2(an.inv[i].lo,an.inv[i-1].lo);
            an.inv[i].hi=max2(an.inv[i].hi,an.inv[i-1].hi+1);
            if(old_lo!=an.inv[i].lo || old_hi!=an.inv[i].hi){
                changed=changed+1;
                an.updates=an.updates+1;
            }
            i=i+1;
        }
        if(changed==0){
            an.stable=true;
        }
        round=round+1;
    }
    i=0;
    while(i<n){
        assert(an.inv[i].lo <= an.inv[i].hi);
        i=i+1;
    }
    // post-conditions
    assert(an.updates >= 0);
    return 0;
}
