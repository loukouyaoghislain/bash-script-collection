#!/bin/bash

read -r -p "veuillez entrer un 1er nombre: " nb1
read -r -p "veuillez entrer un 2eme nombre: " nb2

resultat_addition=$(($nb1+$nb2))
resultat_soustraction=$(($nb1-$nb2))
resultat_multiplication=$(($nb1*$nb2))
resultat_division=$(($nb1/$nb2))
resultat_decimal=`bc<<<"scale=3; $nb1/$nb2"`


#echo "le resultat de l'addition de $nb1 et $nb2 est : $resultat_addition"
#echo "le resultat de la soustraction de $nb1 par $nb2 est : $resultat_soustraction"
#echo "le resultat de la multiplication de $nb1 par $nb2 est : $resultat_multiplication"
#echo "le resultat de la division de $nb1 par $nb2 est : $resultat_division"
echo "le resultat de la division de $nb1 par $nb2 est : $resultat_decimal"