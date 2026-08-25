<?php
    session_start();
    if (!isset($_SESSION['SESSION_EMAIL'])) {
        header("Location: ../index.php");
        die();
    }

    include '../conn.php';

    $query = mysqli_query($conn, "SELECT * FROM users WHERE usersEmail='{$_SESSION['SESSION_EMAIL']}'");

    if (mysqli_num_rows($query) > 0) {
        $row = mysqli_fetch_assoc($query);
    }
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard</title>
    <!-- Style CSS -->
    <link rel="stylesheet" href="../css/style.css">

    <!-- Google Icons CSS -->
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Rounded">

    <!-- Boxicons CSS -->
    <link rel="stylesheet" href="https://unicons.iconscout.com/release/v4.0.0/css/line.css">
    <link href='https://cdn.jsdelivr.net/npm/boxicons@2.0.5/css/boxicons.min.css' rel='stylesheet'>
    
    <script src="https://cdnjs.cloudflare.com/ajax/libs/typed.js/2.0.11/typed.min.js"></script>


</head>
<body>
    <div class="container">
            <aside>
                <div class="top">
                    <div class="logo">
                        <img src="../images/NATIN-MBO-Logo.png">
                        <h2>ICT</h2>
                    </div>
                    <div class="close" id="close-btn">
                        <span class="material-symbols-rounded">close</span>
                    </div>
                </div>

                <div class="sidebar">
                    <a href="#">
                        <span class="material-symbols-rounded">dashboard</span>
                        <h3>Dashboard</h3>
                    </a>
                    <a href="#" class="active">
                        <span class="material-symbols-rounded">groups</span>
                        <h3>Students</h3>
                    </a>
                    <a href="#">
                        <span class="material-symbols-rounded">psychology</span>
                        <h3>Competences</h3>
                    </a>
                    <a href="#">
                        <span class="material-symbols-rounded">grade</span>
                        <h3>Grades</h3>
                    </a>
                    <a href="#">
                        <span class="material-symbols-rounded">free_cancellation</span>
                        <h3>Attendance</h3>
                    </a>
                    <a href="#">
                        <span class="material-symbols-rounded">upload_file</span>
                        <h3>Uploads</h3>
                    </a>
                    <a href="#">
                        <span class="material-symbols-rounded">delete</span>
                        <h3>Deleted items</h3>
                        <span class="delete-count">10</span>
                    </a>
                    <a href="../logout.php">
                        <span class="material-symbols-rounded">logout</span>
                        <h3>Logout</h3>
                    </a>
                </div>
            </aside>

            <main>
                <h3>Teacher Dashboard<span class="title">/ NATIN-MBO ICT</span></h3>
            </main>
    
</body>
</html>