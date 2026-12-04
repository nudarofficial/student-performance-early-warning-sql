<?php
// index.php - displays the database records and the XML import/export options
include "db.php";

$students = $conn->query("SELECT * FROM students");
$records  = $conn->query("SELECT * FROM academic_records");
?>
<!DOCTYPE html>
<html>
<head>
    <title>Student Performance Early-Warning Database</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
<h1>Student Performance Early-Warning Database</h1>

<h2>Students</h2>
<table>
    <tr>
        <th>ID</th>
        <th>First Name</th>
        <th>Last Name</th>
        <th>Email</th>
        <th>Major</th>
        <th>Year</th>
    </tr>
    <?php while ($row = $students->fetch_assoc()) { ?>
    <tr>
        <td><?php echo htmlspecialchars($row['student_id']); ?></td>
        <td><?php echo htmlspecialchars($row['first_name']); ?></td>
        <td><?php echo htmlspecialchars($row['last_name']); ?></td>
        <td><?php echo htmlspecialchars($row['email']); ?></td>
        <td><?php echo htmlspecialchars($row['major']); ?></td>
        <td><?php echo htmlspecialchars($row['study_year']); ?></td>
    </tr>
    <?php } ?>
</table>

<h2>Academic Records</h2>
<table>
    <tr>
        <th>Record</th>
        <th>Student ID</th>
        <th>Course ID</th>
        <th>Attendance %</th>
        <th>Assignment</th>
        <th>Midterm</th>
        <th>Final Exam</th>
        <th>Status</th>
    </tr>
    <?php while ($row = $records->fetch_assoc()) { ?>
    <tr>
        <td><?php echo htmlspecialchars($row['record_id']); ?></td>
        <td><?php echo htmlspecialchars($row['student_id']); ?></td>
        <td><?php echo htmlspecialchars($row['course_id']); ?></td>
        <td><?php echo htmlspecialchars($row['attendance_rate']); ?></td>
        <td><?php echo htmlspecialchars($row['assignment_score']); ?></td>
        <td><?php echo htmlspecialchars($row['midterm_score']); ?></td>
        <td><?php echo htmlspecialchars($row['final_exam_score']); ?></td>
        <td><?php echo htmlspecialchars($row['performance_status'] ?? ""); ?></td>
    </tr>
    <?php } ?>
</table>

<h2>XML Data Management</h2>
<div class="box">
    <a href="export.php"><button type="button">Export Academic Records to XML</button></a>
</div>

<h2>Import Students from XML</h2>
<div class="box">
    <form action="import.php" method="post" enctype="multipart/form-data">
        <input type="file" name="xml_file" accept=".xml" required>
        <button type="submit">Import XML</button>
    </form>
</div>
</body>
</html>
