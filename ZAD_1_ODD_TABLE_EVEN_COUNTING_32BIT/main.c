#include <stdio.h>
int* tablica_nieparzystych(int tablica[], unsigned int* n);

int main()
{
	int tab[] = { 2,1,1,1,1,1,1,1,1 };
	int n = 9;
	int* new = tablica_nieparzystych(tab, &n);
	for (int i = 0; i < n; i++) {
		if (new == 0) {
			return 0;
		}
		printf("%d ", new[i]);
	};
	return 0;
}
