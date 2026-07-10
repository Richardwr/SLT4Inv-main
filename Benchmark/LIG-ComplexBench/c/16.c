//svcomp_float-benchs_divmul_diverge.c
int main()
{
  // variable declarations
  int i;
  float x;

  // pre-conditions
  x = 0;
  assume(x >= -100.f && x <= 100.f);

  // loop body
  for (i = 0; i < 3000000; i++) {
    x = x / 3.1f;
    x = x * 3.1f;

  }

  // post-conditions
  assert(x >= -1000.f && x <= 1000.f);
}
