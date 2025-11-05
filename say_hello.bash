#!/bin/bash

read -r -p "veuillez entrer votre nom et prenom : " nom_prenom
read -r -p "veuillez entrer votre ville: " nom_ville
read -r -p "veuillez entrer votre age: " age
if [[ -z "$nom_prenom" || -z "$nom_ville" || -z "$age" ]];then 
    echo "ERREUR: veuillez une valeur non vide"
    exit 1
fi
date=`date +"%A %d %B %Y"`
heure=`date +"%H : %M"`
echo -e "Bonjour Mr $nom_prenom bienvenu dans la ville de Zanzou \n nous sommes heureux de recevoir un habitant de la ville de $nom_ville \n"
echo "aujourd'hui est le :$date et il est $heure une bonne heure pour se faire des amis de $age ans"