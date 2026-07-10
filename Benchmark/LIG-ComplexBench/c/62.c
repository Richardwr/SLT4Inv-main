//svcomp_loops_vogal-1.c
int main(void)
{
  int MAX;
  char input_string[MAX];
  char vogal_array[11] = {'a','A','e','E','i','I','o','O','u','U','\0'};
  unsigned int  i,j,cont, tam_string, n_caracter;
    
  if (!(input_string[MAX-1]=='\0')) return 0;

  n_caracter = 0;
  while(input_string[n_caracter]!='\0')
    n_caracter++;

  cont = 0;
  for(i=0;i<n_caracter;i++)
     for(j=0;j<MAX/2;j++)
        if(input_string[i] == vogal_array[j])
           cont++;

  i=0;
  int cont_aux = 0;
  while(input_string[i]!='\0')
  {
    for(j=0;j<MAX/2;j++)
    {
        if(input_string[i] == vogal_array[j])
           cont_aux++;
    }
    i++;
  }
  assert(cont_aux==cont);

  return 0;
}
