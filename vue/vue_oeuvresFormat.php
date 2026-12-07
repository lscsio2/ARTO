<?php 
	include "vue/vue_entete.php";
 ?>
<html>

</Br>
<!-   ************* LISTE DES FORMATS ******************** ->
<h1>Choisir votre format dans la liste ci dessous</h1>
<Form name='FormchoixFormat' method='POST' action='index.php?section=formats'>
		
		<select name="LstFormat">
			   <option value=0>tous les formats</option> 
			   <?php
			   foreach ($lesFormats as $unFormat)
			   {
			 	$wcode =  $unFormat['codeTarif'];
			 	$wintit =  $unFormat['typeTarif'];
 				if ($wcode == $widSelectionne  )
 				{	
 				echo "<option value=$wcode selected>$wintit</option>";
 				}
 				else
 				{
 					echo "<option value=$wcode >$wintit</option>";
 				}
			   }
			   ?>
		 
		
		 </select>
		
		<input type='submit' value='Voir les oeuvres correspondantes'>
</Form>

 
<br/>
<!-   ************* LES OEUVRES******************** ->
<h1> Les Oeuvres correspondantes</h1></br>
<table>
 <?php
	//affichage des oeuvres
	   				 
	foreach($lesOeuvres as $uneOeuvre)
	{	
				
		$wid = $uneOeuvre['idOeuvre'];
		$wtitre= $uneOeuvre['titreOeuv'];
		$wimage = "vue/images/imagesOeuvres/".$uneOeuvre['imgOeuv']."";	
										
		//on affiche l'élément
		echo"<TR><TD>$wtitre</TD><TD><img src='$wimage'</TD></TR>";
										
	}
?>				
</TABLE>
			
	 </div>  
</body>

</html>
