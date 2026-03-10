#include <stdio.h>

int dot_product (int tab1[], int tab2[], int n);

int main() {
    int tab1[] = { 1,1 };
    int tab2[] = { 1,1 };
    int tab = dot_product(tab1, tab2, 2);

    printf("%d\n", tab);
    return 0;
}
