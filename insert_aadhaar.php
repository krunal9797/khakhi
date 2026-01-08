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
    $aadhaar_details = $_POST['aadhaar_details'] ?? [];

    if (empty($bank_ids) || empty($aadhaar_details)) {
        die("Bank or Aadhaar data missing");
    }

    $aadhaar_data = [];

    for ($i = 0; $i < count($bank_ids); $i++) {

        $bank_id = (int) $bank_ids[$i];
        $pan = strtoupper(trim($aadhaar_details[$i]));

        // Fetch bank name only once per bank
        if (!isset($aadhaar_data[$bank_id])) {

            $bankRes = mysqli_query($con, "SELECT b_name FROM bank WHERE id = $bank_id");
            $bankRow = mysqli_fetch_assoc($bankRes);

            $aadhaar_data[$bank_id] = [
                'bank_id' => $bank_id,
                'bank_name' => $bankRow['b_name'] ?? '',
                'aadhaar_details' => []
            ];
        }

        // Prevent duplicate PANs
        if (!in_array($pan, $aadhaar_data[$bank_id]['aadhaar_details'])) {
            $aadhaar_data[$bank_id]['aadhaar_details'][] = $pan;
        }
    }

    // Re-index array for clean JSON
    $aadhaar_data = array_values($aadhaar_data);

    $jsonData = mysqli_real_escape_string($con, json_encode($aadhaar_data));
    $created_by = $user['id'];
    $created_at = date('Y-m-d H:i:s');
    $type = 'Aadhaar';
    $status = 'Pending';

    $insertQuery = "
        INSERT INTO aadhaarcard
        (police_id, type, created_by, created_at, status, aadhaarcard_data)
        VALUES
        ('$pid','$type','$created_by','$created_at','$status','$jsonData')
    ";

    if (mysqli_query($con, $insertQuery)) {
        echo "<script>alert('Aadhaar data added successfully');window.location.href='aadhaarcard.php';</script>";
    } else {
        echo "DB Error: " . mysqli_error($con);
    }
}
?>