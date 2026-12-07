<?php
//récupération des champs du formulaire

$wEmail = $_POST['txtEmail'];
$wCivilite = $_POST['txtCivilite'];
$wNom = $_POST['txtNom'];
$wPrenom = $_POST['txtPrenom'];
$wObjet = $_POST['txtObjet'];
$wMessage = $_POST['txtMessage'];

//echo "$wEmail $wCivilite $wNom $wPrenom $wObjet $wMessage";
include_once("modele/mod_contact.php");
set_contact($wEmail,$wCivilite,$wNom,$wPrenom,$wObjet,$wMessage);

//
include_once("vue/vue_contact2confirmation.php");

?> 