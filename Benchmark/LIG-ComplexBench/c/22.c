//svcomp_float-benchs_inv_Newton-1.c
union double_int
{
  double d;
  long long i;
};

double inv (double A)
{
  double xi, xsi, temp;
  signed int cond, exp;
  union double_int A_u, xi_u;
  A_u.d = A;
  exp = (signed int) ((A_u.i & 0x7FF0000000000000) >> 52) - 1023;
  xi_u.d = 1;
  xi_u.i = (((long long)(1023-exp)) << 52);
  xi = xi_u.d;
  cond = 1;
  while (cond) {
    xsi = 2*xi-A*xi*xi;
    temp = xsi-xi;
    cond = ((temp > 1e-10) || (temp < -1e-10));
    xi = xsi;
  }
  return xi;
}

int main()
{
  // variable declarations
  double a,r;
  // pre-conditions
  assume(a >= 20. && a <= 30.);
  // loop body
  r = inv(a);
  // post-conditions
  assert(r >= 0 && r <= 0.06);
}
