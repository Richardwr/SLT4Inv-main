//svcomp_loops_sum01-2.c
int main() {
  // variable declarations
  int i, sn, a;
  // pre-conditions
  sn=0;
  // loop body
  for(i=1; i<=5; i++) {
    if (i<10)
    sn = sn + a;
  }
  // post-conditions
  assert(sn==5*a);
}