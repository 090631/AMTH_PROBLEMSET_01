#include <stdio.h>
#include <math.h>

int main(){
    float p, r, n;
    printf("Enter principal amount: ");
    scanf("%f", &p);
    printf("Enter interest rate: ");
    scanf("%f", &r);
    printf("Enter time past(in years): ");
    scanf("%f", &n);
    float c = p*pow((1 + r), n) - p;
    printf("%f", c);
}