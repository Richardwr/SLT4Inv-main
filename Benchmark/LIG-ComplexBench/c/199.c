//Github_nested_struct_inventory_update.c
#include <assert.h>
#include <stdbool.h>
#define MAX_ITEMS 500
#define MAX_DAYS 30
void assume(int cond){
    if(!cond) while(1);
}
struct InventoryItem{
    int stock;
    int sold[MAX_DAYS];
    bool valid;
};
int clamp_nonnegative(int x){
    return x < 0 ? 0 : x;
}
int main(){
    // variable declarations
    struct InventoryItem items[MAX_ITEMS];
    int n;
    int days;
    int i;
    int d;
    int total_sold;
    bool all_valid;
    // pre-conditions
    assume(n >= 0);
    assume(n <= MAX_ITEMS);
    assume(days >= 0);
    assume(days <= MAX_DAYS);
    for(i=0;i<n;i++){
        items[i].stock=days;
        items[i].valid=true;
        for(d=0;d<days;d++){
            items[i].sold[d]=1;
        }
    }
    i=0;
    total_sold=0;
    all_valid=true;
    // loop body
    while(i<n){
        d=0;
        while(d<days){
            items[i].stock=clamp_nonnegative(items[i].stock-items[i].sold[d]);
            total_sold=total_sold+items[i].sold[d];
            d=d+1;
        }
        if(items[i].stock<0){
            all_valid=false;
        }
        i=i+1;
    }
    // post-conditions
    assert(total_sold == n * days);
    assert(all_valid == true);
    for(i=0;i<n;i++){
        assert(items[i].stock == 0);
    }
    return 0;
}
