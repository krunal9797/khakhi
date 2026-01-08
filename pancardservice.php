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



$NPCIQuery = "
SELECT n.id AS pancard_id, n.*, c.*
FROM panservice n
INNER JOIN cyber_police c ON n.cid = c.id
WHERE n.police_id = $pid
AND (n.is_deleted IS NULL OR n.is_deleted = 0)
ORDER BY n.id DESC
";

//$PanQuery = "SELECT `id`, `police_id`, `subject_id`, `notice_id`, `type`, `created_by`, `created_at`, `status`, `pancard_data`,`is_deleted` FROM `pancard` WHERE police_id=$pid and type='Pancard'";

$resultNPCI = mysqli_query($con, $NPCIQuery);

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
                <h1>PAN SERVICE</h1>
            </div>
            <ul class="app-breadcrumb breadcrumb side">
                <li class="breadcrumb-item"><i class="bi bi-house-door fs-6"></i></li>
                <li class="breadcrumb-item">Bank</li>
                <li class="breadcrumb-item active"><a href="panservice.php">PAN SERVICE</a></li>
            </ul>
        </div>

        <div class="tile-title-w-btn d-flex justify-content-end">
            <p class="mb-10">
                <a href="export_kyc_pdf.php" class="btn btn-primary icon-btn" target="_blank">
                    <i class="bi bi-plus-square me-2"></i>Export to PDF
                </a>

            </p>
            <p class="mb-10"> &nbsp;&nbsp;</p>
            <p class="mb-10">
                <a href="export_kyc_excel.php" class="btn btn-primary icon-btn">
                    <i class="bi bi-plus-square me-2"></i>Export to EXCEL
                </a>
            </p>
            <p class="mb-10"> &nbsp;&nbsp;</p>

            <p class="mb-10">
                <a href="add_panservice.php" class="btn btn-primary icon-btn">
                    <i class="bi bi-plus-square me-2"></i>Add
                </a>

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
                                        <th>Acknowlegement</th>
                                        <th>Bank Details</th>
                                        <th>Action</th>
                                        <th>View</th>
                                        <th>Status</th>
                                    </tr>
                                    <tr>
                                        <th>આઈ.ડી.</th>
                                        <th>એકનોલેગમેંટ.</th>
                                        <th>બેંક વિગતો</th>
                                        <th>Action</th>
                                        <th>જુઓ</th>
                                        <th>સ્થિતિ</th>
                                    </tr>

                                </thead>
                                <tbody>
                                    <?php if (mysqli_num_rows($resultNPCI) > 0): ?>
                                    <?php $sr = 1; ?>
                                    <?php while ($row = mysqli_fetch_assoc($resultNPCI)): ?>

                                    <tr>
                                        <!-- SERIAL -->
                                        <td><?= $sr++; ?></td>
                                        <td>
                                            <?php
       										 if (!empty($row['acknowlegement'])) {
          											echo htmlspecialchars($row['acknowlegement']) . '<br>';
        											echo htmlspecialchars($row['complain_name']) . '<br>';
     											    echo htmlspecialchars($row['mobile']);
        										} else {
          												  echo '-';
     										   }
       										 ?>
                                        </td>
                                        <!-- BANK DETAILS (JSON) -->

                                        <td>
                                            <?php
$jsonData = $row['panservice_data'];

if (!empty($jsonData)) {

    $upiList = json_decode($jsonData, true);

    if (json_last_error() === JSON_ERROR_NONE && is_array($upiList)) {

        echo '<table class="table table-sm table-bordered mb-0">';
        echo '<thead>
                <tr>
                    <th>#</th>
                    <th>PAN CARD</th>
                </tr>
              </thead>';
        echo '<tbody>';

        foreach ($upiList as $index => $upi) {
            echo '<tr>';
            echo '<td>' . ($index + 1) . '</td>';
            echo '<td>' . htmlspecialchars($upi) . '</td>';
            echo '</tr>';
}

echo '</tbody></table>';

} else {
echo '<span class="text-danger">Invalid JSON</span>';
}

} else {
echo '<span class="text-muted">No PAN CARD Data</span>';
}
?>
                                        </td>



                                        <td>
                                            <button class="btn btn-sm btn-danger deletePanBtn"
                                                data-id="<?= htmlspecialchars($row['pancard_id']); ?>">
                                                Delete
                                            </button>

                                        </td>



                                        <!-- VIEW -->
                                        <td>
                                            <form action="view_pancardservice.php" method="POST" target="_blank">
                                                <input type="hidden" name="pancard_id"
                                                    value="<?= $row['pancard_id']; ?>">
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
            dropdownParent: $('#addPanModal'),
            placeholder: "Search Bank",
            allowClear: true,
            width: '100%'
        });
    });
    </script>

    <script>
    $(document).on('click', '.deletePanBtn', function() {


        var id = $(this).data('id');

        $.ajax({
            url: 'delete_panservice.php',
            type: 'POST',
            data: {
                id: id
            },
            success: function(response) {
                if (response.trim() === 'success') {
                    alert('Record deleted successfully');
                    location.reload(); // <-- reload the page
                } else {
                    alert('Delete failed');
                }
            },
            error: function() {
                alert('Server error');
            }
        });

    });
    </script>


</body>

</html>