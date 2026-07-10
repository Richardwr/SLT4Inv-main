//svcomp_loops_count_up_down-1.c
int main()
{
    // variable declarations
    unsigned int n;
    unsigned int x, y;
    // pre-conditions
    y=0;
    // loop body
    while(x>0)
    {
        x--;
        y++;
    }
    // post-conditions
    assert(y==n);
}

