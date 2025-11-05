#!/bin/bash



nb_fichiers=0
nb_dossiers=0

read -r -p "veuillez entrer le nom du repertoire: " dossier_name

if [[ -z "$dossier_name" ]];then 
    dossier_name="."
fi
echo "......analyse du repertoire.........."
sleep 3

if [[ -d "$dossier_name" ]];then 

    for element in "$dossier_name"/*; do
        if [[ -f "$element" ]];then 
            nb_fichiers=$(($nb_fichiers + 1))
        fi
        if [[ -d "$element" ]]; then 
            nb_dossiers=$(($nb_dossiers + 1))
        fi
    done
else
    echo "$dossier_name n'est pas un dossier"

    if [[ -f "$dossier_name" ]];then 
        echo "$dossier_name est un fichier veuillez entrer le nom d'un dossier"
        exit 1
    fi
fi

echo "................fin de l'analyse................."

sleep 2

echo "nombre de fichier trouves est : $nb_fichiers"
echo "nombre de dossier trouves est : $nb_dossiers"