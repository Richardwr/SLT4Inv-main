//svcomp_array_cav19_array_init_var_plus_ind2.c
int main()
{
  // variable declarations
  int i;
  int j;
  int N;
  int a[N];
  // pre-conditions
  j=0;
  N = 100000;
  // loop body
  for(i=0;i<N;i++){
    a[i]=j;
    j=j-i;
  }
  // post-conditions
  for(int k=4;k<i;k++)
    assert(a[k] <= 0);
}
