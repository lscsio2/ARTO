<?php
//gestion des oeuvres liées à un  format de liste

include_once('modele/mod_oeuvres.php');
$lesFormats = get_formats();

//test lié au choix ou non dans la liste
if (    !isset($_POST['LstFormat'])   )
{
//rien n'a été sélectionné dans la liste : 1ère ouverture du formulaire
	$lesOeuvres = get_oeuvres();
	$widSelectionne = 0;
}
else
{
	//un identifiant format a été sélectionné
	$widSelectionne = $_POST['LstFormat'];
	if ( $widSelectionne == 0)
		{$lesOeuvres = get_oeuvres();}
	else
		{$lesOeuvres = get_oeuvresFormat($widSelectionne);}
}

// affichage de  la    vue associée
include_once('vue/vue_oeuvresFormat.php');





