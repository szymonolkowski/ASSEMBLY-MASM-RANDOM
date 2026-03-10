#include <stdio.h>
#include <xmmintrin.h>
#include <emmintrin.h>
#include <smmintrin.h>

float dylatacja_czasu(unsigned int delta_t_zero, float predkosc);

int main()
{
 
    printf("Wynik 1: %f\n", dylatacja_czasu(10,10000.0f));
    printf("Wynik 1: %f\n", dylatacja_czasu(10,200000000.0f));
    printf("Wynik 1: %f\n", dylatacja_czasu(60, 270000000.0f));

    return 0;
}
