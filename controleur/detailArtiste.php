<?php

//récupération de l'identifiant artiste passé en paramètre
	$idArtisteChoisi = $_GET["choixId"];
	
	
//récupération des infos  correspondant à l'artiste  choisi auparavant
	include_once('modele/mod_artistes.php');
	$artisteChoisi = get_detailArtiste($idArtisteChoisi);
	//var_dump($artisteChoisi);
	

// affichage de la vue associée
	include_once('vue/vue_detailArtiste.php');
