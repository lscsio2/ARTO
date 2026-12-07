<?php 
	include "vue/vue_entete.php";
 ?>
<html>
<div id= "Corps">
		<BR/> <H1>Les oeuvres </H1><BR/>    
	 
		
		<table align ="center">
			<?php
	$numImage = 0;			 
	foreach($lesOeuvres as $uneOeuvre)
	{	
		$numImage = $numImage +1;	

		$wtitre= $uneOeuvre['titreOeuv'];
					
		$wimage = "vue/images/imagesOeuvres/".$uneOeuvre['imgOeuv']."";	
					
		//on affiche l'élément
		//est-ce la 1ère image de ligne ?
		if (  $numImage % 3 == 1   )
			{echo"<TR>";}

		//image 
		echo" <TD><img src='$wimage' title ='$wtitre'></TD> ";	

		//est-ce la 3ème image de ligne?
		if ( $numImage % 3 == 0    )
			{echo"</TR>";}

	}
?>	
			
		</table>
		
<div id="pages">
<!-- bas de page : affichage des n° de pages -->		 
<?php
	
	for($i=1;$i<=$nbrePages;$i++)
	{
		echo "<a href ='index.php?section=oeuvres&numpage=$i'>$i</a>";
		if($i<$nbrePages)
		{	echo " | ";
		}
	}

?>
</div>

</div>
</body>
</html>