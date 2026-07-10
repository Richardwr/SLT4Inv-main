//Course_homework_Stack_Push_Simulation.c
#include <stdio.h>
#include<stdlib.h>
struct Node {
    int data;
    struct Node* next;
};

int main(){
    // variable declarations
    struct Node* top;
    struct Node* new_node;
    int i;
    int n;

    // pre-conditions
    assume(n >= 0);
    top = 0;

    // loop body
    for (i = 0; i < n; i++) {
        new_node = (struct Node*)malloc(sizeof(struct Node));
        new_node->data = i;
        new_node->next = top;
        top = new_node;
    }

    // post-conditions
    assume(top != 0 || n == 0);
}