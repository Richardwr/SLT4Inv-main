//svcomp_float-benchs_drift_tenth.c
int main()
{
  // variable declarations
  float tick;
  float time;
  int i;

  // pre-conditions
  tick = 1.f / 10.f;
  time = 0.f;

  // loop body
  for (i = 0; i < 10; i++) {
    time += tick;
  }

  // post-conditions
  assert(time != 1.0);
}
