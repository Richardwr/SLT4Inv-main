//Course_homework_Linked_List_Length.c
struct Node {
    int data;
    struct Node* next;
};

int main(){
    // variable declarations
    struct Node* head;
    struct Node* cur;
    int len;

    // pre-conditions
    assume(head != 0);
    len = 0;
    cur = head;

    // loop body
    while (cur != 0) {
        len = len + 1;
        cur = cur->next;
    }

    // post-conditions
    assume(len >= 1);
}