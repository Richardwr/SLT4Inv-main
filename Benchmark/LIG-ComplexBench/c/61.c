//svcomp_loops_trex03-2.c
#include <stdbool.h>
int main()
{
  // variable declarations
  unsigned int x1, x2, x3;
  unsigned int d1=1, d2=1, d3=1;
  bool c1, c2;
  // loop body
  while(x1>0 && x2>0 && x3>0)
  {
    if (c1){
        x1=x1-d1;
    }
    else if (c2){
        x2=x2-d2;
    }

    else x3=x3-d3;

  }
  // post-conditions
  assert(x1==0 && x2==0 && x3==0);
}
