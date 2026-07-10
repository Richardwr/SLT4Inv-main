//svcomp_loops_Geometric_Sequence1.c
int main() {
  // variable declarations
  int i, x, y, n;
  // pre-conditions
  i=0;
  x=1;
  y=0;
  assume(n > 0);
  // loop body
  while(i <n)
  {
     x = x / 2;
     y = x + y;
     i = i + 1;
  }
  // post-conditions
  assert(y < 1);
}
