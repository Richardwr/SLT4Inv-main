//Github_record_filter_and_compact.c
#include <assert.h>
#include <stdbool.h>
#define MAX_SIZE 1000
void assume(int cond){
    if(!cond) while(1);
}
struct Record{
    int key;
    int value;
    bool active;
};
int is_active_key(int key){
    return key % 2 == 0;
}
int main(){
    // variable declarations
    struct Record input[MAX_SIZE];
    struct Record output[MAX_SIZE];
    int n;
    int i;
    int k;
    bool compact_ok;
    // pre-conditions
    assume(n >= 0);
    assume(n <= MAX_SIZE);
    for(i=0;i<n;i++){
        input[i].key=i;
        input[i].value=i+10;
        input[i].active=is_active_key(i);
    }
    i=0;
    k=0;
    // loop body
    while(i<n){
        if(input[i].active){
            output[k]=input[i];
            k=k+1;
        }
        i=i+1;
    }
    compact_ok=true;
    for(i=0;i<k;i++){
        if(output[i].active == false){
            compact_ok=false;
        }
    }
    // post-conditions
    assert(k >= 0);
    assert(k <= n);
    assert(compact_ok == true);
    return 0;
}
