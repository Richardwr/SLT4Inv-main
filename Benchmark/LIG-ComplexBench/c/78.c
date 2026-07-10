//Course_homework_Linked_List_Traversal_and_Count.c
struct Node {
    int data;
    struct Node* next;
};

int main(){
    // variable declarations
    struct Node* head;
    struct Node* curr;
    int count;

    // pre-conditions
    assume(head != 0);
    count = 0;
    curr = head;

    // loop body
    while (curr != 0) {
        count = count + 1;
        curr = curr->next;
    }

    // post-conditions
    assume(count >= 0);
}