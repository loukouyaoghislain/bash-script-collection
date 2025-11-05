#!/bin/bash


if [[ -z "$1" ]];then 
    echo "ERREUR : veuillez specifier le chemin du repertoire a sauvegarder "
    echo "$0 /chemin/du/repertoire"
    exit 1
fi
 echo " ............creation de l'archive......."
sleep 3
REPERTOIRE="$1"

if [[ ! -d "$REPERTOIRE" ]];then
    echo "ERREUR: le repertoire source : $REPERTOIRE est inexistant"
fi
timestamp=$(date +"%Y%m%d_%H%M%S")

nomarchive="sauvegarde_$(basename "$REPERTOIRE")_$timestamp.tar.gz"

`tar -czf "$nomarchive" "$REPERTOIRE"`

if [[ $? -eq 0 ]];then 
    echo -e "succes :Sauvegarde terminer \n Archive $nomarchive creee"
else 
    echo "la creation de l'archive a echoue"
    exit 1
fi