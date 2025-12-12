-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Dec 12, 2025 at 03:15 AM
-- Server version: 5.7.36
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `dcp`
--

-- --------------------------------------------------------

--
-- Table structure for table `appointments`
--

DROP TABLE IF EXISTS `appointments`;
CREATE TABLE IF NOT EXISTS `appointments` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `date` date NOT NULL,
  `time_start` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `time_end` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `visited` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reason` mediumtext COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `appointments_user_id_foreign` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `appointments`
--

INSERT INTO `appointments` (`id`, `user_id`, `date`, `time_start`, `time_end`, `visited`, `reason`, `created_at`, `updated_at`) VALUES
(6, 6, '2025-11-17', '14:00', '14:30', '0', 'for fever', '2025-11-08 06:50:53', '2025-11-08 06:50:53'),
(7, 6, '2025-11-17', '14:00', '14:30', '0', 'for fever', '2025-11-08 06:51:24', '2025-11-08 06:51:24'),
(8, 7, '2025-11-10', '09:00', '09:30', '0', 'FEVER', '2025-11-09 04:57:44', '2025-11-09 04:57:44'),
(9, 7, '2025-11-10', '09:00', '09:30', '0', 'FEVER', '2025-11-09 04:58:00', '2025-11-09 04:58:00'),
(10, 7, '2025-11-10', '10:00', '10:30', '0', 'FEVER', '2025-11-09 04:58:34', '2025-11-09 04:58:34'),
(11, 8, '2025-11-10', '14:00', '14:30', '0', 'Azma', '2025-11-09 21:08:08', '2025-11-09 21:08:08');

-- --------------------------------------------------------

--
-- Table structure for table `billings`
--

DROP TABLE IF EXISTS `billings`;
CREATE TABLE IF NOT EXISTS `billings` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `payment_mode` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_status` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reference` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `due_amount` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deposited_amount` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `vat` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `total_without_tax` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `total_with_tax` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `online_payment_link` text COLLATE utf8mb4_unicode_ci,
  `tran_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `billings_user_id_foreign` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `billings`
--

INSERT INTO `billings` (`id`, `user_id`, `payment_mode`, `payment_status`, `reference`, `created_at`, `updated_at`, `due_amount`, `deposited_amount`, `vat`, `total_without_tax`, `total_with_tax`, `online_payment_link`, `tran_id`) VALUES
(7, 7, 'Cash', 'Paid', 'b21325', '2025-11-09 05:13:31', '2025-11-09 05:13:31', '0', '0', NULL, '0', '0', NULL, NULL),
(8, 7, 'Cash', 'Paid', 'b70071', '2025-11-09 05:14:46', '2025-11-09 05:14:46', '0', '1000', NULL, '1000', '1000', NULL, NULL),
(9, 8, 'Cash', 'Paid', 'b75486', '2025-11-09 21:16:02', '2025-11-09 21:16:02', '0', '0', NULL, '0', '0', NULL, NULL),
(10, 8, 'Cash', 'Paid', 'b44234', '2025-11-09 21:16:43', '2025-11-09 21:16:43', '0', '1000', NULL, '1000', '1000', NULL, NULL),
(11, 8, 'Cash', 'Paid', 'b81594', '2025-11-09 21:16:55', '2025-11-09 21:16:55', '0', '0', NULL, '0', '0', NULL, NULL),
(12, 8, 'Cash', 'Paid', 'b78480', '2025-11-09 21:17:16', '2025-11-09 21:17:16', '0', '1000', NULL, '1000', '1000', NULL, NULL),
(15, 7, 'Online', 'Unpaid', 'b25885', '2025-12-10 04:44:43', '2025-12-10 04:47:27', NULL, NULL, NULL, '800', '800', 'https://sandbox.sslcommerz.com/gwprocess/v3/gw.php?Q=PAY&SESSIONKEY=406367473C3E1C300F01763714951327', 'SSLCZ_TEST_6938fabb96777');

-- --------------------------------------------------------

--
-- Table structure for table `billing_items`
--

DROP TABLE IF EXISTS `billing_items`;
CREATE TABLE IF NOT EXISTS `billing_items` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `billing_id` bigint(20) UNSIGNED NOT NULL,
  `invoice_title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `invoice_amount` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `billing_items_billing_id_foreign` (`billing_id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `billing_items`
--

INSERT INTO `billing_items` (`id`, `billing_id`, `invoice_title`, `invoice_amount`, `created_at`, `updated_at`) VALUES
(8, 8, 'PAID', '1000', '2025-11-09 05:14:46', '2025-11-09 05:14:46'),
(9, 10, 'PAID', '1000', '2025-11-09 21:16:43', '2025-11-09 21:16:43'),
(10, 12, 'PAID', '1000', '2025-11-09 21:17:16', '2025-11-09 21:17:16'),
(13, 15, 'Doctor visiting fee', '800', '2025-12-10 04:44:43', '2025-12-10 04:47:27');

-- --------------------------------------------------------

--
-- Table structure for table `doctors`
--

DROP TABLE IF EXISTS `doctors`;
CREATE TABLE IF NOT EXISTS `doctors` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `speciality` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `saturday_from` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `saturday_to` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sunday_from` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sunday_to` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `monday_from` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `monday_to` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tuesday_from` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tuesday_to` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `wednesday_from` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `wednesday_to` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `thursday_from` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `thursday_to` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `friday_from` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `friday_to` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `doctors_user_id_foreign` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `documents`
--

DROP TABLE IF EXISTS `documents`;
CREATE TABLE IF NOT EXISTS `documents` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `document_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file` mediumtext COLLATE utf8mb4_unicode_ci,
  `note` mediumtext COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `documents_user_id_foreign` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `drugs`
--

DROP TABLE IF EXISTS `drugs`;
CREATE TABLE IF NOT EXISTS `drugs` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `trade_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `generic_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `note` longtext COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `drugs`
--

INSERT INTO `drugs` (`id`, `trade_name`, `generic_name`, `note`, `created_at`, `updated_at`) VALUES
(1, 'Napa 500 mg', 'Paracetamol', NULL, '2024-02-23 16:42:56', '2024-02-23 16:42:56'),
(2, 'Pantonix 20mg', 'Pantomaprazol', NULL, '2024-02-23 16:43:13', '2024-02-23 16:43:13'),
(3, 'Seclo 20mg', 'Omeprazol', NULL, '2024-06-07 17:15:14', '2024-06-07 17:15:14'),
(4, 'NApa', 'extra', NULL, '2025-11-08 06:39:27', '2025-11-08 06:39:27'),
(5, 'AMOXILICINE', '2O mg', 'effective', '2025-11-09 05:09:39', '2025-11-09 05:09:39');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `historys`
--

DROP TABLE IF EXISTS `historys`;
CREATE TABLE IF NOT EXISTS `historys` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `note` mediumtext COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `historys_user_id_foreign` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `migration` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_resets_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2020_09_10_000506_create_drugs_table', 1),
(5, '2020_09_10_103451_create_prescriptions_table', 1),
(6, '2020_09_10_154523_create_prescription_drugs_table', 1),
(7, '2020_09_14_174033_create_patients_table', 1),
(8, '2020_09_16_095938_create_settings_table', 1),
(9, '2020_09_16_230135_create_tests_table', 1),
(10, '2020_09_16_230830_create_prescription_tests_table', 1),
(11, '2020_09_18_010549_create_appointments_table', 1),
(12, '2020_09_18_180127_create_doctors_table', 1),
(13, '2020_09_19_164615_create_billings_table', 1),
(14, '2020_09_19_180540_create_billing_items_table', 1),
(15, '2020_09_29_185732_create_documents_table', 1),
(16, '2021_11_22_232428_add_balance_to_billings_table', 1),
(17, '2021_11_23_132554_create_historys_table', 1),
(18, '2022_05_27_000537_add_reason_to_appointments_table', 1),
(19, '2022_06_12_123945_create_permission_tables', 1),
(20, '2022_06_13_132658_add_image_to_users_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

DROP TABLE IF EXISTS `model_has_permissions`;
CREATE TABLE IF NOT EXISTS `model_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL,
  PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

DROP TABLE IF EXISTS `model_has_roles`;
CREATE TABLE IF NOT EXISTS `model_has_roles` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL,
  PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\User', 1);

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

DROP TABLE IF EXISTS `password_resets`;
CREATE TABLE IF NOT EXISTS `password_resets` (
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  KEY `password_resets_email_index` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `patients`
--

DROP TABLE IF EXISTS `patients`;
CREATE TABLE IF NOT EXISTS `patients` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `birthday` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gender` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `blood` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `adress` mediumtext COLLATE utf8mb4_unicode_ci,
  `weight` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `height` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `patients_user_id_foreign` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `patients`
--

INSERT INTO `patients` (`id`, `user_id`, `birthday`, `phone`, `gender`, `blood`, `adress`, `weight`, `height`, `created_at`, `updated_at`) VALUES
(5, 6, '2005-02-12', '017244963', 'Male', 'O+', 'Sadar Road', '50', '20', '2025-11-08 06:48:09', '2025-11-08 06:48:09'),
(6, 7, '2005-06-11', '01773163113', 'Female', 'A+', 'PANCHAGAR', '47', '5.1', '2025-11-09 04:51:09', '2025-11-09 04:51:09'),
(7, 8, '2001-06-05', '01771413610', 'Male', 'O+', 'Rajsahi', '75', '5.6', '2025-11-09 21:05:23', '2025-11-09 21:05:23');

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

DROP TABLE IF EXISTS `permissions`;
CREATE TABLE IF NOT EXISTS `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'add patient', 'web', '2022-11-29 13:54:03', '2022-11-29 13:54:03'),
(2, 'view patient', 'web', '2022-11-29 13:54:04', '2022-11-29 13:54:04'),
(3, 'edit patient', 'web', '2022-11-29 13:54:04', '2022-11-29 13:54:04'),
(4, 'view all patients', 'web', '2022-11-29 13:54:04', '2022-11-29 13:54:04'),
(5, 'delete patient', 'web', '2022-11-29 13:54:04', '2022-11-29 13:54:04'),
(6, 'create health history', 'web', '2022-11-29 13:54:04', '2022-11-29 13:54:04'),
(7, 'delete health history', 'web', '2022-11-29 13:54:04', '2022-11-29 13:54:04'),
(8, 'add medical files', 'web', '2022-11-29 13:54:04', '2022-11-29 13:54:04'),
(9, 'delete medical files', 'web', '2022-11-29 13:54:04', '2022-11-29 13:54:04'),
(10, 'create appointment', 'web', '2022-11-29 13:54:04', '2022-11-29 13:54:04'),
(11, 'view all appointments', 'web', '2022-11-29 13:54:04', '2022-11-29 13:54:04'),
(12, 'delete appointment', 'web', '2022-11-29 13:54:04', '2022-11-29 13:54:04'),
(13, 'edit appointment', 'web', '2022-11-29 13:54:04', '2022-11-29 13:54:04'),
(14, 'create prescription', 'web', '2022-11-29 13:54:04', '2022-11-29 13:54:04'),
(15, 'view prescription', 'web', '2022-11-29 13:54:04', '2022-11-29 13:54:04'),
(16, 'view all prescriptions', 'web', '2022-11-29 13:54:05', '2022-11-29 13:54:05'),
(17, 'edit prescription', 'web', '2022-11-29 13:54:05', '2022-11-29 13:54:05'),
(18, 'delete prescription', 'web', '2022-11-29 13:54:05', '2022-11-29 13:54:05'),
(19, 'print prescription', 'web', '2022-11-29 13:54:05', '2022-11-29 13:54:05'),
(20, 'create drug', 'web', '2022-11-29 13:54:05', '2022-11-29 13:54:05'),
(21, 'edit drug', 'web', '2022-11-29 13:54:05', '2022-11-29 13:54:05'),
(22, 'view drug', 'web', '2022-11-29 13:54:05', '2022-11-29 13:54:05'),
(23, 'delete drug', 'web', '2022-11-29 13:54:05', '2022-11-29 13:54:05'),
(24, 'view all drugs', 'web', '2022-11-29 13:54:05', '2022-11-29 13:54:05'),
(25, 'create diagnostic test', 'web', '2022-11-29 13:54:05', '2022-11-29 13:54:05'),
(26, 'edit diagnostic test', 'web', '2022-11-29 13:54:05', '2022-11-29 13:54:05'),
(27, 'view all diagnostic tests', 'web', '2022-11-29 13:54:05', '2022-11-29 13:54:05'),
(28, 'delete diagnostic test', 'web', '2022-11-29 13:54:05', '2022-11-29 13:54:05'),
(29, 'create invoice', 'web', '2022-11-29 13:54:05', '2022-11-29 13:54:05'),
(30, 'edit invoice', 'web', '2022-11-29 13:54:05', '2022-11-29 13:54:05'),
(31, 'view invoice', 'web', '2022-11-29 13:54:05', '2022-11-29 13:54:05'),
(32, 'view all invoices', 'web', '2022-11-29 13:54:05', '2022-11-29 13:54:05'),
(33, 'delete invoice', 'web', '2022-11-29 13:54:05', '2022-11-29 13:54:05'),
(34, 'print invoice', 'web', '2022-11-29 13:54:05', '2022-11-29 13:54:05'),
(35, 'manage settings', 'web', '2022-11-29 13:54:05', '2022-11-29 13:54:05'),
(36, 'manage roles', 'web', '2022-11-29 13:54:05', '2022-11-29 13:54:05');

-- --------------------------------------------------------

--
-- Table structure for table `prescriptions`
--

DROP TABLE IF EXISTS `prescriptions`;
CREATE TABLE IF NOT EXISTS `prescriptions` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `reference` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `advices` mediumtext COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `prescriptions_user_id_foreign` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `prescriptions`
--

INSERT INTO `prescriptions` (`id`, `user_id`, `reference`, `advices`, `created_at`, `updated_at`) VALUES
(7, 7, 'p31965', NULL, '2025-11-09 04:59:46', '2025-11-09 04:59:46'),
(8, 7, 'p83189', NULL, '2025-11-09 05:02:32', '2025-11-09 05:02:32'),
(9, 8, 'p52254', NULL, '2025-11-09 21:11:39', '2025-11-09 21:11:39'),
(10, 6, 'p58254', NULL, '2025-11-16 17:07:23', '2025-11-16 17:07:23');

-- --------------------------------------------------------

--
-- Table structure for table `prescription_drugs`
--

DROP TABLE IF EXISTS `prescription_drugs`;
CREATE TABLE IF NOT EXISTS `prescription_drugs` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `prescription_id` bigint(20) UNSIGNED NOT NULL,
  `drug_id` bigint(20) UNSIGNED NOT NULL,
  `type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `strength` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dose` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `duration` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `drug_advice` mediumtext COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `prescription_drugs_prescription_id_foreign` (`prescription_id`),
  KEY `prescription_drugs_drug_id_foreign` (`drug_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `prescription_drugs`
--

INSERT INTO `prescription_drugs` (`id`, `prescription_id`, `drug_id`, `type`, `strength`, `dose`, `duration`, `drug_advice`, `created_at`, `updated_at`) VALUES
(5, 8, 1, NULL, '20 mg', '6', '3 days', 'Take rest', '2025-11-09 05:02:32', '2025-11-09 05:02:32'),
(6, 8, 2, 'cap', '50 MG', '6', '15', 'EXERCISE', '2025-11-09 05:02:32', '2025-11-09 05:02:32'),
(7, 9, 1, '1', NULL, '6 piece', '3 days', '7 days rest', '2025-11-09 21:11:39', '2025-11-09 21:11:39'),
(8, 9, 5, '2', '500 mg', '6 piece', '3', 'after meal', '2025-11-09 21:11:39', '2025-11-09 21:11:39'),
(9, 10, 1, NULL, NULL, NULL, NULL, NULL, '2025-11-16 17:07:23', '2025-11-16 17:07:23');

-- --------------------------------------------------------

--
-- Table structure for table `prescription_tests`
--

DROP TABLE IF EXISTS `prescription_tests`;
CREATE TABLE IF NOT EXISTS `prescription_tests` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `prescription_id` bigint(20) UNSIGNED NOT NULL,
  `test_id` bigint(20) UNSIGNED NOT NULL,
  `description` mediumtext COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `prescription_tests_prescription_id_foreign` (`prescription_id`),
  KEY `prescription_tests_test_id_foreign` (`test_id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `prescription_tests`
--

INSERT INTO `prescription_tests` (`id`, `prescription_id`, `test_id`, `description`, `created_at`, `updated_at`) VALUES
(7, 8, 1, 'rapidly', '2025-11-09 05:02:32', '2025-11-09 05:02:32'),
(8, 8, 3, 'rapidly', '2025-11-09 05:02:32', '2025-11-09 05:02:32'),
(9, 9, 4, 'Chest', '2025-11-09 21:11:39', '2025-11-09 21:11:39'),
(10, 9, 3, 'rapidly', '2025-11-09 21:11:39', '2025-11-09 21:11:39'),
(11, 10, 1, NULL, '2025-11-16 17:07:23', '2025-11-16 17:07:23');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
CREATE TABLE IF NOT EXISTS `roles` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'web', '2022-11-29 13:54:05', '2022-11-29 13:54:05'),
(2, 'Receptionist', 'web', '2022-11-29 13:54:05', '2022-11-29 13:54:05');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

DROP TABLE IF EXISTS `role_has_permissions`;
CREATE TABLE IF NOT EXISTS `role_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL,
  PRIMARY KEY (`permission_id`,`role_id`),
  KEY `role_has_permissions_role_id_foreign` (`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 1),
