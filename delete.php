
<?php
session_start();

if (!isset($_SESSION['user_id'])) {
    header("Location: login.php");
    exit();
}

include "db_connect.php";

$message = "";

$student_id = $_GET['id'] ?? '';

if (isset($_POST['delete'])) {

    $student_id = $_POST['Student_ID'];

    $sql = "DELETE FROM student WHERE Student_ID = ?";
    $stmt = $conn->prepare($sql);
    $stmt->bind_param("i", $student_id);

    try {

    if ($stmt->execute()) {

        if ($stmt->affected_rows > 0) {
            header("Location: view.php");
            exit();
        } else {
            $message = "Student not found!";
        }

    }

} catch (mysqli_sql_exception $e) {

    $message = "Cannot delete this student because related records exist, such as attendance records.";

}

    $stmt->close();
}

$sql = "SELECT * FROM student WHERE Student_ID = ?";
$stmt = $conn->prepare($sql);
$stmt->bind_param("i", $student_id);
$stmt->execute();

$result = $stmt->get_result();

if ($result->num_rows == 0) {
    die("Student not found!");
}

$row = $result->fetch_assoc();
$stmt->close();
?>

<!DOCTYPE html>
<html>
<head>
    <title>Delete Student</title>
</head>
<body>

<h2>Delete Student Record</h2>

<p>
    Are you sure you want to delete this student?
</p>

<p>
    Student ID: <?php echo htmlspecialchars($row['Student_ID']); ?>
</p>

<p>
    Full Name: <?php echo htmlspecialchars($row['Full_name']); ?>
</p>

<form action="" method="POST">

    <input type="hidden" name="Student_ID"
    value="<?php echo htmlspecialchars($row['Student_ID']); ?>">

    <input type="submit" name="delete" value="Confirm Delete"
    onclick="return confirm('Are you sure you want to delete this student?')">

</form>

<br>

<a href="view.php">Cancel</a>

<p><?php echo htmlspecialchars($message); ?></p>

</body>
</html>
