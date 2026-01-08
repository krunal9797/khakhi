<?php
session_start();
include "config.php";

if (!isset($_SESSION['user'])) {
    header("Location: index.php");
    exit();
}

$user = $_SESSION['user'];

if ($_SERVER['REQUEST_METHOD'] === 'POST') {

    // Required fields
    $cid = (int) $_POST['atf'];                 // cyber_police.id
    $pan_json = $_POST['pancard_json'] ?? '';

    if (empty($cid) || empty($pan_json)) {
        die("PAN data or Acknowledgement missing");
    }

    // Decode & validate JSON
    $pan_array = json_decode($pan_json, true);

    if (!is_array($pan_array) || count($pan_array) === 0) {
        die("Invalid PAN data");
    }

    // Server-side PAN validation
    $valid_pans = [];
    foreach ($pan_array as $pan) {
        $pan = strtoupper(trim($pan));
        if (preg_match('/^[A-Z]{5}[0-9]{4}[A-Z]$/', $pan)) {
            $valid_pans[] = $pan;
        }
    }

    if (count($valid_pans) === 0) {
        die("No valid PAN cards found");
    }

    // Prepare DB values
    $panservice_data = mysqli_real_escape_string(
        $con,
        json_encode($valid_pans, JSON_UNESCAPED_UNICODE)
    );

    $police_id = (int) $user['pid'];
    $created_by = (int) $user['id'];
    $created_at = date('Y-m-d H:i:s');
    $status = 'Pending';

    $subject_id = 0;
    $notice_id = 0;

    // INSERT QUERY
    $insertQuery = "
        INSERT INTO panservice
        (cid, police_id, subject_id, notice_id, created_by, created_at, status, panservice_data)
        VALUES
        ('$cid', '$police_id', '$subject_id', '$notice_id', '$created_by', '$created_at', '$status', '$panservice_data')
    ";

    if (mysqli_query($con, $insertQuery)) {
        echo "<script>
            alert('PAN SERVICE data added successfully');
            window.location.href='pancardservice.php';
        </script>";
    } else {
        echo "Database Error: " . mysqli_error($con);
    }
}
?>