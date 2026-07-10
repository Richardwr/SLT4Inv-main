//svcomp_loop_lit_bh2017-ex1-poly.c
int main() {
  // variable declarations
  int i;
  int j;
  // pre-conditions
  i = 0;
  // loop body
  while (i < 4) {
    j = 0;
    while (j < 3) {
      i = i + 1;
      j = j + 2;
    }
    i = i - j / 2 + 1;
  }
  // post-conditions
  assert(2 * i <= j + 6);
}