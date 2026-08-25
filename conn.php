<?php
$servername = "localhost";
$dbUsername = "root";
$dbPassword = "";
$dbName = "project_student_volg_systeem";

// Create connection
$conn = mysqli_connect($servername, $dbUsername, $dbPassword, $dbName);

// Check connection
if (!$conn) {
  die("Connection failed: " . mysqli_connect_error());
}