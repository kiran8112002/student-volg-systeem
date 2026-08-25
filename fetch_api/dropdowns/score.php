<?php
try{
$qryScore = "SELECT * FROM score_comp ";
$Score = mysqli_query($conn, $qryScore);
}catch(Exception $err){
  echo $err;  
}