<?php
session_start();
include "config.php";

// Check if user is logged in
if (!isset($_SESSION['user'])) {
    echo "error";
    exit();
}

// Check if ID is provided
if (isset($_POST['id'])) {

    $id = intval($_POST['id']); // sanitize input

    // Soft delete query

    $query = "UPDATE `npci` SET `is_deleted`=1 WHERE `id`=$id;";
    if (mysqli_query($con, $query)) {
        echo "success";
    } else {
        echo "error";
    }

} else {
    echo "error";
}
?>