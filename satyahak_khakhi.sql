-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 18, 2025 at 09:14 PM
-- Server version: 10.11.15-MariaDB
-- PHP Version: 8.4.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `satyahak_khakhi`
--

-- --------------------------------------------------------

--
-- Table structure for table `accountdetail`
--

CREATE TABLE `accountdetail` (
  `id` int(11) NOT NULL,
  `bid` int(11) NOT NULL,
  `ac_number` varchar(255) NOT NULL,
  `ifsc` varchar(255) NOT NULL,
  `transaction_id` varchar(255) NOT NULL,
  `date_time` varchar(255) NOT NULL,
  `time_stamp` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bank`
--

CREATE TABLE `bank` (
  `id` int(11) NOT NULL,
  `b_name` varchar(255) NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bank`
--

INSERT INTO `bank` (`id`, `b_name`, `timestamp`) VALUES
(1, 'State Bank of India', '2025-11-25 14:36:17'),
(2, 'ICICI Bank', '2025-11-25 14:36:17'),
(3, 'Punjab National Bank', '2025-11-25 14:36:17'),
(4, 'HDFC Bank', '2025-11-25 14:36:17'),
(5, 'Bank of Maharashtra', '2025-11-25 14:36:17'),
(6, 'Bank of Baroda', '2025-11-25 14:36:17'),
(7, 'Central Bank of India', '2025-11-25 14:36:17'),
(8, 'Axis Bank', '2025-11-25 14:36:17'),
(9, 'Indian Bank', '2025-11-25 14:36:17'),
(10, 'Airtel Payments Bank', '2025-11-25 14:36:17'),
(11, 'Fino Payments Bank', '2025-11-25 14:36:17'),
(12, 'UCO Bank', '2025-11-25 14:36:17'),
(13, 'Karnataka Bank Ltd', '2025-11-25 14:36:17'),
(14, 'IDBI Bank', '2025-11-25 14:36:17'),
(15, 'Punjab & Sind Bank', '2025-11-25 14:36:17'),
(16, 'Jammu and Kashmir Bank', '2025-11-25 14:36:17'),
(17, 'Indian Overseas Bank', '2025-11-25 14:36:17'),
(18, 'South Indian Bank', '2025-11-25 14:36:17'),
(19, 'Suryoday Bank', '2025-11-25 14:36:17'),
(20, 'Federal Bank', '2025-11-25 14:36:17'),
(21, 'Ujjivan Small Finance Bank Ltd', '2025-11-25 14:36:17'),
(22, 'Bandhan Bank', '2025-11-25 14:36:17'),
(23, 'Bank of India', '2025-11-25 14:36:17'),
(24, 'Kotak Mahindra Bank', '2025-11-25 14:36:17'),
(25, 'Canara Bank', '2025-11-25 14:36:17'),
(26, 'JAMMU and KASHMIR Grameen Bank', '2025-11-25 14:36:17'),
(27, 'Equitas Bank', '2025-11-25 14:36:17'),
(28, 'YES Bank', '2025-11-25 14:36:17'),
(29, 'Utkarsh Small Finance Bank Limited', '2025-11-26 09:30:23'),
(30, 'Jio Payments Bank Limited', '2025-11-26 09:30:50'),
(31, 'AU Small Finance Bank', '2025-11-26 11:20:40'),
(32, 'Sharad Sahakari Bank Ltd.', '2025-11-26 11:22:39'),
(33, 'Union Bank of India', '2025-11-26 11:26:40'),
(34, 'IDFC FIRST Bank', '2025-11-26 11:27:40'),
(35, 'Ratnakar Bank Limited', '2025-11-26 12:06:36'),
(36, 'Rajasthan Gramin Bank', '2025-11-26 12:10:23'),
(37, 'PhonePe', '2025-11-27 10:47:29'),
(38, 'RapiPay Fintech Pvt. Ltd', '2025-11-28 11:03:33'),
(39, 'Sarva Haryana Gramin Bank', '2025-12-01 11:36:46'),
(40, 'Abhyudaya Co-operative Bank', '2025-12-01 13:45:46'),
(41, 'Adarniya P. D. PatilSaheb Sahakari Bank Ltd', '2025-12-01 13:45:46'),
(42, 'Adarsh Co-operative Bank Ltd', '2025-12-01 13:45:46'),
(43, 'Adarsh Mahila Nagari Sahakari Bank Ltd Aurangabad', '2025-12-01 13:45:46'),
(44, 'Airpay', '2025-12-01 13:45:46'),
(45, 'Airtel Payments Bank', '2025-12-01 13:45:46'),
(46, 'Akhand Anand Co-op Bank Ltd', '2025-12-01 13:45:46'),
(47, 'Amazon India', '2025-12-01 13:45:46'),
(48, 'Amazon Pay', '2025-12-01 13:45:46'),
(49, 'Ambajogai Peoples Co-op Bank Ltd', '2025-12-01 13:45:46'),
(50, 'Ambarnath Jaihind Co-op Bank', '2025-12-01 13:45:46'),
(51, 'American Express', '2025-12-01 13:45:46'),
(52, 'Amreli Jilla Madhyastha Sahakari Bank Ltd', '2025-12-01 13:45:46'),
(53, 'Andaman & Nicobar State Cooperative Bank', '2025-12-01 13:45:46'),
(54, 'Andhra Pradesh Grameena Vikas Bank', '2025-12-01 13:45:46'),
(55, 'Andhra Pragathi Grameena Bank', '2025-12-01 13:45:46'),
(56, 'Apna Sahakari Bank Ltd', '2025-12-01 13:45:46'),
(57, 'Aryavart Bank', '2025-12-01 13:45:46'),
(58, 'Assam Gramin Vikash Bank', '2025-12-01 13:45:46'),
(59, 'Associate Co-operative Bank Ltd', '2025-12-01 13:45:46'),
(60, 'Atom', '2025-12-01 13:45:46'),
(61, 'AU Bank', '2025-12-01 13:45:46'),
(62, 'Axis Bank', '2025-12-01 13:45:46'),
(63, 'Bajaj Allianz General Insurance', '2025-12-01 13:45:46'),
(64, 'Bajaj Finance Ltd', '2025-12-01 13:45:46'),
(65, 'Balotra Urban Co-operative Bank Ltd', '2025-12-01 13:45:46'),
(66, 'Bandhan Bank', '2025-12-01 13:45:46'),
(67, 'Bank of America', '2025-12-01 13:45:46'),
(68, 'Bank of Baroda', '2025-12-01 13:45:46'),
(69, 'Bank of Baroda (Credit Card)', '2025-12-01 13:45:46'),
(70, 'Bank of India', '2025-12-01 13:45:46'),
(71, 'Bank of Maharashtra', '2025-12-01 13:45:46'),
(72, 'Barclays Bank PLC', '2025-12-01 13:45:46'),
(73, 'Baroda Gujarat Gramin Bank', '2025-12-01 13:45:46'),
(74, 'Baroda Rajasthan Kshetriya Gramin Bank', '2025-12-01 13:45:46'),
(75, 'Baroda U.P. Bank', '2025-12-01 13:45:46'),
(76, 'Bassein Catholic Co-op Bank Ltd', '2025-12-01 13:45:46'),
(77, 'Bhadadri Co-operative Urban Bank Ltd', '2025-12-01 13:45:46'),
(78, 'Bharat Co-operative Bank (Mumbai) Ltd', '2025-12-01 13:45:46'),
(79, 'Bharat Pe', '2025-12-01 13:45:46'),
(80, 'Bharat Petroleum Corporation Ltd', '2025-12-01 13:45:46'),
(81, 'Bhavnagar District Co-operative Bank Ltd', '2025-12-01 13:45:46'),
(82, 'Bhilwara Urban Cooperative Bank Ltd', '2025-12-01 13:45:46'),
(83, 'Bhopal Co-operative Central Bank Ltd', '2025-12-01 13:45:46'),
(84, 'BigBasket', '2025-12-01 13:45:46'),
(85, 'Billdesk', '2025-12-01 13:45:46'),
(86, 'Bombay Mercantile Co-operative Bank Ltd', '2025-12-01 13:45:46'),
(87, 'BuyUcoin', '2025-12-01 13:45:46'),
(88, 'Canara Bank', '2025-12-01 13:45:46'),
(89, 'Capital Small Finance Bank Ltd', '2025-12-01 13:45:46'),
(90, 'Cashfree', '2025-12-01 13:45:46'),
(91, 'Catholic Syrian Bank (CSB)', '2025-12-01 13:45:46'),
(92, 'Central Bank of India', '2025-12-01 13:45:46'),
(93, 'Chaitanya Godavari Grameena Bank', '2025-12-01 13:45:46'),
(94, 'Chhattisgarh Gramin Bank', '2025-12-01 13:45:46'),
(95, 'Citi Bank', '2025-12-01 13:45:46'),
(96, 'Citibank Corporate', '2025-12-01 13:45:46'),
(97, 'Citizens Co-operative Bank Ltd', '2025-12-01 13:45:46'),
(98, 'City Union Bank', '2025-12-01 13:45:46'),
(99, 'Coastal Local Area Bank', '2025-12-01 13:45:46'),
(100, 'CoinDCX', '2025-12-01 13:45:46'),
(101, 'CRED', '2025-12-01 13:45:46'),
(102, 'Croma', '2025-12-01 13:45:46'),
(103, 'Dakshin Bihar Gramin Bank', '2025-12-01 13:45:46'),
(104, 'DBS Bank', '2025-12-01 13:45:46'),
(105, 'DCB Bank', '2025-12-01 13:45:46'),
(106, 'Deogiri Nagari Sahakari Bank Ltd', '2025-12-01 13:45:46'),
(107, 'Deutsche Bank', '2025-12-01 13:45:46'),
(108, 'Dhanera Mercantile Co-op Bank Ltd', '2025-12-01 13:45:46'),
(109, 'Dhani Pay', '2025-12-01 13:45:46'),
(110, 'Dhanlaxmi Bank', '2025-12-01 13:45:46'),
(111, 'Dombivili Nagari Sahakari Bank', '2025-12-01 13:45:46'),
(112, 'Dreamplug Paytech Solutions Pvt Ltd', '2025-12-01 13:45:46'),
(113, 'EaseBuzz', '2025-12-01 13:45:46'),
(114, 'Epaynow', '2025-12-01 13:45:46'),
(115, 'Equitas Bank', '2025-12-01 13:45:46'),
(116, 'Eroute Technologies Pvt Ltd', '2025-12-01 13:45:46'),
(117, 'ESAF Small Finance Bank', '2025-12-01 13:45:46'),
(118, 'Fabindia', '2025-12-01 13:45:46'),
(119, 'Federal Bank', '2025-12-01 13:45:46'),
(120, 'Fincare Small Finance Bank', '2025-12-01 13:45:46'),
(121, 'Fino Payments Bank', '2025-12-01 13:45:46'),
(122, 'Flipkart', '2025-12-01 13:45:46'),
(123, 'Freecharge', '2025-12-01 13:45:46'),
(124, 'Garagepreneurs Internet Pvt Ltd', '2025-12-01 13:45:46'),
(125, 'Google Pay', '2025-12-01 13:45:46'),
(126, 'GP Parsik Sahakari Bank Ltd', '2025-12-01 13:45:46'),
(127, 'Grofers', '2025-12-01 13:45:46'),
(128, 'GS Mahanagar Coop Bank', '2025-12-01 13:45:46'),
(129, 'Gujarat Ambuja Co-op Bank Ltd', '2025-12-01 13:45:46'),
(130, 'Gujarat Mercantile Co-operative Bank Ltd', '2025-12-01 13:45:46'),
(131, 'HDFC Bank', '2025-12-01 13:45:46'),
(132, 'Himachal Pradesh Gramin Bank', '2025-12-01 13:45:46'),
(133, 'Himatnagar Nagrik Sahakari Bank Ltd', '2025-12-01 13:45:46'),
(134, 'HP Gramin Bank', '2025-12-01 13:45:46'),
(135, 'HSBC Bank', '2025-12-01 13:45:46'),
(136, 'ICICI Bank', '2025-12-01 13:45:46'),
(137, 'IDBI Bank', '2025-12-01 13:45:46'),
(138, 'IDFC First Bank', '2025-12-01 13:45:46'),
(139, 'India Post Payments Bank', '2025-12-01 13:45:46'),
(140, 'Indian Bank', '2025-12-01 13:45:46'),
(141, 'Indian Overseas Bank', '2025-12-01 13:45:46'),
(142, 'IndusInd Bank', '2025-12-01 13:45:46'),
(143, 'Infibeam Avenues Ltd (CCAvenue)', '2025-12-01 13:45:46'),
(144, 'J&K Grameen Bank', '2025-12-01 13:45:46'),
(145, 'Jammu and Kashmir Bank', '2025-12-01 13:45:46'),
(146, 'Jana Small Finance Bank', '2025-12-01 13:45:46'),
(147, 'Janaseva Sahakari Bank Ltd', '2025-12-01 13:45:46'),
(148, 'Janata Sahakari Bank Pune', '2025-12-01 13:45:46'),
(149, 'Jharkhand Rajya Gramin Bank', '2025-12-01 13:45:46'),
(150, 'Jio Payments Bank Ltd', '2025-12-01 13:45:46'),
(151, 'Jivan Commercial Co-operative Bank Ltd', '2025-12-01 13:45:46'),
(152, 'JPMorgan', '2025-12-01 13:45:46'),
(153, 'Kallappanna Awade Ichalkaranji Janata Sahakari Bank Ltd', '2025-12-01 13:45:46'),
(154, 'Kalyan Janata Sahakari Bank', '2025-12-01 13:45:46'),
(155, 'Kankaria Maninagar Nagrik Sahakari Bank Ltd', '2025-12-01 13:45:46'),
(156, 'Karnataka Bank Ltd', '2025-12-01 13:45:46'),
(157, 'Karnataka Gramin Bank', '2025-12-01 13:45:46'),
(158, 'Karur Vysya Bank', '2025-12-01 13:45:46'),
(159, 'Kerala Gramin Bank', '2025-12-01 13:45:46'),
(160, 'Kerala State Co-operative Bank', '2025-12-01 13:45:46'),
(161, 'Khata Book', '2025-12-01 13:45:46'),
(162, 'Kodinar Taluka Co-op Banking Union Ltd', '2025-12-01 13:45:46'),
(163, 'Kolhapur Urban Co-operative Bank', '2025-12-01 13:45:46'),
(164, 'Kotak Mahindra Bank', '2025-12-01 13:45:46'),
(165, 'Lenskart', '2025-12-01 13:45:46'),
(166, 'LIC', '2025-12-01 13:45:46'),
(167, 'LivQuik Technology Pvt Ltd', '2025-12-01 13:45:46'),
(168, 'Lyra Network Pvt Ltd', '2025-12-01 13:45:46'),
(169, 'M S Co-operative Bank Ltd', '2025-12-01 13:45:46'),
(170, 'Madhya Bihar Gramin Bank', '2025-12-01 13:45:46'),
(171, 'Madhyanchal Gramin Bank', '2025-12-01 13:45:46'),
(172, 'MagicBricks', '2025-12-01 13:45:46'),
(173, 'Maharashtra Gramin Bank', '2025-12-01 13:45:46'),
(174, 'Mahesh Sahakari Bank Ltd', '2025-12-01 13:45:46'),
(175, 'Malviya Urban Cooperative Bank Ltd', '2025-12-01 13:45:46'),
(176, 'Manappuram Finance Ltd', '2025-12-01 13:45:46'),
(177, 'Manipur Rural Bank', '2025-12-01 13:45:46'),
(178, 'Max Life Insurance', '2025-12-01 13:45:46'),
(179, 'Meghalaya Rural Bank', '2025-12-01 13:45:46'),
(180, 'Mizoram Rural Bank', '2025-12-01 13:45:46'),
(181, 'Mizoram Urban Co-operative Development Bank Ltd', '2025-12-01 13:45:46'),
(182, 'Mobikwik', '2025-12-01 13:45:46'),
(183, 'Model Co-operative Bank Ltd', '2025-12-01 13:45:46'),
(184, 'Mypurse', '2025-12-01 13:45:46'),
(185, 'Myntra', '2025-12-01 13:45:46'),
(186, 'Nainital Bank', '2025-12-01 13:45:46'),
(187, 'Navsarjan Industrial Co-operative Bank Ltd', '2025-12-01 13:45:46'),
(188, 'NKGSB Co-operative Bank Ltd', '2025-12-01 13:45:46'),
(189, 'Nobroker Technologies Pvt Ltd', '2025-12-01 13:45:46'),
(190, 'North East Small Finance Bank', '2025-12-01 13:45:46'),
(191, 'NSDL Payments Bank Ltd', '2025-12-01 13:45:46'),
(192, 'Nutan Nagarik Sahakari Bank Ltd', '2025-12-01 13:45:46'),
(193, 'Nykaa', '2025-12-01 13:45:46'),
(194, 'Open Financial Technology', '2025-12-01 13:45:46'),
(195, 'Pali Urban Co-operative Bank Ltd', '2025-12-01 13:45:46'),
(196, 'Paschim Banga Gramin Bank', '2025-12-01 13:45:46'),
(197, 'Patan Nagarik Sahakari Bank Ltd', '2025-12-01 13:45:46'),
(198, 'Paulpay', '2025-12-01 13:45:46'),
(199, 'Pay1', '2025-12-01 13:45:46'),
(200, 'Paytm', '2025-12-01 13:45:46'),
(201, 'Paytm Payments Bank', '2025-12-01 13:45:46'),
(202, 'PayU', '2025-12-01 13:45:46'),
(203, 'PhonePe', '2025-12-01 13:45:46'),
(204, 'Pine Labs', '2025-12-01 13:45:46'),
(205, 'Pitthoragarh Zila Sahakari Bank Ltd', '2025-12-01 13:45:46'),
(206, 'Pochampally Co-op Urban Bank Ltd', '2025-12-01 13:45:46'),
(207, 'Pragathi Krishna Gramin Bank', '2025-12-01 13:45:46'),
(208, 'Pragati Sahakari Bank Ltd', '2025-12-01 13:45:46'),
(209, 'Prathama UP Gramin Bank', '2025-12-01 13:45:46'),
(210, 'Prime Co-operative Bank Ltd', '2025-12-01 13:45:46'),
(211, 'Pune Peoples Co-op Bank', '2025-12-01 13:45:46'),
(212, 'Punjab & Sind Bank', '2025-12-01 13:45:46'),
(213, 'Punjab Gramin Bank', '2025-12-01 13:45:46'),
(214, 'Punjab National Bank', '2025-12-01 13:45:46'),
(215, 'Qwikcilver Solutions', '2025-12-01 13:45:46'),
(216, 'Rajadhani Co-op Urban Bank Ltd', '2025-12-01 13:45:46'),
(217, 'Rajarshi Shahu Sahakari Bank Ltd', '2025-12-01 13:45:46'),
(218, 'Rajasthan Marudhara Gramin Bank', '2025-12-01 13:45:46'),
(219, 'Rajkot Nagrik Sahakari Bank', '2025-12-01 13:45:46'),
(220, 'Rajkot Peoples Co-operative Bank Ltd', '2025-12-01 13:45:46'),
(221, 'RapiPay Fintech Pvt Ltd', '2025-12-01 13:45:46'),
(222, 'RBL Bank', '2025-12-01 13:45:46'),
(223, 'Razorpay', '2025-12-01 13:45:46'),
(224, 'Reliance Payment Solutions Ltd', '2025-12-01 13:45:46'),
(225, 'Sabarkantha District Co-operative Bank Ltd', '2025-12-01 13:45:46'),
(226, 'Samarth Sahakari Bank', '2025-12-01 13:45:46'),
(227, 'Saptagiri Grameena Bank', '2025-12-01 13:45:46'),
(228, 'Saraspur Nagarik Co-operative Bank Ltd', '2025-12-01 13:45:46'),
(229, 'Saraswat Co-operative Bank Ltd', '2025-12-01 13:45:46'),
(230, 'Saurashtra Gramin Bank', '2025-12-01 13:45:46'),
(231, 'Shivalik Small Finance Bank', '2025-12-01 13:45:46'),
(232, 'Shree Kadi Nagarik Sahakari Bank Ltd', '2025-12-01 13:45:46'),
(233, 'Shri Mahila Sewa Sahakari Bank Ltd', '2025-12-01 13:45:46'),
(234, 'Shri Rajkot District Co-operative Bank Ltd', '2025-12-01 13:45:46'),
(235, 'Snapdeal', '2025-12-01 13:45:46'),
(236, 'South Indian Bank', '2025-12-01 13:45:46'),
(237, 'Standard Chartered Bank', '2025-12-01 13:45:46'),
(238, 'State Bank of India', '2025-12-01 13:45:46'),
(239, 'State Bank of Mauritius', '2025-12-01 13:45:46'),
(240, 'Sterling Urban Co-op Bank Ltd', '2025-12-01 13:45:46'),
(241, 'Suco Souharda Sahakari Bank Ltd', '2025-12-01 13:45:46'),
(242, 'SMBC Bank', '2025-12-01 13:45:46'),
(243, 'Sundarlal Sawji Bank Ltd', '2025-12-01 13:45:46'),
(244, 'Surat National Co-op Bank Ltd', '2025-12-01 13:45:46'),
(245, 'Suryoday Bank', '2025-12-01 13:45:46'),
(246, 'Suvarnayug Sahakari Bank Ltd', '2025-12-01 13:45:46'),
(247, 'SVC Co-operative Bank Ltd', '2025-12-01 13:45:46'),
(248, 'Tamil Nadu Grama Bank', '2025-12-01 13:45:46'),
(249, 'Tamil Nadu State Apex Coop Bank', '2025-12-01 13:45:46'),
(250, 'Tamilnad Mercantile Bank Ltd', '2025-12-01 13:45:46'),
(251, 'Tata Payments Ltd', '2025-12-01 13:45:46'),
(252, 'Telangana Grameena Bank', '2025-12-01 13:45:46'),
(253, 'Textile Traders Co-operative Bank Ltd', '2025-12-01 13:45:46'),
(254, 'Thane Bharat Sahakari Bank Ltd', '2025-12-01 13:45:46'),
(255, 'The Adarsh Co-operative Urban Bank Ltd', '2025-12-01 13:45:46'),
(256, 'The Ahmedabad District Co-operative Bank Ltd', '2025-12-01 13:45:46'),
(257, 'The Ahmedabad Mercantile Co-operative Bank Ltd', '2025-12-01 13:45:46'),
(258, 'The Andhra Pradesh State Co-operative Bank Ltd', '2025-12-01 13:45:46'),
(259, 'The Banaskantha District Central Co-operative Bank Ltd', '2025-12-01 13:45:46'),
(260, 'The Baramati Sahakari Bank Ltd', '2025-12-01 13:45:46'),
(261, 'The Bardoli Nagrik Sahakari Bank Ltd', '2025-12-01 13:45:46'),
(262, 'The Bhuj Mercantile Co-operative Bank Ltd', '2025-12-01 13:45:46'),
(263, 'The Bundi Urban Co-operative Bank Ltd', '2025-12-01 13:45:46'),
(264, 'The Co-operative Bank of Mehsana Ltd', '2025-12-01 13:45:46'),
(265, 'The Co-operative Bank of Rajkot Ltd', '2025-12-01 13:45:46'),
(266, 'The Cosmos Co-op Bank Ltd', '2025-12-01 13:45:46'),
(267, 'The Dahod Urban Co-op Bank Ltd', '2025-12-01 13:45:46'),
(268, 'The Financial Co-operative Bank Ltd', '2025-12-01 13:45:46'),
(269, 'The Gandhinagar Urban Co-op Bank Ltd', '2025-12-01 13:45:46'),
(270, 'The Greater Bombay Co-operative Bank Ltd', '2025-12-01 13:45:46'),
(271, 'The Gujarat State Co-operative Bank', '2025-12-01 13:45:46'),
(272, 'The Himachal Pradesh State Co-operative Bank Ltd', '2025-12-01 13:45:46'),
(273, 'The Jalgaon Peoples Co-op Bank Ltd', '2025-12-01 13:45:46'),
(274, 'The Junagadh Jilla Sahakari Bank Ltd', '2025-12-01 13:45:46'),
(275, 'The Kaira District Central Co-operative Bank Ltd', '2025-12-01 13:45:46'),
(276, 'The Kalupur Commercial Co-op Bank Ltd', '2025-12-01 13:45:46'),
(277, 'The Kangra Central Co-operative Bank Ltd', '2025-12-01 13:45:46'),
(278, 'The Karnavati Co-op Bank Ltd', '2025-12-01 13:45:46'),
(279, 'The Mehsana District Central Co-op Bank Ltd', '2025-12-01 13:45:46'),
(280, 'The Mehsana Urban Co-op Bank Ltd', '2025-12-01 13:45:46'),
(281, 'The Municipal Co-op Bank Ltd', '2025-12-01 13:45:46'),
(282, 'The Nasik Merchants Co-operative Bank Ltd', '2025-12-01 13:45:46'),
(283, 'The Panchmahal District Co-op Bank Ltd', '2025-12-01 13:45:46'),
(284, 'The Sabarkantha District Central Co-operative Bank Ltd', '2025-12-01 13:45:46'),
(285, 'The Surat District Co-op Bank Ltd', '2025-12-01 13:45:46'),
(286, 'The Surat People’s Co-operative Bank Ltd', '2025-12-01 13:45:46'),
(287, 'The Sutex Co-operative Bank Ltd', '2025-12-01 13:45:46'),
(288, 'The Varachha Co-op Bank Ltd', '2025-12-01 13:45:46'),
(289, 'The Veraval Mercantile Co-op Bank Ltd', '2025-12-01 13:45:46'),
(290, 'The Vijay Co-operative Bank Ltd', '2025-12-01 13:45:46'),
(291, 'TJSB Sahakari Bank Ltd', '2025-12-01 13:45:46'),
(292, 'Transcorp International Ltd', '2025-12-01 13:45:46'),
(293, 'Transerv Pvt Ltd', '2025-12-01 13:45:46'),
(294, 'Tripura Gramin Bank', '2025-12-01 13:45:46'),
(295, 'UCO Bank', '2025-12-01 13:45:46'),
(296, 'Ujjivan Small Finance Bank', '2025-12-01 13:45:46'),
(297, 'Union Bank of India', '2025-12-01 13:45:46'),
(298, 'Union Co-operative Bank Ltd', '2025-12-01 13:45:46'),
(299, 'Unity Small Finance Bank', '2025-12-01 13:45:46'),
(300, 'Utkarsh Small Finance Bank', '2025-12-01 13:45:46'),
(301, 'UP Co-operative Bank Ltd', '2025-12-01 13:45:46'),
(302, 'Uttarakhand Gramin Bank', '2025-12-01 13:45:46'),
(303, 'Uttarkashi Zila Sahakari Bank Ltd', '2025-12-01 13:45:46'),
(304, 'Vallabh Vidyanagar Commercial Co-op Bank Ltd', '2025-12-01 13:45:46'),
(305, 'Valsad District Central Co-op Bank Ltd', '2025-12-01 13:45:46'),
(306, 'Vasai Vikas Sahakari Bank Ltd', '2025-12-01 13:45:46'),
(307, 'Vijay Commercial Co-operative Bank Ltd', '2025-12-01 13:45:46'),
(308, 'Yebhi', '2025-12-01 13:45:46'),
(309, 'Yepme', '2025-12-01 13:45:46'),
(310, 'Yes Bank', '2025-12-01 13:45:46'),
(311, 'Zebpay', '2025-12-01 13:45:46'),
(312, 'NPCI', '2025-12-08 06:23:09'),
(313, 'Amreli Jilla Madhyastha Sahakari Bank Ltd.', '2025-12-15 07:27:56');

-- --------------------------------------------------------

--
-- Table structure for table `bank_accounts`
--

CREATE TABLE `bank_accounts` (
  `id` int(11) NOT NULL,
  `kyc_id` varchar(11) DEFAULT NULL,
  `bank_id` varchar(11) DEFAULT NULL,
  `bank_name` varchar(255) DEFAULT NULL,
  `account_number` varchar(50) DEFAULT NULL,
  `ifsc_code` varchar(20) DEFAULT NULL,
  `account_holder` varchar(255) DEFAULT NULL,
  `transaction_id` varchar(100) DEFAULT NULL,
  `hold_amount` varchar(255) DEFAULT '0',
  `remarks` varchar(200) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bank_accounts`
--

INSERT INTO `bank_accounts` (`id`, `kyc_id`, `bank_id`, `bank_name`, `account_number`, `ifsc_code`, `account_holder`, `transaction_id`, `hold_amount`, `remarks`) VALUES
(1, '1', '9', 'Indian Bank', '030610357016', 'IPOS0000001', '', '526331242527', '0', ''),
(2, '2', '24', 'Kotak Mahindra Bank', '7750819623', 'KKBK0003707', '', '526394807801', '21000.00', ''),
(3, '2', '9', 'Indian Bank', '8097595188', 'idib000b008', '', '526405559717', '9000.00', ''),
(4, '2', '10', 'Airtel Payments Bank', '1102607609', 'AIRP0000001', '', '276761654061', '1000.00', ''),
(5, '2', '4', 'HDFC Bank', '50200097352571', 'HDFC0002946', '', '898617040403', '419.10', ''),
(6, '3', '9', 'Indian Bank', '159589452532', 'INDB0001682', '', '476855902612', '0', ''),
(7, '4', '1', 'State Bank of India', '00000044521856632', 'SBIN0031594', '', '79343301013', '2891.00', ''),
(8, '4', '1', 'State Bank of India', '00000044482259253', 'SBIN0006273', '', '169845787960', '2000.00', ''),
(9, '4', '1', 'State Bank of India', '00000043902915595', 'SBIN0006430', '', '2528501 97700', '5000.00', ''),
(10, '4', '1', 'State Bank of India', '00000044481141275', 'SBIN0001059', '', '692164689821', '4499.74', ''),
(11, '5', '30', 'Jio Payments Bank Limited', '003321731592829', 'jiop0000001', '', '532775233320', '0', ''),
(12, '5', '8', 'Axis Bank', '918020110872063', 'UTIB0000553', '', '144256144725', '0', ''),
(13, '6', '30', 'Jio Payments Bank Limited', '003321731592829', 'jiop0000001', '', '', '2250', ''),
(14, '7', '5', 'Bank of Maharashtra', '60552243222', 'mahb0000114', '', '531271715198', '1729.59', ''),
(15, '7', '31', 'AU Small Finance Bank', '2502248982354465', 'aubl0002489', '', '531277617622', '3450.00', ''),
(16, '7', '5', 'Bank of Maharashtra', '60536234681', 'MAHB0000114', '', '23769396', '23950.00', ''),
(17, '7', '1', 'State Bank of India', '35486482004', 'SBIN0010313', '', 'MAHBN72025110830581455', '2600.00', ''),
(18, '7', '32', 'Sharad Sahakari Bank Ltd.', '001002300030377', 'HDFC0CSHSBL', '', '531217750477', '12470.41', ''),
(19, '8', '34', 'IDFC FIRST Bank', '10201105864', 'IDFB0060562', '', 'N319250256835008', '2000', 'NO'),
(20, '8', '8', 'Axis Bank', '925020002896065', 'UTIB0003599', '', '531917894344', '504.10', 'NO'),
(21, '9', '1', 'State Bank of India', '20058929219', '-', '-', '004416903 134580573', '0', ''),
(22, '10', '1', 'State Bank of India', '11223344556', 'sbin0003893', 'ANILBHAI AJITBHAI GAMIT', '-', '0', ''),
(23, '11', '17', 'Indian Overseas Bank', '034901000026824', 'IOBA0000457', '', '530903158804', '9695', ''),
(24, '11', '4', 'HDFC Bank', '50100296716942', 'HDFC0001312', '', '881346603085', '1000', ''),
(25, '12', '6', 'Bank of Baroda', '02770100034077', 'BARB0SACHIN', '', 'YESAP53102009651', '580', ''),
(26, '12', '6', 'Bank of Baroda', '02900100035930', 'BARB0NADIAD', '', 'YESAP5  3103915  794', '15', ''),
(27, '13', '35', 'Ratnakar Bank Limited', '409002489019', 'RATN0000218', '', '531017787910', '5000', ''),
(28, '13', '1', 'State Bank of India', '00000035825305869', 'SBIN0009725', '', '531017509038', '537', ''),
(29, '13', '36', 'Rajasthan Gramin Bank', '00000083089343380', 'RMGB0000001', '', '391842710456', '1000', ''),
(30, '14', '8', 'Axis Bank', '925020035973722', 'UTIB0003661', '', 'SBINR12025110704972227', '2200', ''),
(31, '14', '12', 'UCO Bank', '06603211054801', 'UCBA0000660', '', '531118625296', '1066', ''),
(32, '14', '23', 'Bank of India', '665310610000060', 'BKID0006653', '', '764506449811', '2834', ''),
(33, '15', '24', 'Kotak Mahindra Bank', 'xxxxx0094', 'KKBK0000884', '', '567579557457', '0', 'NO'),
(34, '15', '28', 'YES Bank', '001425000000051', 'YESB0MCHUPI', '', '530978307273', '0', 'NO'),
(35, '15', '8', 'Axis Bank', '002261100000025', 'UTIB0AXLUPI', '', '984323748432', '0', 'NO'),
(36, '15', '6', 'Bank of Baroda', '02770100034077', 'BARB0SACHIN', '', 'YESAP53102009651', '0', 'NO'),
(37, '15', '6', 'Bank of Baroda', '02900100035930', 'BARB0NADIAD', '', 'YESAP53103915794', '0', 'NO'),
(38, '16', '2', 'ICICI Bank', '0103SL00IPAY', 'ICIC0DC0099', '', '530676614106', '0', 'NO'),
(39, '17', '37', 'PhonePe', '8724021452wallet@phonepe', '0', '-', 'CICAgMigniuOA', '0', 'NO'),
(40, '18', '4', 'HDFC Bank', '50200048914242', 'HDFC0001734', '-', '904469651494', '100', ''),
(41, '19', '38', 'RapiPay Fintech Pvt. Ltd', '7014303062', '-', '-', 'PPI10112025743101', '1302', ''),
(42, '19', '3', 'Punjab National Bank', 'XXXXXX4789', 'PUNB0606700', '-', '531411553138', '1715', ''),
(43, '20', '8', 'Axis Bank', '922010062805157', 'utib0004731', '-', '101946638896', '1999.02', ''),
(44, '20', '1', 'State Bank of India', '44372877923', 'SBIN0064074', '-', 'YESAP53165318617', '720', ''),
(45, '21', '17', 'Indian Overseas Bank', '235601000005614', 'IOBA0002356', '-', '532230894710', '10400', ''),
(46, '22', '12', 'UCO Bank', '20210110098714', 'UCBA0002021', '-', '532590928044', '500', ''),
(47, '23', '1', 'State Bank of India', '33155938808', 'SBIN0004848', '-', '527385468191', '979.58', ''),
(48, '23', '1', 'State Bank of India', '42048731513', 'SBIN0014140', '-', '529699859225', '2000', ''),
(49, '23', '23', 'Bank of India', '704110110000023', 'BKID0007041', '-', '525106761346', '1000', ''),
(50, '23', '4', 'HDFC Bank', '50200111850177', 'HDFC0MERUPI', '-', '473298931921', '686', ''),
(51, '24', '9', 'Indian Bank', '8100352520', 'IDIB000P666', '-', '532919615744', '4749.71', ''),
(52, '24', '1', 'State Bank of India', '61083259634', 'SBIN0031222', '-', '694463144744', '10000', ''),
(53, '25', '9', 'Indian Bank', '8186874615', 'IDIB000M281', '', '131329827155', '7997.00', ''),
(54, '26', '1', 'State Bank of India', '20045798100', 'SBIN0000605', '-', '529114025768', '0', ''),
(55, '27', '1', 'State Bank of India', '20045798100', 'SBIN0000605', '-', '529114025768', '10572.46', ''),
(56, '28', '9', 'Indian Bank', '8186874615', 'IDIB000M281', '', '131329827155', '0', ''),
(57, '29', '6', 'Bank of Baroda', '27170100010174', 'BARB0BLYDEF', '-', '836826783285', '0', ''),
(58, '30', '6', 'Bank of Baroda', '27170100010174', 'BARB0BLYDEF', '-', '836826783285', '2000', ''),
(59, '31', '22', 'Bandhan Bank', '20200114331796', 'bdbl0002274', '-', '533300853565', '0', ''),
(60, '31', '12', 'UCO Bank', '05210110076972', 'UCBA0000521', '-', '533314090891', '0', ''),
(61, '32', '17', 'Indian Overseas Bank', '243401000008756', 'IOBA0002434', '-', '000053509369', '0', ''),
(62, '33', '1', 'State Bank of India', '00000043756842507', 'SBIN0016273', 'GAMITKAMLSHBHAI', '246351132875', '0', ''),
(63, '33', '20', 'Federal Bank', '21100100070716', 'FDRL0002110', 'GAMITKAMLSHBHAI', '477275692885', '0', ''),
(64, '33', '9', 'Indian Bank', '8136197710', 'IDIB000H041', 'GAMITKAMLSHBHAI', '192870332865', '0', ''),
(65, '34', '9', 'Indian Bank', '8136197710', 'IDIB000H041', 'GAMITKAMLSHBHAI', '192870332865', '963.00', ''),
(66, '34', '1', 'State Bank of India', '43756842507', 'SBIN0016273', 'GAMITKAMLSHBHAI', '246351132875', '699.69', ''),
(67, '34', '20', 'Federal Bank', '21100100070716', 'FDRL0002110', 'GAMITKAMLSHBHAI', '477275692885', '941.85', ''),
(68, '35', '5', 'Bank of Maharashtra', '60552243222', 'mahb0000114', '', '531271715198', '0', ''),
(69, '35', '31', 'AU Small Finance Bank', '2502248982354465', 'aubl0002489', '', '531277617622', '0', ''),
(70, '35', '25', 'Canara Bank', '2502248982354465', 'CNRB0001074', '', '531218921047', '0', ''),
(71, '36', '6', 'Bank of Baroda', '18610100013912', '', '', '526715371480', '6500.14', ''),
(72, '37', '6', 'Bank of Baroda', '21608250037021', '', '', '21608250037021', '0', ''),
(73, '38', '30', 'Jio Payments Bank Limited', '21111250031628', 'jiop0000001', '-', '-', '2250.00', ''),
(74, '39', '139', 'India Post Payments Bank', '16810102155', 'IPOS0000001', '-', '513617080653', '0', ''),
(75, '39', '201', 'Paytm Payments Bank', '001425000000051', 'YESB0PTMUPI', '-', '513610538982', '0', ''),
(76, '40', '6', 'Bank of Baroda', '18610100003224', '', 'KAILASHKUMAR', '52431412931', '0', ''),
(77, '41', '8', 'Axis Bank', '345678', 'SDFGH3456', '-', '1234567', '8990', 'NO'),
(78, '42', '4', 'HDFC Bank', '50100629687910', '-', 'GAMITKRUSHNABHAIDALUBHAI', '533121755105', '0', ''),
(79, '43', '10', 'Airtel Payments Bank', '8709331482', 'AIRP0000001', '-', '533100219778', '0', ''),
(80, '44', '1', 'State Bank of India', '00000044231870859', 'SBIN0065056', '', '567834892635', '0', ''),
(81, '44', '28', 'YES Bank', '918020110872063', 'UTIB0000553', '', '531321146534', '0', ''),
(82, '44', '12', 'UCO Bank', '00680110070246', 'ucba0000068', '', '531321037274', '0', ''),
(83, '44', '125', 'Google Pay', '918020110872063', '', '', '531547198673', '0', ''),
(84, '45', '12', 'UCO Bank', '00680110070246', 'ucba0000068', '', '531321037274', '51427.15', ''),
(85, '46', '1', 'State Bank of India', '11223344556', 'SBIN0000324', 'ANILBHAIAJITBHAIGAMIT', '531373418479', '0', ''),
(86, '47', '312', 'NPCI', 'aef596a550034364b791024a2ef7c0d4@draxisbank', '-', '', '-', '0', ''),
(87, '48', '12', 'UCO Bank', '30260210001103', '-', '', '-', '0', ''),
(88, '48', '4', 'HDFC Bank', '50100643525286', '-', '', '-', '0', ''),
(89, '49', '14', 'IDBI Bank', '15nX3PuwXTR7uVpFwqCHjRYf19QspUrqEG', '-', '', 'BOBB4ADEA5882F94F9AAB34860C8EF4CF82', '0', ''),
(90, '50', '5', 'Bank of Maharashtra', '60489447295', '-', '', '-', '0', ''),
(91, '51', '5', 'Bank of Maharashtra', '60499332270', '-', '', '-', '0', ''),
(92, '52', '312', 'NPCI', '15f7HZxCLoHJRLfBD81K91vGT6Nj4CLY6y@dridfc', '-', '', '-', '0', ''),
(93, '53', '5', 'Bank of Maharashtra', '60486848289', '-', '', '-', '0', ''),
(94, '54', '21', 'Ujjivan Small Finance Bank Ltd', '4491110010050864', 'UJVN0004491', '', '557457609041', '0', ''),
(95, '55', '239', 'State Bank of Mauritius', '20012520903741', '-', '', '-', '0', ''),
(96, '56', '37', 'PhonePe', '20169124800', 'MAHB0000515', '', '224060861888', '0', ''),
(97, '57', '5', 'Bank of Maharashtra', '60508868189', '-', '', '-', '0', ''),
(98, '58', '191', 'NSDL Payments Bank Ltd', '501039098422', '-', '', '-', '0', ''),
(99, '58', '70', 'Bank of India', '930010110015629', '-', '', '-', '0', ''),
(100, '58', '70', 'Bank of India', '930010110015612', '-', '', '-', '0', ''),
(101, '58', '71', 'Bank of Maharashtra', '60519037117', '-', '', '-', '0', ''),
(102, '58', '156', 'Karnataka Bank Ltd', '0372252400027701', '-', '', '-', '0', ''),
(103, '58', '20', 'Federal Bank', '77770119748370', '-', '', '-', '0', ''),
(104, '58', '1', 'State Bank of India', '00000031626386801', '-', '', '-', '0', ''),
(105, '59', '12', 'UCO Bank', '30260110072295', '-', '', '-', '0', ''),
(106, '60', '8', 'Axis Bank', '1b9273114bd8455e9fbe323dc550d99c@draxisbank', '', '', '505913211465', '0', ''),
(107, '61', '5', 'Bank of Maharashtra', '60495571686', '-', '', '-', '0', ''),
(108, '62', '5', 'Bank of Maharashtra', '60486848289', '-', '', '-', '0', ''),
(109, '63', '2', 'ICICI Bank', '493401500007', 'icic0004934', '', '509217244155', '0', ''),
(110, '64', '142', 'IndusInd Bank', '100243112987', '-', '', '-', '0', ''),
(111, '65', '62', 'Axis Bank', '924010035308690', '-', '', '-', '0', ''),
(112, '66', '1', 'State Bank of India', '32436881655', '-', '', '-', '0', ''),
(113, '67', '5', 'Bank of Maharashtra', '60489447375', '-', '', '-', '0', ''),
(114, '68', '24', 'Kotak Mahindra Bank', '2348424883', '-', '', '-', '0', ''),
(115, '69', '190', 'North East Small Finance Bank', '033325224333953', '-', '', '-', '0', ''),
(116, '69', '142', 'IndusInd Bank', '100208664957', '-', '', '-', '0', ''),
(117, '69', '24', 'Kotak Mahindra Bank', '8246637417', '-', '', '-', '0', ''),
(118, '69', '5', 'Bank of Maharashtra', '60522183812', '-', '', '-', '0', ''),
(119, '69', '204', 'Pine Labs', 'pinelabsstq3624665@pineaxis', '-', '', '-', '0', ''),
(120, '70', '138', 'IDFC First Bank', '40433101017195', 'KLGB0040433', '', 'IDFBR520241', '0', ''),
(121, '71', '5', 'Bank of Maharashtra', '60504159245', 'MAHB0002268', '', '428748622652', '0', ''),
(122, '72', '8', 'Axis Bank', '924010035308690', 'UTIB0001033', '', '-', '0', ''),
(123, '73', '14', 'IDBI Bank', '1009102000015206', 'IBKL0001009', '', '517395317438', '0', ''),
(124, '74', '12', 'UCO Bank', '30260110072028', '-', '', '-', '0', ''),
(125, '75', '5', 'Bank of Maharashtra', '60504159165', '-', '', '-', '0', ''),
(126, '76', '4', 'HDFC Bank', '50100813904527', '-', '', '-', '0', ''),
(127, '77', '5', 'Bank of Maharashtra', '60489447375', '-', '', '-', '0', ''),
(128, '77', '5', 'Bank of Maharashtra', '60495436400', '-', '', '-', '0', ''),
(129, '78', '20', 'Federal Bank', '99980128089252', 'FDRL0001554', '', '541477459497', '0', ''),
(130, '79', '21', 'Ujjivan Small Finance Bank Ltd', '4491110010050336', 'UJVN0004491', '', '462155032045', '0', ''),
(131, '80', '1', 'State Bank of India', '00000033323283975', '-', '', '-', '0', ''),
(132, '81', '1', 'State Bank of India', '41309458659', '-', '', '-', '0', ''),
(133, '82', '296', 'Ujjivan Small Finance Bank', 'XXXXXXXXXX050864', '-', '', '-', '0', ''),
(134, '83', '6', 'Bank of Baroda', '02690100023930', 'BARB0VYARAX', '', 'AXISP00554775239', '0', ''),
(135, '84', '5', 'Bank of Maharashtra', '60495639342', '-', '', '-', '0', ''),
(136, '85', '22', 'Bandhan Bank', '0320053000039514', 'SIBL0000320', '', 'N092250152578029', '0', ''),
(137, '86', '5', 'Bank of Maharashtra', '60495639738', 'MAHB0002268', '', '-', '0', ''),
(138, '87', '5', 'Bank of Maharashtra', '60493112331', '-', '', '-', '0', ''),
(139, '88', '5', 'Bank of Maharashtra', '60489447375', 'MAHB0002268', '', '423228434633', '0', ''),
(140, '89', '5', 'Bank of Maharashtra', '60495639342', '-', '', '-', '0', ''),
(141, '90', '5', 'Bank of Maharashtra', '60495454306', 'MAHB0002268', '', '422425712749', '0', ''),
(142, '91', '12', 'UCO Bank', '32000110060889', '-', '', '-', '0', ''),
(143, '92', '5', 'Bank of Maharashtra', '60504159245', 'MAHB0002268', '', '425335884649', '0', ''),
(144, '93', '8', 'Axis Bank', '06dd4af1f2af46efb81ecd29e14a0f87@draxisbank', '-', '', '-', '0', ''),
(145, '94', '5', 'Bank of Maharashtra', '60489447375', 'MAHB0002268', '', '422425713676', '0', ''),
(146, '95', '6', 'Bank of Baroda', '50170100001048', '-', '', '-', '0', ''),
(147, '96', '17', 'Indian Overseas Bank', '250701000009651', NULL, '', NULL, '0', ''),
(148, '97', '297', 'Union Bank of India', '311002010013195', '-', '', '-', '0', ''),
(149, '98', '15', 'Punjab & Sind Bank', '05941000031173', '-', '', '-', '0', ''),
(150, '99', '141', 'Indian Overseas Bank', '250701000011017', '-', '', '-', '0', ''),
(151, '100', '4', 'HDFC Bank', '50100809189556', '-', '', '-', '0', ''),
(152, '101', '137', 'IDBI Bank', '1848104000042422', '-', '', '-', '0', ''),
(153, '102', '22', 'Bandhan Bank', '20100049968215', 'BDBL0002282', '', '-', '0', ''),
(154, '103', '5', 'Bank of Maharashtra', '60540201852', 'MAHB0000366', '', '519599242450', '0', ''),
(155, '104', '4', 'HDFC Bank', '50100809189556', 'HDFC0006679', '', '518824962806', '0', ''),
(156, '105', '8', 'Axis Bank', ':5ab3d67521bb4b618264619e6046a15f@draxisbank', '-', '', 'PNBE2IeUtlxK5OJAcB3GOaiH0', '0', ''),
(157, '106', '17', 'Indian Overseas Bank', '250701000011020', '-', '', '-', '0', ''),
(158, '107', '1', 'State Bank of India', '31138871018', 'SBIN0060375', '', '546895960285', '0', ''),
(159, '108', '4', 'HDFC Bank', '50100231769195', 'HDFC0004097', '', '513993825260', '0', ''),
(160, '109', '1', 'State Bank of India', '34515140689', 'SBIN0013425', '', 'AXISP00599078556', '0', ''),
(161, '110', '1', 'State Bank of India', '39734191718', '-', '', '-', '0', ''),
(162, '111', '6', 'Bank of Baroda', '84270200001447', NULL, '', NULL, '0', ''),
(163, '112', '1', 'State Bank of India', '11223344556', '-', '', '-', '0', ''),
(164, '113', '33', 'Union Bank of India', '605202010008407', '-', '', '-', '0', ''),
(165, '114', '4', 'HDFC Bank', '50100266430465\n', NULL, '', NULL, '0', ''),
(166, '115', '8', 'Axis Bank', '864ab6ce8fce4b4f80a37bd717d88da5@draxisba', '-', '', '-', '0', ''),
(167, '116', '21', 'Ujjivan Small Finance Bank Ltd', '4491110010050864', '-', '', '-', '0', ''),
(168, '117', '8', 'Axis Bank', '853b0e3e51bd48d7aed6f10f76654853@draxisbank', '-', '', '507296722221', '0', ''),
(169, '118', '142', 'IndusInd Bank', 'ubaid786@indus', 'INDB0000094', '', '-', '0', ''),
(170, '119', '8', 'Axis Bank', '925010012251222', '-', '', '-', '0', ''),
(171, '120', '12', 'UCO Bank', '30260110072417', '-', '', '-', '0', ''),
(172, '121', '5', 'Bank of Maharashtra', 'XX3180', '-', '', '-', '0', ''),
(173, '122', '142', 'IndusInd Bank', '156353882074', 'INDB0001556', '', '548822303426', '0', ''),
(174, '123', '141', 'Indian Overseas Bank', '145901000019382', '-', '', '-', '0', ''),
(175, '124', '142', 'IndusInd Bank', '10224970775', 'IDFB0000001', '', 'INDBR32025050600623387', '0', ''),
(176, '125', '4', 'HDFC Bank', '50100097752899', 'HDFC0003353', '', '519244446524', '0', ''),
(177, '126', '24', 'Kotak Mahindra Bank', '3247242639', 'KKBK0005297', '', '463910244745', '0', ''),
(178, '127', '5', 'Bank of Maharashtra', '60495436400', 'MAHB0002268', '', '422024304587', '0', ''),
(179, '128', '8', 'Axis Bank', '86da05a1d85f4d0fbeff7ceba1836589@draxisbank', '-', '', '-', '0', ''),
(180, '129', '12', 'UCO Bank', '32000110061640', 'ucba0003200', '', '-', '0', ''),
(181, '130', '5', 'Bank of Maharashtra', '60489447375', 'MAHB0002268', '', '424131500044', '0', ''),
(227, '156', '8', 'Axis Bank', 'e00aad0deb4c4b4fa412d9980b3ced30@draxisbank', '-', '', '-', '0', ''),
(183, '132', '6', 'Bank of Baroda', '02678100014081', 'barb0fortso', '', '-', '0', ''),
(184, '133', '8', 'Axis Bank', '924010064124821', 'UTIB0001033', '', '-', '0', ''),
(229, '158', '24', 'Kotak Mahindra Bank', '7850729372', '-', '', '-', '0', ''),
(186, '135', '142', 'IndusInd Bank', '10224970775', 'IDFB0000001', '', 'INDBR32025050600623387', '0', ''),
(187, '136', '4', 'HDFC Bank', '50100266430465', '-', '', '-', '0', ''),
(188, '137', '1', 'State Bank of India', '37552368074', NULL, '', NULL, '0', ''),
(189, '138', '5', 'Bank of Maharashtra', '60495639342', '-', '', '-', '0', ''),
(228, '157', '12', 'UCO Bank', '32000110056783', '-', '', '-', '0', ''),
(191, '140', '11', 'Fino Payments Bank', '20308704944', '096221523418', '', 'FINO0000001', '0', ''),
(192, '141', '11', 'Fino Payments Bank', '20308704944', 'FINO0000001', '', '325972838177', '6.34', ''),
(193, '142', '10', 'Airtel Payments Bank', '1092787575', 'AIRP0000001', '', '533515549620', '0', ''),
(194, '142', '2', 'ICICI Bank', '054405009299', 'ICIC0000544', '', '0354855fc1464d4f8e', '0', ''),
(195, '143', '23', 'Bank of India', '762018210015157', 'BKID0007620', '', '533791522436', '0', ''),
(196, '144', '22', 'Bandhan Bank', '20200129103508', 'BDBL0002709', '', '115207364200', '0', ''),
(197, '144', '30', 'Jio Payments Bank Limited', '000521713115788', 'JIOP0000001', '', '534025297779', '0', ''),
(198, '145', '8', 'Axis Bank', '918020110872063', 'UTIB0000553', '', '533716111593', '0', ''),
(199, '145', '10', 'Airtel Payments Bank', '1092787575', 'AIRP0000001', '', '570141179363', '0', ''),
(200, '145', '95', 'Citi Bank', '521752076', 'CITI0000006', '', '25306165605737111', '0', ''),
(201, '145', '24', 'Kotak Mahindra Bank', '7250638328', 'KKBK0005191', '', '533718704953', '0', ''),
(202, '145', '158', 'Karur Vysya Bank', '1460155000095259', 'kvbl0001460', '', '533717620690', '0', ''),
(203, '146', '158', 'Karur Vysya Bank', '1460155000095259', 'kvbl0001460', '-', '533717620690', '810.06', ''),
(204, '146', '24', 'Kotak Mahindra Bank', '7250638328', 'KKBK0005191', '-', '533718704953', '1139.94', ''),
(205, '147', '142', 'IndusInd Bank', '100049819431', '-', '', '-', '0', ''),
(206, '147', '24', 'Kotak Mahindra Bank', '3147436831', '-', '', '-', '0', ''),
(207, '147', '201', 'Paytm Payments Bank', '19744201000007', '-', '', '-', '0', ''),
(208, '147', '20', 'Federal Bank', '55550104782741', '-', '', '-', '0', ''),
(209, '147', '142', 'IndusInd Bank', '100139089072', '-', '', '-', '0', ''),
(210, '147', '3', 'Punjab National Bank', '5986000100021521', '-', '', '-', '0', ''),
(211, '147', '20', 'Federal Bank', '22000100100928', '-', '', '-', '0', ''),
(212, '147', '25', 'Canara Bank', '110124131026', '-', '', '-', '0', ''),
(213, '147', '142', 'IndusInd Bank', '100222881620', '-', '', '-', '0', ''),
(214, '147', '3', 'Punjab National Bank', '8748000100050298', '-', '', '-', '0', ''),
(215, '148', '28', 'YES Bank', '072867800000011', '-', '', '-', '0', ''),
(216, '148', '113', 'EaseBuzz', '072867800000011', '-', '', '-', '0', ''),
(217, '149', '3', 'Punjab National Bank', '0053100100069782', 'PUNB0005310', '', '-', '0', ''),
(218, '149', '116', 'Eroute Technologies Pvt Ltd', '918875404864', 'PPIW0884915', '', '000083502292', '0', ''),
(219, '149', '312', 'NPCI', '7206946240@nyes', '-', '', '534000076941', '0', ''),
(220, '149', '221', 'RapiPay Fintech Pvt Ltd', '7206946240@nyes', '-', '', '534000076941', '0', ''),
(221, '150', '182', 'Mobikwik', 'CC5344441101935369', '-', '', '-', '0', ''),
(222, '151', '8', 'Axis Bank', '1767629729374f19921c0338eb98e378@draxisbank', '-', '', '-', '0', ''),
(223, '152', '4', 'HDFC Bank', '50100672870297', NULL, '', NULL, '0', ''),
(224, '153', '1', 'State Bank of India', '40271712330', '-', '', '-', '0', ''),
(225, '154', '12', 'UCO Bank', '32000110061633', '-', '', '-', '0', ''),
(226, '155', '8', 'Axis Bank', '12ac0f78baf24008a44f45d13c083384@draxisbank', '-', '', '-', '0', ''),
(230, '159', '24', 'Kotak Mahindra Bank', '7850729372', '-', '', '-', '0', ''),
(231, '160', '24', 'Kotak Mahindra Bank', '552010537409', '-', '', '-', '0', ''),
(232, '160', '24', 'Kotak Mahindra Bank', '4813130794', '-', '', '-', '0', ''),
(233, '160', '24', 'Kotak Mahindra Bank', '6550745729', '-', '', '-', '0', ''),
(234, '160', '24', 'Kotak Mahindra Bank', '5746380416', '-', '', '-', '0', ''),
(235, '161', '24', 'Kotak Mahindra Bank', '7049550558', '-', '', '-', '0', ''),
(236, '162', '6', 'Bank of Baroda', '72480100010841', '-', '', '-', '0', ''),
(237, '163', '1', 'State Bank of India', '33667372716', '-', '', '-', '0', ''),
(238, '163', '1', 'State Bank of India', '40036231938', '-', '', '-', '0', ''),
(239, '164', '1', 'State Bank of India', '44344228778', '-', '', '-', '0', ''),
(240, '164', '5', 'Bank of Maharashtra', '60224265682', '-', '', '-', '0', ''),
(241, '164', '10', 'Airtel Payments Bank', '7084728563', '-', '', '-', '0', ''),
(242, '164', '6', 'Bank of Baroda', '53958100009569', '-', '', '-', '0', ''),
(243, '164', '33', 'Union Bank of India', '520291013751110', '-', '', '-', '0', ''),
(244, '165', '4', 'HDFC Bank', '50100275403825', '-', '', '-', '0', ''),
(245, '166', '153', 'Kallappanna Awade Ichalkaranji Janata Sahakari Bank Ltd', '39001100001455', '-', '', '-', '0', ''),
(246, '167', '1', 'State Bank of India', '35327658290', '-', '', '-', '0', ''),
(247, '168', '1', 'State Bank of India', '44112760195', '-', '', '-', '0', ''),
(248, '168', '1', 'State Bank of India', '00000044099847863', '-', '', '-', '0', ''),
(249, '168', '1', 'State Bank of India', '00000044112760195', '-', '', '-', '0', ''),
(250, '168', '1', 'State Bank of India', '00000030971699918', '-', '', '-', '0', ''),
(251, '168', '1', 'State Bank of India', '00000044174273256', '-', '', '-', '0', ''),
(252, '168', '1', 'State Bank of India', '00000035009922109', '-', '', '-', '0', ''),
(253, '169', '2', 'ICICI Bank', '254601000541', '-', '', '-', '0', ''),
(254, '170', '1', 'State Bank of India', '42458974673', '-', '', '-', '0', ''),
(255, '170', '1', 'State Bank of India', '00000041748858907', '-', '', '-', '0', ''),
(256, '171', '285', 'The Surat District Co-op Bank Ltd', '808028081503', '-', '', '-', '0', ''),
(257, '172', '3', 'Punjab National Bank', '771010336260', '-', '', '-', '0', ''),
(258, '172', '9', 'Indian Bank', '8009141172', '-', '', '-', '0', ''),
(259, '172', '7', 'Central Bank of India', '00000005259442585', '-', '', '-', '0', ''),
(260, '172', '33', 'Union Bank of India', '520101075361643', '-', '', '-', '0', ''),
(261, '172', '70', 'Bank of India', '204110110004154', '-', '', '-', '0', ''),
(262, '172', '1', 'State Bank of India', '37970067149', '-', '', '-', '0', ''),
(263, '172', '1', 'State Bank of India', '00000033512198483', '-', '', '-', '0', ''),
(264, '172', '1', 'State Bank of India', '00000040777516830', '-', '', '-', '0', ''),
(265, '172', '1', 'State Bank of India', '62377618472', '-', '', '-', '0', ''),
(266, '173', '234', 'Shri Rajkot District Co-operative Bank Ltd', '00000114003538125', 'GSCB0RJT001', '', '534232979408', '0', ''),
(267, '174', '141', 'Indian Overseas Bank', '145901000019382', 'IOBA0001459', '', '106970663612', '0', ''),
(268, '175', '24', 'Kotak Mahindra Bank', '0049877458', 'KKBK0000882', '', '514314856413', '0', ''),
(269, '176', '4', 'HDFC Bank', '50200027864076', 'HDFC0MERUPI', '', '570887098022', '0', ''),
(270, '176', '28', 'YES Bank', '211071614', 'YESB0PTMUPI', '', '570887070745', '0', ''),
(271, '177', '1', 'State Bank of India', '20222138256', 'SBIN0040142', '', '305417820158/305417820158', '50000.00', ''),
(272, '178', '52', 'Amreli Jilla Madhyastha Sahakari Bank Ltd', '00000202008561262', 'GSCB0AMR001', '', '621656155633', '0', ''),
(273, '178', '1', 'State Bank of India', '00000044645217797', 'SBIN0051451', '', '242100734683', '0', ''),
(274, '178', '6', 'Bank of Baroda', '49920100007340', 'BARB0MANBAG', '', '471632532440', '0', ''),
(275, '178', '4', 'HDFC Bank', '50100837416968', 'HDFC0007677', '', '449950982950', '0', ''),
(276, '178', '191', 'NSDL Payments Bank Ltd', '501051956616', 'NSPB0000002', '', '886265298687', '0', ''),
(277, '178', '1', 'State Bank of India', '00000044551258558', 'SBIN0051451', '', '211861666323', '0', ''),
(278, '178', '218', 'Rajasthan Marudhara Gramin Bank', '00000083088332197', 'RMGB0000001', '', '000108686689', '0', ''),
(279, '178', '141', 'Indian Overseas Bank', '236801000000300', 'IOBA0002368', '', '000107736934', '0', ''),
(280, '178', '8', 'Axis Bank', '100016101401', 'UTIB0000100', '', '534312217554', '0', ''),
(282, '180', '10', 'Airtel Payments Bank', '6378060769', 'AIRP0000001', '', '528844793767', '0', ''),
(283, '180', '6', 'Bank of Baroda', '31348100019494', 'BARB0KHAIRT', '', '528638610175', '0', ''),
(284, '180', '3', 'Punjab National Bank', '2364001700236969', 'PUNB0236400', '', '565405311189', '0', ''),
(285, '180', '10', 'Airtel Payments Bank', '1092787575', 'AIRP0000001', '', '528846852025', '0', ''),
(286, '180', '28', 'YES Bank', '002261100000025', 'YESB0YBLUPI', '', '473540893647', '0', ''),
(287, '181', '121', 'Fino Payments Bank', '20405784946', 'FINO0000001', '', '393370505490', '0', ''),
(288, '182', '11', 'Fino Payments Bank', '20405784946', 'FINO0000001', 'GAMITSAPNIL', '393370505490', '10029.65', ''),
(289, '183', '17', 'Indian Overseas Bank', '236801000000300', 'IOBA0002368', 'DASARATHBHAIPARMAR', '000107736934', '10080', ''),
(290, '184', '23', 'Bank of India', '600620110001080', 'BKID0006006', '', '518385243892', '0', ''),
(291, '185', '9', 'Indian Bank', '7989061242', 'IDIB000B218', '', '380689471375', '0', ''),
(292, '186', '1', 'State Bank of India', '20063605084', '-', '', '-', '0', ''),
(293, '187', '30', 'Jio Payments Bank Limited', '002820411112425', 'JIOP0000001', '', '926102197564', '0', ''),
(294, '187', '5', 'Bank of Maharashtra', '60554523669', 'MAHB0000001', '', '486421858450', '0', ''),
(295, '187', '18', 'South Indian Bank', '1006053000000202', 'SIBL0001006', '', 'MAHBN72025121534574406', '0', ''),
(296, '187', '17', 'Indian Overseas Bank', '097301000027294', 'IOBA0000973', '', '534914306045', '0', ''),
(297, '188', '5', 'Bank of Maharashtra', '60554523669', 'MAHB0000001', 'PRIYAVALVI', '963099198143', '11077.71', ''),
(298, '189', '312', 'NPCI', 'AYESHPATIL4680OKAXIS', '', '', '125124277950', '0', ''),
(299, '190', '9', 'Indian Bank', '7989061242', 'IDIB000B218', '-', '380689471375', '4.223', ''),
(300, '190', '6', 'Bank of Baroda', '35150100010385', 'BARB0NAKKHA', '-', '519082799952', '1775.80', ''),
(301, '191', '23', 'Bank of India', '600620110001080', 'BKID0006006', '-', '518385243892', '19999.00', ''),
(302, '192', '142', 'IndusInd Bank', '189127755120', 'INDB0000099', '', '849021690782', '0', ''),
(303, '193', '9', 'Indian Bank', '189127755120', 'INDB0000099', '', '987508559403', '2000.00', ''),
(304, '193', '8', 'Axis Bank', '924020039771459', 'UTIB0001290', '', 'CNRBR52025043055768557', '2000.00', ''),
(305, '193', '1', 'State Bank of India', '00000043921675355', 'SBIN0004211', '', '512008655964', '2000.00', ''),
(306, '193', '1', 'State Bank of India', '00000039024931693', 'SBIN0010757', '', '904321520002', '599.00', ''),
(307, '194', '8', 'Axis Bank', '922010035638829', 'UTIB0002350', '', '975800236250', '0', 'NO'),
(308, '195', '2', 'ICICI Bank', '0103SL00IPAY', 'ICIC0DC0099', '', '517228061132', '0', ''),
(309, '196', '28', 'YES Bank', '146555300000670', 'YESB0001465', '', '550813042740', '0', ''),
(310, '197', '2', 'ICICI Bank', '822901500018', 'ICIC0008229', '-', '00236347615', '17987.14', ''),
(311, '198', '8', 'Axis Bank', '922010035638829', 'UTIB0002350', '', '975800236250', '0', ''),
(312, '199', '191', 'NSDL Payments Bank Ltd', '501051952437', 'NSPB0000002', '', '-', '0', ''),
(313, '200', '1', 'State Bank of India', '39553081539', 'SBIN0021996', '', '-', '0', ''),
(314, '200', '24', 'Kotak Mahindra Bank', '9150358498', 'KKBK0000958', '', '-', '0', '');

-- --------------------------------------------------------

--
-- Table structure for table `bank_data`
--

CREATE TABLE `bank_data` (
  `id` int(11) NOT NULL,
  `c_id` int(11) NOT NULL,
  `police_id` int(11) NOT NULL,
  `type` varchar(400) NOT NULL,
  `bank_deails` mediumtext NOT NULL,
  `s_id` int(11) NOT NULL,
  `n_id` int(11) NOT NULL,
  `created_by` int(11) NOT NULL,
  `status` varchar(200) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cctv`
--

CREATE TABLE `cctv` (
  `id` int(11) NOT NULL,
  `c_id` int(11) NOT NULL,
  `police_id` int(11) NOT NULL,
  `n_id` int(11) NOT NULL,
  `s_id` int(11) NOT NULL,
  `cctv_details` varchar(5000) NOT NULL,
  `time_stamp` timestamp NOT NULL DEFAULT current_timestamp(),
  `mobile` varchar(255) DEFAULT 'false',
  `status` varchar(200) NOT NULL DEFAULT 'Pending',
  `remarks` varchar(500) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cctv`
--

INSERT INTO `cctv` (`id`, `c_id`, `police_id`, `n_id`, `s_id`, `cctv_details`, `time_stamp`, `mobile`, `status`, `remarks`) VALUES
(1, 1, 5, 1, 4, '[{\"bank_id\":\"12\",\"bank_name\":\"UCO Bank\",\"atm_id\":\"680307\",\"start_date_time\":\"16/11/2025, 01:00 pm\",\"end_date_time\":\"29/11/2025, 02:00 pm\"},{\"bank_id\":\"25\",\"bank_name\":\"Canara Bank\",\"atm_id\":\"11555621\",\"start_date_time\":\"16/11/2025, 04:25 pm\",\"end_date_time\":\"16/11/2025, 04:50 pm\"},{\"bank_id\":\"1\",\"bank_name\":\"State Bank of India\",\"atm_id\":\"680307\",\"start_date_time\":\"19/11/2025, 10:10 am\",\"end_date_time\":\"19/11/2025, 11:00 am\"},{\"bank_id\":\"5\",\"bank_name\":\"Bank of Maharashtra\",\"atm_id\":\"DCB40801\",\"start_date_time\":\"26/11/2025, 03:40 pm\",\"end_date_time\":\"29/11/2025, 04:00 pm\"}]\n', '2025-11-29 05:36:26', 'no', 'KYC Done', ''),
(2, 44, 4, 1, 4, '[{\"bank_id\":\"10\",\"bank_name\":\"Airtel Payments Bank\",\"atm_id\":\"551127155 367416\",\"start_date_time\":\"27/11/2025, 03:15 pm\",\"end_date_time\":\"27/11/2025, 03:45 pm\"}]', '2025-12-04 01:34:58', 'no', '', ''),
(3, 17, 9, 1, 4, '', '2025-12-05 02:49:31', 'no', '', ''),
(4, 53, 10, 1, 4, '[{\"bank_id\":\"6\",\"bank_name\":\"Bank of Baroda\",\"atm_id\":\"6NBANDHA\",\"start_date_time\":\"27/07/2025, 03:15 pm\",\"end_date_time\":\"27/07/2025, 03:27 pm\"}]', '2025-12-08 01:20:42', 'no', '', ''),
(5, 58, 10, 1, 4, '[{\"bank_id\":\"8\",\"bank_name\":\"Axis Bank\",\"atm_id\":\"T1BY000532017\",\"start_date_time\":\"27/02/2025, 09:00 pm\",\"end_date_time\":\"27/02/2025, 09:35 pm\"}]', '2025-12-08 01:26:30', 'no', '', ''),
(6, 130, 1, 1, 4, '[{\"bank_id\":\"104\",\"bank_name\":\"DBS Bank\",\"atm_id\":\"KZ1930A1\",\"start_date_time\":\"02/12/2025, 11:29 am\",\"end_date_time\":\"02/12/2025, 12:15 pm\"}]', '2025-12-08 06:12:30', 'no', '', '');

-- --------------------------------------------------------

--
-- Table structure for table `cdr`
--

CREATE TABLE `cdr` (
  `id` int(11) NOT NULL,
  `c_id` varchar(200) NOT NULL,
  `police_id` varchar(200) NOT NULL,
  `n_id` varchar(200) NOT NULL,
  `s_id` varchar(200) NOT NULL,
  `cdr_id` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `mobile` varchar(200) DEFAULT 'false',
  `status` varchar(200) NOT NULL DEFAULT 'Pending'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cdr`
--

INSERT INTO `cdr` (`id`, `c_id`, `police_id`, `n_id`, `s_id`, `cdr_id`, `created_at`, `mobile`, `status`) VALUES
(4, '159', '3', '', '5', '[{\"number\":\"+919217224379\",\"from_date\":\"09-12-2025\",\"to_date\":\"15-12-2025\"},{\"number\":\"+918944841798\",\"from_date\":\"09-12-2025\",\"to_date\":\"15-12-2025\"}]', '2025-12-15 11:48:00', 'false', 'Pending'),
(3, '134', '2', '', '5', '[{\"number\":\"+919896461578\",\"from_date\":\"01-12-2025\",\"to_date\":\"09-12-2025\"}]', '2025-12-09 05:41:29', 'false', 'Pending'),
(5, '134', '2', '', '5', '[{\"number\":\"+91 8818078568\",\"from_date\":\"01-12-2025\",\"to_date\":\"18-12-2025\"}]', '2025-12-18 10:02:25', 'false', 'Pending'),
(6, '45', '2', '', '5', '[{\"number\":\"+917690284118\",\"from_date\":\"01-11-2025\",\"to_date\":\"18-12-2025\"}]', '2025-12-18 10:20:07', 'false', 'Pending'),
(7, '45', '2', '', '5', '[{\"number\":\"+917690284118\",\"from_date\":\"01-10-2025\",\"to_date\":\"18-12-2025\"}]', '2025-12-18 10:20:53', 'false', 'Pending');

-- --------------------------------------------------------

--
-- Table structure for table `comply_order`
--

CREATE TABLE `comply_order` (
  `id` int(11) NOT NULL,
  `c_id` int(11) NOT NULL,
  `police_id` int(11) NOT NULL,
  `court_order` varchar(200) NOT NULL,
  `s_id` int(11) NOT NULL,
  `n_id` int(11) NOT NULL,
  `v_name` varchar(200) NOT NULL,
  `v_bank` varchar(200) NOT NULL,
  `v_ac_no` int(11) NOT NULL,
  `v_ifsc` varchar(200) NOT NULL,
  `time_stamp` timestamp NOT NULL DEFAULT current_timestamp(),
  `mobile` varchar(255) DEFAULT 'false',
  `status` varchar(200) NOT NULL DEFAULT 'Pending',
  `remarks` varchar(400) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cyber_police`
--

CREATE TABLE `cyber_police` (
  `id` int(11) NOT NULL,
  `acknowlegement` varchar(200) NOT NULL,
  `complain_name` varchar(200) NOT NULL,
  `mobile` varchar(55) NOT NULL,
  `incident_date_time` varchar(200) NOT NULL,
  `total_fraud_amount` varchar(11) NOT NULL,
  `total_lien_amount` varchar(11) NOT NULL,
  `atf` int(11) NOT NULL DEFAULT 0,
  `pid` varchar(11) NOT NULL,
  `status` varchar(200) NOT NULL,
  `time_stamp` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cyber_police`
--

INSERT INTO `cyber_police` (`id`, `acknowlegement`, `complain_name`, `mobile`, `incident_date_time`, `total_fraud_amount`, `total_lien_amount`, `atf`, `pid`, `status`, `time_stamp`) VALUES
(1, '31111250234106', 'SURESHBHAI KAMANJIBHAI GAMIT', '9726651260', '2025-11-26T11:27', '183950.00', '51427.15', 0, '2', 'data', '2025-11-26 05:58:40'),
(2, '31111250234106', 'SURESHBHAI KAMANJIBHAI GAMIT', '9726651260', '2025-11-15T09:43', '183950.00', '51427.15', 0, '2', 'Pending', '2025-11-26 06:01:56'),
(3, '31110250199128', 'BABURAV PATIL', '9374931356', '2025-01-10T00:41', '53,000.00', '31,919.10', 0, '1', 'Pending', '2025-11-26 06:14:22'),
(4, '31110250209132', 'HETAL CHAUDHARY', '6355640549', '2025-10-14T10:33', '15,000.00', '14,390.74', 0, '1', 'Pending', '2025-11-26 08:00:40'),
(5, '21111250031628', 'Bhagirath vitthalbhai shrimali', '9925210672', '2025-11-22T16:00', '2250', '2250', 0, '7', 'Pending', '2025-11-26 09:25:13'),
(6, '31111250228063', 'CHAUDHARY JENESHTI SAILESHBHAI', '9428005955', '2025-11-08T07:40', '70,200.00', '31,729.59', 0, '2', 'Pending', '2025-11-26 11:15:56'),
(7, '31111250234063', 'Chaudhary Ruchi', '8128658277', '2025-11-15T07:48', '6104', '2504.10', 0, '5', 'Pending', '2025-11-26 11:25:44'),
(8, '31111250225459', 'MITALIBEN PRAJAPATI', '7383484989', '2025-11-05T05:58', '7196', '10695', 0, '5', 'Pending', '2025-11-26 11:38:10'),
(9, '31111250225504', ' VINODBHAI DHIMMAR', ' 9879310584', '2025-11-05T06:46', '14000', '595', 0, '5', 'Pending', '2025-11-26 11:39:51'),
(10, '31111250225955', ' MALI HARSH', '9725694890', '2025-11-06T01:11', '8000', '6537', 0, '5', 'Pending', '2025-11-26 11:41:20'),
(11, '31111250227202', 'AASHABEN PARMAR', '9998579908', '2025-11-07T06:27', '20000', '6100', 0, '5', 'Pending', '2025-11-26 11:42:54'),
(12, '31111250227488', 'AKSHAYKUMAR DIMMAR', '6353041076', '2025-11-08T04:01', '20900', '100', 0, '5', 'Pending', '2025-11-26 11:44:08'),
(13, '31111250229016', 'VAISHANAV BARDA', '7567280568', '2025-11-10T11:58', '8302', '3017', 0, '5', 'Pending', '2025-11-26 11:45:17'),
(14, '31111250230617', 'SURESH CHAUDHARY', '9925691003', '2025-11-11T09:47', '4000', '2719.02', 0, '5', 'Pending', '2025-11-26 11:46:40'),
(15, '31111250236245', 'CHAUDHARY SHIVANAND', '8200680539', '2025-11-18T06:02', '72800', '10400', 0, '5', 'Pending', '2025-11-26 11:48:07'),
(16, '31110250209751', 'BHARTBHAI PATEL', '9979368868', '2025-10-14T05:46', ' 12,000.00', '-', 0, '1', 'Pending', '2025-11-26 11:51:35'),
(17, '31111250229193', 'ANILBHAI AJITBHAI GAMIT', '9726765316', '2025-11-05T16:32', '18000', '5000', 0, '3', 'Pending', '2025-11-26 11:52:39'),
(19, '31110250209789', 'YOGESH PATEL', '9924401602', '2025-10-14T06:19', ' 4,300.00', '-', 0, '1', 'Pending', '2025-11-27 05:37:44'),
(20, '31111250223062', ' SHIDDHARTHBHAI PARMAR', '6351244349', '2025-11-02T08:01', '44000', '0', 0, '5', 'Pending', '2025-11-27 06:13:17'),
(21, '21111250030918', 'MITUL TANK', '9510359071', '2025-11-17T01:14', '28900', '0', 0, '5', 'Pending', '2025-11-27 06:41:25'),
(22, '31111250222195', 'PRIYANKA GAMIT', '7874362548', '2025-11-01T05:07', '3820', '0', 0, '5', 'Pending', '2025-11-27 06:42:43'),
(35, '31111250244210', ' CHANDRASHEKHAR GAMIT', '9925803121', '2025-11-29T01:28', '2000', '2000', 0, '5', 'Pending', '2025-12-01 07:33:28'),
(24, '31111250229016', 'VAISHANAV BARDA', '7567280568', '2025-11-10T11:58', '8302', '3017', 0, '5', 'Pending', '2025-11-27 06:45:25'),
(34, '31112250245321', ' CHANDRASHEKHAR GAMIT', '9925803121', '2025-12-01T08:58', '14000', '10572.46', 0, '5', 'Pending', '2025-12-01 06:22:29'),
(26, '31111250235912', 'CHAUDHRY ANUPABEN', '9023008331', '2025-11-18T01:13', '33900', '0', 0, '5', 'Pending', '2025-11-27 06:48:14'),
(33, '31111250244234', 'VALVI RITESHABEN', '9726002859', '2025-11-29T01:55', '7,997.00', '7,997.00', 0, '1', 'Pending', '2025-12-01 06:05:45'),
(28, '31111250238577', 'SANTOSHBHAI MALI', '7046959522', '2025-11-21T01:58', '19400', '0', 0, '5', 'Pending', '2025-11-27 06:51:05'),
(29, '31111250241395', ' TEJASH PANCHALI', '8200846611', '2025-11-25T03:12', '1100', '500', 0, '5', 'Pending', '2025-11-27 06:52:33'),
(30, '31111250241562', ' KEVAL VARIYA', '7862855625', '2025-11-25T05:44', '20199', '4665.58', 0, '5', 'Pending', '2025-11-27 06:54:18'),
(31, '31111250241712', 'ARJANBHAI GAMIT', '9313278939', '2025-11-25T07:46', '40000', '14749.71', 0, '5', 'Pending', '2025-11-27 06:55:23'),
(32, '21111250029035', 'Gamit Suhani', '8780336846', '2025-11-02T01:40', '7117', '0', 0, '5', 'Pending', '2025-11-27 07:08:50'),
(36, '31111250244304', 'GAMIT ANKITKUMAR', '8799565129', '2025-11-29T03:42', '3398', '-', 0, '5', 'Pending', '2025-12-01 07:38:49'),
(37, '31111250244621', 'HISAMUDDIN', '7874648817', '2025-11-29T09:49', '4895', '-', 0, '5', 'Pending', '2025-12-01 07:46:04'),
(38, '31110250211028', 'GAMIT KAMLSHBHAI RAMANBHAI', '9313465362', '2025-10-16T12:59', '2,723.54', '2,604.54', 0, '2', 'Pending', '2025-12-02 10:29:59'),
(39, '31109250194776', 'DIPAKBHAI', '9016149659', '2025-09-25T01:38', '8,500.00', '6,500.14', 0, '1', 'Pending', '2025-12-02 11:12:20'),
(40, '21109250022276', 'Pathan Aamena Altafkhan', '9328283992', '2025-08-12T13:02', '37,944.00', '-', 0, '1', 'Pending', '2025-12-02 12:09:36'),
(41, '31105250098537', 'JAYESHBHAI RAMESHBHAI VASAVA', '9726820188', '2025-05-20T05:32', ' 10,000.00', '-', 0, '7', 'Pending', '2025-12-03 05:30:35'),
(42, '31108250172831', 'MANILAL PATEL', '7984866719', '2025-08-31T04:04', '10,000.00', '-', 0, '1', 'Pending', '2025-12-03 05:43:53'),
(43, '31111250228664', 'YAKUB HITESHBHAI GAMIT', '8732913502', '2025-11-09T06:20', '34,699.00', ' 3,467.00', 0, '7', 'Pending', '2025-12-03 05:52:39'),
(44, '31111250243249', 'GAMIT KRUSHNABHAI DALUBHAI ', '9979521073', '2025-11-28T11:06', '5,000.00', '00', 0, '8', 'Pending', '2025-12-04 06:56:55'),
(45, '31110250209784', 'PARESH JIVANBHAI PATEL', '9712001068', '2025-10-14T06:10', '9,999.00', '-', 0, '7', 'Pending', '2025-12-05 11:51:16'),
(46, '22403250003926', 'Suryasnata Pratyush Dash', '9776080027', '2025-03-16T20:47', '500000', '0', 0, '9', 'Pending', '2025-12-08 06:19:25'),
(47, '22407250008909', 'Suhana parwin', '9348872622', '2025-07-18T01:01', '60501.99', '0', 0, '9', 'Pending', '2025-12-08 06:27:18'),
(48, '33101250010561', 'PRIYANSHU YADAV', '7084416228', '2025-01-23T07:56', '-', '-', 0, '9', 'Pending', '2025-12-08 06:28:25'),
(49, '31604250039541', 'Shaiju T', '8951533631', '2025-04-01T03:43', ' 2573429.00', '0', 0, '9', 'Pending', '2025-12-08 06:28:57'),
(50, '31608240061931', 'Karunakara S', '9380484475', '2024-08-14T12:00', '50000', '0', 0, '9', 'Pending', '2025-12-08 06:29:48'),
(51, '31608240063803', 'Mallikarjun', '8123391906', '2024-08-26T12:00', '100000', '0', 0, '9', 'Pending', '2025-12-08 06:30:59'),
(52, '31608240062543', 'Aashika Annadurai', '9698230399', '2024-08-20T00:00', '135000', '0', 0, '9', 'Pending', '2025-12-08 06:37:33'),
(53, '30807250061960', 'Sumit gandhi', '8586020621', '2025-07-27T03:19', '-', '-', 0, '9', 'Pending', '2025-12-08 06:39:37'),
(54, '31903250039128', 'MAHESH DEVAKULE', '9765158200', '2025-03-05T14:40', '4450', '0', 0, '9', 'Pending', '2025-12-08 06:40:18'),
(55, '23106250090157', 'Abhay Kushwaha', '7618931048', '2025-01-19T20:24', '-', '-', 0, '9', 'Pending', '2025-12-08 06:40:51'),
(56, '31905250074915', 'NAZMIN EMRAN KEWAL', '9967986692', '2025-05-07T07:19', '1200000', '0', 0, '9', 'Pending', '2025-12-08 06:41:47'),
(57, '32904250022110', 'Ponmudi K', '9791397733', '2025-04-23T09:15', '3364533', '0', 0, '9', 'Pending', '2025-12-08 06:46:09'),
(58, '21903250027687', 'Olyna Sinha  Lalit Kumar Sinha', '9370796014', '2025-03-08T12:16', '200000', '0', 0, '9', 'Pending', '2025-12-08 06:47:15'),
(59, '22901250002799', 'ArunKumar', '8778496712', '2024-07-17T02:08', '1026152', '-', 0, '9', 'Pending', '2025-12-08 06:49:41'),
(60, '32506250016785', 'Gurnetar Singh', '9876015352', '2025-06-03T07:24', '555000', '0', 0, '9', 'Pending', '2025-12-08 06:49:51'),
(61, '32907250038487', 'M Ashokamirtharajan', '8072551762', '2025-07-02T05:04', '3740000', '-', 0, '9', 'Pending', '2025-12-08 06:50:54'),
(62, '32106250019473', 'Jagmohan chodhry', '9303000001', '2025-06-30T03:49', '1755375', '-', 0, '9', 'Pending', '2025-12-08 06:52:09'),
(63, '31908240117612', 'Nitin Patel', '9284922455', '2024-08-20T09:09', '199994', '0', 0, '9', 'Pending', '2025-12-08 06:52:34'),
(64, '31604250040117', 'Prashanth kumarTS', '9380703294', '2025-04-03T08:02', '-', '-', 0, '9', 'Pending', '2025-12-08 06:52:53'),
(65, '23106250082830', 'Narain Mathur', '9650994525', '2025-06-10T01:01', '2600000', '-', 0, '9', 'Pending', '2025-12-08 06:53:14'),
(66, '32911240033262', 'Barath Rengarajan', '9840134980', '2024-11-21T07:24', '-', '-', 0, '9', 'Pending', '2025-12-08 06:53:16'),
(67, '20404250004110', 'Mohamed sowhal Mostofa', '9864888834', '2025-04-08T10:09', '28500', '0', 0, '9', 'Pending', '2025-12-08 06:55:19'),
(68, '31608240064697', 'Padmanabhan Selvaraj', '9743212015', '2024-08-29T00:00', '506402', '0', 0, '9', 'Pending', '2025-12-08 06:55:24'),
(69, '23108240099516', 'ASHISH KUMAR VISHWAKARMA', '7701956165', '2024-08-21T18:20', '402568', '0', 0, '9', 'Pending', '2025-12-08 06:57:46'),
(70, '31207250008559', 'Somi Yadav', '8219592870', '2025-07-24T11:33', '134,000.00', '0', 0, '9', 'Pending', '2025-12-08 06:58:57'),
(71, '33207250057102', 'Anand Vishal  Ruchika Kejriwal', '9433139635', '2025-07-22T06:12', '0', '0', 0, '9', 'Pending', '2025-12-08 07:00:20'),
(72, '32110240030501', 'Prajula Sahu', '7999958039', '2025-10-15T01:42', '-', '-', 0, '9', 'Pending', '2025-12-08 07:04:25'),
(73, '31911240166154', 'Ram madhavrao Ghogare', '8483021212', '2024-11-22T04:47', '2605000', '00', 0, '9', 'Pending', '2025-12-08 07:05:21'),
(74, '33710240051076', 'Nenavath Hari Narayana', '9391381724', '2024-10-03T05:21', '0', '0', 0, '9', 'Pending', '2025-12-08 07:05:46'),
(75, '22911240085540', 'Nidharshan', '9787292940', '2025-10-06T16:00', ' 152,139.00', '0', 0, '9', 'Pending', '2025-12-08 07:06:09'),
(76, '31106250125575', 'NARESHBHAI PARMAR', '9510129193', '2025-06-30T10:59', '48000', '-', 0, '9', 'Pending', '2025-12-08 07:06:25'),
(77, '31908240117857', 'Nitin Patel', '9284922455', '2024-09-20T04:44', '279,994.00', '00', 0, '9', 'Pending', '2025-12-08 07:09:10'),
(78, '31601250000331', 'Abhaya Kumar Sarita deshmukh', '9900120026', '2025-01-01T07:31', '0', '0', 0, '9', 'Pending', '2025-12-08 07:10:15'),
(79, '22908240063086', 'Subramani', '8903367335', '2024-07-13T08:40', '709053', '-', 0, '9', 'Pending', '2025-12-08 07:10:33'),
(80, '31606250072908', 'Savitha b l', '9740831456', '2025-06-18T11:56', '7498000', '-', 0, '9', 'Pending', '2025-12-08 07:11:27'),
(81, '33203250016723', 'Sabnam Mahali', '9800058497', '2025-03-07T10:09', '20,78,285', '-', 0, '9', 'Pending', '2025-12-08 07:13:26'),
(82, '23105250068828', 'Debasish Dutta', '9810417923', '2025-03-05T00:15', '500,000.00', '0', 0, '9', 'Pending', '2025-12-08 07:13:35'),
(83, '31909240131781', 'Rahul Gupta', '8554013922', '2025-09-21T01:24', '-', '-', 0, '9', 'Pending', '2025-12-08 07:14:41'),
(84, '33207250058535', 'Pawan kumar', '7579417017', '2025-07-06T11:23', '385693', '0', 0, '9', 'Pending', '2025-12-08 07:15:56'),
(85, '22704250014812', 'VIKRAM KHAN', '8875377111', '2025-04-02T17:35', '-', '-', 0, '9', 'Pending', '2025-12-08 07:19:38'),
(86, '31608240062012', 'Afroz mujawar', '8660227634', '2024-08-18T00:00', '90310', '-', 0, '9', 'Pending', '2025-12-08 07:20:11'),
(87, '33206250044111', 'Mousumi mukherjee', '9739056674', '2025-06-13T08:15', '-', '-', 0, '9', 'Pending', '2025-12-08 07:20:14'),
(88, '30809240039292', 'SANJU KUMAR  SAINI', '9999499774', '2025-09-24T00:01', '0', '0', 0, '9', 'Pending', '2025-12-08 07:20:19'),
(89, '32407240021443', 'Chanda Pradhan', '6372344144', '2025-07-23T11:18', '20000', '0', 0, '9', 'Pending', '2025-12-08 07:20:44'),
(90, '31609240065846', 'Lakshmipathi Ravi', '9626307600', '2024-08-31T00:00', '1838528', '0', 0, '9', 'Pending', '2025-12-08 07:23:16'),
(91, '23110240125789', 'Manish verma Singhai khurd', '6307095763', '2025-10-15T05:46', '0', '0', 0, '9', 'Pending', '2025-12-08 07:23:48'),
(92, '31905250083992', 'Deenanath Mishra', '8983118479', '2025-05-22T17:19', '6400094.94', '0', 0, '9', 'Pending', '2025-12-08 07:26:08'),
(93, '32904250018341', 'Vediyappan', '9994494542', '2025-04-07T09:40', '296,000.00', '0', 0, '9', 'Pending', '2025-12-08 07:26:08'),
(94, '23704250027005', 'sumalatha', '8121864860', '2025-04-15T10:15', '3333000', '-', 0, '9', 'Pending', '2025-12-08 07:26:15'),
(95, '23105240059603', 'Geeta Patel', '7651843207', '2024-05-27T13:00', '-', '-', 0, '9', 'Pending', '2025-12-08 07:26:22'),
(96, '31907250131674', ' RAJESH HIRJI CHHEDA', '9820086466', '2025-07-29T04:43', '87500000', '-', 0, '9', 'Pending', '2025-12-08 07:27:15'),
(97, '31907250132403', 'ASIF ANSARI', '9323750513', '2025-07-30T01:43', '91930', '-', 0, '9', 'Pending', '2025-12-08 07:28:07'),
(98, '31907250113162', 'Mukesh Shantilal Thakkar', '9821360775', '2025-07-05T08:02', '-', '-', 0, '9', 'Pending', '2025-12-08 07:31:46'),
(99, '21507250019959', 'BIJU K P', '9611909039', '2025-07-17T13:40', '-', '-', 0, '9', 'Pending', '2025-12-08 07:33:56'),
(100, '32707250050525', 'HASTIRAM KUMBHARAM', '9950553381', '2025-07-07T06:30', '0', '0', 0, '9', 'Pending', '2025-12-08 07:36:31'),
(101, '21504250012231', 'RAJEENA K R', '9526190453', '2025-04-21T10:00', '-', '-', 0, '9', 'Pending', '2025-12-08 07:41:24'),
(102, '33104250043812', 'AMRESH KUMAR', '8707802271', '2025-04-12T10:20', '0', '0', 0, '9', 'Pending', '2025-12-08 07:41:24'),
(103, '31605250060054', 'Krishnamurthy R', '7676531681', '2025-05-20T11:08', '43000', '00', 0, '9', 'Pending', '2025-12-08 07:41:31'),
(104, '20807250052675', 'Anshu', '9818289236', '2025-07-30T11:01', '18500', '0', 0, '9', 'Pending', '2025-12-08 07:41:43'),
(105, '33201250005027', 'Tapan kayal', '9230112218', '2025-01-20T04:56', '-', '-', 0, '9', 'Pending', '2025-12-08 07:45:06'),
(106, '33703250012155', 'Balakrishnaiah A', '7550678888', '2025-03-27T12:32', '0', '0', 0, '9', 'Pending', '2025-12-08 07:45:20'),
(107, '31306250040102', 'RAVINDER KUMAR KUSHALANI', '9717485252', '2025-06-13T00:35', '5000000', '0', 0, '9', 'Pending', '2025-12-08 07:45:32'),
(108, '33207250060274', 'Sarma Ferdous', '8167860664', '2025-07-31T01:10', '96300', '0', 0, '9', 'Pending', '2025-12-08 07:48:27'),
(109, '31903250048229', 'Veena Gawade', '9324343889', '2025-03-20T09:00', '-', '-', 0, '9', 'Pending', '2025-12-08 07:49:10'),
(110, '22905250039548', 'RAMU S', '8524975222', '2025-05-09T09:05', '3814704', '00', 0, '9', 'Pending', '2025-12-08 07:49:29'),
(111, '32910240030102', 'Sri kumar', '9619383338', '2024-10-16T06:38', '-', '-', 0, '9', 'Pending', '2025-12-08 07:50:18'),
(112, '21504250011516', 'Ansil Muhammed', '9072255223', '2025-04-21T11:30', '0', '0', 0, '9', 'Pending', '2025-12-08 07:52:11'),
(113, '33707250033701', 'Munawar Sultana', '9866949260', '2025-07-31T04:44', '67919', '0', 0, '9', 'Pending', '2025-12-08 07:52:56'),
(114, '31605250056468', 'Ashok Kumar K', '9986043838', '2025-05-12T11:41', '-', '-', 0, '9', 'Pending', '2025-12-08 07:54:24'),
(115, '32106250018533', 'Manoj mewada', '6265152906', '2025-06-22T06:27', '37000', '0', 0, '9', 'Pending', '2025-12-08 07:55:14'),
(116, '33705250019191', 'Kurapati Venkata Ranga Rao', '9820541899', '2025-05-10T04:55', '10224970775', 'IDFB0000001', 0, '9', 'Pending', '2025-12-08 07:55:26'),
(117, '31611240095648', 'Sharanamegha B Kotumachagi', '9482983999', '2024-11-19T00:17', '2322916', '0', 0, '9', 'Pending', '2025-12-08 07:57:31'),
(118, '23405250007054', 'Krishna kumar singh', '9000035594', '2025-05-06T11:45', '-', '-', 0, '9', 'Pending', '2025-12-08 07:57:35'),
(119, '31106250121081', 'AYUSHI PATEL', '9924040668', '2025-06-24T05:53', '9187', '0', 0, '9', 'Pending', '2025-12-08 07:59:57'),
(120, '33107250076722', '	PRIYANSHU KUMAR', '7253053265', '2025-07-13T01:21', '50380', '00', 0, '9', 'Pending', '2025-12-08 08:00:50'),
(121, '20210240039667', 'Rajesh Kumar', '7829640669', '2024-09-29T01:01', '-', '-', 0, '9', 'Pending', '2025-12-08 08:04:46'),
(122, '31908240112142', '	JATIN HARISH CHAUHAN', '7977640013', '2024-08-08T02:43', '90500', '00', 0, '9', 'Pending', '2025-12-08 08:05:15'),
(123, '31604250047936', 'Abhishek Murali krishna', '7829060695', '2025-03-23T09:30', '0', '0', 0, '9', 'Pending', '2025-12-08 08:11:09'),
(124, '31105250089943', 'HIMANSHUBHAI VORA', '9408044493', '2025-05-07T13:39', '0', '0', 0, '9', 'Pending', '2025-12-08 08:13:45'),
(125, '31104250083405', 'RATILALBHAI VASAVA', '9638555630', '2025-04-26T04:49', '0', '0', 0, '9', 'Pending', '2025-12-08 08:16:44'),
(126, '31609240068653', '	Herwin Soul Winner', '9886897191', '2024-08-31T00:00', '128200', '00', 0, '9', 'Pending', '2025-12-08 08:16:50'),
(127, '33204250025068', 'Madhumita Sarkar', '9051958468', '2025-04-09T02:08', '-', '-', 0, '9', 'Pending', '2025-12-08 08:17:11'),
(128, '21504250012062', 'BAIKEES 	RIYAS', '7559971445', '2025-04-21T10:00', '0', '0', 0, '9', 'Pending', '2025-12-08 08:20:34'),
(129, '21505250013664', 'MOBEESH V', '9745085881', '2025-04-28T09:01', '-', '-', 0, '9', 'Pending', '2025-12-08 08:22:31'),
(130, '31112250246646', 'VAlVI SOMNATH', '6353176552', '2025-12-02T07:22', '47,200.00', '6.34', 0, '1', 'Pending', '2025-12-08 11:30:01'),
(131, '31112250246548', ' BHAVIKABEN RAJPUROHIT', '6351484335', '2025-12-02T07:15', '13124', '-', 0, '5', 'Pending', '2025-12-09 04:58:09'),
(132, '31112250248346', 'ABHISHEK TRIVEDI', '9099609828', '2025-12-05T12:31', '15000', '-', 0, '5', 'Pending', '2025-12-09 05:01:40'),
(133, '31112250250103', ' NARESH GAMIT', '9913817466', '2025-12-07T04:22', '8927', '-', 0, '5', 'Pending', '2025-12-09 05:04:48'),
(134, '31112250248793', 'ARUNBHAI MAVSHI', '9638839226', '2025-12-05T10:35', '5,950.00', ' 1,950.00', 0, '7', 'Pending', '2025-12-09 05:05:27'),
(135, '31112230179455', 'VIKASBHAI PATIL', '9825440992', '2023-12-25T00:00', '32300', '16410.72', 0, '6', 'Pending', '2025-12-09 05:12:38'),
(136, '31112250247761', 'GAMIT ISHAK JALUBHAI', '7572834410', '2025-12-04T00:52', '599', '0', 0, '6', 'Pending', '2025-12-09 05:43:11'),
(137, '31112250249682', 'RAHUL SANJAY MARATHE', '9106375510', '2025-12-06T08:35', '3500', '0', 0, '6', 'Pending', '2025-12-09 05:47:59'),
(138, '31112250250671', 'RAHUL KRISHNA', '9558387111', '2025-12-08T05:45', '10030.30', '0', 0, '6', 'Pending', '2025-12-09 06:08:08'),
(139, '30508250050711', 'Nilu Kumari', '7255001795', '2025-08-05T07:02', '99500', '-', 0, '9', 'Pending', '2025-12-09 08:36:31'),
(140, '20407250008479', 'Sayed Mazhirul Hussain', '9678651959', '2025-05-07T07:00', '1575000', '-', 0, '9', 'Pending', '2025-12-09 08:37:52'),
(141, '22910250086682', 'S.Rathinavel', '9677364599', '2025-10-19T11:00', '15298041.45', '-', 0, '9', 'Pending', '2025-12-09 08:39:18'),
(142, '23107250110054', 'PUNEET WALIA', '9311739397', '2025-07-17T08:32', '5300000', '-', 0, '9', 'Pending', '2025-12-09 08:40:16'),
(143, '23110250153756', 'SANJAY KUMAR KANNOJIA', '9453487985', '2025-09-29T05:20', '8032000', '-', 0, '9', 'Pending', '2025-12-09 08:41:18'),
(144, '23111250177113', 'Safeek Husain', '9129216908', '2025-11-24T05:11', '1113000', '-', 0, '9', 'Pending', '2025-12-09 08:42:12'),
(145, '30210250015968', 'Devi purna', '9866608008', '2025-10-13T07:11', '100000', '-', 0, '9', 'Pending', '2025-12-09 08:43:07'),
(146, '31110250215547', 'SHILPABEN GAMIT', '9638519119', '2025-10-23T12:05', '410900', '-', 0, '9', 'Pending', '2025-12-09 08:45:24'),
(147, '31510250025492', 'R V mohanan', '9447397189', '2025-10-08T12:21', '860000', '-', 0, '9', 'Pending', '2025-12-09 08:46:17'),
(148, '31910250192852', 'DIGAMBER VIJAY PHALAK', '9370568872', '2025-10-14T01:45', '50256223', '-', 0, '9', 'Pending', '2025-12-09 08:47:31'),
(149, '33110250149530', 'VINITA KHANDELWAL', '8076658304', '2025-10-27T07:33', '6560000', '-', 0, '9', 'Pending', '2025-12-09 08:48:28'),
(150, '33711250054658', 'a babu', '9885800073', '2025-11-16T06:54', ' 6405000', '-', 0, '9', 'Pending', '2025-12-09 08:49:29'),
(151, '22911250095782', 'S.Rathinavel', '9677364599', '2025-10-19T11:00', '15298041.45', '-', 0, '9', 'Pending', '2025-12-09 10:23:20'),
(152, '31112250251532', 'GAMIT BHAVANIBHAI ROSHNI', '7698868156', '2025-12-09T12:32', '4,000.00', '-', 0, '7', 'Pending', '2025-12-10 05:36:24'),
(153, '33705250021537', 'Satyanarayana Prasad', '9492522089', '2025-05-25T03:45', '2912500', '-', 0, '9', 'Pending', '2025-12-11 13:43:26'),
(154, '31112250251243', ' MADHVIBEN GAMIT', '9327402791', '2025-12-11T05:20', '16690', '-', 0, '9', 'Pending', '2025-12-12 11:32:33'),
(155, '31103230031628', 'BAKULBHAI RANCHIBHAI CHAUDHARY', '9979345043', '2023-03-18T11:56', '50,000.00', '50,000.00', 0, '2', 'Pending', '2025-12-13 08:04:29'),
(156, '31112250254230', 'DASARATHBHAI PARMAR', '9427168849', '2025-12-12T04:34', '88,857', ' 10,080', 0, '5', 'Pending', '2025-12-15 07:07:19'),
(157, '31112250254411', ' RASHIKBHAI GAMIT', '7041526610', '2025-12-13T09:42', '21000', '-', 0, '5', 'Pending', '2025-12-15 07:08:56'),
(158, '31112250254811', 'GAMIT SAPNIL', '9313450923', '2025-12-13T09:54', ' 29,649', '10,029.65', 0, '5', 'Pending', '2025-12-15 07:10:09'),
(159, '21112250034007', 'Jagdish j Gamit', '9913156484', '2025-12-10T16:30', '59,999.00', '0', 0, '6', 'Pending', '2025-12-15 11:43:07'),
(160, '31107250126624', 'PATEL DILIP', '9909537341', '2025-07-02T01:00', '22,997.00', ' 19,999.00', 0, '1', 'Pending', '2025-12-15 12:01:10'),
(161, '31107250132731', 'GANESH PATEL', '7990674013', '2025-07-10T10:12', '6,000.00', ' 5,999.00', 0, '1', 'Pending', '2025-12-15 12:05:21'),
(162, '31107250145186', 'MANILAL PATEL', '7984866719', '2025-07-25T07:44', '19,800.00', '-', 0, '1', 'Pending', '2025-12-15 12:11:54'),
(163, '21107250016409', 'KINJAL G Vaghasiya', '8160212957', '2025-06-20T11:59', '10,997.00', '-', 0, '1', 'Pending', '2025-12-16 06:18:32'),
(164, '31112250256632', 'PRIYA VALVI', '6354109629', '2025-12-15T02:22', '44000', '11077.71', 0, '5', 'Pending', '2025-12-16 07:29:36'),
(165, '31105250086235', 'KAMLESHKUMAR PAL', '7390829445', '2025-05-01T10:10', ' 7,098.00', ' 6,599.00', 0, '6', 'Pending', '2025-12-17 12:36:35'),
(166, '31106250118876', 'DIVYA JADAV', '9638859693', '2025-06-21T03:08', '4,147.00', '-', 0, '1', 'Pending', '2025-12-18 05:49:57'),
(167, '31106250106781', 'KRISHNADAS PATIL', '9687927666', '2025-06-02T04:02', '45,000.00', '17,987.14', 0, '1', 'Pending', '2025-12-18 06:10:51'),
(168, '31106250106510', 'KHUSHAL SHARMA', '7990087238', '2025-06-01T05:14', '29,560.00', '11,075.82', 0, '1', 'Pending', '2025-12-18 06:34:59'),
(169, '31112250255744', 'GAMIT MEHUL', '9327866723', '2025-12-14T12:59', '22,436.00', '00', 0, '8', 'Pending', '2025-12-18 08:29:49'),
(170, '31112250250946', 'ARJUNBHAI VIKRAMBHAI', '6353704134', '2025-12-08T04:41', '5000', '3,609.00', 0, '8', 'Pending', '2025-12-18 08:44:12');

-- --------------------------------------------------------

--
-- Table structure for table `c_bank_data`
--

CREATE TABLE `c_bank_data` (
  `id` int(11) NOT NULL,
  `comply_order_id` int(11) NOT NULL,
  `bank_id` int(11) NOT NULL,
  `account_number` varchar(200) NOT NULL,
  `ifsc_code` varchar(200) NOT NULL,
  `account_holder` varchar(200) NOT NULL,
  `release_amount` varchar(200) NOT NULL,
  `remarks` varchar(200) DEFAULT '-'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `domain_data`
--

CREATE TABLE `domain_data` (
  `id` int(11) NOT NULL,
  `c_id` int(11) NOT NULL,
  `police_id` int(11) NOT NULL,
  `fraud_type` varchar(100) NOT NULL,
  `n_id` int(11) NOT NULL,
  `s_id` int(11) NOT NULL,
  `domain_id` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `mobile` varchar(255) DEFAULT 'false',
  `status` varchar(200) NOT NULL DEFAULT 'Pending'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ipdr`
--

CREATE TABLE `ipdr` (
  `id` int(11) NOT NULL,
  `c_id` varchar(200) NOT NULL,
  `police_id` varchar(200) NOT NULL,
  `notice_id` varchar(200) DEFAULT NULL,
  `subject_id` varchar(200) DEFAULT NULL,
  `ip_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`ip_data`)),
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `mobile` varchar(200) NOT NULL DEFAULT 'false',
  `status` varchar(200) NOT NULL DEFAULT 'Pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `kyc`
--

CREATE TABLE `kyc` (
  `id` int(11) NOT NULL,
  `c_id` int(11) NOT NULL,
  `police_id` int(11) DEFAULT NULL,
  `subject_id` int(11) DEFAULT NULL,
  `notice_id` int(11) DEFAULT NULL,
  `type` varchar(100) DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `mobile` varchar(200) NOT NULL DEFAULT 'false',
  `status` varchar(200) NOT NULL DEFAULT 'Pending',
  `remarks` varchar(200) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kyc`
--

INSERT INTO `kyc` (`id`, `c_id`, `police_id`, `subject_id`, `notice_id`, `type`, `created_by`, `created_at`, `mobile`, `status`, `remarks`) VALUES
(1, 3, 1, 6, 1, 'KYC', 4, '2025-11-26 06:46:32', 'false', 'Pending', NULL),
(2, 3, 1, 2, 2, 'LIEN AMOUNT', 4, '2025-11-26 07:41:59', 'false', 'Pending', NULL),
(3, 4, 1, 6, 1, 'KYC', 4, '2025-11-26 08:02:42', 'false', 'Pending', NULL),
(4, 4, 1, 2, 2, 'LIEN AMOUNT', 4, '2025-11-26 08:33:35', 'false', 'Pending', NULL),
(5, 5, 2, 6, 1, 'KYC', 6, '2025-11-26 09:34:16', 'false', 'Pending', NULL),
(6, 5, 2, 2, 2, 'LIEN AMOUNT', 6, '2025-11-26 10:09:03', 'false', 'Pending', NULL),
(7, 6, 5, 2, 2, 'LIEN AMOUNT', 2, '2025-11-26 11:30:50', 'false', 'Pending', NULL),
(8, 7, 8, 2, 2, 'LIEN AMOUNT', 5, '2025-11-26 11:32:58', 'false', 'Pending', NULL),
(9, 16, 1, 6, 1, 'KYC', 4, '2025-11-26 11:53:36', 'false', 'Pending', NULL),
(10, 17, 9, 6, 1, 'KYC', 1, '2025-11-26 11:54:40', 'false', 'Pending', NULL),
(11, 8, 8, 2, 2, 'LIEN AMOUNT', 5, '2025-11-26 11:54:50', 'false', 'Pending', NULL),
(12, 9, 8, 2, 2, 'LIEN AMOUNT', 5, '2025-11-26 12:02:25', 'false', 'Pending', NULL),
(13, 10, 8, 2, 2, 'LIEN AMOUNT', 5, '2025-11-26 12:11:34', 'false', 'Pending', NULL),
(14, 11, 8, 2, 2, 'LIEN AMOUNT', 5, '2025-11-26 12:20:14', 'false', 'Pending', NULL),
(15, 9, 8, 6, 1, 'KYC', 5, '2025-11-27 06:12:04', 'false', 'Pending', NULL),
(16, 20, 8, 6, 1, 'KYC', 5, '2025-11-27 06:14:02', 'false', 'Pending', NULL),
(17, 32, 8, 6, 1, 'KYC', 5, '2025-11-27 10:52:32', 'false', 'Pending', NULL),
(18, 12, 8, 2, 2, 'LIEN AMOUNT', 5, '2025-11-28 10:59:44', 'false', 'Pending', NULL),
(19, 13, 8, 2, 2, 'LIEN AMOUNT', 5, '2025-11-28 11:07:28', 'false', 'Pending', NULL),
(20, 14, 8, 2, 2, 'LIEN AMOUNT', 5, '2025-11-28 11:09:31', 'false', 'Pending', NULL),
(21, 15, 8, 2, 2, 'LIEN AMOUNT', 5, '2025-11-28 11:12:36', 'false', 'Pending', NULL),
(22, 29, 8, 2, 2, 'LIEN AMOUNT', 5, '2025-11-28 11:14:46', 'false', 'Pending', NULL),
(23, 30, 8, 2, 2, 'LIEN AMOUNT', 5, '2025-11-28 11:19:21', 'false', 'Pending', NULL),
(24, 31, 8, 2, 2, 'LIEN AMOUNT', 5, '2025-11-28 11:24:16', 'false', 'Pending', NULL),
(25, 33, 1, 2, 2, 'LIEN AMOUNT', 4, '2025-12-01 06:20:29', 'false', 'Pending', NULL),
(26, 34, 8, 6, 1, 'KYC', 5, '2025-12-01 06:23:22', 'false', 'Pending', NULL),
(27, 34, 8, 2, 2, 'LIEN AMOUNT', 5, '2025-12-01 06:24:24', 'false', 'Pending', NULL),
(28, 33, 1, 6, 1, 'KYC', 4, '2025-12-01 06:26:53', 'false', 'Pending', NULL),
(29, 35, 8, 6, 1, 'KYC', 5, '2025-12-01 07:34:29', 'false', 'Pending', NULL),
(30, 35, 8, 2, 2, 'LIEN AMOUNT', 5, '2025-12-01 07:35:42', 'false', 'Pending', NULL),
(31, 36, 8, 6, 1, 'KYC', 5, '2025-12-01 07:43:33', 'false', 'Pending', NULL),
(32, 37, 8, 6, 1, 'KYC', 5, '2025-12-01 07:48:41', 'false', 'Pending', NULL),
(33, 38, 5, 6, 1, 'KYC', 2, '2025-12-02 10:34:22', 'false', 'Pending', NULL),
(34, 38, 5, 2, 2, 'LIEN AMOUNT', 2, '2025-12-02 10:56:36', 'false', 'Pending', NULL),
(35, 6, 5, 6, 1, 'KYC', 2, '2025-12-02 11:04:07', 'false', 'Pending', NULL),
(36, 39, 1, 2, 2, 'LIEN AMOUNT', 4, '2025-12-02 11:31:38', 'false', 'Pending', NULL),
(37, 40, 1, 6, 1, 'KYC', 4, '2025-12-02 12:17:44', 'false', 'Pending', NULL),
(38, 5, 2, 2, 2, 'LIEN AMOUNT', 6, '2025-12-03 05:12:28', 'false', 'Pending', NULL),
(39, 41, 2, 6, 1, 'KYC', 6, '2025-12-03 05:39:09', 'false', 'Pending', NULL),
(40, 42, 1, 6, 1, 'KYC', 4, '2025-12-03 05:54:32', 'false', 'Pending', NULL),
(41, 35, 8, 2, 2, 'LIEN AMOUNT', 5, '2025-12-03 07:40:31', 'false', 'Pending', NULL),
(42, 44, 4, 6, 1, 'KYC', 7, '2025-12-04 07:00:11', 'false', 'Pending', NULL),
(43, 44, 4, 6, 1, 'KYC', 7, '2025-12-04 07:09:39', 'false', 'Pending', NULL),
(44, 1, 5, 6, 1, 'KYC', 2, '2025-12-04 08:09:26', 'false', 'Pending', NULL),
(45, 1, 5, 2, 2, 'LIEN AMOUNT', 2, '2025-12-04 08:12:49', 'false', 'Pending', NULL),
(46, 17, 9, 6, 1, 'KYC', 1, '2025-12-05 06:58:49', 'false', 'Pending', NULL),
(47, 46, 10, 6, 1, 'KYC', 9, '2025-12-08 06:35:05', 'false', 'Pending', NULL),
(48, 47, 10, 6, 1, 'KYC', 8, '2025-12-08 06:35:26', 'false', 'Pending', NULL),
(49, 48, 10, 6, 1, 'KYC', 8, '2025-12-08 06:35:37', 'false', 'Pending', NULL),
(50, 51, 10, 6, 1, 'KYC', 8, '2025-12-08 06:37:09', 'false', 'Pending', NULL),
(51, 52, 10, 6, 1, 'KYC', 9, '2025-12-08 06:39:10', 'false', 'Pending', NULL),
(52, 49, 10, 6, 1, 'KYC', 8, '2025-12-08 06:40:13', 'false', 'Pending', NULL),
(53, 50, 10, 6, 1, 'KYC', 8, '2025-12-08 06:41:37', 'false', 'Pending', NULL),
(54, 53, 10, 6, 1, 'KYC', 8, '2025-12-08 06:42:17', 'false', 'Pending', NULL),
(55, 56, 10, 6, 1, 'KYC', 9, '2025-12-08 06:43:50', 'false', 'Pending', NULL),
(56, 55, 10, 6, 1, 'KYC', 8, '2025-12-08 06:46:09', 'false', 'Pending', NULL),
(57, 57, 10, 6, 1, 'KYC', 9, '2025-12-08 06:47:40', 'false', 'Pending', NULL),
(58, 54, 10, 6, 1, 'KYC', 8, '2025-12-08 06:48:44', 'false', 'Pending', NULL),
(59, 60, 10, 6, 1, 'KYC', 9, '2025-12-08 06:50:57', 'false', 'Pending', NULL),
(60, 58, 10, 6, 1, 'KYC', 8, '2025-12-08 06:53:12', 'false', 'Pending', NULL),
(61, 63, 10, 6, 1, 'KYC', 9, '2025-12-08 06:53:25', 'false', 'Pending', NULL),
(62, 59, 10, 6, 1, 'KYC', 8, '2025-12-08 06:54:09', 'false', 'Pending', NULL),
(63, 64, 10, 6, 1, 'KYC', 8, '2025-12-08 06:55:12', 'false', 'Pending', NULL),
(64, 61, 10, 6, 1, 'KYC', 8, '2025-12-08 06:55:40', 'false', 'Pending', NULL),
(65, 68, 10, 6, 1, 'KYC', 9, '2025-12-08 06:56:09', 'false', 'Pending', NULL),
(66, 62, 10, 6, 1, 'KYC', 8, '2025-12-08 06:57:09', 'false', 'Pending', NULL),
(67, 69, 10, 6, 1, 'KYC', 9, '2025-12-08 06:58:26', 'false', 'Pending', NULL),
(68, 65, 10, 6, 1, 'KYC', 8, '2025-12-08 06:59:17', 'false', 'Pending', NULL),
(69, 67, 10, 6, 1, 'KYC', 8, '2025-12-08 07:00:20', 'false', 'Pending', NULL),
(70, 66, 10, 6, 1, 'KYC', 8, '2025-12-08 07:03:12', 'false', 'Pending', NULL),
(71, 72, 10, 6, 1, 'KYC', 8, '2025-12-08 07:05:32', 'false', 'Pending', NULL),
(72, 74, 10, 6, 1, 'KYC', 9, '2025-12-08 07:06:40', 'false', 'Pending', NULL),
(73, 76, 10, 6, 1, 'KYC', 8, '2025-12-08 07:07:32', 'false', 'Pending', NULL),
(74, 71, 10, 6, 1, 'KYC', 8, '2025-12-08 07:08:12', 'false', 'Pending', NULL),
(75, 75, 10, 6, 1, 'KYC', 8, '2025-12-08 07:09:45', 'false', 'Pending', NULL),
(76, 80, 10, 6, 1, 'KYC', 8, '2025-12-08 07:12:42', 'false', 'Pending', NULL),
(77, 79, 10, 6, 1, 'KYC', 8, '2025-12-08 07:14:47', 'false', 'Pending', NULL),
(78, 81, 10, 6, 1, 'KYC', 8, '2025-12-08 07:15:24', 'false', 'Pending', NULL),
(79, 70, 10, 6, 1, 'KYC', 8, '2025-12-08 07:15:50', 'false', 'Pending', NULL),
(80, 82, 10, 6, 1, 'KYC', 8, '2025-12-08 07:17:33', 'false', 'Pending', NULL),
(81, 78, 10, 6, 1, 'KYC', 8, '2025-12-08 07:18:06', 'false', 'Pending', NULL),
(82, 84, 10, 6, 1, 'KYC', 9, '2025-12-08 07:18:35', 'false', 'Pending', NULL),
(83, 73, 10, 6, 1, 'KYC', 8, '2025-12-08 07:20:32', 'false', 'Pending', NULL),
(84, 86, 10, 6, 1, 'KYC', 9, '2025-12-08 07:20:53', 'false', 'Pending', NULL),
(85, 85, 10, 6, 1, 'KYC', 8, '2025-12-08 07:21:19', 'false', 'Pending', NULL),
(86, 88, 10, 6, 1, 'KYC', 8, '2025-12-08 07:21:53', 'false', 'Pending', NULL),
(87, 89, 10, 6, 1, 'KYC', 8, '2025-12-08 07:22:18', 'false', 'Pending', NULL),
(88, 77, 10, 6, 1, 'KYC', 8, '2025-12-08 07:23:33', 'false', 'Pending', NULL),
(89, 90, 10, 6, 1, 'KYC', 9, '2025-12-08 07:24:17', 'false', 'Pending', NULL),
(90, 91, 10, 6, 1, 'KYC', 8, '2025-12-08 07:25:38', 'false', 'Pending', NULL),
(91, 87, 10, 6, 1, 'KYC', 8, '2025-12-08 07:25:41', 'false', 'Pending', NULL),
(92, 74, 10, 6, 1, 'KYC', 8, '2025-12-08 07:26:38', 'false', 'Pending', NULL),
(93, 92, 10, 6, 1, 'KYC', 9, '2025-12-08 07:27:28', 'false', 'Pending', NULL),
(94, 91, 10, 6, 1, 'KYC', 8, '2025-12-08 07:27:51', 'false', 'Pending', NULL),
(95, 83, 10, 6, 1, 'KYC', 8, '2025-12-08 07:28:00', 'false', 'Pending', NULL),
(96, 95, 10, 6, 1, 'KYC', 8, '2025-12-08 07:28:10', 'false', 'Pending', NULL),
(97, 94, 10, 6, 1, 'KYC', 8, '2025-12-08 07:29:07', 'false', 'Pending', NULL),
(98, 66, 10, 6, 1, 'KYC', 8, '2025-12-08 07:29:54', 'false', 'Pending', NULL),
(99, 97, 10, 6, 1, 'KYC', 8, '2025-12-08 07:30:37', 'false', 'Pending', NULL),
(100, 96, 10, 6, 1, 'KYC', 8, '2025-12-08 07:32:08', 'false', 'Pending', NULL),
(101, 93, 10, 6, 1, 'KYC', 8, '2025-12-08 07:32:12', 'false', 'Pending', NULL),
(102, 98, 10, 6, 1, 'KYC', 8, '2025-12-08 07:36:09', 'false', 'Pending', NULL),
(103, 99, 10, 6, 1, 'KYC', 8, '2025-12-08 07:36:39', 'false', 'Pending', NULL),
(104, 100, 10, 6, 1, 'KYC', 8, '2025-12-08 07:39:31', 'false', 'Pending', NULL),
(105, 101, 10, 6, 1, 'KYC', 8, '2025-12-08 07:42:23', 'false', 'Pending', NULL),
(106, 104, 10, 6, 1, 'KYC', 9, '2025-12-08 07:42:55', 'false', 'Pending', NULL),
(107, 102, 10, 6, 1, 'KYC', 8, '2025-12-08 07:43:24', 'false', 'Pending', NULL),
(108, 103, 10, 6, 1, 'KYC', 8, '2025-12-08 07:43:31', 'false', 'Pending', NULL),
(109, 105, 10, 6, 1, 'KYC', 8, '2025-12-08 07:45:58', 'false', 'Pending', NULL),
(110, 107, 10, 6, 1, 'KYC', 9, '2025-12-08 07:46:29', 'false', 'Pending', NULL),
(111, 100, 10, 6, 1, 'KYC', 8, '2025-12-08 07:46:53', 'false', 'Pending', NULL),
(112, 108, 10, 6, 1, 'KYC', 9, '2025-12-08 07:49:22', 'false', 'Pending', NULL),
(113, 106, 10, 6, 1, 'KYC', 8, '2025-12-08 07:49:30', 'false', 'Pending', NULL),
(114, 111, 10, 6, 1, 'KYC', 8, '2025-12-08 07:51:19', 'false', 'Pending', NULL),
(115, 109, 10, 6, 1, 'KYC', 8, '2025-12-08 07:51:58', 'false', 'Pending', NULL),
(116, 113, 10, 6, 1, 'KYC', 9, '2025-12-08 07:53:51', 'false', 'Pending', NULL),
(117, 114, 10, 6, 1, 'KYC', 8, '2025-12-08 07:55:15', 'false', 'Pending', NULL),
(118, 112, 10, 6, 1, 'KYC', 8, '2025-12-08 07:55:47', 'false', 'Pending', NULL),
(119, 115, 10, 6, 1, 'KYC', 9, '2025-12-08 07:56:08', 'false', 'Pending', NULL),
(120, 98, 10, 6, 1, 'KYC', 8, '2025-12-08 07:57:19', 'false', 'Pending', NULL),
(121, 117, 10, 6, 1, 'KYC', 9, '2025-12-08 07:58:10', 'false', 'Pending', NULL),
(122, 118, 10, 6, 1, 'KYC', 8, '2025-12-08 07:58:44', 'false', 'Pending', NULL),
(123, 119, 10, 6, 1, 'KYC', 9, '2025-12-08 08:00:43', 'false', 'Pending', NULL),
(124, 118, 10, 6, 1, 'KYC', 8, '2025-12-08 08:01:28', 'false', 'Pending', NULL),
(125, 120, 10, 6, 1, 'KYC', 8, '2025-12-08 08:02:29', 'false', 'Pending', NULL),
(126, 121, 10, 6, 1, 'KYC', 8, '2025-12-08 08:05:53', 'false', 'Pending', NULL),
(127, 122, 10, 6, 1, 'KYC', 8, '2025-12-08 08:06:37', 'false', 'Pending', NULL),
(128, 123, 10, 6, 1, 'KYC', 8, '2025-12-08 08:12:11', 'false', 'Pending', NULL),
(129, 124, 10, 6, 1, 'KYC', 8, '2025-12-08 08:14:51', 'false', 'Pending', NULL),
(130, 126, 10, 6, 1, 'KYC', 8, '2025-12-08 08:18:09', 'false', 'Pending', NULL),
(131, 127, 10, 6, 1, 'KYC', 8, '2025-12-08 08:18:27', 'false', 'Pending', NULL),
(132, 125, 10, 6, 1, 'KYC', 8, '2025-12-08 08:19:01', 'false', 'Pending', NULL),
(133, 128, 10, 6, 1, 'KYC', 8, '2025-12-08 08:21:18', 'false', 'Pending', NULL),
(134, 129, 10, 6, 1, 'KYC', 8, '2025-12-08 08:23:20', 'false', 'Pending', NULL),
(135, 116, 10, 6, 1, 'KYC', 8, '2025-12-08 08:46:09', 'false', 'Pending', NULL),
(136, 111, 10, 6, 1, 'KYC', 8, '2025-12-08 09:23:51', 'false', 'Pending', NULL),
(137, 116, 10, 6, 1, 'KYC', 8, '2025-12-08 09:25:50', 'false', 'Pending', NULL),
(138, 121, 10, 6, 1, 'KYC', 8, '2025-12-08 09:27:18', 'false', 'Pending', NULL),
(139, 129, 10, 6, 1, 'KYC', 8, '2025-12-08 09:28:46', 'false', 'Pending', NULL),
(140, 130, 1, 6, 1, 'KYC', 4, '2025-12-08 11:30:58', 'false', 'Pending', NULL),
(141, 130, 1, 2, 2, 'LIEN AMOUNT', 4, '2025-12-08 11:33:27', 'false', 'Pending', NULL),
(142, 131, 8, 6, 1, 'KYC', 5, '2025-12-09 05:00:11', 'false', 'Pending', NULL),
(143, 132, 8, 6, 1, 'KYC', 5, '2025-12-09 05:03:09', 'false', 'Pending', NULL),
(144, 133, 8, 6, 1, 'KYC', 5, '2025-12-09 05:08:42', 'false', 'Pending', NULL),
(145, 134, 2, 6, 1, 'KYC', 6, '2025-12-09 05:10:39', 'false', 'Pending', NULL),
(146, 134, 2, 2, 2, 'LIEN AMOUNT', 6, '2025-12-09 05:14:29', 'false', 'Pending', NULL),
(147, 135, 3, 6, 1, 'KYC', 3, '2025-12-09 05:21:12', 'false', 'Pending', NULL),
(148, 136, 3, 6, 1, 'KYC', 3, '2025-12-09 05:45:11', 'false', 'Pending', NULL),
(149, 137, 3, 6, 1, 'KYC', 3, '2025-12-09 05:51:08', 'false', 'Pending', NULL),
(150, 138, 3, 6, 1, 'KYC', 3, '2025-12-09 06:10:29', 'false', 'Pending', NULL),
(151, 85, 10, 6, 1, 'KYC', 8, '2025-12-09 07:41:56', 'false', 'Pending', NULL),
(152, 55, 10, 6, 1, 'KYC', 8, '2025-12-09 08:22:25', 'false', 'Pending', NULL),
(153, 66, 10, 6, 1, 'KYC', 8, '2025-12-09 08:37:56', 'false', 'Pending', NULL),
(154, 76, 10, 6, 1, 'KYC', 8, '2025-12-09 08:39:50', 'false', 'Pending', NULL),
(155, 81, 10, 6, 1, 'KYC', 8, '2025-12-09 08:42:20', 'false', 'Pending', NULL),
(156, 127, 10, 6, 1, 'KYC', 8, '2025-12-09 09:01:15', 'false', 'Pending', NULL),
(157, 129, 10, 6, 1, 'KYC', 8, '2025-12-09 09:03:52', 'false', 'Pending', NULL),
(158, 140, 10, 6, 1, 'KYC', 8, '2025-12-09 09:54:13', 'false', 'Pending', NULL),
(159, 139, 10, 6, 1, 'KYC', 8, '2025-12-09 09:55:11', 'false', 'Pending', NULL),
(160, 141, 10, 6, 1, 'KYC', 8, '2025-12-09 09:58:43', 'false', 'Pending', NULL),
(161, 145, 10, 6, 1, 'KYC', 8, '2025-12-09 10:01:44', 'false', 'Pending', NULL),
(162, 144, 10, 6, 1, 'KYC', 8, '2025-12-09 10:02:54', 'false', 'Pending', NULL),
(163, 146, 10, 6, 1, 'KYC', 8, '2025-12-09 10:04:06', 'false', 'Pending', NULL),
(164, 143, 10, 6, 1, 'KYC', 8, '2025-12-09 10:06:34', 'false', 'Pending', NULL),
(165, 141, 10, 6, 1, 'KYC', 8, '2025-12-09 10:09:00', 'false', 'Pending', NULL),
(166, 149, 10, 6, 1, 'KYC', 8, '2025-12-09 10:11:38', 'false', 'Pending', NULL),
(167, 150, 10, 6, 1, 'KYC', 8, '2025-12-09 10:12:44', 'false', 'Pending', NULL),
(168, 140, 10, 6, 1, 'KYC', 8, '2025-12-09 10:16:07', 'false', 'Pending', NULL),
(169, 142, 10, 6, 1, 'KYC', 8, '2025-12-09 10:17:59', 'false', 'Pending', NULL),
(170, 151, 10, 6, 1, 'KYC', 8, '2025-12-09 10:25:45', 'false', 'Pending', NULL),
(171, 147, 10, 6, 1, 'KYC', 8, '2025-12-09 11:03:06', 'false', 'Pending', NULL),
(172, 148, 10, 6, 1, 'KYC', 8, '2025-12-09 11:28:29', 'false', 'Pending', NULL),
(173, 152, 2, 6, 1, 'KYC', 6, '2025-12-10 05:37:49', 'false', 'Pending', NULL),
(174, 119, 10, 6, 1, 'KYC', 8, '2025-12-11 13:12:26', 'false', 'Pending', NULL),
(175, 153, 10, 6, 1, 'KYC', 8, '2025-12-11 13:44:56', 'false', 'Pending', NULL),
(176, 154, 10, 6, 1, 'KYC', 8, '2025-12-12 11:34:59', 'false', 'Pending', NULL),
(177, 155, 5, 2, 2, 'LIEN AMOUNT', 2, '2025-12-13 08:06:38', 'false', 'Pending', NULL),
(178, 156, 8, 6, 1, 'KYC', 5, '2025-12-15 07:33:47', 'false', 'Pending', NULL),
(180, 157, 8, 6, 1, 'KYC', 5, '2025-12-15 07:45:13', 'false', 'Pending', NULL),
(181, 158, 8, 6, 1, 'KYC', 5, '2025-12-15 07:47:01', 'false', 'Pending', NULL),
(182, 158, 8, 2, 2, 'LIEN AMOUNT', 5, '2025-12-15 07:49:20', 'false', 'Pending', NULL),
(183, 156, 8, 2, 2, 'LIEN AMOUNT', 5, '2025-12-15 07:51:39', 'false', 'Pending', NULL),
(184, 160, 1, 6, 1, 'KYC', 4, '2025-12-15 12:02:46', 'false', 'Pending', NULL),
(185, 161, 1, 6, 1, 'KYC', 4, '2025-12-15 12:09:28', 'false', 'Pending', NULL),
(186, 162, 1, 6, 1, 'KYC', 4, '2025-12-15 12:17:18', 'false', 'Pending', NULL),
(187, 164, 8, 6, 1, 'KYC', 5, '2025-12-16 08:11:03', 'false', 'Pending', NULL),
(188, 164, 8, 2, 2, 'LIEN AMOUNT', 5, '2025-12-16 08:12:55', 'false', 'Pending', NULL),
(189, 163, 1, 6, 1, 'KYC', 4, '2025-12-16 09:29:13', 'false', 'Pending', NULL),
(190, 161, 1, 2, 2, 'LIEN AMOUNT', 4, '2025-12-16 09:49:04', 'false', 'Pending', NULL),
(191, 160, 1, 2, 2, 'LIEN AMOUNT', 4, '2025-12-16 09:53:26', 'false', 'Pending', NULL),
(192, 165, 3, 6, 1, 'KYC', 3, '2025-12-17 12:38:08', 'false', 'Pending', NULL),
(193, 165, 3, 2, 2, 'LIEN AMOUNT', 3, '2025-12-17 12:42:31', 'false', 'Pending', NULL),
(194, 166, 1, 6, 1, 'KYC', 4, '2025-12-18 06:01:03', 'false', 'Pending', NULL),
(195, 166, 1, 6, 1, 'KYC', 4, '2025-12-18 06:06:26', 'false', 'Pending', NULL),
(196, 167, 1, 6, 1, 'KYC', 4, '2025-12-18 06:12:31', 'false', 'Pending', NULL),
(197, 167, 1, 2, 2, 'LIEN AMOUNT', 4, '2025-12-18 06:31:18', 'false', 'Pending', NULL),
(198, 168, 1, 6, 1, 'KYC', 4, '2025-12-18 06:38:26', 'false', 'Pending', NULL),
(199, 169, 4, 6, 1, 'KYC', 7, '2025-12-18 08:32:58', 'false', 'Pending', NULL),
(200, 170, 4, 6, 1, 'KYC', 7, '2025-12-18 08:46:25', 'false', 'Pending', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `logs`
--

CREATE TABLE `logs` (
  `id` int(11) NOT NULL,
  `uid` int(11) NOT NULL,
  `pid` int(11) NOT NULL,
  `ip_address` varchar(220) NOT NULL,
  `in_out` varchar(100) NOT NULL DEFAULT 'in',
  `time_stamp` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `logs`
--

INSERT INTO `logs` (`id`, `uid`, `pid`, `ip_address`, `in_out`, `time_stamp`) VALUES
(1, 3, 6, '160.250.173.164', 'in', '2025-11-25 19:27:11'),
(2, 2, 2, '103.234.162.129', 'in', '2025-11-26 05:47:00'),
(3, 2, 2, '103.234.162.129', 'in', '2025-11-26 05:48:15'),
(4, 2, 2, '103.78.200.218', 'in', '2025-11-26 05:55:17'),
(5, 4, 1, '103.234.162.129', 'in', '2025-11-26 06:01:22'),
(6, 8, 9, '49.14.166.54', 'in', '2025-11-26 06:32:12'),
(7, 8, 9, '49.14.166.54', 'out', '2025-11-26 01:02:22'),
(8, 3, 6, '49.14.166.54', 'in', '2025-11-26 06:32:41'),
(9, 3, 6, '49.14.166.54', 'out', '2025-11-26 01:02:51'),
(10, 9, 9, '49.14.166.54', 'in', '2025-11-26 06:33:11'),
(11, 9, 9, '49.14.166.54', 'out', '2025-11-26 01:03:40'),
(12, 4, 1, '49.14.166.54', 'in', '2025-11-26 06:34:12'),
(13, 4, 1, '103.234.162.129', 'in', '2025-11-26 07:34:45'),
(14, 4, 1, '49.14.166.54', 'in', '2025-11-26 07:37:52'),
(15, 3, 6, '152.59.33.177', 'in', '2025-11-26 09:15:19'),
(16, 3, 6, '152.59.33.177', 'out', '2025-11-26 03:45:51'),
(17, 4, 1, '152.59.33.177', 'in', '2025-11-26 09:16:24'),
(18, 6, 7, '103.234.162.129', 'in', '2025-11-26 09:20:40'),
(19, 6, 7, '103.234.162.129', 'in', '2025-11-26 09:22:21'),
(20, 6, 7, '103.234.162.129', 'out', '2025-11-26 03:53:07'),
(21, 6, 7, '103.234.162.129', 'in', '2025-11-26 09:23:23'),
(22, 9, 9, '103.234.162.129', 'in', '2025-11-26 09:28:53'),
(23, 4, 1, '103.234.162.129', 'in', '2025-11-26 09:45:48'),
(24, 1, 3, '103.234.162.129', 'in', '2025-11-26 09:57:27'),
(25, 4, 1, '152.58.36.50', 'in', '2025-11-26 10:09:29'),
(26, 4, 1, '152.59.32.10', 'in', '2025-11-26 10:10:09'),
(27, 4, 1, '152.59.32.10', 'in', '2025-11-26 10:11:18'),
(28, 4, 1, '152.59.32.10', 'in', '2025-11-26 10:12:38'),
(29, 9, 9, '103.234.162.129', 'in', '2025-11-26 10:58:46'),
(30, 9, 9, '103.234.162.129', 'out', '2025-11-26 05:36:05'),
(31, 8, 9, '103.234.162.129', 'in', '2025-11-26 11:06:09'),
(32, 2, 2, '103.78.200.218', 'in', '2025-11-26 11:13:59'),
(33, 1, 3, '103.234.162.129', 'in', '2025-11-26 11:14:52'),
(34, 5, 5, '103.234.162.129', 'in', '2025-11-26 11:19:38'),
(35, 9, 9, '103.234.162.129', 'in', '2025-11-26 11:20:05'),
(36, 4, 1, '103.234.162.129', 'in', '2025-11-26 11:30:41'),
(37, 9, 9, '103.234.162.129', 'out', '2025-11-26 06:11:22'),
(38, 3, 6, '103.234.162.129', 'in', '2025-11-26 11:41:33'),
(39, 3, 6, '103.234.162.129', 'out', '2025-11-26 06:11:40'),
(40, 3, 6, '103.234.162.129', 'in', '2025-11-26 11:41:44'),
(41, 3, 6, '103.234.162.129', 'out', '2025-11-26 06:11:48'),
(42, 8, 9, '103.234.162.129', 'in', '2025-11-26 11:41:53'),
(43, 4, 1, '103.234.162.129', 'in', '2025-11-26 11:47:06'),
(44, 8, 9, '103.234.162.129', 'out', '2025-11-26 06:28:50'),
(45, 4, 1, '103.234.162.129', 'in', '2025-11-26 11:58:56'),
(46, 6, 7, '103.78.200.218', 'in', '2025-11-26 12:03:19'),
(47, 4, 1, '103.234.162.129', 'out', '2025-11-26 06:35:42'),
(48, 9, 9, '103.234.162.129', 'in', '2025-11-26 12:05:47'),
(49, 9, 9, '103.234.162.129', 'out', '2025-11-26 06:48:18'),
(50, 4, 1, '103.234.162.129', 'in', '2025-11-26 12:18:26'),
(51, 5, 5, '103.234.162.129', 'out', '2025-11-26 06:50:54'),
(52, 4, 1, '152.58.36.68', 'in', '2025-11-26 12:54:50'),
(53, 5, 5, '152.59.37.111', 'in', '2025-11-26 16:22:52'),
(54, 5, 5, '152.59.37.111', 'out', '2025-11-26 10:55:28'),
(55, 8, 9, '103.78.200.218', 'in', '2025-11-27 04:42:07'),
(56, 8, 9, '152.58.37.84', 'in', '2025-11-27 04:46:39'),
(57, 8, 9, '103.234.162.129', 'in', '2025-11-27 04:59:54'),
(58, 8, 9, '103.234.162.129', 'in', '2025-11-27 05:08:34'),
(59, 4, 1, '152.58.36.68', 'in', '2025-11-27 05:16:33'),
(60, 8, 9, '103.234.162.129', 'out', '2025-11-26 23:49:47'),
(61, 5, 5, '103.234.162.129', 'in', '2025-11-27 05:20:11'),
(62, 4, 1, '152.59.33.211', 'out', '2025-11-26 23:50:22'),
(63, 4, 1, '103.234.162.129', 'in', '2025-11-27 05:25:31'),
(64, 4, 1, '103.234.162.129', 'in', '2025-11-27 05:32:38'),
(65, 5, 5, '103.234.162.129', 'in', '2025-11-27 06:07:47'),
(66, 5, 5, '103.234.162.129', 'out', '2025-11-27 00:38:37'),
(67, 5, 5, '103.234.162.129', 'in', '2025-11-27 06:08:41'),
(68, 4, 1, '103.234.162.129', 'in', '2025-11-27 06:37:11'),
(69, 4, 1, '103.234.162.129', 'in', '2025-11-27 07:42:36'),
(70, 6, 7, '103.78.200.218', 'in', '2025-11-27 07:52:13'),
(71, 1, 3, '103.234.162.129', 'in', '2025-11-27 08:12:28'),
(72, 9, 9, '103.234.162.129', 'in', '2025-11-27 10:47:13'),
(73, 5, 5, '103.234.162.129', 'in', '2025-11-27 10:47:42'),
(74, 5, 5, '103.234.162.129', 'in', '2025-11-27 11:30:13'),
(75, 4, 1, '103.234.162.129', 'in', '2025-11-27 11:32:38'),
(76, 5, 5, '152.59.33.62', 'in', '2025-11-27 11:49:45'),
(77, 5, 5, '103.234.162.129', 'in', '2025-11-27 12:29:29'),
(78, 5, 5, '160.250.173.164', 'in', '2025-11-27 13:22:57'),
(79, 5, 5, '152.59.35.202', 'in', '2025-11-28 08:03:13'),
(80, 5, 5, '103.234.162.129', 'in', '2025-11-28 10:55:48'),
(81, 9, 9, '103.234.162.129', 'in', '2025-11-28 11:02:20'),
(82, 5, 5, '152.59.36.247', 'in', '2025-11-28 11:04:02'),
(83, 4, 1, '103.234.162.129', 'in', '2025-11-28 11:05:01'),
(84, 5, 5, '103.234.162.129', 'out', '2025-11-28 06:11:24'),
(85, 2, 2, '103.78.200.218', 'in', '2025-11-29 10:55:40'),
(86, 4, 1, '103.234.162.129', 'in', '2025-11-29 11:12:56'),
(87, 4, 1, '103.234.162.129', 'in', '2025-11-29 11:31:58'),
(88, 5, 5, '103.234.162.129', 'in', '2025-11-29 11:45:11'),
(89, 5, 5, '103.234.162.129', 'out', '2025-11-29 06:17:02'),
(90, 2, 2, '103.234.162.129', 'in', '2025-11-29 11:47:09'),
(91, 4, 1, '103.234.162.129', 'in', '2025-12-01 06:02:39'),
(92, 5, 5, '103.234.162.129', 'in', '2025-12-01 06:21:20'),
(93, 5, 5, '103.234.162.129', 'in', '2025-12-01 07:32:38'),
(94, 5, 5, '103.234.162.129', 'in', '2025-12-01 07:40:50'),
(95, 5, 5, '103.234.162.129', 'out', '2025-12-01 02:10:59'),
(96, 2, 2, '103.234.162.129', 'in', '2025-12-01 07:41:03'),
(97, 5, 5, '103.234.162.129', 'in', '2025-12-01 10:45:37'),
(98, 5, 5, '103.234.162.129', 'out', '2025-12-01 05:16:04'),
(99, 2, 2, '103.234.162.129', 'in', '2025-12-01 10:46:12'),
(100, 5, 5, '103.234.162.129', 'in', '2025-12-01 11:09:57'),
(101, 5, 5, '103.234.162.129', 'in', '2025-12-01 11:25:44'),
(102, 6, 7, '27.97.218.167', 'in', '2025-12-01 11:34:04'),
(103, 9, 9, '103.234.162.129', 'in', '2025-12-01 11:36:25'),
(104, 3, 6, '160.250.172.184', 'in', '2025-12-01 13:46:33'),
(105, 8, 9, '160.250.172.184', 'in', '2025-12-01 15:02:14'),
(106, 8, 9, '160.250.172.184', 'out', '2025-12-01 09:33:06'),
(107, 7, 8, '160.250.172.184', 'in', '2025-12-01 15:03:36'),
(108, 3, 6, '160.250.172.184', 'in', '2025-12-01 17:46:38'),
(109, 3, 6, '160.250.173.175', 'in', '2025-12-01 18:46:23'),
(110, 5, 5, '160.250.172.179', 'in', '2025-12-01 18:57:58'),
(111, 3, 6, '160.250.172.179', 'in', '2025-12-01 19:22:01'),
(112, 3, 6, '160.250.172.179', 'out', '2025-12-01 13:54:57'),
(113, 3, 6, '160.250.172.182', 'in', '2025-12-01 19:31:45'),
(114, 3, 6, '152.58.37.28', 'in', '2025-12-02 05:42:57'),
(115, 3, 6, '152.58.37.28', 'out', '2025-12-02 00:13:02'),
(116, 3, 6, '152.58.37.28', 'in', '2025-12-02 05:43:06'),
(117, 2, 2, '103.78.200.218', 'in', '2025-12-02 10:25:15'),
(118, 3, 6, '103.234.162.129', 'in', '2025-12-02 10:54:32'),
(119, 4, 1, '103.234.162.129', 'in', '2025-12-02 11:05:21'),
(120, 4, 1, '103.234.162.129', 'in', '2025-12-02 11:41:50'),
(121, 3, 6, '103.234.162.129', 'in', '2025-12-02 12:25:03'),
(122, 3, 6, '152.59.32.120', 'in', '2025-12-03 04:48:04'),
(123, 3, 6, '152.59.32.120', 'in', '2025-12-03 04:48:05'),
(124, 3, 6, '103.234.162.129', 'in', '2025-12-03 05:08:15'),
(125, 6, 7, '103.78.200.218', 'in', '2025-12-03 05:08:33'),
(126, 4, 1, '103.234.162.129', 'in', '2025-12-03 05:41:44'),
(127, 4, 1, '103.234.162.129', 'in', '2025-12-03 05:57:59'),
(128, 6, 7, '103.78.200.218', 'in', '2025-12-03 06:08:21'),
(129, 6, 7, '103.234.162.129', 'in', '2025-12-03 06:09:20'),
(130, 4, 1, '103.234.162.129', 'in', '2025-12-03 06:29:51'),
(131, 5, 5, '103.234.162.129', 'in', '2025-12-03 06:29:58'),
(132, 4, 1, '103.234.162.129', 'in', '2025-12-03 07:00:08'),
(133, 6, 7, '103.78.200.218', 'in', '2025-12-03 07:00:16'),
(134, 4, 1, '103.234.162.129', 'in', '2025-12-03 07:10:51'),
(135, 6, 7, '103.234.162.129', 'out', '2025-12-03 01:49:47'),
(136, 3, 6, '103.234.162.129', 'in', '2025-12-03 07:20:45'),
(137, 5, 5, '152.59.35.247', 'in', '2025-12-03 07:39:25'),
(138, 2, 2, '103.78.200.218', 'in', '2025-12-03 09:44:59'),
(139, 2, 2, '103.78.200.218', 'in', '2025-12-03 11:26:20'),
(140, 5, 5, '103.234.162.129', 'in', '2025-12-04 06:20:53'),
(141, 7, 8, '103.78.200.218', 'in', '2025-12-04 06:52:36'),
(142, 1, 3, '103.234.162.129', 'in', '2025-12-04 07:13:35'),
(143, 7, 8, '103.78.200.218', 'out', '2025-12-04 01:49:59'),
(144, 2, 2, '103.78.200.218', 'in', '2025-12-04 07:54:54'),
(145, 3, 6, '160.250.172.175', 'in', '2025-12-04 13:27:16'),
(146, 3, 6, '160.250.172.175', 'out', '2025-12-04 07:58:11'),
(147, 3, 6, '160.250.172.175', 'in', '2025-12-04 13:29:26'),
(148, 3, 6, '160.250.172.175', 'in', '2025-12-04 14:09:31'),
(149, 6, 7, '49.14.134.26', 'in', '2025-12-04 16:16:38'),
(150, 1, 3, '103.234.162.129', 'in', '2025-12-05 05:49:25'),
(151, 7, 8, '103.78.200.218', 'in', '2025-12-05 05:50:28'),
(152, 1, 3, '103.234.162.129', 'in', '2025-12-05 06:47:54'),
(153, 3, 6, '103.234.162.129', 'in', '2025-12-05 10:03:23'),
(154, 3, 6, '103.234.162.129', 'in', '2025-12-05 11:30:08'),
(155, 6, 7, '103.234.162.233', 'in', '2025-12-05 11:49:30'),
(156, 3, 6, '103.234.162.129', 'in', '2025-12-05 11:59:55'),
(157, 2, 2, '103.234.162.233', 'in', '2025-12-05 12:03:22'),
(158, 3, 6, '103.234.162.129', 'out', '2025-12-05 06:34:22'),
(159, 6, 7, '103.234.162.129', 'in', '2025-12-05 12:04:36'),
(160, 6, 7, '103.234.162.129', 'in', '2025-12-06 09:51:47'),
(161, 3, 6, '160.250.172.175', 'in', '2025-12-07 14:54:55'),
(162, 3, 6, '160.250.172.175', 'out', '2025-12-07 09:25:07'),
(163, 6, 7, '160.250.172.175', 'in', '2025-12-07 14:55:16'),
(164, 6, 7, '160.250.172.175', 'out', '2025-12-07 09:25:47'),
(165, 9, 9, '160.250.172.175', 'in', '2025-12-07 14:55:52'),
(166, 9, 9, '160.250.172.175', 'out', '2025-12-07 09:26:10'),
(167, 3, 6, '160.250.172.175', 'in', '2025-12-07 14:56:14'),
(168, 3, 6, '160.250.172.175', 'out', '2025-12-07 09:45:57'),
(169, 6, 7, '160.250.172.175', 'in', '2025-12-07 15:16:02'),
(170, 6, 7, '152.59.35.65', 'in', '2025-12-07 16:26:29'),
(171, 2, 2, '103.234.162.233', 'in', '2025-12-08 05:40:57'),
(172, 9, 9, '103.234.162.129', 'in', '2025-12-08 05:42:40'),
(173, 2, 2, '103.234.162.233', 'out', '2025-12-08 00:12:51'),
(174, 9, 9, '103.234.162.129', 'out', '2025-12-08 00:15:25'),
(175, 3, 6, '103.234.162.129', 'in', '2025-12-08 05:45:30'),
(176, 3, 6, '103.234.162.129', 'in', '2025-12-08 05:47:48'),
(177, 3, 6, '103.234.162.233', 'in', '2025-12-08 06:02:28'),
(178, 10, 4, '103.234.162.129', 'in', '2025-12-08 06:13:11'),
(179, 9, 9, '152.59.35.21', 'in', '2025-12-08 06:20:59'),
(180, 9, 9, '152.59.35.21', 'out', '2025-12-08 00:51:31'),
(181, 9, 9, '152.59.35.21', 'in', '2025-12-08 06:21:54'),
(182, 3, 6, '49.14.166.95', 'in', '2025-12-08 06:21:58'),
(183, 3, 6, '49.14.166.95', 'out', '2025-12-08 00:52:28'),
(184, 3, 6, '49.14.166.95', 'in', '2025-12-08 06:22:34'),
(185, 3, 6, '49.14.166.95', 'in', '2025-12-08 06:22:35'),
(186, 8, 9, '152.59.35.21', 'in', '2025-12-08 06:24:15'),
(187, 8, 9, '103.234.162.129', 'in', '2025-12-08 06:25:20'),
(188, 3, 6, '49.14.166.95', 'out', '2025-12-08 00:56:18'),
(189, 8, 9, '49.14.166.95', 'in', '2025-12-08 06:26:29'),
(190, 8, 9, '49.14.134.204', 'in', '2025-12-08 06:31:32'),
(191, 9, 9, '103.234.162.129', 'in', '2025-12-08 06:32:08'),
(192, 4, 1, '103.234.162.129', 'in', '2025-12-08 06:34:01'),
(193, 4, 1, '103.234.162.129', 'out', '2025-12-08 01:04:36'),
(194, 3, 6, '103.234.162.129', 'in', '2025-12-08 06:35:09'),
(195, 3, 6, '103.234.162.129', 'out', '2025-12-08 01:07:23'),
(196, 8, 9, '103.234.162.129', 'in', '2025-12-08 06:37:45'),
(197, 8, 9, '27.97.220.230', 'in', '2025-12-08 06:38:38'),
(198, 8, 9, '27.97.220.230', 'in', '2025-12-08 06:42:53'),
(199, 10, 4, '103.234.162.129', 'out', '2025-12-08 01:13:23'),
(200, 8, 9, '103.234.162.129', 'in', '2025-12-08 06:43:43'),
(201, 8, 9, '103.234.162.129', 'out', '2025-12-08 01:13:50'),
(202, 8, 9, '103.234.162.129', 'in', '2025-12-08 06:43:56'),
(203, 8, 9, '103.234.162.129', 'in', '2025-12-08 06:50:04'),
(204, 8, 9, '103.234.162.129', 'in', '2025-12-08 07:11:16'),
(205, 8, 9, '103.234.162.129', 'in', '2025-12-08 08:03:12'),
(206, 8, 9, '27.97.220.230', 'in', '2025-12-08 08:29:53'),
(207, 8, 9, '27.97.220.230', 'in', '2025-12-08 08:32:49'),
(208, 8, 9, '103.234.162.129', 'in', '2025-12-08 08:45:07'),
(209, 8, 9, '49.14.165.94', 'in', '2025-12-08 09:00:46'),
(210, 8, 9, '49.14.166.42', 'in', '2025-12-08 09:14:37'),
(211, 8, 9, '49.14.166.79', 'in', '2025-12-08 09:20:25'),
(212, 8, 9, '103.234.162.129', 'in', '2025-12-08 11:11:23'),
(213, 8, 9, '103.234.162.129', 'out', '2025-12-08 05:44:05'),
(214, 4, 1, '103.234.162.129', 'in', '2025-12-08 11:27:49'),
(215, 8, 9, '103.234.162.233', 'in', '2025-12-08 11:43:41'),
(216, 8, 9, '103.234.162.129', 'in', '2025-12-08 13:43:09'),
(217, 5, 5, '103.234.162.129', 'in', '2025-12-09 04:56:48'),
(218, 6, 7, '103.234.162.233', 'in', '2025-12-09 05:04:25'),
(219, 9, 9, '103.234.162.129', 'in', '2025-12-09 05:08:29'),
(220, 9, 9, '103.234.162.129', 'out', '2025-12-08 23:39:30'),
(221, 3, 6, '103.234.162.129', 'in', '2025-12-09 05:09:34'),
(222, 6, 7, '103.234.162.233', 'in', '2025-12-09 05:19:32'),
(223, 4, 1, '103.234.162.129', 'in', '2025-12-09 05:51:01'),
(224, 3, 6, '103.234.162.129', 'out', '2025-12-09 00:43:39'),
(225, 8, 9, '103.234.162.129', 'in', '2025-12-09 06:13:49'),
(226, 6, 7, '103.78.200.218', 'out', '2025-12-09 00:46:28'),
(227, 8, 9, '103.78.200.218', 'in', '2025-12-09 06:16:37'),
(228, 2, 2, '103.78.200.218', 'in', '2025-12-09 06:46:45'),
(229, 8, 9, '103.78.200.218', 'in', '2025-12-09 07:34:28'),
(230, 3, 6, '152.58.36.189', 'in', '2025-12-09 07:35:59'),
(231, 8, 9, '103.234.162.129', 'in', '2025-12-09 07:36:03'),
(232, 8, 9, '103.234.162.129', 'out', '2025-12-09 02:26:59'),
(233, 8, 9, '103.234.162.129', 'in', '2025-12-09 08:20:24'),
(234, 8, 9, '103.234.162.129', 'in', '2025-12-09 08:25:24'),
(235, 5, 5, '103.234.162.129', 'in', '2025-12-09 08:32:29'),
(236, 5, 5, '103.234.162.129', 'out', '2025-12-09 03:04:10'),
(237, 8, 9, '103.234.162.129', 'in', '2025-12-09 08:35:23'),
(238, 8, 9, '103.234.162.129', 'in', '2025-12-09 09:52:44'),
(239, 9, 9, '103.234.162.129', 'in', '2025-12-09 10:59:01'),
(240, 9, 9, '103.234.162.129', 'out', '2025-12-09 05:30:54'),
(241, 8, 9, '103.234.162.129', 'in', '2025-12-09 11:01:05'),
(242, 8, 9, '103.234.162.129', 'in', '2025-12-09 11:01:49'),
(243, 8, 9, '103.234.162.129', 'in', '2025-12-09 11:08:50'),
(244, 6, 7, '49.14.120.25', 'in', '2025-12-10 05:34:23'),
(245, 8, 9, '103.234.162.129', 'in', '2025-12-10 05:38:08'),
(246, 3, 6, '152.59.37.153', 'in', '2025-12-10 06:13:25'),
(247, 3, 6, '152.59.37.153', 'in', '2025-12-10 06:13:26'),
(248, 3, 6, '152.59.37.153', 'out', '2025-12-10 00:43:45'),
(249, 8, 9, '152.59.33.7', 'in', '2025-12-10 06:14:08'),
(250, 8, 9, '103.78.200.218', 'in', '2025-12-10 06:37:12'),
(251, 3, 6, '152.59.37.250', 'in', '2025-12-10 10:34:57'),
(252, 3, 6, '152.59.33.7', 'in', '2025-12-10 10:34:58'),
(253, 8, 9, '106.205.236.136', 'in', '2025-12-11 13:07:35'),
(254, 8, 9, '106.205.236.136', 'out', '2025-12-11 07:42:58'),
(255, 8, 9, '106.205.236.136', 'in', '2025-12-11 13:41:22'),
(256, 8, 9, '106.205.236.136', 'out', '2025-12-11 08:30:41'),
(257, 8, 9, '106.216.108.146', 'in', '2025-12-12 11:31:35'),
(258, 8, 9, '106.216.108.146', 'out', '2025-12-12 06:05:39'),
(259, 2, 2, '103.78.200.218', 'in', '2025-12-12 12:06:44'),
(260, 2, 2, '103.78.200.218', 'in', '2025-12-13 07:27:16'),
(261, 2, 2, '103.78.200.218', 'in', '2025-12-13 08:02:44'),
(262, 2, 2, '103.78.200.218', 'in', '2025-12-13 12:16:17'),
(263, 8, 9, '103.234.162.129', 'in', '2025-12-15 05:50:24'),
(264, 8, 9, '103.234.162.129', 'in', '2025-12-15 06:53:56'),
(265, 8, 9, '103.234.162.129', 'out', '2025-12-15 01:41:21'),
(266, 5, 5, '103.234.162.129', 'in', '2025-12-15 07:11:41'),
(267, 9, 9, '103.234.162.129', 'in', '2025-12-15 07:26:03'),
(268, 5, 5, '103.234.162.129', 'out', '2025-12-15 02:22:21'),
(269, 3, 6, '103.234.162.129', 'in', '2025-12-15 11:41:59'),
(270, 4, 1, '103.234.162.129', 'in', '2025-12-15 11:59:31'),
(271, 3, 6, '160.250.173.191', 'in', '2025-12-15 13:10:10'),
(272, 3, 6, '160.250.173.191', 'in', '2025-12-15 14:03:08'),
(273, 4, 1, '103.234.162.129', 'in', '2025-12-16 06:16:01'),
(274, 3, 6, '103.234.162.129', 'in', '2025-12-16 06:53:45'),
(275, 5, 5, '103.234.162.129', 'in', '2025-12-16 07:27:50'),
(276, 5, 5, '103.234.162.129', 'in', '2025-12-16 08:07:43'),
(277, 6, 7, '27.97.221.20', 'in', '2025-12-16 08:12:37'),
(278, 5, 5, '103.234.162.129', 'out', '2025-12-16 02:46:16'),
(279, 4, 1, '103.234.162.129', 'in', '2025-12-16 09:28:19'),
(280, 1, 3, '103.234.162.129', 'in', '2025-12-16 11:03:36'),
(281, 1, 3, '49.14.164.90', 'in', '2025-12-16 11:36:46'),
(282, 1, 3, '103.234.162.129', 'in', '2025-12-17 05:24:13'),
(283, 1, 3, '103.234.162.129', 'out', '2025-12-17 00:20:47'),
(284, 1, 3, '103.234.162.129', 'in', '2025-12-17 05:50:56'),
(285, 1, 3, '103.234.162.129', 'out', '2025-12-17 00:33:42'),
(286, 8, 9, '103.234.162.129', 'in', '2025-12-17 06:04:50'),
(287, 8, 9, '103.234.162.129', 'out', '2025-12-17 00:39:53'),
(288, 1, 3, '103.234.162.129', 'in', '2025-12-17 06:10:05'),
(289, 1, 3, '49.14.145.21', 'in', '2025-12-17 07:58:10'),
(290, 3, 6, '103.234.162.129', 'in', '2025-12-17 12:23:45'),
(291, 3, 6, '103.234.162.129', 'in', '2025-12-17 12:23:46'),
(292, 2, 2, '103.78.200.218', 'in', '2025-12-17 12:58:15'),
(293, 2, 2, '103.78.200.218', 'in', '2025-12-18 05:32:33'),
(294, 4, 1, '103.234.162.129', 'in', '2025-12-18 05:47:48'),
(295, 4, 1, '103.234.162.129', 'in', '2025-12-18 06:08:39'),
(296, 4, 1, '103.234.162.129', 'in', '2025-12-18 06:22:02'),
(297, 7, 8, '103.78.200.218', 'in', '2025-12-18 08:27:24'),
(298, 6, 7, '103.78.200.218', 'in', '2025-12-18 09:59:56'),
(299, 3, 6, '103.234.162.129', 'in', '2025-12-18 10:03:05'),
(300, 6, 7, '103.78.200.218', 'in', '2025-12-18 10:18:23'),
(301, 2, 2, '103.78.200.218', 'in', '2025-12-18 12:30:56');

-- --------------------------------------------------------

--
-- Table structure for table `nodel_officer`
--

CREATE TABLE `nodel_officer` (
  `id` int(11) NOT NULL,
  `bank_name` varchar(200) NOT NULL,
  `email_id` varchar(200) NOT NULL,
  `time_stamp` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `nodel_officer`
--

INSERT INTO `nodel_officer` (`id`, `bank_name`, `email_id`, `time_stamp`) VALUES
(1, 'Abhyudaya Co-operative Bank', 'secretarial@abhyudayabank.net', '2025-01-12 04:07:00'),
(2, 'ADARNIYA P. D. PATILSAHEB SAHAKARI BANK LTD', 'null', '2025-01-12 04:07:00'),
(3, 'Adarsh Co-operative Bank Ltd', 'dinesh.prajapat@acbl.in;hv.singh@acbl.in;jayendra.suthar@acbl.in', '2025-01-12 04:07:00'),
(4, 'ADARSH MAHILA NAGARI SAHAKARI BANK LTD AURANGABAD', 'null', '2025-01-12 04:07:00'),
(5, 'AIRPAY', 'customerservice@airpay.co.in;shishir.shah@airpay.co.in;dispute@airpay.co.in;payout@airpay.co.in', '2025-01-12 04:07:00'),
(6, 'Airtel Payments Bank', 'fraud.reporting@airtelbank.com;apbitsupport@airtelbank.com;nodal.gujarat@airtel.com;saurabh.sikka@airtelbank.com;tanish.khandelwal@airtelbank.com;tanish.khandelwal@airtelbank.com', '2025-01-12 04:07:00'),
(7, 'Akhand Anand Co. Op. Bank Ltd.', 'info@aacbl.in;katargambranch@aacbl.in;support@aacbl.in', '2025-01-12 04:07:00'),
(8, 'Amazon India', 'police-inquiries@amazon.com;agasaloni@amazon.com;ankursha@amazon.com;ruksanab@amazon.com;cert-escalations@amazon.com;cert@amazon.com', '2025-01-12 04:07:00'),
(9, 'Amazon Pay', 'police-inquiries@amazon.com', '2025-01-12 04:07:00'),
(10, 'AMBAJOGAI PEOPLES CO OP BANK LTD', 'null', '2025-01-12 04:07:00'),
(11, 'AMBARNATH JAIHIND CO OP BANK', 'null', '2025-01-12 04:07:00'),
(12, 'American Express', 'AEBCNodalOfficer@aexp.com', '2025-01-12 04:07:00'),
(13, 'Amreli Jilla Madhyastha Sahakari Bank Ltd.', 'ajmsbank@yahoo.co.in', '2025-01-12 04:07:00'),
(14, 'AMRELI JILLA MADHYASTHA SAHKARI BANK.', 'ajmsbank@yahoo.co.in', '2025-01-12 04:07:00'),
(15, 'ANDAMAN &amp; NICOBAR STATE COOPERATIVE BANK', 'info@anscbank.in;anscb.and@nic.in;anscb-edp.and@nic.in;pblanscb@rediffmail.com', '2025-01-12 04:07:00'),
(16, 'Andhra Pradesh Grameena Vikas Bank', 'pragathibank@apgb.in;apgbdit@apgb.in', '2025-01-12 04:07:00'),
(17, 'Andhra Pragathi Grameena Bank', 'pragathibank@apgb.in', '2025-01-12 04:07:00'),
(18, 'APNA SAHAKARI BANK LTD.', 'corporateoffice@apnabank.co.in', '2025-01-12 04:07:00'),
(19, 'Aryavart Bank', 'complaints.gba@aryavartbank-rrb.com', '2025-01-12 04:07:00'),
(20, 'Assam Gramin Vikash Bank', 'agvbank@yahoo.co.in; hoagb@agvb.co.in', '2025-01-12 04:07:00'),
(21, 'ASSOCIATE CO OP BANK LTD', 'associatebank_surat@yahoo.co.in', '2025-01-12 04:07:00'),
(317, 'ASSOCIATE CO-OPERATIVE BANK', 'associatebank_surat@yahoo.co.in', '2025-01-12 04:07:00'),
(22, 'ATOM', 'anil.jadhav@atomtech.in;kalpesh.bhalia@atomtech.in;rcu@atomtech.in', '2025-01-12 04:07:00'),
(23, 'AU Bank', 'centralriskunit@aubank.in;dheeraj.rana@aubank.in;Notice_liabilitiesops@aubank.in;cru@aubank.in', '2025-01-12 04:07:00'),
(24, 'Axis Bank', 'Statutory.Notice@axisbank.com;shahibaug.operationshead@axisbank.com;nodal.officer@axisbank.com;nodal.officer@axisbank.com;pno@axisbank.com;suraj.mehta@axisbank.com;Circlenodalofficer.Gujaratwest@axisb', '2025-01-12 04:07:00'),
(25, 'BAJAJ ALLIANZ GENERAL INSURANCE', 'bagichelp@bajajallianz.co.in;vikas.bijlani@bajajfinserv.in;Amit.oulkar@bajajfinserv.in;vikas.bijlani@bajajfinserv.in', '2025-01-12 04:07:00'),
(26, 'Bajaj Finance Ltd.', 'ketki.barhanpure@bajajfinserv.in;legalnotices@bajajfinance.in;avinash.kayasth@bajajfinserv.in', '2025-01-12 04:07:00'),
(27, 'BALOTRA URBAN CO OPERATIVE BANK LTD.', 'bucbblt@balotraurbanbank.in', '2025-01-12 04:07:00'),
(28, 'Bandhan Bank', 'debshankar.roy@bandhanbank.com;saikat.sengupta@bandhanbank.com;santosh.gupta@bandhanbank.com;ch.ahmedabad@bandhanbank.com;bh.ahmedabad@bandhanbank.com;LEA.notices@bandhanbank.com', '2025-01-12 04:07:00'),
(29, 'Bank of America', 'null', '2025-01-12 04:07:00'),
(30, 'Bank of Baroda (Credit card)', 'crm@bobfinancial.com;Neha.Sethi@bobfinancial.com', '2025-01-12 04:07:00'),
(31, 'Bank of Baroda (Including Vijaya Bank and Dena Bank)', 'ps.gujarat@bankofbaroda.com;it.gujarat@bankofbaroda.com;cybercrime.bcc@bankofbaroda.co.in;akash.saxena@bankofbaroda.co.in', '2025-01-12 04:07:00'),
(32, 'Bank of India', 'Ho.starshakti@bankofindia.co.in;Ahmedabad.Security@bankofindia.co.in;zo.ahmedabad@bankofindia.co.in;frmd.ho@bankofindia.co.in;Ahmedabad.god@bankofindia.co.in;Support.MobileApps@bankofindia.co.in;Ahmed', '2025-01-12 04:07:00'),
(33, 'Bank of Maharashtra', 'ritc_ahe@mahabank.co.in;bom-iru@mahabank.co.in;dgmgb@mahabank.co.in;cmgb@mahabank.co.in; bomlawenforcement@mahabank.co.in;dgmgb@mahabank.co.in;cyberpreventionunit@mahabank.co.in;cyberpreventioncell@ma', '2025-01-12 04:07:00'),
(34, 'Barclays Bank PLC', 'paresh.tamhankar@barclayscorp.com', '2025-01-12 04:07:00'),
(35, 'Baroda Gujarat Gramin Bank', 'complaints@barodagujaratrrb.co.in;ho@barodagujaratrrb.co.in;ropata@barodagujaratrrb.co.in;rosura@barodagujaratrrb.co.in;rovado@barodagujaratrrb.co.in;rovals@barodagujaratrrb.co.in;romehs@barodagujarat', '2025-01-12 04:07:00'),
(36, 'Baroda Rajasthan Kshetriya Gramin Bank', 'ho@barodarajasthanrrb.co.in;operations.ho@barodarajasthanrrb.co.in;it.ho@barodarajasthanrrb.co.in;UPI@barodarajasthanrrb.co.in', '2025-01-12 04:07:00'),
(37, 'Baroda U.P. Bank', 'ho@barodauprrb.co.in', '2025-01-12 04:07:00'),
(38, 'BASSEIN CATHOLIC CO-OP BANK LTD', 'customerservice@bccb.co.in', '2025-01-12 04:07:00'),
(39, 'BHADRADRI CO OPERATIVE URBAN BANK LTD', 'ho@bhadradribank.com', '2025-01-12 04:07:00'),
(40, 'Bharat Co-operative Bank (M) Ltd', 'NodalOfficer@bharatbank.co.in', '2025-01-12 04:07:00'),
(41, 'Bharat Pe', 'support@bharatpe.com;shubham@bharatpe.com;frm@bharatpe.com;legal_support@bharatpe.com;pg@bharatpe.in', '2025-01-12 04:07:00'),
(42, 'BHARAT PETROLEUM CORPORATION LIMITED', 'kshitijmidha@bharatpetroleum.in;deshpandesm@bharatpetroleum.in', '2025-01-12 04:07:00'),
(324, 'BHAVNAGAR DISTRICT CO-OPERATIVE BANK LTD', 'null', '2025-01-12 04:07:00'),
(43, 'BHILWARA URBAN COOPERATIVE BANK LTD', 'null', '2025-01-12 04:07:00'),
(44, 'BHOPAL CO-OPERATIVE CENTRAL BANK LTD', 'info@bccbank.in;cbsbopal.mp@bccbank.in', '2025-01-12 04:07:00'),
(45, 'Bigbasket', 'ishita.mehrotra@bigbasket.com;customerservice@bigbasket.com', '2025-01-12 04:07:00'),
(46, 'Billdesk', 'nodal@billdesk.com;bankalerts@billdesk.com;ahmdops@billdesk.com;sharvil@billdesk.com;sharvil@billdesk.com;nodal.i4c@billdesk.com', '2025-01-12 04:07:00'),
(47, 'Bombay Mercantile Co-operative Bank Ltd.', 'banksifsccode@gmail.com', '2025-01-12 04:07:00'),
(48, 'BUYUCOIN', 'null', '2025-01-12 04:07:00'),
(49, 'Canara Bank (including Syndicate Bank)', 'blrccp@canarabank.com;atmcb1321@canarabank.com;meenaranishami@canarabank.com;horeconimps@canarabank.com;hodmsimps@canarabank.com;is4imps@canarabank.com;hops4@canarabank.com;hopsg@canarabank.com;hodbsi', '2025-01-12 04:07:00'),
(50, 'Capital Small Finance Bank Limited', 'customerrelations@capitalbank.co.in;mail@capitalbank.co.in', '2025-01-12 04:07:00'),
(51, 'Cashfree', 'support@cashfree.com;dispute@cashfree.com;cybercell@cashfree.com;aftab.alam@cashfree.com', '2025-01-12 04:07:00'),
(52, 'Catholic Syrian Bank LTD. (CSB)', 'branchservice@csb.co.in;frm@csb.co.in', '2025-01-12 04:07:00'),
(53, 'Central Bank of India', 'operahmezo@centralbank.co.in;cmitahmezo@centralbank.co.in;cmcyberportal@centralbank.co.in;atmbo@centralbank.co.in;zccahmezo@centralbank.co.in', '2025-01-12 04:07:00'),
(54, 'CHAITANYA GODAVARI GRAMEENA BANK', 'null', '2025-01-12 04:07:00'),
(55, 'CHATTISGARH GRAMIN BANK)', 'care@cgbank.in', '2025-01-12 04:07:00'),
(56, 'Chhattisgarh Gramin Bank', 'care@cgbank.in', '2025-01-12 04:07:00'),
(320, 'Chhattisgarh Rajya Gramin Bank (CRGB)', 'care@cgbank.in', '2025-01-12 04:07:00'),
(57, 'Citi Bank', 'regionalnodalofficer.south@citi.com;statutorycourtnotices@citi.com;frankle.john@citi.com;Statutory.myrtle@axisbank.com', '2025-01-12 04:07:00'),
(58, 'CITIBANK CORPORATE', 'null', '2025-01-12 04:07:00'),
(59, 'Citizens Co operative Bank Ltd.', 'investccb@citizensbankrajkot.co.in', '2025-01-12 04:07:00'),
(60, 'City Union Bank', 'cub101@cityunionbank.in;principalofficer@cityunionbank.in;baghavathy.n@cityunionbank.in;inspection@cityunionbank.in;frmalert@cityunionbank.in;bhawanishankarsoni@cityunionbank.in;frmalert.help@cityunio', '2025-01-12 04:07:00'),
(61, 'Coastal Local Area Bank', 'coastalho@coastalbank.in', '2025-01-12 04:07:00'),
(62, 'COINDCX', 'legal@coindcx.com;satyan.kapur@coindcx.com', '2025-01-12 04:07:00'),
(63, 'CRED', 'grievanceofficer@cred.club;risk.team@cred.club;Risk@cred.club;Support@cred.club;feedback@cred.club', '2025-01-12 04:07:00'),
(64, 'Croma', 'customersupport@croma.com;Aishwarya.Hadkar@croma.com;dhananjay.patil@croma.com;cyberfraud@croma.com;aquilina.fernandes@croma.com;rakesh.shinde@croma.com', '2025-01-12 04:07:00'),
(65, 'Dakshin Bihar Gramin Bank', 'enquiry@dbgb.co.in;robhabhua@dbgb.co.in;ro3005@dbgb.co.in;ro7427@dbgb.co.in;hoitd@dbgb.co.in', '2025-01-12 04:07:00'),
(66, 'DBS Bank (Including Lakshmi Vilas Bank)', 'digitalbankin@dbs.com;customercareindia@dbs.com;Cyberassist@dbs.com;dbsnodalofficer@dbs.com;customercareindia@dbs.com;dbsincbops@dbs.com;Stalin.lakshmanan@lvbank.in;ganeshpandis@dbs.com;chandrashekhar', '2025-01-12 04:07:00'),
(67, 'DCB Bank (Development Credit Bank)', 'srinivas.s@dcbbank.com;cir@dcbbank.com;shankar.kalumula@dcbbbank.com;Rajendar.gaddam@dcbbbank.com;frm@dcbbank.com;chetanbahl@dcbbank.com', '2025-01-12 04:07:00'),
(68, 'Deogiri Nagari Sahakari Bank Ltd. Aurangabad.', 'admindept@deogiribank.com;info@deogiribank.com;hr@deogiribank.com;debitcards@deogiribank.com', '2025-01-12 04:07:00'),
(69, 'Deutsche Bank', 'report.fraud@list.db.com;customer.care@db.com;ram.kumar@db.com;prasanna.subramanian@db.com', '2025-01-12 04:07:00'),
(70, 'Dhanera Mercantile Co Op Bank Ltd', 'dmcb.ho@dmcbank.in', '2025-01-12 04:07:00'),
(71, 'Dhani Pay', 'ops.risk@dhanipay.in;vrsabnis@dhanipay.in', '2025-01-12 04:07:00'),
(72, 'Dhanlaxmi Bank', 'customer.complaint@dhanbank.co.in;rajesh.purushothaman@dhanbank.co.in', '2025-01-12 04:07:00'),
(73, 'DOMBIVILI NAGARIK SAHAKARI BANK', 'enquiry@dnsb.co.in', '2025-01-12 04:07:00'),
(74, 'DREAMPLUG PAYTECH SOLUTIONS PVT LTD', 'null', '2025-01-12 04:07:00'),
(75, 'Ease Buzz', 'support@easebuzz.in;fraud.alert@easebuzz.in', '2025-01-12 04:07:00'),
(76, 'EPAYNOW', 'grievance@epaynow.in;support@epaynow.in', '2025-01-12 04:07:00'),
(77, 'Equitas Bank', 'ramanr3@equitasbank.com;nodalofficer@equitasbank.com;pno@equitasbank.com;regulatorynotices@equitasbank.com;nitin.kaul@equitasbank.com', '2025-01-12 04:07:00'),
(78, 'Eroute Technologies Private LIMITED', 'contact@eroute.in;care@eroute.in;nodal@eroute.in;abhinav.pandey@eroute.in;ops@omnicard.in', '2025-01-12 04:07:00'),
(79, 'ESAF Small Finance Bank', 'reportfraud@esafbank.com;cybercomplaints@esafbank.com', '2025-01-12 04:07:00'),
(80, 'Fabindia', 'null', '2025-01-12 04:07:00'),
(81, 'Federal Bank', 'Tmcomplaints@federalbank.co.in;anoopt@federalbank.co.in; venugopalvk@federalbank.co.in;ndlc@federalbank.co.in;cybercrimecare@federalbank.co.in;compliance@jupiter.money;accountservices@federalbank.co.i', '2025-01-12 04:07:00'),
(82, 'Fincare Small Finance Bank', 'subrahmanyam.gubbala@fincarebank.com;hiren.shah@fincarebank.com;frms.cpc@fincarebank.com;customerservice@fincarebank.com;saeedkhan.malik@fincarebank.com;leaconnect@fincarebank.com', '2025-01-12 04:07:00'),
(83, 'Fino Payments Bank', 'reportfraud@finobank.com;aakash.thomabre@finobank.com;Himanshu.tiwari@finobank.com', '2025-01-12 04:07:00'),
(84, 'Flipkart', 'legal-escalations@flipkart.com;g.sachin@flipkart.com;payments-fraud@flipkart.com;buchupalli.s@flipkart.com;hariprasad.m@flipkart.com;frm-escalations@flipkart.com', '2025-01-12 04:07:00'),
(85, 'Freecharge', 'risk.team@freecharge.com', '2025-01-12 04:07:00'),
(86, 'Garagepreneurs Internet Private Limited', 'secretarial@sliceit.com;help@sliceit.com;harshit212.gupta@sliceit.com;fraud-help@sliceit.com', '2025-01-12 04:07:00'),
(87, 'Google Pay', 'null', '2025-01-12 04:07:00'),
(88, 'GP Parsik Sahakari Bank Ltd', 'helpdesk@gpparsikbank.net', '2025-01-12 04:07:00'),
(89, 'Grofers', 'info@blinkit.com;info@grofers.com;vaibhav.vashishtha@grofers.com;CD_Legal@grofers.com;Vikramjit.singh@blinkit.com;vikramjit.singh@grofers.com;legal@blinkit.com', '2025-01-12 04:07:00'),
(90, 'GS Mahanagar Coop bank', 'null', '2025-01-12 04:07:00'),
(91, 'Gujarat Ambuja Co-Op Bank Ltd.', 'gm.gacb@ambujabank.com;it.info@ambujabank.com', '2025-01-12 04:07:00'),
(92, 'Gujarat Mercantile Co-operative Bank Ltd', 'info@gmcbank.in;Officer@gmcbank.in', '2025-01-12 04:07:00'),
(93, 'HDFC Bank', 'LEA.Communication@hdfcbank.com;geetha.singh@hdfcbank.com;shilpa.soban@hdfcbank.com', '2025-01-12 04:07:00'),
(94, 'Himachal Pradesh Gramin Bank', 'contacthpgb@hpgbank.co.in', '2025-01-12 04:07:00'),
(95, 'HIMATNAGAR NAGRIK SAHAKARI BANK LTD', 'hnsb1964@hnsbank.com', '2025-01-12 04:07:00'),
(96, 'Housing.com', 'support@housing.com', '2025-01-12 04:07:00'),
(97, 'HP Gramin Bank', 'null', '2025-01-12 04:07:00'),
(98, 'HSBC Bank.', 'barkhamishra@hsbc.co.in;ashwini.jayesh.makwana@hsbc.co.in;responsefornotices.inm@hsbc.co.in', '2025-01-12 04:07:00'),
(99, 'ICICI Bank', 'leadesk@icicibank.com;rohit.waghdhare@icicibank.com;ashish.balel@ext.icicibank.com;bhavy.shah@icicibank.com', '2025-01-12 04:07:00'),
(100, 'IDBI Bank', 'aml.lea@idbi.co.in;cybercellgujarat@idbi.co.in;cybercellidbi@idbi.co.in;faisal_rahat@idbi.co.in', '2025-01-12 04:07:00'),
(101, 'IDFC First Bank', 'lea@idfcfirstbank.com;deepak.gawshinde@idfcfirstbank.com', '2025-01-12 04:07:00'),
(104, 'India Post Payments Bank', 'prakaz.r@ippbonline.in;fco@ippbonline.in;fco@ippbonline.in;fco.support@ippbonline.in;lea.response@ippbonline.in;frm.fss@ippbonline.in;vimal.k@ippbonline.in', '2025-01-12 04:07:00'),
(102, 'Indian Bank (including Allahabad Bank)', 'zoahmedabad@indianbank.co.in;cfrm_dbd@indianbank.co.in;surendra.s@indianbank.co.in', '2025-01-12 04:07:00'),
(103, 'Indian Overseas Bank', 'cybercell@iob.in;0811rcc@iob.in;0811ro@iobnet.co.in;atmcard@iob.in;rcc@ahmsco.iobnet.co.in', '2025-01-12 04:07:00'),
(105, 'IndusInd Bank', 'Gbomha@indusind.com;gbolea@indusind.com;notices.gujarat@indusind.com;Ameya.Sawant@indusind.com;Sawant.Siddhesh@indusind.com;Karan.sapra@indusind.com;Desai.Aniket@indusind.com;Shubham.Naik@indusind.com', '2025-01-12 04:07:00'),
(106, 'INFIBEAM AVENUES LIMITED (CCAVENUE)', 'customerservice@infibeam.me;nodalofficr@ccavenue.com;risk@ccavenue.com;fraud@ccavenue.com;contactus@ia.ooo;dan.rodrigues@avenues.info', '2025-01-12 04:07:00'),
(115, 'J&amp;K GRAMEEN BANK', 'robara@jkgb.in;roband@jkgb.in;rokupw@jkgb.in;gbrorp@jkgb.in;gbrokt@jkgb.in;gbrojm@jkgb.in;fid.hoj@jkgb.in;it.hoj@jkgb.in', '2025-01-12 04:07:00'),
(107, 'Jammu and Kashmir Bank', 'ahamad@jkbmail.com;arafat.hamid@jkbmail.com;bilalkuchay@jkbmail.com;irfan.ahmad@jkbmail.com;irfan.ashraf@jkbmail.com;malik.mudasir@jkbmail.com;muneer@jkbmail.com;nairah.shabir@jkbmail.com;shabee.abass', '2025-01-12 04:07:00'),
(110, 'Jana Small Finance Bank - Jana Bank', 'Cybernotices@janabank.com;Nodal.officer@janabank.com;customercare@janabank.com', '2025-01-12 04:07:00'),
(108, 'JANASEVA SAHAKARI BANK BORIVALI LTD', 'null', '2025-01-12 04:07:00'),
(109, 'Janaseva Sahakari Bank ltd', 'it@janasevabankpune.com', '2025-01-12 04:07:00'),
(111, 'JANATA SAHAKARI BANK PUNE', 'holegal@janatabankpune.com;ib_support@janatabankpune.com', '2025-01-12 04:07:00'),
(112, 'Jharkhand Rajya Gramin Bank', 'ho@jrgb.in;vgbitdumka@gmail.com;hoit@jrgb.in;gmit@jrgb.in', '2025-01-12 04:07:00'),
(113, 'Jio Payments Bank Ltd', 'fraud.risk@jiobank.in;payment.risk@jiopay.in;payment.risk@jiopay.com', '2025-01-12 04:07:00'),
(114, 'JIVAN COMMERCIAL CO OPERATIVE BANK LTD.', 'null', '2025-01-12 04:07:00'),
(116, 'JPMORGAN', 'null', '2025-01-12 04:07:00'),
(117, 'Kallappanna Awade Ichalkaranji Janata Sahakari Bank Ltd', 'kaijsbho@ijsbank.com', '2025-01-12 04:07:00'),
(118, 'Kalyan Janata Sahakari Bank', 'response@kalyanjanata.in', '2025-01-12 04:07:00'),
(119, 'KANKARIA MANINAGAR NAGRIK SAHAKARI BANK LTD.', 'banking@kmnsb.com', '2025-01-12 04:07:00'),
(120, 'Karnataka Bank Ltd', 'ahmedabad.ro@ktkbank.com;nagasudheer@ktkbank.com;elfrms@ktkbank.com;vigilance@ktkbank.com;cyberfraudcare@ktkbank.com', '2025-01-12 04:07:00'),
(121, 'Karnataka Gramin Bank', 'rogokak@kvgbank.com;phardd@kvgbank.com', '2025-01-12 04:07:00'),
(122, 'Karur Vysya Bank', 'swaminathan@kvbmail.com;Baldev@kvbmail.com;cyberncrp@kvbmail.com;nikesh@kvbmail.com;chmgt@kvbmail.com', '2025-01-12 04:07:00'),
(123, 'Kerala Gramin Bank', 'customercare.kgb@keralagbank.com;kgbho@keralagbank.com;gm4@keralagbank.com', '2025-01-12 04:07:00'),
(124, 'KERALA STATE CO-OPERATIVE BANK', 'kb@keralabank.co.in;abdulsiddique@keralabank.co.in;gmpmu@keralabank.co.in;pmucyber@keralabank.co.in;shiyasph@keralabank.co.in;srm1itho@keralabank.co.in', '2025-01-12 04:07:00'),
(125, 'Khata Book', 'feedback@khatabook.com;cybercell@khatabook.com;payments@khatabook.com', '2025-01-12 04:07:00'),
(126, 'KODINAR TALUKA CO-OP. BANKING UNION LTD.', 'ktcbank.itdep@gmail.com', '2025-01-12 04:07:00'),
(127, 'Kolhapur Urban Co-operative Bank', 'null', '2025-01-12 04:07:00'),
(128, 'Koovs', 'null', '2025-01-12 04:07:00'),
(129, 'Kotak Mahindra Bank', 'Statutory.Notices@kotak.com;Cyberincident.Reporting@kotak.com;cybercell.rcu@kotak.com;cybernotices.csns@kotak.com', '2025-01-12 04:07:00'),
(130, 'Lenskart', 'null', '2025-01-12 04:07:00'),
(131, 'LIFE INSURANCE CORPORATION', 'helpclesklic@healthindiatpa.com', '2025-01-12 04:07:00'),
(132, 'LivQuik Technology (lndia) Pvt. Ltd', 'athiban.raj@livquik.com', '2025-01-12 04:07:00'),
(323, 'LYRA NETWORK PRIVATE LIMITED', 'null', '2025-01-12 04:07:00'),
(148, 'M S CO-OPERATIVE BANK LTD.', 'ho@mscbank.co.in', '2025-01-12 04:07:00'),
(133, 'Madhya Bihar Gramin Bank', 'mbs@mbgbpatna.co.in;hoitdmbgb@mbgbpatna.co.in;atmmbgb@mbgbpatna.co.in;cmmbgbpatna@gmail.com', '2025-01-12 04:07:00'),
(134, 'Madhyanchal Gramin Bank', 'gmadmin@mgbank.co.in', '2025-01-12 04:07:00'),
(135, 'MagicBricks', 'support@magicbricks.com;grievance@magicbricks.com', '2025-01-12 04:07:00'),
(136, 'Maharashtra Gramin Bank', 'cmvigilance@mahagramin.co.in', '2025-01-12 04:07:00'),
(137, 'MAHESH SAHAKARI BANK LTD.', 'msbl@maheshbankpune.in', '2025-01-12 04:07:00'),
(138, 'MALVIYA URBAN COOPERATIVE BANK LTD', 'corporateoffice@malviyabank.com', '2025-01-12 04:07:00'),
(139, 'Manappuram Finance Ltd.', 'gmforex@manappuram.com', '2025-01-12 04:07:00'),
(140, 'MANIPUR RURAL BANK', 'null', '2025-01-12 04:07:00'),
(141, 'MAX LIFE INSURANCE', 'null', '2025-01-12 04:07:00'),
(142, 'Meghalaya Rural Bank', 'megrrb@gmail.com', '2025-01-12 04:07:00'),
(143, 'MIZORAM RURAL BANK', 'mrb@mizobank.com;support@mizobank.com', '2025-01-12 04:07:00'),
(144, 'Mizoram Urban Co-Operative Development Bank Ltd', 'Support@onestack.in', '2025-01-12 04:07:00'),
(145, 'Mobikwik', 'fraudalerts@mobikwik.com;risk@mobikwik.com', '2025-01-12 04:07:00'),
(146, 'MODEL COOPERATIVE BANK LTD', 'ho@modelbank.in;info@modelbank.in', '2025-01-12 04:07:00'),
(147, 'MPURSE', 'care@mpurseservices.com;grievanceofficer@mpurse.co.in', '2025-01-12 04:07:00'),
(149, 'Myntra', 'sachin.janardhanan@myntra.com;refundsteam@myntra.com;vinayak.fattepur@myntra.com;legal-escalations@flipkart.com;Nodaldesk@myntra.com;fraudninjas@myntra.com;communications@Myntra.com', '2025-01-12 04:07:00'),
(150, 'Nainital Bank ', 'frm.digital@nainitalbank.co.in; ciso@nainitalbank.co.in', '2025-01-12 04:07:00'),
(151, 'Navsarjan Industrial Co-operative Bank Ltd.', 'info@navsarjanbank.com', '2025-01-12 04:07:00'),
(152, 'NKGSB CO-OPERATIVE BANK LTD', 'girishhoskote@nkgsb-bank.com;gru@nkgsb-bank.com', '2025-01-12 04:07:00'),
(153, 'Nobroker Technologies Solution Private Ltd', 'hello@nobroker.in;pay@nobroker.in;rentpay-disputes@nobroker.in', '2025-01-12 04:07:00'),
(154, 'NORTH EAST SMALL FINANCE BANK', 'customercare@nesfb.com;principal.nodalofficer@nesfb.com;head.grievanceredressal@nesfb.com', '2025-01-12 04:07:00'),
(155, 'NSDL Payments Bank Ltd', 'leadesk@nsdlbank.co.in', '2025-01-12 04:07:00'),
(156, 'Nutan Nagarik Sahakari Bank Ltd.', 'ashramroad@nutanbank.com;jay@nutanbank.com', '2025-01-12 04:07:00'),
(157, 'Nykaa', 'grievanceofficercs@nykaa.com;support@nykaa.com', '2025-01-12 04:07:00'),
(158, 'OPEN FINANCIAL TECHNOLOGY', 'engineering@bankopen.co;letstalk@bankopen.co;nodal.officer@bankopen.co', '2025-01-12 04:07:00'),
(159, 'Others', 'null', '2025-01-12 04:07:00'),
(160, 'Others', 'null', '2025-01-12 04:07:00'),
(161, 'Others', 'null', '2025-01-12 04:07:00'),
(162, 'PALI URBAN CO-OPERATIVE BANK LTD.', 'null', '2025-01-12 04:07:00'),
(163, 'PASCHIM BANGA GRAMIN BANK', 'pasc3616@data.one.in;complain@mail.pbgb.co.in', '2025-01-12 04:07:00'),
(164, 'Patan Nagarik Sahakari Bank Ltd', 'headoffice@patannagarikbank.com', '2025-01-12 04:07:00'),
(165, 'Paulpay', 'info@paulfincap.com;mgr@paulfincap.com;care@paulfincap.com;cybercell@paulpay.in;prashant.sood+1@paulmerchants.net', '2025-01-12 04:07:00'),
(166, 'Pay1(Mindsarray Technology)', 'payments@pay1.in', '2025-01-12 04:07:00'),
(167, 'Paytm', 'null', '2025-01-12 04:07:00'),
(168, 'Paytm', 'cybercell@paytmbank.com;nodal@paytm.com;cybercell@paytmpayments.com;reportfraud@paytmbank.com', '2025-01-12 04:07:00'),
(169, 'Paytm Payment Bank', 'cybercell@paytmbank.com;nodal@paytm.com;cybercell@paytmpayments.com', '2025-01-12 04:07:00'),
(170, 'Payu', 'reportfraud@payu.in,legal@payu.in', '2025-01-12 04:07:00'),
(171, 'PhonePe', 'cybercell@phonepe.com', '2025-01-12 04:07:00'),
(172, 'PINE LABS', 'plutus.support@pinelabs.com;cs.head@pinelabs.com;pii.grievance@pinelabs.com;escalations.support@pinelabs.com;rbi.nodalofficer@pinelabs.com;aakash.parab@pinelabs.com;support26.finance@pinelabs.com', '2025-01-12 04:07:00'),
(173, 'Pittoragarh Zila Sahakari Bank Ltd', 'helpdesk@dcbpithoragarh.co.in', '2025-01-12 04:07:00'),
(174, 'POCHAMPALLY CO-OP URBAN BANK LTD', 'info@pochampallybank.com;pochampallybank@rediffmail.com', '2025-01-12 04:07:00'),
(175, 'POS ATM PURCH', 'null', '2025-01-12 04:07:00'),
(176, 'PRAGATHI KRISHNA GRAMIN BANK(DIRECT)', 'customercare.ho@pkgbank.com;Psitw.itd@pkgbank.com;hospd@kgbk.in', '2025-01-12 04:07:00'),
(177, 'PRAGATI SAHAKARI BANK LTD.', 'null', '2025-01-12 04:07:00'),
(178, 'Prathama UP Gramin Bank', 'addlcvogurugram@pnb.co.in', '2025-01-12 04:07:00'),
(179, 'PRIME CO-OPERATIVE BANK LTD.', 'admin@primebankindia.com', '2025-01-12 04:07:00'),
(180, 'Pune Peoples Co-Op. Bank', 'null', '2025-01-12 04:07:00'),
(183, 'Punjab &amp; Sind Bank', 'zo.gandhinagar@psb.co.in;ho.fmd@psb.co.in;rtts.cybercell@psb.co.in;ho.fmd@psb.co.in;deepak.ratnani@psb.co.in;nitika.babbar@psb.co.in', '2025-01-12 04:07:00'),
(181, 'Punjab Gramin Bank', 'punjabgraminbank@gmail.com;pgb@pgb.co.in', '2025-01-12 04:07:00'),
(182, 'Punjab National Bank (including Oriental Bank of Commerce and United Bank of India)', 'cybercrimecell@pnb.co.in;atmswitch@pnb.co.in;zoahmit@pnb.co.in;zoahmaudit@pnb.co.in;payal.tiwari@pnb.co.in;zoahmcybercrime@pnb.co.in;frmd@pnb.co.in', '2025-01-12 04:07:00'),
(184, 'Qwikcilver Solutions', 'nodal.officer@qwikcilver.com;info@qwikcilver.com;helpdesk@qwikcilver.com;support@woohoo.in;gb.support@qwikcilver.com;compliance.bt@qwikcilvermail.com;support6.fulfilment@qwikcilver.com', '2025-01-12 04:07:00'),
(185, 'Rajadhani Co-op. Urban Bank Ltd', 'null', '2025-01-12 04:07:00'),
(186, 'RAJARSHI SHAHU SAHAKARI BANK LTD', 'null', '2025-01-12 04:07:00'),
(187, 'Rajasthan Marudhara Gramin Bank', 'cvo@rmgb.in;cms@rmgb.in;pstochairman@rmgb.in;vigilance@rmgb.in', '2025-01-12 04:07:00'),
(188, 'Rajkot Nagrik Sahakari Bank', 'cardsupport@rnsbindia.com;gmsecretariat@rnsbindia.com;agmbanking@rnsbindia.com', '2025-01-12 04:07:00'),
(189, 'Rajkot Peoples Co-Operative Bank Ltd', 'rpcbho@rpcbank.in', '2025-01-12 04:07:00'),
(190, 'RapiPay Fintech Pvt. Ltd', 'grievanceofficer@rapipay.com', '2025-01-12 04:07:00'),
(191, 'Ratnakar Bank Limited (RBL)', 'Sanil.Desai@rblbank.com;rtgsneftoperation@rblbank.com;Khalid.Qureshi@rblbank.com;Ugrasen.Chaurasia@rblbank.com;Vimalkumar.Fernandes@rblbank.com', '2025-01-12 04:07:00'),
(192, 'Razorpay', 'contact@razorpay.com;fraud.alerts@razorpay.com;rzr05py08emsp@razorpay.com;Richa.choubey@razorpay.com;shivam.shrivastava@razorpay.com;grievances@razorpay.com', '2025-01-12 04:07:00'),
(193, 'RELIANCE PAYMENT SOLUTIONS LIMITED', 'JIOMONEY.SETTLEMENT@RIL.COM', '2025-01-12 04:07:00'),
(194, 'RESILIENT INNOVATIONS PVT LTD', 'support@bharatpe.com;shubham@bharatpe.com;frm@bharatpe.com;legal_support@bharatpe.com;pg@bharatpe.in', '2025-01-12 04:07:00'),
(195, 'SABARKANTHA DISTRICT COOPERATIVE BANK LTD.', 'atm@skbank.co.in;sacobank12@gmail.com', '2025-01-12 04:07:00'),
(196, 'Samarth Sahakari Bank (Solapur)', 'info@samarthbank.com', '2025-01-12 04:07:00'),
(197, 'SAPTAGIRI GRAMEENA BANK', 'null', '2025-01-12 04:07:00'),
(198, 'Saraspur Nagarik Co.Operative Bank Ltd', 'it.sncbank@gmail.com', '2025-01-12 04:07:00'),
(199, 'Saraswat Co-operative Bank Ltd.', 'corporatecenter@saraswatbank.com;anamika.malvankar@saraswatbank.com', '2025-01-12 04:07:00'),
(200, 'SARDAR SINGH NAGRIK SAHKARI BANK MARYADIT', 'null', '2025-01-12 04:07:00'),
(201, 'SARDAR VALLABHBHAI SAHAKARI BANK LTD', 'null', '2025-01-12 04:07:00'),
(202, 'Sarva Haryana Gramin Bank', 'cms@shgbank.co.in;mbsshgb@shgbank.co.in;hotbd@shgb.co.in;ronuhshgb@shgbank.co.in;atmreconshgb@shgbank.co.in;mbsshgb@shgbank.co.in', '2025-01-12 04:07:00'),
(315, 'Sarva U.P.Gramin Bank', '.ho@barodauprrb.co.in;cms@upgb.com;mobilehelp@upgb.com', '2025-01-12 04:07:00'),
(204, 'SARVODAY NAGARIK SAHAKARI BANK LTD.', 'info@sarvodaybank.com', '2025-01-12 04:07:00'),
(203, 'Sarvodaya commercial co-operative Bank Limited.', 'info@sccbank.in', '2025-01-12 04:07:00'),
(205, 'Saurashtra Gramin Bank', 'dgm.customer@sbi.co.in;sgbfi@sgbrrb.org;atm.sgb@sgbrrb.org;atmsgb@sgbrrb.org', '2025-01-12 04:07:00'),
(206, 'Shivalik Small Finance Bank.', 'null', '2025-01-12 04:07:00'),
(207, 'SHREE KADI NAGARIK SAHAKARI BANK LTD', 'info@knsb.in;it@knsb.in', '2025-01-12 04:07:00'),
(208, 'Shri Chhatrapati Rajarshi Shahu Urban Co-op.Bank Ltd', 'customercare@shahubank.com', '2025-01-12 04:07:00'),
(209, 'SHRI MAHILA SEWA SAHAKARI BANK LTD.', 'mail@sewabank.com', '2025-01-12 04:07:00'),
(210, 'Shri Rajkot District Co. Operative Bank Ltd.', 'rdcbank@bsnl.in;neftrtgs@rdcbank.org;admin@rdcbank.org;it@rdcbank.org', '2025-01-12 04:07:00'),
(211, 'Shri Shivayogi Murughendra Swami Urban Co-Op. Bank Ltd', 'null', '2025-01-12 04:07:00'),
(212, 'Snapdeal', 'grievanceofficer@snapdeal.com', '2025-01-12 04:07:00'),
(213, 'South Indian Bank', 'madhum@sib.co.in;pramooda@sib.co.in;frminspection@sib.co.in;minijacob@sib.co.in; frmcell@sib.co.in;frminspection@sib.co.in', '2025-01-12 04:07:00'),
(214, 'Standard Chartered Bank', 'Ivor.Sheldon@sc.com;Denisgovindji.Dedhia@sc.com;Sakthikalirajan.M@sc.com;Thiruvengadam.Balaji@sc.com;Principal.NodalOfficer@sc.com', '2025-01-12 04:07:00'),
(215, 'State Bank of India', 'compliance@sbi.co.in;dgm.ccc@sbi.co.in;agm.nodcyb@sbi.co.in;nodalcyber.lhoahm@sbi.co.in;agmsrvl.lhoahm@sbi.co.in', '2025-01-12 04:07:00'),
(216, 'State Bank of India (Credit card)', 'null', '2025-01-12 04:07:00'),
(217, 'State Bank Of Mauritius (SBM)', 'customercare@sbmbank.co.in;mdsec@sbmbank.co.in;grievancecell@sbmbank.co.in;rushikesh.raut@sbmbank.co.in;biju.joe@sbmbank.co.in', '2025-01-12 04:07:00'),
(218, 'Sterling Urban Co-op Bank Ltd', 'tonkrd@sterling.in;sterlingtonkroad@gmail.com', '2025-01-12 04:07:00'),
(219, 'SUCO SOUHARDA SAHAKARI BANK LTD', 'info@sucobank.in;sucoconnect@sucobank.com', '2025-01-12 04:07:00'),
(220, 'Sumitomo Mitsui Banking Corporation (SMBC)', 'deposit_ops@in.smbc.co.jp', '2025-01-12 04:07:00'),
(221, 'SUNDARLAL SAWJI BANK LTD', 'null', '2025-01-12 04:07:00'),
(222, 'SURAT NATIONAL CO-OP. BANK LTD.', 'manish.patel@sncb.in', '2025-01-12 04:07:00'),
(223, 'Suryoday Bank', 'nodalofficer@suryodaybank.com;smile@suryodaybank.com', '2025-01-12 04:07:00'),
(224, 'Suvarnayug Sahakari Bank Ltd.', 'null', '2025-01-12 04:07:00'),
(225, 'SVC Co-operative Bank Limited', 'null', '2025-01-12 04:07:00'),
(227, 'Tamil Nadu Grama Bank', 'cybercell@tngb.co.in', '2025-01-12 04:07:00'),
(228, 'TAMIL NADU STATE APEX COOP BANK', 'contact@tnscbank.com', '2025-01-12 04:07:00'),
(226, 'Tamilnad Mercantile Bank Ltd.', 'ahmedabad_region@tmbank.in;frm@tmbank.in', '2025-01-12 04:07:00'),
(229, 'TATA PAYMENTS LIMITED', 'reportfraud@tataneu.com', '2025-01-12 04:07:00'),
(230, 'Telangana Grameena Bank', 'tgbho@tgbhyd.in;ciso@tgbhyd.in;upi@tgbhyd.in', '2025-01-12 04:07:00'),
(231, 'TELANGANA STATE CO-OP APEX BANK(SPO-IDBI)', 'legal@tscab.org;epd@tscab.org;rtgscell@tscab.org', '2025-01-12 04:07:00'),
(232, 'Textile Traders Co-operative Bank LTD', 'headoffice@ttcbank.co.in', '2025-01-12 04:07:00'),
(233, 'Thane Bharat Sahakari Bank Ltd', 'complaint@tbsbl.com', '2025-01-12 04:07:00'),
(234, 'The Adarsh Co-operative Urban Bank Ltd.', 'null', '2025-01-12 04:07:00'),
(235, 'THE AHMEDABAD DISTRICT CO-OPERATIVE BANK LTD.', 'vipul.naik@adcbank.coop', '2025-01-12 04:07:00'),
(236, 'THE AHMEDABAD MERCANTILE CO-OPERATIVE. BANK LTD', 'ceo@amco-bank.com;it@amco-bank.com', '2025-01-12 04:07:00'),
(237, 'THE AHMEDNAGAR DISTRICT CENTRAL CO-OPERATIVE BANK LTD', 'null', '2025-01-12 04:07:00'),
(238, 'The Akola District Central Co-op. Bank Ltd', 'krishibankakola@akoladccbank.com', '2025-01-12 04:07:00'),
(239, 'The Anand Mercantile Co-Op.Bank Ltd', 'amcblanand.com;info@amcblanand.com', '2025-01-12 04:07:00'),
(240, 'The Andhra Pradesh State Co-operative Bank Ltd', 'pr@apcob.org,info.tech@apcob.org', '2025-01-12 04:07:00'),
(241, 'The Banaskantha District Central Co-operative Bank Ltd.', 'agm.banking@banasbank.com;manager.account@banasbank.com;Taxation@banasbank.com;manager.it@banasbank.com', '2025-01-12 04:07:00'),
(242, 'The Banaskantha Mercantile Co. Operative Bank Ltd', 'admin@bmcbbank.com;itdesk@bmcbbank.com;admin@bmcbbank.com', '2025-01-12 04:07:00'),
(243, 'The Baramati Sahakari Bank Limited', 'Support@baramatibank.com;mbanking@baramatibank.com;atm@baramatibank.com', '2025-01-12 04:07:00'),
(244, 'THE BARDOLI NAGRIK SAHAKARI BANK LTD.', 'bardoli_nagrik@yahoo.co.in', '2025-01-12 04:07:00'),
(245, 'THE BARODA CENTRAL CO OP BANK LTD', 'info@barodaccb.co.in;bccbcore@yahoo.com', '2025-01-12 04:07:00'),
(246, 'THE BHAGYODAYA CO-OPERATIVE BANK', 'ho@bhagyodayabank.com;it@bhagyodayabank.com', '2025-01-12 04:07:00'),
(247, 'THE BHUJ COMMERCIAL CO OPERATIVE BANK LTD.', 'null', '2025-01-12 04:07:00'),
(248, 'The Bhuj Mercantile Co-operative Bank Ltd.', 'null', '2025-01-12 04:07:00'),
(249, 'The Bundi Urban Co-operative Bank Ltd', 'null', '2025-01-12 04:07:00'),
(250, 'THE CO-OPERATIVE BANK OF MEHSANA LTD', 'null', '2025-01-12 04:07:00'),
(251, 'The Co-Operative Bank Of Rajkot ltd', 'mavdi@rajbank.in', '2025-01-12 04:07:00'),
(318, 'THE COOP BANK OF RAJKOT NARANPURA, AHMEDABAD,', 'naranpura@rajbank.in', '2025-01-12 04:07:00'),
(252, 'THE COSMOS CO-OP.  BANK LTD.', 'atmhelp@cosmosbank.in;iboperation@cosmosbank.in;Manoj.yadav@cosmosbank.in;Pallavi.shinde@cosmosbank.in;Umesh.datar@cosmosbank.in;', '2025-01-12 04:07:00'),
(253, 'The Dahod Urban Co. Op. bank Ltd.', 'info@dahodurbanbank.in', '2025-01-12 04:07:00'),
(314, 'The Financial Co-Operative Bank', 'fincobank@yahoo.co.in', '2025-01-12 04:07:00'),
(316, 'THE FINANCIAL CO-OPERATIVE BANK', 'fincobank@yahoo.co.in', '2025-01-12 04:07:00'),
(254, 'The Financial Co-operative bank ltd', 'fincobank@yahoo.co.in', '2025-01-12 04:07:00'),
(255, 'THE GADCHIROLI DISTRICT CENTRAL COOP BANK LTD', 'null', '2025-01-12 04:07:00'),
(319, 'THE GANDHINAGAR URBAN CO.OP. BANK LTD', 'info@tgucb.com', '2025-01-12 04:07:00'),
(321, 'THE GANDHINAGAR URBAN CO.OP.BANK', 'info@tgucb.com', '2025-01-12 04:07:00'),
(256, 'The Gayatri Co-operative Urban Bank Ltd', 'support@gayatribank.in', '2025-01-12 04:07:00'),
(257, 'The Greater Bombay Co-operative Bank Limited', 'info@greaterbank.com', '2025-01-12 04:07:00'),
(258, 'THE GUJARAT STATE COOPERATIVE BANK', 'arpit.dpatel@gscbank.coop;cybercell@gscbank.coop', '2025-01-12 04:07:00'),
(259, 'The Himachal Pradesh State Co-operative Bank Ltd', 'info@hpscb.com', '2025-01-12 04:07:00'),
(260, 'The Jalgaon Peoples Co-op. Bank Ltd', 'jaljpcb@gmail.com;legal@jpcbank.com', '2025-01-12 04:07:00'),
(261, 'The Junagadh Jilla Sahakari Bank Ltd', 'jdcc.jnd@gmail.com', '2025-01-12 04:07:00'),
(262, 'THE KAIRA DISTRICT CENTRAL CO-OPERATIVE BANK LTD', 'edpmis.ho@kdccbank.in', '2025-01-12 04:07:00'),
(263, 'The Kalupur Commercial Co-op. Bank Ltd', 'null', '2025-01-12 04:07:00'),
(264, 'THE KANCHEEPURAM CENTRAL COOPERATIVE BANK LTD', 'null', '2025-01-12 04:07:00'),
(265, 'The Kangra Central Co-operative Bank Ltd', 'md@kccb.in', '2025-01-12 04:07:00'),
(266, 'The Kangra Co-operative Bank', 'null', '2025-01-12 04:07:00'),
(267, 'The Karnavati Co-Op. Bank Ltd', 'ho@karnavatibank.com', '2025-01-12 04:07:00'),
(268, 'THE KUKARWADA NAGARIK SAHAKARI BANK LTD', 'headoffice@kukarwadabank.com', '2025-01-12 04:07:00'),
(269, 'THE MEHSANA DISTRICT CENTRAL CO-OP BANK LTD', 'dccbmsn@yahoo.com', '2025-01-12 04:07:00'),
(270, 'The Mehsana Urban Co-Op. Bank', 'info@mucbank.com', '2025-01-12 04:07:00'),
(271, 'THE MUNICIPAL CO-OP BANK LTD', 'null', '2025-01-12 04:07:00'),
(272, 'THE NASIK MERCHANTS CO OPERATIVE BANK LTD NASHIK', 'helpdesk@namcobank.in', '2025-01-12 04:07:00'),
(273, 'The Navnirman co op Bank Ltd.', 'support@navnirmanbank.com', '2025-01-12 04:07:00'),
(274, 'The Nawanagar Co-operative Bank Ltd', 'mail@nawanagarbank.co.in', '2025-01-12 04:07:00'),
(275, 'The Nilambur Co operative Urban Bank Ltd.', 'mail@nilamburcub.com', '2025-01-12 04:07:00'),
(276, 'The North East Store', 'null', '2025-01-12 04:07:00'),
(277, 'THE PANCHMAHAL DIST COOP BANK LTD', 'pdcbank29@yahoo.com', '2025-01-12 04:07:00'),
(278, 'THE SABARKANTHA DISTRICT CENTRAL COOPERATIVE BANK LTD.', 'sacobank12@gmail.com;sabarbank@skbank.co.in;ketan.patel@skbank.co.in;atm@skbank.co.in', '2025-01-12 04:07:00'),
(279, 'The Sarvodaya Sahakari Bank Ltd. modasa', 'gm@sarvodayaabank.com', '2025-01-12 04:07:00'),
(280, 'THE SAURASHTRA CO-OPERATIVE BANK LTD.', 'admin@saurashtrabank.com', '2025-01-12 04:07:00'),
(281, 'The Social Co-operative Bank Ltd.', 'gm@socobank.com;info@socobank.com', '2025-01-12 04:07:00'),
(282, 'THE SURAT DISTRICT CO. OP. BANK LTD.', 'agmit@sudicobank.com;atmcare@sudicobank.com;cybercell@sudicobank.com;atmmanager@sudicobank.com', '2025-01-12 04:07:00'),
(283, 'The Surat People’s Co-operative Bank Ltd.', 'info@spcbl.in', '2025-01-12 04:07:00'),
(284, 'The Sutex Co-operative Bank Ltd.', 'sutexcbs@sutexbank.in;sutexcoopbankltd@gmail.com', '2025-01-12 04:07:00'),
(285, 'The Tirur Urban Cooperative Bank Ltd', 'mail@tirururbanbank.com; tirurucb345@gmail.com', '2025-01-12 04:07:00'),
(286, 'THE VARACHHA CO.OP.BANK LTD.', 'info@varachhabank.in;mrbhalala@varachhabank.in', '2025-01-12 04:07:00'),
(287, 'THE VERAVAL MERCANTILE CO-OP BANK LTD.', 'it@vmcbl.com', '2025-01-12 04:07:00'),
(288, 'The Vijay Co-operative Bank Ltd.', 'dgm@vijaycooperative.com;gm@vijaycooperative.com;mngdvp@vijaycooperative.com;help@vijaycooperativebank.com', '2025-01-12 04:07:00'),
(289, 'TIRUNELVELI DISTRICT CENTRAL COOPERATIVE BANK LTD', 'null', '2025-01-12 04:07:00'),
(290, 'TJSB Sahakari Bank Limited', 'response@tjsb.co.in', '2025-01-12 04:07:00'),
(291, 'TRANSCORP INTERNATIONAL LIMITED', 'info@transcorpint.com', '2025-01-12 04:07:00'),
(292, 'TRANSERV PRIVATE LIMITED-Prepaid Bank-PPI', 'null', '2025-01-12 04:07:00'),
(293, 'TRI O TECH SOLUTIONS PRIVATE LIMITED', 'null', '2025-01-12 04:07:00'),
(294, 'TRI O TECH SOLUTIONS PRIVATE LIMITED', 'rzp-account@triotech.co.in;nodalofficer@triotech.co.in;grievanceofficer@triotech.co.in', '2025-01-12 04:07:00'),
(322, 'TRIPURA GRAMIN BANK', 'null', '2025-01-12 04:07:00'),
(295, 'UCO Bank', 'zoahmedabad.zit@ucobank.co.in;imps.atbd@ucobank.co.in;upi.atbd@ucobank.co.in;poscell@ucobank.co.in;visac2c.atbd@ucobank.co.in;rupayposecomm.atbt@ucobank.co.in;atm.atbt@ucobank.co.in;aeps.atbt@ucobank.', '2025-01-12 04:07:00'),
(296, 'Ujjivan Small Finance Bank Ltd', 'satish.ankola@ujjivan.com; mohit.pilani@ujjivan.com;91CrPC@ujjivan.com', '2025-01-12 04:07:00'),
(297, 'Union Bank of India( including Andhra Bank and Corporation Bank)', 'operations.investigation@unionbankofindia.bank;cybercrime.fgmoahmedabad@unionbankofindia.bank;cybercrimecell@unionbankofindia.bank;cybercrime.zogandhinagar@unionbankofindia.bank;callcentrejmd1@unionba', '2025-01-12 04:07:00'),
(298, 'Union Co-operative Bank Ltd.', 'info@unioncoopbank.in', '2025-01-12 04:07:00'),
(299, 'UNITY SMALL FINANCE BANK', 'info@unitybank.co.in', '2025-01-12 04:07:00'),
(300, 'Utkarsh Small Finance Bank Limited', 'branchhead.ahmedabad@utkarsh.bank;dattatray.patil@utkarsh.bank;transaction.monitoring@utkarsh.bank;chetan.khamkar@utkarsh.bank;cybercrime.tm@utkarsh.bank', '2025-01-12 04:07:00'),
(303, 'Uttar Pradesh Co-operative Bank Ltd.', 'info@upcbl.in', '2025-01-12 04:07:00'),
(301, 'UTTARAKHAND GRAMIN BANK', 'info@ugb.org.in', '2025-01-12 04:07:00'),
(302, 'UTTARKASHI ZILA SAHKARI BANK LTD.', 'null', '2025-01-12 04:07:00'),
(304, 'Vallabh Vidyanagar Commercial CO-OPERATIVE BANK Ltd.', 'info@vvccbank.com;vvccbanand@vvccbank.com', '2025-01-12 04:07:00'),
(305, 'VALSAD DISTRICT CENTRAL CO. OP. BANK LTD.', 'vdcobank_cbs@yahoo.in', '2025-01-12 04:07:00'),
(306, 'Vasai Vikas Sahakari Bank Ltd', 'vvsb@vasaivikasbank.com;vasai@vasaivikasbank.co.in;sampada.raut@vasaivikasbank.co.in', '2025-01-12 04:07:00'),
(307, 'VIJAY COMMERCIAL CO. OPERATIVE BANK LTD.', 'null', '2025-01-12 04:07:00'),
(308, 'Yebhi', 'null', '2025-01-12 04:07:00'),
(309, 'Yepme', 'null', '2025-01-12 04:07:00'),
(310, 'Yes Bank', 'cybercell@yesbank.in;sharad.saraiya@yesbank.in;nikunj.shah@yesbank.in;sharad.saraiya@yesbank.in', '2025-01-12 04:07:00'),
(311, 'ZEBPAY', 'support@zebpay.com;monitoring@zebpay.com;harvinder.s@ZebPay.com;compliance@zebpay.com', '2025-01-12 04:07:00');

-- --------------------------------------------------------

--
-- Table structure for table `notice`
--

CREATE TABLE `notice` (
  `id` int(11) NOT NULL,
  `n_name` varchar(255) NOT NULL,
  `time_stamp` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notice`
--

INSERT INTO `notice` (`id`, `n_name`, `time_stamp`) VALUES
(1, 'NOTICE UNDER SECTION 94 OF B.N.S.S 2023 ', '2025-11-25 20:04:40'),
(2, 'NOTICE UNDER SECTION 94 OF B.N.S.S 2023 - UNDER SECTION 63 OF BSA ACT 2023', '2025-11-25 20:04:40'),
(3, 'Request under section 95 of BNSS 2023', '2025-11-25 20:04:40');

-- --------------------------------------------------------

--
-- Table structure for table `police`
--

CREATE TABLE `police` (
  `id` int(11) NOT NULL,
  `pid` int(11) NOT NULL,
  `i_name` varchar(255) NOT NULL,
  `i_number` varchar(255) NOT NULL,
  `i_designation` varchar(255) NOT NULL,
  `i_sign` longtext NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `police`
--

INSERT INTO `police` (`id`, `pid`, `i_name`, `i_number`, `i_designation`, `i_sign`) VALUES
(1, 1, 'A.R.JADAV', '+916359629504', 'POLICE INSPECTOR', ''),
(2, 7, 'P.A.PAREKH', '+916359626156', 'POLICE INSPECTOR', ''),
(3, 6, 'N.S.CHAUHAN', '+916359626151', 'POLICE INSPECTOR', 'uploads/1764082707_Upload Signature Image.png'),
(4, 8, 'V.U.PADVI', '+916359626154', 'POLICE INSPECTOR', ''),
(5, 2, 'M.A SUMARA', '+916359626158', 'POLICE INSPECTOR', ''),
(6, 10, 'N.I.BAROT', '+916359629516', 'POLICE INSPECTOR', ''),
(7, 4, 'M.M.GILATAR', '+916359636162', 'POLICE INSPECTOR', ''),
(8, 5, 'B.G.RAVAL', '+916359626149', 'POLICE INSPECTOR', ''),
(9, 3, 'H.G.RABARI', '+916359626162', 'POLICE INSPECTOR', ''),
(10, 9, 'J.B.AHIR', '+916359629512', 'POLICE INSPECTOR', '');

-- --------------------------------------------------------

--
-- Table structure for table `policestation`
--

CREATE TABLE `policestation` (
  `id` int(11) NOT NULL,
  `spid` int(11) NOT NULL,
  `p_name` varchar(200) NOT NULL,
  `p_address` varchar(200) NOT NULL,
  `p_landline` varchar(200) NOT NULL,
  `p_number` varchar(200) NOT NULL,
  `p_email` varchar(200) NOT NULL,
  `timestamp` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `policestation`
--

INSERT INTO `policestation` (`id`, `spid`, `p_name`, `p_address`, `p_landline`, `p_number`, `p_email`, `timestamp`) VALUES
(1, 1, 'NIZAR POLICE STATION', 'DIST-NIZAR-VYARA', '02624-244233', '+91 6359629504', 'Polstn-nizar-tapi@gujarat.govt.in', '2025-11-25 20:10:51'),
(2, 1, 'KAKARAPAR POLICE STATION', 'DIST-TAPI-VYARA', '02624-234222', '+91 6359626158', 'polstn-kak-tapi@gujarat.govt.in', '2025-11-25 20:10:51'),
(3, 1, 'DOLVAN POLICE STATION', 'DIST-TAPI-VYARA', '02626-251252', '+91 6359636162', 'polstn-dolvan-tapi@gujarat.govt.in', '2025-11-25 20:10:51'),
(4, 1, 'VALOD POLICE STATION', 'DIST-TAPI-VYARA', '02625-220048', '+91 6359626166', 'polstn-valod-tapi@gujarat.gov.in', '2025-11-25 20:10:51'),
(5, 1, 'VYARA POLICE STATION', 'DIST-TAPI-VYARA', '02626-220033', '+91 6359626149', 'polstn-vyara-tapi@gujarat.govt.in', '2025-11-25 20:10:51'),
(6, 1, 'SONGADH POLICE STATION', 'DIST-TAPI-SONGADH', '02624-222033', '+91 6359626151', 'polstn-son-tapi@gujarat.govt.in', '2025-11-25 20:10:51'),
(7, 1, 'UKAI POLICE STATION', 'DIST-UKAI-VYARA', '02624-233236', '+91 6359626156', 'polstn-ukai-sur@gujarat.govt.in', '2025-11-25 20:10:51'),
(8, 1, 'UCHCHHAL POLICE STATION', 'DIST-TAPI-UCHCHHAL', '02628-231112', '+91 6359626154', 'polstn-uch-tapi@gujarat.govt.in', '2025-11-25 20:10:51'),
(9, 1, 'CYBER CRIME POLICE STATION', 'DIST-VYARA-TAPI', '+91 6359629509', '+91 6359629509', 'polstn-cyber-tapi@gujarat.gov.in', '2025-11-25 20:10:51'),
(10, 1, 'MAHILA POLICE STATION', 'DIST-TAPI-VYARA', '02626-225033', '6359629516', 'polstn-mahila-tapi@gujarat.govt.in', '2025-11-25 20:10:51'),
(11, 1, 'Office of the Director General of Police (DGP)', 'SURAT', '0261-265584', '0261-265584', 'cyber-igp-sur@gujarat.gov.in', '2025-11-25 20:59:25');

-- --------------------------------------------------------

--
-- Table structure for table `social_media`
--

CREATE TABLE `social_media` (
  `id` int(11) NOT NULL,
  `c_id` int(11) NOT NULL,
  `police_id` int(11) NOT NULL,
  `fraud_type` varchar(100) NOT NULL,
  `n_id` int(11) NOT NULL,
  `s_id` int(11) NOT NULL,
  `social_id` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `type` varchar(200) NOT NULL COMMENT 'facebook,instagram,whatsapp',
  `mobile` varchar(200) DEFAULT 'false',
  `status` varchar(200) NOT NULL DEFAULT 'Pending'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `social_media`
--

INSERT INTO `social_media` (`id`, `c_id`, `police_id`, `fraud_type`, `n_id`, `s_id`, `social_id`, `created_at`, `type`, `mobile`, `status`) VALUES
(1, 43, 2, '', 1, 1, '[\"+919509361448\",\"+918306281300\"]', '2025-12-03 05:53:33', 'whatsapp', 'false', 'Pending'),
(2, 1, 5, '', 1, 1, '[\"9671659358\"]', '2025-12-04 08:00:36', 'whatsapp', 'false', 'Pending'),
(3, 45, 2, '', 1, 1, '[\"yashghugtyal076@gmail.com\"]', '2025-12-05 11:52:31', 'google', 'false', 'Pending'),
(4, 45, 2, '', 1, 1, '[\"d44599d58285ae6a\",\"yashghugtyal076@gmail.com\"]', '2025-12-05 12:01:47', 'google', 'false', 'Pending'),
(5, 134, 2, '', 1, 1, '[\"+918818078568\",\"+919896461578\"]', '2025-12-18 10:05:20', 'whatsapp', 'false', 'Pending');

-- --------------------------------------------------------

--
-- Table structure for table `spoffice`
--

CREATE TABLE `spoffice` (
  `id` int(11) NOT NULL,
  `sp_name` varchar(255) NOT NULL,
  `sp_address` varchar(255) NOT NULL,
  `sp_tel` varchar(255) NOT NULL,
  `sp_number` varchar(255) NOT NULL,
  `sp_email` varchar(200) NOT NULL,
  `is_delete` tinyint(1) NOT NULL,
  `time_stamp` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `spoffice`
--

INSERT INTO `spoffice` (`id`, `sp_name`, `sp_address`, `sp_tel`, `sp_number`, `sp_email`, `is_delete`, `time_stamp`) VALUES
(1, 'Shri J.N. DESAI', 'SP Office Vyara', '02626-222700', '9978405488', 'sp-tapi@gujarat.gov.in', 0, '2025-11-25 20:00:20');

-- --------------------------------------------------------

--
-- Table structure for table `subject`
--

CREATE TABLE `subject` (
  `id` int(11) NOT NULL,
  `s_name` varchar(255) NOT NULL,
  `time_stamp` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `subject`
--

INSERT INTO `subject` (`id`, `s_name`, `time_stamp`) VALUES
(1, 'Request for Suspect Account Information', '2025-11-25 20:03:47'),
(2, 'Provide Information related to Accounts to prepare a court order. ', '2025-11-25 20:03:47'),
(3, 'Request for Domain Ownership and Hosting Details', '2025-11-25 20:03:47'),
(4, 'Request for CCTV Footage of ATM ID :', '2025-11-25 20:03:47'),
(5, 'Request for CDR, CAF, and SDR Details for the Following Numbers', '2025-11-25 20:03:47'),
(6, 'Request for KYC and Transaction Details of Fraudulent Account', '2025-11-25 20:03:47'),
(7, 'Please provide the \"IP User\" Detail of the following IP Address', '2025-11-25 20:03:47');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `pid` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `au` tinyint(1) NOT NULL COMMENT 'admin/users',
  `time_stamp` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `pid`, `name`, `email`, `password`, `au`, `time_stamp`) VALUES
(2, 2, 'Er. Mehul Chaudhari', 'mehulchaudhari578@gmail.com', '81dc9bdb52d04dc20036dbd8313ed055', 0, '2025-11-25 20:22:35'),
(1, 3, 'Er. Bakul Gamit', 'u.bakulkumar@gmail.com', '81dc9bdb52d04dc20036dbd8313ed055', 0, '2025-11-25 20:22:35'),
(3, 6, 'Er. Krunal Gamit', 'gamitkrunal7997@gmail.com', '81dc9bdb52d04dc20036dbd8313ed055', 0, '2025-11-25 20:22:35'),
(4, 1, 'Er. Vishal Prajapat', 'vishalbprajapat@gmail.com', '81dc9bdb52d04dc20036dbd8313ed055', 0, '2025-11-25 20:22:35'),
(5, 5, 'Mr. Ashish Dhodia', 'ap9798050@gmail.com', '81dc9bdb52d04dc20036dbd8313ed055', 0, '2025-11-25 20:22:35'),
(6, 7, 'Mr. Sharukh Multani', 'sharukh.multani16@gmail.com', '81dc9bdb52d04dc20036dbd8313ed055', 0, '2025-11-25 20:22:35'),
(7, 8, 'Er. Vinaykumar Vasava', 'vasavavinay844@gmail.com', '81dc9bdb52d04dc20036dbd8313ed055', 0, '2025-11-25 20:22:35'),
(8, 9, 'Cyber Crime', 'gamitkrunal9797@gmail.com', '81dc9bdb52d04dc20036dbd8313ed055', 0, '2025-11-25 20:22:35'),
(9, 9, 'Admin', 'admin@admin.com', '81dc9bdb52d04dc20036dbd8313ed055', 1, '2025-11-25 20:22:35'),
(10, 4, 'Nachiket Patel', 'nachiket9727@gmail.com', '81dc9bdb52d04dc20036dbd8313ed055', 0, '2025-11-25 20:22:35'),
(11, 10, 'Alpa Rana', 'rana.alpa23@gmail.com', '81dc9bdb52d04dc20036dbd8313ed055', 0, '2025-11-25 20:22:35'),
(12, 11, 'JAYESH DESAI', 'jayeshdesai@gmail.com', '81dc9bdb52d04dc20036dbd8313ed055', 0, '2025-11-25 21:06:17');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `accountdetail`
--
ALTER TABLE `accountdetail`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bank`
--
ALTER TABLE `bank`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bank_accounts`
--
ALTER TABLE `bank_accounts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `kyc_id` (`kyc_id`);

--
-- Indexes for table `bank_data`
--
ALTER TABLE `bank_data`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cctv`
--
ALTER TABLE `cctv`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cdr`
--
ALTER TABLE `cdr`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `comply_order`
--
ALTER TABLE `comply_order`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cyber_police`
--
ALTER TABLE `cyber_police`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `c_bank_data`
--
ALTER TABLE `c_bank_data`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `domain_data`
--
ALTER TABLE `domain_data`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ipdr`
--
ALTER TABLE `ipdr`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `kyc`
--
ALTER TABLE `kyc`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `logs`
--
ALTER TABLE `logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `nodel_officer`
--
ALTER TABLE `nodel_officer`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notice`
--
ALTER TABLE `notice`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `police`
--
ALTER TABLE `police`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `policestation`
--
ALTER TABLE `policestation`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `social_media`
--
ALTER TABLE `social_media`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `spoffice`
--
ALTER TABLE `spoffice`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `subject`
--
ALTER TABLE `subject`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `accountdetail`
--
ALTER TABLE `accountdetail`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `bank`
--
ALTER TABLE `bank`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=314;

--
-- AUTO_INCREMENT for table `bank_accounts`
--
ALTER TABLE `bank_accounts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=315;

--
-- AUTO_INCREMENT for table `bank_data`
--
ALTER TABLE `bank_data`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `cctv`
--
ALTER TABLE `cctv`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `cdr`
--
ALTER TABLE `cdr`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `comply_order`
--
ALTER TABLE `comply_order`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `cyber_police`
--
ALTER TABLE `cyber_police`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=171;

--
-- AUTO_INCREMENT for table `c_bank_data`
--
ALTER TABLE `c_bank_data`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `domain_data`
--
ALTER TABLE `domain_data`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ipdr`
--
ALTER TABLE `ipdr`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `kyc`
--
ALTER TABLE `kyc`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=201;

--
-- AUTO_INCREMENT for table `logs`
--
ALTER TABLE `logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=302;

--
-- AUTO_INCREMENT for table `nodel_officer`
--
ALTER TABLE `nodel_officer`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=325;

--
-- AUTO_INCREMENT for table `notice`
--
ALTER TABLE `notice`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `police`
--
ALTER TABLE `police`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `policestation`
--
ALTER TABLE `policestation`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `social_media`
--
ALTER TABLE `social_media`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `spoffice`
--
ALTER TABLE `spoffice`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `subject`
--
ALTER TABLE `subject`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
