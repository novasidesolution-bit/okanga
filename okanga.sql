-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 12, 2024 at 08:09 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `okanga`
--

-- --------------------------------------------------------

--
-- Table structure for table `accounts`
--

CREATE TABLE `accounts` (
  `accountID` int(11) NOT NULL,
  `account_userid` int(11) NOT NULL,
  `account_bank` varchar(150) NOT NULL,
  `account_name` varchar(200) NOT NULL,
  `account_no` varchar(20) NOT NULL,
  `account_status` tinyint(1) NOT NULL DEFAULT 1,
  `account_company` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `approvals`
--

CREATE TABLE `approvals` (
  `approvalID` int(11) NOT NULL,
  `approval_projectid` int(11) NOT NULL,
  `approval_1` tinyint(1) NOT NULL DEFAULT 0,
  `approval_2` tinyint(1) NOT NULL DEFAULT 0,
  `approval_3` tinyint(1) NOT NULL DEFAULT 0,
  `approval_1_date` varchar(40) NOT NULL,
  `approval_2_date` varchar(40) NOT NULL,
  `approval_3_date` varchar(40) NOT NULL,
  `approval_1_comment` text NOT NULL,
  `approval_2_comment` text NOT NULL,
  `approval_3_comment` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `approvals`
--

INSERT INTO `approvals` (`approvalID`, `approval_projectid`, `approval_1`, `approval_2`, `approval_3`, `approval_1_date`, `approval_2_date`, `approval_3_date`, `approval_1_comment`, `approval_2_comment`, `approval_3_comment`) VALUES
(1, 1, 3, 3, 3, '0', '0', '28/08/2022 02:28:48 am', '0', '0', 'rgeger'),
(2, 2, 3, 3, 3, '0', '0', '28/08/2022 02:30:00 am', '0', '0', 'rrr'),
(3, 3, 3, 3, 3, '0', '0', '28/08/2022 02:30:44 am', '0', '0', 'goof');

-- --------------------------------------------------------

--
-- Table structure for table `bankpayments`
--

CREATE TABLE `bankpayments` (
  `bankpaymentID` int(11) NOT NULL,
  `bankpayment_managerid` int(11) NOT NULL,
  `bankpayment_branchid` int(11) NOT NULL,
  `bankpayment_due_date` varchar(20) NOT NULL,
  `bankpayment_amount` varchar(20) NOT NULL,
  `bankpayment_bank` varchar(50) NOT NULL,
  `bankpayment_proof` varchar(100) NOT NULL,
  `bankpayment_date` varchar(40) NOT NULL,
  `bankpayment_remarks` text NOT NULL,
  `bankpayment_status` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bankpayments`
--

INSERT INTO `bankpayments` (`bankpaymentID`, `bankpayment_managerid`, `bankpayment_branchid`, `bankpayment_due_date`, `bankpayment_amount`, `bankpayment_bank`, `bankpayment_proof`, `bankpayment_date`, `bankpayment_remarks`, `bankpayment_status`) VALUES
(1, 12, 2, '2024-05-14', '17200.00', 'diamond', '48258354_1715666763.pdf', '2024-05-14 07:06:03 am', 'Good', 1),
(2, 6, 1, '2024-04-01', '100898', 'stanbic', '86220316_1719163939.jpg', '2024-06-23 18:32:18 pm', 'gij;;l\';', 0);

-- --------------------------------------------------------

--
-- Table structure for table `bankpays`
--

CREATE TABLE `bankpays` (
  `bankpayID` int(11) NOT NULL,
  `bankpay_userid` int(11) NOT NULL,
  `bankpay_customer_branch_id` int(11) NOT NULL,
  `bankpay_depositor` varchar(100) NOT NULL,
  `bankpay_phone` varchar(20) NOT NULL,
  `bankpay_gateway` varchar(50) NOT NULL,
  `bankpay_file` varchar(100) NOT NULL,
  `bankpay_amount` int(50) NOT NULL DEFAULT 0,
  `bankpay_file_path` text NOT NULL,
  `bankpay_status` tinyint(1) NOT NULL,
  `bankpay_date` varchar(30) NOT NULL,
  `bankpay_approved_date` varchar(50) NOT NULL,
  `bankpay_rejected_date` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bankpays`
--

INSERT INTO `bankpays` (`bankpayID`, `bankpay_userid`, `bankpay_customer_branch_id`, `bankpay_depositor`, `bankpay_phone`, `bankpay_gateway`, `bankpay_file`, `bankpay_amount`, `bankpay_file_path`, `bankpay_status`, `bankpay_date`, `bankpay_approved_date`, `bankpay_rejected_date`) VALUES
(1, 27, 0, 'Harrison Onuoha', '+2348142814404', 'Mobile Transfer', '197032_1720770486.png', 500000, 'public/v1/assets/images/bank-uploads/197032_1720770486.png', 0, '2024-07-12 08:48:06 am', '2024-07-12 18:59:32 pm', '2024-07-12 19:01:33 pm'),
(2, 27, 0, 'Harrison Onuoha', '+2348142814404', 'Mobile Transfer', '546394_1720771058.png', 50000, 'public/v1/assets/images/bank-uploads/546394_1720771058.png', 1, '2024-07-12 08:57:37 am', '', ''),
(3, 27, 0, 'Commissioner For Petroleum', '+2348142814404', 'Bank Deposit', '345523_1720771750.jpg', 3000, 'public/v1/assets/images/bank-uploads/345523_1720771750.jpg', 2, '2024-07-12 09:09:09 am', '2024-07-12 18:59:19 pm', ''),
(4, 2, 0, 'Thomas Glover', '080 (369) 408-41', 'USSD Transfer', '681754_1720772679.pdf', 27000, 'public/v1/assets/images/bank-uploads/681754_1720772679.pdf', 1, '2024-07-12 09:24:38 am', '', ''),
(5, 2, 0, 'Kaye Livingston', '080 (353) 954-77', 'Mobile Transfer', '256683_1720772838.pdf', 1000, 'public/v1/assets/images/bank-uploads/256683_1720772838.pdf', 1, '2024-07-12 09:27:17 am', '', ''),
(6, 27, 0, 'Harrison Onuoha', '+2348142814404', 'Mobile Transfer', '107214_1720773025.jpg', 300000000, 'public/v1/assets/images/bank-uploads/107214_1720773025.jpg', 2, '2024-07-12 09:30:24 am', '2024-07-12 18:59:02 pm', ''),
(7, 25, 0, 'Harrison', '07034717488', 'Mobile Transfer', '766442_1720774122.jpg', 50000, 'public/v1/assets/images/bank-uploads/766442_1720774122.jpg', 1, '2024-07-12 09:48:41 am', '', ''),
(8, 2, 0, 'Avas Schemdules', '08107886654', 'USSD Transfer', '214867_1720804104.jpg', 100000, 'public/v1/assets/images/bank-uploads/214867_1720804104.jpg', 1, '2024-07-12 18:08:23 pm', '', '');

-- --------------------------------------------------------

--
-- Table structure for table `banks`
--

CREATE TABLE `banks` (
  `bankID` int(11) NOT NULL,
  `bank_userid` int(11) NOT NULL,
  `bank_code` varchar(20) NOT NULL,
  `bank_name` varchar(100) NOT NULL,
  `bank_accno` varchar(20) NOT NULL,
  `bank_accname` varchar(100) NOT NULL,
  `bank_acctype` varchar(30) NOT NULL,
  `bank_date` varchar(50) NOT NULL,
  `bank_status` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `banks`
--

INSERT INTO `banks` (`bankID`, `bank_userid`, `bank_code`, `bank_name`, `bank_accno`, `bank_accname`, `bank_acctype`, `bank_date`, `bank_status`) VALUES
(1, 6, '063', 'Diamond Bank', '0058890943', 'ABUCHI DANIEL NDUKA', 'Savings', '2024-03-02 14:37:43 pm', 1),
(2, 7, '232', 'Sterling Bank', '0080526011', 'ONUOHA OLUCHI HARRISON', 'Savings', '2024-04-30 14:58:51 pm', 1),
(3, 13, '044', 'Access Bank', '8106888077', 'ABUCHI DANIEL NDUKA', 'Savings', '2024-05-02 10:38:33 am', 1),
(4, 13, '063', 'Diamond Bank', '0040615368', 'DANIEL ABUCHI NDUKA', 'Savings', '2024-05-02 10:44:29 am', 1),
(5, 13, '070', 'Fidelity Bank', '6325227859', 'ABUCHI DANIEL NDUKA', 'Savings', '2024-05-02 10:46:53 am', 1);

-- --------------------------------------------------------

--
-- Table structure for table `beneficiaries`
--

CREATE TABLE `beneficiaries` (
  `beneficiaryID` int(11) NOT NULL,
  `beneficiary_userid` int(11) NOT NULL,
  `beneficiary_company` varchar(50) NOT NULL,
  `beneficiary_type` varchar(50) NOT NULL,
  `beneficiary_item` varchar(20) NOT NULL,
  `beneficiary_status` tinyint(1) NOT NULL DEFAULT 1,
  `beneficiary_date` varchar(30) NOT NULL,
  `beneficiary_name` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `beneficiaries`
--

INSERT INTO `beneficiaries` (`beneficiaryID`, `beneficiary_userid`, `beneficiary_company`, `beneficiary_type`, `beneficiary_item`, `beneficiary_status`, `beneficiary_date`, `beneficiary_name`) VALUES
(1, 1, 'MTN', 'Phone', '08106888077', 1, '2035-09-04 04:04:06', 'Oga Dan'),
(2, 1, 'MTN', 'Phone', '09136550889', 1, '2035-09-04 04:04:31', 'Cruz Daniel'),
(3, 1, 'Access', 'Acc/no', '0040615369', 1, '2035-09-04 04:04:31', 'Nduka Abuchi Daniel '),
(4, 1, 'MTN', 'Phone', '09136550888', 1, '2035-09-04 04:04:31', 'Cruz Daniel'),
(5, 1, 'MTN', 'Phone', '09136550887', 1, '2035-09-04 04:04:31', 'Cruz Daniel'),
(6, 1, 'MTN', 'Phone', '09136550886', 1, '2035-09-04 04:04:31', 'Cruz Daniel');

-- --------------------------------------------------------

--
-- Table structure for table `businesscategories`
--

CREATE TABLE `businesscategories` (
  `businesscategoryID` int(11) NOT NULL,
  `businesscategory_name` varchar(200) NOT NULL,
  `businesscategory_image` varchar(100) NOT NULL,
  `businesscategory_image_path` text NOT NULL,
  `businesscategory_status` tinyint(1) NOT NULL DEFAULT 1,
  `businesscategory_date` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `businesscategories`
--

INSERT INTO `businesscategories` (`businesscategoryID`, `businesscategory_name`, `businesscategory_image`, `businesscategory_image_path`, `businesscategory_status`, `businesscategory_date`) VALUES
(1, 'Women\'s Fashion', '1705673878.png', 'http://localhost/public/api/img/core-img/1705673878.png', 1, '2024-01-19 03:17:58 '),
(2, 'Groceries & Pets', '1705674235.png', 'http://localhost/public/api/img/core-img/1705674235.png', 1, '2024-01-19 03:23:54 '),
(3, 'Health & Beauty', '1705674296.png', 'http://localhost/public/api/img/core-img/1705674296.png', 1, '2024-01-19 03:24:55 '),
(4, 'Sports & Outdoors', '1705674372.png', 'http://localhost/public/api/img/core-img/1705674372.png', 1, '2024-01-19 03:26:12 '),
(5, 'Home Appliance', '1705674446.png', 'http://localhost/public/api/img/core-img/1705674446.png', 1, '2024-01-19 03:27:25 '),
(6, 'Tour & Travels', '1705674483.png', 'http://localhost/public/api/img/core-img/1705674483.png', 1, '2024-01-19 03:28:02 '),
(7, 'Mother & Baby', '1705674512.png', 'http://localhost/public/api/img/core-img/1705674512.png', 1, '2024-01-19 03:28:32 '),
(8, 'Clearance Sale', '1705674540.png', 'http://localhost/public/api/img/core-img/1705674540.png', 1, '2024-01-19 03:29:00 '),
(9, 'Food Items', '83329657_1715569581.png', 'http://localhost/public/api/img/core-img/83329657_1715569581.png', 0, '2024-05-13 04:06:21 ');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `categoryID` int(11) NOT NULL,
  `category_title` varchar(100) NOT NULL,
  `category_status` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`categoryID`, `category_title`, `category_status`) VALUES
(1, 'Business', 1),
(2, 'Forex', 1),
(3, 'Food Items', 1);

-- --------------------------------------------------------

--
-- Table structure for table `ci_sessions`
--

CREATE TABLE `ci_sessions` (
  `session_id` varchar(40) NOT NULL DEFAULT '0',
  `ip_address` varchar(45) NOT NULL DEFAULT '0',
  `user_agent` varchar(120) NOT NULL,
  `last_activity` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `user_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `collections`
--

CREATE TABLE `collections` (
  `collectionID` int(11) NOT NULL,
  `collection_code` varchar(50) NOT NULL,
  `collection_reference` varchar(30) NOT NULL,
  `collection_installmentid` varchar(30) NOT NULL,
  `collection_userid` varchar(20) NOT NULL,
  `collection_agentid` varchar(20) NOT NULL,
  `collection_agent_branchid` int(11) NOT NULL,
  `collection_amount` varchar(20) NOT NULL,
  `collection_method` varchar(50) NOT NULL DEFAULT 'Cash',
  `collection_date` varchar(30) NOT NULL,
  `collection_status` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `collections`
--

INSERT INTO `collections` (`collectionID`, `collection_code`, `collection_reference`, `collection_installmentid`, `collection_userid`, `collection_agentid`, `collection_agent_branchid`, `collection_amount`, `collection_method`, `collection_date`, `collection_status`) VALUES
(1, '8142814405_1719163175', '1719163175', '', '20', '4', 1, '1000', 'Cash', '2024-06-23', 1),
(2, '8142814405_1719163175', '1719164420', '', '20', '4', 1, '500', 'Cash', '2024-06-23', 0);

-- --------------------------------------------------------

--
-- Table structure for table `comments`
--

CREATE TABLE `comments` (
  `commentID` int(11) NOT NULL,
  `comment_name` varchar(100) NOT NULL,
  `comment_newsid` int(11) NOT NULL,
  `comment_email` varchar(100) NOT NULL,
  `comment_phone` varchar(20) NOT NULL,
  `comment_message` text NOT NULL,
  `comment_status` tinyint(1) NOT NULL DEFAULT 0,
  `comment_date` varchar(20) NOT NULL,
  `comment_time` varchar(10) NOT NULL,
  `comment_day` varchar(10) NOT NULL,
  `comment_month` varchar(10) NOT NULL,
  `comment_year` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `dailys`
--

CREATE TABLE `dailys` (
  `dailyID` int(11) NOT NULL,
  `daily_reference` varchar(30) NOT NULL,
  `daily_userid` int(11) NOT NULL,
  `daily_order_code` varchar(30) NOT NULL,
  `daily_mode` varchar(50) NOT NULL,
  `daily_turn` varchar(50) NOT NULL,
  `daily_subtotal` varchar(30) NOT NULL,
  `daily_initial_amount` varchar(30) NOT NULL,
  `daily_due_bal` varchar(30) NOT NULL,
  `daily_pay_date` varchar(50) NOT NULL,
  `daily_payment_method` varchar(50) NOT NULL,
  `daily_status` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `dailys`
--

INSERT INTO `dailys` (`dailyID`, `daily_reference`, `daily_userid`, `daily_order_code`, `daily_mode`, `daily_turn`, `daily_subtotal`, `daily_initial_amount`, `daily_due_bal`, `daily_pay_date`, `daily_payment_method`, `daily_status`) VALUES
(1, '', 20, '8142814405_1719163175', 'Daily', 'Daily', '11606', '1000', '10606', '2024-06-23', 'Daily', 1),
(2, '1719164420', 20, '8142814405_1719163175', 'Daily', 'Daily', '10606', '500', '10106', '2024-06-23', 'Cash', 0);

-- --------------------------------------------------------

--
-- Table structure for table `deliveryaddresses`
--

CREATE TABLE `deliveryaddresses` (
  `deliveryaddresseID` int(11) NOT NULL,
  `delivery_order_code` varchar(50) NOT NULL,
  `delivery_order_userid` int(11) NOT NULL,
  `delivery_order_lga` varchar(50) NOT NULL,
  `delivery_order_state` varchar(50) NOT NULL,
  `delivery_order_city` varchar(50) NOT NULL,
  `delivery_order_address` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `deliveryaddresses`
--

INSERT INTO `deliveryaddresses` (`deliveryaddresseID`, `delivery_order_code`, `delivery_order_userid`, `delivery_order_lga`, `delivery_order_state`, `delivery_order_city`, `delivery_order_address`) VALUES
(1, '8063846684_1719161359', 20, 'Onitsha North', 'Anambra', 'Onitsha', '27 Okey Okons Avenue GRA Phase 2 Onitsha, 27 Okey'),
(2, '8142814405_1719163175', 20, 'Onitsha North', 'Anambra', 'Onitsha', '27 Okey Okons Avenue GRA Phase 2 Onitsha, 27 Okey');

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `employeeID` int(11) NOT NULL,
  `employee_branchid` int(11) NOT NULL,
  `employee_name` varchar(100) NOT NULL,
  `employee_sex` varchar(20) NOT NULL,
  `employee_phone` varchar(20) NOT NULL,
  `employee_email` varchar(100) NOT NULL,
  `employee_dob` varchar(30) NOT NULL,
  `employee_passport` varchar(50) NOT NULL,
  `employee_landmark` text NOT NULL,
  `employee_address` varchar(200) NOT NULL,
  `employee_state` varchar(100) NOT NULL,
  `employee_lga` varchar(100) NOT NULL,
  `employee_created` varchar(30) NOT NULL,
  `employee_role` varchar(30) NOT NULL,
  `employee_status` tinyint(1) NOT NULL DEFAULT 1,
  `employee_addedby` int(11) NOT NULL,
  `employee_datejoining` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`employeeID`, `employee_branchid`, `employee_name`, `employee_sex`, `employee_phone`, `employee_email`, `employee_dob`, `employee_passport`, `employee_landmark`, `employee_address`, `employee_state`, `employee_lga`, `employee_created`, `employee_role`, `employee_status`, `employee_addedby`, `employee_datejoining`) VALUES
(1, 1, 'John Deo', 'Male', '08106888077', 'superadmin@gmail.com', '1988-11-11', '60278621_1711903069.png', 'Near Obiano Ultra Modern Park', '180 Obodo-ukwu Road, Okpoko, Ogbaru', 'Anambra', 'Onitsha South', '', 'superadmin', 1, 1, '2024-03-31'),
(2, 3, 'Mary Chapman', 'Female', '08106888071', 'sugunof@mailinator.com', '1973-10-26', '65137485_1715572350.png', 'In qui debitis dolor', '180 Obodo-ukwu road', 'Anambra', 'Onitsha South', '2024-03-31', '', 1, 1, '1973-05-22'),
(3, 0, 'Abuchi Nduka', 'Male', '08106888072', 'levefolu@mailinator.com', '2015-10-31', '78589540_1711903287.jpg', 'Sequi earum molestia', 'No 17 Nnobi Road', 'Borno', 'Askira-Uba', '2024-03-31', '', 1, 1, '2022-01-02'),
(4, 6, 'Ulric Cross', 'Other', '08106888073', 'tugaqer@mailinator.com', '2018-03-15', '38265390_1711903400.jpg', 'Laboris dolor et ven', 'No 10 Ntueke Street, Awada', 'Anambra', 'Idemili North', '2024-03-31', '', 1, 1, '2022-10-14'),
(5, 1, 'Emmanuel Adkins', 'Female', '08106888074', 'qedizuso@mailinator.com', '2023-09-07', '64273818_1712038415.jpg', 'Aut voluptatem quos', 'No 35 B Abada Market, Head Bridge, Onitsha', 'Anambra', 'Ogbaru', '2024-03-31', '', 1, 1, '1991-10-22'),
(6, 9, 'Rose', 'Female', '07034717488', 'rosyrose317@gmail.com', '2021-09-16', '43986236_1714480989.jpg', 'Upper Iweka', '41 new market road, onitsha', 'Anambra', 'Onitsha North', '2024-04-30', '', 1, 7, '2024-04-30'),
(7, 2, 'Kadeem Hines', 'Other', '08106888033', 'kadeem.hines@okanga.ng', '2010-06-22', '08954437_1714654037.png', 'Qui tempora exercita', '126 Porth Harcourt Road, fegge, Onitsha', 'Anambra', 'Onitsha South', '2024-05-02', '', 1, 1, '2011-06-01'),
(8, 3, 'Xerxes Skinner', 'Male', '08109776654', 'xerxes.skinner@okanga.ng', '1979-02-21', '32060312_1715293314.png', 'Quis tempora dolorem', 'Bridge Head Onitsha', 'Anambra', 'Onitsha South', '2024-05-09', '', 1, 3, '2002-11-15'),
(9, 1, 'Ugbani Ujunwa', 'Female', '08106888076', 'castor.hobbs@okanga.ng', '1972-02-23', '87852305_1715572306.png', 'Dolore explicabo La', 'Ose', 'Anambra', 'Onitsha North', '2024-05-13', '', 1, 3, '2012-10-29'),
(10, 2, 'Uche Okolie', 'Male', '09017888655', 'uche@okanga.ng', '2024-04-29', '11822036_1715666651.png', 'Eke Awka', 'Eke Awka', 'Anambra', 'Awka South', '2024-05-14', '', 1, 1, '2024-05-14');

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

CREATE TABLE `events` (
  `eventID` int(11) NOT NULL,
  `event_title` varchar(200) NOT NULL,
  `event_cat` int(11) NOT NULL,
  `event_start` varchar(20) NOT NULL,
  `event_end` varchar(20) NOT NULL,
  `event_timein` varchar(20) NOT NULL,
  `event_timeout` varchar(20) NOT NULL,
  `event_location` varchar(250) NOT NULL,
  `event_file` varchar(100) NOT NULL,
  `event_date` varchar(20) NOT NULL,
  `event_desc` text NOT NULL,
  `event_status` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `faqs`
--

CREATE TABLE `faqs` (
  `faqsID` int(11) NOT NULL,
  `faqs_q` text NOT NULL,
  `faqs_a` text NOT NULL,
  `faqs_status` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `faqs`
--

INSERT INTO `faqs` (`faqsID`, `faqs_q`, `faqs_a`, `faqs_status`) VALUES
(1, 'dfasdf', 'Sint officiis eum c', 1),
(2, 'Qui laboriosam vel ', 'Necessitatibus sed n', 1),
(3, 'Anim proident nostr', 'Deserunt nesciunt i', 1);

-- --------------------------------------------------------

--
-- Table structure for table `files`
--

CREATE TABLE `files` (
  `fileID` int(11) NOT NULL,
  `file_title` varchar(200) NOT NULL,
  `file_desc` text NOT NULL,
  `file_file` varchar(100) NOT NULL,
  `file_type` varchar(30) NOT NULL,
  `file_filemime` varchar(30) NOT NULL,
  `file_status` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `fileuploads`
--

CREATE TABLE `fileuploads` (
  `fileuploadID` int(11) NOT NULL,
  `file_product_id` int(11) NOT NULL,
  `file_name` text NOT NULL,
  `file_path` text NOT NULL,
  `file_mime` varchar(200) NOT NULL,
  `file_type` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `fileuploads`
--

INSERT INTO `fileuploads` (`fileuploadID`, `file_product_id`, `file_name`, `file_path`, `file_mime`, `file_type`) VALUES
(1, 1, '76570120_1719150627.avif', 'https://app.okanga.ng/public/api/img/product/new/76570120_1719150627.avif', 'image/avif', 'avif');

-- --------------------------------------------------------

--
-- Table structure for table `histories`
--

CREATE TABLE `histories` (
  `historyID` int(11) NOT NULL,
  `history_category` varchar(30) NOT NULL,
  `history_reference` varchar(50) NOT NULL,
  `history_userid` int(11) NOT NULL,
  `history_type` varchar(50) NOT NULL,
  `history_desc` text NOT NULL,
  `history_amount` varchar(30) NOT NULL,
  `history_payment_method` varchar(50) NOT NULL,
  `history_status` int(11) NOT NULL,
  `history_date` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `histories`
--

INSERT INTO `histories` (`historyID`, `history_category`, `history_reference`, `history_userid`, `history_type`, `history_desc`, `history_amount`, `history_payment_method`, `history_status`, `history_date`) VALUES
(1, 'Funding', '1719161268', 20, 'Wallet Funding', 'Your wallet was successfully funded with ₦3,000.00', '3000', 'Paystack', 1, '2024-06-23'),
(2, 'Order', '1719161361', 20, 'Installment Payment', 'Payment of  ₦2,901.50 from your Wallet was successful', '2901.50', 'Wallet', 1, '2024-06-23'),
(3, 'Order', '1719163175', 20, 'Daily Payment', 'A cash payment  of  ₦1,000.00was successful', '1000', 'Cash', 1, '2024-06-23');

-- --------------------------------------------------------

--
-- Table structure for table `installments`
--

CREATE TABLE `installments` (
  `installmentID` int(11) NOT NULL,
  `installment_userid` int(11) NOT NULL,
  `installment_order_code` varchar(50) NOT NULL,
  `installment_mode` varchar(30) NOT NULL,
  `installment_turn` varchar(30) NOT NULL,
  `installment_initial_amount` varchar(50) NOT NULL,
  `installment_pay_date` varchar(50) NOT NULL,
  `installment_next_due_date` varchar(50) NOT NULL,
  `installment_payment_method` varchar(50) NOT NULL,
  `installment_status` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `installments`
--

INSERT INTO `installments` (`installmentID`, `installment_userid`, `installment_order_code`, `installment_mode`, `installment_turn`, `installment_initial_amount`, `installment_pay_date`, `installment_next_due_date`, `installment_payment_method`, `installment_status`) VALUES
(1, 20, '8063846684_1719161359', 'weeks', '4', '2901.50', '2024-06-23 17:49:21 pm', '2024-06-23', 'Wallet', 1),
(2, 20, '8063846684_1719161359', 'weeks', '4', '2901.50', '', '2024-06-30', 'Wallet', 0),
(3, 20, '8063846684_1719161359', 'weeks', '4', '2901.50', '', '2024-07-07', 'Wallet', 0),
(4, 20, '8063846684_1719161359', 'weeks', '4', '2901.50', '', '2024-07-14', 'Wallet', 0);

-- --------------------------------------------------------

--
-- Table structure for table `likes`
--

CREATE TABLE `likes` (
  `likeID` int(11) NOT NULL,
  `like_newsID` int(11) NOT NULL,
  `like_ip` varchar(30) NOT NULL,
  `like_value` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `locations`
--

CREATE TABLE `locations` (
  `locationID` int(11) NOT NULL,
  `location_name` varchar(150) NOT NULL,
  `location_state` varchar(50) NOT NULL,
  `location_lga` varchar(50) NOT NULL,
  `location_address` varchar(100) NOT NULL,
  `location_status` tinyint(1) NOT NULL DEFAULT 1,
  `location_date` varchar(50) NOT NULL,
  `location_creator` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `locations`
--

INSERT INTO `locations` (`locationID`, `location_name`, `location_state`, `location_lga`, `location_address`, `location_status`, `location_date`, `location_creator`) VALUES
(1, 'Onimark', 'Anambra', 'Onitsha North', 'Ose', 1, '2024-05-04 09:57:41 am', 1),
(2, 'Awkmark', 'Anambra', 'Awka South', 'Eke Awka', 1, '2024-05-04 09:58:49 am', 1),
(3, 'ONIHEAD', 'Anambra', 'Onitsha South', 'Bridge Head Onitsha', 1, '2024-05-04 09:59:52 am', 1),
(4, 'ONI33', 'Anambra', 'Onitsha North', '33 Onitsha', 1, '2024-05-04 10:00:39 am', 1),
(5, 'NNEMARK', 'Anambra', 'Nnewi North', 'Nnewi Market', 1, '2024-05-04 10:01:51 am', 1);

-- --------------------------------------------------------

--
-- Table structure for table `locationwallets`
--

CREATE TABLE `locationwallets` (
  `locationwalletID` int(11) NOT NULL,
  `location_wallet_branchid` int(11) NOT NULL,
  `location_wallet_total` varchar(50) NOT NULL,
  `location_wallet_collection` varchar(50) NOT NULL,
  `location_wallet_status` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `locationwallets`
--

INSERT INTO `locationwallets` (`locationwalletID`, `location_wallet_branchid`, `location_wallet_total`, `location_wallet_collection`, `location_wallet_status`) VALUES
(1, 1, '0', '63138', 1),
(2, 2, '0', '0', 1),
(3, 3, '0', '0', 1),
(4, 4, '0', '0', 1),
(5, 5, '0', '0', 1);

-- --------------------------------------------------------

--
-- Table structure for table `logs`
--

CREATE TABLE `logs` (
  `logID` int(11) NOT NULL,
  `log_userid` int(11) NOT NULL,
  `log_desc` text NOT NULL,
  `log_date` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `messageID` int(11) NOT NULL,
  `message_name` varchar(200) NOT NULL,
  `message_phone` varchar(20) DEFAULT NULL,
  `message_email` varchar(100) NOT NULL,
  `message_subject` varchar(200) DEFAULT NULL,
  `message_text` text NOT NULL,
  `message_date` varchar(30) NOT NULL,
  `message_status` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `oncepayments`
--

CREATE TABLE `oncepayments` (
  `oncepaymentID` int(11) NOT NULL,
  `oncepayment_userid` int(11) NOT NULL,
  `oncepayment_order_code` varchar(50) NOT NULL,
  `oncepayment_mode` varchar(50) NOT NULL,
  `oncepayment_turn` varchar(50) NOT NULL,
  `oncepayment_initial_amount` varchar(50) NOT NULL,
  `oncepayment_due_bal` varchar(50) NOT NULL,
  `oncepayment_pay_date` varchar(50) NOT NULL,
  `oncepayment_next_due_date` varchar(50) NOT NULL,
  `oncepayment_payment_method` varchar(50) NOT NULL,
  `oncepayment_status` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ordercollections`
--

CREATE TABLE `ordercollections` (
  `ordercollectionID` int(11) NOT NULL,
  `order_collection_code` varchar(100) NOT NULL,
  `order_collection_reference` varchar(50) NOT NULL,
  `order_collection_userid` int(11) NOT NULL,
  `order_collection_agentid` int(11) NOT NULL,
  `order_collection_amount` varchar(30) NOT NULL,
  `order_collection_method` varchar(30) NOT NULL,
  `order_collection_mode` varchar(30) NOT NULL,
  `order_collection_date` varchar(40) NOT NULL,
  `order_collection_status` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `orderID` int(11) NOT NULL,
  `order_rowid` varchar(100) NOT NULL,
  `order_itemid` int(11) NOT NULL,
  `order_code` varchar(30) NOT NULL,
  `order_userid` int(11) NOT NULL,
  `order_payment_mode` varchar(30) NOT NULL,
  `order_paycat` varchar(100) NOT NULL,
  `order_qty` varchar(30) NOT NULL,
  `order_insurance` varchar(50) NOT NULL,
  `order_price` varchar(50) NOT NULL,
  `order_subtotal` varchar(50) NOT NULL,
  `order_amount` varchar(50) NOT NULL,
  `order_date` varchar(50) NOT NULL,
  `order_status` tinyint(1) NOT NULL,
  `order_sales_commission` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`orderID`, `order_rowid`, `order_itemid`, `order_code`, `order_userid`, `order_payment_mode`, `order_paycat`, `order_qty`, `order_insurance`, `order_price`, `order_subtotal`, `order_amount`, `order_date`, `order_status`, `order_sales_commission`) VALUES
(1, '3b9d9ef996e29c406af48b6bbc861b42', 1, '8063846684_1719161359', 20, 'Installment', '4 weeks Installment', '1', '0', '2000', '2000', '11606', '2024-06-23 17:49:19 pm', 0, 0),
(2, '3b9d9ef996e29c406af48b6bbc861b42', 1, '8142814405_1719163175', 20, 'Daily', ' Daily Payment', '1', '0', '2000', '2000', '11606.00', '2024-06-23 18:19:34 pm', 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `permissionID` int(11) NOT NULL,
  `permission_userid` varchar(40) NOT NULL,
  `permission_insert` varchar(40) NOT NULL,
  `permission_update` varchar(40) NOT NULL,
  `permission_delete` varchar(40) NOT NULL,
  `permission_read` varchar(40) NOT NULL,
  `permission_date` varchar(40) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `posts`
--

CREATE TABLE `posts` (
  `postID` int(11) NOT NULL,
  `post_title` varchar(200) NOT NULL,
  `post_msg` text NOT NULL,
  `post_author` int(11) NOT NULL,
  `post_tags` varchar(200) NOT NULL,
  `post_images` varchar(30) NOT NULL,
  `post_cat` int(11) NOT NULL,
  `post_status` tinyint(1) NOT NULL DEFAULT 0,
  `post_publish_date` varchar(50) NOT NULL,
  `post_date` varchar(30) NOT NULL,
  `post_privacy` varchar(50) DEFAULT NULL,
  `post_content_type` varchar(30) NOT NULL,
  `post_publish_status` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `posts`
--

INSERT INTO `posts` (`postID`, `post_title`, `post_msg`, `post_author`, `post_tags`, `post_images`, `post_cat`, `post_status`, `post_publish_date`, `post_date`, `post_privacy`, `post_content_type`, `post_publish_status`) VALUES
(1, 'How to trade dollar', '<p>Unlock your earning potential with FXTM&trade;. No hidden fees. Start your&nbsp;<em>trading</em>&nbsp;journey today.&nbsp;<em>Trade</em>&nbsp;smarter, not harder with FXTM&trade;. Winners of 48+ awards. Fully regulated &amp; secure. Investing Made Simple. Low Spreads. Free Deposits. Basic &amp; Advanced Guides.</p>\r\n', 1, '[{\"value\":\"Dollar\"}]', '87434917_1711690825.jpg', 2, 1, '2024-03-29', 'Mar 29, 2024', 'Public', '1', 'Not Approved');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `productID` int(11) NOT NULL,
  `product_code` varchar(30) NOT NULL,
  `product_name` varchar(100) NOT NULL,
  `product_image` varchar(100) NOT NULL,
  `product_current_price` varchar(20) NOT NULL,
  `product_old_price` varchar(20) NOT NULL,
  `product_categoryid` int(11) NOT NULL,
  `product_brand` varchar(100) NOT NULL,
  `product_featured` varchar(50) NOT NULL,
  `product_description` text NOT NULL,
  `product_isflash` varchar(50) NOT NULL,
  `product_tag` varchar(50) NOT NULL,
  `product_date` varchar(50) NOT NULL,
  `product_status` tinyint(1) NOT NULL DEFAULT 1,
  `product_posterid` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`productID`, `product_code`, `product_name`, `product_image`, `product_current_price`, `product_old_price`, `product_categoryid`, `product_brand`, `product_featured`, `product_description`, `product_isflash`, `product_tag`, `product_date`, `product_status`, `product_posterid`) VALUES
(1, 'PRDC-7865133401', 'LG Television ', 'uploaded', '2000', '3000', 5, '', 'Featured Products', '<p>LG TV</p>\r\n\r\n<p>Smart TV</p>\r\n\r\n<p>&nbsp;</p>\r\n', '2024-06-24', 'On Sale', '2024-06-23 14:50:27 pm', 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `profiles`
--

CREATE TABLE `profiles` (
  `profileID` int(11) NOT NULL,
  `profile_userid` int(11) NOT NULL,
  `profile_organization` text NOT NULL,
  `profile_url` text NOT NULL,
  `profile_cp` varchar(200) NOT NULL,
  `profile_cphone` varchar(50) NOT NULL,
  `profile_telephone` varchar(100) NOT NULL,
  `profile_email` varchar(100) NOT NULL,
  `profile_chq` varchar(200) NOT NULL,
  `profile_rcno` varchar(50) NOT NULL,
  `profile_status` tinyint(1) NOT NULL DEFAULT 1,
  `profile_date` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `states`
--

CREATE TABLE `states` (
  `stateID` int(11) NOT NULL,
  `state_name` varchar(60) NOT NULL,
  `state_charge` varchar(20) NOT NULL,
  `state_percent` varchar(20) NOT NULL,
  `state_status` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `states`
--

INSERT INTO `states` (`stateID`, `state_name`, `state_charge`, `state_percent`, `state_status`) VALUES
(1, 'Abia', '1000', '2', 1),
(2, 'Adamawa', '2500', '2', 1),
(3, 'AkwaIbom', '4000', '2', 1),
(4, 'Anambra', '1000', '2', 1),
(5, 'Bauchi', '4000', '2', 1),
(6, 'Bayelsa', '4000', '2.5', 1),
(7, 'Benue', '4000', '2', 1),
(8, 'Borno', '4000', '2', 1),
(9, 'Crossrivers', '4000', '2', 1),
(10, 'Delta', '1000', '2', 1),
(11, 'Ebonyi', '1000', '2', 1),
(12, 'Edo', '4000', '2', 1),
(13, 'Ekiti', '4000', '2', 1),
(14, 'Enugu', '1000', '2', 1),
(15, 'FCT', '4000', '2', 1),
(16, 'Gombe', '4000', '2', 1),
(17, 'Imo', '1000', '2', 1),
(18, 'Jigawa', '4000', '2', 1),
(19, 'Kaduna', '4000', '2', 1),
(20, 'Kano', '4000', '2', 1),
(21, 'Katsina', '4000', '2', 1),
(22, 'Kebbi', '4000', '2', 1),
(23, 'Kogi', '4000', '2', 1),
(24, 'Kwara', '4000', '2', 1),
(25, 'Lagos', '4000', '2', 1),
(26, 'Nassarawa', '4000', '2', 1),
(27, 'Niger', '4000', '2', 1),
(28, 'Ogun', '4000', '2', 1),
(29, 'Ondo', '4000', '2', 1),
(30, 'Osun', '4000', '2', 1),
(31, 'Oyo', '4000', '2', 1),
(32, 'Plateau', '4000', '2', 1),
(33, 'Rivers', '4000', '2', 1),
(34, 'Sokoto', '4000', '2', 1),
(35, 'Taraba', '4000', '2', 1),
(36, 'Yobe', '4000', '2', 1),
(37, 'Zamfara', '4000', '2', 1);

-- --------------------------------------------------------

--
-- Table structure for table `teams`
--

CREATE TABLE `teams` (
  `teamID` int(11) NOT NULL,
  `team_empid` int(11) NOT NULL,
  `team_position` varchar(100) NOT NULL,
  `team_category` varchar(30) NOT NULL,
  `team_date` varchar(30) NOT NULL,
  `team_status` tinyint(1) NOT NULL DEFAULT 1,
  `team_facebook` text NOT NULL,
  `team_twitter` text NOT NULL,
  `team_instagram` text NOT NULL,
  `team_linkedin` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `testimonials`
--

CREATE TABLE `testimonials` (
  `testimonialID` int(11) NOT NULL,
  `testimonial_membershipid` int(11) NOT NULL,
  `testimonial_msg` text NOT NULL,
  `testimonial_date` varchar(100) NOT NULL,
  `testimonial_status` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `userID` int(11) NOT NULL COMMENT 'Primary Key',
  `user_branchid` int(11) NOT NULL DEFAULT 0,
  `user_emp_id` int(11) NOT NULL DEFAULT 0,
  `user_code` varchar(100) NOT NULL COMMENT 'usercode',
  `user_fullname` varchar(100) NOT NULL COMMENT 'name',
  `user_role` varchar(20) NOT NULL DEFAULT '''''''''''''''user''''''''''''''' COMMENT 'role',
  `user_phone` varchar(100) NOT NULL COMMENT 'phone',
  `user_email` varchar(100) NOT NULL COMMENT 'email',
  `user_password` varchar(100) NOT NULL COMMENT 'password',
  `user_ref` varchar(30) NOT NULL,
  `user_recap` varchar(100) NOT NULL COMMENT 'recap',
  `user_passport` text NOT NULL,
  `user_passport_path` text NOT NULL,
  `user_gids` varchar(200) NOT NULL,
  `user_gids_path` text NOT NULL,
  `user_created_at` varchar(50) NOT NULL COMMENT 'creation date',
  `user_token_link` text NOT NULL,
  `user_token` text NOT NULL,
  `user_otp` int(11) NOT NULL,
  `user_activation` tinyint(1) NOT NULL DEFAULT 0,
  `stage_mode` varchar(25) NOT NULL DEFAULT 'demo' COMMENT 'api_mode',
  `user_status` varchar(100) NOT NULL COMMENT 'user_status',
  `user_dob` varchar(40) NOT NULL,
  `user_sex` varchar(40) NOT NULL,
  `user_country` varchar(50) NOT NULL,
  `user_state` varchar(50) NOT NULL,
  `user_lga` varchar(100) NOT NULL,
  `user_town` varchar(200) NOT NULL,
  `user_address` varchar(250) NOT NULL,
  `user_tpin` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`userID`, `user_branchid`, `user_emp_id`, `user_code`, `user_fullname`, `user_role`, `user_phone`, `user_email`, `user_password`, `user_ref`, `user_recap`, `user_passport`, `user_passport_path`, `user_gids`, `user_gids_path`, `user_created_at`, `user_token_link`, `user_token`, `user_otp`, `user_activation`, `stage_mode`, `user_status`, `user_dob`, `user_sex`, `user_country`, `user_state`, `user_lga`, `user_town`, `user_address`, `user_tpin`) VALUES
(1, 0, 1, '8106888077', 'John Deo', 'superadmin', '08106888077', 'superadmin@okanga.ng', '$2y$10$Q5Kbbd4L02hikrVcEkXTxeG595qtEBh4F6idsguKWpsy8Ol0vLbee', 'Nill', 'Dan2dend.@123', '60278621_1711903069.png', 'http://localhost//public/v1/assets/images/uploads/873251_1705598256.jpg', '673722_1705598256.png', 'http://localhost//public/v1/assets/images/uploads/673722_1705598256.png', '18/01/2024 18:17:36 pm', 'http://localhost//auth/confirm/Zngtc2VjLWtleS02bjRiY2Vqbzhna29oNWd6NWs4cg==', 'Zngtc2VjLWtleS02bjRiY2Vqbzhna29oNWd6NWs4cg==', 0, 0, 'live', '1', '1988-11-11', 'Male', 'NG', 'Nill', 'Nill', '', 'Nill', 8077),
(2, 0, 0, '8142814404', 'Harrison Nduka', 'user', '08142814404', 'user@okanga.ng', '$2y$10$qOT4.GhwSNlZgh/qH4nFb.kqHXGT8p6RqSzW3/GZSTdR4dKGZt9j6', '4', 'Mchenry@123', '', '', '', '', '03/05/2024 19:12:16 pm', 'http://localhost//auth/confirm/Zngtc2VjLWtleS10cmpyYWZobTVqdWo4NDFrN2todA==', 'Zngtc2VjLWtleS10cmpyYWZobTVqdWo4NDFrN2todA==', 0, 0, 'live', '1', '1986-12-11', 'Male', 'NG', 'Nill', 'Nill', '', 'Nill', 1234),
(3, 0, 2, '8142914404', 'Emeka Udeh', 'admin', '08142914404', 'admin@okanga.ng', '$2y$10$VV5F7mu26oIbpvfDHekbVOrFrTREOowFwkIse/KmfMy/Mza4VRwcG', '3', 'Mchenry@123', '', '', '', '', '03/05/2024 19:13:38 pm', '', '', 0, 0, 'live', '1', '1986-12-11', 'Male', 'NG', 'Nill', 'Nill', '', 'Nill', 1234),
(4, 1, 3, '8142814405', 'Mark Cruz', 'agent', '08142814405', 'agent@okanga.ng', '$2y$10$/fCN0eFeuPBGWivH2CmJFO/1hX8r6X8nGobFxXH18W/7.cSdZSdkC', '3', 'Mchenry@123', '', '', '', '', '03/05/2024 19:14:35 pm', '', '', 0, 0, 'live', '1', '1986-12-11', 'Female', 'NG', 'Nill', 'Nill', '', 'Nill', 1234),
(5, 1, 8, '1715293456', 'Xerxes Skinner', 'agent', '08109776654', 'xerxes.skinner@okanga.ng', '$2y$10$ltYpg1YNo2ltQYGEz/CGpuKMqHYUlofHakSgeqsXEWStK/9Gt23ti', '', '123456', '32060312_1715293314.png', '', '', '', '2024-05-09', '', '', 0, 0, 'demo', '1', '', '', '', '', '', '', '', 0),
(6, 1, 9, '1715571305', 'Ugbani Ujunwa', 'staff', '08106888076', 'manager@okanga.ng', '$2y$10$n0qih9KLfCeakLbAp0cvi.b1jczu.88C.zbz5W04FyMMSp3yRNU0C', '', 'Mchenry@123', '87852305_1715572306.png', '', '', '', '2024-05-13', '', '', 0, 0, 'demo', '1', '', '', '', '', '', '', '', 0),
(7, 0, 0, '8055867271', 'Sylvia Guerra', 'user', '08055867271', 'sylvia.guerra@okanga.ng', '$2y$10$YFKx8gTTDkHfFJg4WT0LFOW1Vzmot2LvRqQob7pNf9Up46WMA7Z2u', '3', 'Mchenry@123', '', '', '', '', '13/05/2024 04:58:37 am', '', '', 0, 0, 'live', '1', '1980-11-23', 'Female', 'NG', 'Nill', 'Nill', '', 'Nill', 1521),
(8, 0, 0, '8036659221', 'Colette Bean', 'user', '08036659221', 'colette.bean@okanga.ng', '$2y$10$EnuZsIPfM3IFRzj0TMyoD.E7U15GHHsSmT7wN.Hf8UsMDE/kypdVe', '3', 'Mchenry@123', '', '', '', '', '13/05/2024 04:58:54 am', '', '', 0, 0, 'live', '1', '1974-5-21', 'Female', 'NG', 'Nill', 'Nill', '', 'Nill', 9823),
(9, 0, 0, '8057563925', 'Tana Parks', 'user', '08057563925', 'aliensoftweb@yahoo.com', '$2y$10$hmu5bOJk3CQ/T5tf6nIRYO9FPmTd6EXIiyGjXVphH04uEvw8CY6BC', '3', 'Mchenry@123', '', '', '', '', '13/05/2024 04:59:12 am', '', '', 0, 0, 'live', '1', '2006-8-8', 'Female', 'NG', 'Nill', 'Nill', '', 'Nill', 7634),
(10, 2, 7, '1715666183', 'Kadeem Hines', 'agent', '08106888033', 'kadeem.hines@okanga.ng', '$2y$10$bcFeDT/NLm7cboGGtjf/guzdeNfszQLilZ7ZjpSGHq2osbiwhI5/G', '', 'Mchenry@123', '08954437_1714654037.png', '', '', '', '2024-05-14', '', '', 0, 0, 'demo', '1', '', '', '', '', '', '', '', 0),
(11, 6, 4, '1715666381', 'Ulric Cross', 'staff', '08106888073', 'tugaqer@mailinator.com', '$2y$10$mwaSoyjoMO4tFzwd3x0RXubiF6z5ROF/Wj2091VyInweKGcdA/hgO', '', 'Mchenry@123', '38265390_1711903400.jpg', '', '', '', '2024-05-14', '', '', 0, 0, 'demo', '1', '', '', '', '', '', '', '', 0),
(12, 2, 10, '1715666674', 'Uche Okolie', 'staff', '09017888655', 'uche@okanga.ng', '$2y$10$a312AUdZ8rHcNPG9clTP4O5fNWJ5grrtaymIrwoScn1AO3paGhYFG', '', 'Mchenry@123', '11822036_1715666651.png', '', '', '', '2024-05-14', '', '', 0, 0, 'demo', '1', '', '', '', '', '', '', '', 0),
(13, 0, 0, '8090832944', 'Donna Galloway', 'user', '08090832944', 'donna.galloway@frontierw3.com', '$2y$10$.32GbxwWBlcdD/YMOB1u6uuHS0F5bA8cGEqtK.fmsJqtH4leQZWem', '5', 'Mchenry@123', '', '', '', '', '31/05/2024 06:03:40 am', '', '', 0, 0, 'live', '1', '1975-3-10', 'Female', 'NG', 'Nill', 'Nill', '', 'Nill', 8298),
(14, 0, 0, '8046591937', 'Bruno Patton', 'user', '08046591937', 'bruno.patton@frontierw3.com', '$2y$10$QcS4BAufVGMCAD7WzwRPKe6PvcYg.6mJUujXGCqmitOJGglZrwM4G', '5', 'Mchenry@123', '', '', '', '', '31/05/2024 06:03:56 am', '', '', 0, 0, 'live', '1', '1983-9-4', 'Male', 'NG', 'Nill', 'Nill', '', 'Nill', 6000),
(15, 0, 0, '8012893856', 'Hanna Ellis', 'user', '08012893856', 'hanna.ellis@frontierw3.com', '$2y$10$vdEFZVmPa4Hw2.5QaqGP3umEt0ehc3ksU3.UD6GKXPSyQtNFHohKi', '5', 'Mchenry@123', '', '', '', '', '31/05/2024 06:04:08 am', '', '', 0, 0, 'live', '1', '2017-12-6', 'Female', 'NG', 'Nill', 'Nill', '', 'Nill', 1100),
(16, 0, 0, '8035394482', 'Buffy Berger', 'user', '08035394482', 'buffy.berger@frontierw3.com', '$2y$10$dIraXCVT57mjug8p0PEhR.C5DlPhIiSgNlwauJ5JRzUE99BpL0ML.', '5', 'Mchenry@123', '', '', '', '', '31/05/2024 06:04:22 am', '', '', 0, 0, 'live', '1', '1972-2-17', 'Male', 'NG', 'Nill', 'Nill', '', 'Nill', 6680),
(17, 0, 0, '8053188620', 'Eve Mayer', 'user', '08053188620', 'eve.mayer@frontierw3.com', '$2y$10$P3aCCwXV5wMF3tVzOA83JuaV.tin1.plB3cO5MzVuxV0y8lRKnS3W', '5', 'Mchenry@123', '', '', '', '', '31/05/2024 06:04:37 am', '', '', 0, 0, 'live', '1', '2014-7-10', 'Male', 'NG', 'Nill', 'Nill', '', 'Nill', 3500),
(18, 0, 0, '7033165512', 'Nwadike Ebere Christiana ', 'user', '07033165512', 'mrsjeffebere@gmail.com', '$2y$10$hmqfFvdDnz8wjGPuxlnNTewm4QBmZH9zDS81bjyhp0J.V4jEJ6fz6', 'Nill', 'Ebeco@12', '', '', '', '', '23/06/2024 16:18:51 pm', '', '', 0, 0, 'live', '1', '1986-9-8', 'Female', 'NG', 'Nill', 'Nill', '', 'Nill', 4321),
(19, 0, 0, '7031275284', 'Eze', 'user', '07031275284', 'ezenkechinyere3@gmail.com', '$2y$10$COhqdobbLyrWrD8Z/4rqEeVrx/5A2FyHc0T8RlLyFcPvsFqjM9qHa', 'Nill', '19853Nkechi@', '', '', '', '', '23/06/2024 16:54:58 pm', '', '', 0, 0, 'live', '1', '1986-7-3', 'Female', 'NG', 'Nill', 'Nill', '', 'Nill', 1144),
(20, 0, 0, '8063846684', 'Njoku Stella', 'user', '08063846684', 'stellanjuko@gmail.com', '$2y$10$quzqUPt8knhG.w8vzvDC0OX.IRCnC6hFB3XZG4VmAUb9pvfBaqOZS', '3', 'Stella@1234', '', '', '', '', '23/06/2024 16:55:32 pm', '', '', 0, 0, 'live', '1', '1900-2-14', 'Female', 'NG', 'Nill', 'Nill', '', 'Nill', 1234),
(21, 0, 0, '8174651414', 'Patrick Nneka', 'user', '08174651414', 'nnekapatrick01@gmail.com', '$2y$10$9A9wD2KBtV8hnxSRyDPjAeHbcmi1zRD1iRTekh./RCAjUoft2aSsK', 'Nill', 'Nneka@1234', '', '', '', '', '23/06/2024 16:55:42 pm', '', '', 0, 0, 'live', '1', '1994-3-23', 'Female', 'NG', 'Nill', 'Nill', '', 'Nill', 1234),
(22, 0, 0, '7037223978', 'Uchenna ugochi ', 'user', '07037223978', 'uchennaugochi653@gmail.com', '$2y$10$jRwNET0YRJKmNO3K/uWjlOgBSBMOV97xKwjzxQqT6rKhzbiShWXs6', '3', 'Ugo@112', '', '', '', '', '23/06/2024 16:56:43 pm', 'https://app.okanga.ng//auth/confirm/Zngtc2VjLWtleS1rNmhnNXJrNThoYTRrYmo3amplNg==', 'Zngtc2VjLWtleS1rNmhnNXJrNThoYTRrYmo3amplNg==', 0, 0, 'live', '1', '1992-9-21', 'Female', 'NG', 'Nill', 'Nill', '', 'Nill', 1992),
(23, 0, 0, '8144745891', 'Chinyere', 'user', '08144745891', 'chinyerechinyere487@gmail.com', '$2y$10$myInh//CiviDpGWb.32XP.XKrhB/77U4gMv5UptAZ3xHHYBNByZ6m', '3', 'Awene081.@', '', '', '', '', '23/06/2024 17:08:42 pm', '', '', 0, 0, 'live', '1', '1995-11-11', 'Female', 'NG', 'Nill', 'Nill', '', 'Nill', 2222),
(24, 0, 0, '9162464193', 'Chioma joy', 'user', '09162464193', 'chiomaokafor703@gmail.com', '$2y$10$P3t0MZ2GOKiAAJ4x0PwkiOsxef.lG1fsZE.rMGJK8/ZC9oc3FjR.u', '3', 'Chioma@93', '', '', '', '', '23/06/2024 18:01:28 pm', '', '', 0, 0, 'live', '1', '1996-4-18', 'Female', 'NG', 'Nill', 'Nill', '', 'Nill', 1234),
(25, 0, 0, '8142914604', 'Harrison Onuoha', 'user', '08142914604', 'onuohaharrison1038@gmail.com', '$2y$10$LmNvfmBSRVB6pdWX1y1eAeyNOateSIqCGaxFM7v6m7g/kmUc2kR1K', 'Nill', 'Olugod@$1038', '', '', '', '', '08/07/2024 13:40:17 pm', 'https://app.okanga.ng/auth/confirm/Zngtc2VjLWtleS1rNm1lajU2NzZ6ODd4bnVsNDdkZw==', 'Zngtc2VjLWtleS1rNm1lajU2NzZ6ODd4bnVsNDdkZw==', 0, 0, 'live', '1', '1986-8-11', 'Male', 'NG', 'Nill', 'Nill', '', 'Nill', 2855),
(26, 0, 0, '8106777807', 'Abuchi Nduka', 'user', '08106777807', 'ndukadaniel360@gmail.com', '$2y$10$Xy2TLUK/4AIE5ogAsTxhyeAMZn5MHEllT07YiH0gmyugu18u71hz6', 'Nill', 'Mchenry@123', '', '', '', '', '08/07/2024 13:41:54 pm', '', '', 0, 0, 'live', '1', '1986-7-11', 'Male', 'NG', 'Nill', 'Nill', '', 'Nill', 8077),
(27, 0, 0, '8105888077', 'Mmaduabuchi Nduka', 'user', '08105888077', 'cruz4alien@gmail.com', '$2y$10$hX.w2myX/Dr3bUYCX75fHOgaxJ.ik4ptS1tY30uGTr.uB63V22Jk.', '3', 'Mchenry@123', '', '', '', '', '08/07/2024 13:52:28 pm', '', '', 0, 0, 'live', '1', '1986-7-11', 'Female', 'NG', 'Nill', 'Nill', '', 'Nill', 1234);

-- --------------------------------------------------------

--
-- Table structure for table `wallets`
--

CREATE TABLE `wallets` (
  `walletID` int(11) NOT NULL,
  `wallet_userid` int(11) NOT NULL,
  `wallet_bal` varchar(50) NOT NULL,
  `wallet_gain` varchar(50) NOT NULL,
  `wallet_spent` varchar(50) NOT NULL,
  `wallet_earning` varchar(50) NOT NULL,
  `wallet_status` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `wallets`
--

INSERT INTO `wallets` (`walletID`, `wallet_userid`, `wallet_bal`, `wallet_gain`, `wallet_spent`, `wallet_earning`, `wallet_status`) VALUES
(1, 1, '1000064', '0', '0', '64', 1),
(2, 2, '9654644.83', '0', '0', '0', 1),
(3, 3, '0', '0', '0', '0', 1),
(4, 4, '0', '0', '0', '0', 1),
(5, 5, '0', '0', '0', '0', 1),
(6, 6, '0', '0', '0', '0', 1),
(7, 7, '39983682.5', '0', '0', '0', 1),
(8, 8, '0', '0', '0', '0', 1),
(9, 9, '0', '0', '0', '0', 1),
(10, 10, '0', '0', '0', '0', 1),
(11, 11, '0', '0', '0', '0', 1),
(12, 12, '0', '0', '0', '0', 1),
(13, 13, '0', '0', '0', '0', 1),
(14, 14, '0', '0', '0', '0', 1),
(15, 15, '0', '0', '0', '0', 1),
(16, 16, '0', '0', '0', '0', 1),
(17, 17, '0', '0', '0', '0', 1),
(18, 18, '0', '0', '0', '0', 1),
(19, 19, '0', '0', '0', '0', 1),
(20, 20, '98.5', '0', '0', '0', 1),
(21, 21, '0', '0', '0', '0', 1),
(22, 22, '0', '0', '0', '0', 1),
(23, 23, '0', '0', '0', '0', 1),
(24, 24, '0', '0', '0', '0', 1),
(25, 25, '50000', '0', '0', '0', 1),
(26, 26, '0', '0', '0', '0', 1),
(27, 27, '600000000', '0', '0', '0', 1);

-- --------------------------------------------------------

--
-- Table structure for table `withdrawals`
--

CREATE TABLE `withdrawals` (
  `withdrawalID` int(11) NOT NULL,
  `withdrawal_reference` varchar(30) NOT NULL,
  `withdrawal_userid` int(11) NOT NULL,
  `withdrawal_walletid` int(11) NOT NULL,
  `withdrawal_bal` varchar(20) NOT NULL,
  `withdrawal_amount` varchar(20) NOT NULL,
  `withdrawal_new_bal` varchar(30) NOT NULL,
  `withdrawal_request_date` varchar(30) NOT NULL,
  `withdrawal_approval_date` varchar(30) NOT NULL,
  `withdrawal_approve_by` int(11) NOT NULL,
  `withdrawal_status` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `accounts`
--
ALTER TABLE `accounts`
  ADD PRIMARY KEY (`accountID`);

--
-- Indexes for table `approvals`
--
ALTER TABLE `approvals`
  ADD PRIMARY KEY (`approvalID`);

--
-- Indexes for table `bankpayments`
--
ALTER TABLE `bankpayments`
  ADD PRIMARY KEY (`bankpaymentID`);

--
-- Indexes for table `bankpays`
--
ALTER TABLE `bankpays`
  ADD PRIMARY KEY (`bankpayID`);

--
-- Indexes for table `banks`
--
ALTER TABLE `banks`
  ADD PRIMARY KEY (`bankID`);

--
-- Indexes for table `beneficiaries`
--
ALTER TABLE `beneficiaries`
  ADD PRIMARY KEY (`beneficiaryID`);

--
-- Indexes for table `businesscategories`
--
ALTER TABLE `businesscategories`
  ADD PRIMARY KEY (`businesscategoryID`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`categoryID`);

--
-- Indexes for table `ci_sessions`
--
ALTER TABLE `ci_sessions`
  ADD PRIMARY KEY (`session_id`),
  ADD KEY `last_activity_idx` (`last_activity`);

--
-- Indexes for table `collections`
--
ALTER TABLE `collections`
  ADD PRIMARY KEY (`collectionID`);

--
-- Indexes for table `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`commentID`);

--
-- Indexes for table `dailys`
--
ALTER TABLE `dailys`
  ADD PRIMARY KEY (`dailyID`);

--
-- Indexes for table `deliveryaddresses`
--
ALTER TABLE `deliveryaddresses`
  ADD PRIMARY KEY (`deliveryaddresseID`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`employeeID`),
  ADD KEY `employeeID` (`employeeID`),
  ADD KEY `employee_phone` (`employee_phone`,`employee_email`),
  ADD KEY `employee_addedby` (`employee_addedby`);

--
-- Indexes for table `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`eventID`);

--
-- Indexes for table `faqs`
--
ALTER TABLE `faqs`
  ADD PRIMARY KEY (`faqsID`);

--
-- Indexes for table `files`
--
ALTER TABLE `files`
  ADD PRIMARY KEY (`fileID`);

--
-- Indexes for table `fileuploads`
--
ALTER TABLE `fileuploads`
  ADD PRIMARY KEY (`fileuploadID`);

--
-- Indexes for table `histories`
--
ALTER TABLE `histories`
  ADD PRIMARY KEY (`historyID`);

--
-- Indexes for table `installments`
--
ALTER TABLE `installments`
  ADD PRIMARY KEY (`installmentID`);

--
-- Indexes for table `likes`
--
ALTER TABLE `likes`
  ADD PRIMARY KEY (`likeID`);

--
-- Indexes for table `locations`
--
ALTER TABLE `locations`
  ADD PRIMARY KEY (`locationID`);

--
-- Indexes for table `locationwallets`
--
ALTER TABLE `locationwallets`
  ADD PRIMARY KEY (`locationwalletID`);

--
-- Indexes for table `logs`
--
ALTER TABLE `logs`
  ADD PRIMARY KEY (`logID`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`messageID`);

--
-- Indexes for table `oncepayments`
--
ALTER TABLE `oncepayments`
  ADD PRIMARY KEY (`oncepaymentID`);

--
-- Indexes for table `ordercollections`
--
ALTER TABLE `ordercollections`
  ADD PRIMARY KEY (`ordercollectionID`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`orderID`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`permissionID`);

--
-- Indexes for table `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`postID`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`productID`);

--
-- Indexes for table `profiles`
--
ALTER TABLE `profiles`
  ADD PRIMARY KEY (`profileID`);

--
-- Indexes for table `states`
--
ALTER TABLE `states`
  ADD PRIMARY KEY (`stateID`);

--
-- Indexes for table `teams`
--
ALTER TABLE `teams`
  ADD PRIMARY KEY (`teamID`);

--
-- Indexes for table `testimonials`
--
ALTER TABLE `testimonials`
  ADD PRIMARY KEY (`testimonialID`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`userID`);

--
-- Indexes for table `wallets`
--
ALTER TABLE `wallets`
  ADD PRIMARY KEY (`walletID`);

--
-- Indexes for table `withdrawals`
--
ALTER TABLE `withdrawals`
  ADD PRIMARY KEY (`withdrawalID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `accounts`
--
ALTER TABLE `accounts`
  MODIFY `accountID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `approvals`
--
ALTER TABLE `approvals`
  MODIFY `approvalID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `bankpayments`
--
ALTER TABLE `bankpayments`
  MODIFY `bankpaymentID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `bankpays`
--
ALTER TABLE `bankpays`
  MODIFY `bankpayID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `banks`
--
ALTER TABLE `banks`
  MODIFY `bankID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `beneficiaries`
--
ALTER TABLE `beneficiaries`
  MODIFY `beneficiaryID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `businesscategories`
--
ALTER TABLE `businesscategories`
  MODIFY `businesscategoryID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `categoryID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `collections`
--
ALTER TABLE `collections`
  MODIFY `collectionID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `comments`
--
ALTER TABLE `comments`
  MODIFY `commentID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `dailys`
--
ALTER TABLE `dailys`
  MODIFY `dailyID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `deliveryaddresses`
--
ALTER TABLE `deliveryaddresses`
  MODIFY `deliveryaddresseID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `employees`
--
ALTER TABLE `employees`
  MODIFY `employeeID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `events`
--
ALTER TABLE `events`
  MODIFY `eventID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `faqs`
--
ALTER TABLE `faqs`
  MODIFY `faqsID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `files`
--
ALTER TABLE `files`
  MODIFY `fileID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `fileuploads`
--
ALTER TABLE `fileuploads`
  MODIFY `fileuploadID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `histories`
--
ALTER TABLE `histories`
  MODIFY `historyID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `installments`
--
ALTER TABLE `installments`
  MODIFY `installmentID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `likes`
--
ALTER TABLE `likes`
  MODIFY `likeID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `locations`
--
ALTER TABLE `locations`
  MODIFY `locationID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `locationwallets`
--
ALTER TABLE `locationwallets`
  MODIFY `locationwalletID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `logs`
--
ALTER TABLE `logs`
  MODIFY `logID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `messageID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `oncepayments`
--
ALTER TABLE `oncepayments`
  MODIFY `oncepaymentID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ordercollections`
--
ALTER TABLE `ordercollections`
  MODIFY `ordercollectionID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `orderID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `permissionID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `posts`
--
ALTER TABLE `posts`
  MODIFY `postID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `productID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `profiles`
--
ALTER TABLE `profiles`
  MODIFY `profileID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `states`
--
ALTER TABLE `states`
  MODIFY `stateID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `teams`
--
ALTER TABLE `teams`
  MODIFY `teamID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `testimonials`
--
ALTER TABLE `testimonials`
  MODIFY `testimonialID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `userID` int(11) NOT NULL AUTO_INCREMENT COMMENT 'Primary Key', AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `wallets`
--
ALTER TABLE `wallets`
  MODIFY `walletID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `withdrawals`
--
ALTER TABLE `withdrawals`
  MODIFY `withdrawalID` int(11) NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
