//GPT-5.5_generation_complex_array_struct.c
#include <assert.h>
#include <stdbool.h>
#define MAX_SIZE 1000
void assume(int cond){
    if(!cond) while(1);
}
struct ArrayStats{
    int sum;
    int max;
    int min;
    int count;
    bool ok;
};
int max2(int a,int b){
    return a>b?a:b;
}
int min2(int a,int b){
    return a<b?a:b;
}
int transform(int x){
    return x + 2;
}
int main(){
    // variable declarations
    int a[MAX_SIZE];
    int b[MAX_SIZE];
    int n;
    int i;
    struct ArrayStats st;
    // pre-conditions
    assume(n > 0);
    assume(n <= MAX_SIZE);
    for(i=0;i<n;i++){
        a[i]=i;
        b[i]=0;
    }
    st.sum=0;
    st.max=a[0];
    st.min=a[0];
    st.count=0;
    st.ok=true;
    i=0;
    // loop body
    while(i<n){
        b[i]=transform(a[i]);
        st.sum=st.sum+b[i];
        st.max=max2(st.max,b[i]);
        st.min=min2(st.min,b[i]);
        st.count=st.count+1;
        i=i+1;
    }
    i=0;
    while(i<n){
        if(b[i] < a[i]){
            st.ok=false;
        }
        i=i+1;
    }
    // post-conditions
    assert(st.count == n);
    assert(st.sum >= 0);
    assert(st.max >= st.min);
    assert(st.ok == true);
    return 0;
}
