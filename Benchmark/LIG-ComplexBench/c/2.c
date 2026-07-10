//svcomp_array_cav19_array_init_both_ends_multiple_sum.c
int N = 100000;
int main()
{
  // variable declarations
  int a[N];
  int b[N];
  int i, sum;
  // pre-conditions
  sum=0;
  // loop body
  for (i=0;i<N;i++) {
    a[i] = i;
  }

  for (i=0;i<N;i++) {
    b[N-i-1]=i;
  }

  for (i=0;i<N;i++) {
    sum=sum+(a[i]-b[N-i-1]);
  }
  // post-conditions
  assert(sum == 0);
}
