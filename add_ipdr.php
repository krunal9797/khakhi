<?php
session_start();
include "config.php";

// Redirect if user is not logged in
if (!isset($_SESSION['user'])) {
    echo '<script>window.location.href = "index.php";</script>';
    exit();
}

$platform = 'IPDR';
// Get user details from session
$user = $_SESSION['user'];
$pid = $user['pid'];


//echo "Welcome " . htmlspecialchars($user['name'] ?? 'User') . "<br>";
//echo "Email: " . htmlspecialchars($user['email'] ?? '') . "<br>";
//echo "Phone: " . htmlspecialchars($user['phone'] ?? '') . "<br>";
$ATFQuery = "SELECT * FROM `cyber_police` WHERE `pid` = '$pid'";
$resultATF = mysqli_query($con, $ATFQuery);


// Fetch Notice Options
$noticeOptions = "";
$noticeQuery = "SELECT * FROM `notice` WHERE `n_name` = 'Request under section 95 of BNSS 2023'";
$noticeResult = mysqli_query($con, $noticeQuery);
if ($noticeResult && mysqli_num_rows($noticeResult) > 0) {
    while ($row = mysqli_fetch_assoc($noticeResult)) {
        $noticeOptions .= "<option value='" . htmlspecialchars($row['id']) . "'>" . htmlspecialchars($row['n_name']) . "</option>";
    }
}

// Fetch Subject Options
$subjectOptions = "";
$subjectQuery = 'SELECT `id`, `s_name` FROM `subject` WHERE `s_name` = \'Please provide the "IP User" Detail of the following IP Address\'';
//$subjectQuery = "SELECT `id`, `s_name` FROM `subject` WHERE `s_name`='Please provide the "IP User" Detail of the following IP Address'";
$subjectResult = mysqli_query($con, $subjectQuery);
if ($subjectResult && mysqli_num_rows($subjectResult) > 0) {
    while ($row = mysqli_fetch_assoc($subjectResult)) {
        $subjectOptions .= "<option value='" . htmlspecialchars($row['id']) . "'>" . htmlspecialchars($row['s_name']) . "</option>";
    }
}


$policeOptions = "";
$policeQuery = "SELECT `id`, `i_name` FROM `police` WHERE pid=$pid";
$policeResult = mysqli_query($con, $policeQuery);
if ($policeResult && mysqli_num_rows($policeResult) > 0) {
    while ($row = mysqli_fetch_assoc($policeResult)) {
        $policeOptions .= "<option value='" . htmlspecialchars($row['id']) . "'>" . htmlspecialchars($row['i_name']) . "</option>";
    }
}

?>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="icon" href="images/favicon.ico" sizes="32x32" type="image/x-icon">

    <title><?php echo strtoupper($platform); ?></title>

    <!-- Main CSS -->
    <link rel="stylesheet" type="text/css" href="css/main.css">

    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
</head>

