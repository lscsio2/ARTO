<?php 
	include "vue/vue_entete.php";
 ?>
<html>
<div id= "Corps">
	<?php

		$nom = $artisteRecup['nomArt'];
		$prenom = $artisteRecup['prenomArt'];
		echo"<BR/> <H1>Les oeuvres de l'artiste $prenom $nom</H1><BR/> ";   
	 ?>
	<div id= "OeuvresArtiste">	
		<table>
			<?php
				 
			foreach($lesOeuvresArtiste as $uneOeuvre)
			{	
					
					$wtitre= $uneOeuvre['titreOeuv'];
					$wprixLoc = $uneOeuvre['prixLoc'];
					$wdim = $uneOeuvre['hauteur']." x ".$uneOeuvre['largeur'];
					$wimage = "vue/images/imagesOeuvres/".$uneOeuvre['imgOeuv']."";	
					$wprixVente = $uneOeuvre['prixOeuv'];
					
					
					//on affiche l'élément
					echo"<TR ><TD rowspan=4><img src='$wimage'></TD><TD><H2>$wtitre</H2></TD></TR>";	
					echo"<TR><TD>dimension :  $wdim cm</TD></TR>";	
					echo"<TR><TD>location : $wprixLoc €/mois</TD></TR>";
					echo"<TR><TD>prix oeuvre  : $wprixVente €</TD></TR>";
					
								
				}
			?>	
				
		</table>		
	 </id>
	 
		 
</div>
</body>

</html>