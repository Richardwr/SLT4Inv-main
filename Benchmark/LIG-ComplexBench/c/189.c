//Course_homework_struct_array_prefix_statistics.c
#include <assert.h>
#include <stdbool.h>
#define MAX_SIZE 1000
void assume(int cond){
    if(!cond) while(1);
}
struct Item{
    int value;
    int prefix_sum;
    int prefix_max;
};
int update_max(int x,int y){
    return x > y ? x : y;
}
int main(){
    // variable declarations
    struct Item items[MAX_SIZE];
    int n;
    int i;
    int sum;
    int current_max;
    // pre-conditions
    assume(n > 0);
    assume(n <= MAX_SIZE);
    for(i = 0; i < n; i++){
        items[i].value = i + 1;
        items[i].prefix_sum = 0;
        items[i].prefix_max = 0;
    }
    i = 0;
    sum = 0;
    current_max = items[0].value;
    // loop body
    while(i < n){
        sum = sum + items[i].value;
        current_max = update_max(current_max, items[i].value);
        items[i].prefix_sum = sum;
        items[i].prefix_max = current_max;
        i = i + 1;
    }
    // post-conditions
    for(i = 0; i < n; i++){
        assert(items[i].prefix_sum >= items[i].value);
        assert(items[i].prefix_max >= items[i].value);
    }
    return 0;
}
