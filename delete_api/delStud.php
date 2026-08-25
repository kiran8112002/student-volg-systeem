<?php
// delStud.php
include '../conn.php';
// Check if the ID parameter is provided
if (isset($_GET['id'])) {
    $id = $_GET['id'];

    // Check if the student record is referenced in the activiteiten table
    $checkActiviteitenQuery = "SELECT * FROM activiteiten WHERE Student_id = $id";
    $activiteitenResult = $conn->query($checkActiviteitenQuery);

    // Check if the student record is referenced in the cijfers table
    $checkCijfersQuery = "SELECT * FROM cijfers WHERE Student_id = $id";
    $cijfersResult = $conn->query($checkCijfersQuery);

    // Check if the student record is referenced in the competenties table
    $checkCompetentiesQuery = "SELECT * FROM competenties WHERE Student_id = $id";
    $competentiesResult = $conn->query($checkCompetentiesQuery);

    if ($activiteitenResult->num_rows > 0 || $cijfersResult->num_rows > 0 || $competentiesResult->num_rows > 0) {
        // The student record is referenced in one or more tables, display an error message
        header("Location: ../admin/adm_stud.php?message=3");
    } else {
        // Perform the deletion query using the provided ID
        $deleteQuery = "DELETE FROM student WHERE id = $id";

        // Execute the query
        if ($conn->query($deleteQuery) === TRUE) {
            // Deletion successful
            header("Location: ../admin/adm_stud.php?message=1");
        } else {
            // Error occurred during deletion
            echo "Error deleting student record: " . $conn->error;
        }
    }
    
} else {
    // ID parameter not provided
    header("Location: ../admin/adm_stud.php?message=3");
}
