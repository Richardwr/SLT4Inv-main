//svcomp_float-benchs_loop-1.c
int main ()
{
  // variable declarations
  float x, y, z;

  // pre-conditions
  x = 1.f;
  y = 1e7;
  z = 42.f;

  // loop body
  while (x < y) {
    x = x + 1.f;
    y = y - 1.f;
    z = z + 1.f;
  }

  // post-conditions
  assert(z >= 0.f && z <= 1e8);

}
