<?php
//récupération de la page en cours
$npage = $_GET['numpage'];

//récupèration de l'ensemble des oeuvres de la page en cours
	include_once('modele/mod_oeuvres.php');
	$nbreParPage = 9;
	$lesOeuvres = get_oeuvres_page($npage,$nbreParPage);

//détermination du nombre d'oeuvres	
	$nbreOeuvres = get_nbtotOeuvres();
	$nbrePages = ceil($nbreOeuvres/$nbreParPage);
	// affichage de la vue associée
	include_once('vue/vue_oeuvres.php');
?>