(5, 1),
(6, 1),
(7, 1),
(8, 1),
(9, 1),
(10, 1),
(11, 1),
(12, 1),
(13, 1),
(14, 1),
(15, 1),
(16, 1),
(17, 1),
(18, 1),
(19, 1),
(20, 1),
(21, 1),
(22, 1),
(23, 1),
(24, 1),
(25, 1),
(26, 1),
(27, 1),
(28, 1),
(29, 1),
(30, 1),
(31, 1),
(32, 1),
(33, 1),
(34, 1),
(35, 1),
(36, 1),
(1, 2),
(2, 2),
(3, 2),
(4, 2),
(10, 2),
(11, 2),
(17, 2);

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

DROP TABLE IF EXISTS `settings`;
CREATE TABLE IF NOT EXISTS `settings` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `option_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `option_value` longtext COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `option_name`, `option_value`, `created_at`, `updated_at`) VALUES
(1, 'system_name', 'Doctor Chamber', NULL, '2024-02-20 17:11:13'),
(2, 'address', 'Dhaka, Bangladesh', NULL, '2024-02-20 17:11:13'),
(3, 'phone', '+88019999999', NULL, '2024-02-20 17:11:13'),
(4, 'hospital_email', 'admin@admin.com', NULL, '2024-02-20 17:11:13'),
(5, 'currency', '৳', NULL, '2024-02-20 17:11:13'),
(6, 'vat', '0', NULL, '2022-11-29 14:01:13'),
(7, 'language', 'en', NULL, '2025-12-09 06:22:20'),
(8, 'appointment_interval', '30', NULL, NULL),
(9, 'saturday_from', NULL, NULL, NULL),
(10, 'saturday_to', NULL, NULL, NULL),
(11, 'sunday_from', NULL, NULL, NULL),
(12, 'sunday_to', NULL, NULL, NULL),
(13, 'monday_from', '08:00', NULL, NULL),
(14, 'monday_to', '17:00', NULL, NULL),
(15, 'tuesday_from', '08:00', NULL, NULL),
(16, 'tuesday_to', '17:00', NULL, NULL),
(17, 'wednesday_from', '08:00', NULL, NULL),
(18, 'wednesday_to', '17:00', NULL, NULL),
(19, 'thursday_from', '08:00', NULL, NULL),
(20, 'thursday_to', '17:00', NULL, NULL),
(21, 'friday_from', '08:00', NULL, NULL),
(22, 'friday_to', '17:00', NULL, NULL),
(23, 'title', 'DCP', '2022-11-29 14:01:12', '2022-11-29 14:01:13'),
(24, 'logo', 'uc8n75QkZU20abl-logo.png', '2024-02-20 17:52:48', '2024-02-20 17:52:48'),
(25, 'header_right', 'header right', '2024-06-07 17:20:21', '2024-06-07 17:20:21'),
(26, 'header_left', 'header left', '2024-06-07 17:20:21', '2024-06-07 17:20:21'),
(27, 'footer_right', 'Footer right', '2024-06-07 17:20:21', '2024-06-07 17:20:21'),
(28, 'footer_left', 'Footer left', '2024-06-07 17:20:21', '2024-06-07 17:20:21'),
(29, 'NEXMO_KEY', 'cv  cfvg', '2025-11-08 06:43:48', '2025-11-08 06:43:48'),
(30, 'NEXMO_SECRET', 'vggbh', '2025-11-08 06:43:48', '2025-11-08 06:43:48');

-- --------------------------------------------------------

--
-- Table structure for table `tests`
--

DROP TABLE IF EXISTS `tests`;
CREATE TABLE IF NOT EXISTS `tests` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `test_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `comment` mediumtext COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tests`
--

INSERT INTO `tests` (`id`, `test_name`, `comment`, `created_at`, `updated_at`) VALUES
(1, 'Urin test', NULL, '2024-02-23 16:43:22', '2024-02-23 16:43:22'),
(2, 'Blood test', NULL, '2024-02-23 16:43:29', '2024-02-23 16:43:29'),
(3, 'Diabetics test', NULL, '2024-06-07 17:14:46', '2024-06-07 17:14:46'),
(4, 'X-RAY', 'SENSETIVE', '2025-11-09 05:12:15', '2025-11-09 05:12:15');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'patient',
  `image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `image`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'SUPER ADMIN', 'doctor@admin.com', NULL, '$2a$12$g2iYdqARmdGt0Ta66nKxuO1wgrDgA3UwBzdUOMTzJ7BNuzQWqbJ0.', 'admin', NULL, 'wQ7hTOxC9TS1dTYTA1FiAgAETvHnMqf9pjTEb2FT6zN1grmZLYFMdHDcFhRD', '2022-11-29 13:54:07', '2025-11-12 10:47:57'),
