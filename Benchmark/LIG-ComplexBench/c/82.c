//Course_homework_Find_Array_Minimum.c
int main(){
    // variable declarations
    int a[100];
    int i, n, min;

    // pre-conditions
    assume(n > 0 && n <= 100);
    min = a[0];

    // loop body
    for (i = 1; i < n; i++) {
        if (a[i] < min) {
            min = a[i];
        }
    }

    // post-conditions
    assume(min <= a[0]);
}