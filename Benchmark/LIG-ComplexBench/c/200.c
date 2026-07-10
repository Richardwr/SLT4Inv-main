//Github_multi_loop_array_partition.c
#include <assert.h>
#include <stdbool.h>
#define MAX_SIZE 1000
void assume(int cond){
    if(!cond) while(1);
}
struct PartitionResult{
    int left_count;
    int right_count;
    bool valid;
};
int belongs_left(int x,int pivot){
    return x <= pivot;
}
int main(){
    // variable declarations
    int a[MAX_SIZE];
    int left[MAX_SIZE];
    int right[MAX_SIZE];
    int n;
    int i;
    int pivot;
    struct PartitionResult result;
    // pre-conditions
    assume(n >= 0);
    assume(n <= MAX_SIZE);
    pivot=500;
    for(i=0;i<n;i++){
        a[i]=i;
    }
    result.left_count=0;
    result.right_count=0;
    result.valid=true;
    i=0;
    // loop body
    while(i<n){
        if(belongs_left(a[i],pivot)){
            left[result.left_count]=a[i];
            result.left_count=result.left_count+1;
        } else {
            right[result.right_count]=a[i];
            result.right_count=result.right_count+1;
        }
        i=i+1;
    }
    for(i=0;i<result.left_count;i++){
        if(left[i]>pivot){
            result.valid=false;
        }
    }
    for(i=0;i<result.right_count;i++){
        if(right[i]<=pivot){
            result.valid=false;
        }
    }
    // post-conditions
    assert(result.left_count + result.right_count == n);
    assert(result.valid == true);
    return 0;
}
