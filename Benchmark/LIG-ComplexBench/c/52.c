//svcomp_loops_n.c11.c
int main(){
   // variable declarations
   int a[5];
   unsigned int len;
   int i;
   // pre-conditions
   len=0;
   // loop body
   while(unknown()){
      if (len==4)
         len =0;
      a[len]=0;
      len++;
   }
   // post-conditions
   assert(len>=0 && len<5);
}
