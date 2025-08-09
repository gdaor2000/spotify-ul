#!/bin/bash
echo -n "nome da musica:"  
read nome

echo -n "artista:"
read artista

echo -n "duracao:"
read duracao

echo -n "ano:"
read ano

echo -n "genero:"
read genero

if [   "$(cat musicas.txt | cut -d ':' -f2 )"  ==  "$nome" -a "$(cat musicas.txt | cut -d ':' -f3)"  ==  "$artista" ]; then
	echo "musica repetida"
else
	 echo "MUS_"$(cat identificador.txt )":"$nome":"$artista":"$duracao":"$ano":"$genero >> musicas.txt

echo $(($(cat identificador.txt)+1)) > identificador.txt

fi
	



 
