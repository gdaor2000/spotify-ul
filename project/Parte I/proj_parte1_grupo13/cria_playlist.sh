#!/bin/bash

echo -n "nome playlist:"
read nome

if [ $(cat playlists.txt |cut -d ':' -f2|  grep -w $nome) ]; then
	echo "ja existe"
else
echo $(cat musicas.txt)

echo -n "escolha as musicas:"
set -x
read numero
novalinha="PL_"$(cat identificadorPL.txt)":"$nome
while [ $numero -ne 0 ]; do
novalinha="$novalinha"":"$(cat musicas.txt | cut -d ':' -f1 | grep $numero)
read numero
done
echo $novalinha >> playlists.txt
echo $(($(cat identificadorPL.txt)+1)) > identificadorPL.txt
fi
set +x
