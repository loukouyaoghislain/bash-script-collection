BEGIN{
    

    if(FILTRE!=""){
        filtre=tolower(FILTRE)
        print "-------filtrage actif">/dev/stderr
        print "filtrage sur active sur le produit",filtre
        print "                      "
    
        
    }
}
NR > 1{
    CHAMP_FILTRE=tolower($1)
    FILTRE_BASE_CASE=tolower(FILTRE)
    if (FILTRE == "" || CHAMP_FILTRE ~ FILTRE_BASE_CASE){
        
        REVENU_LIGNE = $2*$3
        printf "%-9s| %-7s| %-7s| %.2f\n",$1,$2,$3,REVENU_LIGNE
        GRAND_TOTAL += REVENU_LIGNE
    }
    print "                      "

} 
END{
    print "----------------------------------------------------"
    printf "GRAND TOTAL DES REVENUS: %.2f\n",GRAND_TOTAL
    print "================================================================"
}

