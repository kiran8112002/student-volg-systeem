<?php
try{
$qryAttendance = "SELECT * FROM attendance ";
$Attendance = mysqli_query($conn, $qryAttendance);
}catch(Exception $err){
  echo $err;  
}