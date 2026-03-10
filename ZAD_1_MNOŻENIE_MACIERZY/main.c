#include <stdio.h>

// Twój prototyp — nic nie zmieniam
float* Matmul(double* A, int* B, unsigned int k, unsigned int l, unsigned int m);

void print_float_matrix(const float* M, unsigned int r, unsigned int c)
{
    for (unsigned int i = 0; i < r; i++)
    {
        for (unsigned int j = 0; j < c; j++)
            printf("%7.2f ", M[i * c + j]);
        printf("\n");
    }
}

void print_double_matrix(const double* M, unsigned int r, unsigned int c)
{
    for (unsigned int i = 0; i < r; i++)
    {
        for (unsigned int j = 0; j < c; j++)
            printf("%7.2f ", M[i * c + j]);
        printf("\n");
    }
}

void print_int_matrix(const int* M, unsigned int r, unsigned int c)
{
    for (unsigned int i = 0; i < r; i++)
    {
        for (unsigned int j = 0; j < c; j++)
            printf("%7d ", M[i * c + j]);
        printf("\n");
    }
}

int main()
{
    // Testowe macierze
    double A[] = {
        0.5,  1.5, -0.5,
        2.0, -1.0,  3.0,
       -2.5,  0.0,  1.0,
        1.0,  2.0, -1.0
    }; // 4 × 3

    int B[] = {
        1, 2, 0,
        -1, 0, 3,
        2, 1, -2
    }; // 3 × 3

    unsigned int k = 4, l = 3, m = 3;


    printf("Macierz A (double):\n");
    print_double_matrix(A, k, l);

    printf("\nMacierz B (int):\n");
    print_int_matrix(B, l, m);

    // Wywo³anie Twojej funkcji
    double* C = Matmul(A, B, k, l, m);

    printf("\nWynik C = A × B (double):\n");
    print_double_matrix(C, k, m);

    // free(C);  // jeœli Matmul alokuje pamiêæ

    return 0;
}
