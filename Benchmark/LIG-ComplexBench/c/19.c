//svcomp_float-benchs_feedback_diverge.c
int main()
{
  // variable declarations
  float A, B, X;
  int i;

  // pre-conditions
  A = 0.f;
  B = 0.f;
  assume(X >= -20.f && X <= 20.f);

  // loop body
  for (i = 0; i < 3600000; i++) {

    X = B;
    B = B - (2.f*B - A - X) * 0.005f;
    A = X;

  }

  // post-conditions
  assert(A >= -100.f && A <= 100.f);
}
