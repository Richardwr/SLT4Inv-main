//svcomp_float-benchs_Muller_Kahan.c
int main()
{
  // variable declarations
  double x0, x1, x2;
  int i;

  // pre-conditions
  x0 = 11. / 2.;
  x1 = 61. / 11.;

  // loop body
  for (i = 0; i < 100; i++) {
    x2 = 111. - (1130. - 3000. / x0) / x1;
    x0 = x1;
    x1 = x2;
  }

  // post-conditions
  assert(x0 >= 99. && x0 <= 101.);
}
