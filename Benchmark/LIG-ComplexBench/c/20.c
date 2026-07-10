//svcomp_float-benchs_filter.c
int main()
{
  // variable declarations
  double E0, E1, S;
  int i;

  // pre-conditions
  E1 = 0;
  S = 0;
  assume(E0 >= -1. && E0 <= 1.);

  // loop body
  for (i = 0; i <= 1000000; i++) {
      S = 0.999 * S + E0 - E1;
      E1 = E0;
  }

  // post-conditions
  assert(S >= -10000. && S <= 10000.);
}
