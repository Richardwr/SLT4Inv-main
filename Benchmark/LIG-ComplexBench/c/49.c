//svcomp_loops_invert_string-1.c
int main() {
    // variable declarations
    int MAX;
    char str1[MAX], str2[MAX];
    int cont, i, j;
    // pre-conditions
    cont = 0;
    assume(MAX > 0);
	str1[MAX-1]= '\0';
    // loop body
    j = 0;
    for (i = MAX - 1; i >= 0; i--) {
        str2[j] = str1[i];
        j++;
    }
    // post-conditions
    j = MAX-1;
    for (i=0; i<MAX; i++) {
      assert(str1[i] == str2[j]);
	  j--;
    }
}
