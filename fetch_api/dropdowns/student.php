<?php
try{
$qryStudent = "SELECT id, CONCAT(Voornaam,\" \", Achternaam) as Naam FROM student ";
$Studenten = mysqli_query($conn, $qryStudent);
}catch(Exception $err){
  echo $err;  
}