<?php
session_start();

// Check if the user is logged in and has normal user privileges
if (!isset($_SESSION['user_type']) || $_SESSION['user_type'] !== 'user') {
    header('Location: index.php');
    exit();
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>User Dashboard</title>
</head>
<body>
    <h2>Welcome, User!</h2>
    <p>This is the user dashboard.</p>
    <a href="logout.php">Logout</a>
</body>
</html>