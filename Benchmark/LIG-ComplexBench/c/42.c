//svcomp_loops_bubble_sort-1.c
int main(){
    // variable declarations
    int n, i, j, k, temp;
    int arr[n];
    // loop body
    for (i = 0; i < n - 1; i++) {
        for (j = 0; j < n - 1 - i; j++) {
            if (arr[j] > arr[j + 1]) {
                temp = arr[j];
                arr[j] = arr[j + 1];
                arr[j + 1] = temp;
            }
        }
    }
    // post-conditions
    for (k = 0; k < n; k++) {
        assert(arr[k] <= arr[k + 1]);
    }
}