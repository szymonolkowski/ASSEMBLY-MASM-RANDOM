#include <stdio.h>

int isPalindrom (wchar_t* string, unsigned int liczba_znakow );

int main() {
    wchar_t* string = L"alelela";
    unsigned int liczba_znakow = 7;
    int tab = isPalindrom(string, liczba_znakow);

    printf("%d\n", tab);
    return 0;
}
