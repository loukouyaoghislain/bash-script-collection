#!/bin/bash

CSV_FILE="$1"
FILTRAGE="$2"

if [[ -z "$CSV_FILE" ]];then 
    echo "ERREUR: veuillez specifier le chemin du fichier"
    echo "$0 Utilisation: <nom_du_fichier.csv> [mot_cle]"

    exit 1
fi

if [[ ! -f "$CSV_FILE" ]];then 
    echo "Erreur: le fichier de donnees $CSV_FILE introuvable"
    exit 1
fi

echo "================================================================"
echo "Analyse des Ventes:$CSV_FILE"
sleep 2
echo "================================================================"
echo "Produit|Quantite|Prix U|Revenu"
sleep 1
echo "----------------------------------------------------------------"

awk -F',' -f calcul.awk -v FILTRE="$FILTRAGE" "$CSV_FILE"



