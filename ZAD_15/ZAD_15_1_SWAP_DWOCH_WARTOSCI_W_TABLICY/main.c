#include <stdio.h>

int swap(int tab[], unsigned int n, int pos1, int pos2);

int main() {
    int tab[] = { 1,2,3,4,5 };
    int taba = swap(tab, 5, 1, 5);

    printf("%d\n", taba);
    if (taba != 0) {
        for (int i = 0; i < 5; i++) {
            printf("%d ", tab[i]);
        }
    }
    return 0;
}
