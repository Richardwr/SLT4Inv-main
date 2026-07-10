//GPT-5.5_generation_complex_memory_pool_freelist.c
#include <assert.h>
#include <stdbool.h>
#define MAX_SIZE 1000
void assume(int cond){
    if(!cond) while(1);
}
struct Block{
    int id;
    int next;
    bool used;
};
struct Pool{
    struct Block block[MAX_SIZE];
    int free_head;
    int used_count;
    int free_count;
    bool ok;
};
int main(){
    // variable declarations
    struct Pool pool;
    int n;
    int i;
    int idx;
    int alloc_count;
    int scan_count;
    // pre-conditions
    assume(n >= 0);
    assume(n <= MAX_SIZE);
    for(i=0;i<n;i++){
        pool.block[i].id=i;
        pool.block[i].next=(i+1<n)?i+1:-1;
        pool.block[i].used=false;
    }
    pool.free_head=(n>0)?0:-1;
    pool.used_count=0;
    pool.free_count=n;
    pool.ok=true;
    alloc_count=0;
    // loop body
    while(pool.free_head!=-1){
        idx=pool.free_head;
        pool.free_head=pool.block[idx].next;
        pool.block[idx].used=true;
        pool.used_count=pool.used_count+1;
        pool.free_count=pool.free_count-1;
        alloc_count=alloc_count+1;
    }
    scan_count=0;
    i=0;
    while(i<n){
        if(pool.block[i].used){
            scan_count=scan_count+1;
        }
        i=i+1;
    }
    // post-conditions
    assert(alloc_count == n);
    assert(pool.used_count == n);
    assert(pool.free_count == 0);
    assert(scan_count == n);
    assert(pool.ok == true);
    return 0;
}
