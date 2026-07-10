//svcomp_array_cav19_array_init_nondet_vars.c
int main()
{
  // variable declarations
  int i;
  int j;
  int n;
  int k;
  int a[n];
  assume(n < 100000);
  assume(j>0 && j < 10000);
  assume(k>0 && k < 10000);
  // loop body
  for(i=1;i<n;i++) {
    a[i]=i+j+k;
  }
  // post-conditions
  for(i=1;i<n;i++)
    assert(a[i]>=(i+2));
}
