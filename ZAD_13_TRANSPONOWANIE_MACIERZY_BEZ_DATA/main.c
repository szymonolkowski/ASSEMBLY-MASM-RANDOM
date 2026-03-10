#include <stdio.h>

int * transpose (int * A, unsigned int k, unsigned int l);

int main() {
    int A[] = { 7, 2, 8, -1, 1, 3, 2, 0, -5, 9, 5, -7 };
    int * tab = transpose(A, 3, 4);
    for (int i = 0; i < 3 * 4; i++) {
        printf("%d ", tab[i]);
    }
    return 0;
}
