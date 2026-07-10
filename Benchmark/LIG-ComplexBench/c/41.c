//svcomp_loops_array-1.c
int main()
{
    // variable declarations
    unsigned int SIZE;
    unsigned int j,k;
    int array[SIZE], menor;
    // pre-conditions
    SIZE = 1;
    // loop body
    for(j = 0; j < SIZE; j++) {
        array[j] = k;

        if(array[j]<=menor)
            menor = array[j];
    }
    // post-conditions
    assert(array[0]>=menor);
}
