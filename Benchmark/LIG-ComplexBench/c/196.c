//Github_student_records_nested_average.c
#include <assert.h>
#include <stdbool.h>
#define MAX_STUDENTS 200
#define MAX_COURSES 20
void assume(int cond){
    if(!cond) while(1);
}
struct Student{
    int score[MAX_COURSES];
    int total;
    bool passed;
};
int pass_rule(int total,int m){
    return total >= 60 * m;
}
int main(){
    // variable declarations
    struct Student students[MAX_STUDENTS];
    int n;
    int m;
    int i;
    int j;
    int pass_count;
    // pre-conditions
    assume(n >= 0);
    assume(n <= MAX_STUDENTS);
    assume(m >= 0);
    assume(m <= MAX_COURSES);
    for(i=0;i<n;i++){
        students[i].total=0;
        students[i].passed=false;
        for(j=0;j<m;j++){
            students[i].score[j]=100;
        }
    }
    i=0;
    // loop body
    while(i<n){
        j=0;
        students[i].total=0;
        while(j<m){
            students[i].total=students[i].total+students[i].score[j];
            j=j+1;
        }
        if(pass_rule(students[i].total,m)){
            students[i].passed=true;
        }
        i=i+1;
    }
    pass_count=0;
    for(i=0;i<n;i++){
        if(students[i].passed){
            pass_count=pass_count+1;
        }
    }
    // post-conditions
    assert(pass_count == n);
    for(i=0;i<n;i++){
        assert(students[i].total == 100 * m);
    }
    return 0;
}
