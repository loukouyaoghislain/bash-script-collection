#!/bin/bash


REPERTOIRE_ARCHIVE="/home/lkcerberus3/Bureau/varTest4/test2"
JOUR_DE_MATURATION=7

if [[ -z "$1" ]];then 
    echo "ERREUR : veuillez specifier le chemin du repertoire a sauvegarder "
    echo "$0 /chemin/du/repertoire"
    exit 1
fi
echo " ............creation de l'archive......."
sleep 3
#nom="$()_lk_"
createur_archive(){

    local REPERTOIRE="$1"
    local Timestamp=$(date +"%Y%m%d_%H%M%S")
    local Nom_Archive="sauvegarde_$(basename "$REPERTOIRE")_$Timestamp.tar.gz"

    if [[ ! -d "$REPERTOIRE" ]];then
        echo "ERREUR: le repertoire source : $REPERTOIRE est inexistant"
        exit 1
    fi
   `tar -czf "$REPERTOIRE_ARCHIVE/$Nom_Archive" -C "$(dirname "$REPERTOIRE")" "$(basename "$REPERTOIRE")" 2>/dev/null`
    if [[ $? -eq 0 ]];then 
        echo -e "succes :Sauvegarde terminer \n Archive $Nom_Archive creee"
    else 
        echo "la creation de l'archive a echoue"
        return 1
    fi

}

supprimeur_vieux_archive(){

    echo "Suppression des anciennes Sauvrgarde datant de plus de $JOUR_DE_MATURATION jours..... j"
    sleep 3

    `find "$REPERTOIRE_ARCHIVE" -type f -name "*.tar.gz" -mtime +"$JOUR_DE_MATURATION" -exec rm -f {} \;` 

    if [[  $? -gt 0 ]];then 
        echo "nettoyage echouee!!!"
        return 1
    else 
        echo "nettoyage de $REPERTOIRE_ARCHIVE effectue avec succes"
        
    fi     

    
}

if [[ ! -d "$REPERTOIRE_ARCHIVE" ]];then
    echo "le repertoire de sauvegarde $REPERTOIRE_ARCHIVE n'existe pas"
    echo "creation du repertoire $REPERTOIRE_ARCHIVE....."
    sleep 5

    ` mkdir -p "$REPERTOIRE_ARCHIVE"`
    if [[ $? -ne 0 ]];then
        echo "echec de la creation du repertoire $REPERTOIRE_ARCHIVE"
        exit 1
    else
        echo "repertoire creer avec succes"
    fi
fi


if [[ -z "$1" ]];then
    echo "Utilisation: $0 <chemin_source_du_repertoire>"
    exit 1
fi

REPERTOIRE="$1"

createur_archive "$REPERTOIRE"
supprimeur_vieux_archive 

echo "processus de sauvegarde terminer"