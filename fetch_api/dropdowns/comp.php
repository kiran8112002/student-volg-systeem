<?php
try{
$qryComp = "SELECT * FROM comp ";
$Comp = mysqli_query($conn, $qryComp);
}catch(Exception $err){
  echo $err;  
}