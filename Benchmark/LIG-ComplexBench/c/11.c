//svcomp_array_cav19_array_tiling_poly6.c
int main()
{
  // variable declarations
  int S;
  long long i;
  long long a[S];

  // pre-conditions
  assume(S>1);
  for(i=0;i<S;i++)
    a[i]=((i-1)*(i+1));
    
  // loop body
  for(i=0;i<S;i++)
    a[i]=a[i]-(i*i);

  // post-conditions
  for(i=0;i<S;i++)
    assert(a[i]==-1);
}
