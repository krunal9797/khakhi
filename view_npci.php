<?php
header('Content-Type: text/html; charset=UTF-8');
?>

<?php
include "config.php";

$currentDate = "__/" . date("m/Y");
//$blankDate = "__/" . date("m/Y");

$kycid = $_POST['npci_id'] ?? '';
$print = $_POST['print'] ?? '';
$acknowledgement_no = "";
$type = "";
$complainantName = "";
$policestationId = "";
$noticeName = "NOTICE UNDER SECTION 94 OF B.N.S.S 2023";
$subjectName = "Request for UPI Account Details for Ongoing Investigation";
$upi_data = [];

if (!empty($kycid)) {

    // Query NPCI with police info
    $kycQuery = "SELECT n.id AS npci_id, n.*, c.* 
                 FROM npci n 
                 INNER JOIN cyber_police c ON n.cid = c.id 
                 WHERE n.id = '$kycid' AND (n.is_deleted IS NULL OR n.is_deleted = 0) 
                 ";

    $kycResult = mysqli_query($con, $kycQuery);

    if ($kycResult && mysqli_num_rows($kycResult) > 0) {
        $rowKYC = mysqli_fetch_assoc($kycResult);
        $policestationId = $rowKYC['police_id']; // ✅ Got police ID
        $upi_data = $rowKYC['upi_data'];
        $atf = $rowKYC['atf'];
        $type = $rowKYC['atf'];
        $acknowledgement_no = $rowKYC['acknowlegement'];
        $complainantName = $rowKYC['complain_name'];
        // Map ATF type to human-readable string
        switch ($type) {
            case '0':
                $typeLabel = "Acknowledgement";
                break;
            case '1':
                $typeLabel = "FIR";
                break;
            case '2':
                $typeLabel = "Ticket"; // if you have a third type
                break;
            default:
                $typeLabel = "Unknown";
                break;
        }
        // If UPI data is stored as a JSON-like string with brackets or quotes
        if (is_string($upi_data)) {
            // Remove brackets and quotes
            $cleanUPI = str_replace(['[', ']', '"'], '', $upi_data);

            // Split by space or comma
            $upi_data = preg_split('/[\s,]+/', $cleanUPI, -1, PREG_SPLIT_NO_EMPTY);
        } elseif (!is_array($upi_data)) {
            // Fallback if not array, not string
            $upi_data = [];
        }
    }


    $getPoliceStation = "SELECT `id`, `spid`, `p_name`, `p_address`, `p_landline`, `p_number`, `p_email`, `timestamp` 
                     FROM `policestation` 
                     WHERE `id` = '$policestationId' 
                     LIMIT 1";

    $resultPoliceStation = $con->query($getPoliceStation);

    if ($resultPoliceStation && $resultPoliceStation->num_rows > 0) {
        $row = $resultPoliceStation->fetch_assoc();

        // Example: To access station name
        $policeStationName = $row['p_name'];
        $pAddress = $row['p_address'];
        $pLandLine = $row['p_landline'];
        $pNumber = $row['p_number'];
        $pEmail = $row['p_email'];
    }

    $getPoliceInspector = "SELECT `id`, `pid`, `i_name`, `i_number`, `i_designation`, `i_sign` FROM `police` 
                                 WHERE `pid` = '$policestationId' 
                     LIMIT 1";

    $resultPoliceInspector = $con->query($getPoliceInspector);

    if ($resultPoliceInspector && $resultPoliceInspector->num_rows > 0) {
        $row = $resultPoliceInspector->fetch_assoc();

        // Example: To access station name
        $policeName = $row['i_name'];
        $policeNumber = $row['i_number'];
        $policeDesignation = $row['i_designation'];
        $sign = $row['i_sign'];

    }

    if ($print === 'true') {
        echo '<script>window.onload = function() { window.print(); }</script>';
    }
    ?>

    <?php if (!empty($upi_data) && is_array($upi_data)): ?>

        <!DOCTYPE html>
        <html>

        <head>
            <meta charset="UTF-8">
            <meta http-equiv="X-UA-Compatible" content="IE=edge">
            <meta name="viewport" content="width=device-width, initial-scale=1">
            <link rel="icon" href="images/favicon.ico" sizes="32x32" type="image/x-icon">
            <title>BANK-KYC</title>
            <link rel="stylesheet" href="https://www.w3schools.com/w3css/4/w3.css">
            <link rel="stylesheet" href="css/styles.css"> <!-- External CSS file -->

        </head>

        <body>

            <div class="a4-container">
                <!-- Header -->
                <div class="header-container">
                    <img src="images/gujarat.png" class="logo-left" alt="Police Logo">
                    <center>
                        <div class="header-text">
                            <h2>
                                <?php echo $policeStationName ?>
                            </h2>
                            <p>
                                <?php echo htmlspecialchars($pAddress); ?>
                            </p>
                            <p>Tel. no.
                                <?php echo $pLandLine ?>
                            </p>
                            <p class="email">E-mail ID:
                                <?php echo $pEmail; ?>
                            </p>
                        </div>
                    </center>
                    <img src="images/azadi.png" class="logo-right" alt="Azadi Ka Amrit Mahotsav">
                </div>

                <!-- Title -->
                <div class="section-title">
                    <?php echo strtoupper($noticeName); ?>
                </div>

                <!-- Outward block right aligned -->
                <div class="outward-details">
                    <div class="outward-box">
                        <b>
                            Outward number _________/2026,<br>
                            Date-
                            <?php echo $currentDate; ?>
                        </b>
                    </div>
                </div>

                <!-- Recipient Info -->
                <div class="to-box">
                    <b>
                        To,<br>
                        Nodal officer/The Manager<br>
                        National Payments Corporation of India (NPCI)
                    </b>
                </div>

                <div class="subject">
                    Subject:
                    <?php echo $subjectName; ?>
                </div>


                <div class="letter-body">

                    <b>
                        <p>Dear NPCI Support Team,</p>
                    </b>
                    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                    I, <b><?php echo $policeName; ?></b>, <b><?php echo $policeDesignation; ?></b>,
                    <b><?php echo $policeStationName; ?></b>, am currently investigating a case related to
                    <?php
                    $typeLabel = '';
                    if ($type == 0) {
                        $typeLabel = 'Acknowledgement No';
                    } elseif ($type == 1) {
                        $typeLabel = 'Ticket No';
                    } elseif ($type == 2) {
                        $typeLabel = 'FIR No';
                    }
                    ?>
                    <b><?php echo $typeLabel; ?>. <?php echo $acknowledgement_no; ?></b>, filed by the
                    complainant <b><?php echo $complainantName; ?></b>. The complaint involves a
                    <b>fraudulent financial scam</b>, where the accused are engaged in
                    <b>money
                        fraud, fake transactions, and deceptive financial activities.</b>
                    <?php if ($atf == 2 && !empty($IPC)) { ?>
                        <p>
                            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                            As per our investigation, the fraudsters have committed offenses
                            <b><?php echo htmlspecialchars($IPC); ?></b>,In connection with this case, I formally request
                            you to provide detailed information on the <b>UPI ID</b> involved in these fraudulent transactions.

                        </p>
                    <?php } else { ?>
                        <p> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;

                            As per our investigation, I formally request you to provide detailed information regarding the
                            <b>UPI ID</b> involved in the fraudulent transactions related to this case.
                        </p>
                    <?php } ?>


                    <?php if (!empty($upi_data) && is_array($upi_data)): ?>
                        <div class="account-table" style="display:flex;justify-content:center;margin-top:20px;">
                            <table class="w3-table-all w3-bordered" style="width:auto;text-align:center;">
                                <thead>
                                    <tr>
                                        <th colspan="7">UPI ID</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <?php
                                    $chunkedUPI = array_chunk($upi_data, 7);
                                    foreach ($chunkedUPI as $rowUPI): ?>
                                        <tr>
                                            <?php foreach ($rowUPI as $upi_id): ?>
                                                <td><?= $upi_id; ?></td>
                                            <?php endforeach; ?>
                                        </tr>
                                    <?php endforeach; ?>
                                </tbody>
                            </table>
                        </div>
                    <?php else: ?>
                        <p>No UPI IDs found.</p>
                    <?php endif; ?>



                    <div class="instruction-block">
                        Hence, as powers given in<b> BNSS 2023, Section 94</b> you are instructed that:
                        <ol><b>
                                <li>Account Opening Form (AOF) and complete KYC details of the above-mentioned account.</li>
                                <li>Complete bank statement of the account from the date of opening till date.</li>
                                <li>Registered contact number and email ID of the account holder.</li>
                                <li>IP data records and device details related to transactions of the above-mentioned account.
                                </li>
                            </b>
                        </ol>

                        <p>
                            So,You are hereby requested to provide the requested details at the earliest.
                            The information may kindly be shared through the official email at
                            <b><?php echo $pEmail; ?></b>.<br>
                            <b>Thanking You</b>
                        </p>
                    </div>

                    <div class="signature-container">
                        <div class="signature-block">
                            <b>
                                (
                                <?php echo strtoupper($policeName); ?>)<br>
                                <?php echo strtoupper($policeDesignation); ?><br>
                                <?php echo strtoupper($policeStationName); ?><br>
                                <?php echo strtoupper($policeNumber); ?><br>

                            </b>
                        </div>

                    </div>



                </div>

        </body>

        </html>


    <?php endif;
} ?>