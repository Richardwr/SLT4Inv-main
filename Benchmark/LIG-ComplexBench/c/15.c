//svcomp_float-benchs_divmul_buf_diverge.c
int main()
{
  // variable declarations
  int i;
  float x, buf;

  // pre-conditions
  x = 0;
  buf = 0;

  // loop body
  for (i = 0; i < 3000000; i++) {

    if (unknown()) {
      assume(x >= -100.f && x <= 100.f);
      buf = x;
    }

    float tmp = x;
    x = buf / 3.1f;
    buf = tmp * 3.1f;

  }

  // post-conditions
  assert(x >= -1000.f && x <= 1000.f);

}
