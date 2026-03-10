#include <stdio.h>

unsigned int check_system_dir (char * directory);

int main() {
    char* dir = "C:\\WINDOWS\\system32";

    unsigned int tab = check_system_dir(dir);

    printf("%d\n", tab);
    return 0;
}
