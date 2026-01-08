<?php
session_start();
include "config.php";

// Security check
if (!isset($_SESSION['user'])) {
    header("Location: index.php");
    exit();
}

// Get form data
$cid = $_POST['atf'];        // acknowledgement / FIR
$subject_id = 0;
$police_id = $_SESSION['user']['pid'];
$upi_json = $_POST['upi_json'];   // JSON from hidden field

$created_by = $_SESSION['user']['pid'];
$created_at = date('Y-m-d H:i:s');
$status = 'Pending';

// Validate UPI JSON
if (empty($upi_json)) {
    echo "<script>alert('Please add at least one UPI ID');history.back();</script>";
    exit();
}

// Escape JSON
$upi_json = mysqli_real_escape_string($con, $upi_json);

// Insert query
$sql = "INSERT INTO npci
        (cid, police_id, subject_id, created_by, created_at, status, upi_data)
        VALUES
        ('$cid', '$police_id', '$subject_id', '$created_by', '$created_at', '$status', '$upi_json')";

if (mysqli_query($con, $sql)) {
    echo "<script>
            alert('NPCI UPI Added Successfully');
            window.location.href='npci.php';
          </script>";
} else {
    echo "Database Error: " . mysqli_error($con);
}
?>