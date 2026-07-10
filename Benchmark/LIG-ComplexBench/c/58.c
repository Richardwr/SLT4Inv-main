//svcomp_loops_sum01-3.c
int main() {
  // variable declarations
  int i, n, sn, a;
  // pre-conditions
  sn=0;
  // loop body
  for(i=1; i<=n; i++) {
    if (i<10)
    sn = sn + a;
  }
  // post-conditions
  assert(sn==n*a || sn == 0);
}