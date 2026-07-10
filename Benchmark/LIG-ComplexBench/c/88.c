//Course_homework_Special_Array_Summation_1.c
int pow(int x)
{
	if (x <= 0)
		return 1;
	else
	    return 2 * pow(x-1 );

}
int main() {
    // variable declarations
    int n;
    int A[n], B[n], C[n],Sum[n];
    int i,j,sum;

    // pre-conditions
    i = 0;
    j = 0;
    sum = 0;

    // loop body
    for(i = 0; i < n; i++) {
        A[i] = i+1;
        B[i] = ( j + 1 ) * 2;
        C[i] = A[i] + B[i];
        sum = C[i] + sum;
        Sum[i] = sum;
    }


    // post-conditions
    for (j = 0; j < n ; j++)
        assert(Sum[j] == ( 1 + j ) * j /2 + pow(j+1)-2);
}