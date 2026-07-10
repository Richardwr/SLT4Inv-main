//svcomp_array_cav19_array_min_and_copy_shift_sum_add.c
int main()
{
  // variable declarations
  int i;
  int j;
  int k;
  int N;
  int a[N+1];
  int b[N];

  // pre-conditions
  k = 0;
  assume(j < 10000 && j > -10000);
  assume(N < 10000 && N > -10000);

  // loop body
  for(i=0;i<N;i++) {
    assume(a[i] < 10000 && a[i] > -10000);
    if (j > a[i])
      j = a[i];
  }

  for(i=0;i<N;i++) {
    b[i] = a[i]-j;
  }

  for(i=0;i<N;i++) {
    k = k+b[i]+i;
  }
  // post-conditions
  assert(k >= 0);
}
