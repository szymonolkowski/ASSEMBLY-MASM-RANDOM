#include <stdio.h>
wchar_t * convert_to_bin (unsigned long long liczba);

int main()
{
	wchar_t *a;

	a = convert_to_bin(1094801280);
	wprintf(L"%ls\n", a);
	free(a);
	return 0;
}
