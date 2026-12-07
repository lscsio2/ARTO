<?php
//test de $cnxAdh pour voir s'il s'agit d'une connexion ou d'une déconnexion

if ($cnxAdh=='v')
{
//il s'agit d'une demande de connexion 
	echo "gestion  connexion en cours de construction</BR>";
	//on récupère les éléments de la vue seConnecter 
	$wlogin = $_POST['TLogin'];
	$wmdp = $_POST['TMdp'];

	echo  $wlogin." ".$wmdp."</br>;
   
	//on fait appel à la fonction de vérification de ces infos dans le contrôleur appli
		
	include_once('modele/mod_appli.php');
	
	$adh = get_adherent($wlogin,$wmdp);
	
	$wprenom = $adh['prenomAdh'];
	echo "prénom adhérent $wprenom";
	//et on teste pour savoir si l'adhérent a été trouvé ou non 
	//if ()
	//l'adhérent est trouvé ; on peut garder en mémoire ses identifiant ,nom et prénom
	{
		
		
		 
	}
	//else
	{
		// les coordonnées sont incorrectes 
		 
		
	}
	
}
else
{
	//il s'agit d'une déconnexion 
	 
	//pour l'instant : RAS
}

?>