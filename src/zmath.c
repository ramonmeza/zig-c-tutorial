#include "zmath.h"
#include <stdio.h>
int add(int a, int b) {
    printf("zmath.c add a: %d b: %d\n", a, b);
    return a + b;
}

int sub(int a, int b) {
    printf("zmath.c sub a: %d b: %d\n", a, b);
    return a - b;
}
