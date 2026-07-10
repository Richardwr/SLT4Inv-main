//Course_homework_Linked_List_Reverse_Count.c
struct Node {
    int data;
    struct Node* next;
};

int main(){
    // variable declarations
    struct Node* cur;
    struct Node* prev;
    struct Node* tmp;
    int count;

    // pre-conditions
    assume(cur != 0);
    prev = 0;
    count = 0;

    // loop body
    while (cur != 0) {
        tmp = cur->next;
        cur->next = prev;
        prev = cur;
        cur = tmp;
        count = count + 1;
    }

    // post-conditions
    assume(count >= 1);
}