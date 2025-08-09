#!/bin/bash

opcao=""

while [ "$opcao" != 0 ]; do
echo "--------MENU--------"
echo "1. Cria ouvinte"
echo "2. Adiciona musica"
echo "3. Atualiza musicas"
echo "4. Cria playlist"
echo "5. Associa ouvinte a playlist"
echo "6. Remove musica de playlist"
echo "7. Mostra estatisticas"
echo "8. Publica playlists"
echo "9. Atualizaçao diaria HTML (configuraçao)"
echo "0. Sair"

echo -n "Escolha a opçao:"
read opcao

case $opcao in
	1 ) echo "Nickname:"
		read nickname
		echo "Password:"
		read pass
		echo "Numero:"
		read numero
		echo "Curso:"
		read curso 
		./cria_ouvinte.sh "$nickname" "$pass" "$numero" "$curso";;  
	2 ) ./adiciona_musica.sh;;
	3 ) ./atualiza_musicas.sh;;
	4 ) ./cria_playlist.sh;;
	5 ) ./associa_ouvinte_playlist.sh;;
	6 ) ./remove_musica_playlist.sh;;
	7 ) ./stats.sh;;
	8 ) ./publica_playlists.sh;;
	9 ) ./diario_atualiza_html.sh;;
	0 ) exit;;
	* ) echo "Escolha de 1 a 9";;
esac
done
