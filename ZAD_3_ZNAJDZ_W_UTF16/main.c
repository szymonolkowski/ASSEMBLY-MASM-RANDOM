#include <stdio.h>
short int dodaj (wchar_t liczba_we[], int * cyfra, wchar_t znajdz);

int main()
{
	wchar_t liczba[] = L"asfddadvasasfasssd";
	int wynik;
	int a;

	a = dodaj(liczba, &wynik, 'f');
	printf("\ilosc = %d, peirwszy = %d\n", a, wynik);
	return 0;
}
