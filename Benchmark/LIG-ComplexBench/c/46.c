//svcomp_loops_Geometric_Sequence1.c
int power(int base, int exponent) {
    double result = 1;
    while (exponent > 0) {
        if (exponent % 2 == 1) {
            result *= base;
        }
        base *= base;
        exponent /= 2;
    }
    return result;
}

int main() {
  // variable declarations
  int i, x, y, n;
  // pre-conditions
  i=0;
  x=1;
  y=0;
  assume(n > 0);
  // loop body
  while( i < n )
  {
     x = x * 2;
     y = x + y;
  }
  // post-conditions
  assert(y < power( 2, n ) );
}
