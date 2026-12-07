<?php

include_once('modele/connexionArtotheque.php');


if (!isset($_GET['section']) OR $_GET['section'] == 'index')
{
    include_once('controleur/accueil.php');
}

else
{
	//***********Les Connexions***************//
	if ($_GET['section'] == 'seConnecter')
	{  
	include_once('controleur/seConnecter.php');
		
	}
if ($_GET['section'] == 'verifConnexion')
	{  
	 $cnxAdh = 'v';	
	 include_once('controleur/gestionConnexionAdh.php');
	}

//***********Les Artistes***************//
	if ($_GET['section'] == 'artistes')
	{  
			include_once('controleur/artistes.php');
	}
	if ($_GET['section'] == 'detailArtiste')
	{  
			include_once('controleur/detailArtiste.php');
	}
	if ($_GET['section'] == 'oeuvresArtiste')
	{  
			include_once('controleur/oeuvresArtiste.php');
	}
	//*******************************//
	if ($_GET['section'] == 'oeuvres')
	{  
	include_once('controleur/oeuvres.php');
		
	}

	if ($_GET['section'] == 'formats')
	{  
	include_once('controleur/oeuvresFormat.php');
		
	}

//********** CONTACT**************//
	if ($_GET['section'] == 'contactpartie1')
	{  
	include_once('controleur/contact1Saisie.php');
	}
	if ($_GET['section'] == 'contactpartie2')
	{  
	include_once('controleur/contact2Enregistrement.php');
	}
}
?>
