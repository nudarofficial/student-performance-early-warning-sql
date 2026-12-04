<?php
// import.php - reads an uploaded XML file and inserts the students into MySQL
include "db.php";

if (!isset($_FILES["xml_file"]) || $_FILES["xml_file"]["error"] !== UPLOAD_ERR_OK) {
    die("Please choose a valid XML file.");
}

$xml = simplexml_load_file($_FILES["xml_file"]["tmp_name"]);
if ($xml === false) {
    die("The XML file is not well-formed.");
}

$sql = "INSERT INTO students (student_id, first_name, last_name, email, major, study_year)
        VALUES (?, ?, ?, ?, ?, ?)";
$stmt = $conn->prepare($sql);
$count = 0;

$conn->begin_transaction();
try {
    foreach ($xml->student as $student) {
        $id         = (int) $student["id"];
        $first_name = trim((string) $student->first_name);
        $last_name  = trim((string) $student->last_name);
        $email      = trim((string) $student->email);
        $major      = trim((string) $student->major);
        $study_year = (int) $student->study_year;

        if ($id == 0 || $first_name == "" || $email == "") {
            throw new Exception("Missing student information.");
        }

        $stmt->bind_param("issssi", $id, $first_name, $last_name, $email, $major, $study_year);
        $stmt->execute();
        $count++;
    }
    $conn->commit();
    echo "$count student records imported successfully!";
    echo "<br><a href='index.php'>Back to Home</a>";
} catch (Throwable $e) {
    $conn->rollback();
    die("Import failed: " . htmlspecialchars($e->getMessage()));
}
?>
