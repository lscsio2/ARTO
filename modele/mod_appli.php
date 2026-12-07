<?php


function get_adherent($log,$mdp)
{
    global $bdd;
	
    $req = $bdd->prepare("SELECT * from adherent        
                             where loginAdh = '$log'
                             and motdepasseAdh = '$mdp'");
	echo "SELECT * from adherent        
                             where loginAdh = '$log'
                             and motdepasseAdh = '$mdp'";
	$req->execute();
    $adh = $req->fetch();
        
    return $adh;
}


?>