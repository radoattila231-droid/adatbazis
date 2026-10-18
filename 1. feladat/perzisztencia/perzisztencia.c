#include <stdio.h>

int main() {
    FILE *file = fopen("mentes.txt", "w");

    if (file == NULL) {
        printf("Hiba történt a fájl megnyitásakor!\n");
        return 1;
    }

    for (int i = 0; i < 10; i++) {
        fprintf(file, "Hello World %d\n", i);
    }

    fclose(file);

    return 0;
}