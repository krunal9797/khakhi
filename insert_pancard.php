<?php
session_start();
include "config.php";

if (!isset($_SESSION['user'])) {
    echo '<script>window.location.href = "index.php";</script>';
    exit();
}

$user = $_SESSION['user'];
$pid = $user['pid'];

if ($_SERVER['REQUEST_METHOD'] == 'POST') {

    $bank_ids = $_POST['bank_id'] ?? [];
    $pan_details = $_POST['pan_details'] ?? [];

    if (empty($bank_ids) || empty($pan_details)) {
        die("Bank or PAN data missing");
    }

    $pancard_data = [];

    for ($i = 0; $i < count($bank_ids); $i++) {

        $bank_id = (int) $bank_ids[$i];
        $pan = strtoupper(trim($pan_details[$i]));

        // Fetch bank name only once per bank
        if (!isset($pancard_data[$bank_id])) {

            $bankRes = mysqli_query($con, "SELECT b_name FROM bank WHERE id = $bank_id");
            $bankRow = mysqli_fetch_assoc($bankRes);

            $pancard_data[$bank_id] = [
                'bank_id' => $bank_id,
                'bank_name' => $bankRow['b_name'] ?? '',
                'pan_details' => []
            ];
        }

        // Prevent duplicate PANs
        if (!in_array($pan, $pancard_data[$bank_id]['pan_details'])) {
            $pancard_data[$bank_id]['pan_details'][] = $pan;
        }
    }

    // Re-index array for clean JSON
    $pancard_data = array_values($pancard_data);

    $jsonData = mysqli_real_escape_string($con, json_encode($pancard_data));
    $created_by = $user['id'];
    $created_at = date('Y-m-d H:i:s');
    $type = 'Pancard';
    $status = 'Pending';

    $insertQuery = "
        INSERT INTO pancard
        (police_id, type, created_by, created_at, status, pancard_data)
        VALUES
        ('$pid','$type','$created_by','$created_at','$status','$jsonData')
    ";

    if (mysqli_query($con, $insertQuery)) {
        echo "<script>alert('PANCARD data added successfully');window.location.href='pancard.php';</script>";
    } else {
        echo "DB Error: " . mysqli_error($con);
    }
}
?>