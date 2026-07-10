//svcomp_float-benchs_rlim_exit.c
int main()
{
  // variable declarations
  float X, Y, S, R, D;
  int i;

  // pre-conditions
  Y = 0;
  assume(X >= -128.f && X <= 128.f);
  assume(D >= 0.f && D <= 16.f);

  // loop body
  for (i = 0; i < 100000; i++) {

    S = Y;
    Y = X;
    R = X - S;
    if (R <= -D)
        Y = S - D;
    else if (R >= D)
        Y = S + D;
  }

  // post-conditions
  assert(Y >= -129.f && Y <= 129.f);

}

