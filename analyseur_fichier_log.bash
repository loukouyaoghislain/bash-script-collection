#!/bin/bash

FICHIER_ERREUR="erreur_$(date +"%y%m%d_%H%M%S").log"

if [[ -z "$1" ]];then 
    echo "veuillez specifier le chemin du fichier a analyser"
    echo "Utilisation: $0 /chemin/vers/mon_application.log"
    exit 1
fi

LOG_FILE="$1"

if [[ ! -f "$LOG_FILE" ]];then
    echo "le fichier $LOG_FILE n'existe pas ou n'est pas un fichier"
    exit 1
fi

echo "Debut de l'analyse du fichier $LOG_FILE"

sleep 5

echo "les resultats seront sauvegardes dans des $FICHIER_ERREUR"

`grep -iE 'ERROR|WARNING' "$LOG_FILE">"$FICHIER_ERREUR"`

if [[  $? -eq 0 ]];then 

    NB_LIGNES=`wc -l <"$FICHIER_ERREUR"`
    echo "succes  nombres de ligne  critique trouve et enregistre est: $NB_LIGNES"
    #`cat "$FICHIER_ERREUR"`
elif [[ $? -eq 1 ]];then
        echo "INFO: Aucune ligne ERROR ou WARNING n'a ete trouve"
else
    echo "" AVERTISSEMENT : une erreur s'est produite lors de l'execution de grep
fi