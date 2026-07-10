//GPT-5.5_generation_complex_string_processing.c
#include <assert.h>
#include <stdbool.h>
#define MAX_SIZE 1000
#define ALPHA 26
void assume(int cond){
    if(!cond) while(1);
}
struct StringStats{
    int len;
    int freq[ALPHA];
    int vowels;
    bool ok;
};
int idx(char c){
    return c-'a';
}
int is_vowel(char c){
    return c=='a'||c=='e'||c=='i'||c=='o'||c=='u';
}
int main(){
    // variable declarations
    char s[MAX_SIZE];
    char t[MAX_SIZE];
    int n;
    int i;
    int j;
    struct StringStats st;
    // pre-conditions
    assume(n >= 0);
    assume(n < MAX_SIZE);
    for(i=0;i<n;i++){
        s[i]='a';
    }
    s[n]='\0';
    for(j=0;j<ALPHA;j++){
        st.freq[j]=0;
    }
    st.len=0;
    st.vowels=0;
    st.ok=true;
    i=0;
    // loop body
    while(s[i]!='\0'){
        t[i]=s[i];
        st.freq[idx(s[i])]=st.freq[idx(s[i])]+1;
        if(is_vowel(s[i])){
            st.vowels=st.vowels+1;
        }
        st.len=st.len+1;
        i=i+1;
    }
    t[i]='\0';
    i=0;
    while(t[i]!='\0'){
        if(t[i]<'a' || t[i]>'z'){
            st.ok=false;
        }
        i=i+1;
    }
    // post-conditions
    assert(st.len == n);
    assert(st.freq[0] == n);
    assert(st.vowels == n);
    assert(st.ok == true);
    return 0;
}
