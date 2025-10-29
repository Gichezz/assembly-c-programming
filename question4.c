#include <stdio.h>

int factorial(int n);  // function from assembly

int main() {
    int num = 5;
    int result = factorial(num);
    printf("Factorial of %d = %d\n", num, result);
    return 0;
}