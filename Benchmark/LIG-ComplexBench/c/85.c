//Course_homework_Stack_Simulation_with_Array.c
int main() {
    // variable declarations
    int stack[100];
    int top, i, n;

    // pre-conditions
    assume(n >= 0 && n <= 100);
    top = -1;

    // loop body
    for(i = 0; i < n; i++) {
        if(top < 99) {
            stack[++top] = i;
        }
    }

    while(top >= 0) {
        top--;
    }

    // post-conditions
    assume(top == -1);
}