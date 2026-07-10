//svcomp_loops_matrix-1.c
int main()
{
  // variable declarations
  unsigned int j,k;
  int N_LIN;
  int N_COL;
  int maior;
  int matriz[N_COL][N_LIN];
  // pre-conditions
  N_LIN=1;
  N_COL=1;
  // loop body
  for(j=0;j<N_COL;j++){
    for(k=0;k<N_LIN;k++)
    {
       if(matriz[j][k]>=maior)
          maior = matriz[j][k];
    }
  }
  // post-conditions
  assert(matriz[0][0]<=maior);

}

