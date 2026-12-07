
<?php

// Connexion à la base de données bddArtotheque
try
{
    $bdd = new PDO('mysql:host=127.0.0.1; dbname=bddartotheque', 'arto', '50leil');
}
catch(Exception $e)
{
    die('Erreur : '.$e->getMessage());
}



