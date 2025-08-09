#!/bin/bash
set -x
echo -n "nickname do ouvinte:"
read nickname
if [ "$(cat ouvintes.txt | grep -c "$nickname")" = 0 ];then
	echo "ouvinte inexistente"
else
	echo -n "Nome da Playlist:"
	read nome
fi

if [ "$(cat playlists.txt | grep -c "$nome")" = 0 ]; then
		echo "playlist inexistente"
else
linha=$(cat ouvintes.txt | grep "$nickname")
linha=$linha":"$(cat playlists.txt | grep $nome | cut -d ':' -f1)
echo $linha >> ouvintes.txt

fi		
set +x
