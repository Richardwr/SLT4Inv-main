//GPT-5.5_generation_complex_nested_records_rollup.c
#include <assert.h>
#include <stdbool.h>
#define MAX_GROUPS 50
#define MAX_ITEMS 50
void assume(int cond){
    if(!cond) while(1);
}
struct Item{
    int value;
    int weight;
    bool active;
};
struct Group{
    struct Item item[MAX_ITEMS];
    int sum;
    int weight_sum;
    int active_count;
    bool ok;
};
int weighted(int v,int w){
    return v*w;
}
int main(){
    // variable declarations
    struct Group groups[MAX_GROUPS];
    int g;
    int k;
    int ng;
    int ni;
    int grand_total;
    int active_total;
    bool all_ok;
    // pre-conditions
    assume(ng >= 0);
    assume(ng <= MAX_GROUPS);
    assume(ni >= 0);
    assume(ni <= MAX_ITEMS);
    for(g=0;g<ng;g++){
        groups[g].sum=0;
        groups[g].weight_sum=0;
        groups[g].active_count=0;
        groups[g].ok=true;
        for(k=0;k<ni;k++){
            groups[g].item[k].value=1;
            groups[g].item[k].weight=1;
            groups[g].item[k].active=true;
        }
    }
    g=0;
    grand_total=0;
    active_total=0;
    all_ok=true;
    // loop body
    while(g<ng){
        k=0;
        while(k<ni){
            if(groups[g].item[k].active){
                groups[g].sum=groups[g].sum+weighted(groups[g].item[k].value,groups[g].item[k].weight);
                groups[g].weight_sum=groups[g].weight_sum+groups[g].item[k].weight;
                groups[g].active_count=groups[g].active_count+1;
            }
            if(groups[g].item[k].value<0){
                groups[g].ok=false;
                all_ok=false;
            }
            k=k+1;
        }
        grand_total=grand_total+groups[g].sum;
        active_total=active_total+groups[g].active_count;
        g=g+1;
    }
    // post-conditions
    assert(grand_total == ng*ni);
    assert(active_total == ng*ni);
    assert(all_ok == true);
    return 0;
}
