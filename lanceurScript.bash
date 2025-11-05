
read -r -p "veillez entrer le script a executer: " Nouvel_script

if [[ -f "$Nouvel_script" ]];then
    echo 'lancement en cours........'
    sleep 3
    chmod 700 "$Nouvel_script"
else echo "Erreur:fichier $Nouvel_script non existant"

fi

if [[ $? -eq 0 ]];then 
    echo "PERMISSIOM change avec succes le script $Nouvel_script est desormais executable"
else
    echo "l'operation a echoue"
fi