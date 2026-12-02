
<?php
session_start();

if (!isset($_SESSION['user_id'])) {
    header("Location: login.php");
    exit();
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>Student Management Dashboard</title>
</head>
<body>

    <h2>Welcome, <?php echo htmlspecialchars($_SESSION['username']); ?>!</h2>

    <h3>Student Management System</h3>

    <p>Select an operation:</p>

    <a href="form.php">Add Student</a><br><br>

    <a href="view.php">View Students</a><br><br>

    <a href="logout.php">Logout</a>

</body>
</html>
