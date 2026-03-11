#!/bin/bash 

n=1000

redis-cli DBSIZE >/dev/null
if ! [ $? =  0 ]
then 
	echo "Erreur, pas de connection avec le serveur redis!"
	exit   1
fi  

#Boucle pour la réalisation de burst


while : 

do 
	echo "burst de $n valeur"
	for ((i=0; i<n; i++))

	do 
		redis-cli LPUSH mafile $RANDOM 
	done

# afficher la taille 

	taille=$(redis-cli LLEN mafile) 
	echo "La taille de la liste actuelle : $taille"
	sleep 3
done
