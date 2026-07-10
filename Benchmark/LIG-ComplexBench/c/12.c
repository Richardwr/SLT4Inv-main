//svcomp_array_cav19_array_tiling_tcpy.c
int main()
{
  // variable declarations
  int S;
  int i;
  int a[2*S];
  int acopy[2*S];

  // pre-conditions
  assume(S>1);
  assume(S < 1073741823);

  // loop body
  for(i=0;i < S;i++) {
    acopy[2*S - (i+1)] = a[2*S - (i+1)];
    acopy[i] = a[i];
  }

  // post-conditions
  for(i=0;i<2*S;i++)
    assert(acopy[i] == a[i]);
}
