//Course_homework_Linear_Search.c
int main(){
    // variable declarations
    int a[100];
    int i, n, key, found;

    // pre-conditions
    assume(n >= 0 && n <= 100);
    found = 0;

    // loop body
    for (i = 0; i < n; i++) {
        if (a[i] == key) {
            found = 1;
        }
    }

    // post-conditions
    assume(found == 0 || found == 1);
}