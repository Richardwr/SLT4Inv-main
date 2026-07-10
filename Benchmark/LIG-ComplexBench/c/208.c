//Github_complex_state_machine_over_array.c
#include <assert.h>
#include <stdbool.h>
#define MAX_SIZE 1000
void assume(int cond){
    if(!cond) while(1);
}
struct StateMachine{
    int state;
    int transitions;
    bool error;
};
int next_state(int state,int input){
    if(input == 0){
        return state;
    } else if(input > 0){
        return state + 1;
    } else {
        return state - 1;
    }
}
int main(){
    // variable declarations
    int input[MAX_SIZE];
    int n;
    int i;
    struct StateMachine sm;
    int positive_count;
    int zero_count;
    // pre-conditions
    assume(n >= 0);
    assume(n <= MAX_SIZE);
    for(i=0;i<n;i++){
        input[i]=1;
    }
    sm.state=0;
    sm.transitions=0;
    sm.error=false;
    positive_count=0;
    zero_count=0;
    i=0;
    // loop body
    while(i<n){
        if(input[i]>0){
            positive_count=positive_count+1;
        }
        if(input[i]==0){
            zero_count=zero_count+1;
        }
        sm.state=next_state(sm.state,input[i]);
        sm.transitions=sm.transitions+1;
        if(sm.state<0){
            sm.error=true;
        }
        i=i+1;
    }
    // post-conditions
    assert(sm.transitions == n);
    assert(sm.state == n);
    assert(positive_count == n);
    assert(zero_count == 0);
    assert(sm.error == false);
    return 0;
}
