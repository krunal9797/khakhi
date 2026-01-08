<?php
header('Content-Type: text/html; charset=UTF-8');
?>

<?php
include "config.php";

$currentDate = "__/" . date("m/Y");
//$blankDate = "__/" . date("m/Y");

$kycid = $_POST['kycid'] ?? '';
$print = $_POST['print'] ?? '';
$acknowledgement_no = "";
$type = "";
$complainantName = "";
$policestationId = "";


if (!empty($kycid)) {

    $kycid = mysqli_real_escape_string($con, $kycid);

    // Fetch KYC data
    $kycQuery = "SELECT id, c_id, police_id, subject_id, notice_id, created_by, created_at 
                 FROM kyc 
                 WHERE id = $kycid";
    $kycResult = mysqli_query($con, $kycQuery);

    if ($kycRow = mysqli_fetch_assoc($kycResult)) {
        $c_id = $kycRow['c_id'];
        $policeId = $kycRow['police_id'];
        $subjectId = $kycRow['subject_id'];
        $noticeId = $kycRow['notice_id'];

        // Fetch cyber_police data using c_id
        $cpQuery = "SELECT * FROM cyber_police WHERE id = '$c_id'";
        $cpResult = mysqli_query($con, $cpQuery);

        if ($cpRow = mysqli_fetch_assoc($cpResult)) {
            $type = $cpRow['atf'];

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

            $acknowledgement_no = $cpRow['acknowlegement'];
            $complainantName = $cpRow['complain_name'];
            $policestationId = $cpRow['pid'];
            $mobile = $cpRow['mobile'];
            $incident_date_time = $cpRow['incident_date_time'];
            $total_fraud_amount = $cpRow['total_fraud_amount'];
            $total_lien_amount = $cpRow['total_lien_amount'];
            $atf = $cpRow['atf'];
            $status = $cpRow['status'];
            $time_stamp = $cpRow['time_stamp'];
            $IPC = $cpRow['ipc'];
        } else {
            echo "No cyber_police record found for this KYC.";
            exit;
        }
    } else {
        echo "KYC record not found.";
        exit;
    }

    $getNotice = "SELECT `id`, `n_name`, `time_stamp` FROM `notice` WHERE `id` = '$noticeId' LIMIT 1";

    $resultNotice = $con->query($getNotice);

    if ($resultNotice && $resultNotice->num_rows > 0) {
        $row = $resultNotice->fetch_assoc();

        // Example: To access station name
        $noticeName = $row['n_name'];

    }
    $getSubject = "SELECT `id`, `s_name`, `time_stamp` FROM `subject` WHERE `id` = '$subjectId'  LIMIT 1";

    $resultSubject = $con->query($getSubject);

    if ($resultSubject && $resultSubject->num_rows > 0) {
        $row = $resultSubject->fetch_assoc();

        // Example: To access station name
        $subjectName = $row['s_name'];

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
                                 WHERE `id` = '$policeId' 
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


    $sql = "SELECT `id`, `kyc_id`, `bank_id`, `bank_name`, `account_number`, `ifsc_code`, `account_holder`, `transaction_id` 
            FROM `bank_accounts` 
            WHERE `kyc_id` = '$kycid'";

    $result = $con->query($sql);

    if ($result && $result->num_rows > 0) {
        while ($row = $result->fetch_assoc()) {
            ?>

            <!DOCTYPE html>
            <html>

            <head>
                <meta charset="utf-8">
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
                                <h2><?php echo $policeStationName ?></h2>
                                <p><?php echo htmlspecialchars($pAddress); ?></p>
                                <p>Tel. no. <?php echo $pLandLine ?></p>
                                <p class="email">E-mail ID: <?php echo $pEmail; ?></p>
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
                                Date-<?php echo $currentDate; ?>
                            </b>
                        </div>
                    </div>

                    <!-- Recipient Info -->
                    <div class="to-box">
                        <b>
                            To,<br>
                            Nodal officer/The Manager<br>
                            <?php echo htmlspecialchars($row['bank_name']); ?>
                        </b>
                    </div>

                    <div class="subject">
                        Subject: <?php echo $subjectName; ?>
                    </div>


                    <div class="letter-body">
                        <b>
                            <p>Dear Sir/Madam,</p>
                        </b>
                        <p>
                            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;

                            I, <b><?php echo $policeName; ?></b>, <b><?php echo $policeDesignation; ?></b>,
                            <b><?php echo $policeStationName; ?></b>, am
                            currently
                            investigating
                            a case
                            related to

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
                                you to provide detailed information on the account(s) involved in these fraudulent transactions.

                            </p>
                        <?php } else { ?>
                            <p> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;

                                As per our investigation, I formally request you to provide detailed information regarding the
                                account(s) involved in the fraudulent transactions related to this case. </p>
                        <?php } ?>

                        </p>
                    </div>

                    <div class="account-table">
                        <table class="w3-table-all w3-bordered">
                            <thead>
                                <tr>
                                    <th>Account Number</th>
                                    <th>IFSC Code</th>
                                    <th>Account Holder Name</th>
                                    <th>Transaction ID</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td><b><?php echo htmlspecialchars($row['account_number']) ?></b></td>
                                    <td><b><?php echo htmlspecialchars($row['ifsc_code']) ?></b></td>
                                    <td><b><?php echo htmlspecialchars($row['account_holder']) ?></b></td>
                                    <td><b><?php echo htmlspecialchars($row['transaction_id']) ?></b></td>

                                </tr>
                            </tbody>
                        </table>
                    </div>


                    <div class="instruction-block">
                        Hence, as powers given in<b> BNSS 2023, Section 94</b> you are instructed that:
                        <ol><b>
                                <li>Account Opening Form (AOF) and complete KYC details of the above-mentioned account.</li>
                                <li>Complete bank statement of the account from the date of opening till date.</li>
                                <li>Registered contact number and email ID of the account holder.</li>
                                <li>IP data records and device details related to transactions of the above-mentioned account.</li>
                            </b>
                        </ol>
                        <p>
                            So,You are hereby requested to provide the requested details at the earliest.
                            The information may kindly be shared through the official email at
                            <b><?php echo $pEmail; ?></b>.
                        </p>

                        <p><b>Thanking You.</b></p>
                    </div>

                    <div class="signature-container">
                        <div class="signature-block">
                            <b>
                                (<?php echo strtoupper($policeName); ?>)<br>
                                <?php echo strtoupper($policeDesignation); ?><br>
                                <?php echo strtoupper($policeStationName); ?><br>
                                <?php echo strtoupper($policeNumber); ?><br>
                                <!--
                    $p_address
                    $policeNumber
                    -->


                            </b>
                        </div>

                    </div>



                </div>

            </body>

            </html>

            <?php

            //     echo "Bank Name: " . htmlspecialchars($row['bank_name']) . "<br>";
            //     echo "Account Number: " . htmlspecialchars($row['account_number']) . "<br>";
            //     echo "IFSC Code: " . htmlspecialchars($row['ifsc_code']) . "<br>";
            //     echo "Account Holder: " . htmlspecialchars($row['account_holder']) . "<br>";
            //     echo "Transaction ID: " . htmlspecialchars($row['transaction_id']) . "<br><hr>";
        }
    } else {
        echo "No bank details found for KYC ID: " . htmlspecialchars($kycid);
    }
} else {
    echo "No KYC ID provided.";
}
?>