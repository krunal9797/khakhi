<?php
session_start();
include "config.php";

// Redirect if user is not logged in
if (!isset($_SESSION['user'])) {
    echo '<script>window.location.href = "index.php";</script>';
    exit();
}

// Get user details from session
$user = $_SESSION['user'];

//echo "Welcome " . htmlspecialchars($user['name'] ?? 'User') . "<br>";
//echo "Email: " . htmlspecialchars($user['email'] ?? '') . "<br>";
//echo "Phone: " . htmlspecialchars($user['phone'] ?? '') . "<br>";
$pid = $user['pid'];
// Fetch all users

$MobileQuery = "SELECT * FROM `mobile` WHERE police_id = $pid AND type='Mobile' AND (is_deleted IS NULL OR is_deleted = 0) ORDER BY `id` DESC";

//$PanQuery = "SELECT `id`, `police_id`, `subject_id`, `notice_id`, `type`, `created_by`, `created_at`, `status`, `pancard_data`,`is_deleted` FROM `pancard` WHERE police_id=$pid and type='Pancard'";

$resultMobile = mysqli_query($con, $MobileQuery);

$bankQuery = "SELECT * FROM `bank`";
$resultBank = mysqli_query($con, $bankQuery);


?>
<!DOCTYPE html>
<html lang="en">

<head>
    <title>BANK-KYC</title>
    <link rel="icon" href="images/favicon.ico" sizes="32x32" type="image/x-icon">
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="icon" href="images/favicon.ico" sizes="32x32" type="image/x-icon">

    <!-- Main CSS-->
    <link rel="stylesheet" type="text/css" href="css/main.css">
    <!-- Font-icon css-->
    <link rel="stylesheet" type="text/css"
        href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">

</head>

<body class="app sidebar-mini">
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
                <h1>Mobile</h1>
            </div>
            <ul class="app-breadcrumb breadcrumb side">
                <li class="breadcrumb-item"><i class="bi bi-house-door fs-6"></i></li>
                <li class="breadcrumb-item">Bank</li>
                <li class="breadcrumb-item active"><a href="mobile.php">Mobile</a></li>
            </ul>
        </div>

        <div class="tile-title-w-btn d-flex justify-content-end">

            <p class="mb-10">
                <button type="button" class="btn btn-primary icon-btn" data-bs-toggle="modal"
                    data-bs-target="#addModal">
                    <i class="bi bi-plus-square me-2"></i>Add
                </button>
            </p>

        </div>


        <div class="row">
            <div class="col-md-12">
                <div class="tile">
                    <div class="tile-body">
                        <div class="table-responsive">
                            <table class="table table-hover table-bordered" id="sampleTable">
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Bank Details</th>
                                        <th>Action</th>
                                        <th>View</th>
                                        <th>Status</th>
                                    </tr>
                                    <tr>
                                        <th>આઈ.ડી.</th>
                                        <th>બેંક વિગતો</th>
                                        <th>Action</th>
                                        <th>જુઓ</th>
                                        <th>સ્થિતિ</th>
                                    </tr>

                                </thead>
                                <tbody>
                                    <?php if (mysqli_num_rows($resultMobile) > 0): ?>
                                    <?php $sr = 1; ?>
                                    <?php while ($row = mysqli_fetch_assoc($resultMobile)): ?>

                                    <tr>
                                        <!-- SERIAL -->
                                        <td><?= $sr++; ?></td>

                                        <!-- BANK DETAILS (JSON) -->

                                        <td>
                                            <?php
$jsonData = $row['mobile_data'];

