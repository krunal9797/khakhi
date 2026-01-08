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
                <h1>NPCI</h1>
            </div>
            <ul class="app-breadcrumb breadcrumb side">
                <li class="breadcrumb-item"><i class="bi bi-house-door fs-6"></i></li>
                <li class="breadcrumb-item">Bank</li>
                <li class="breadcrumb-item active"><a href="add_npci.php">NPCI</a></li>
            </ul>
        </div>


        <div class="row">
            <form method="POST" action="insert_npci.php" enctype="multipart/form-data">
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
                                        <div class="col-md-6 mb-3">
                                            <label class="form-label">UPI ID</label>
                                            <input class="form-control" type="text" id="upi_id"
                                                placeholder="Enter UPI ID">

                                        </div>

                                        <div class="col-md-6 mb-3">
                                            <label class="form-label">Select QR</label>
                                            <input type="file" class="form-control" id="qr_input" accept="image/*">
                                        </div>


                                    </div>

                                    <input type="hidden" name="upi_json" id="upi_json">
                                    <button type="button" class="btn btn-primary btn-sm" onclick="addUPI()">Add
                                        Data</button>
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
                        <h5 class="mt-3">Added UPI ID:</h5>
                        <table class="table table-bordered" id="bank-table">
                            <thead>
                                <tr>
                                    <th>UPI ID</th>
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
        let upiList = [];

        // Add UPI
        function addUPI() {
            const upiInput = document.getElementById("upi_id");
            const upi = upiInput.value.trim();

            if (upi === "") {
                alert("Please enter UPI ID");
                return;
            }

            // Prevent duplicate
            if (upiList.includes(upi)) {
                alert("UPI ID already added");
                return;
            }

            upiList.push(upi);
            upiInput.value = "";

            updateTable();
            updateJSON();
        }

        // Update table view
        function updateTable() {
            const tbody = document.querySelector("#bank-table tbody");
            tbody.innerHTML = "";

            upiList.forEach((upi, index) => {
                const row = `
            <tr>
                <td>${upi}</td>
                <td>
                    <button type="button" class="btn btn-danger btn-sm" onclick="deleteUPI(${index})">
                        Delete
                    </button>
                </td>
            </tr>
        `;
                tbody.innerHTML += row;
            });
        }

        // Delete UPI
        function deleteUPI(index) {
            if (confirm("Are you sure you want to delete this UPI ID?")) {
                upiList.splice(index, 1);
                updateTable();
                updateJSON();
            }
        }

        // Update hidden JSON field
        function updateJSON() {
            document.getElementById("upi_json").value = JSON.stringify(upiList);
        }
    </script>

    <script>
        // Handle QR file selection
        document.getElementById('qr_input').addEventListener('change', function (e) {
            const fileInput = e.target; // save reference to input
            const file = fileInput.files[0];
            if (!file) return;

            const reader = new FileReader();
            reader.onload = function () {
                const img = new Image();
                img.onload = function () {
                    // Draw QR image to canvas
                    const canvas = document.createElement('canvas');
                    const ctx = canvas.getContext('2d');
                    canvas.width = img.width;
                    canvas.height = img.height;
                    ctx.drawImage(img, 0, 0);

                    // Get image data
                    const imageData = ctx.getImageData(0, 0, canvas.width, canvas.height);
                    const code = jsQR(imageData.data, canvas.width, canvas.height);

                    if (code) {
                        const upiURL = code.data;
                        const upiID = extractUPI(upiURL);

                        if (upiID) {
                            if (!upiList.includes(upiID)) {
                                upiList.push(upiID);
                                updateTable();
                                updateJSON();
                                alert("UPI ID added: " + upiID);
                            } else {
                                alert("UPI ID already exists!");
                            }
                        } else {
                            alert("No UPI ID found in QR code");
                        }
                    } else {
                        alert("Invalid or unreadable QR code");
                    }

                    // ✅ Clear file input so user can select the same file again if needed
                    fileInput.value = "";
                };
                img.src = reader.result;
            };
            reader.readAsDataURL(file);
        });

        // Extract UPI ID from UPI URL
        function extractUPI(upiURL) {
            try {
                const urlParams = new URLSearchParams(upiURL.split('?')[1]);
                return urlParams.get('pa'); // 'pa' is UPI ID
            } catch (e) {
                return null;
            }
        }
    </script>




</body>

</html>