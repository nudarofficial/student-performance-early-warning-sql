<?php
// export.php - exports the academic records from MySQL into an XML file
include "db.php";

$sql = "SELECT * FROM academic_records";
$result = $conn->query($sql);

$xml = new DOMDocument("1.0", "UTF-8");
$xml->formatOutput = true;
$root = $xml->createElement("academic_records");
$xml->appendChild($root);

$fields = ["student_id", "course_id", "semester", "attendance_rate",
           "assignment_score", "midterm_score", "final_exam_score", "performance_status"];

while ($row = $result->fetch_assoc()) {
    $record = $xml->createElement("record");
    $record->setAttribute("id", $row["record_id"]);
    foreach ($fields as $field) {
        $element = $xml->createElement($field);
        $element->appendChild($xml->createTextNode($row[$field] ?? ""));
        $record->appendChild($element);
    }
    $root->appendChild($record);
}

header("Content-Type: application/xml; charset=UTF-8");
header("Content-Disposition: attachment; filename=academic_records.xml");
echo $xml->saveXML();
?>
