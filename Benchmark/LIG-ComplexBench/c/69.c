//svcomp_array-programs_partial_mod_count_5.c
int main(){
  // variable declarations
  int N, i, j, a[N];
  unsigned int R;
  // pre-conditions
  N = 1000000;
  j=0;
  R=3;
  // loop body
  for(i=0;i<N;i++){
    a[i]=i+1;
    if(i>N/2)
       a[i]=i%R;
  }
  
  for(i=0;i<N;i++){
    if (a[i]==0)
        j++;
  }
  // post-conditions   
  assert(j < (N/10));
}