<?php
try{
$qryVak = "SELECT * FROM vak ";
$Vakken = mysqli_query($conn, $qryVak);
}catch(Exception $err){
  echo $err;  
}