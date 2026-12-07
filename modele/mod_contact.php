<?php
function set_contact($Pmail,$Pcivilite,$Pnom,$Pprenom,$Pobjet,$Pmessage)
{
	 global $bdd;
           
    $req = $bdd->prepare("Insert into contact(emailContact, civiliteContact, nomContact, prenomContact, objetContact, messageContact) VALUES ('$Pmail','$Pcivilite','$Pnom','$Pprenom','$Pobjet','$Pmessage')");
    echo "Insert into contact(emailContact, civiliteContact, nomContact, prenomContact, objetContact, messageContact) VALUES ('$Pmail','$Pcivilite','$Pnom','$Pprenom','$Pobjet','$Pmessage')";
	$req->execute();

}
?>