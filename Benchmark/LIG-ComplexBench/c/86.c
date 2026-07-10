//Course_homework_Stack_Simulation_with_Linked_List.c
#include<stdlib.h>
struct StackNode {
    int val;
    struct StackNode* next;
};

// push operation
struct StackNode* push(struct StackNode* top, int x) {
    struct StackNode* node = (struct StackNode*)malloc(sizeof(struct StackNode));
    node->val = x;
    node->next = top;
    return node;
}

// pop operation
struct StackNode* pop(struct StackNode* top) {
    if (top == 0) return 0;
    struct StackNode* temp = top;
    top = top->next;
    free(temp);
    return top;
}

int main() {
    // variable declarations
    struct StackNode* top;
    int i, n;

    // pre-conditions
    assume(n >= 0 && n <= 100);
    top = 0;

    // loop body (push elements)
    for(i = 0; i < n; i++) {
        top = push(top, i);
    }

    // loop body (pop all elements)
    while(top != 0) {
        top = pop(top);
    }

    // post-conditions
    assert(top == 0);
}