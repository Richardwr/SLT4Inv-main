//svcomp_loops_n.c24.c
#include<stdio.h>
#include<stdlib.h>
#include <string.h>
int bar(char *x)
{
  return __VERIFIER_nondet_int();
}

int foo(int * x){
   *x = __VERIFIER_nondet_int();
   return *x;
}
int main(){
   // variable declarations
   int i,j,ret,offset, tmp_cnt, tel_data,klen;
   char x[1000];
   // pre-conditions
   ret = 0;
   assume(tmp_cnt >= 0);
   // loop body
   for ( offset = 0; offset < tmp_cnt; offset++ )
      {
         ret = foo(&tel_data ) ;
         if ( ( ret == 0 ) || ( ret == 1 ) )
            {

                return 1 ;
            }
         else if ( ret == -1 )
            {

               continue ;
            }


         for ( j = 0; x[j] != 0; j++ )
            {

               if ( x[i] == 1)
               {

                  memmove( &x[i], &x[i + 1], (1001) - ( i + 1 ) )  ;
               }
            }


         ret = bar(x) ;

         if ( ret != -1 )
         {

            continue ;
         }


         klen = strlen(x ) ;

         if ( klen > 20 )
            {

               x[i]=0;

            }
            else if ( klen > 0 )
            {
               x[i] =  -1;
            }
      }
   // post-conditions
   assert(offset>=0 && offset<=1000);
}
