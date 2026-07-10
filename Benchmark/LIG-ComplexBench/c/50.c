//svcomp_loops_linear_sea.ch.c
#include<stdlib.h>
int linear_search(int *a, int n, int q) {
  unsigned int j=0;
  int SIZE;
  while (j<n && a[j]!=q) {
    j++;
  }
  if (j<SIZE)
      return 1;
  else
      return 0;
}

int main() {
  // variable declarations
  int n,SIZE,MAX;
  // pre-conditions
  SIZE=(n/8)+1;
  // loop body
  if (SIZE > 1 && SIZE < MAX) {
    int *a = calloc(SIZE,sizeof(int));
    a[SIZE/2]=3;
    assert(linear_search(a,SIZE,3)==1);
  }
}