<body class="app sidebar-mini">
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
                <h1><i class="bi bi-database"></i> <?php echo strtoupper($platform); ?></h1>
            </div>
            <ul class="app-breadcrumb breadcrumb">
                <li class="breadcrumb-item"><i class="bi bi-house-door fs-6"></i></li>
                <li class="breadcrumb-item"><a href="#"> <?php echo strtoupper($platform); ?></a></li>
            </ul>
        </div>


        <form method="POST" action="insert_ipdr.php" id="ipdrForm">

            <div class="row">

                <!-- Left Side - Form Inputs -->
                <div class="col-md-6">
                    <div class="tile">
                        <div class="tile-body">

                            <!-- Acknowledgement or FIR No. -->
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

                            <!-- Hidden Notice -->
                            <div class="mb-3 d-none">
                                <label class="form-label">Select Notice</label>
                                <select class="form-control" name="notice_id">
                                    <?= $noticeOptions ?>
                                </select>
                            </div>

                            <!-- Hidden Subject -->
                            <div class="mb-3 d-none">
                                <label class="form-label">Select Subject</label>
                                <select class="form-control" name="subject_id">
                                    <?= $subjectOptions ?>
                                </select>
                            </div>

                            <!-- Police Options -->
                            <div class="mb-3">
                                <label class="form-label">Select Police</label>
                                <select class="form-control" name="police_id" required>
                                    <?= $policeOptions ?>
                                </select>
                            </div>

                            <!-- IP Type and Address -->
                            <div class="mb-0 row">
                                <div class="col-3">
                                    <label class="form-label">Select Type Of IP</label>
                                    <select class="form-control" name="ip_type" id="ip_type" required>
                                        <option value="">-- Select Type --</option>
                                        <option value="IPv4">IPv4</option>
                                        <option value="IPv6">IPv6</option>
                                    </select>
                                </div>

                                <div class="col-9">
                                    <label class="form-label">IP Address</label>
                                    <input id="dataInput" class="form-control" type="text"
                                        placeholder="Enter IP Address" required>
                                </div>
                            </div>

                            <!-- Date and Time -->
                            <div class="mb-3 row">
                                <div class="col-6">
                                    <label class="form-label">Start Date</label>
                                    <input type="date" id="startDate" name="start_date" class="form-control" required>
                                </div>
                                <div class="col-6">
                                    <label class="form-label">Start Time (UTC)</label>
                                    <input type="time" id="startTime" name="start_time" class="form-control" step="1"
                                        required>
                                </div>
                            </div>

                            <div class="mb-3 row">
                                <div class="col-6">
                                    <label class="form-label">End Date</label>
                                    <input type="date" id="endDate" name="end_date" class="form-control" required>
                                </div>
                                <div class="col-6">
                                    <label class="form-label">End Time (UTC)</label>
                                    <input type="time" id="endTime" name="end_time" class="form-control" step="1"
                                        required>
                                </div>
                            </div>

                            <!-- Add IP Button -->
                            <center>
                                <div class="row col-4">
                                    <label class="form-label" style="visibility: hidden;">Add Button</label>
                                    <button class="btn btn-primary" type="button" onclick="addIPAddressData()">
                                        <i class="bi bi-check-circle-fill me-2"></i>Add
                                    </button>
                                </div>
                            </center>

                        </div>

                        <!-- Hidden Field to hold all IP data -->
                        <input type="hidden" name="data_ids" id="data_ids">

                        <!-- Submit Button -->
                        <div class="tile-footer">

                            <button class="btn btn-primary" type="submit" formnovalidate>
                                <i class="bi bi-check-circle-fill me-2"></i>Submit
                            </button>


                            <a class="btn btn-secondary" href="#">
                                <i class="bi bi-x-circle-fill me-2"></i>Cancel
                            </a>
                        </div>

                    </div>
                </div>

                <!-- Right Side - Table -->
                <div class="col-md-6">
                    <div class="tile">
                        <div class="tile-body">
                            <div class="table-responsive">
                                <table class="table table-hover table-bordered" id="sampleTable">
                                    <thead>
                                        <tr>
                                            <th>ID</th>
                                            <th>IP TYPE</th>
                                            <th>IP Address</th>
                                            <th>Start Date</th>
                                            <th>Start Time (UTC / IST)</th>
                                            <th>End Date</th>
                                            <th>End Time (UTC / IST)</th>
                                            <th>DELETE</th>
                                        </tr>
                                    </thead>
                                    <tbody id="socialTableBody"></tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>

            </div>
        </form>



        <!-- Bootstrap Modal -->
        <div class="modal fade" id="welcomeModal" tabindex="-1" aria-labelledby="welcomeModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="welcomeModalLabel">Instruction! સૂચના </h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        સ્ટાર્ટ ટાઇમ અને એન્ડ ટાઇમમાં જે પણ સમય તમે ઉપયોગ કરો — Instagram, Facebook અથવા અન્ય કોઇ લૉ
                        એન્ફોર્સમેન્ટમાંથી માગતી IP એડ્રેસમાં જે સમય મળશે — એ જ સમય અમારા સોફ્ટવેરમાં નોંધાશે. અમારા
                        સોફ્ટવેરમાં સેટ છે કે તે આપમેળે UTC ને રૂપાંતર કરીને IST માં ઉપયોગ કરશે.

                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-primary" data-bs-dismiss="modal">OK</button>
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
    <script type="text/javascript" src="https://cdn.jsdelivr.net/npm/echarts@5.4.3/dist/echarts.min.js"></script>
    <link href="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/css/select2.min.css" rel="stylesheet" />
    <script src="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"></script>
    <!-- Google analytics script-->

    <script>
        $(document).ready(function () {
            $('#atf_id').select2({
                placeholder: "-- Select Acknowledgement No / FIR No --",
                allowClear: true,
            });
        });
    </script>

    <script>
        $(document).ready(function () {
            $('.selectpicker').selectpicker();
        });
    </script>


    <script>
        let dataIds = [];
        let idCounter = 1;

        // Format date to YYYY-MM-DD
        function formatDate(dateInput) {
            const d = new Date(dateInput);
            const year = d.getFullYear();
            const month = String(d.getMonth() + 1).padStart(2, "0");
            const day = String(d.getDate()).padStart(2, "0");
            return `${year}-${month}-${day}`;
        }

        // Convert UTC to IST by adding 5:30
        function convertUTCtoIST(timeUTC) {
            let [hours, minutes, seconds] = timeUTC.split(':').map(Number);
            hours += 5;
            minutes += 30;

            if (minutes >= 60) {
                hours += Math.floor(minutes / 60);
                minutes = minutes % 60;
            }

            hours = hours % 24;
            seconds = seconds || 0;

            const pad = n => n.toString().padStart(2, '0');
            return `${pad(hours)}:${pad(minutes)}:${pad(seconds)}`;
        }

        function addIPAddressData() {
            const ipType = document.getElementById("ip_type").value;
            const ipAddress = document.getElementById("dataInput").value.trim();
            const startDate = document.getElementById("startDate").value;
            const startTime = document.getElementById("startTime").value;
            const endDate = document.getElementById("endDate").value;
            const endTime = document.getElementById("endTime").value;
            const hiddenField = document.getElementById("data_ids");

            // Validation
            if (!ipType) return alert("Please select IP Type.");
            if (!ipAddress) return alert("Please enter IP Address.");
            if (!startDate) return alert("Please select Start Date.");
            if (!startTime) return alert("Please select Start Time (UTC).");
            if (!endDate) return alert("Please select End Date.");
            if (!endTime) return alert("Please select End Time (UTC).");

            if (dataIds.length >= 8) {
                alert("You can add a maximum of 8 IP addresses.");
                return;
            }

            const startTimeIST = convertUTCtoIST(startTime);
            const endTimeIST = convertUTCtoIST(endTime);

            const entry = {
                id: idCounter,
                ip_type: ipType,
                ip_address: ipAddress,
                start_date: formatDate(startDate),
                start_time_utc: startTime,
                start_time_ist: startTimeIST,
                end_date: formatDate(endDate),
                end_time_utc: endTime,
                end_time_ist: endTimeIST
            };

            dataIds.push(entry);
            hiddenField.value = JSON.stringify(dataIds);

            const tableBody = document.getElementById("socialTableBody");
            const newRow = document.createElement("tr");
            newRow.innerHTML = `
        <td>${idCounter}</td>
        <td>${ipType}</td>
        <td>${ipAddress}</td>
        <td>${formatDate(startDate)}</td>
        <td>UTC: ${startTime}<br>IST: ${startTimeIST}</td>
        <td>${formatDate(endDate)}</td>
        <td>UTC: ${endTime}<br>IST: ${endTimeIST}</td>
        <td><button class="btn btn-danger btn-sm" onclick="deleteRow(this, ${idCounter})">Delete</button></td>
    `;
            tableBody.appendChild(newRow);

            idCounter++;

            // Clear inputs
            document.getElementById("dataInput").value = "";
            document.getElementById("startDate").value = "";
            document.getElementById("startTime").value = "";
            document.getElementById("endDate").value = "";
            document.getElementById("endTime").value = "";
            document.getElementById("ip_type").value = "";
        }

        function deleteRow(button, id) {
            button.closest("tr").remove();
            dataIds = dataIds.filter(item => item.id !== id);
            document.getElementById("data_ids").value = JSON.stringify(dataIds);
        }
    </script>


    <script>
        function updateLabel() {
            const selectedValue = document.querySelector('input[name="reference_type"]:checked').value;
            const label = document.getElementById("referenceLabel");
            const input = document.querySelector('input[name="reference_number"]');

            if (selectedValue === "0") {
                label.innerText = "Acknowledgement Number";
                input.placeholder = "Enter Acknowledgement Number";
            } else if (selectedValue === "1") {
                label.innerText = "FIR No.";
                input.placeholder = "Enter FIR No.";
            }
        }
    </script>


    <script>
        window.onload = function () {
            var welcomeModal = new bootstrap.Modal(document.getElementById('welcomeModal'));
            welcomeModal.show();
        };
    </script>


</body>

</html>