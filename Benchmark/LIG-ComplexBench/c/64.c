//svcomp_array-programs_copysome2-1.c
int main( ) {
  // variable declarations
  int N;
  int a1[N];
  int a2[N];
  int a3[N];
  int i;
  int z;
  int x;
  // pre-conditions
  z = 150000;
  for ( i = 0 ; i < N ; i++ ) {
     a1[i] = __VERIFIER_nondet_int();
     a2[i] = __VERIFIER_nondet_int();
     a3[i] = __VERIFIER_nondet_int();
  
  }

  // loop body
  for ( i = 0 ; i < N ; i++ ) {
      if (i != z)
         a2[i] = a1[i];
  }
  for ( i = 0 ; i < N ; i++ ) {
      if (i != z)
         a3[i] = a2[i];
      else
          a3[i] = a1[i];
  }
  // post-conditions
  for ( x = 0 ; x < N ; x++ ) {
      assert(  a1[x] == a3[x]  );
  }
}
