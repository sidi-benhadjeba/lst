<?php

// hachage du mot de passe avant de l'enregrister dans la base avant
$motdepasse = "slam2026";
$motdepasse_hash = password_hash($motdepasse, PASSWORD_DEFAULT);
var_dump($motdepasse_hash);

// test du mot de passe 
 $mot1 = "slam2026";
 $mot2 = "slam26";

 echo "1er test avec slam2023 <br>";

 if (password_verify($mot1, $motdepasse_hash))
    echo "mot de passe OK";
else
    echo "mot de passe incorrect";
echo "<br> 2eme test avec slam23 <br>";
if(password_verify($mot2, $motdepasse_hash))
    echo "mot de passe OK";
else 
    echo "mot de passe incorrect";

?>