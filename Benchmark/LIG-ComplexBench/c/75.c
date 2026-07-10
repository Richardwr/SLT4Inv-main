//Course_homework_Sum_of_Array_Elements.c
int main(){
    // variable declarations
    int a[100];
    int i;
    int n;
    int max;

    // pre-conditions
    assume(n > 0 && n <= 100);
    i = 1;
    max = a[0];

    // loop body
    while (i < n) {
        if (a[i] > max) {
            max = a[i];
        }
        i = i + 1;
    }

    // post-conditions
    assume(max >= a[0]);
}