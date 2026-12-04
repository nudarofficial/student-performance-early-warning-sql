<?php
// db.php - connects PHP to the MySQL database
$host = "localhost";
$username = "root";
$password = "";              // put your MySQL password here if you have one
$database = "student_performance_db";
$port = 3306;

$conn = new mysqli($host, $username, $password, $database, $port);

if ($conn->connect_error) {
    die("Connection Failed: " . $conn->connect_error);
}
$conn->set_charset("utf8mb4");
?>
