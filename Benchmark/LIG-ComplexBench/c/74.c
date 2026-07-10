//svcomp_array-programs_partial_mod_count_gen.c
int main(){
  // variable declarations
  int N, i, j, k, a[N];
  int lim;
  unsigned int R;
  // pre-conditions
  R=3;
  j=0;
  k=0;
  N = 1000;
  assume(R > 1 && R < 6);
  assume(0 < lim && lim < N/R);
  // loop body
  for(i=0;i<N;i++){
    a[i]=i+1;
    if(i>N/2 && k<lim)
       a[i]=i%R;
    if(a[i]==0)
       k++;
  }
  
  for(i=0;i<N;i++){
    if (a[i]==0)
        j++; 
  }
  // post-conditions
  assert(j < ((N*(R-1))/(R*R)));
}
