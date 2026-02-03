#include <stdio.h>
int bubble_sort(int arr[]);
int reverse(int arr[]);
int main(){
    int arr[10] = {3,7,4,9,15,2,1,14,6,8};
    
    bubble_sort(arr);
    for(int i = 0; i< 10; i++){
        printf("%d ", arr[i]);
    }
    printf("\n");
    
    reverse(arr);
    for(int i = 0; i< 10; i++){
        printf("%d ", arr[i]);
    }
    printf("\n");
}



int bubble_sort(int arr[]){
    int temp, count = 1;
    while(count!=0){
        count = 0;
        for(int i = 0; i < 9; i++){
            if(arr[i]>arr[i+1]){
                temp = arr[i+1];
                arr[i+1] = arr[i];
                arr[i] = temp;
                count++;
            }
        }
    }
}

int reverse(int arr[]){
    int n = 10;
    int reversed[n];
    for(int i = 0; i < n; i++){
        reversed[(n-1)-i] = arr[i];
    }
    for(int i = 0; i < n; i++){
        arr[i] = reversed[i];
    }
}