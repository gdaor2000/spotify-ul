

#include <stdio.h>
#include <string.h>
#include <stdlib.h>

int main () {

FILE * musicas;
char linha[100];
int count=1;


musicas= fopen("musicas.txt","r");

while(fread(&linha, sizeof(char),100,musicas)>0) {

printf("%d:%s",count,linha);
count++;
}

fclose(musicas);

}




