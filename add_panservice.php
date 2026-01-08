<?php
session_start();
include "config.php";

// Redirect if user is not logged in
if (!isset($_SESSION['user'])) {
    header("Location: index.php");
    exit();
}

// Get user details from session
$user = $_SESSION['user'];

//echo "Welcome " . htmlspecialchars($user['name'] ?? 'User') . "<br>";
//echo "Email: " . htmlspecialchars($user['email'] ?? '') . "<br>";
//echo "Phone: " . htmlspecialchars($user['phone'] ?? '') . "<br>";

// Fetch all users
$policestation_id = $user['pid'];

$policeStationQuery = "SELECT * FROM `policestation` WHERE id='{$user['pid']}'";
$resultPoliceStation = mysqli_query($con, $policeStationQuery);

$policeQuery = "SELECT * FROM `police` WHERE pid = '{$user['pid']}'";
$resultPolice = mysqli_query($con, $policeQuery);

//$policeQuery = "SELECT * FROM `police`";
//$resultPolice = mysqli_query($con, $policeQuery);

//$policeQuery = "SELECT * FROM `policestation` WHERE id='{$user['pid']}'";
//$resultPolice = mysqli_query($con, $policeQuery);

$ATFQuery = "SELECT * FROM `cyber_police` WHERE `pid` = '$policestation_id'";
$resultATF = mysqli_query($con, $ATFQuery);


$subjectQuery = "SELECT * FROM `subject` WHERE `s_name` = 'Request for KYC and Transaction Details of Fraudulent Account'";
$resultSubject = mysqli_query($con, $subjectQuery);

$noticeQuery = "SELECT * FROM `notice` WHERE `n_name` = 'NOTICE UNDER SECTION 94 OF B.N.S.S 2023'";
$resultNotice = mysqli_query($con, $noticeQuery);

$bankQuery = "SELECT * FROM `bank`";
$resultBank = mysqli_query($con, $bankQuery);


?>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="icon" href="images/favicon.ico" sizes="32x32" type="image/x-icon">
    <title>BANK-KYC</title>

    <!-- Main CSS -->
    <link rel="stylesheet" type="text/css" href="css/main.css">

    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
</head>

