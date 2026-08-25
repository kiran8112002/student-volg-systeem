<?php
try{
$qryStatus = "SELECT * FROM status ";
$Statussen = mysqli_query($conn, $qryStatus);
}catch(Exception $err){
  echo $err;  
}