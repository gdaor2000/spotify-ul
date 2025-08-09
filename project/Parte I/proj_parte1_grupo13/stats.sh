#!/bin/bash
echo "Numero de ouvintes:"$(cat ouvintes.txt | wc -l)
echo "Numero de musicas:"$(cat musicas.txt | wc -l)
echo "Numero de playlists:"$(cat playlists.txt | wc -l)
#set -x
i=1
echo 0 > soma.txt
while [ $i -lt $(($(cat musicas.txt | wc -l) + 1)) ];
do

echo $(($(cat soma.txt)+$(cat musicas.txt | head -$i | tail -1 | cut -d ':' -f4))) > soma.txt

i=$(($i+1))
done

echo "Total de minutos:"$(cat soma.txt)	
echo "Numero de musicas na playlist:"
read nome
if [ $(cat playlists.txt | grep -c "$nome" ) -eq 0 ]; then
	echo "playlist nao existe"
set -x
else	echo $(($(cat playlists.txt | grep "$nome" | awk -F "[:]" '{print NF}')-2))
fi
set +x
echo "Ouvintes por Curso:"
echo 0 > ige.txt
echo 0 > eti.txt
echo 0 > lei.txt
x=1
while [ $x -le $(cat ouvintes.txt | wc -l) ];
do
	if [ "$(cat ouvintes.txt | head -$x | tail -1 | cut -d ':' -f6)" = "IGE" ]; then
		echo $(($(cat ige.txt)+1)) > ige.txt
	elif [ "$(cat ouvintes.txt | head -$x | tail -1 | cut -d ':' -f6)" = "ETI" ]; then
		echo $(($(cat eti.txt)+1)) > eti.txt
	elif [ "$(cat ouvintes.txt | head -$x | tail -1 | cut -d ':' -f6)" = "LEI" ]; then
		echo $(($(cat lei.txt)+1)) > lei.txt
fi
x=$(($x+1))
done 
echo "IGE:"$(cat ige.txt)
echo "ETI:"$(cat eti.txt)
echo "LEI:"$(cat lei.txt)


