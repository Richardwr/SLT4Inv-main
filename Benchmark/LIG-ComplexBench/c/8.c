//svcomp_array_cav19_array_init_var_plus_ind2.c
int main()
{
  // variable declarations
  int i;
  int j;
  int k;
  int N;
  int a[N];
  // pre-conditions
  j=0;
  k=0;
  N = 100000;
  // loop body
  for(i=0;i<N;i++){

    a[i]=j;
    j=j+i;
    k=k-i;
  }
  // post-conditions
  for(int l=1;l<i;l++)
    assert(a[l]>=k);
}
