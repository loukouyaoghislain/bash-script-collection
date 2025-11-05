#!/bin/bash

OPTIONS="Sauvegarde_Avancee Analyse_Logs Quitter"

PS3="Veuillez choisir une option (entrez le numero) : "

while true
do
    select choix in $OPTIONS 
    do
        case "$choix" in
            1|"Sauvegarde_Avancee")
                echo "-> Lancement du script de Sauvegarde Avancee..."
                sleep 1
                ./sauvegarde_avance2.bash
                
                ;;
            2|"Analyse_Logs")
                echo "-> Lancement de l'Analyseur de Fichiers Logs..."
                sleep 1
                ./analyseur_fichier_log2.bash
                ;;
            3|"Quitter")
                echo "Au revoir !"
                break 2
                ;;
            *)
                echo "Option invalide (tapez 1, 2, ou 3)."
                ;;
        esac
        break 
    done

    if [ "$choix" == "Quitter" ]; then
        break
    fi

done
