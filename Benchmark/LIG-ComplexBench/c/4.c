//svcomp_array_cav19_array_init_nondet_vars.c
int main()
{
  // variable declarations
  int i;
  int N;
  int a[N];
  int b[N];
  int c[N];
  // pre-conditions
  N=100000;
  for(i=0;i<N;i++) {
    a[i]=1;
    b[i]=2;
  }
  // loop body
  for(i=0;i<N;i++){
    c[i]=a[i]+b[i];
  }
  // post-conditions
  for(i=1;i<N;i++)
    assert(c[i] >= 3);
}
