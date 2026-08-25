<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Classes</title>
    <script type='text/javascript' src="../../delModal.js"></script>
    <!-- Style CSS -->
    <link rel="stylesheet" href="../css/style.css" />
    <link rel="stylesheet" href="../css/input.css" />

    <!-- Google Icons CSS -->
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Rounded">

    <!-- Boxicons CSS -->
    <link rel="stylesheet" href="https://unicons.iconscout.com/release/v4.0.0/css/line.css">
    <link href='https://cdn.jsdelivr.net/npm/boxicons@2.0.5/css/boxicons.min.css' rel='stylesheet'>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/typed.js/2.0.11/typed.min.js"></script>

    <script type='text/javascript' src = "../delModal.js" ></script>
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
                <a href="../admin/adm_dashboard.php">
                    <span class="material-symbols-rounded">dashboard</span>
                    <h3>Dashboard</h3>
                </a>
                <a href="../admin/admin-profile.php">
                    <span class="material-symbols-rounded">shield_person</span>
                    <h3>Admin Profile</h3>
                </a>
                <a href="../admin/admin_page.php" class="active">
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
            try {
                include("../conn.php");
                include("../fetch_api/dropdowns/comp.php");
                include("./functionTable.php");

                // Table($Data,$Title,$UpdateLink,$DeleteLink,$ColName)
                $Title = "Competencie";
                $UpdateLink = "../admin/input_comp.php";
                $Button = "Create New Competencie";
                $DeleteLink = "delModal(\"../delete_api/delClass.php";
                $ColName = "Soort_comp";
                $PageTitle = "All Competencies";

                Table($Comp, $PageTitle, $Title, $UpdateLink, $DeleteLink, $ColName, $Button);
                echo "</div>";
            } catch (Exception $err) {
            }
            ?>
        </main>
    </div>
    <script src="../js/webapp.js"></script>

</body>

</html>