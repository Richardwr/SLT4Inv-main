//Course_homework_Binary_Tree_Node_Counting.c
struct Node {
    int data;
    struct Node* left;
    struct Node* right;
};

int main(){
    // variable declarations
    struct Node* root;
    struct Node* stack[100];
    int top;
    int count;

    // pre-conditions
    assume(root != 0);
    top = -1;
    count = 0;

    // loop body
    top = top + 1;
    stack[top] = root;

    while (top >= 0) {
        struct Node* node = stack[top];
        top = top - 1;

        count = count + 1;

        if (node->left != 0) {
            top = top + 1;
            stack[top] = node->left;
        }

        if (node->right != 0) {
            top = top + 1;
            stack[top] = node->right;
        }
    }

    // post-conditions
    assume(count >= 1);
}