<body class="app sidebar-mini">
    <!-- Navbar-->

    <!-- Navbar-->
    <?php include "header.php" ?>
    <!-- Sidebar menu-->
    <div class="app-sidebar__overlay" data-toggle="sidebar"></div>
    <aside class="app-sidebar">

        <?php include "./common/name.php" ?>

        <?php include 'sidebar.php'; ?>


    </aside>


    <main class="app-content">
        <div class="app-title">
            <div>
                <h1>PAN SERVICE</h1>
            </div>
            <ul class="app-breadcrumb breadcrumb side">
                <li class="breadcrumb-item"><i class="bi bi-house-door fs-6"></i></li>
                <li class="breadcrumb-item">Bank</li>
                <li class="breadcrumb-item active"><a href="add_panservice.php">PAN SERVICE</a></li>
            </ul>
        </div>


        <div class="row">
            <form method="POST" action="insert_panservice.php" enctype="multipart/form-data">
                <div class="text-end mb-3">
                    <button type="submit" class="btn btn-success">Submit KYC</button>
                </div>

                <div class="row">
                    <div class="col-md-6">
                        <div class="tile">
                            <div class="tile-body">

                                <div class="mb-3">
                                    <label class="form-label">Select Acknowledgement / FIR No.</label>
                                    <select class="form-control" name="atf" id="atf_id" required>
                                        <option value="">-- Select Acknowledgement No / FIR No --</option>
                                        <?php
                                        while ($row = mysqli_fetch_assoc($resultATF)) {
                                            $displayText = htmlspecialchars($row['acknowlegement']) . ' - ' . htmlspecialchars($row['complain_name']);
                                            echo '<option value="' . $row['id'] . '">' . $displayText . '</option>';
                                        }
                                        ?>
                                    </select>
                                </div>

                            </div>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="tile">
                            <div class="tile-body">

                                <!-- BANK FIELDS -->
                                <div id="bank-form">

                                    <div class="row">
                                        <div class="col-md-12 mb-3">
                                            <label class="form-label">PAN Card Number</label>
                                            <input class="form-control text-uppercase" type="text" id="pancard"
                                                placeholder="Enter PAN Card (ABCDE1234F)" maxlength="10">
                                        </div>

                                        <div class="col-md-6 mb-3">
                                            <button type="button" class="btn btn-primary btn-sm" onclick="addPAN()">Add
                                                Data</button>
                                        </div>

                                    </div>

                                    <input type="hidden" name="pancard_json" id="pancard_json">


                                </div>
                            </div>
                        </div>
            </form>
        </div>

        <!-- Display added bank accounts -->
        <div class="row">
            <div class="col-md-12">
                <div class="tile">
                    <div class="tile-body">
                        <h5 class="mt-3">Added PAN Cards:</h5>
                        <table class="table table-bordered" id="bank-table">
                            <thead>
                                <tr>
                                    <th>PAN Card</th>
                                    <th>Action</th>
                                </tr>
                            </thead>
                            <tbody></tbody>
                        </table>


                    </div>
                </div>
            </div>
        </div>

    </main>

    <!-- Essential javascripts for application to work-->
    <script src="js/jquery-3.7.0.min.js"></script>
    <script src="js/bootstrap.min.js"></script>
    <script src="js/main.js"></script>
    <!-- Page specific javascripts-->
    <link rel="stylesheet" href="https://cdn.datatables.net/v/bs5/dt-1.13.4/datatables.min.css">
    <!-- Data table plugin-->
    <script type="text/javascript" src="js/plugins/jquery.dataTables.min.js"></script>
    <script type="text/javascript" src="js/plugins/dataTables.bootstrap.min.js"></script>
    <link href="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/css/select2.min.css" rel="stylesheet" />
    <script src="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/jsqr@1.4.0/dist/jsQR.js"></script>

    <script type="text/javascript">
        //$('#bank-table').DataTable();
    </script>
    <!-- Google analytics script-->

    <script>
        $(document).ready(function () {
            $('#bank_id').select2({
                placeholder: "-- Select Bank --",
                allowClear: true,
                width: '100%',
                // Dropdown height limit
                dropdownCssClass: "custom-dropdown"
            });
        });
    </script>
    <script>
        $(document).ready(function () {
            $('#atf_id').select2({
                placeholder: "-- Select Acknowledgement No / FIR No --",
                allowClear: true
            });
        });
    </script>

    <script>
        $(document).ready(function () {
            $('.selectpicker').selectpicker();
        });
    </script>

    <script>
        let panList = [];

        function addPAN() {
            const panInput = document.getElementById("pancard");
            let pan = panInput.value.trim().toUpperCase();

            // PAN validation regex
            const panRegex = /^[A-Z]{5}[0-9]{4}[A-Z]{1}$/;

            if (pan === "") {
                alert("Please enter PAN Card number");
                return;
            }

            if (!panRegex.test(pan)) {
                alert("Invalid PAN format. Example: ABCDE1234F");
                return;
            }

            // Prevent duplicate PAN
            if (panList.includes(pan)) {
                alert("PAN Card already added");
                return;
            }

            panList.push(pan);
            panInput.value = "";

            updateTable();
            updateJSON();
        }

        function updateTable() {
            const tbody = document.querySelector("#bank-table tbody");
            tbody.innerHTML = "";

            panList.forEach((pan, index) => {
                tbody.innerHTML += `
                <tr>
                    <td>${pan}</td>
                    <td>
                        <button type="button" class="btn btn-danger btn-sm"
                            onclick="deletePAN(${index})">
                            Delete
                        </button>
                    </td>
                </tr>
            `;
            });
        }

        function deletePAN(index) {
            if (confirm("Are you sure you want to delete this PAN Card?")) {
                panList.splice(index, 1);
                updateTable();
                updateJSON();
            }
        }

        function updateJSON() {
            document.getElementById("pancard_json").value = JSON.stringify(panList);
        }
    </script>


</body>

</html>