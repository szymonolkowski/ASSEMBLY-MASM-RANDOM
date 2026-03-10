#include <stdio.h>

long long rozmiar (char tablica[]);

int main() {
    char tablica[] = "C:\\AcademicsFiles\\ako\\LABOLATORIA\\LAB4\\ZAD_1_ODD_TABLE_EVEN_COUNTING_32BIT\\main.c";
    long long tab = rozmiar(tablica);

    printf("%lld\n", tab);
    return 0;
}
