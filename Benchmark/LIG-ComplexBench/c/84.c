//Course_homework_Array_Prefix_Sum_with_Nested_Loop.c
int main() {
    // variable declarations
    int n, i, j;
    int arr[100], prefix[100];

    // pre-conditions
    assume(n > 0 && n <= 100);
    for(i = 0; i < n; i++) assume(arr[i] >= 0);

    // loop body
    for(i = 0; i < n; i++) {
        prefix[i] = 0;
        for(j = 0; j <= i; j++) {
            prefix[i] += arr[j];
        }
    }

    // post-conditions
    for(i = 0; i < n; i++) {
        assume(prefix[i] >= arr[i]);
    }
}