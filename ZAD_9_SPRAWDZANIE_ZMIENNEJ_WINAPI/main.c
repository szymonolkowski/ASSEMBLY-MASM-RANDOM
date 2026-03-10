#include <stdio.h>

int rozmiar (wchar_t * napis);

int main() {
    wchar_t* napis = L"THIS_VARIABLE_DOES_NOT_EXIST";
    int tab = rozmiar(napis);

    printf("%d\n", tab);
    return 0;
}
