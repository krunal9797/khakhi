<?php
session_start();
include "config.php";

if (!isset($_SESSION['user'])) {
    echo '<script>window.location.href = "index.php";</script>';
    exit();
}

$user = $_SESSION['user'];
$pid = $user['pid'];

if ($_SERVER['REQUEST_METHOD'] === 'POST') {

    $bank_ids = $_POST['bank_id'] ?? [];
    $mobile_details = $_POST['mobile_details'] ?? [];

    if (empty($bank_ids) || empty($mobile_details)) {
        die("Bank or Mobile data missing");
    }

    $mobile_data = [];


    for ($i = 0; $i < count($bank_ids); $i++) {

        $bank_id = (int) $bank_ids[$i];

        // Remove non-digits
        $mobile = preg_replace('/\D/', '', $mobile_details[$i]);

        // Remove country code if present
        if (strlen($mobile) === 12 && str_starts_with($mobile, '91')) {
            $mobile = substr($mobile, 2);
        }

        // Validate Indian mobile number
        if (!preg_match('/^[6-9]\d{9}$/', $mobile)) {
            continue;
        }

        $mobile = '+91' . $mobile;

        // Fetch bank name once
        if (!isset($mobile_data[$bank_id])) {

            $bankRes = mysqli_query($con, "SELECT b_name FROM bank WHERE id = $bank_id");
            $bankRow = mysqli_fetch_assoc($bankRes);

            $mobile_data[$bank_id] = [
                'bank_id' => $bank_id,
                'bank_name' => $bankRow['b_name'] ?? '',
                'mobileno_details' => []
            ];
        }

        // Prevent duplicates
        if (!in_array($mobile, $mobile_data[$bank_id]['mobileno_details'])) {
            $mobile_data[$bank_id]['mobileno_details'][] = $mobile;
        }
    }


    if (empty($mobile_data)) {
        die("No valid mobile numbers found");
    }

    // Re-index array for clean JSON
    $mobile_data = array_values($mobile_data);

    $jsonData = mysqli_real_escape_string($con, json_encode($mobile_data));
    $created_by = $user['id'];
    $created_at = date('Y-m-d H:i:s');
    $type = 'Mobile';
    $status = 'Pending';

    $insertQuery = "
        INSERT INTO mobile
        (police_id, type, created_by, created_at, status, mobile_data)
        VALUES
        ('$pid','$type','$created_by','$created_at','$status','$jsonData')
    ";

    if (mysqli_query($con, $insertQuery)) {
        echo "<script>       alert('Mobile data added successfully');window.location.href='mobile.php';              </script>";
    } else {
        echo "DB Error: " . mysqli_error($con);
    }
}
?>