<?php
try{
$qryKlas = "SELECT * FROM klas ";
$Klassen = mysqli_query($conn, $qryKlas);
}catch(Exception $err){
  echo $err;  
}