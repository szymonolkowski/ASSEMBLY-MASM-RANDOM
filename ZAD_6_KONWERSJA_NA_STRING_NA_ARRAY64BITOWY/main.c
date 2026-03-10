#include <stdio.h>

long long* convert_to_ARRAY (char * tekst);

int main()
{
	char a[254];
	fgets(a, 256, stdin);

	long long* tab = convert_to_ARRAY(a);

	// Print each unsigned int value from tab as decimal
	for (size_t i = 0; tab[i] != '\0'; ++i) {
		printf("%llu ", (unsigned long long)tab[i]);
	}
	printf("\n");

	free(tab);
	return 0;
}
