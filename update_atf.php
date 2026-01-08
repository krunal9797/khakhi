<?php
include "config.php";

$id = $_POST['id'];

$sql = "UPDATE cyber_police SET
  atf='{$_POST['reference_type']}',
  acknowlegement='{$_POST['ack_no']}',
  complain_name='{$_POST['complainant_name']}',
  mobile='{$_POST['mobile']}',
  incident_date_time='{$_POST['incident_date_time']}',
  total_fraud_amount='{$_POST['total_fraud_amount']}',
  total_lien_amount='{$_POST['total_lien_amount']}',
  ipc='{$_POST['ipc']}'
WHERE id='$id'";

mysqli_query($con, $sql);

header("Location: atf.php");
exit;

?>