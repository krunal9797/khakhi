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
?>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Portal</title>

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
        
        <?php include "sidebar.php"?>

    </aside>
    <main class="app-content">
        <div class="app-title">
            <div>
                <h1><i class="bi bi-speedometer"></i> Portal</h1>
            </div>
            <ul class="app-breadcrumb breadcrumb">
                <li class="breadcrumb-item"><i class="bi bi-house-door fs-6"></i></li>
                <li class="breadcrumb-item"><a href="#">Portal</a></li>
            </ul>
        </div>
        <div class="row">
            <div class="col-md-6 col-lg-3">
                <div class="widget-small primary coloured-icon"><i class="icon bi bi-people fs-1"></i>
                    <div class="info">
                   <a href="https://cyberpolice.nic.in/" target="_blank" rel="noopener noreferrer" style="text-decoration:none; color:inherit;">
                   
                        <h4>NCRP</h4>
                        <h5>Cyber Crime</h5>
                   
                    </a>
                </div>
                    
                </div>
            </div>
            <div class="col-md-6 col-lg-3">
                <div class="widget-small info coloured-icon"><i class="icon bi bi-pin-map fs-1"></i>
                   <div class="info">
                   <a href="https://gujaratcybercrime.org/eaglebravo/index.php" target="_blank" rel="noopener noreferrer" style="text-decoration:none; color:inherit;">
                   
                        <h4>CYBER AASVAT</h4>
                        <h5>BOOLING</h5>
                   
                    </a>
                </div>
                </div>
            </div>
            <div class="col-md-6 col-lg-3">
                <div class="widget-small warning coloured-icon"><i class="icon bi bi-people fs-1"></i>
                     <div class="info">
                   <a href="https://www.teratujhkoarpan.org/" target="_blank" rel="noopener noreferrer" style="text-decoration:none; color:inherit;">
                   
                        <h4>TERA TUJHKO ARPAN</h4>
                        <h5>REFUND</h5>
                   
                    </a>
                </div>
                </div>
            </div>
            <div class="col-md-6 col-lg-3">
                 <div class="widget-small warning coloured-icon"><i class="icon bi bi-people fs-1"></i>
                     <div class="info">
                   <a href="https://www.ceir.gov.in/Home/index.jsp" target="_blank" rel="noopener noreferrer" style="text-decoration:none; color:inherit;">
                   
                        <h4>STOLEN DEVICE</h4>
                        <h5>CEIR</h5>
                   
                    </a>
                </div>
                </div>
            </div>
            
              <div class="col-md-6 col-lg-3">
                 <div class="widget-small warning coloured-icon"><i class="icon bi bi-people fs-1"></i>
                     <div class="info">
                   <a href="https://jcct-i4c.mha.gov.in/Login.aspx" target="_blank" rel="noopener noreferrer" style="text-decoration:none; color:inherit;">
                   
                        <h4>SAMANVAY</h4>
                        <h5>સમન્વય</h5>
                   
                    </a>
                </div>
                </div>
            </div>
        </div>

        <div class="row">
            <div class="col-md-6 col-lg-3">
               <div class="widget-small warning coloured-icon"><i class="icon bi bi-people fs-1"></i>
                     <div class="info">
                   <a href="https://lers.google.com/u/2/v2" target="_blank" rel="noopener noreferrer" style="text-decoration:none; color:inherit;">
                   
                        <h4>GOOGLE</h4>
                        <h5>LERS</h5>
                   
                    </a>
                </div>
                </div>
            </div>
            <div class="col-md-6 col-lg-3">
                 <div class="widget-small warning coloured-icon"><i class="icon bi bi-people fs-1"></i>
                     <div class="info">
                   <a href="https://www.whatsapp.com/records/login/" target="_blank" rel="noopener noreferrer" style="text-decoration:none; color:inherit;">
                   
                        <h4>WHATSAPP</h4>
                        <h5>LERS</h5>
                   
                    </a>
                </div>
                </div>
            </div>
            <div class="col-md-6 col-lg-3">
                
               <div class="widget-small warning coloured-icon"><i class="icon bi bi-people fs-1"></i>
                     <div class="info">
                   <a href="https://www.facebook.com/records/login/" target="_blank" rel="noopener noreferrer" style="text-decoration:none; color:inherit;">
                   
                        <h4>FACEBOOK</h4>
                        <h5>LERS</h5>
                   
                    </a>
                </div>
                </div>
            </div>
            <div class="col-md-6 col-lg-3">
                  <div class="widget-small warning coloured-icon"><i class="icon bi bi-people fs-1"></i>
                     <div class="info">
                   <a href="https://www.facebook.com/records/login/" target="_blank" rel="noopener noreferrer" style="text-decoration:none; color:inherit;">
                   
                        <h4>INSTAGRAM</h4>
                        <h5>LERS</h5>
                   
                    </a>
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
   
</body>

</html>