if (!empty($jsonData)) {
    $banks = json_decode($jsonData, true);

    if (json_last_error() === JSON_ERROR_NONE && is_array($banks)) {

        echo '<table class="table table-sm table-bordered mb-0">';
        echo '<thead>
                <tr>
                    <th>Bank Name</th>
                    <th>Mobile Number(s)</th>
                </tr>
              </thead>';
        echo '<tbody>';

        foreach ($banks as $bank) {

            echo '<tr>';
            echo '<td>' . htmlspecialchars($bank['bank_name'] ?? '-') . '</td>';
            echo '<td>';

            if (!empty($bank['mobileno_details']) && is_array($bank['mobileno_details'])) {
                foreach ($bank['mobileno_details'] as $i => $mobile) {
                    echo ($i + 1) . ').  ' . htmlspecialchars(formatMobile($mobile)) . '<br>';
                }
            } else {
                echo '-';
            }

            echo '</td>';
            echo '</tr>';
        }

        echo '</tbody></table>';

    } else {
        echo '<span class="text-danger">Invalid JSON</span>';
    }
} else {
    echo '<span class="text-muted">No Mobile Data</span>';
}
?>
                                        </td>



                                        <td>
                                            <button class="btn btn-sm btn-danger deletePanBtn"
                                                data-id="<?= $row['id']; ?>">
                                                Delete
                                            </button>
                                        </td>



                                        <!-- VIEW -->
                                        <td>
                                            <form action="view_mobile.php" method="POST" target="_blank">
                                                <input type="hidden" name="kycid" value="<?= $row['id']; ?>">
                                                <button class="btn btn-sm btn-info">View</button>
                                            </form>
                                        </td>

                                        <!-- STATUS -->
                                        <td>
                                            <form action="update_status.php" method="POST">
                                                <input type="hidden" name="id" value="<?= $row['id']; ?>">
                                                <select name="status" class="form-control"
                                                    onchange="this.form.submit()">
                                                    <option value="Pending"
                                                        <?= $row['status']=='Pending'?'selected':''; ?>>
                                                        Pending
                                                    </option>
                                                    <option value="KYC Done"
                                                        <?= $row['status']=='KYC Done'?'selected':''; ?>>
                                                        KYC Done
                                                    </option>
                                                </select>
                                            </form>
                                        </td>
                                    </tr>
                                    <?php endwhile; ?>
                                    <?php endif; ?>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!-- Add PAN Card Modal -->


        <div class="modal fade" id="addModal" tabindex="-1" aria-labelledby="addPanModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-lg modal-dialog-centered">
                <div class="modal-content">
                    <form id="addPanForm" method="POST" action="insert_mobile.php">
                        <div class="modal-header">
                            <h5 class="modal-title">Add Mobile Details</h5>
                            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                        </div>
                        <div class="modal-body">
                            <div id="bankContainer">

                                <div class="row mt-2">
                                    <div class="col-md-6">
                                        <select class="form-control bankSelect" name="bank_id[]" required>
                                            <option value="">Select Bank</option>
                                            <?php
                mysqli_data_seek($resultBank, 0);
                while ($row = mysqli_fetch_assoc($resultBank)) { ?>
                                            <option value="<?= $row['id']; ?>">
                                                <?= htmlspecialchars($row['b_name']); ?>
                                            </option>
                                            <?php } ?>
                                        </select>
                                    </div>
                                    <div class="col-md-6">
                                        <input type="text" name="mobile_details[]" class="form-control mobileInput"
                                            placeholder="+91XXXXXXXXXX" maxlength="13" required>
                                    </div>
                                </div>

                            </div>
                            <br>
                            <button type="button" id="addBankRow" class="btn btn-sm btn-secondary mb-2">Add Another
                                Bank</button>
                        </div>
                        <div class="modal-footer">
                            <button type="submit" class="btn btn-primary">Save Mobile</button>
                            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>




    </main>
    <!-- Essential javascripts for application to work-->


    <script src="js/jquery-3.7.0.min.js"></script>
    <script src="js/bootstrap.min.js"></script>
    <script src="js/main.js"></script>
    <!-- Page specific javascripts-->
    <link rel="stylesheet" href="https://cdn.datatables.net/v/bs5/dt-1.13.4/datatables.min.css" />

    <script src="https://cdn.datatables.net/1.13.4/js/dataTables.bootstrap5.min.js"></script>

    <link href="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/css/select2.min.css" rel="stylesheet" />
    <script src="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"></script>

    <!-- Data table plugin-->
    <script type="text/javascript" src="js/plugins/jquery.dataTables.min.js"></script>
    <script type="text/javascript" src="js/plugins/dataTables.bootstrap.min.js"></script>
    <script type="text/javascript">
    $("#sampleTable").DataTable();
    </script>

    <script>
    $(document).ready(function() {
        $('.bankSelect').select2({
            dropdownParent: $('#addModal'),
            placeholder: "Search Bank",
            allowClear: true,
            width: '100%'
        });
    });
    </script>

    <script>
    $(document).on('input', '.mobileInput', function() {
        let digits = this.value.replace(/\D/g, '');

        // Remove country code if typed again
        if (digits.startsWith('91')) {
            digits = digits.substring(2);
        }

        // Allow only 10 digits
        digits = digits.substring(0, 10);

        this.value = '+91' + digits;
    });
    </script>


    <script>
    $(document).on('blur', '.mobileInput', function() {

        let value = this.value.trim();

        // ✅ Do nothing if field is empty
        if (value === "") return;

        const mobileRegex = /^\+91[6-9]\d{9}$/;

        if (!mobileRegex.test(value)) {
            alert("Invalid Mobile Number\nFormat: +91XXXXXXXXXX");
            this.value = "";
        }
    });
    </script>



    <script>
    $(document).on("click", ".deletePanBtn", function() {
        if (!confirm("Are you sure you want to delete this PAN entry?")) return;

        let panId = $(this).data("id");
        let row = $(this).closest("tr");

        $.ajax({
            url: "delete_mobile.php",
            type: "POST",
            data: {
                id: panId
            },
            success: function(response) {
                response = response.trim(); // remove extra spaces/newlines
                if (response === "success") {
                    row.remove(); // remove row from table
                    location.reload();
                } else {
                    alert("Failed to delete. Response: " + response);
                }
            },
            error: function() {
                alert("Error! Could not contact server.");
            }
        });
    });
    </script>


    <script>
    $('#addBankRow').click(function() {


        let lastRow = $('#bankContainer .row').last();
        let bank = lastRow.find('.bankSelect').val();
        let mobile = lastRow.find('.mobileInput').val().trim();

        if (!bank || mobile === "") {
            alert("Please select Bank and enter Mobile Number.");
            return;
        }

        let row = `
    <div class="row mt-2">
        <div class="col-md-6">
            <select class="form-control bankSelect" name="bank_id[]" required>
                <option value="">Select Bank</option>
                <?php
                mysqli_data_seek($resultBank, 0);
                while ($row = mysqli_fetch_assoc($resultBank)) { ?>
                    <option value="<?= $row['id']; ?>">
                        <?= htmlspecialchars($row['b_name']); ?>
                    </option>
                <?php } ?>
            </select>
        </div>
        <div class="col-md-6">
         <input type="text"
       name="mobile_details[]"
       class="form-control mobileInput"
       placeholder="+91XXXXXXXXXX"
       maxlength="13"
       required>

        </div>
    </div>`;

        $('#bankContainer').append(row);

        $('.bankSelect').select2({
            dropdownParent: $('#addModal'),
            placeholder: "Search Bank",
            allowClear: true,
            width: '100%'
        });
    });
    </script>
    <script>
    $(document).on('click', '.removeBankRow', function() {

        let totalRows = $('#bankContainer .bank-row').length;

        if (totalRows === 1) {
            alert("At least one bank & PAN entry is required.");
            return;
        }

        $(this).closest('.bank-row').remove();
    });
    </script>




</body>

</html>

<?php

function formatMobile($mobile) {
    return preg_replace('/^\+91(\d{10})$/', '+91-$1', $mobile);
}

?>