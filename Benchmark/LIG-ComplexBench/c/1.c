//svcomp_array_cav19_array_doub_access_init_const.c
int main()
{
  // variable declarations
  int i, N;
  int a[2*N+2];

  // pre-conditions
  N=100000;

  // loop body
  for(i=0;i<=N;i++) {
    a[2*i]=0;
    a[2*i+1]=0;
  }

  // post-conditions
  for(i=0;i<=2*N;i++)
    assert(a[i]>=0);
}
