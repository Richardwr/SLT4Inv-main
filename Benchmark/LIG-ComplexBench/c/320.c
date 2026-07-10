//GPT-5.5_generation_complex_automaton_nested_transition.c
#include <assert.h>
#include <stdbool.h>
#define MAX_STATES 40
#define MAX_INPUT 1000
void assume(int cond){
    if(!cond) while(1);
}
struct Transition{
    int next[MAX_STATES][2];
};
struct Run{
    int state;
    int steps;
    bool accepting;
    bool ok;
};
int symbol(int x){
    return x%2;
}
int main(){
    // variable declarations
    struct Transition tr;
    struct Run run;
    int input[MAX_INPUT];
    int n;
    int states;
    int i;
    int s;
    // pre-conditions
    assume(n >= 0);
    assume(n <= MAX_INPUT);
    assume(states > 0);
    assume(states <= MAX_STATES);
    for(s=0;s<states;s++){
        tr.next[s][0]=s;
        tr.next[s][1]=(s+1)%states;
    }
    for(i=0;i<n;i++){
        input[i]=0;
    }
    run.state=0;
    run.steps=0;
    run.accepting=false;
    run.ok=true;
    i=0;
    // loop body
    while(i<n){
        run.state=tr.next[run.state][symbol(input[i])];
        if(run.state<0 || run.state>=states){
            run.ok=false;
        }
        run.steps=run.steps+1;
        i=i+1;
    }
    if(run.state==0){
        run.accepting=true;
    }
    s=0;
    while(s<states){
        assert(tr.next[s][0] == s);
        s=s+1;
    }
    // post-conditions
    assert(run.steps == n);
    assert(run.state == 0);
    assert(run.accepting == true);
    assert(run.ok == true);
    return 0;
}
