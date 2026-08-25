<?php
try{
$qryActiviteit = "SELECT a.id, a.Omschrijving, a.Datum, a.Activiteit FROM activiteiten as a 
                INNER JOIN docent AS d on a.Docent_id = d.id";
$Activiteiten = mysqli_query($conn, $qryActiviteit);
}catch(Exception $err){
  echo $err;  
}