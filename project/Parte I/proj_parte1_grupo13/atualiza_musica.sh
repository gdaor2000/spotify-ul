#!/bin/bash

echo -n "ficheiro:"
read file

if [ -f $file ]; then
	echo "$file existe"	
else echo "$file nao existe"
fi

for (( i=1 ; i<= $(cat $file | wc -l ) ;  i++)){  
	if [ $(cat musicas.txt | grep -c  "$(cat $file | head -$i | tail -1 | cut -d ':' -f1,2)") = 0 ]; then
echo "MUS_"$(cat identificador.txt)":"$(cat $file | head -$i | tail -1 ) >> musicas.txt 
	else $(cat musicas.txt | cut Z
	echo $(($(cat identificador.txt)+1)) > identificador.txt
fi

}

