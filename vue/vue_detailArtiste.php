<?php 
	include "vue/vue_entete.php";
	
 ?>
<html>
<div id= "Corps">
		
		<TABLE align="center">
                       
			<?php
			
							
				//récupération des infos de l'artiste  
					
				$wIdArt=$artisteChoisi['idArt'];
				$wNomArt=$artisteChoisi['nomArt'];
				$wPrenomArt=$artisteChoisi['prenomArt'];
				$wExpo =$artisteChoisi['expo'];
				$wDescription  =$artisteChoisi['description'];
				$wSiteArt = $artisteChoisi['siteArt'];
				$wImageRefArt= "vue/images/imagesArtistes/".$artisteChoisi['imageRefArt']."";
				
				
				//affichage "brut de décoffrage"	
				echo"<TR><TD colspan=2 ><H1> $wPrenomArt"."    "."$wNomArt</H1></TD></TR>";
				echo"<TR><TD colspan=2 ><a href=$wSiteArt>$wSiteArt</A></TD></TR>";	
	echo"<TR><TD colspan=2 ><a href='index.php?section=oeuvresArtiste&idArt=$wIdArt'>voir ses oeuvres</A></TD></TR>";	

				echo"<TR ><TD rowspan=2><img src='$wImageRefArt'></TD><TD>$wDescription</TD></TR>";	
				echo"<TR><TD>$wExpo</TD></TR>";	
				
				
				
			?>	
				
		</TABLE>
		 
</div>
</body>

</html>