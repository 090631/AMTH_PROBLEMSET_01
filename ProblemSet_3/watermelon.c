#include <stdio.h>

int main(){
    int m;
    printf("Enter weight: ");
    scanf("%d", &m);
    if(m%2==0){
        printf("Can be divided the way they want");
        return 0;
    }
    printf("Can't be divided the way they want");
}