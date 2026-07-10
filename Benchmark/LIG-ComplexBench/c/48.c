//svcomp_loops_insertion_sort-1.c
int main() {
   // variable declarations
   unsigned int SIZE;
   int i, j, k, key;
   int v[SIZE];
   // loop body
   for (j=1;j<SIZE;j++) {
      key = v[j];
      i = j - 1;
      while((i>=0) && (v[i]>key)) {
         if (i<2)
         v[i+1] = v[i];
         i = i - 1;
      }
      v[i+1] = key;
  }
  // post-conditions
  for (k=1;k<SIZE;k++)
      assert(v[k-1]<=v[k]);
}
