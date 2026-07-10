//Course_homework_nested_loop_histogram_struct.c
#include <assert.h>
#define MAX_SIZE 1000
#define BUCKETS 10
void assume(int cond){
    if(!cond) while(1);
}
struct Histogram{
    int bucket[BUCKETS];
    int total;
};
int bucket_of(int x){
    return x % BUCKETS;
}
void init_histogram(struct Histogram *h){
    int i;
    for(i=0;i<BUCKETS;i++){
        h->bucket[i]=0;
    }
    h->total=0;
}
int main(){
    // variable declarations
    int a[MAX_SIZE];
    int n;
    int i;
    int b;
    struct Histogram h;
    // pre-conditions
    assume(n >= 0);
    assume(n <= MAX_SIZE);
    for(i=0;i<n;i++){
        a[i]=i;
    }
    init_histogram(&h);
    i=0;
    // loop body
    while(i<n){
        b=bucket_of(a[i]);
        h.bucket[b]=h.bucket[b]+1;
        h.total=h.total+1;
        i=i+1;
    }
    // post-conditions
    assert(h.total == n);
    for(i=0;i<BUCKETS;i++){
        assert(h.bucket[i] >= 0);
        assert(h.bucket[i] <= n);
    }
    return 0;
}
