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
    <link rel="stylesheet" href="../css/calendar.css" />

    <!-- Google Icons CSS -->
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Rounded">

    <!-- Boxicons CSS -->
    <link rel="stylesheet" href="https://unicons.iconscout.com/release/v4.0.0/css/line.css">
    <link href='https://cdn.jsdelivr.net/npm/boxicons@2.0.5/css/boxicons.min.css' rel='stylesheet'>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/typed.js/2.0.11/typed.min.js"></script>

    <script src="https://apis.google.com/js/api.js"></script>

    <!-- CALENDAR CSS -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.13.0/css/all.min.css" />
    <link href="https://fonts.googleapis.com/css2?family=Quicksand:wght@300;400;500;600;700&display=swap" rel="stylesheet" />


</head>

<body>
    <div class="dash_container">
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
                <a href="../admin/adm_dashboard.php" class="active">
                    <span class="material-symbols-rounded">dashboard</span>
                    <h3>Dashboard</h3>
                </a>
                <a href="../admin/admin-profile.php">
                    <span class="material-symbols-rounded">shield_person</span>
                    <h3>Admin Profile</h3>
                </a>
                <a href="../admin/admin_page.php">
                    <span class="material-symbols-rounded">admin_panel_settings</span>
                    <h3>Panel Settings</h3>
                </a>
                <a href="../admin/adm_stud.php">
                    <span class="material-symbols-rounded">groups</span>
                    <h3>Students</h3>
                </a>
                <a href="../admin/adm_competentie.php">
                    <span class="material-symbols-rounded">psychology</span>
                    <h3>Competences</h3>
                </a>
                <a href="../admin/adm_cijfers.php">
                    <span class="material-symbols-rounded">grade</span>
                    <h3>Grades</h3>
                </a>
                <a href="../admin/adm_attendance.php">
                    <span class="material-symbols-rounded">free_cancellation</span>
                    <h3>Attendance</h3>
                </a>
                <a href="../admin/upload/uploadview.php">
                    <span class="material-symbols-rounded">upload_file</span>
                    <h3>Uploads</h3>
                </a>
                <a href="../logout.php">
                    <span class="material-symbols-rounded">logout</span>
                    <h3>Logout</h3>
                </a>
            </div>
        </aside>

        <main>
            <h1>Admin Dashboard<span class="title">/ NATIN-MBO ICT</span></h1></br>


            <?php
            include('../conn.php');

            if (isset($_GET['activiteit_id'])) {
                $activiteit_id = $_GET['activiteit_id'];

                /// Perform a query to retrieve the specific activity details
                $query = "SELECT * FROM activiteiten WHERE id = $activiteit_id";
                $result = mysqli_query($conn, $query);

                if (mysqli_num_rows($result) > 0) {
                    $row = mysqli_fetch_assoc($result);
                    $activiteit = $row['Activiteit'];
                    $omschrijving = $row['Omschrijving'];

                    // Display the activity details
                    echo '<h4>Activity Details</h4>';
                    echo '<h1 style="margin-top: 20px;">' . $activiteit . '</h1>';
                    echo '<p style="margin-top: 20px; margin-bottom: 20px;">' . $omschrijving . '</p>';

                    // Add edit and delete buttons]
                    echo '<form action="delete_class.php" method="POST">';
                    echo '<input type="hidden" name="activiteit_id" value="' . $activiteit_id . '">';
                    echo '<a class="Add" style=" margin-left: -8px;" href="../admin/input_events.php?id=' . $activiteit_id . '">Edit</a>';
                    echo '<button class="inactive" style="margin-left: 8px; margin-top: 20px;" type="submit">Delete</button>';
                    echo '</form>';
                } else {
                    echo '<p>No activity found with the provided activiteit_id.</p>';
                }
            }



            ?>
        </main>
    </div>

    <script src="../js/webapp.js"></script>
</body>

</html>