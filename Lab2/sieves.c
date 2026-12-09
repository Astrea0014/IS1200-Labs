#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>

#define COLUMNS 6

int counter = 0;
void print_number(int n) {
    printf("%10d ", n);
    counter++;

    if (counter % COLUMNS == 0)
        printf("%c", 0b00001010);
}

/*
uint8_t test_bit(uint8_t* mask, int index) {
    return !!(mask[index / 8] & (1 << (index % 8)));
}

void set_bit(uint8_t* mask, int index) {
    mask[index / 8] |= (1 << (index % 8));
}

void print_sieves(int n) {
    uint8_t* mask = (uint8_t*)malloc(n / 8 + 1);

    for (int i = 2; i <= n; i++) {
        if (test_bit(mask, i))
            continue;

        for (int j = 2; i * j <= n; j++) {
            set_bit(mask, i * j);
        }
    }


}
*/

void print_sieves(int n) {
    uint8_t arr[n + 1];
    memset(arr, 0, sizeof(arr));

    for (int i = 2; i < n + 1; i++) {
        if (arr[i])
            continue;
        
        for (int j = 2; i * j <= n; j++)
            arr[i * j] = 1;
    }

    for (int i = 2; i <= n; i++) {
        if (!arr[i])
            print_number(i);
    }

    printf("\n");
}

// 'argc' contains the number of program arguments, and
// 'argv' is an array of char pointers, where each
// char pointer points to a null-terminated string.
int main(int argc, char *argv[]) {
    if(argc == 2)
        print_sieves(atoi(argv[1]));
    else
        printf("Please state an integer number.\n");

    return 0;
}