(6, 'Rakib', 'Rakib@gmail.com', NULL, '$2y$10$TwmSqCUrkRWrDzf0OIFnRONT17c1qhaWttjifNGFRzKEixsSQxVKa', 'patient', '', NULL, '2025-11-08 06:48:09', '2025-11-08 06:48:09'),
(7, 'KASFIA AKTER ( SUMI )', 'kasfia@gmail.com', NULL, '$2y$10$UoT/vpU53GDn3kqWjI6MZObFYba/WL2OQeiaTt8cuOpYxlvNP75hq', 'patient', '', NULL, '2025-11-09 04:51:09', '2025-11-09 04:51:09'),
(8, 'Nahid', 'Nahid@gmail.com', NULL, '$2y$10$luzuvIZH8K6N1xPl7eC3kuvqzsTHq9pNq44xxJtYO8d6ZoG0Sst.e', 'patient', '', NULL, '2025-11-09 21:05:23', '2025-11-09 21:05:23');

--
-- Constraints for dumped tables
--

--
-- Constraints for table `appointments`
--
ALTER TABLE `appointments`
  ADD CONSTRAINT `appointments_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `billings`
--
ALTER TABLE `billings`
  ADD CONSTRAINT `billings_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `billing_items`
--
ALTER TABLE `billing_items`
  ADD CONSTRAINT `billing_items_billing_id_foreign` FOREIGN KEY (`billing_id`) REFERENCES `billings` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `doctors`
--
ALTER TABLE `doctors`
  ADD CONSTRAINT `doctors_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `documents`
--
ALTER TABLE `documents`
  ADD CONSTRAINT `documents_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `historys`
--
ALTER TABLE `historys`
  ADD CONSTRAINT `historys_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `patients`
--
ALTER TABLE `patients`
  ADD CONSTRAINT `patients_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `prescriptions`
--
ALTER TABLE `prescriptions`
  ADD CONSTRAINT `prescriptions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `prescription_drugs`
--
ALTER TABLE `prescription_drugs`
  ADD CONSTRAINT `prescription_drugs_drug_id_foreign` FOREIGN KEY (`drug_id`) REFERENCES `drugs` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `prescription_drugs_prescription_id_foreign` FOREIGN KEY (`prescription_id`) REFERENCES `prescriptions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `prescription_tests`
--
ALTER TABLE `prescription_tests`
  ADD CONSTRAINT `prescription_tests_prescription_id_foreign` FOREIGN KEY (`prescription_id`) REFERENCES `prescriptions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `prescription_tests_test_id_foreign` FOREIGN KEY (`test_id`) REFERENCES `tests` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
