//svcomp_array-programs_copysome1-1.c
int main( ) {
  // variable declarations
  int N;
  int a1[N];
  int a2[N];
  int i;
  int z;
  int x;
  // pre-conditions
  z = 150000;
  // loop body
  for ( i = 0 ; i < N ; i++ ) {
      if (i != z)
         a2[i] = a1[i];
  }
  // post-conditions
  for ( x = 0 ; x < N ; x++ ) {
      if (x != z)
          assert(  a1[x] == a2[x]  );
  }
}
