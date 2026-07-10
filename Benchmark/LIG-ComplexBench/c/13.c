//svcomp_array_cav19_array_tripl_access_init_const.c
int main()
{
  // variable declarations
  int i;
  int N;
  int a[3*N+1];

  // pre-conditions
  N=100000;

  // loop body
  for(i=0; i<= N; i++) {
    a[3*i] =0;
    a[3*i+1]=0;
    a[3*i+2]=0;
  }

  // post-conditions
  for(i=0;i<=3*N;i++)
    assert(a[i] >= 0);
}
