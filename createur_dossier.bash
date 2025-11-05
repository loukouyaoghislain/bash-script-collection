#!/bin/bash

read -r -p "veuilles entrer le nom du dossier a creer: " dossier_name

if [[ -z "$dossier_name" ]];then 
    echo "ERREUR: veuillez entrer une valeur non vide"

    exit 1
fi

if [[ -d "$dossier_name" ]];then

    echo "ERREUR: $dossier_name existe deja"
    exit 2
else 
    echo "........creation $dossier_name en cours..."
    sleep 3
    mkdir "$dossier_name" 

    if [[ $? -eq 0 ]];then 
        echo "dossier creer avec succes"
    else 
        echo "echec de la creation de $dossier_name"
    fi
fi