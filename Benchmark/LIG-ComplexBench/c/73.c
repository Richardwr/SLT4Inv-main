//svcomp_array-programs_partial_mod_count_limited_base.c
int main(){
  // variable declarations
  int N, i, j, k, a[N];
  unsigned int R;
  // pre-conditions
  j=0;
  k=0;
  N = 1000000;
  assume(R > 0);
  // loop body
  for(i=0;i<N;i++){
    a[i]=i+1;
    if(i>N/2 && k<1)
       a[i]=i%R;
    if(a[i]==0)
       k++;
  }
  
  for(i=0;i<N;i++){
    if (a[i]==0)
        j++;
  }
  // post-conditions
  assert(j < 2);
}
