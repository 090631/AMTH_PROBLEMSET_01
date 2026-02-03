#include <stdio.h>
#include <string.h>

int main(){
    char entry[255], reverse[255];
    scanf("%[^\n]s", entry);
    int n = strlen(entry);
    for(int i = 0; i < n; i++){
        reverse[(n-1)-i] = entry[i];
    }
    for(int i = 0; i < n; i++){
        if(reverse[i]!=entry[i]){
            printf("%s is not a palindrome", entry);
            return 0;
        }
    }
    printf("%s is a palindrome", entry);
}
