//svcomp_loops_terminator_03-2.c
int main()
{
  // variable declarations
  int x;
  int y;
  int LIMIT;
  //pre-conditions
  assume(y <= LIMIT);
    
  // loop body
  if (y>0)
  {
    while(x<100)
    {
      x=x+y;
     }
  }
  // post-conditions
  assert(y<=0 || (y > 0 && x>=100));
}
