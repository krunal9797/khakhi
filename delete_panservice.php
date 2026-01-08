<?php
session_start();
include "config.php";

// Prevent extra whitespace
ob_start();

if (!isset($_SESSION['user'])) {
    echo "error";
    exit();
}

if (isset($_POST['id'])) {
    $id = intval($_POST['id']);
    $query = "UPDATE `panservice` SET `is_deleted`=1 WHERE `id`=$id";
    if (mysqli_query($con, query: $query)) {
        echo "success";
    } else {
        echo "error";
    }
} else {
    echo "error";
}

ob_end_flush();
?>