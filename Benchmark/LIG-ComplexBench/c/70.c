//svcomp_array-programs_partial_mod_count_limited_1.c
int main(){
  // variable declarations
  int N, i, j, k, a[N];
  int lim;
  unsigned int R;
  // pre-conditions
  R=1;
  j=0;
  k=0;
  N = 1000000;
  assume(0 < lim && lim < N/R);
  // loop body
  for(i=0;i<N;i++){
    a[i]=i+1;
    if(k<lim)
       a[i]=i%R;
    if(a[i]==0)
       k++;
  }
  
  for(i=0;i<N;i++){
    if (a[i]==0)
        j++;
    
  }
  // post-conditions
  assert(j < N/R);
}
