#include <stdio.h>

long long add_64 (wchar_t * liczba1, wchar_t * liczba2);

int main()
{
	wchar_t* pi = L"1111";
	wchar_t* dw = L"1111";
	long long tab = add_64 (pi, dw);

	printf("%d ", tab);
	printf("\n");

	return 0;
}
