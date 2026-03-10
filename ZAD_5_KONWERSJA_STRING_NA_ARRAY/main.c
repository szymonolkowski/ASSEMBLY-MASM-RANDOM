#include <stdio.h>

unsigned int* convert_to_ARRAY (char * tekst);

int main()
{
	char a[254];
	scanf("%253[^\n]", a);

	unsigned int* tab = convert_to_ARRAY(a);

	// Print each unsigned int value from tab as decimal
	for (size_t i = 0; a[i] != '\0'; ++i) {
		printf("%u ", tab[i]);
	}
	printf("\n");

	free(tab);
	return 0;
}
