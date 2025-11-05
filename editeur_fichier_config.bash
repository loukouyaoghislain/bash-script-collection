#!/bin/bash

CONFIG_FILE="app.conf"
NEW_PORT="$1"

 if [[ ! -f "$CONFIG_FILE" ]];then 
    echo "ERREUR: le fichier $CONFIG_FILE est introuvable"
    exit 1
 fi

  if [[ -z "$NEW_PORT" ]];then 
    echo "ERREUR: veuillez specifier le nouveau port"
    echo "$0 : <nouveau port>"
    exit 1
 fi

 echo "================modification du fichier config $CONFIG_FILE===================="
 sleep 3

 sed -i "s/SERVER_PORT=.*/ SERVER_PORT=$NEW_PORT/" "$CONFIG_FILE"

 if [[ $? -eq 0 ]];then 
    echo "SUCCES: le port du server a ete mi a jour a $NEW_PORT"
    echo "nouvelle ligne pertinente dans le fichier :"
    grep -rhE "$SERVER_PORT" "$CONFIG_FILE" 
else
 echo "ECHEC: la modification n'a pas pu etre effectue"
 exit 1
 fi