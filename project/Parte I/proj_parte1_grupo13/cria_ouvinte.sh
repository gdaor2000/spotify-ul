
#!/bin/bash

if [  $(cat /etc/passwd | awk -F "[: ]" '{print $1}' | grep $3) = "a$3"  ]; then 
	if [ "$4" = "IGE" -o  "$4" = "LEI" -o "$4" = "ETI"  ]; then
		echo "entrei"
	if [ ! $(cat ouvintes.txt | awk -F "[: ]" '{print $3}' | grep $3) ]; then
			echo $1":"$2":"$3":"$(cat /etc/passwd | grep $3 | awk -F '[:,]' '{print $5} ')":"a$3"@iscte.iul.pt"":"$4 >> ouvintes.txt
	else
		 echo "ouvinte ja existente"

fi

fi

fi









