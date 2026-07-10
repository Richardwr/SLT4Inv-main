//svcomp_loops_n.c40.c
int main() {
  // variable declarations
  char x[100], y[100];
  int i,j,k;
  // pre-conditions
  i = 0;
  // loop body
  while(x[i] != 0){
    y[i] = x[i];
    i++;
  }
  y[i] = 0;
  // post-conditions
  if(k >= 0 && k < i)
     assert(y[i] != 0);
}
