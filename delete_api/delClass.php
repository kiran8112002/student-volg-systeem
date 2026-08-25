<?php
try{
    include("../conn.php");
    if (isset($_GET['id'])) {
        $id = $_GET['id'];
        $delQry = "DELETE FROM Klas WHERE ID = $id";
        mysqli_query($conn, $delQry);
        header("Location: ../display/display_class.php");
    }
}catch(Exception $Err){
    echo $Err;
}