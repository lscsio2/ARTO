<?php
//récupération de l'identifiant de l'artiste
$idArtRecup = $_GET['idArt']; 


// recup de l'artiste et des oeuvres dans modele
include_once('modele/mod_artistes.php');
$artisteRecup = get_detailArtiste($idArtRecup);
$lesOeuvresArtiste = get_oeuvresArtiste($idArtRecup);

//var_dump($lesOeuvresArtiste);

// affichage vue associée
include_once('vue/vue_oeuvresArtiste.php');

?> 