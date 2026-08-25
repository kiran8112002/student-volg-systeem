<?php
try{
    include("../conn.php");
    if (isset($_GET['id'])) {
        $id = $_GET['id'];
        $delQry = "DELETE FROM users WHERE id = $id";
        mysqli_query($conn, $delQry);
        header("Location: ../admin/admin-page.php");
    }
}catch(Exception $Err){
    echo $Err;
}