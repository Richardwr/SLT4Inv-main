//svcomp_array_cav19_array_init_pair_symmetr2.c
int main()
{
  // variable declarations
  int i;
  int N;
  int x;
  int y;
  int a[N];
  int b[N];
  int c[N];
  // pre-conditions
  N = 100000;
  assume(y<100000 && y > -100000);
  assume(x<100000 && x > -100000);
  assume(x>y);
  for(i=0;i<N;i++) {
    a[i]=x;
    b[i]=y;
  }
    
  // loop body
  for(i=0;i<N;i++){
    c[i]=a[i]-b[i];
  }
    
  // post-conditions
  for(i=1;i<N;i++)
    assert(c[i] > 0);
}
