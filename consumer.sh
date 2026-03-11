#!/bin/bash 
#seuil
threshold=32000
#sleep
delay_process=4

# Vérification de connexion Redis 


redis-cli DBSIZE >/dev/null
if ! [ $? =  0 ]
then 
	echo "Erreur, pas de connection avec le serveur redis!"
	exit   1
fi  



while : 

do 
	nb=$(redis-cli LLEN mafile)
	echo "taille mafile : $nb"

	if [ $nb -gt 0 ]
	then 
		valeur=$(redis-cli --raw RPOP mafile) #on dépille FIFO
		 
		echo "valeur traitée : $valeur" 
#Test du seuil
		if [ $valeur -gt $threshold ] 
		then  
			echo "AlARME ! Valeur limitéé : $valeur"
			sleep $delay_process
		fi 
	else 
		echo "Liste Vide, attente 2s."
		sleep 2
	fi
done
