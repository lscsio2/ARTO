<?php


function get_oeuvres()
{
    global $bdd;
	
    $req = $bdd->prepare("SELECT oeuvre.*,prixLoc FROM oeuvre,tarif  where oeuvre.codeTarifOeuv=tarif.codeTarif ");
	
	$req->execute();
    $oeuvres = $req->fetchAll();
        
    return $oeuvres;
}

function get_oeuvres_page($page,$longueur)
{
	
	global $bdd;

	$debut = ($page -1)*$longueur;

    $req = $bdd->prepare("SELECT oeuvre.*,prixLoc FROM oeuvre,tarif  
    	where oeuvre.codeTarifOeuv=tarif.codeTarif
    	limit $debut,$longueur
    	 ");
	
	$req->execute();
    $oeuvres = $req->fetchAll();
        
    return $oeuvres;
 
}

function get_nbtotOeuvres()
{

	global $bdd;
	
    $req = $bdd->prepare("	SELECT Count(*)
    						FROM oeuvre");
	
	$req->execute();
    $res = $req->fetchColumn();
        
    return $res;

}

function get_formats()
{
    global $bdd;
           
    $req = $bdd->prepare("SELECT * FROM tarif");
    $req->execute();
    $formats = $req->fetchAll();
        
    return $formats;
}

function get_oeuvresFormat($format)
{
    global $bdd;
           
    $req = $bdd->prepare("SELECT * FROM oeuvre 
                               where codeTarifOeuv = $format");
    $req->execute();
    $oeuvres = $req->fetchAll();
        
    return $oeuvres;
}

?>