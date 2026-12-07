<?php 
	include "vue/vue_entete.php";
 ?>
<html>
<div id= "ConnexionAdh">
		<BR/> <H1>Veuillez vous connecter</H1><BR/>    
 
<Form action = "index.php?section=verifConnexion" METHOD = "POST" name = "FormConnexionAdh">

    <TABLE>
        
	    <TR><TD>Votre login   </TD><TD><INPUT NAME=TLogin size=20 ></TD></TR>
        <TR><TD>Votre mot de passe </TD><TD><INPUT type ="password" NAME=TMdp size=20 ></TD></TR>

		<TR><Th colspan =2><input type="submit" value="Valider" ></Th></TR>
	</TABLE>
		

</FORM>

</div>
</html>