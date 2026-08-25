<?php
try{
$qryDocent = "SELECT * FROM docent ";
$Docenten = mysqli_query($conn, $qryDocent);
}catch(Exception $err){
  echo $err;  
}