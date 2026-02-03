#include <stdio.h>
#include <math.h>

int is_harshad(int h);
int main(){
    int h;
    printf("Enter number: ");
    scanf("%d", &h);
    if(is_harshad(h)){
        printf("%d is a harshad number", h);
        return 0;
    }
    printf("%d is not a harshad", h);
        
}

int is_harshad(int h){
    int h_, digits, sum = 0;
    digits = log10(h)+1;
    h_ = h;
    for (int i = digits - 1; i >= 0; i--){
        sum = sum + h_/(pow(10, (i)));
        h_ = h_ - ((int) (h_/pow(10, (i))))*pow(10, (i));
    }
    if(h%sum == 0){
        return 1;
    }
    return 0;
}