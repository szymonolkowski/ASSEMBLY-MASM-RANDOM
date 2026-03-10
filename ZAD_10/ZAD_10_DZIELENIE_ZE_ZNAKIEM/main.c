#include <stdio.h>

int dzielenie (int * dzielna, int ** dzielnik);

int main() {
    int* dzielna = -10;
    int* dzielnik = -2;

    int tab = dzielenie(dzielna, &dzielnik);

    printf("%d\n", tab);
    return 0;
}
