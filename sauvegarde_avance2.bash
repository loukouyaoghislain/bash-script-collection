#!/bin/bash

read -r -p "veuillez entrer le chemin du dossier a sauvegarder: " SOURCE_PATH
REPERTOIRE_ARCHIVE="/home/lkcerberus3/Bureau/varTest3"
JOUR_DE_MATURATION=2
#SOURCE_PATH=""



while [[ "$#" -gt 0 ]];do 
    case "$1" in
        -s|--source)
            SOURCE_PATH="$2"
            shift 2
        ;;
        -r|--retention)
            JOUR_DE_MATURATION="$2"
            shift 2
        ;;
        -d|--destination)
            REPERTOIRE_ARCHIVE="$2"
            shift 2
        ;;
        *)
        echo "Option non reconnue : $1"
        echo "Utilisation: $0 [-s\--source<chemin>] [-r|--retention<jours>] [-d|--destination<chemin>]"
        ;;
         
    esac
done

if [[ -z "$SOURCE_PATH" ]];then 
    echo "ERREUR : le chemin source (--source ou -s) doit etre specifier "
    exit 1
fi
if [[ ! -d "$SOURCE_PATH" ]];then 
    echo "ERREUR : le repertoire $SOURCE_PATH n'existe pas ou n'est pas un repertoire "
    exit 1
fi

echo " ............creation de l'archive......."
sleep 3

createur_archive(){

    local REPERTOIRE="$1"
    local Timestamp=$(date +"%Y%m%d_%H%M%S")
    local Nom_Archive="sauvegarde_$(basename "$REPERTOIRE")_$Timestamp.tar.gz"

    if [[ ! -d "$REPERTOIRE" ]];then
        echo "ERREUR: le repertoire source : $REPERTOIRE est inexistant"
        exit 1
    fi
    sleep 2
   `tar -czf "$REPERTOIRE_ARCHIVE/$Nom_Archive" -C "$(dirname "$REPERTOIRE")" "$(basename "$REPERTOIRE")" 2>/dev/null`
    if [[ $? -eq 0 ]];then 
        echo -e "succes :Sauvegarde terminer \n Archive $nomarchive creee"
    else 
        echo "la creation de l'archive a echoue"
        return 1
    fi

}

supprimeur_vieux_archive(){

    echo "Suppression des anciennes Sauvrgarde datant de plus de $JOUR_DE_MATURATION jours..... j"
    sleep 3
    local nb_fichier_a_supprimer=`find "$REPERTOIRE_ARCHIVE" -type f -name "*.tar.gz" -mtime +"$JOUR_DE_MATURATION" | wc -l`

    if [[ "$nb_fichier_a_supprimer" -gt 0 ]];then 
        `find "$REPERTOIRE_ARCHIVE" -type f -name "*.tar.gz" -mtime +"$JOUR_DE_MATURATION" -print -exec rm -f {} \;` 
        echo "le nombre de fichier nettoyer est: $nb_fichier_a_supprimer"
        return 0
    elif [[ "$nb_fichier_a_supprimer" -eq 0 ]];then 
        echo "aucun fichier a nettoyer dans $REPERTOIRE_ARCHIVE"
    else echo "....."   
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


echo "========================================================"
echo "Debut du processus de Sauvegarde pour $SOURCE_PATH"
echo "Destination ==> $REPERTOIRE_ARCHIVE"
echo "jour de retention: $JOUR_DE_MATURATION"
echo "====================================================="





createur_archive "$SOURCE_PATH"
supprimeur_vieux_archive 

echo "processus de sauvegarde terminer"