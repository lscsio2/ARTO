<?php
	include "vue/vue_entete.php";
?>
<html>
<br/>
<H2>Formulaire de contact</H2><br/>

<div id="formulaire">
<FORM method = 'POST' name='FormSaisieContact' action= 'index.php?section=contactpartie2'	>
	<TABLE align="center">
	<TR><TD>Email : </TD><TD><input type='email' name ='txtEmail' size =25></TD></TR>
	<TR><TD>Civilité </TD>
		<TD><input type='radio' name ='txtCivilite' value='F' checked=checked>Madame
		<input type='radio' name ='txtCivilite'  value='H'/>Monsieur</TD></TR>
	<TR><TD>Nom : </TD><TD><input type='text' name ='txtNom' size =25></TD></TR>
	<TR><TD>Prenom : </TD><TD><input type='text' name ='txtPrenom' size =25></TD></TR>
	<TR><TD>Objet : </TD><TD><input type='text' name ='txtObjet' size =25></TD></TR>
	<TR><TD>Message : </TD><TD><textarea name ='txtMessage' ></textarea></TD></TR>
	<TR><TD colspan = 2><INPUT type='submit' value ='Envoyer'></TD></TR>
	</TABLE>
</FORM>
</div>
</html>
