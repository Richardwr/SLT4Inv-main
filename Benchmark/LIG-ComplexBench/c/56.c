//svcomp_loops_sum01-1.c
int main() {
  // variable declarations
  int i, sn, a;
  // pre-conditions
  sn=0;
  // loop body
  for(i=1; i<=20; i++) {
    if (i<10)
    sn = sn + a;
  }
  // post-conditions
  assert(sn==10*a);
}
