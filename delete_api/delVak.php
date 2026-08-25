<?php
try{
    include("../conn.php");
    if (isset($_GET['id'])) {
        $id = $_GET['id'];
        $delQry = "DELETE FROM vak WHERE id = $id";
        mysqli_query($conn, $delQry);
        header("Location: ../display/display_vak.php");
    }
}catch(Exception $Err){
    echo $Err;
}