<?php 
	include ("vue/vue_entete.php");
 ?>
<html>
<div id= "Corps">
<h1>Le formulaire a bien été envoyé </h1><br/>  
<h2>Rappel de votre formulaire </h2><br/>  


<?php
//echo "$wEmail $wCivilite $wNom $wPrenom $wObjet $wMessage";
echo "Email : ".$wEmail."<br>";
if($wCivilite=='F')
{
	echo "civilité :madame<br>";
}
else
{
	echo "civilité :monsieur<br>";
}
echo "Nom : ".$wNom."<br>";
echo "Prénom : ".$wPrenom."<br>";
echo "Objet : ".$wObjet."<br>";
echo "Message : ".$wMessage."<br>";


echo "<p><a href='index.php?'>Retour à l'accueil</a></p>";
?>
</div>
</html>