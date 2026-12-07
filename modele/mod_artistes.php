<?php

function get_artistes()
{
    global $bdd;
           
    $req = $bdd->prepare("SELECT idArt,nomArt,prenomArt FROM artiste   order by nomArt,prenomArt");
	$req->execute();
    $artistes = $req->fetchAll();
        
    return $artistes;
}

function get_detailArtiste($idArtiste)
{
   global $bdd;
   $req = $bdd->prepare("SELECT * from artiste
   								  where idArt = $idArtiste");
	$req->execute();
	$artiste = $req->fetch();
	return $artiste;

}

function get_oeuvresArtiste($idArtiste)
{
   global $bdd;
   $req = $bdd->prepare("SELECT * 
      from oeuvre, tarif
      where codeTarifOeuv=codeTarif
      and   idArtiste = $idArtiste");
  $req->execute();
  $oeuvres = $req->fetchAll();
  return $oeuvres;

}



