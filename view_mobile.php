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
$noticeName = "NOTICE UNDER SECTION 94 OF B.N.S.S 2023";
$subjectName = "Request for Beneficiary Account Details Based on Mobile Number – Cyber Fraud Investigation";
$arrMobile = [];

if (!empty($kycid)) {

    $kycid = mysqli_real_escape_string($con, $kycid);

    // Fetch KYC data
    $kycQuery = "SELECT * FROM `mobile` WHERE id = $kycid";
    $kycResult = mysqli_query($con, $kycQuery);

    if ($kycResult && mysqli_num_rows($kycResult) > 0) {
        $row = mysqli_fetch_assoc($kycResult);
        $policestationId = $row['police_id']; // ✅ GOT IT
        $arrMobile = $row['mobile_data'];
        // ✅ Decode JSON
        $arrMobile = json_decode($row['mobile_data'], true);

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

    <?php if (!empty($arrMobile) && is_array($arrMobile)): ?>
        <?php foreach ($arrMobile as $bank): ?>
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
                            <?= htmlspecialchars($bank['bank_name']) ?>
                        </b>
                    </div>

                    <div class="subject">
                        Subject:
                        <?php echo $subjectName; ?>
                    </div>


                    <div class="letter-body">

                        <b>
                            <p>Dear Sir/Madam,</p>
                        </b>

                        <p>
                            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;

                            I, <b>
                                <?php echo $policeName; ?>
                            </b>, <b>
                                <?php echo $policeDesignation; ?>
                            </b>
                            , <b>
                                <?php echo $policeStationName; ?>
                            </b> am presently investigating a case of cyber financial fraud.
                            During the course of investigation,
                            beneficiary
                            account
                            details are required based on the available <b>Mobile Number</b>
                            The transaction particulars are as under:
                        </p>

                        <?php if (!empty($bank['mobileno_details']) && is_array($bank['mobileno_details'])): ?>
                            <div class="account-table" style="display:flex;justify-content:center;margin-top:20px;">
                                <table class="w3-table-all w3-bordered" style="width:auto;text-align:center;">
                                    <thead>
                                        <tr>
                                            <th colspan="7">Mobile Number</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <?php
                                        $chunkedMobile = array_chunk($bank['mobileno_details'], 7);
                                        foreach ($chunkedMobile as $rowMobile): ?>
                                            <tr>
                                                <?php foreach ($rowMobile as $mobile): ?>
                                                    <td><?= htmlspecialchars($mobile); ?></td>
                                                <?php endforeach; ?>
                                            </tr>
                                        <?php endforeach; ?>
                                    </tbody>
                                </table>
                            </div>
                        <?php else: ?>
                            <p>No Mobile Numbers found.</p>
                        <?php endif; ?>


                        <div class="instruction-block">
                            Hence, as powers given in<b> BNSS 2023, Section 94</b> you are instructed that:
                            <p>
                                In this regard, you are requested to kindly provide the following details, if available:
                            </p>
                            <ol>
                                <li>
                                    <b>Beneficiary Account Details:</b>
                                    Name of the bank and branch, account number, account holder’s name, IFSC code, and any linked
                                    mobile
                                    number or reference details.
                                </li>
                                <li>
                                    <b>KYC Details:</b>
                                    Copies of KYC documents submitted, including address proof, identity proof, and date of
                                    account
                                    opening.
                                </li>
                                <li>
                                    <b>Account Statement:</b>
                                    Complete account statement for the relevant period.
                                </li>
                            </ol>
                            <p>
                                The above information may kindly be shared through official email at <b>
                                    <?php echo $pEmail; ?>
                                </b>
                                or forwarded by post at the earliest, in the interest of the investigation.
                            </p>
                            <p>
                                Your prompt cooperation in this matter will be highly appreciated.
                            </p>
                            <p>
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

        <?php endforeach; ?>
    <?php endif;
} ?>