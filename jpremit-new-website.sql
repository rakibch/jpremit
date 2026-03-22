-- phpMyAdmin SQL Dump
-- version 5.1.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Oct 18, 2022 at 06:41 AM
-- Server version: 5.7.24
-- PHP Version: 7.4.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `jpremit-new-website`
--

-- --------------------------------------------------------

--
-- Table structure for table `bank_location_services`
--

CREATE TABLE `bank_location_services` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `country_id` int(10) UNSIGNED NOT NULL,
  `payment_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bank_service` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bank_location_services`
--

INSERT INTO `bank_location_services` (`id`, `country_id`, `payment_type`, `bank_service`, `created_at`, `updated_at`) VALUES
(13, 237, 'cash_pick', 'UNIVERSAL EXCHANGE CENTER', '2022-07-03 09:01:52', '2022-07-03 09:01:52'),
(14, 237, 'cash_pick', 'AL RAZOUKI INTL. EXCHANGE', '2022-07-03 09:06:52', '2022-07-03 09:06:52'),
(15, 237, 'cash_pick', 'ARAB LINK MONEY TRANSFER PSC', '2022-07-03 09:06:55', '2022-07-03 09:06:55'),
(16, 237, 'cash_pick', 'BELHASA GLOBAL EXCHANGE', '2022-07-03 09:07:01', '2022-07-03 09:07:01'),
(17, 237, 'cash_pick', 'DENIBA INTERNATIONAL EXCHANGE', '2022-07-03 09:07:06', '2022-07-03 09:07:06'),
(18, 237, 'cash_pick', 'FEDERAL EXCHANGE', '2022-07-03 09:07:11', '2022-07-03 09:07:11'),
(19, 237, 'cash_pick', 'KHALIL Al FARDAN EXCHANGE', '2022-07-03 09:07:21', '2022-07-03 09:07:21'),
(20, 237, 'cash_pick', 'LEELA MEGH EXCHANGE LLC', '2022-07-03 09:07:28', '2022-07-03 09:07:28'),
(21, 237, 'cash_pick', 'LULU INTERNATIONAL EXCHANGE', '2022-07-03 09:07:35', '2022-07-03 09:07:35'),
(22, 237, 'cash_pick', 'MESRKANLOO INTERNATIONAL EXCHANGE', '2022-07-03 09:07:47', '2022-07-03 09:07:47'),
(23, 237, 'cash_pick', 'MULTINET TRUST EXCHANGE LLC', '2022-07-03 09:07:53', '2022-07-03 09:07:53'),
(24, 237, 'cash_pick', 'SEND EXCHANGE', '2022-07-03 09:08:01', '2022-07-03 09:08:01'),
(25, 237, 'cash_pick', 'UNIVERSAL EXCHANGE CENTER', '2022-07-03 09:08:08', '2022-07-03 09:08:08'),
(27, 14, 'acc_depo', 'All Banks', '2022-07-03 09:11:06', '2022-07-03 09:11:06'),
(28, 19, 'acc_depo', 'All Banks', '2022-07-03 09:11:56', '2022-07-03 09:11:56'),
(29, 19, 'cash_pick', 'Bangladesh Krishi Bank', '2022-07-03 09:13:04', '2022-07-03 09:13:04'),
(30, 19, 'cash_pick', 'Dutch bangla bank limited', '2022-07-03 09:13:11', '2022-07-03 09:13:11'),
(31, 19, 'cash_pick', 'Islami bank', '2022-07-03 09:13:17', '2022-07-03 09:13:17'),
(32, 19, 'cash_pick', 'Janata bank limited', '2022-07-03 09:13:24', '2022-07-03 09:13:24'),
(33, 19, 'cash_pick', 'Mercantile bank limited', '2022-07-03 09:15:17', '2022-07-03 09:15:17'),
(34, 19, 'cash_pick', 'Premier bank', '2022-07-03 09:15:24', '2022-07-03 09:15:24'),
(35, 19, 'cash_pick', 'Pubali bank limited', '2022-07-03 09:15:31', '2022-07-03 09:15:31'),
(36, 19, 'cash_pick', 'Bank asia', '2022-07-03 09:15:37', '2022-07-03 09:15:37'),
(37, 19, 'cash_pick', 'Brac bank', '2022-07-03 09:15:42', '2022-07-03 09:15:42'),
(38, 19, 'cash_pick', 'Rupali bank limited', '2022-07-03 09:15:48', '2022-07-03 09:15:48'),
(39, 19, 'cash_pick', 'Agrani Bank', '2022-07-03 09:15:54', '2022-07-03 09:15:54'),
(40, 19, 'cash_pick', 'National Credit & Commerce Bank (NCC cash only)', '2022-07-03 09:16:04', '2022-07-03 09:16:04'),
(41, 19, 'cash_pick', 'Sonali Bank', '2022-07-03 09:16:10', '2022-07-03 09:16:10'),
(42, 19, 'cash_pick', 'Uttara Bank', '2022-07-03 09:16:17', '2022-07-03 09:16:17'),
(43, 19, 'cash_pick', 'National Bank', '2022-07-03 09:16:25', '2022-07-03 09:16:25'),
(44, 19, 'wallet', 'bKash', '2022-07-03 09:16:51', '2022-07-03 09:16:51'),
(45, 26, 'acc_depo', 'AIG RETAIL BANK', '2022-07-03 09:19:59', '2022-07-03 09:19:59'),
(46, 26, 'acc_depo', 'ASIA CREDIT LIMITED BANK', '2022-07-03 09:20:17', '2022-07-03 09:20:17'),
(47, 26, 'acc_depo', 'BANK FOR AGRICULTURE AND AGRICULTURAL COOPERATIVES', '2022-07-03 09:20:24', '2022-07-03 09:20:24'),
(48, 26, 'acc_depo', 'BANK OF AYUDHAYA', '2022-07-03 09:20:32', '2022-07-03 09:20:32'),
(49, 26, 'acc_depo', 'CIMB THAI BANK', '2022-07-03 09:20:38', '2022-07-03 09:20:38'),
(50, 26, 'acc_depo', 'EXPORT IMPORT BANK OF THAILAND', '2022-07-03 09:20:44', '2022-07-03 09:20:44'),
(51, 26, 'acc_depo', 'GOVERNMENT HOUSING BANK', '2022-07-03 09:20:52', '2022-07-03 09:20:52'),
(52, 26, 'acc_depo', 'GOVERNMENT SAVING BANK', '2022-07-03 09:20:59', '2022-07-03 09:20:59'),
(53, 26, 'acc_depo', 'ISLAMIC BANK OF THAILAND', '2022-07-03 09:21:05', '2022-07-03 09:21:05'),
(54, 26, 'acc_depo', 'KIATNAKIN BANK', '2022-07-03 09:21:13', '2022-07-03 09:21:13'),
(55, 26, 'acc_depo', 'LAND AND HOUSES RETAIL BANK', '2022-07-03 09:21:19', '2022-07-03 09:21:19'),
(56, 26, 'acc_depo', 'SIAM COMMERCIAL BANK', '2022-07-03 09:21:25', '2022-07-03 09:21:25'),
(57, 26, 'acc_depo', 'SMALL AND MEDIUM ENTERPRISE DEVELOPMENT BANK OF THAILAND', '2022-07-03 09:21:32', '2022-07-03 09:21:32'),
(58, 26, 'acc_depo', 'SATANDARD CHARTERED BANK THAI', '2022-07-03 09:21:39', '2022-07-03 09:21:39'),
(59, 26, 'acc_depo', 'THAI CREDIT RETAIL BANK', '2022-07-03 09:21:47', '2022-07-03 09:21:47'),
(60, 26, 'acc_depo', 'THAI INVESTMENT AND SECURITIES COMPANY BANK', '2022-07-03 09:21:54', '2022-07-03 09:21:54'),
(61, 26, 'acc_depo', 'THAI MILITARY BANK', '2022-07-03 09:22:00', '2022-07-03 09:22:00'),
(62, 26, 'acc_depo', 'THANACHART BANK', '2022-07-03 09:22:08', '2022-07-03 09:22:08'),
(63, 26, 'acc_depo', 'UNITED OVERSEAS BANK', '2022-07-03 09:22:18', '2022-07-03 09:22:18'),
(64, 26, 'acc_depo', 'T Bank', '2022-07-03 09:22:25', '2022-07-03 09:22:25'),
(65, 26, 'cash_pick', 'Imphu Branch', '2022-07-03 09:22:34', '2022-07-03 09:22:34'),
(66, 26, 'cash_pick', 'Phuntsholing Branch', '2022-07-03 09:22:39', '2022-07-03 09:22:39'),
(67, 26, 'cash_pick', 'Wangdi Branch', '2022-07-03 09:22:45', '2022-07-03 09:22:45'),
(68, 26, 'cash_pick', 'Gelephu Branch', '2022-07-03 09:22:51', '2022-07-03 09:22:51'),
(69, 26, 'cash_pick', 'Paro Branch', '2022-07-03 09:22:57', '2022-07-03 09:22:57'),
(70, 26, 'cash_pick', 'Mongar Branch', '2022-07-03 09:23:03', '2022-07-03 09:23:03'),
(71, 26, 'cash_pick', 'Samdrupjongkhar Branch', '2022-07-03 09:23:09', '2022-07-03 09:23:09'),
(72, 26, 'cash_pick', 'Trongsa Branch', '2022-07-03 09:23:15', '2022-07-03 09:23:15'),
(73, 32, 'acc_depo', 'All Banks', '2022-07-03 09:25:18', '2022-07-03 09:25:18'),
(74, 32, 'wallet', 'PIX', '2022-07-03 09:27:01', '2022-07-03 09:27:01'),
(75, 46, 'wallet', 'Alipay', '2022-07-03 09:28:07', '2022-07-03 09:28:07'),
(76, 46, 'acc_depo', 'All Banks', '2022-07-03 09:28:18', '2022-07-03 09:28:18'),
(77, 46, 'card_pay', 'Unionpay', '2022-07-03 09:28:27', '2022-07-03 09:28:27'),
(79, 103, 'acc_depo', 'All Banks', '2022-07-03 09:29:11', '2022-07-03 09:29:11'),
(80, 103, 'cash_pick', 'Muthoor Finance', '2022-07-03 09:29:20', '2022-07-03 09:29:20'),
(81, 103, 'cash_pick', 'Muthoot Fin Corp', '2022-07-03 09:29:26', '2022-07-03 09:29:26'),
(82, 103, 'cash_pick', 'Manappuram Finance Limited', '2022-07-03 09:29:32', '2022-07-03 09:29:32'),
(83, 103, 'cash_pick', 'Kosamattam Finance', '2022-07-03 09:29:37', '2022-07-03 09:29:37'),
(84, 103, 'cash_pick', 'Federal Bank', '2022-07-03 09:29:43', '2022-07-03 09:29:43'),
(85, 103, 'cash_pick', 'Punjab National Bank', '2022-07-03 09:29:48', '2022-07-03 09:29:48'),
(86, 103, 'cash_pick', 'Popular Finance', '2022-07-03 09:29:53', '2022-07-03 09:29:53'),
(87, 103, 'cash_pick', 'Lu Lulu Forex', '2022-07-03 09:29:59', '2022-07-03 09:29:59'),
(88, 104, 'acc_depo', 'Mandiri Bank', '2022-07-03 09:30:19', '2022-07-03 09:30:19'),
(89, 104, 'acc_depo', 'Bank Negara Indonesia', '2022-07-03 09:30:25', '2022-07-03 09:30:25'),
(90, 104, 'acc_depo', 'Bank Central Asia', '2022-07-03 09:30:30', '2022-07-03 09:30:30'),
(91, 104, 'acc_depo', 'Bank Rakyat Indonesia', '2022-07-03 09:30:35', '2022-07-03 09:30:35'),
(92, 104, 'acc_depo', 'Bank Syariah Mandiri', '2022-07-03 09:30:41', '2022-07-03 09:30:41'),
(93, 104, 'acc_depo', 'Permata Bank', '2022-07-03 09:30:47', '2022-07-03 09:30:47'),
(94, 136, 'acc_depo', 'All banks', '2022-07-03 09:31:43', '2022-07-03 09:31:43'),
(95, 157, 'acc_depo', 'All Banks', '2022-07-03 09:32:03', '2022-07-03 09:32:03'),
(96, 157, 'cash_pick', 'Prabhu Group', '2022-07-03 09:32:14', '2022-07-03 09:32:14'),
(97, 157, 'cash_pick', 'Best Remit', '2022-07-03 09:32:23', '2022-07-03 09:32:23'),
(98, 157, 'wallet', 'Esewa', '2022-07-03 09:32:31', '2022-07-03 09:32:31'),
(99, 157, 'insta_bank', 'GME', '2022-07-03 09:32:39', '2022-07-03 09:32:39'),
(100, 170, 'acc_depo', 'All Banks', '2022-07-03 09:32:59', '2022-07-03 09:32:59'),
(101, 170, 'cash_pick', 'Allied Bank Limited (ABL)', '2022-07-03 09:33:08', '2022-07-03 09:33:08'),
(102, 170, 'cash_pick', 'Muslim Commerical Bank', '2022-07-03 09:33:14', '2022-07-03 09:33:14'),
(103, 170, 'cash_pick', 'United Bank Limited', '2022-07-03 09:33:21', '2022-07-03 09:33:21'),
(104, 170, 'cash_pick', 'Meezan Bank', '2022-07-03 09:33:26', '2022-07-03 09:33:26'),
(105, 170, 'cash_pick', 'National Bank of Pakistan', '2022-07-03 09:33:32', '2022-07-03 09:33:32'),
(106, 177, 'acc_depo', 'Metro bank', '2022-07-03 09:34:11', '2022-07-03 09:34:11'),
(107, 177, 'acc_depo', 'PNB', '2022-07-03 09:34:17', '2022-07-03 09:34:17'),
(108, 177, 'acc_depo', 'East west', '2022-07-03 09:34:25', '2022-07-03 09:34:25'),
(109, 177, 'acc_depo', 'UCPB', '2022-07-03 09:34:32', '2022-07-03 09:34:32'),
(110, 177, 'acc_depo', 'Citibank', '2022-07-03 09:34:37', '2022-07-03 09:34:37'),
(111, 177, 'acc_depo', 'Union bank', '2022-07-03 09:34:42', '2022-07-03 09:34:42'),
(112, 177, 'acc_depo', 'Psbank', '2022-07-03 09:34:48', '2022-07-03 09:34:48'),
(113, 177, 'acc_depo', 'Philtrust bank', '2022-07-03 09:34:53', '2022-07-03 09:34:53'),
(114, 177, 'acc_depo', 'Rcbc', '2022-07-03 09:34:59', '2022-07-03 09:34:59'),
(115, 177, 'acc_depo', 'China bank', '2022-07-03 09:35:05', '2022-07-03 09:35:05'),
(116, 177, 'acc_depo', 'Security bank', '2022-07-03 09:35:10', '2022-07-03 09:35:10'),
(117, 177, 'acc_depo', 'Allied bank', '2022-07-03 09:35:15', '2022-07-03 09:35:15'),
(118, 177, 'acc_depo', 'Bank of the Philippine Islands (BPI)', '2022-07-03 09:35:21', '2022-07-03 09:35:21'),
(119, 177, 'acc_depo', 'BDO Unibank', '2022-07-03 09:35:27', '2022-07-03 09:35:27'),
(120, 177, 'acc_depo', 'LANDBANK', '2022-07-03 09:35:34', '2022-07-03 09:35:34'),
(121, 177, 'cash_pick', 'Cebuana', '2022-07-03 09:35:43', '2022-07-03 09:35:43'),
(122, 177, 'cash_pick', 'MLhuillier', '2022-07-03 09:35:53', '2022-07-03 09:35:53'),
(123, 177, 'cash_pick', 'Palawan pawnshop', '2022-07-03 09:36:00', '2022-07-03 09:36:00'),
(124, 177, 'wallet', 'Gcash', '2022-07-03 09:36:08', '2022-07-03 09:36:08'),
(125, 182, 'cash_pick', 'AL DAR EXCHANGE CO. WLL.', '2022-07-03 09:36:35', '2022-07-03 09:36:35'),
(126, 182, 'cash_pick', 'AL MIRQAB EXCHANGE CO WLL', '2022-07-03 09:36:40', '2022-07-03 09:36:40'),
(127, 182, 'cash_pick', 'ARABIAN EXCHANGE CO WLL', '2022-07-03 09:36:46', '2022-07-03 09:36:46'),
(128, 182, 'cash_pick', 'HABIB QATAR INTERNATIONAL EXCHANGE LTD', '2022-07-03 09:36:51', '2022-07-03 09:36:51'),
(129, 182, 'cash_pick', 'ISLAMIC EXCHANGE CO WLL', '2022-07-03 09:36:57', '2022-07-03 09:36:57'),
(130, 182, 'cash_pick', 'NATIONAL EXCHANGE CO WLL', '2022-07-03 09:37:03', '2022-07-03 09:37:03'),
(131, 182, 'cash_pick', 'TRUST EXCHANGE CO', '2022-07-03 09:37:08', '2022-07-03 09:37:08'),
(132, 213, 'acc_depo', 'All Banks', '2022-07-03 09:38:47', '2022-07-03 09:38:47'),
(133, 213, 'cash_pick', 'BOC', '2022-07-03 09:38:55', '2022-07-03 09:38:55'),
(134, 221, 'acc_depo', 'Bank of Taiwan', '2022-07-03 09:39:19', '2022-07-03 09:39:19'),
(135, 221, 'acc_depo', 'Bank SinoPac', '2022-07-03 09:39:24', '2022-07-03 09:39:24'),
(136, 221, 'acc_depo', 'Cathay United Bank', '2022-07-03 09:39:29', '2022-07-03 09:39:29'),
(137, 221, 'acc_depo', 'Chang Hwa Bank', '2022-07-03 09:39:35', '2022-07-03 09:39:35'),
(138, 221, 'acc_depo', 'Chunghwa Post', '2022-07-03 09:39:40', '2022-07-03 09:39:40'),
(139, 221, 'acc_depo', 'ChitiBank Taiwan', '2022-07-03 09:39:45', '2022-07-03 09:39:45'),
(140, 221, 'acc_depo', 'CTBC Bank', '2022-07-03 09:39:50', '2022-07-03 09:39:50'),
(141, 221, 'acc_depo', 'E.SUN Commercial Bank (zh)', '2022-07-03 09:39:56', '2022-07-03 09:39:56'),
(142, 221, 'acc_depo', 'Hua Nan Commercial Bank', '2022-07-03 09:40:02', '2022-07-03 09:40:02'),
(143, 221, 'acc_depo', 'Land Bank of Taiwan', '2022-07-03 09:40:07', '2022-07-03 09:40:07'),
(144, 221, 'acc_depo', 'Mega International Bank', '2022-07-03 09:40:13', '2022-07-03 09:40:13'),
(145, 221, 'acc_depo', 'Shanghai Commercial and Savings Bank', '2022-07-03 09:40:19', '2022-07-03 09:40:19'),
(146, 221, 'acc_depo', 'Standard Chartered Bank Taiwan', '2022-07-03 09:40:25', '2022-07-03 09:40:25'),
(147, 221, 'acc_depo', 'Taipei Futon Bank', '2022-07-03 09:40:30', '2022-07-03 09:40:30'),
(148, 221, 'acc_depo', 'Taiwan Cooperative Bank', '2022-07-03 09:40:35', '2022-07-03 09:40:35'),
(149, 221, 'acc_depo', 'Taiwan Shin Kong Commercial Bank', '2022-07-03 09:40:41', '2022-07-03 09:40:41'),
(150, 221, 'acc_depo', 'Yuanta Bank', '2022-07-03 09:40:47', '2022-07-03 09:40:47'),
(151, 224, 'acc_depo', 'Bangkok Bank', '2022-07-03 09:42:02', '2022-07-03 09:42:02'),
(152, 224, 'acc_depo', 'Bank of Ayudhaya', '2022-07-03 09:42:07', '2022-07-03 09:42:07'),
(153, 224, 'acc_depo', 'Thai Military Bank', '2022-07-03 09:42:12', '2022-07-03 09:42:12'),
(154, 224, 'acc_depo', 'Siam Commercial Bank', '2022-07-03 09:42:17', '2022-07-03 09:42:17'),
(155, 224, 'acc_depo', 'CIMB Thai Bank', '2022-07-03 09:42:22', '2022-07-03 09:42:22'),
(156, 224, 'acc_depo', 'Standard Chartered Bank Thai', '2022-07-03 09:42:27', '2022-07-03 09:42:27'),
(157, 224, 'acc_depo', 'United Overseas Bank', '2022-07-03 09:42:33', '2022-07-03 09:42:33'),
(158, 224, 'acc_depo', 'Thanachart Bank', '2022-07-03 09:42:38', '2022-07-03 09:42:38'),
(159, 224, 'acc_depo', 'Kiatnakin Bank', '2022-07-03 09:42:43', '2022-07-03 09:42:43'),
(160, 224, 'acc_depo', 'Thai Investment and Securities Company Bank', '2022-07-03 09:42:47', '2022-07-03 09:42:47'),
(161, 224, 'acc_depo', 'Land and Houses Retail Bank', '2022-07-03 09:42:54', '2022-07-03 09:42:54'),
(162, 224, 'acc_depo', 'AIG Retail Bank', '2022-07-03 09:42:59', '2022-07-03 09:42:59'),
(163, 224, 'acc_depo', 'Thai Credit Retail Bank', '2022-07-03 09:43:04', '2022-07-03 09:43:04'),
(164, 224, 'acc_depo', 'Asia Credit Limited Bank', '2022-07-03 09:43:10', '2022-07-03 09:43:10'),
(165, 224, 'acc_depo', 'Bank for Agriculture and Agricultural Cooperatives', '2022-07-03 09:43:14', '2022-07-03 09:43:14'),
(166, 224, 'acc_depo', 'Export Import Bank of Thailand', '2022-07-03 09:43:20', '2022-07-03 09:43:20'),
(167, 224, 'acc_depo', 'Government Housing Bank', '2022-07-03 09:43:25', '2022-07-03 09:43:25'),
(168, 224, 'acc_depo', 'Small and Medium Enterprise Development Bank of Thailand', '2022-07-03 09:43:29', '2022-07-03 09:43:29'),
(169, 224, 'acc_depo', 'Islamic Bank of Thailand', '2022-07-03 09:43:34', '2022-07-03 09:43:34'),
(170, 224, 'acc_depo', 'Government Savings Bank', '2022-07-03 09:43:41', '2022-07-03 09:43:41'),
(171, 237, 'cash_pick', 'UNIVERSAL EXCHANGE CENTER', '2022-07-03 09:44:08', '2022-07-03 09:44:08'),
(172, 237, 'cash_pick', 'AL RAZOUKI INTL. EXCHANGE', '2022-07-03 09:44:13', '2022-07-03 09:44:13'),
(173, 237, 'cash_pick', 'ARAB LINK MONEY TRANSFER PSC', '2022-07-03 09:44:18', '2022-07-03 09:44:18'),
(174, 237, 'cash_pick', 'BELHASA GLOBAL EXCHANGE', '2022-07-03 09:44:24', '2022-07-03 09:44:24'),
(175, 237, 'cash_pick', 'DENIBA INTERNATIONAL EXCHANGE', '2022-07-03 09:44:30', '2022-07-03 09:44:30'),
(176, 237, 'cash_pick', 'FEDERAL EXCHANGE', '2022-07-03 09:44:34', '2022-07-03 09:44:34'),
(177, 237, 'cash_pick', 'KHALIL Al FARDAN EXCHANGE', '2022-07-03 09:44:41', '2022-07-03 09:44:41'),
(178, 237, 'cash_pick', 'LEELA MEGH EXCHANGE LLC', '2022-07-03 09:44:47', '2022-07-03 09:44:47'),
(179, 237, 'cash_pick', 'LULU INTERNATIONAL EXCHANGE', '2022-07-03 09:44:54', '2022-07-03 09:44:54'),
(180, 237, 'cash_pick', 'MESRKANLOO INTERNATIONAL EXCHANGE', '2022-07-03 09:45:00', '2022-07-03 09:45:00'),
(181, 237, 'cash_pick', 'MULTINET TRUST EXCHANGE LLC', '2022-07-03 09:45:05', '2022-07-03 09:45:05'),
(182, 237, 'cash_pick', 'SEND EXCHANGE', '2022-07-03 09:45:11', '2022-07-03 09:45:11'),
(183, 237, 'cash_pick', 'UNIVERSAL EXCHANGE CENTER', '2022-07-03 09:45:17', '2022-07-03 09:45:17'),
(184, 239, 'cash_pick', 'PRABHU GROUP INC - BRONX BRANCH', '2022-07-03 09:46:51', '2022-07-03 09:46:51'),
(185, 239, 'cash_pick', 'PRABHU GROUP INC - MCDONALD AVE BROOKLYN BRANCH', '2022-07-03 09:46:58', '2022-07-03 09:46:58'),
(186, 239, 'cash_pick', 'PRABHU GROUP INC - HILLSIDE AVE BRANCH', '2022-07-03 09:47:04', '2022-07-03 09:47:04'),
(187, 239, 'cash_pick', 'PRABHU GROUP INC - KALPANA CHAWLA BRANCH', '2022-07-03 09:47:11', '2022-07-03 09:47:11'),
(188, 239, 'cash_pick', 'PRABHU GROUP INC - KALPANA CHAWLA BRANCH', '2022-07-03 09:47:17', '2022-07-03 09:47:17'),
(189, 239, 'cash_pick', 'PRABHU GROUP INC - KALPANA CHAWLA BRANCH', '2022-07-03 09:47:24', '2022-07-03 09:47:24'),
(190, 239, 'cash_pick', 'PRABHU GROUP INC - KALPANA CHAWLA BRANCH', '2022-07-03 09:47:30', '2022-07-03 09:47:30'),
(191, 245, 'acc_depo', 'All Banks', '2022-07-03 09:47:49', '2022-07-03 09:47:49'),
(192, 245, 'home_del', 'Agri Bank', '2022-07-03 09:48:11', '2022-07-03 09:48:11'),
(193, 38, 'cash_pick', 'Wing', '2022-07-03 09:49:47', '2022-07-03 09:49:47'),
(194, 100, 'wallet', 'bKash', '2022-07-03 09:51:04', '2022-07-03 09:51:04'),
(195, 100, 'acc_depo', 'All Bank', '2022-07-03 09:51:14', '2022-07-03 09:51:14'),
(196, 104, 'wallet', 'Gopay', '2022-07-03 10:10:15', '2022-07-03 10:10:15'),
(197, 119, 'acc_depo', 'All banks', '2022-07-03 10:10:36', '2022-07-03 10:10:36'),
(198, 157, 'wallet', 'Prabhu Pay', '2022-07-03 10:14:50', '2022-07-03 10:14:50');

-- --------------------------------------------------------

--
-- Table structure for table `black_cards`
--

CREATE TABLE `black_cards` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `benef_card_en` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `benef_card_ja` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `benef_card_cn` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `auto_transact_en` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `auto_transact_ja` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `auto_transact_cn` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `use_at_atm_en` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `use_at_atm_ja` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `use_at_atm_cn` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `black_cards`
--

INSERT INTO `black_cards` (`id`, `benef_card_en`, `benef_card_ja`, `benef_card_cn`, `auto_transact_en`, `auto_transact_ja`, `auto_transact_cn`, `use_at_atm_en`, `use_at_atm_ja`, `use_at_atm_cn`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Own a card by the name of your beneficiary', '受取人の名前でカードを所有する', '拥有一张您的受益人姓名的卡', 'All you need to do is top up your Black card at the ATM Yucho', 'ATMでカードを使用して送金取引を作成する', '在 ATM 上使用该卡创建汇款交易', 'Send money anytime during operation time of Yucho ATM', 'ゆうちょ銀行とファミリーマートゆうちょATMからの送金金額', '从邮局和 FAMILY MART YUCHO ATM 转账金额', 1, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `branch_addresses`
--

CREATE TABLE `branch_addresses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `country_id` int(10) UNSIGNED NOT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone_mobile` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fb_mlink` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fax` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `line_zalo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `coordination` longtext COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `branch_addresses`
--

INSERT INTO `branch_addresses` (`id`, `country_id`, `address`, `phone_mobile`, `email`, `fb_mlink`, `fax`, `line_zalo`, `coordination`, `created_at`, `updated_at`) VALUES
(4, 245, NULL, '080-4871-9897 / 080-9129-7356', 'hotro@jpremit.com', 'http://m.me/chuyentienjrfvietnam', NULL, NULL, NULL, '2022-06-23 11:34:57', '2022-06-23 11:34:57'),
(5, 157, NULL, '080-9651-4840', 'nepal@jpremit.com', 'https://www.facebook.com/nepaljrf', NULL, NULL, NULL, '2022-06-23 11:49:01', '2022-06-23 11:49:01'),
(6, 32, NULL, '070-5578-9241 / 080-9129-7367', 'brazil@jpremit.com', 'm.me/361041624309130', NULL, NULL, NULL, '2022-06-23 11:49:57', '2022-06-23 11:49:57'),
(7, 170, NULL, '090-6009-4339 / 090-3139-0676', 'pakistan@jpremit.com', 'https://www.facebook.com/search/top?q=jrf%20indo%20pak%20bangla', NULL, NULL, NULL, '2022-06-23 11:52:13', '2022-06-23 11:52:13'),
(8, 103, NULL, '080-4296-7776 / 080-3603-4338 / 070-1390-2518', 'india@jpremit.com', 'https://www.facebook.com/search/top?q=jrf%20indo%20pak%20bangla', NULL, NULL, NULL, '2022-06-23 11:53:01', '2022-06-23 11:53:01'),
(9, 19, NULL, '080-4809-0551 / 080-4836-4337', 'bangladesh@jpremit.com', NULL, NULL, 'https://www.facebook.com/jrfindopakbangla22', NULL, '2022-06-23 11:53:56', '2022-07-03 10:28:33'),
(10, 213, NULL, '080-9129-7386', 'srilanka@jpremit.com', 'https://www.facebook.com/jrflnaka', NULL, NULL, NULL, '2022-06-23 11:57:50', '2022-06-23 11:57:50'),
(11, 26, NULL, '080-9651-4840', 'nepal@jpremit.com', 'https://www.facebook.com/jrf.prabhu', NULL, NULL, NULL, '2022-06-23 11:59:20', '2022-06-23 11:59:20'),
(12, 46, NULL, '03-5962-0835', 'china@jpremit.com', NULL, NULL, NULL, NULL, '2022-06-23 12:00:23', '2022-06-23 12:00:23'),
(13, 119, NULL, '080-9129-7369', 'jung@jpremit.com', NULL, NULL, NULL, NULL, '2022-06-23 12:01:44', '2022-06-23 12:01:44'),
(14, 104, NULL, '03-5860-1588', 'indonesia@jpremit.com', 'https://www.facebook.com/jrfindonesia', NULL, NULL, NULL, '2022-06-23 12:06:02', '2022-06-23 12:06:02'),
(15, 177, NULL, '03-6434-9947', 'philippines@jpremit.com', 'https://www.facebook.com/search/top?q=jrf-%20japan%20remit%20finance%20philippines', NULL, NULL, NULL, '2022-06-23 12:42:50', '2022-06-23 12:42:50'),
(17, 27, NULL, '+81-3-5733-4100', 'pakistan@jpremit.com', 'https://www.facebook.com/jrfindopakbangla', '+81-3-5733-4338', NULL, NULL, '2022-08-09 10:49:13', '2022-08-09 10:49:13');

-- --------------------------------------------------------

--
-- Table structure for table `countries`
--

CREATE TABLE `countries` (
  `id` int(11) NOT NULL,
  `code` char(2) NOT NULL,
  `name` varchar(80) NOT NULL,
  `symbol` varchar(10) DEFAULT NULL,
  `currency` varchar(3) DEFAULT NULL,
  `active` int(11) DEFAULT NULL,
  `flag_url` varchar(50) DEFAULT NULL,
  `fb_url` varchar(50) DEFAULT NULL,
  `flyer_url` varchar(150) DEFAULT NULL,
  `fx_rate` float DEFAULT NULL,
  `acc_depo` float DEFAULT NULL,
  `cash_pick` float DEFAULT NULL,
  `wallet` float DEFAULT NULL,
  `home_del` float DEFAULT NULL,
  `card_pay` float DEFAULT NULL,
  `insta_bank` float DEFAULT NULL,
  `tt_url` varchar(150) DEFAULT NULL,
  `tw_url` varchar(150) DEFAULT NULL,
  `yt_url` varchar(150) DEFAULT NULL,
  `insta_url` varchar(150) DEFAULT NULL,
  `mra_ptrans` bigint(20) DEFAULT NULL,
  `mra_pmonth` bigint(20) DEFAULT NULL,
  `decimal_points` varchar(10) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `countries`
--

INSERT INTO `countries` (`id`, `code`, `name`, `symbol`, `currency`, `active`, `flag_url`, `fb_url`, `flyer_url`, `fx_rate`, `acc_depo`, `cash_pick`, `wallet`, `home_del`, `card_pay`, `insta_bank`, `tt_url`, `tw_url`, `yt_url`, `insta_url`, `mra_ptrans`, `mra_pmonth`, `decimal_points`, `created_at`, `updated_at`) VALUES
(1, 'AF', 'Afghanistan', '؋', 'AFN', 0, '/images/country-flags/af.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, '2022-06-01 03:42:32'),
(2, 'AX', 'Åland Islands', '€', 'EUR', NULL, '/images/country-flags/ax.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(3, 'AL', 'Albania', 'Lek', 'ALL', NULL, '/images/country-flags/al.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(4, 'DZ', 'Algeria', 'دج', 'DZD', NULL, '/images/country-flags/dz.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(5, 'AS', 'American Samoa', '$', 'USD', NULL, '/images/country-flags/as.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(6, 'AD', 'Andorra', '€', 'EUR', NULL, '/images/country-flags/ad.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(7, 'AO', 'Angola', 'Kz', 'AOA', 0, '/images/country-flags/ao.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, '2022-07-03 11:25:41'),
(8, 'AI', 'Anguilla', '$', 'XCD', NULL, '/images/country-flags/ai.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(9, 'AQ', 'Antarctica', '$', 'AAD', NULL, '/images/country-flags/aq.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(10, 'AG', 'Antigua and Barbuda', '$', 'XCD', NULL, '/images/country-flags/ag.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(11, 'AR', 'Argentina', '$', 'ARS', NULL, '/images/country-flags/ar.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(12, 'AM', 'Armenia', '֏', 'AMD', NULL, '/images/country-flags/am.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(13, 'AW', 'Aruba', 'ƒ', 'AWG', NULL, '/images/country-flags/aw.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(14, 'AU', 'Australia', '$', 'AUD', 1, '/images/country-flags/au.png', NULL, NULL, 0.010292, 0.010292, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0.00', NULL, '2022-06-10 09:29:38'),
(15, 'AT', 'Austria', '€', 'EUR', NULL, '/images/country-flags/at.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(16, 'AZ', 'Azerbaijan', 'm', 'AZN', NULL, '/images/country-flags/az.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(17, 'BS', 'Bahamas', 'B$', 'BSD', 0, '/images/country-flags/bs.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, '2022-07-03 10:37:19'),
(18, 'BH', 'Bahrain', '.د.ب', 'BHD', NULL, '/images/country-flags/bh.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(19, 'BD', 'Bangladesh', '৳', 'BDT', 1, '/images/country-flags/bd.png', 'https://www.facebook.com/jrfindopakbangla', 'uploads/sample.pdf', 0.61, 0.61, 0.6102, 0.6104, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, '2022-09-04 22:29:39'),
(20, 'BB', 'Barbados', 'Bds$', 'BBD', NULL, '/images/country-flags/bb.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(21, 'BY', 'Belarus', 'Br', 'BYN', NULL, '/images/country-flags/by.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(22, 'BE', 'Belgium', '€', 'EUR', NULL, '/images/country-flags/be.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(23, 'BZ', 'Belize', '$', 'BZD', NULL, '/images/country-flags/bz.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(24, 'BJ', 'Benin', 'CFA', 'XOF', NULL, '/images/country-flags/bj.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(25, 'BM', 'Bermuda', '$', 'BMD', NULL, '/images/country-flags/bm.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(26, 'BT', 'Bhutan', 'Nu.', 'BTN', 1, '/images/country-flags/bt.png', NULL, 'https://jpremit.com/flyer/bhutan_flyer.pdf', 0.5683, 0.5683, 0.5683, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, '2022-06-23 11:27:12'),
(27, 'BO', 'Bolivia', 'Bs.', 'BOB', 1, '/images/country-flags/bo.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, '2022-08-09 10:43:38'),
(28, 'BQ', 'Bonaire, Sint Eustatius and Saba', '$', 'USD', NULL, '/images/country-flags/bq.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(29, 'BA', 'Bosnia and Herzegovina', 'KM', 'BAM', NULL, '/images/country-flags/ba.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(30, 'BW', 'Botswana', 'P', 'BWP', NULL, '/images/country-flags/bw.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(31, 'BV', 'Bouvet Island', 'kr', 'NOK', NULL, '/images/country-flags/bv.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(32, 'BR', 'Brazil', 'R$', 'BRL', 1, '/images/country-flags/br.png', 'https://www.facebook.com/BRAZILJRF', 'uploads/brazil_flyer.pdf', 0.038, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0.00', NULL, '2022-06-23 11:00:46'),
(33, 'IO', 'British Indian Ocean Territory', '$', 'USD', NULL, '/images/country-flags/io.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(34, 'BN', 'Brunei Darussalam', 'B$', 'BND', NULL, '/images/country-flags/bn.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(35, 'BG', 'Bulgaria', 'Лв.', 'BGN', NULL, '/images/country-flags/bg.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(36, 'BF', 'Burkina Faso', 'CFA', 'XOF', NULL, '/images/country-flags/bf.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(37, 'BI', 'Burundi', 'FBu', 'BIF', NULL, '/images/country-flags/bi.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(38, 'KH', 'Cambodia', 'KHR', 'KHR', 1, '/images/country-flags/kh.png', 'https://www.facebook.com/jrfcambodia/', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(39, 'CM', 'Cameroon', 'FCFA', 'XAF', NULL, '/images/country-flags/cm.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(40, 'CA', 'Canada', '$', 'CAD', NULL, '/images/country-flags/ca.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(41, 'CV', 'Cape Verde', '$', 'CVE', NULL, '/images/country-flags/cv.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(42, 'KY', 'Cayman Islands', '$', 'KYD', NULL, '/images/country-flags/ky.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(43, 'CF', 'Central African Republic', 'FCFA', 'XAF', NULL, '/images/country-flags/cf.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(44, 'TD', 'Chad', 'FCFA', 'XAF', NULL, '/images/country-flags/td.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(45, 'CL', 'Chile', '$', 'CLP', NULL, '/images/country-flags/cl.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(46, 'CN', 'China', '¥', 'CNY', 1, '/images/country-flags/cn.png', NULL, 'https://www.jpremit.com/flyer/china_flyer.pdf', 0.051, NULL, NULL, NULL, NULL, NULL, NULL, 'https://vt.tiktok.com/ZSewBogTJ/', 'https://twitter.com/jrfchina?s=11', NULL, 'https://instagram.com/jrfchinaofficial', NULL, NULL, '0.00', NULL, '2022-06-23 11:31:16'),
(47, 'CX', 'Christmas Island', '$', 'AUD', NULL, '/images/country-flags/cx.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(48, 'CC', 'Cocos (Keeling) Islands', '$', 'AUD', NULL, '/images/country-flags/cc.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(49, 'CO', 'Colombia', '$', 'COP', NULL, '/images/country-flags/co.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(50, 'KM', 'Comoros', 'CF', 'KMF', NULL, '/images/country-flags/km.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(51, 'CG', 'Congo', 'FC', 'XAF', NULL, '/images/country-flags/cg.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(52, 'CD', 'Congo, Democratic Republic of the Congo', 'FC', 'CDF', NULL, '/images/country-flags/cd.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(53, 'CK', 'Cook Islands', '$', 'NZD', NULL, '/images/country-flags/ck.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(54, 'CR', 'Costa Rica', '₡', 'CRC', NULL, '/images/country-flags/cr.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(55, 'CI', 'Cote D\'Ivoire', 'CFA', 'XOF', NULL, '/images/country-flags/ci.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(56, 'HR', 'Croatia', 'kn', 'HRK', NULL, '/images/country-flags/hr.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(57, 'CU', 'Cuba', '$', 'CUP', NULL, '/images/country-flags/cu.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(58, 'CW', 'Curacao', 'ƒ', 'ANG', NULL, '/images/country-flags/cw.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(59, 'CY', 'Cyprus', '€', 'EUR', NULL, '/images/country-flags/cy.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(60, 'CZ', 'Czech Republic', 'Kč', 'CZK', NULL, '/images/country-flags/cz.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(61, 'DK', 'Denmark', 'Kr.', 'DKK', NULL, '/images/country-flags/dk.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(62, 'DJ', 'Djibouti', 'Fdj', 'DJF', NULL, '/images/country-flags/dj.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(63, 'DM', 'Dominica', '$', 'XCD', NULL, '/images/country-flags/bd.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(64, 'DO', 'Dominican Republic', '$', 'DOP', NULL, '/images/country-flags/do.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(65, 'EC', 'Ecuador', '$', 'USD', NULL, '/images/country-flags/ec.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(66, 'EG', 'Egypt', 'ج.م', 'EGP', NULL, '/images/country-flags/eg.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(67, 'SV', 'El Salvador', '$', 'USD', NULL, '/images/country-flags/sv.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(68, 'GQ', 'Equatorial Guinea', 'FCFA', 'XAF', NULL, '/images/country-flags/gq.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(69, 'ER', 'Eritrea', 'Nfk', 'ERN', NULL, '/images/country-flags/er.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(70, 'EE', 'Estonia', '€', 'EUR', NULL, '/images/country-flags/ee.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(71, 'ET', 'Ethiopia', 'Nkf', 'ETB', NULL, '/images/country-flags/et.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(72, 'FK', 'Falkland Islands (Malvinas)', '£', 'FKP', NULL, '/images/country-flags/fk.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(73, 'FO', 'Faroe Islands', 'Kr.', 'DKK', NULL, '/images/country-flags/fo.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(74, 'FJ', 'Fiji', 'FJ$', 'FJD', NULL, '/images/country-flags/fj.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(75, 'FI', 'Finland', '€', 'EUR', NULL, '/images/country-flags/fi.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(76, 'FR', 'France', '€', 'EUR', NULL, '/images/country-flags/fr.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(77, 'GF', 'French Guiana', '€', 'EUR', NULL, '/images/country-flags/gf.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(78, 'PF', 'French Polynesia', '₣', 'XPF', NULL, '/images/country-flags/pf.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(79, 'TF', 'French Southern Territories', '€', 'EUR', NULL, '/images/country-flags/tf.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(80, 'GA', 'Gabon', 'FCFA', 'XAF', NULL, '/images/country-flags/ga.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(81, 'GM', 'Gambia', 'D', 'GMD', NULL, '/images/country-flags/gm.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(82, 'GE', 'Georgia', 'ლ', 'GEL', NULL, '/images/country-flags/ge.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(83, 'DE', 'Germany', '€', 'EUR', NULL, '/images/country-flags/de.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(84, 'GH', 'Ghana', 'GH₵', 'GHS', NULL, '/images/country-flags/gh.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(85, 'GI', 'Gibraltar', '£', 'GIP', NULL, '/images/country-flags/gi.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(86, 'GR', 'Greece', '€', 'EUR', NULL, '/images/country-flags/gr.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(87, 'GL', 'Greenland', 'Kr.', 'DKK', NULL, '/images/country-flags/gl.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(88, 'GD', 'Grenada', '$', 'XCD', NULL, '/images/country-flags/gd.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(89, 'GP', 'Guadeloupe', '€', 'EUR', NULL, '/images/country-flags/gp.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(90, 'GU', 'Guam', '$', 'USD', NULL, '/images/country-flags/gu.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(91, 'GT', 'Guatemala', 'Q', 'GTQ', NULL, '/images/country-flags/gt.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(92, 'GG', 'Guernsey', '£', 'GBP', NULL, '/images/country-flags/gg.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(93, 'GN', 'Guinea', 'FG', 'GNF', NULL, '/images/country-flags/gn.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(94, 'GW', 'Guinea-Bissau', 'CFA', 'XOF', NULL, '/images/country-flags/gw.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(95, 'GY', 'Guyana', '$', 'GYD', NULL, '/images/country-flags/gy.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(96, 'HT', 'Haiti', 'G', 'HTG', NULL, '/images/country-flags/ht.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(97, 'HM', 'Heard Island and Mcdonald Islands', '$', 'AUD', NULL, '/images/country-flags/hm.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(98, 'VA', 'Holy See (Vatican City State)', '€', 'EUR', NULL, '/images/country-flags/va.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(99, 'HN', 'Honduras', 'L', 'HNL', NULL, '/images/country-flags/hn.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(100, 'HK', 'Hong Kong', '$', 'HKD', 1, '/images/country-flags/hk.png', NULL, NULL, 0.05668, 0.05668, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0.00', NULL, '2022-06-15 10:58:54'),
(101, 'HU', 'Hungary', 'Ft', 'HUF', NULL, '/images/country-flags/hu.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(102, 'IS', 'Iceland', 'kr', 'ISK', NULL, '/images/country-flags/is.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(103, 'IN', 'India', '₹', 'INR', 1, '/images/country-flags/in.png', 'https://www.facebook.com/jrfindopakbangla', 'uploads/india_flyer.pdf', 0.614, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, '2022-06-23 10:51:05'),
(104, 'ID', 'Indonesia', 'Rp', 'IDR', 1, '/images/country-flags/id.png', 'https://www.facebook.com/jrfindonesia', 'uploads/indonesia_flyer.pdf', 108.6, 108.6, NULL, 108.6, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.instagram.com/indojrf', NULL, NULL, '0', NULL, '2022-06-23 11:07:31'),
(105, 'IR', 'Iran, Islamic Republic of', '﷼', 'IRR', NULL, '/images/country-flags/ir.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(106, 'IQ', 'Iraq', 'د.ع', 'IQD', NULL, '/images/country-flags/iq.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(107, 'IE', 'Ireland', '€', 'EUR', NULL, '/images/country-flags/ie.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(108, 'IM', 'Isle of Man', '£', 'GBP', NULL, '/images/country-flags/im.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(109, 'IL', 'Israel', '₪', 'ILS', NULL, '/images/country-flags/il.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(110, 'IT', 'Italy', '€', 'EUR', NULL, '/images/country-flags/it.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(111, 'JM', 'Jamaica', 'J$', 'JMD', NULL, '/images/country-flags/jm.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(112, 'JP', 'Japan', '¥', 'JPY', 1, '/images/country-flags/jp.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, '2022-09-20 20:20:16'),
(113, 'JE', 'Jersey', '£', 'GBP', NULL, '/images/country-flags/je.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(114, 'JO', 'Jordan', 'ا.د', 'JOD', NULL, '/images/country-flags/jo.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(115, 'KZ', 'Kazakhstan', 'лв', 'KZT', NULL, '/images/country-flags/kz.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(116, 'KE', 'Kenya', 'KSh', 'KES', NULL, '/images/country-flags/ke.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(117, 'KI', 'Kiribati', '$', 'AUD', NULL, '/images/country-flags/ki.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(118, 'KP', 'Korea, Democratic People\'s Republic of', '₩', 'KPW', 0, '/images/country-flags/kp.png', NULL, NULL, 8.3, 8.3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, '2022-06-19 11:31:47'),
(119, 'KR', 'Korea, Republic of', '₩', 'KRW', 1, '/images/country-flags/kr.png', NULL, NULL, 9.3, 9.3, 9.3, 9.3, 9.3, 9.3, 9.3, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, '2022-06-19 12:03:07'),
(120, 'XK', 'Kosovo', '€', 'EUR', NULL, '/images/country-flags/xk.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(121, 'KW', 'Kuwait', 'ك.د', 'KWD', NULL, '/images/country-flags/kw.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(122, 'KG', 'Kyrgyzstan', 'лв', 'KGS', NULL, '/images/country-flags/kg.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(123, 'LA', 'Lao People\'s Democratic Republic', '₭', 'LAK', NULL, '/images/country-flags/la.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(124, 'LV', 'Latvia', '€', 'EUR', NULL, '/images/country-flags/lv.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(125, 'LB', 'Lebanon', '£', 'LBP', NULL, '/images/country-flags/lb.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(126, 'LS', 'Lesotho', 'L', 'LSL', NULL, '/images/country-flags/ls.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(127, 'LR', 'Liberia', '$', 'LRD', NULL, '/images/country-flags/lr.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(128, 'LY', 'Libyan Arab Jamahiriya', 'د.ل', 'LYD', NULL, '/images/country-flags/ly.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(129, 'LI', 'Liechtenstein', 'CHf', 'CHF', NULL, '/images/country-flags/li.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(130, 'LT', 'Lithuania', '€', 'EUR', NULL, '/images/country-flags/lt.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(131, 'LU', 'Luxembourg', '€', 'EUR', NULL, '/images/country-flags/lu.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(132, 'MO', 'Macao', '$', 'MOP', NULL, '/images/country-flags/mo.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(133, 'MK', 'Macedonia, the Former Yugoslav Republic of', 'ден', 'MKD', NULL, '/images/country-flags/mk.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(134, 'MG', 'Madagascar', 'Ar', 'MGA', NULL, '/images/country-flags/mg.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(135, 'MW', 'Malawi', 'MK', 'MWK', NULL, '/images/country-flags/mw.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(136, 'MY', 'Malaysia', 'RM', 'MYR', 1, '/images/country-flags/my.png', NULL, NULL, 0.032, 0.032, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0.00', NULL, '2022-07-03 10:12:39'),
(137, 'MV', 'Maldives', 'Rf', 'MVR', NULL, '/images/country-flags/mv.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(138, 'ML', 'Mali', 'CFA', 'XOF', NULL, '/images/country-flags/ml.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(139, 'MT', 'Malta', '€', 'EUR', NULL, '/images/country-flags/mt.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(140, 'MH', 'Marshall Islands', '$', 'USD', NULL, '/images/country-flags/mh.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(141, 'MQ', 'Martinique', '€', 'EUR', NULL, '/images/country-flags/mq.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(142, 'MR', 'Mauritania', 'MRU', 'MRO', NULL, '/images/country-flags/mr.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(143, 'MU', 'Mauritius', '₨', 'MUR', NULL, '/images/country-flags/mu.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(144, 'YT', 'Mayotte', '€', 'EUR', NULL, '/images/country-flags/yt.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(145, 'MX', 'Mexico', '$', 'MXN', NULL, '/images/country-flags/mx.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(146, 'FM', 'Micronesia, Federated States of', '$', 'USD', NULL, '/images/country-flags/fm.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(147, 'MD', 'Moldova, Republic of', 'L', 'MDL', NULL, '/images/country-flags/md.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(148, 'MC', 'Monaco', '€', 'EUR', NULL, '/images/country-flags/mc.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(149, 'MN', 'Mongolia', '₮', 'MNT', NULL, '/images/country-flags/mn.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(150, 'ME', 'Montenegro', '€', 'EUR', NULL, '/images/country-flags/me.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(151, 'MS', 'Montserrat', '$', 'XCD', NULL, '/images/country-flags/ms.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(152, 'MA', 'Morocco', 'DH', 'MAD', NULL, '/images/country-flags/ma.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(153, 'MZ', 'Mozambique', 'MT', 'MZN', NULL, '/images/country-flags/mz.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(154, 'MM', 'Myanmar', 'K', 'MMK', NULL, '/images/country-flags/mm.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(155, 'NA', 'Namibia', '$', 'NAD', NULL, '/images/country-flags/na.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(156, 'NR', 'Nauru', '$', 'AUD', NULL, '/images/country-flags/nr.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(157, 'NP', 'Nepal', '₨', 'NPR', 1, '/images/country-flags/np.png', 'https://www.facebook.com/jrf.prabhu', 'uploads/nepal_flyer.pdf', 0.9166, 0.9166, 0.9166, 0.9166, NULL, NULL, 0.9166, 'https://vm.tiktok.com/ZSewSY56b/', NULL, NULL, NULL, NULL, NULL, '0', NULL, '2022-06-23 11:09:25'),
(158, 'NL', 'Netherlands', '€', 'EUR', NULL, '/images/country-flags/nl.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(159, 'AN', 'Netherlands Antilles', 'NAf', 'ANG', NULL, '/images/country-flags/an.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(160, 'NC', 'New Caledonia', '₣', 'XPF', NULL, '/images/country-flags/nc.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(161, 'NZ', 'New Zealand', '$', 'NZD', NULL, '/images/country-flags/nz.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(162, 'NI', 'Nicaragua', 'C$', 'NIO', NULL, '/images/country-flags/ni.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(163, 'NE', 'Niger', 'CFA', 'XOF', NULL, '/images/country-flags/ne.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(164, 'NG', 'Nigeria', '₦', 'NGN', NULL, '/images/country-flags/ng.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(165, 'NU', 'Niue', '$', 'NZD', NULL, '/images/country-flags/nu.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(166, 'NF', 'Norfolk Island', '$', 'AUD', NULL, '/images/country-flags/nf.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(167, 'MP', 'Northern Mariana Islands', '$', 'USD', NULL, '/images/country-flags/mp.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(168, 'NO', 'Norway', 'kr', 'NOK', NULL, '/images/country-flags/no.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(169, 'OM', 'Oman', '.ع.ر', 'OMR', NULL, '/images/country-flags/om.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(170, 'PK', 'Pakistan', '₨', 'PKR', 1, '/images/country-flags/pk.png', 'https://www.facebook.com/jrfindopakbangla', 'https://www.jpremit.com/flyer/pakistan_flyer.pdf', 1.5003, 1.5003, 1.5003, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, '2022-06-23 11:23:53'),
(171, 'PW', 'Palau', '$', 'USD', NULL, '/images/country-flags/pw.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(172, 'PS', 'Palestinian Territory, Occupied', '₪', 'ILS', NULL, '/images/country-flags/ps.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(173, 'PA', 'Panama', 'B/.', 'PAB', NULL, '/images/country-flags/pa.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(174, 'PG', 'Papua New Guinea', 'K', 'PGK', NULL, '/images/country-flags/pg.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(175, 'PY', 'Paraguay', '₲', 'PYG', NULL, '/images/country-flags/py.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(176, 'PE', 'Peru', 'S/.', 'PEN', NULL, '/images/country-flags/pe.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(177, 'PH', 'Philippines', '₱', 'PHP', 1, '/images/country-flags/ph.png', 'https://www.facebook.com/JRFOfficialPH', 'uploads/philippines_flyer.pdf', 0.3926, 0.3926, 0.3926, 0.3926, NULL, NULL, NULL, 'https://www.tiktok.com/@jrfphilsofficial', 'https://www.instagram.com/jrfphilsofficial', NULL, 'https://www.twitter.com/jrfmanila', NULL, NULL, '0', NULL, '2022-06-23 11:11:48'),
(178, 'PN', 'Pitcairn', '$', 'NZD', NULL, '/images/country-flags/pn.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(179, 'PL', 'Poland', 'zł', 'PLN', NULL, '/images/country-flags/pl.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(180, 'PT', 'Portugal', '€', 'EUR', NULL, '/images/country-flags/pt.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(181, 'PR', 'Puerto Rico', '$', 'USD', NULL, '/images/country-flags/pr.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(182, 'QA', 'Qatar', 'ق.ر', 'QAR', 1, '/images/country-flags/qa.png', NULL, NULL, 0.0264, NULL, 0.0264, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0.00', NULL, '2022-06-15 10:52:29'),
(183, 'RE', 'Reunion', '€', 'EUR', NULL, '/images/country-flags/re.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(184, 'RO', 'Romania', 'lei', 'RON', NULL, '/images/country-flags/ro.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(185, 'RU', 'Russian Federation', '₽', 'RUB', NULL, '/images/country-flags/ru.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(186, 'RW', 'Rwanda', 'FRw', 'RWF', NULL, '/images/country-flags/rw.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(187, 'BL', 'Saint Barthelemy', '€', 'EUR', NULL, '/images/country-flags/bl.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(188, 'SH', 'Saint Helena', '£', 'SHP', NULL, '/images/country-flags/sh.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(189, 'KN', 'Saint Kitts and Nevis', '$', 'XCD', NULL, '/images/country-flags/kn.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(190, 'LC', 'Saint Lucia', '$', 'XCD', NULL, '/images/country-flags/lc.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(191, 'MF', 'Saint Martin', '€', 'EUR', NULL, '/images/country-flags/mf.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(192, 'PM', 'Saint Pierre and Miquelon', '€', 'EUR', NULL, '/images/country-flags/pm.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(193, 'VC', 'Saint Vincent and the Grenadines', '$', 'XCD', NULL, '/images/country-flags/vc.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(194, 'WS', 'Samoa', 'SAT', 'WST', NULL, '/images/country-flags/ws.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(195, 'SM', 'San Marino', '€', 'EUR', NULL, '/images/country-flags/sm.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(196, 'ST', 'Sao Tome and Principe', 'Db', 'STD', NULL, '/images/country-flags/st.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(197, 'SA', 'Saudi Arabia', '﷼', 'SAR', NULL, '/images/country-flags/sa.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(198, 'SN', 'Senegal', 'CFA', 'XOF', NULL, '/images/country-flags/sn.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(199, 'RS', 'Serbia', 'din', 'RSD', NULL, '/images/country-flags/rs.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(200, 'CS', 'Serbia and Montenegro', 'din', 'RSD', NULL, '/images/country-flags/cs.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(201, 'SC', 'Seychelles', 'SRe', 'SCR', NULL, '/images/country-flags/sc.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(202, 'SL', 'Sierra Leone', 'Le', 'SLL', NULL, '/images/country-flags/sl.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(203, 'SG', 'Singapore', '$', 'SGD', NULL, '/images/country-flags/sg.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(204, 'SX', 'Sint Maarten', 'ƒ', 'ANG', NULL, '/images/country-flags/sx.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(205, 'SK', 'Slovakia', '€', 'EUR', NULL, '/images/country-flags/sk.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(206, 'SI', 'Slovenia', '€', 'EUR', NULL, '/images/country-flags/si.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(207, 'SB', 'Solomon Islands', 'Si$', 'SBD', NULL, '/images/country-flags/sb.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(208, 'SO', 'Somalia', 'Sh.so.', 'SOS', NULL, '/images/country-flags/so.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(209, 'ZA', 'South Africa', 'R', 'ZAR', NULL, '/images/country-flags/za.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(210, 'GS', 'South Georgia and the South Sandwich Islands', '£', 'GBP', NULL, '/images/country-flags/gs.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(211, 'SS', 'South Sudan', '£', 'SSP', NULL, '/images/country-flags/ss.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(212, 'ES', 'Spain', '€', 'EUR', NULL, '/images/country-flags/es.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(213, 'LK', 'Sri Lanka', 'Rs', 'LKR', 1, '/images/country-flags/lk.png', 'https://www.facebook.com/jrflnaka', 'uploads/sri_lanka_flyer.pdf', 2.885, 2.885, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, '2022-06-23 11:11:01'),
(214, 'SD', 'Sudan', '.س.ج', 'SDG', NULL, '/images/country-flags/sd.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(215, 'SR', 'Suriname', '$', 'SRD', NULL, '/images/country-flags/sr.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(216, 'SJ', 'Svalbard and Jan Mayen', 'kr', 'NOK', NULL, '/images/country-flags/sj.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(217, 'SZ', 'Swaziland', 'E', 'SZL', NULL, '/images/country-flags/sz.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(218, 'SE', 'Sweden', 'kr', 'SEK', NULL, '/images/country-flags/se.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(219, 'CH', 'Switzerland', 'CHf', 'CHF', NULL, '/images/country-flags/ch.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(220, 'SY', 'Syrian Arab Republic', 'LS', 'SYP', NULL, '/images/country-flags/sy.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(221, 'TW', 'Taiwan, Province of China', '$', 'TWD', 1, '/images/country-flags/tw.png', NULL, NULL, 0.2197, 0.2197, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0.00', NULL, '2022-06-15 10:53:29'),
(222, 'TJ', 'Tajikistan', 'SM', 'TJS', NULL, '/images/country-flags/tj.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(223, 'TZ', 'Tanzania, United Republic of', 'TSh', 'TZS', NULL, '/images/country-flags/tz.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(224, 'TH', 'Thailand', '฿', 'THB', 1, '/images/country-flags/th.png', NULL, NULL, 111, 111, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0.00', NULL, '2022-06-15 11:12:41'),
(225, 'TL', 'Timor-Leste', '$', 'USD', NULL, '/images/country-flags/tl.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(226, 'TG', 'Togo', 'CFA', 'XOF', NULL, '/images/country-flags/tg.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(227, 'TK', 'Tokelau', '$', 'NZD', NULL, '/images/country-flags/tk.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(228, 'TO', 'Tonga', '$', 'TOP', NULL, '/images/country-flags/to.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(229, 'TT', 'Trinidad and Tobago', '$', 'TTD', NULL, '/images/country-flags/tt.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(230, 'TN', 'Tunisia', 'ت.د', 'TND', NULL, '/images/country-flags/tn.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(231, 'TR', 'Turkey', '₺', 'TRY', NULL, '/images/country-flags/tr.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(232, 'TM', 'Turkmenistan', 'T', 'TMT', NULL, '/images/country-flags/tm.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(233, 'TC', 'Turks and Caicos Islands', '$', 'USD', NULL, '/images/country-flags/tc.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(234, 'TV', 'Tuvalu', '$', 'AUD', NULL, '/images/country-flags/tv.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(235, 'UG', 'Uganda', 'USh', 'UGX', NULL, '/images/country-flags/ug.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(236, 'UA', 'Ukraine', '₴', 'UAH', NULL, '/images/country-flags/ua.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(237, 'AE', 'United Arab Emirates', 'إ.د', 'AED', 1, '/images/country-flags/ae.png', NULL, NULL, 0.0263, NULL, 0.0263, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0.00', NULL, '2022-06-15 10:41:31'),
(238, 'GB', 'United Kingdom', '£', 'GBP', NULL, '/images/country-flags/gb.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(239, 'US', 'United States', '$', 'USD', 1, '/images/country-flags/us.png', NULL, NULL, 110, 111, 110, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0.00', NULL, '2022-06-15 11:14:24'),
(240, 'UM', 'United States Minor Outlying Islands', '$', 'USD', NULL, '/images/country-flags/um.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(241, 'UY', 'Uruguay', '$', 'UYU', NULL, '/images/country-flags/uy.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(242, 'UZ', 'Uzbekistan', 'лв', 'UZS', NULL, '/images/country-flags/uz.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(243, 'VU', 'Vanuatu', 'VT', 'VUV', NULL, '/images/country-flags/vu.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(244, 'VE', 'Venezuela', 'Bs', 'VEF', NULL, '/images/country-flags/ve.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(245, 'VN', 'Vietnam', '₫', 'VND', 1, '/images/country-flags/vn.png', 'https://www.facebook.com/chuyentienjrfvietnam/', 'uploads/vietnam_flyer.pdf', 186.1, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.tiktok.com/@chuyentienjrfvietnam', NULL, NULL, NULL, NULL, NULL, '0', NULL, '2022-06-23 11:12:38'),
(246, 'VG', 'Virgin Islands, British', '$', 'USD', NULL, '/images/country-flags/vg.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(247, 'VI', 'Virgin Islands, U.s.', '$', 'USD', NULL, '/images/country-flags/vi.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(248, 'WF', 'Wallis and Futuna', '₣', 'XPF', NULL, '/images/country-flags/wf.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(249, 'EH', 'Western Sahara', 'MAD', 'MAD', NULL, '/images/country-flags/eh.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(250, 'YE', 'Yemen', '﷼', 'YER', NULL, '/images/country-flags/ye.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(251, 'ZM', 'Zambia', 'ZK', 'ZMW', NULL, '/images/country-flags/zm.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL),
(252, 'ZW', 'Zimbabwe', '$', 'ZWL', NULL, '/images/country-flags/zw.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `country_payment_types`
--

CREATE TABLE `country_payment_types` (
  `id` int(11) NOT NULL,
  `account_deposit` tinyint(1) DEFAULT NULL,
  `cash_pickup` tinyint(1) DEFAULT NULL,
  `wallet` tinyint(1) DEFAULT NULL,
  `home_delivery` tinyint(1) DEFAULT NULL,
  `card_pay` tinyint(1) DEFAULT NULL,
  `instant_bank_credit` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `country_payment_types`
--

INSERT INTO `country_payment_types` (`id`, `account_deposit`, `cash_pickup`, `wallet`, `home_delivery`, `card_pay`, `instant_bank_credit`, `created_at`, `updated_at`) VALUES
(14, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(19, 1, 1, 1, NULL, NULL, NULL, NULL, NULL),
(26, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(32, 1, NULL, 1, NULL, NULL, NULL, NULL, NULL),
(38, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(46, 1, NULL, 1, NULL, 1, NULL, NULL, NULL),
(100, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(103, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(104, 1, NULL, 1, NULL, NULL, NULL, NULL, NULL),
(112, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(119, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(136, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(157, 1, 1, 1, NULL, NULL, 1, NULL, NULL),
(170, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(176, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(177, 1, 1, 1, NULL, NULL, NULL, NULL, NULL),
(182, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(213, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(221, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(224, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(237, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(239, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(245, 1, NULL, NULL, 1, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `files`
--

CREATE TABLE `files` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `file` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `file_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `category` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mime` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `files`
--

INSERT INTO `files` (`id`, `file`, `file_url`, `category`, `name`, `mime`, `size`, `created_at`, `updated_at`) VALUES
(58, 'public/media/RTgbI56QGfHdTSlhDORqhgrXCyIVkDHTykGbZHcc.jpg', NULL, 'review-file', '2kDkySLNKLkePKu6CxDhAUN3NgbfVxfYn3t5hiSj.jpg', 'image/jpeg', 2048, '2022-03-28 23:34:00', '2022-03-28 23:34:00'),
(59, 'public/media/RW5zmtG8o9F7rl7XWNsRvA1LjbhHMNO0Anq0lm6A.jpg', NULL, 'review-file', '2kDkySLNKLkePKu6CxDhAUN3NgbfVxfYn3t5hiSj.jpg', 'image/jpeg', 2048, '2022-03-28 23:34:55', '2022-03-28 23:34:55'),
(60, 'public/media/zF3reYf7usGmDoBKCvbYDi6F2rS1iXWqwjQsfXQ7.png', NULL, 'review-file', 'myAvatar.png', 'image/png', 86480, '2022-03-29 00:13:25', '2022-03-29 00:13:25'),
(61, 'public/media/AOU9BvT4UK1Ah54WCtmZPE9yRKnLCgZADMXVgz0X.png', NULL, 'review-file', 'myAvatar.png', 'image/png', 86480, '2022-03-29 00:20:01', '2022-03-29 00:20:01'),
(62, 'public/media/bRr3b8gBDNhfs7S1o1NMZu9PkIA06LS2LmfNUlOu.png', NULL, 'review-file', 'myAvatar.png', 'image/png', 86480, '2022-03-30 10:34:48', '2022-03-30 10:34:48'),
(63, 'public/media/AzJ7L5uVYeedgSewORX7u81wJ6UH0cMbQR0Hc7MX.png', NULL, 'review-file', 'myAvatar.png', 'image/png', 86480, '2022-03-30 10:37:26', '2022-03-30 10:37:26'),
(64, 'public/media/0OGq3yTgVBuDBdcXfUOHPuWi01fGgAve0zBTsvIU.png', NULL, 'review-file', 'myAvatar.png', 'image/png', 86480, '2022-03-30 10:38:57', '2022-03-30 10:38:57'),
(65, 'public/media/vk0vvqkHC733TtQbkYBX8dAKrT55EQwu1MaYMAQk.png', NULL, 'review-file', 'myAvatar.png', 'image/png', 86480, '2022-03-30 10:41:06', '2022-03-30 10:41:06'),
(66, 'public/media/LAMjwG4C9u3U5BgMYUXRSzFukLNoJG1ExaozWpva.png', NULL, 'review-file', 'myAvatar.png', 'image/png', 86480, '2022-03-30 10:42:39', '2022-03-30 10:42:39'),
(73, 'public/media/JC5V4NU1mRJ6xn6GHUyuQM6Lz5SfwJDD5Je5HT4Z.pdf', 'uploads/terms-conditions-without-registration.pdf', 'tcwor', 'terms-conditions-without-registration.pdf', 'application/pdf', 1192625, '2022-04-07 03:14:35', '2022-06-23 06:58:43'),
(74, 'public/media/H9Ptml0bLYFmK0Y9VRruIOCSKF7R3OHOmdtMhH8i.png', NULL, 'review-file', 'myAvatar.png', 'image/png', 86480, '2022-05-14 01:07:16', '2022-05-14 01:07:16'),
(75, 'public/media/lCnzi8KiWzcteU9MO3NpHZGC4D3YlbWxdR6YayCn.png', NULL, 'review-file', 'myAvatar.png', 'image/png', 86480, '2022-05-14 01:09:18', '2022-05-14 01:09:18'),
(76, 'public/media/seWkGwGO1Z8OWHntJ0HaoTQQAyelLzuuQ4ahvbIz.png', NULL, 'review-file', 'myAvatar.png', 'image/png', 86480, '2022-05-14 01:18:29', '2022-05-14 01:18:29'),
(77, 'public/media/5Y8NTR73B5v4ZLNK994rwGCy5gSA9DcaJFy0DeBz.png', NULL, 'review-file', 'myAvatar.png', 'image/png', 86480, '2022-05-14 01:32:20', '2022-05-14 01:32:20'),
(78, 'public/media/jU4zKwDfjPH2G8SHnkrZkjsNiCcQ0GVBGBibXMNW.png', NULL, 'review-file', 'myAvatar.png', 'image/png', 86480, '2022-05-14 01:35:20', '2022-05-14 01:35:20'),
(79, 'public/media/YqJN6V95mi8UzAC4HOnYSsuwio1T20gv1j4OyOui.png', NULL, 'review-file', 'myAvatar.png', 'image/png', 86480, '2022-05-14 01:37:23', '2022-05-14 01:37:23'),
(80, 'public/media/dsiBS3pgQKK6RT4sRI4iyHl0LqHxpUAiDKwpy0kt.png', NULL, 'review-file', 'myAvatar.png', 'image/png', 86480, '2022-05-14 01:41:27', '2022-05-14 01:41:27'),
(81, 'public/media/5CwkoqKLGwFkS9PaIPyr1dbWxwSQdZGs4Rt4w5ax.png', NULL, 'review-file', 'myAvatar.png', 'image/png', 86480, '2022-05-14 01:42:14', '2022-05-14 01:42:14'),
(82, 'public/media/DAYUpgBNRQ1Hp2t5Xay1qNwEOoRoeqOoWLWVK3lm.png', NULL, 'review-file', 'myAvatar.png', 'image/png', 86480, '2022-05-14 01:56:00', '2022-05-14 01:56:00'),
(83, 'public/media/B7ICNMllBzwWZ0fc8TemjgumOpe4SSuekgtEQpIW.png', NULL, 'review-file', 'myAvatar.png', 'image/png', 86480, '2022-05-14 01:59:12', '2022-05-14 01:59:12'),
(84, 'public/media/j96JPdLyvrpc2S1AYnULlxUMatVveN2hyeC2uHDi.png', NULL, 'review-file', 'circle-avatar.png', 'image/png', 117379, '2022-05-14 07:16:21', '2022-05-14 07:16:21'),
(85, 'public/media/kCGoJrrtQzJAKruVPEVqdtnwcG83q19EbKwd36xA.png', NULL, 'review-file', 'circle-avatar.png', 'image/png', 117379, '2022-05-17 05:50:35', '2022-05-17 05:50:35'),
(86, 'public/media/m71SDV1UTVtEgQYCNbWURqn2BYDk27icluYUq7YK.png', NULL, 'review-file', 'circle-avatar.png', 'image/png', 117379, '2022-05-17 05:54:26', '2022-05-17 05:54:26'),
(87, 'public/media/JdTRzeolFGF3Nn0D9D9eBqhcWxnQcxaYCWUydrrF.pdf', 'uploads/againstantisocialforces.pdf', 'paasf', 'againstantisocialforces.pdf', 'application/pdf', 169932, '2022-05-29 00:07:59', '2022-06-23 07:02:55'),
(91, 'public/media/NakEqC0gfOXpc6FxZidrxENTzjbxSZOIp4Z8KqZ2.pdf', 'uploads/ekyc.pdf', 'ekyc', 'ekyc.pdf', 'application/pdf', 532192, '2022-06-03 04:10:41', '2022-06-23 07:10:10'),
(92, 'public/media/FiReeyeRDw1CHHHQQWXJxz57vqxPflZyMMVlkrNc.pdf', 'uploads/information-protection-policy.pdf', 'dp', 'information-protection-policy.pdf', 'application/pdf', 217341, '2022-06-04 05:43:26', '2022-06-23 07:01:24'),
(93, 'public/media/VflVzWHMfRfjQo9pT3IuIHiaItc7wki9TYA67oou.pdf', 'uploads/customer-acceptance-policy.pdf', 'cap', 'customer-acceptance-policy.pdf', 'application/pdf', 528162, '2022-06-04 06:22:16', '2022-06-23 07:20:34'),
(95, 'public/media/wxyRczFgQbZ59fWSQzMkCgUfUtGbKniQQEUAY8Bm.pdf', 'uploads/terms-conditions-with-registration.pdf', 'tcwr', 'terms-conditions-with-registration.pdf', 'application/pdf', 1243172, '2022-06-12 09:43:39', '2022-06-23 06:57:44'),
(96, 'public/media/tU3S2DAu4jvpHXb61gxmYSYWSmXLcGZHvGDoOb0B.pdf', 'uploads/continued_confimation_of_information.pdf', 'ccoi', 'continued_confimation_of_information.pdf', 'application/pdf', 954782, '2022-06-22 07:15:24', '2022-06-23 07:24:05'),
(97, 'public/media/j5j7vqkrQZ226t78WmAEnld4vGOQqEsxEafhLRzt.pdf', 'uploads/internalcharter.pdf', 'ic', 'internalcharter.pdf', 'application/pdf', 650799, '2022-06-23 07:04:01', '2022-06-23 07:04:01'),
(98, 'public/media/sxay8sed6rkKTwTY1hkAyWtskAnBCj1bYLRHYRiB.pdf', 'uploads/eligible-countries-list.pdf', 'ecl', 'eligible-countries-list.pdf', 'application/pdf', 138113, '2022-06-23 07:06:24', '2022-06-23 07:06:24'),
(99, 'public/media/DaTJIO78S1NS03nsrpWh5eEg2ejGZl6AJETLy8VI.pdf', 'uploads/jrf-wallet-and-card-terms-and-conditions.pdf', 'jwactac', 'jrf-wallet-and-card-terms-and-conditions.pdf', 'application/pdf', 1018846, '2022-06-23 07:07:46', '2022-06-23 07:07:46'),
(100, 'public/media/vL6mHsDqgfUMPUOgrpyE1qVFIrvtrTM55g3mfKPE.pdf', 'uploads/36_legal_information_and_notice.pdf', 'lian', '36_legal_information_and_notice.pdf', 'application/pdf', 587129, '2022-06-23 07:12:41', '2022-06-23 07:12:41'),
(101, 'public/media/2YTtCluaXzRjsh4VYiP8gypTc0m1hoMDEgztADX5.pdf', 'uploads/policyforhandicapped.pdf', 'pfhp', 'policyforhandicapped.pdf', 'application/pdf', 319921, '2022-06-23 07:13:21', '2022-06-23 07:13:21'),
(102, 'public/media/FuMlY2SMJpbsTdzcTMoSV6dbarXaXySyURjMR1hQ.pdf', 'uploads/pre-notice_web.pdf', 'pntc', 'pre-notice_web.pdf', 'application/pdf', 557100, '2022-06-23 07:15:26', '2022-06-23 07:15:26'),
(103, 'public/media/CkwUExQXKtRIeVXhd6v2G0oBsCN4VbpiRiTnatmb.pdf', 'uploads/transaction_confirmation.pdf', 'tc', 'transaction_confirmation.pdf', 'application/pdf', 479534, '2022-06-23 07:18:05', '2022-06-23 07:18:05'),
(104, 'public/media/5B4mVlxNCrG9l8xJcJBzdTqghYXNFBbLlm3u1AWQ.pdf', 'uploads/request-for-rpd-disclosure-for-web.pdf', 'rpd', 'request-for-rpd-disclosure-for-web.pdf', 'application/pdf', 2421980, '2022-06-23 07:19:45', '2022-06-23 07:19:45'),
(105, 'public/media/aDOhrva6ohwm8p2NUlrpaqO97wRfJG1Wh1HQKbn0.pdf', 'uploads/aml-cft-policy.pdf', 'acp', 'aml-cft-policy.pdf', 'application/pdf', 696268, '2022-06-23 07:21:26', '2022-06-23 07:21:26'),
(106, 'public/media/uS4D60KNyMNGoe9Y9lDXx1SGrFMN1mbrbYlI8myE.pdf', 'uploads/anti-bribery-policy.pdf', 'abp', 'anti-bribery-policy.pdf', 'application/pdf', 380028, '2022-06-23 07:22:12', '2022-06-23 07:22:12'),
(107, 'public/media/oDsl5PCs5XhuSeH5IysFjIdpM7CNaYEffZ3DnZHK.pdf', 'uploads/warning_on_scam_transactions.pdf', 'wost', 'warning_on_scam_transactions.pdf', 'application/pdf', 432298, '2022-06-23 07:23:12', '2022-06-23 07:23:12'),
(108, 'public/media/6syfquwu3lPyTNPn7pfAwicxt3RlShSQRAbnDTx7.png', NULL, 'document', 'allied-bank.png', 'image/png', 24121, '2022-06-27 06:19:43', '2022-06-27 06:19:43'),
(109, 'public/media/f9fjX7hXsogvznbO4iN8foWZYQRGavZqZKTRuvPH.png', NULL, 'document', 'DongA-Bank.png', 'image/png', 60972, '2022-06-27 06:21:20', '2022-06-27 06:21:20'),
(133, 'public/media/3fzRmZl7YfuggVtlXpcRvMAILuPo1dWTBVMFY6Uq.jpg', NULL, 'document', 'IMG-20191227-WA0004.jpg', 'image/jpeg', 207701, '2022-06-29 19:12:21', '2022-06-29 19:12:21'),
(134, 'public/media/QRhYl70TmLszwqN0tUEFAEQrZz3IEFjEWABqq6Zp.jpg', NULL, 'document', 'IMG-20191228-WA0015.jpg', 'image/jpeg', 200435, '2022-06-29 19:15:02', '2022-06-29 19:15:02'),
(138, 'public/media/nzs3IAme01BKS9GWJXLHDx3pHnWTePWyhUaKJpkG.png', NULL, 'review-file', 'Snip20220703_54.png', 'image/png', 304592, '2022-07-03 10:44:49', '2022-07-03 10:44:49'),
(139, 'public/media/rcAQgucLoqvNUp4xZKVcSiCcypMgTb4Ifk3AsNMz.png', NULL, 'review-file', 'Snip20220703_56.png', 'image/png', 91732, '2022-07-03 10:48:04', '2022-07-03 10:48:04'),
(140, 'public/media/uzcJBGZQSjZDVWvwa5axkpLSM5YFXMVkt96Q2quO.png', NULL, 'review-file', 'Snip20220703_57.png', 'image/png', 227141, '2022-07-03 10:49:33', '2022-07-03 10:49:33'),
(141, 'public/media/JtFHGzfPZRsDCswQUIOYkDsz5JVQsk4iHGl3RPtP.mp4', NULL, 'document', 'videoplayback (2).mp4', 'video/mp4', 14615547, '2022-07-03 11:48:07', '2022-07-03 11:48:07'),
(142, 'public/media/yXgP4TLuTaWnPq3gUfI5LuTvORZ2f9tcav9KDgKF.mp4', NULL, 'document', 'videoplayback (2).mp4', 'video/mp4', 14615547, '2022-07-03 11:51:52', '2022-07-03 11:51:52'),
(143, 'public/media/vyiVJNqkZK4wWS0FpQNQmrMK08ezI44ZthOyUL6z.mp4', NULL, 'document', 'videoplayback (2).mp4', 'video/mp4', 14615547, '2022-07-03 11:51:57', '2022-07-03 11:51:57'),
(144, 'public/media/2hYJNvZ1zpCLu1TY9RWyCkstYkU4s8S24jGI5QWg.mp4', NULL, 'document', 'videoplayback (2).mp4', 'video/mp4', 14615547, '2022-07-03 11:52:01', '2022-07-03 11:52:01'),
(145, 'public/media/Qm6jKRkNiuoEmhaQuirJDrdqSLPb35pjIfE9PDzQ.jpg', 'uploads/IMG-20191227-WA0004.jpg', 'gallery', 'IMG-20191227-WA0004.jpg', 'image/jpeg', 207701, '2022-07-06 20:38:49', '2022-07-06 20:38:49'),
(146, 'public/media/0upLNVQFKWwJba7iAf7IwiwSEdgI2kUohTtUClTv.jpg', 'uploads/IMG-20191228-WA0004.jpg', 'gallery', 'IMG-20191228-WA0004.jpg', 'image/jpeg', 162599, '2022-07-06 20:38:57', '2022-07-06 20:38:57'),
(147, 'public/media/u2Rxw3ycNOhetnT49SvlMlD9LRaMWL8mvqXOIYQy.jpg', 'uploads/IMG-20191228-WA0008.jpg', 'gallery', 'IMG-20191228-WA0008.jpg', 'image/jpeg', 223888, '2022-07-06 20:39:02', '2022-07-06 20:39:02'),
(148, 'public/media/5UiTOkAXZmuL62Uz16gDXRl7pqLw7RbXxMUWhdoZ.jpg', 'uploads/IMG_1710.JPG', 'gallery', 'IMG_1710.JPG', 'image/jpeg', 302986, '2022-07-06 20:41:19', '2022-07-06 20:41:19'),
(149, 'public/media/ZiwORrCqVzf8T2SyJNmiZcM09LF8sZ4rxcDpMdVh.jpg', 'uploads/IMG_1697.JPG', 'gallery', 'IMG_1697.JPG', 'image/jpeg', 2749842, '2022-07-06 20:41:22', '2022-07-06 20:41:22'),
(150, 'public/media/61fNsvxI2xd2uWmQbPnHk5qTIZruvBLJwJ1Jl80v.jpg', 'uploads/IMG_1711.JPG', 'gallery', 'IMG_1711.JPG', 'image/jpeg', 288067, '2022-07-06 20:41:24', '2022-07-06 20:41:24'),
(151, 'public/media/IkqWljdlZq3FlCOBYKOLFeQ1PjJOdjien2IguquY.png', 'uploads/Nepal_football_match01.png', 'gallery', 'Nepal_football_match01.png', 'image/png', 511164, '2022-07-06 20:44:16', '2022-07-06 20:44:16'),
(152, 'public/media/Wla8qNpgRoFgne9fz9nubVphhy4emXiSRqzs2JRO.png', 'uploads/Nepal_football_match02.png', 'gallery', 'Nepal_football_match02.png', 'image/png', 178718, '2022-07-06 20:44:19', '2022-07-06 20:44:19'),
(153, 'public/media/xI5YDcLtv1U1IwHLrboEbw0XmXPph6gTqT5cJYkg.png', 'uploads/Nepal_football_match03.png', 'gallery', 'Nepal_football_match03.png', 'image/png', 160950, '2022-07-06 20:44:24', '2022-07-06 20:44:24'),
(154, 'public/media/WDkn6iKmNgH4dJIT92ZvKdAZNGgKO1wApN4dfrJS.jpg', 'uploads/1.png', 'gallery', '1.png', 'image/jpeg', 791822, '2022-07-07 11:41:37', '2022-07-07 11:41:37'),
(155, 'public/media/RDUvNuPUIlvaABxJzY1G7yE6mJywu8jeb6bhZYRz.jpg', 'uploads/2.png', 'gallery', '2.png', 'image/jpeg', 708572, '2022-07-07 11:41:39', '2022-07-07 11:41:39'),
(156, 'public/media/LxjT8JzPpJquwWl9bS3Xl9K0hELZxqSKXhVQHzBV.jpg', 'uploads/3.png', 'gallery', '3.png', 'image/jpeg', 902917, '2022-07-07 11:41:46', '2022-07-07 11:41:46'),
(157, 'public/media/kJvGa76GcNaRrWTHHWuj2z0XqASouL5VzofLtyL3.png', 'uploads/1.png', 'gallery', '1.png', 'image/png', 3108726, '2022-07-07 12:12:52', '2022-07-07 12:12:52'),
(158, 'public/media/GytTlzomwzQT38GRfw5Mj6LF4VYKkSWlhX4H57WK.png', 'uploads/2.png', 'gallery', '2.png', 'image/png', 3161349, '2022-07-07 12:12:54', '2022-07-07 12:12:54'),
(159, 'public/media/8fFBP5uIpOO0ejriPiMAf5XXsD0A0jqhV4bYMQW8.png', 'uploads/4.png', 'gallery', '4.png', 'image/png', 2921448, '2022-07-07 12:13:01', '2022-07-07 12:13:01'),
(160, 'public/media/bTOV3aJBHQgtFsvd2JqSKEKeoHqO8oOyVhNWjyPd.png', 'uploads/3.png', 'gallery', '3.png', 'image/png', 3105529, '2022-07-07 12:13:08', '2022-07-07 12:13:08'),
(161, 'public/media/BefTLb5xSWJUBxuO4LbHd8SxuhYMKPTXWPEx6emr.png', 'uploads/5.png', 'gallery', '5.png', 'image/png', 3192252, '2022-07-07 12:13:36', '2022-07-07 12:13:36'),
(166, 'public/media/s0RT5V8e0yjzN2Zvwk7Ae70lZPc25a6dcwdNz5po.jpg', 'uploads/img02.jpg', 'gallery', 'img02.jpg', 'image/jpeg', 401241, '2022-07-07 19:25:33', '2022-07-07 19:25:33'),
(167, 'public/media/FcpnTsmvrcbutt4JQj0n4bWmV2d4QdF0alSHVKUP.jpg', 'uploads/img03.jpg', 'gallery', 'img03.jpg', 'image/jpeg', 391180, '2022-07-07 19:25:39', '2022-07-07 19:25:39'),
(168, 'public/media/MmHmMH8J7m7vxN4mqWI5lwCSB2My478Rq7a5F35z.jpg', 'uploads/img04.jpg', 'gallery', 'img04.jpg', 'image/jpeg', 520426, '2022-07-07 19:25:46', '2022-07-07 19:25:46'),
(169, 'public/media/Lawp4eVxZ9q8FC7tXsDzGYiMQHLcbRFneRStc5zZ.jpg', 'uploads/img07.jpg', 'gallery', 'img07.jpg', 'image/jpeg', 426579, '2022-07-07 19:25:51', '2022-07-07 19:25:51'),
(170, 'public/media/IkvLufh1O3sDxIkS4BaySOjDI5FFxFixRhqXOqMZ.jpg', 'uploads/img11.jpg', 'gallery', 'img11.jpg', 'image/jpeg', 492671, '2022-07-07 19:25:57', '2022-07-07 19:25:57'),
(171, 'public/media/8RFuwNC7qwIQKkgmNSwObm9uc79EOTNQR0xUeZ0f.jpg', 'uploads/img13.jpg', 'gallery', 'img13.jpg', 'image/jpeg', 424021, '2022-07-07 19:26:21', '2022-07-07 19:26:21'),
(172, 'public/media/rQRGqB78UKCq3Y89eNPgUbFn9EBVnemTbWDgsdCH.jpg', 'uploads/img14.jpg', 'gallery', 'img14.jpg', 'image/jpeg', 420936, '2022-07-07 19:26:30', '2022-07-07 19:26:30'),
(173, 'public/media/2jXxFQw9Nzu5x4wO2JMT2VPJoBPUWYzQWcvFjbP5.jpg', 'uploads/img14.jpg', 'gallery', 'img14.jpg', 'image/jpeg', 420936, '2022-07-07 19:26:40', '2022-07-07 19:26:40'),
(174, 'public/media/WeFuoQINSgXQB4aCgAl8Q7LZSwMmr8SEFhn083Zx.jpg', 'uploads/img15.jpg', 'gallery', 'img15.jpg', 'image/jpeg', 409991, '2022-07-07 19:26:46', '2022-07-07 19:26:46'),
(175, 'public/media/gnRA0XruCch7DBDhyRPCreEv6JkVbfuMJWbZMl8j.jpg', 'uploads/img16.jpg', 'gallery', 'img16.jpg', 'image/jpeg', 388309, '2022-07-07 19:26:51', '2022-07-07 19:26:51'),
(176, 'public/media/6r2jv8lbgCJdQVGT1qfOCkJ8UIyjUhQzuCe6zROO.jpg', 'uploads/img17.jpg', 'gallery', 'img17.jpg', 'image/jpeg', 404090, '2022-07-07 19:27:24', '2022-07-07 19:27:24'),
(177, 'public/media/lVTNi3rRmFJywrarCKXoGdrn33JfkJrEagN1DhKR.jpg', 'uploads/img18.jpg', 'gallery', 'img18.jpg', 'image/jpeg', 394728, '2022-07-07 19:27:29', '2022-07-07 19:27:29'),
(178, 'public/media/b8Dux8v5bcxi3sUERVd5VVtRHBJQEPChLv5LYocL.jpg', 'uploads/1.png', 'gallery', '1.png', 'image/jpeg', 791822, '2022-07-07 19:29:33', '2022-07-07 19:29:33'),
(179, 'public/media/QomnBgzsYP5vCVcP8SyB9gSX4RniFBlTptxMixUn.jpg', 'uploads/2.png', 'gallery', '2.png', 'image/jpeg', 708572, '2022-07-07 19:29:37', '2022-07-07 19:29:37'),
(180, 'public/media/nJ2RYuhXJmRcOVikUt3dHa77pqAfuqDq72QfwF3y.jpg', 'uploads/3.png', 'gallery', '3.png', 'image/jpeg', 902917, '2022-07-07 19:29:44', '2022-07-07 19:29:44'),
(181, 'public/media/D6C9gMNwn4mcxeanz10WKMhtVDD4uRYFPXSuPp87.png', 'uploads/1.png', 'gallery', '1.png', 'image/png', 3108726, '2022-07-07 19:32:00', '2022-07-07 19:32:00'),
(182, 'public/media/rW5bNYxiH8QdTCLytvxjXDSFdoBERFJ1b5UXcs0o.png', 'uploads/2.png', 'gallery', '2.png', 'image/png', 3161349, '2022-07-07 19:32:06', '2022-07-07 19:32:06'),
(183, 'public/media/Bco7MaMnRjYkuY0JvvKbGtqqFFxWFtNBYLpNDplf.png', 'uploads/3.png', 'gallery', '3.png', 'image/png', 3105529, '2022-07-07 19:32:09', '2022-07-07 19:32:09'),
(184, 'public/media/2R2exNbzz7R2J7H2HreVDRE4UGBKJmAaLwEIQWiM.png', 'uploads/4.png', 'gallery', '4.png', 'image/png', 2921448, '2022-07-07 19:32:13', '2022-07-07 19:32:13'),
(185, 'public/media/uEndjjFGrfhkCEPqVEFPccYXdTXNxJtuxRWTcPlo.png', 'uploads/5.png', 'gallery', '5.png', 'image/png', 3192252, '2022-07-07 19:32:18', '2022-07-07 19:32:18'),
(186, 'public/media/Rf0axFvdnZzDSCjvH2GG2APbkymH6swUa8ofbJsI.png', 'uploads/7.png', 'gallery', '7.png', 'image/png', 3120002, '2022-07-07 19:34:38', '2022-07-07 19:34:38'),
(187, 'public/media/zSJJUmsD0mRSnh4CBXFAcP8M1yBFLtePBa8bw4FS.png', 'uploads/8.png', 'gallery', '8.png', 'image/png', 3180021, '2022-07-07 19:34:40', '2022-07-07 19:34:40'),
(188, 'public/media/zk6hj1HnnEUDBoJPReQ3KYiUAQt3vhTpk3Nb7OHI.png', 'uploads/9.png', 'gallery', '9.png', 'image/png', 3201517, '2022-07-07 19:34:45', '2022-07-07 19:34:45'),
(189, 'public/media/E1MEEu7TPnvtqVSA1BelPmcIgslvvhZkBm6Jodi0.jpg', 'uploads/15.jpg', 'gallery', '15.jpg', 'image/jpeg', 596095, '2022-07-07 19:35:27', '2022-07-07 19:35:27'),
(190, 'public/media/hsRenVn5XKmzOwe04MRpE9iGJtBZTd1k94JoRDRr.jpg', 'uploads/16.jpg', 'gallery', '16.jpg', 'image/jpeg', 816611, '2022-07-07 19:35:31', '2022-07-07 19:35:31'),
(191, 'public/media/eK3Ditp7kqHmNyv9dr196NF8p4CU30DlTO4Ajw70.jpg', 'uploads/18.jpg', 'gallery', '18.jpg', 'image/jpeg', 800864, '2022-07-07 19:35:39', '2022-07-07 19:35:39'),
(192, 'public/media/nsQ7PnxCtogdUhnm8fZPpCJsNySHNnQoDfPrUjJG.png', 'uploads/17.png', 'gallery', '17.png', 'image/png', 3232555, '2022-07-07 19:35:41', '2022-07-07 19:35:41'),
(193, 'public/media/HlgO2XJrKvd0OSF76jVzK3EEG7ITUcyCUo9e7zRE.jpg', 'uploads/19.jpg', 'gallery', '19.jpg', 'image/jpeg', 724866, '2022-07-07 19:35:55', '2022-07-07 19:35:55'),
(194, 'public/media/Cha8KwGAUbZGL8lUjJtPGKMKXtRjBkTAnvePs3NX.jpg', 'uploads/20.jpg', 'gallery', '20.jpg', 'image/jpeg', 631706, '2022-07-07 19:36:00', '2022-07-07 19:36:00'),
(195, 'public/media/4YqfU8be0niauwnQnxIX91zjgpF4MPjn6da00cPA.jpg', 'uploads/22.jpg', 'gallery', '22.jpg', 'image/jpeg', 400716, '2022-07-07 19:36:06', '2022-07-07 19:36:06'),
(196, 'public/media/yDB3cYCnE1k2oHXx4x9dZH3jy7uW034aEQjyinzs.jpg', 'uploads/21.jpg', 'gallery', '21.jpg', 'image/jpeg', 396731, '2022-07-07 19:36:10', '2022-07-07 19:36:10'),
(197, 'public/media/4JlUxwGNNPrSqRCTYg0WNEcWRRGDvYNGd3XM2rWM.jpg', 'uploads/23.jpg', 'gallery', '23.jpg', 'image/jpeg', 411918, '2022-07-07 19:36:21', '2022-07-07 19:36:21'),
(198, 'public/media/JxOIkJk6qIDIz7JKbsZTHsLFlT0poJINySCcGCdU.jpg', 'uploads/24.jpg', 'gallery', '24.jpg', 'image/jpeg', 395645, '2022-07-07 19:36:26', '2022-07-07 19:36:26'),
(199, 'public/media/VhuPHTRAE3T8sXLnL3oUnB2YU2etLgt4d2zbqm9Q.jpg', 'uploads/26.jpg', 'gallery', '26.jpg', 'image/jpeg', 474426, '2022-07-07 19:37:00', '2022-07-07 19:37:00'),
(200, 'public/media/XlIrPYZ9OrQPwM7lpZVrlFejGR9p0QybouMVJPGz.jpg', 'uploads/27.jpg', 'gallery', '27.jpg', 'image/jpeg', 406462, '2022-07-07 19:37:04', '2022-07-07 19:37:04'),
(201, 'public/media/OiPYgi72Myjll5qvp6bEl5ugw4clq2qrL8TQW0W5.jpg', 'uploads/29.jpg', 'gallery', '29.jpg', 'image/jpeg', 415486, '2022-07-07 19:37:08', '2022-07-07 19:37:08'),
(202, 'public/media/o0e3MHKE2r9J8b65iljjhOPpgQipVypEl3MzfWWu.jpg', 'uploads/31.jpg', 'gallery', '31.jpg', 'image/jpeg', 452988, '2022-07-07 19:37:12', '2022-07-07 19:37:12'),
(203, 'public/media/b25vMYdREI1H7PTrvDTNVDp9xiOGt9HrBVRGfQEi.jpg', 'uploads/29.jpg', 'gallery', '29.jpg', 'image/jpeg', 415486, '2022-07-07 19:37:33', '2022-07-07 19:37:33'),
(204, 'public/media/lfHZh9OXuN9ZiRlewJB3RHlS0SNTd7K4lTLERAzs.jpg', 'uploads/31.jpg', 'gallery', '31.jpg', 'image/jpeg', 452988, '2022-07-07 19:37:37', '2022-07-07 19:37:37'),
(205, 'public/media/dCKB3fwCdA8y5BHhKHj1oDun34NmlPpcpGA84eGd.jpg', 'uploads/33.jpg', 'gallery', '33.jpg', 'image/jpeg', 503823, '2022-07-07 19:37:41', '2022-07-07 19:37:41'),
(206, 'public/media/atWHpji6bqNO2VwEVCH1D2mKMhatXgNhCfaEGpRc.jpg', 'uploads/34.jpg', 'gallery', '34.jpg', 'image/jpeg', 406462, '2022-07-07 19:37:50', '2022-07-07 19:37:50'),
(207, 'public/media/4cN3jlyY1vdTFHDihPDeTagAuD57OtMA4emSC8d8.jpg', 'uploads/36.jpg', 'gallery', '36.jpg', 'image/jpeg', 641429, '2022-07-07 19:37:56', '2022-07-07 19:37:56'),
(208, 'public/media/aXjX8tVRpX9cVwcgND7kITsX1JfhOrzqEpwkgGkj.jpg', 'uploads/1.jpeg', 'gallery', '1.jpeg', 'image/jpeg', 189731, '2022-07-07 19:42:21', '2022-07-07 19:42:21'),
(209, 'public/media/nYzmxvbKolpv1nPuB6RRpOjuqW5oJILJlT6cdxqN.jpg', 'uploads/2.jpeg', 'gallery', '2.jpeg', 'image/jpeg', 346313, '2022-07-07 19:42:26', '2022-07-07 19:42:26'),
(210, 'public/media/jvPOTBEVlSZZLdgP1LX4WXzE9FiaMOtXo8L6II4z.jpg', 'uploads/3.jpeg', 'gallery', '3.jpeg', 'image/jpeg', 188349, '2022-07-07 19:42:32', '2022-07-07 19:42:32'),
(211, 'public/media/eutQLObXsedQEeP5QbOXlF6T0qPCszgvYMrmlKnE.jpg', 'uploads/4.jpeg', 'gallery', '4.jpeg', 'image/jpeg', 327355, '2022-07-07 19:42:37', '2022-07-07 19:42:37'),
(212, 'public/media/H2SARXSC3MdqEtYCzugV5DTqUe8xE3WbwNNcCMiD.jpg', 'uploads/4.jpeg', 'gallery', '4.jpeg', 'image/jpeg', 327355, '2022-07-07 19:42:50', '2022-07-07 19:42:50'),
(213, 'public/media/emHNL1aZQ3oUl8fHSZ78XxzbhNKItp3XSRg6GF4s.jpg', 'uploads/5.jpeg', 'gallery', '5.jpeg', 'image/jpeg', 189641, '2022-07-07 19:42:55', '2022-07-07 19:42:55'),
(214, 'public/media/1y8ao1GpeGYhpkgWsp2g0zsak2xKx5D6P3rc6rsQ.jpg', 'uploads/6.jpeg', 'gallery', '6.jpeg', 'image/jpeg', 214903, '2022-07-07 19:42:59', '2022-07-07 19:42:59'),
(215, 'public/media/7PIyUDCK2asWNgIQASYmOP1JJfabuqIKbpzWWJzu.jpg', 'uploads/1.JPG', 'gallery', '1.JPG', 'image/jpeg', 8028160, '2022-07-07 19:51:34', '2022-07-07 19:51:34'),
(216, 'public/media/iBCoJtuwazXof8AFKm5JGVuSSv4dgxSheJJbluXD.jpg', 'uploads/2.JPG', 'gallery', '2.JPG', 'image/jpeg', 8814592, '2022-07-07 19:51:41', '2022-07-07 19:51:41'),
(217, 'public/media/M9RizPDxpyl6cRMLeYLC57apIasEaBU1cq6zeUcD.jpg', 'uploads/3.JPG', 'gallery', '3.JPG', 'image/jpeg', 8650752, '2022-07-07 19:51:46', '2022-07-07 19:51:46'),
(218, 'public/media/mZ6pXpGqfOP898ZjiEjN0nziRlkxmCBeUPQfff59.jpg', 'uploads/4.JPG', 'gallery', '4.JPG', 'image/jpeg', 9240576, '2022-07-07 19:51:51', '2022-07-07 19:51:51'),
(219, 'public/media/w8a45Y1Wvf0Wp7lBVltQBD1nZ5x4X4F9cPfOnLlM.jpg', 'uploads/5.JPG', 'gallery', '5.JPG', 'image/jpeg', 5177344, '2022-07-07 19:51:52', '2022-07-07 19:51:52'),
(220, 'public/media/IWNZ7SkszLyn1KoCkzyaNEogeUAwqsFA6WCQGnC3.jpg', 'uploads/6.JPG', 'gallery', '6.JPG', 'image/jpeg', 5177344, '2022-07-07 19:51:56', '2022-07-07 19:51:56'),
(221, 'public/media/6OZmFaQSQ58oZfrfJ6ZXUqlaJSyjsIxELAGU4Z1X.jpg', 'uploads/7.JPG', 'gallery', '7.JPG', 'image/jpeg', 4587520, '2022-07-07 19:51:58', '2022-07-07 19:51:58'),
(222, 'public/media/Fyptta1yiHzVa8Z641uNppEvR2h3SlfBuGFYTIn9.jpg', 'uploads/WIC WorldCom Finance.jpg', 'gallery', 'WIC WorldCom Finance.jpg', 'image/jpeg', 140947, '2022-07-07 20:26:44', '2022-07-07 20:26:44'),
(223, 'public/media/e08YxYVuDvQC8OmpVf5KOMScsglfmOJM6Q5VHtDL.jpg', 'uploads/UNO Overseas Placement, Inc..jpg', 'gallery', 'UNO Overseas Placement, Inc..jpg', 'image/jpeg', 145399, '2022-07-07 20:26:51', '2022-07-07 20:26:51'),
(224, 'public/media/2gRQTkhNqYXshp6rhdaPBQvmWuXpyHBXVoPgIQvz.jpg', 'uploads/Sumitomo Mitsui Banking Corporation ΓÇô Manila Branch.jpg', 'gallery', 'Sumitomo Mitsui Banking Corporation ΓÇô Manila Branch.jpg', 'image/jpeg', 139278, '2022-07-07 20:26:59', '2022-07-07 20:26:59'),
(225, 'public/media/JFqXhUyBU7HdH025gXTQzHtW3tzole2xyqonU2nH.jpg', 'uploads/Philippine National Bank.jpg', 'gallery', 'Philippine National Bank.jpg', 'image/jpeg', 136225, '2022-07-07 20:27:06', '2022-07-07 20:27:06'),
(226, 'public/media/niFm0Aa7bO7FFj320YhhxxobwJt0Ymdy8GpScTYs.jpg', 'uploads/PayMaya Philippines Inc..jpg', 'gallery', 'PayMaya Philippines Inc..jpg', 'image/jpeg', 152714, '2022-07-07 20:27:14', '2022-07-07 20:27:14'),
(227, 'public/media/PHctx0uqXr73itKwhzsTXDz27tewxV6mOzB5Ngkb.jpg', 'uploads/Palawan Pawnshop.jpg', 'gallery', 'Palawan Pawnshop.jpg', 'image/jpeg', 153999, '2022-07-07 20:27:20', '2022-07-07 20:27:20'),
(228, 'public/media/dbRPmA9Sr701DoFfT72S2h5PvqE6vNpNB2CJfiB3.jpg', 'uploads/M. Lhuillier Financial Services, Inc..jpg', 'gallery', 'M. Lhuillier Financial Services, Inc..jpg', 'image/jpeg', 145901, '2022-07-07 20:27:43', '2022-07-07 20:27:43'),
(229, 'public/media/OZP2oVmlKvBvz5Jwl6H1fEbeqVKDPftUR8Hos0To.jpg', 'uploads/LBC Express.jpg', 'gallery', 'LBC Express.jpg', 'image/jpeg', 142824, '2022-07-07 20:27:49', '2022-07-07 20:27:49'),
(230, 'public/media/90rAIs17zBrhSDU6E61N6A9FAQYfSvTG2dvBHOYz.jpg', 'uploads/Land Bank of the Philippines.jpg', 'gallery', 'Land Bank of the Philippines.jpg', 'image/jpeg', 142750, '2022-07-07 20:27:55', '2022-07-07 20:27:55'),
(231, 'public/media/mYFhxHl1MAIaDQG9qgstBslkxfn2FX0FPIu6F2CB.jpg', 'uploads/JRF with Philippine Business Partners.jpg', 'gallery', 'JRF with Philippine Business Partners.jpg', 'image/jpeg', 119523, '2022-07-07 20:28:03', '2022-07-07 20:28:03'),
(232, 'public/media/X5KsiESa2J9AJ239gKnVWh3F7Ln1OcfjfFnQeWRn.jpg', 'uploads/JRF Manila Team.jpg', 'gallery', 'JRF Manila Team.jpg', 'image/jpeg', 153717, '2022-07-07 20:28:07', '2022-07-07 20:28:07'),
(233, 'public/media/iFjEWbFCJxb6ohC07U7VlhK5EWuwdfsI67JT9lwc.jpg', 'uploads/JRF and Palawan Pawnshop Contract Signing.jpg', 'gallery', 'JRF and Palawan Pawnshop Contract Signing.jpg', 'image/jpeg', 676070, '2022-07-07 20:28:14', '2022-07-07 20:28:14'),
(234, 'public/media/Mn9JHqcaAvDyPJyxQ3X9yL0hyEDBHEgSlEHwX8K4.jpg', 'uploads/Sumitomo Mitsui Banking Corporation Manila Branch.jpg', 'gallery', 'Sumitomo Mitsui Banking Corporation Manila Branch.jpg', 'image/jpeg', 139278, '2022-07-07 20:28:33', '2022-07-07 20:28:33'),
(235, 'public/media/OntRzaeu2xJLJCpH8tFONBxSayw8wzAfQm0nXKyL.jpg', 'uploads/ABS-CBN Global Ltd..jpg', 'gallery', 'ABS-CBN Global Ltd..jpg', 'image/jpeg', 139459, '2022-07-07 20:28:39', '2022-07-07 20:28:39'),
(236, 'public/media/MaJnXe6UvuYBm4cDj04TiuMGPPqH9rQFbtjDuNP3.jpg', 'uploads/ARK Deployment Agency.jpg', 'gallery', 'ARK Deployment Agency.jpg', 'image/jpeg', 148361, '2022-07-07 20:28:44', '2022-07-07 20:28:44'),
(237, 'public/media/yTkjOufyREGzNXeqStgBCPnHNwu0EE4R8BHgT8ro.jpg', 'uploads/Bank of the Philippine Island.jpg', 'gallery', 'Bank of the Philippine Island.jpg', 'image/jpeg', 150953, '2022-07-07 20:28:51', '2022-07-07 20:28:51'),
(238, 'public/media/Ds3DNVF4kyIsLfLxJ6m2IuV7JtQj8NnNN0SUQwEE.jpg', 'uploads/Bank of the Philippine Island.jpg', 'gallery', 'Bank of the Philippine Island.jpg', 'image/jpeg', 150953, '2022-07-07 20:28:54', '2022-07-07 20:28:54'),
(239, 'public/media/rQe5uIV84KppUqFiZrr91OBIX9s3R6DjznCIizdO.jpg', 'uploads/BDO Remit.jpg', 'gallery', 'BDO Remit.jpg', 'image/jpeg', 169073, '2022-07-07 20:28:59', '2022-07-07 20:28:59'),
(240, 'public/media/lO9ct9Hsf3t6y7jCOwns0mEQdno37y9FGbHfx03w.jpg', 'uploads/Bison Management Corporation.jpg', 'gallery', 'Bison Management Corporation.jpg', 'image/jpeg', 145087, '2022-07-07 20:29:03', '2022-07-07 20:29:03'),
(241, 'public/media/SQFe7EZ7420UOVuWJkZh1oAW0y4Cn19d23IJpj7C.jpg', 'uploads/Cebuana Lhuillier.jpg', 'gallery', 'Cebuana Lhuillier.jpg', 'image/jpeg', 148761, '2022-07-07 20:29:07', '2022-07-07 20:29:07'),
(242, 'public/media/nDVDg5lmpJZZQX83wxW6zUV3iTHdCGg8tRN0ASjj.jpg', 'uploads/Development Bank of the Philippines.jpg', 'gallery', 'Development Bank of the Philippines.jpg', 'image/jpeg', 142932, '2022-07-07 20:29:11', '2022-07-07 20:29:11'),
(243, 'public/media/JgumK7CpGj3cWu7VocD7GHoOKj6idcyUFUoQMvsp.jpg', 'uploads/EEC Phils Intl Corp..jpg', 'gallery', 'EEC Phils Intl Corp..jpg', 'image/jpeg', 140601, '2022-07-07 20:29:15', '2022-07-07 20:29:15'),
(244, 'public/media/kgvVn8QDO6P4xfR6k4BsNWlRIcw0lKVfVLCba6Po.jpg', 'uploads/Hanamori Marketing.jpg', 'gallery', 'Hanamori Marketing.jpg', 'image/jpeg', 147762, '2022-07-07 20:29:21', '2022-07-07 20:29:21'),
(245, 'public/media/9bEcyUcJDcgkAUovaJ6DKiz6v08CPEADAENz1IvF.jpg', 'uploads/JRF and  EEC Phils Intl Corp Contract Signing.jpg', 'gallery', 'JRF and  EEC Phils Intl Corp Contract Signing.jpg', 'image/jpeg', 137623, '2022-07-07 20:29:27', '2022-07-07 20:29:27'),
(246, 'public/media/bfXSiJbT7r6V2WzecdmfUuzkr9V9TGFAUao2s8Ny.png', 'uploads/Snip20220708_15.png', 'review-file', 'Snip20220708_15.png', 'image/png', 123154, '2022-07-07 20:37:53', '2022-07-07 20:37:53'),
(250, 'media/EkKYnaI3QO10Z3B22MUbTEMpYiNEgfYMTK6Kro1Y.mp4', NULL, 'document', 'videoplayback.mp4', 'video/mp4', 9316422, '2022-08-09 11:10:47', '2022-08-09 11:10:47'),
(251, 'media/V4y0pYZEyOVVMDNhK4TMgcgeVOGSM6sG9M9PrxkN.jpg', 'uploads/china_banner.jpg', 'top-banner', 'china_banner.jpg', 'image/jpeg', 534213, '2022-09-02 23:42:14', '2022-09-02 23:42:14'),
(252, 'media/rznDClaPTe7dYuUykrTpT8sHCuaodzUTgUBVsguu.jpg', 'uploads/china_banner.jpg', 'top-banner', 'china_banner.jpg', 'image/jpeg', 534213, '2022-09-02 23:59:31', '2022-09-02 23:59:31'),
(253, 'media/EPzw1fW9oVdxv4k8yrYRUtL5vu5P5GTv4CTkT6gm.jpg', 'uploads/artboard-2-copy-6-4.jpg', 'review-file', 'artboard-2-copy-6-4.jpg', 'image/jpeg', 28331, '2022-09-03 22:30:05', '2022-09-03 22:30:05'),
(254, 'media/SodUNLirzFi7kyfQWMuqHCFizR8nDhAbv44aMzdT.png', 'uploads/image (4).jpg', 'review-file', 'image (4).jpg', 'image/png', 325866, '2022-09-03 22:30:23', '2022-09-03 22:30:23'),
(255, 'media/QY2SOCNQEgFEzWShcB3Z5zIchp8kGFGHKlVEsfJr.png', 'uploads/maybank.png', 'partner-logo', 'maybank.png', 'image/png', 9135, '2022-09-04 00:08:50', '2022-09-04 00:08:50'),
(256, 'media/metaw8RGrQxzT9xzle0KjvHARL8sjURtu3KeoXSE.png', 'uploads/maybank.png', 'partner-logo', 'maybank.png', 'image/png', 9135, '2022-09-04 00:09:00', '2022-09-04 00:09:00'),
(257, 'media/OiHHXhd7yNxgBijYcEW3mGHxnaqHykHnxWu2eNrD.png', 'uploads/maybank.png', 'partner-logo', 'maybank.png', 'image/png', 9135, '2022-09-04 00:09:08', '2022-09-04 00:09:08'),
(258, 'media/Mpv3ritUtv95lbJ4l9cdKdo4zuVbX8RGSG79PSth.png', 'uploads/maybank.png', 'partner-logo', 'maybank.png', 'image/png', 9135, '2022-09-04 00:09:26', '2022-09-04 00:09:26'),
(259, 'media/gzIBc5natZxb7s1qhyZ9SNlfKH7eVUDvjJhBdH8V.png', 'uploads/maybank.png', 'partner-logo', 'maybank.png', 'image/png', 9135, '2022-09-04 00:09:53', '2022-09-04 00:09:53'),
(260, 'media/nxXAPZEW7A1GiKGoZLzBJFsG1Iqafg6kHk5bBAJu.png', 'uploads/maybank.png', 'partner-logo', 'maybank.png', 'image/png', 9135, '2022-09-04 00:09:59', '2022-09-04 00:09:59'),
(261, 'media/UVedUHdUh4lBmdKLGuMbm9dqSiuczMQ0fzBNPIk2.png', 'uploads/maybank.png', 'partner-logo', 'maybank.png', 'image/png', 9135, '2022-09-04 00:10:02', '2022-09-04 00:10:02'),
(262, 'media/tukggbmSSJ7avI75F96MzEQewVO2j11ShYizoASZ.png', 'uploads/maybank.png', 'partner-logo', 'maybank.png', 'image/png', 9135, '2022-09-04 00:10:06', '2022-09-04 00:10:06'),
(263, 'media/YIlGIgcUogUswzUPmaAKj0xTmV6I6WCodjJNUnRK.png', 'uploads/maybank.png', 'partner-logo', 'maybank.png', 'image/png', 9135, '2022-09-04 00:10:09', '2022-09-04 00:10:09'),
(264, 'media/Rj26eod804D9Tr4Y6GvDZZG3BPAwwZlaGA2MWImu.png', 'uploads/maybank.png', 'partner-logo', 'maybank.png', 'image/png', 9135, '2022-09-04 00:10:18', '2022-09-04 00:10:18'),
(265, 'media/7KaPyuGrcL2bMN3pRP83qHpzESWGhIog4jvVCFbs.png', 'uploads/maybank.png', 'partner-logo', 'maybank.png', 'image/png', 9135, '2022-09-04 00:10:21', '2022-09-04 00:10:21'),
(266, 'media/9UpMthrxJSU6JjyNBQFePCNxFc1x2MU4aWmfKG4K.jpg', 'uploads/amasud.jpg', 'review-file', 'amasud.jpg', 'image/jpeg', 58329, '2022-09-04 00:37:20', '2022-09-04 00:37:20'),
(267, 'media/tCGeFmfzQeSvHm28BbQLzoP3GvqzB7YJvKS761YF.png', 'uploads/image (4).jpg', 'review-file', 'image (4).jpg', 'image/png', 325866, '2022-09-04 00:37:28', '2022-09-04 00:37:28'),
(268, 'media/Fn9YIZXXkwSjwC2ezUuIspquCTp3fufvg8U8PnTD.jpg', 'uploads/image (5).jpg', 'review-file', 'image (5).jpg', 'image/jpeg', 26212, '2022-09-04 00:37:34', '2022-09-04 00:37:34'),
(269, 'media/M0fl0iUaSN6BoHavjmjTwnP497wlhpPv393S8Pts.pdf', 'uploads/sample.pdf', 'hpopi', 'sample.pdf', 'application/pdf', 3028, '2022-09-10 22:28:27', '2022-09-10 22:28:27');

-- --------------------------------------------------------

--
-- Table structure for table `foreign_exchange_rates`
--

CREATE TABLE `foreign_exchange_rates` (
  `id` int(11) NOT NULL,
  `tts_buy` float NOT NULL,
  `tts_sell` float NOT NULL,
  `usd_buy` float NOT NULL,
  `usd_sell` float NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `foreign_exchange_rates`
--

INSERT INTO `foreign_exchange_rates` (`id`, `tts_buy`, `tts_sell`, `usd_buy`, `usd_sell`, `created_at`, `updated_at`) VALUES
(1, 137.91, 139.91, 135.91, 141.91, '2022-10-04 04:47:10', '2022-10-09 22:10:48');

-- --------------------------------------------------------

--
-- Table structure for table `galleries`
--

CREATE TABLE `galleries` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `file_id` int(11) DEFAULT NULL,
  `album_name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image_url` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image_title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `galleries`
--

INSERT INTO `galleries` (`id`, `file_id`, `album_name`, `image_url`, `image_title`, `created_at`, `updated_at`) VALUES
(6, 166, '2nd JRF Prabhu Gold Cup', 'uploads/img02.jpg', NULL, '2022-07-07 19:25:33', '2022-07-07 19:25:33'),
(7, 167, '2nd JRF Prabhu Gold Cup', 'uploads/img03.jpg', NULL, '2022-07-07 19:25:39', '2022-07-07 19:25:39'),
(8, 168, '2nd JRF Prabhu Gold Cup', 'uploads/img04.jpg', NULL, '2022-07-07 19:25:46', '2022-07-07 19:25:46'),
(9, 169, '2nd JRF Prabhu Gold Cup', 'uploads/img07.jpg', NULL, '2022-07-07 19:25:51', '2022-07-07 19:25:51'),
(10, 170, '2nd JRF Prabhu Gold Cup', 'uploads/img11.jpg', NULL, '2022-07-07 19:25:57', '2022-07-07 19:25:57'),
(11, 171, '2nd JRF Prabhu Gold Cup', 'uploads/img13.jpg', NULL, '2022-07-07 19:26:21', '2022-07-07 19:26:21'),
(12, 172, '2nd JRF Prabhu Gold Cup', 'uploads/img14.jpg', NULL, '2022-07-07 19:26:30', '2022-07-07 19:26:30'),
(14, 174, '2nd JRF Prabhu Gold Cup', 'uploads/img15.jpg', NULL, '2022-07-07 19:26:46', '2022-07-07 19:26:46'),
(15, 175, '2nd JRF Prabhu Gold Cup', 'uploads/img16.jpg', NULL, '2022-07-07 19:26:51', '2022-07-07 19:26:51'),
(16, 176, '2nd JRF Prabhu Gold Cup', 'uploads/img17.jpg', NULL, '2022-07-07 19:27:24', '2022-07-07 19:27:24'),
(17, 177, '2nd JRF Prabhu Gold Cup', 'uploads/img18.jpg', NULL, '2022-07-07 19:27:29', '2022-07-07 19:27:29'),
(18, 178, 'Bangla Festival 2022', 'uploads/1.png', NULL, '2022-07-07 19:29:33', '2022-07-07 19:29:33'),
(19, 179, 'Bangla Festival 2022', 'uploads/2.png', NULL, '2022-07-07 19:29:37', '2022-07-07 19:29:37'),
(20, 180, 'Bangla Festival 2022', 'uploads/3.png', NULL, '2022-07-07 19:29:44', '2022-07-07 19:29:44'),
(21, 181, 'JRF Gold Cup 2022', 'uploads/1.png', NULL, '2022-07-07 19:32:00', '2022-07-07 19:32:00'),
(22, 182, 'JRF Gold Cup 2022', 'uploads/2.png', NULL, '2022-07-07 19:32:06', '2022-07-07 19:32:06'),
(23, 183, 'JRF Gold Cup 2022', 'uploads/3.png', NULL, '2022-07-07 19:32:09', '2022-07-07 19:32:09'),
(24, 184, 'JRF Gold Cup 2022', 'uploads/4.png', NULL, '2022-07-07 19:32:13', '2022-07-07 19:32:13'),
(25, 185, 'JRF Gold Cup 2022', 'uploads/5.png', NULL, '2022-07-07 19:32:18', '2022-07-07 19:32:18'),
(26, 186, 'JRF Gold Cup 2022', 'uploads/7.png', NULL, '2022-07-07 19:34:38', '2022-07-07 19:34:38'),
(27, 187, 'JRF Gold Cup 2022', 'uploads/8.png', NULL, '2022-07-07 19:34:40', '2022-07-07 19:34:40'),
(28, 188, 'JRF Gold Cup 2022', 'uploads/9.png', NULL, '2022-07-07 19:34:45', '2022-07-07 19:34:45'),
(29, 189, 'JRF Gold Cup 2022', 'uploads/15.jpg', NULL, '2022-07-07 19:35:27', '2022-07-07 19:35:27'),
(30, 190, 'JRF Gold Cup 2022', 'uploads/16.jpg', NULL, '2022-07-07 19:35:31', '2022-07-07 19:35:31'),
(31, 191, 'JRF Gold Cup 2022', 'uploads/18.jpg', NULL, '2022-07-07 19:35:39', '2022-07-07 19:35:39'),
(32, 192, 'JRF Gold Cup 2022', 'uploads/17.png', NULL, '2022-07-07 19:35:41', '2022-07-07 19:35:41'),
(33, 193, 'JRF Gold Cup 2022', 'uploads/19.jpg', NULL, '2022-07-07 19:35:55', '2022-07-07 19:35:55'),
(34, 194, 'JRF Gold Cup 2022', 'uploads/20.jpg', NULL, '2022-07-07 19:36:00', '2022-07-07 19:36:00'),
(35, 195, 'JRF Gold Cup 2022', 'uploads/22.jpg', NULL, '2022-07-07 19:36:06', '2022-07-07 19:36:06'),
(36, 196, 'JRF Gold Cup 2022', 'uploads/21.jpg', NULL, '2022-07-07 19:36:10', '2022-07-07 19:36:10'),
(37, 197, 'JRF Gold Cup 2022', 'uploads/23.jpg', NULL, '2022-07-07 19:36:21', '2022-07-07 19:36:21'),
(38, 198, 'JRF Gold Cup 2022', 'uploads/24.jpg', NULL, '2022-07-07 19:36:26', '2022-07-07 19:36:26'),
(39, 199, 'JRF Gold Cup 2022', 'uploads/26.jpg', NULL, '2022-07-07 19:37:00', '2022-07-07 19:37:00'),
(40, 200, 'JRF Gold Cup 2022', 'uploads/27.jpg', NULL, '2022-07-07 19:37:04', '2022-07-07 19:37:04'),
(41, 201, 'JRF Gold Cup 2022', 'uploads/29.jpg', NULL, '2022-07-07 19:37:08', '2022-07-07 19:37:08'),
(42, 202, 'JRF Gold Cup 2022', 'uploads/31.jpg', NULL, '2022-07-07 19:37:12', '2022-07-07 19:37:12'),
(43, 203, 'JRF Gold Cup 2022', 'uploads/29.jpg', NULL, '2022-07-07 19:37:33', '2022-07-07 19:37:33'),
(44, 204, 'JRF Gold Cup 2022', 'uploads/31.jpg', NULL, '2022-07-07 19:37:37', '2022-07-07 19:37:37'),
(45, 205, 'JRF Gold Cup 2022', 'uploads/33.jpg', NULL, '2022-07-07 19:37:41', '2022-07-07 19:37:41'),
(46, 206, 'JRF Gold Cup 2022', 'uploads/34.jpg', NULL, '2022-07-07 19:37:50', '2022-07-07 19:37:50'),
(47, 207, 'JRF Gold Cup 2022', 'uploads/36.jpg', NULL, '2022-07-07 19:37:56', '2022-07-07 19:37:56'),
(48, 208, 'Pakistan Japan Festival 2017', 'uploads/1.jpeg', NULL, '2022-07-07 19:42:21', '2022-07-07 19:42:21'),
(49, 209, 'Pakistan Japan Festival 2017', 'uploads/2.jpeg', NULL, '2022-07-07 19:42:26', '2022-07-07 19:42:26'),
(50, 210, 'Pakistan Japan Festival 2017', 'uploads/3.jpeg', NULL, '2022-07-07 19:42:32', '2022-07-07 19:42:32'),
(51, 211, 'Pakistan Japan Festival 2017', 'uploads/4.jpeg', NULL, '2022-07-07 19:42:37', '2022-07-07 19:42:37'),
(53, 213, 'Pakistan Japan Festival 2017', 'uploads/5.jpeg', NULL, '2022-07-07 19:42:55', '2022-07-07 19:42:55'),
(54, 214, 'Pakistan Japan Festival 2017', 'uploads/6.jpeg', NULL, '2022-07-07 19:42:59', '2022-07-07 19:42:59'),
(55, 215, 'Philippines Festival 2017', 'uploads/1.JPG', NULL, '2022-07-07 19:51:34', '2022-07-07 19:51:34'),
(56, 216, 'Philippines Festival 2017', 'uploads/2.JPG', NULL, '2022-07-07 19:51:41', '2022-07-07 19:51:41'),
(57, 217, 'Philippines Festival 2017', 'uploads/3.JPG', NULL, '2022-07-07 19:51:46', '2022-07-07 19:51:46'),
(58, 218, 'Philippines Festival 2017', 'uploads/4.JPG', NULL, '2022-07-07 19:51:52', '2022-07-07 19:51:52'),
(59, 219, 'Philippines Festival 2017', 'uploads/5.JPG', NULL, '2022-07-07 19:51:52', '2022-07-07 19:51:52'),
(60, 220, 'Philippines Festival 2017', 'uploads/6.JPG', NULL, '2022-07-07 19:51:56', '2022-07-07 19:51:56'),
(61, 221, 'Philippines Festival 2017', 'uploads/7.JPG', NULL, '2022-07-07 19:51:58', '2022-07-07 19:51:58'),
(62, 222, 'JRF Manila Office Launching', 'uploads/WIC WorldCom Finance.jpg', NULL, '2022-07-07 20:26:44', '2022-07-07 20:26:44'),
(63, 223, 'JRF Manila Office Launching', 'uploads/UNO Overseas Placement, Inc..jpg', NULL, '2022-07-07 20:26:51', '2022-07-07 20:26:51'),
(64, 225, 'JRF Manila Office Launching', 'uploads/Philippine National Bank.jpg', NULL, '2022-07-07 20:27:06', '2022-07-07 20:27:06'),
(65, 226, 'JRF Manila Office Launching', 'uploads/PayMaya Philippines Inc..jpg', NULL, '2022-07-07 20:27:14', '2022-07-07 20:27:14'),
(66, 227, 'JRF Manila Office Launching', 'uploads/Palawan Pawnshop.jpg', NULL, '2022-07-07 20:27:20', '2022-07-07 20:27:20'),
(67, 228, 'JRF Manila Office Launching', 'uploads/M. Lhuillier Financial Services, Inc..jpg', NULL, '2022-07-07 20:27:43', '2022-07-07 20:27:43'),
(68, 229, 'JRF Manila Office Launching', 'uploads/LBC Express.jpg', NULL, '2022-07-07 20:27:49', '2022-07-07 20:27:49'),
(69, 230, 'JRF Manila Office Launching', 'uploads/Land Bank of the Philippines.jpg', NULL, '2022-07-07 20:27:55', '2022-07-07 20:27:55'),
(70, 231, 'JRF Manila Office Launching', 'uploads/JRF with Philippine Business Partners.jpg', NULL, '2022-07-07 20:28:03', '2022-07-07 20:28:03'),
(71, 232, 'JRF Manila Office Launching', 'uploads/JRF Manila Team.jpg', NULL, '2022-07-07 20:28:07', '2022-07-07 20:28:07'),
(72, 235, 'JRF Manila Office Launching', 'uploads/ABS-CBN Global Ltd..jpg', NULL, '2022-07-07 20:28:39', '2022-07-07 20:28:39'),
(73, 236, 'JRF Manila Office Launching', 'uploads/ARK Deployment Agency.jpg', NULL, '2022-07-07 20:28:44', '2022-07-07 20:28:44'),
(74, 237, 'JRF Manila Office Launching', 'uploads/Bank of the Philippine Island.jpg', NULL, '2022-07-07 20:28:51', '2022-07-07 20:28:51'),
(76, 239, 'JRF Manila Office Launching', 'uploads/BDO Remit.jpg', NULL, '2022-07-07 20:28:59', '2022-07-07 20:28:59'),
(77, 240, 'JRF Manila Office Launching', 'uploads/Bison Management Corporation.jpg', NULL, '2022-07-07 20:29:03', '2022-07-07 20:29:03'),
(78, 241, 'JRF Manila Office Launching', 'uploads/Cebuana Lhuillier.jpg', NULL, '2022-07-07 20:29:07', '2022-07-07 20:29:07'),
(79, 242, 'JRF Manila Office Launching', 'uploads/Development Bank of the Philippines.jpg', NULL, '2022-07-07 20:29:11', '2022-07-07 20:29:11'),
(80, 243, 'JRF Manila Office Launching', 'uploads/EEC Phils Intl Corp..jpg', NULL, '2022-07-07 20:29:15', '2022-07-07 20:29:15'),
(81, 244, 'JRF Manila Office Launching', 'uploads/Hanamori Marketing.jpg', NULL, '2022-07-07 20:29:21', '2022-07-07 20:29:21');

-- --------------------------------------------------------

--
-- Table structure for table `how_to_send_registers`
--

CREATE TABLE `how_to_send_registers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `lang` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `subcategory` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `section` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` longtext COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `how_to_send_registers`
--

INSERT INTO `how_to_send_registers` (`id`, `lang`, `category`, `subcategory`, `section`, `content`, `created_at`, `updated_at`) VALUES
(149, 'en', 'howToRegister', 'app', 'step01', '<h3><strong>Download App</strong></h3><p><br></p><p><span style=\"color: rgb(0, 0, 0);\">Download free app on Appstore and Google Play. Use your email for registration</span></p><p><br></p><iframe class=\"ql-video\" frameborder=\"0\" allowfullscreen=\"true\" src=\"https://www.youtube.com/embed/9wDeCUfFsU8\"></iframe><p><span style=\"color: rgb(0, 0, 0);\">﻿﻿</span></p>', '2022-08-20 09:15:56', '2022-08-20 09:15:56'),
(151, 'en', 'howToRegister', 'app', 'step02', '<h3><strong style=\"color: rgb(33, 37, 41);\">Fill up information</strong></h3><p><br></p><p><span style=\"color: rgb(0, 0, 0);\">Just provide your basic information and take 4 pictures of KYC.</span></p>', '2022-08-20 09:21:06', '2022-08-20 09:21:06'),
(152, 'en', 'howToRegister', 'app', 'step03', '<p><strong style=\"color: rgb(33, 37, 41);\">Account validation</strong></p><p><br></p><p><span style=\"color: rgb(0, 0, 0);\"><span class=\"ql-cursor\">﻿</span>Contact JRF\'s support team for confirmation of your account</span></p>', '2022-08-20 09:21:06', '2022-08-20 09:21:06'),
(167, 'en', 'howToRegister', 'form', 'step01', '<h3><strong style=\"color: rgb(33, 37, 41);\">Download registration form</strong></h3><p><br></p><p>Download and fill in the form as guiding</p><p><br></p><p><strong style=\"color: rgb(161, 0, 0);\">-</strong><a href=\"https://www.jpremit.com/individual_registration_form.pdf\" rel=\"noopener noreferrer\" target=\"_blank\" style=\"color: rgb(161, 0, 0);\"><strong>  Individual Registration Form</strong></a></p><p><strong style=\"color: rgb(161, 0, 0);\">-</strong><strong>  </strong><a href=\"https://www.jpremit.com/corporate_registration_form.pdf\" rel=\"noopener noreferrer\" target=\"_blank\" style=\"color: rgb(161, 0, 0);\"><strong>Corporate Registration Form</strong></a></p>', '2022-08-20 04:13:44', '2022-08-28 10:21:10'),
(169, 'ja', 'howToRegister', 'form', 'step01', '<h3><strong style=\"color: rgb(33, 37, 41);\">Download registration form</strong></h3><p><br></p><p>Download and fill in the form as guiding</p>', '2022-08-20 04:14:12', '2022-08-20 04:16:13'),
(170, 'ja', 'howToRegister', 'form', 'step02', '<h3><strong style=\"color: rgb(33, 37, 41);\">Contact us</strong></h3><p><br></p><p><span style=\"color: rgb(0, 0, 0);\">Please contact with&nbsp;</span><a href=\"https://v2.jrfremit.com/contactus\" rel=\"noopener noreferrer\" target=\"_blank\" style=\"color: rgb(0, 123, 255); background-color: rgb(255, 255, 255);\">JRF Customer Service Team</a><span style=\"color: rgb(0, 0, 0);\">&nbsp;for supporting</span></p>', '2022-08-20 04:14:12', '2022-08-20 04:16:13'),
(171, 'ja', 'howToRegister', 'form', 'step03', '<h3><strong style=\"color: rgb(33, 37, 41);\">Submit your registration</strong></h3><p><br></p><p><span style=\"color: rgb(0, 0, 0);\">Please send us your registration form via email or post to our office</span></p>', '2022-08-20 04:16:13', '2022-08-20 04:16:13'),
(172, 'ja', 'howToRegister', 'form', 'step04', '<h3><strong style=\"color: rgb(33, 37, 41);\">Account validation</strong></h3><p><br></p><p><span style=\"color: rgb(0, 0, 0);\">Our team will contact you shortly after receiving your application form</span></p>', '2022-08-20 04:16:13', '2022-08-20 04:16:13'),
(173, 'en', 'howToRegister', 'form', 'step02', '<h3><strong style=\"color: rgb(33, 37, 41);\">Contact us</strong></h3><p><br></p><p><span style=\"color: rgb(0, 0, 0);\">Please contact with&nbsp;</span><a href=\"https://v2.jrfremit.com/contactus\" rel=\"noopener noreferrer\" target=\"_blank\" style=\"color: rgb(0, 123, 255); background-color: rgb(255, 255, 255);\">JRF Customer Service Team</a><span style=\"color: rgb(0, 0, 0);\">&nbsp;for supporting</span></p>', '2022-08-20 04:16:46', '2022-08-20 04:16:46'),
(174, 'en', 'howToRegister', 'form', 'step03', '<h3><strong style=\"color: rgb(33, 37, 41);\">Submit your registration</strong></h3><p><br></p><p><span style=\"color: rgb(0, 0, 0);\">Please send us your registration form via email or post to our office</span></p>', '2022-08-20 04:16:46', '2022-08-20 04:16:46'),
(175, 'en', 'howToRegister', 'form', 'step04', '<h3><strong style=\"color: rgb(33, 37, 41);\">Account validation</strong></h3><p><br></p><p><span style=\"color: rgb(0, 0, 0);\">Our team will contact you shortly after receiving your application form</span></p>', '2022-08-20 04:16:46', '2022-08-20 04:16:46'),
(176, 'en', 'howToRegister', 'website', 'step01', '<h3><strong style=\"color: rgb(33, 37, 41);\">Sign up with your email</strong></h3><p><br></p><p><span style=\"color: rgb(0, 0, 0);\">Just click here and fill in needed information</span></p><p><br></p><iframe class=\"ql-video\" frameborder=\"0\" allowfullscreen=\"true\" src=\"https://www.youtube.com/embed/D0hOckcZMPc\"></iframe><p><span style=\"color: rgb(0, 0, 0);\"><span class=\"ql-cursor\">﻿</span></span></p>', '2022-08-20 04:18:00', '2022-08-20 04:18:00'),
(177, 'en', 'howToRegister', 'website', 'step02', '<h3><strong style=\"color: rgb(33, 37, 41);\">Contact us</strong></h3><p><br></p><p><span style=\"color: rgb(0, 0, 0);\">After you finish your&nbsp;registration, please&nbsp;</span><a href=\"https://v2.jrfremit.com/contactus\" rel=\"noopener noreferrer\" target=\"_blank\" style=\"color: rgb(0, 123, 255); background-color: rgb(255, 255, 255);\">contact us</a><span style=\"color: rgb(0, 0, 0);\">. The other things, let JRF help you</span></p>', '2022-08-20 04:18:00', '2022-08-20 04:18:00'),
(178, 'en', 'howToRegister', 'atBranch', 'step01', '<h3><strong style=\"color: rgb(33, 37, 41);\">Branch</strong></h3><p><br></p><p><span style=\"color: rgb(0, 0, 0);\">Find yourself a nearest JRF\'s office for seconds at&nbsp;</span><a href=\"https://v2.jrfremit.com/contactus\" rel=\"noopener noreferrer\" target=\"_blank\" style=\"color: rgb(0, 123, 255); background-color: rgb(255, 255, 255);\">here</a></p>', '2022-08-20 04:19:47', '2022-08-20 04:19:47'),
(179, 'en', 'howToRegister', 'atBranch', 'step02', '<h3><strong style=\"color: rgb(33, 37, 41);\">Information</strong></h3><p><br></p><p><span style=\"color: rgb(0, 0, 0);\">Grab needed information as below</span></p><p><br></p><p><strong>* If you are Japanese</strong></p><p><span style=\"color: rgb(0, 0, 0);\">The only things you need to is your Driving license or Your Mynumber. If you don’t? Find more&nbsp;here</span></p><p><strong style=\"color: rgb(0, 0, 0);\"><span class=\"ql-cursor\">﻿</span></strong></p><p><strong>* If you are non-Japanese</strong></p><p><span style=\"color: rgb(0, 0, 0);\">01 – Foreigner ID card (still valid)</span></p><p><span style=\"color: rgb(0, 0, 0);\">02 – Your Mynumber</span></p><p><span style=\"color: rgb(0, 0, 0);\">03 – Your beneficiaries information (Full name, Address, Phone number, Bank Account and Your relationship with receivers)</span></p><p><span style=\"color: rgb(0, 0, 0);\">*In case of your receivers haven\'t own a bank account yet, they can receive cash in nearest bank.&nbsp;Click here&nbsp;to find out how it works!</span></p><p><br></p>', '2022-08-20 04:19:47', '2022-08-20 04:19:47'),
(180, 'en', 'howToRegister', 'atBranch', 'step03', '<h3><strong style=\"color: rgb(33, 37, 41);\">Guidance</strong></h3><p><br></p><p><span style=\"color: rgb(0, 0, 0);\">Choose your favorite means of remittance and follow our guide</span></p>', '2022-08-20 04:21:17', '2022-08-20 04:21:17'),
(181, 'en', 'howToSendMoney', 'jrfWallet', 'step01', '<p><span style=\"color: rgb(54, 54, 54);\">How to send money with JRF Wallet</span></p><p><br></p><p><span style=\"color: rgb(33, 37, 41);\"><span class=\"ql-cursor\">﻿</span>Top-up your Wallet with JRF ECO card or bank transfer directly to JRF account​</span></p><p><span style=\"color: rgb(105, 105, 105);\">*Note:&nbsp;</span><span style=\"color: rgb(33, 37, 41);\">You now can top-up 200man per deposit</span></p>', '2022-08-20 04:29:28', '2022-08-20 04:29:28'),
(182, 'en', 'howToSendMoney', 'jrfWallet', 'step02', '<p><span style=\"color: rgb(33, 37, 41);\">Log in to double-check your wallet balance</span></p><p><br></p><iframe class=\"ql-video\" frameborder=\"0\" allowfullscreen=\"true\" src=\"https://www.youtube.com/embed/_5HPErvuYEA\"></iframe><p><span style=\"color: rgb(33, 37, 41);\"><span class=\"ql-cursor\">﻿</span></span></p>', '2022-08-20 04:29:28', '2022-08-20 04:29:28'),
(183, 'en', 'howToSendMoney', 'jrfWallet', 'step03', '<p><span style=\"color: rgb(33, 37, 41);\">Send money anytime, anywhere by using JRF Wallet App</span></p>', '2022-08-20 04:29:28', '2022-08-20 04:29:28'),
(184, 'en', 'howToSendMoney', 'jrfWallet', 'step04', '<p><span style=\"color: rgb(33, 37, 41);\">Recheck your history. If there\'s something wrong,&nbsp;</span><a href=\"https://v2.jrfremit.com/contactus\" rel=\"noopener noreferrer\" target=\"_blank\" style=\"color: rgb(0, 123, 255); background-color: rgb(255, 255, 255);\">contact us</a></p><p><br></p><iframe class=\"ql-video\" frameborder=\"0\" allowfullscreen=\"true\" src=\"https://www.youtube.com/embed/AkMhGPXkWo0\"></iframe><p><br></p>', '2022-08-20 04:29:28', '2022-08-20 04:29:36'),
(185, 'en', 'howToSendMoney', 'blackCard', 'step01', '<p><strong style=\"color: rgb(33, 37, 41);\">Don\'t forget to take the right Black card because each card will corresponding with only one beneficiary</strong></p>', '2022-08-20 04:31:11', '2022-09-18 00:54:12'),
(186, 'en', 'howToSendMoney', 'blackCard', 'step02', '<p>Top-up Black card following guiding.</p><p>Note:&nbsp;Black card allows 100man per deposit</p>', '2022-08-20 04:31:11', '2022-08-20 04:32:52'),
(187, 'en', 'howToSendMoney', 'blackCard', 'step03', '<p>Check your email for transaction detail is the final step. Thank you</p><p><br></p><iframe class=\"ql-video\" frameborder=\"0\" allowfullscreen=\"true\" src=\"https://www.youtube.com/embed/iezTKqwBM1Q\"></iframe><p>﻿﻿﻿﻿</p>', '2022-08-20 04:31:11', '2022-09-18 00:54:12'),
(188, 'en', 'howToSendMoney', 'bankTransfer', 'step01', '<p>Transfer money to JRF\'s Yucho Account following guiding video</p><p><br></p><p><strong>Note:</strong></p><p>- JRF Yucho\'s bank account 001004-0651984</p><p>ジャパンレミットファイナンス</p><p>- Use YOUR bank account</p><p>- JRF\'s bank account list</p><p><br></p><p><img src=\"https://v2.jrfremit.com/images/bank/yucho@1X.png\" style=\"background-color: transparent;\"></p><p><strong>Japan Remit Finance</strong></p><p><strong>A/C No.</strong>&nbsp;0651984</p><p><strong>Branch:</strong>&nbsp;001004</p><p><strong>A/C Type:</strong>&nbsp;Toza</p><p><br></p><p><img src=\"https://v2.jrfremit.com/images/bank/Mizuho@1X.png\"></p><p><strong>Japan Remit Finance</strong></p><p><strong>A/C No.</strong>&nbsp;1363930</p><p><strong>Branch:</strong>&nbsp;Hamamatsucho</p><p>(浜松町支店)</p><p><strong>A/C Type:</strong>&nbsp;Futsu</p><p><br></p><p><img src=\"https://v2.jrfremit.com/images/bank/mufg@1X.png\"></p><p><strong>Japan Remit Finance</strong></p><p><strong>A/C No.</strong>&nbsp;4233460</p><p><strong>Branch:</strong>&nbsp;Shinbashi</p><p>(新橋支店)</p><p><strong>A/C Type:</strong>&nbsp;Futsu</p><p><br></p><p><img src=\"https://v2.jrfremit.com/images/bank/smbc@1X.png\"></p><p><strong>Japan Remit Finance</strong></p><p><strong>A/C No.</strong>&nbsp;7787020</p><p><strong>Branch:</strong>&nbsp;Hamamatsuc<span style=\"font-weight: 700; background-color: transparent;\">ho</span></p><p>(浜松町支店)</p><p><strong>A/C Type:</strong>&nbsp;Futsu</p><p><br></p>', '2022-08-20 04:36:01', '2022-08-20 04:36:01'),
(189, 'en', 'howToSendMoney', 'bankTransfer', 'step02', '<p><span style=\"color: rgb(33, 37, 41);\">Send your Receipt to JRF.&nbsp;</span><a href=\"https://v2.jrfremit.com/contactus\" rel=\"noopener noreferrer\" target=\"_blank\" style=\"color: rgb(0, 123, 255); background-color: rgb(255, 255, 255);\"><strong>Click here</strong></a><span style=\"color: rgb(33, 37, 41);\">&nbsp;to contact with us</span></p>', '2022-08-20 04:36:01', '2022-08-20 04:36:01'),
(190, 'en', 'howToSendMoney', 'bankTransfer', 'step03', '<p><span style=\"color: rgb(33, 37, 41);\">Inform our team your transaction detail (amount,</span></p><p><span style=\"color: rgb(33, 37, 41);\">beneficiary name, etc.) and let our team help you to finish</span></p><p><span style=\"color: rgb(33, 37, 41);\">the transaction send</span></p><p><br></p><iframe class=\"ql-video\" frameborder=\"0\" allowfullscreen=\"true\" src=\"https://www.youtube.com/embed/CdVIReFckpg\"></iframe><p><span style=\"color: rgb(33, 37, 41);\"><span class=\"ql-cursor\">﻿</span></span></p>', '2022-08-20 04:36:01', '2022-08-20 04:36:01'),
(191, 'en', 'howToSendMoney', 'atBranch', 'step01', '<h3>You are JRF\'s members</h3><p><strong style=\"color: rgb(161, 0, 0);\">Step 1:</strong> 	<span style=\"background-color: transparent;\">Find the nearest JRF\'s office at&nbsp;</span><a href=\"https://v2.jrfremit.com/contactus\" rel=\"noopener noreferrer\" target=\"_blank\" style=\"color: rgb(0, 123, 255);\">here</a></p><p><br></p><p><strong style=\"color: rgb(161, 0, 0);\">Step 2:</strong> 	<span style=\"background-color: transparent;\">Your name and your date of birth, please.</span></p><p><br></p><p><strong style=\"color: rgb(161, 0, 0);\">Step 3:</strong><span style=\"color: rgb(161, 0, 0);\"> </span>	<span style=\"background-color: transparent;\">Inform us your transaction detail (amount, beneficiary name, etc.) and let our team help you to finish the transaction send</span></p><p><br></p><p><strong style=\"color: rgb(161, 0, 0);\">Step 4:</strong> 	<span style=\"background-color: transparent;\">Recheck the receipt, if there\'s something wrong, just let us know</span></p><p><br></p><p><br></p><h3>You have not become JRF\'s member yet</h3><p><strong style=\"color: rgb(161, 0, 0);\">Step 1:</strong> 	<span style=\"background-color: transparent;\">Registering your JRF account at JRF\'s branches.&nbsp;</span><strong style=\"background-color: transparent;\">Click here</strong><span style=\"background-color: transparent;\">&nbsp;to find out how to register</span></p><p><br></p><p><strong style=\"color: rgb(161, 0, 0);\">Step 2:</strong> 	<span style=\"background-color: transparent;\">Provide us with your transaction detail (amount, beneficiary name, etc.)</span></p><p><br></p><p><strong style=\"color: rgb(161, 0, 0);\">Step 3:</strong> 	<span style=\"background-color: transparent;\">Recheck the receipt</span></p><p><br></p><p><br></p><p><br></p><p><br></p><p><br></p><p><br></p><p><br></p><p><br></p><p><br></p>', '2022-08-20 04:39:33', '2022-08-20 04:52:08'),
(192, 'vi', 'howToRegister', 'form', 'step01', '<h3><strong>Tải xuống biểu mẫu đăng ký</strong></h3><p><br></p><p>Tải xuống và điền vào biểu mẫu theo hướng dẫn</p><p><br></p><p><strong style=\"color: rgb(161, 0, 0);\">-</strong><a href=\"https://www.jpremit.com/individual_registration_form.pdf\" rel=\"noopener noreferrer\" target=\"_blank\" style=\"color: rgb(161, 0, 0);\"><strong>  </strong>Mẫu đăng ký gửi tiền (Cá nhân)</a></p><p><strong style=\"color: rgb(161, 0, 0);\">-  </strong><a href=\"https://www.jpremit.com/corporate_registration_form.pdf\" rel=\"noopener noreferrer\" target=\"_blank\" style=\"color: rgb(161, 0, 0);\">Mẫu đăng ký gửi tiền (Doanh nghiệp)&nbsp;</a></p>', '2022-08-28 10:26:06', '2022-08-28 10:26:06'),
(193, 'ja', 'howToSendMoney', 'blackCard', 'step01', '<p><strong style=\"color: rgb(33, 37, 41);\">Don\'t forget to take the right Black card because each card will corresponding with only one beneficiary</strong></p>', '2022-09-18 00:54:16', '2022-09-18 00:54:16'),
(194, 'ja', 'howToSendMoney', 'blackCard', 'step02', '<p>Top-up Black card following guiding.</p><p>Note:&nbsp;Black card allows 100man per deposit</p>', '2022-09-18 00:54:17', '2022-09-18 00:54:17'),
(195, 'ja', 'howToSendMoney', 'blackCard', 'step03', '<p>Check your email for transaction detail is the final step. Thank you</p><p><br></p><iframe class=\"ql-video\" frameborder=\"0\" allowfullscreen=\"true\" src=\"https://www.youtube.com/embed/iezTKqwBM1Q\"></iframe><p>﻿﻿﻿﻿</p>', '2022-09-18 00:54:17', '2022-09-18 00:54:17');

-- --------------------------------------------------------

--
-- Table structure for table `language_lines`
--

CREATE TABLE `language_lines` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `group` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `text` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_resets_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(6, '2016_05_13_060834_create_settings_table', 2),
(7, '2018_05_22_084901_create_todos_table', 2),
(8, '2019_06_19_104931_create_files_table', 3),
(9, '2019_06_19_115702_add_file_id_to_users_table', 3),
(11, '2022_02_28_055000_create_red_wallet_cards_table', 4),
(12, '2022_02_28_141014_create_black_cards_table', 5),
(13, '2021_11_08_150038_create_language_lines_table', 6),
(15, '2022_05_01_210729_create_branch_addresses_table', 7),
(16, '2022_05_30_045623_create_service_rates_table', 8);

-- --------------------------------------------------------

--
-- Table structure for table `office_addresses`
--

CREATE TABLE `office_addresses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `office_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone_mobile` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fax` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `coordination` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `office_addresses`
--

INSERT INTO `office_addresses` (`id`, `office_name`, `address`, `phone_mobile`, `email`, `fax`, `coordination`, `created_at`, `updated_at`) VALUES
(3, 'Head Office', 'Modulo Hamamatsucho BLDG 3F, 1-2-15, Hamamatsucho, Minato-ku, Tokyo, 105-0013, Japan', '03-5733-4337', NULL, '03-5733-4338', 'https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3241.7047615009806!2d139.7560838!3d35.659645!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x60188b18aef07c7f%3A0x1fe76534c4de9f34!2sJRF%20Head%20Office!5e0!3m2!1sen!2sbd!4v1656664102215!5m2!1sen!2sbd', '2022-06-29 20:43:54', '2022-07-01 12:28:57'),
(4, 'Corporate Office', 'Suzuki BLDG1F, 1-2-11, Hamamatsu-cho, Minato-ku, Tokyo, Japan', '03-5860-1588', 'info@jpremit.com', '03-5860-1589', 'https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3241.7056449051674!2d139.75446231509892!3d35.659623238764475!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x60188be6e0bdcf11%3A0x38493dd22158bf7c!2sJRF%20Corporate%20Office!5e0!3m2!1sen!2sjp!4v1656820520127!5m2!1sen!2sjp', '2022-06-29 20:54:51', '2022-07-03 07:56:31'),
(5, 'Okubo Office', '3F Oikawa Bldg., 2-4-5, Hyakunincho, Shinjuku-ku, Tokyo 169-0073', '03-5937-4418', 'info@jpremit.com', '03-5937-4419', 'https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d369.2231513585122!2d139.69954735145444!3d35.70194973553041!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x60188d2f150f3437%3A0xb8befbec36aa8c9f!2z44CSMTY5LTAwNzMgVG9reW8sIFNoaW5qdWt1IENpdHksIEh5YWt1bmluY2jFjSwgMi1jaMWNbWXiiJI04oiSNSDlj4rlt53jg5Pjg6s!5e0!3m2!1sen!2sjp!4v1656821072190!5m2!1sen!2sjp', '2022-07-03 08:02:33', '2022-07-03 08:04:50'),
(6, 'Roppongi Office', '3-14-12 501 Roppongi Sanchome Bldg. 501, 3-14-12, Roppongi, Minato-ku, Tokyo, Japan', '03-6434-9947', 'info@jpremit.com', '03-6434-9949', 'https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d405.1993116046888!2d139.73376191992133!3d35.662361199999985!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x0%3A0x1d5af1231c31a4bd!2zMzXCsDM5JzQ0LjUiTiAxMznCsDQ0JzAyLjUiRQ!5e0!3m2!1sen!2sjp!4v1656821426118!5m2!1sen!2sjp', '2022-07-03 08:11:01', '2022-07-03 08:15:31'),
(7, 'Ikebukuro Office', '1-1-3 6F-B Toyo BLDG 6F-B, Ikebukuro, Toshima-ku, Tokyo, Japan', '03-5962-0835', 'info@jpremit.com', '03-5962-0836', 'https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d369.2231513585122!2d139.69954735145444!3d35.70194973553041!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x60188d2f150f3437%3A0xb8befbec36aa8c9f!2z44CSMTY5LTAwNzMgVG9reW8sIFNoaW5qdWt1IENpdHksIEh5YWt1bmluY2jFjSwgMi1jaMWNbWXiiJI04oiSNSDlj4rlt53jg5Pjg6s!5e0!3m2!1sen!2sjp!4v1656821072190!5m2!1sen!2sjp', '2022-07-03 08:16:32', '2022-07-03 08:16:32'),
(8, 'Hakata Office', 'Sanko BLDG 1F 101,4-5-8,Hakataekimae, Hakata-ku, Fukuoka-shi, Fukuoka-ken, Japan', '092-292-7960', 'info@jpremit.com', '092-292-7965', 'https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3323.767536413128!2d130.41432281520272!3d33.585384480735485!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x0%3A0x201464773ea1e892!2zMzPCsDM1JzA3LjQiTiAxMzDCsDI0JzU5LjQiRQ!5e0!3m2!1sen!2sjp!4v1656821873912!5m2!1sen!2sjp', '2022-07-03 08:18:13', '2022-07-03 08:18:13'),
(9, 'Toyota Office', '7-2-7 101 Mid-square Toyota 101, 7-2-7 Wakamiyacho, Toyota-shi, Aichi-ken, Japan', '0565-36-4025', 'info@jpremit.com', '0565-36-4026', 'https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3264.720471968897!2d137.1546265!3d35.088716399999996!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x6004a190ee17311f%3A0xf090b75ea54b13b!2sJRF%20Toyota%20Branch!5e0!3m2!1sen!2sjp!4v1656823761163!5m2!1sen!2sjp', '2022-07-03 08:49:34', '2022-07-03 08:49:34'),
(10, 'Kawaguchi Office', 'Avenue Kawaguchi 1F, 3-1-19, Honcho, Kawaguchi-shi, Saitama-ken, Japan', '048-242-3190', 'info@jpremit.com', '048-242-3191', 'https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3235.9050894438055!2d139.71922781526214!3d35.80226328016628!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x0%3A0x88b95f9dba35f441!2zMzXCsDQ4JzA4LjIiTiAxMznCsDQzJzE3LjEiRQ!5e0!3m2!1sen!2sjp!4v1656823815276!5m2!1sen!2sjp', '2022-07-03 08:51:02', '2022-07-03 08:51:02'),
(11, 'Koriyama Office', '1-9-13 8B Ohmachi, Koriyama-shi, Fukushima-ken, Japan', '024-983-6618', 'info@jpremit.com', NULL, 'https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3169.5530855470997!2d140.38251631530682!3d37.4004000798294!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x0%3A0x68e061c53f2cd54e!2zMzfCsDI0JzAxLjQiTiAxNDDCsDIzJzA0LjkiRQ!5e0!3m2!1sen!2sjp!4v1656823916643!5m2!1sen!2sjp', '2022-07-03 08:52:19', '2022-07-03 08:52:19'),
(12, 'Okinawa Office', 'TABA Apt.101, 3-3-4, Tomari, Naha-shi, Okinawa-ken, Japan', '098-963-9730', 'info@jpremit.com', NULL, 'https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3579.0833769337337!2d127.68249101503044!3d26.22648028342793!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x0%3A0x6483bae7d4cecf04!2zMjbCsDEzJzM1LjMiTiAxMjfCsDQxJzA0LjkiRQ!5e0!3m2!1sen!2sjp!4v1656824145895!5m2!1sen!2sjp', '2022-07-03 08:56:46', '2022-07-03 08:56:46');

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `question_answers`
--

CREATE TABLE `question_answers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `lang` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `category` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `question` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `answer` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `question_answers`
--

INSERT INTO `question_answers` (`id`, `lang`, `category`, `question`, `answer`, `created_at`, `updated_at`) VALUES
(43, 'en', 'register', 'I\'m having trouble downloading JRF Wallet', '<p>The reasons why you cannot download JRF Wallet</p><p><br></p><p>\n1. Poor network <strong style=\"color: rgb(230, 0, 0);\">connectivity</strong></p><p><br></p><p>\n2. Insufficient storage available</p><p><br></p><p>\n3. The phone has been interfered with by the operating system (rooted)</p><p><br></p><p>\n4. Wrong area code</p>', '2022-07-19 13:02:45', '2022-09-03 03:58:56'),
(44, 'en', 'register', 'Where can I find the confirmation code?', 'Follow these steps in case you are unable to receive the code:<br/>\n- Step 1: Check the email address you entered<br/>\n- Step 2: Check your spam (trash) or Ads (advertising) mailboxes', '2022-07-19 13:04:59', '2022-07-19 13:04:59'),
(45, 'en', 'register', 'I enter the confirmation code but it not works', 'You may have requested Confirmation code too many times. JRF system will automatically send \"Email verification\" each time you hit \"Verify email\" and disable the old code. Follow these following steps to receive a valid one: <br/>\n\n- Step 1: Delete old emails sent by JRF system before (especially emails containing confirmation code, temporary login password)<br/>\n- Step 2: Re-enter your valid email, press Verify email and and wait for about 2-3 minutes', '2022-07-19 13:12:00', '2022-07-19 13:12:00'),
(46, 'en', 'register', 'How do I create a valid password', 'Password must meet the following requirements:<br/>\n- At least one letter<br/>\n- At least one capital letter<br/>\n- At least one number<br/>\n- Be at least 8 characters,<br/>\n- Be at least one special character (.@?#..)<br/><br/>\n\nExample: Jpremit@2<br/><br/>\n\nNote: Please do not use the password above.', '2022-07-19 13:15:53', '2022-07-19 13:15:53'),
(47, 'en', 'register', 'What is Mynumber?', 'An Individual Number (個人番号, kojin bangō), also known as My Number (マイナンバー, mai nambā), is a 12-digit ID number issued to all citizens and residents of Japan.<br/> \nOnly used in administrative procedures in the areas of social security, taxation, and disaster response stipulated by the My Number Act.', '2022-07-19 13:19:06', '2022-07-19 13:19:06'),
(48, 'en', 'register', 'I have no idea where Mynumber is', 'If you cannot find your My number notification/card, you can ask for residence certificate 住民票 (Juminhyo) in city office 市役所 (Shiyakusho) or Combini instead. <br/>\nNote: Please make sure that 個人番号(Kojinbango) will be shown on Juminhyo.', '2022-07-19 13:22:42', '2022-07-19 13:22:42'),
(49, 'en', 'register', 'I don\'t have a Japanese phone number', 'If you don\'t have a Japanese phone number. Please enter randomly a 10-digit number (not start with \"0\")<br/>\nEx: (+81)1234567890', '2022-07-19 13:31:28', '2022-07-19 13:31:28'),
(50, 'en', 'register', 'Can I register without a referral code?', 'Ask for a referral code from your friend. If not, please skip this section', '2022-07-19 13:34:05', '2022-07-19 13:34:05'),
(51, 'en', 'register', 'Why do I need to do eKYC when register on the JRF Wallet?', 'eKYC helps customers open JRF remittance accounts without face-to-face meetings. eKYC is a process wherein the customer\'s identity is verified completely automated online based on biometrics (Face Recognition). <br/><br/>\n\nThe eKYC solution allows customers to sign up for a JRF account in only 5 minutes.', '2022-07-19 13:35:56', '2022-07-19 13:35:56'),
(52, 'en', 'register', 'How long will my registration be approved?', 'After successfully registering an account, please contact JRF for assistance in verifying your account', '2022-07-19 13:44:11', '2022-07-19 13:44:11'),
(53, 'en', 'other', 'Is it free to open JRF account and receive JRF card?', 'You can sign up for an account and get a JRF card for free', '2022-07-19 14:23:02', '2022-07-19 14:23:02'),
(55, 'en', 'other', 'When will my account be verified after successfully registering on JRF website?', 'After successfully registering an account, please contact JRF\'s customer support to verify your account', '2022-07-19 14:32:26', '2022-07-19 14:32:26'),
(56, 'en', 'other', 'Can I register JRF account if my residence card is on renewal?', 'A valid residence card is a mandatory document when you open a JRF remittance account. If your card is on renewal, please kindly contact us for support.', '2022-07-19 14:34:13', '2022-07-19 14:34:13'),
(57, 'en', 'other', 'What documents are needed if a Japanese user opens a JRF account?', 'If you are Japanese, to register for an account at JRF, you need the following information:<br/>\n1. Mynumber (required)<br/>\n2.  Japanese Driver License/Japanese PP with Address Page/Japanese Driver Record Certificate,<br/>\n3. Email <br/>\n4. Beneficiaries\' information (Full name, Address, Date of birth, Phone number, Relationship with sender, Bank account number/Id card number)', '2022-07-19 14:35:10', '2022-07-19 14:35:10'),
(58, 'en', 'send', 'When will JRF transaction exchange rate be applied?', 'The applied exchange rate depends on the deposit method. Track for JRF update exchange rate via Fanpage, Website, or JRF Wallet App.', '2022-07-19 14:46:27', '2022-07-19 14:46:27'),
(59, 'en', 'send', 'Where can I find the current exchange rate?', 'Check current exchange rates at:<br/>\n1. JRF Fanpage<br/>\n2. JRF Website: http://www.jpremit.com/en/today-rates<br/>\n3. JRF Wallet app (https://www.jpremit.com/en/link)', '2022-07-19 14:47:25', '2022-07-19 14:47:25'),
(60, 'en', 'send', 'Is there a surcharge when I top-up the card?', 'Each panel will have their own surcharge', '2022-07-19 14:48:11', '2022-07-19 14:48:11'),
(61, 'en', 'send', 'I\'m unable to top up my JRF card', 'If you can not top up your JRF card, here are some common reasons:<br/>\n1. Residence card is expired<br/>\n2. New beneficiary is inactive (black card)<br/>\n3. Yucho system error<br/>\nPlease feel free to contact us for assistance', '2022-07-19 14:49:14', '2022-07-19 14:49:14'),
(62, 'en', 'send', 'I cannot conduct my transaction on JRF Wallet', 'If your residence card expires, you will not be able to make transactions on the JRF Wallet. For more details, please contact JRF Support team', '2022-07-19 14:49:59', '2022-07-19 14:49:59'),
(63, 'en', 'send', 'I do not receive transaction emails after a successful remittance', 'Follow instructions below in case you do not receive transaction email:<br/>\n1. Check if your Mailbox is full or not<br/>\n2. Reload the mailbox one more time<br/>\n3. Check your Spam/Promotions folder', '2022-07-19 14:50:44', '2022-07-19 14:50:44'),
(64, 'en', 'receive', 'How to receive money?', 'Your beneficiary can receive money in 3 ways:<br/>\n1 - Bank deposit<br/>\n2 - Cash payout (at banks nominated by JRF or MoneyGram) by ID card<br/>\n3 - Home delivery (Surcharge: 500 JPY/transactions)', '2022-07-19 14:54:06', '2022-07-19 14:54:06'),
(65, 'en', 'receive', 'Does JRF facilitate my beneficiary receive cash at the counter?', 'Your beneficiary can receive cash at JRF counter or banks (nominated by JRF) or Money Gram by ID card.', '2022-07-19 14:54:54', '2022-07-19 14:54:54'),
(66, 'en', 'jrf-wallet-app', 'I forgot my password. How do I reset my password?', 'Reset your JRF Wallet log in password by easy steps:<br/>\n1. Select Login -> Forgot Password<br/>\n2. Enter the registered email -> Send mail<br/>\n3. Check and enter the confirmation code to log in', '2022-07-19 15:10:57', '2022-07-19 15:10:57'),
(67, 'en', 'jrf-wallet-app', 'How to login JRF Wallet with Fingerprint/Face ID?', '3 steps to set up Fingerprint/Face ID on JRF Wallet:<br/>\n1. Log in App<br/>\n2. Select See more<br/>\n3. Turn on Fingerprint/Face recognition', '2022-07-19 15:11:32', '2022-07-19 15:11:32'),
(68, 'en', 'jrf-wallet-app', 'What should I do when I failed to create a transaction on JRF Wallet?', 'Please check your remaining amount on App. The amount entered when sending money does not include the service fee. So please subtract the fee before entering the sending amount.', '2022-07-19 15:12:46', '2022-07-19 15:12:46'),
(69, 'en', 'jrf-wallet-app', 'I forget my security code. How can I reset my security code?', 'Steps to reset security code:<br/>\n1. Log in App<br/>\n2. Select See more<br/>\n3. Select Reset Security Code<br/>\n4. Select Restart<br/>\n5. Enter the confirmation code sent to your mail then confirm<br/>\n5. Enter your new Security Code<br/>\n6. Confirm one more time<br/>\n7. Confirm your log-in password', '2022-07-19 15:13:14', '2022-07-19 15:13:14'),
(70, 'en', 'jrf-wallet-app', 'How to check my transaction history?', 'Check your history in 2 ways:<br/>\n1. Check your mail: after you make a transaction, JRF will send transaction details to your email <br/><br/>\n\n2. Select HISTORY section on App', '2022-07-19 15:13:49', '2022-07-19 15:13:49'),
(71, 'en', 'jrf-wallet-app', 'How to add new beneficiaries?', 'Contact JRF Support Team or you can adđ new beneficiary on your own follow these steps:<br/>\n1. Log in App<br/>\n2. Choose BENEFICIARY section<br/>\n3. Choose PLUS icon<br/>\n3. Fill in needed information<br/>\n4. Contact JRF Support Team for verification', '2022-07-19 15:14:25', '2022-07-19 15:14:25'),
(72, 'en', 'jrf-wallet-app', 'I can\'t send money to the new beneficiary', 'To ensure that client remittances go smoothly and quickly, beneficiary information must be accurate.<br/><br/>\n\nTherefore, when you add new or adjust beneficiary information, please contact JRF Support team for assistance.', '2022-07-19 15:15:18', '2022-07-19 15:15:18'),
(73, 'en', 'jrf-card', 'What makes JRF\'s black card become the best choice for me if I want to conduct a remittance?', 'Black card<br/>\n- Sending money with easy step<br/>\n- Own a card by the name of your beneficiary​<br/>\n- Remittance transaction auto-created upon the amount deposit at ATM Yucho​<br/>\n- Send money anytime during operation time of Yucho ATM​', '2022-07-19 15:24:46', '2022-07-19 15:24:46'),
(74, 'en', 'jrf-card', 'I’m using JRF Black card. How can I add more beneficiaries?', 'Each issued black card will stored one beneficiary information.<br/><br/>\n\nJRF provides 3 free black cards for customers. From the 4th card, 1100 yen of isssuance fee will be applied<br/><br/>\n\nPlease provide JRF Support Team with beneficiary information to get new cards.', '2022-07-19 15:25:57', '2022-07-19 15:25:57'),
(75, 'en', 'jrf-card', 'If I want to update the beneficiary information, do I need to get a new Black card?', 'Please contact JRF Support Team for updating information', '2022-07-19 15:26:31', '2022-07-19 15:26:31'),
(76, 'en', 'jrf-card', 'Unsuccessful topping-up by Black card and error G61', 'G61: Beneficiary validation error. If you add new beneficiary on App by yourself without informing JRF, it can leads to this error.<br/>\nTo ensure that client remittances go smoothly and quickly, beneficiary information must be accurate.<br/><br/>\n\nTherefore, when you add new or adjust beneficiary information, please contact JRF Support team for assistance.', '2022-07-19 15:27:09', '2022-07-19 15:27:09'),
(77, 'en', 'jrf-card', 'Unsuccessful topping-up by Black card and error G12', 'Error G12 occurs when your residence card expired. Please contact JRF Support Team for assistance.', '2022-07-19 15:27:37', '2022-07-19 15:27:37'),
(78, 'en', 'jrf-card', 'How can I check the status of my transaction?', 'When you succeed in topping-up at ATM Yucho, your will get a receipt with status JAPAN REMIT FINANCE- TRANSACTION ACCEPTED and two confirm emails from JRF.<br/>\n*Note: please keep the receipt until your beneficiary receives money', '2022-07-19 15:28:12', '2022-07-19 15:28:12'),
(79, 'en', 'other', 'How to deposit by using my Japan bank account', 'Use your own Japanese bank accounts to transfer money to JRF account, then send us your receipt. JRF will assist you make a transaction.', '2022-07-19 15:39:47', '2022-07-19 15:39:47'),
(80, 'en', 'other', 'I need a copy of my Remittance Statement. How can I request for it?', 'Please choose one of 3 options below to receive your Remittance Statement:<br/><br/>\n\n1- Via home address ( take from 5-7 working days)<br/>\n2- Via mail or fax<br/>\n3- Via printing code at combini Seveneleven​', '2022-07-19 15:40:20', '2022-07-19 15:40:20'),
(81, 'en', 'other', 'How long will I receive my card?', 'Once you have completed the registration process, after 2-4 working days you will receive your JRF card.', '2022-07-19 15:40:55', '2022-07-19 15:40:55'),
(82, 'en', 'other', 'I prefer consulting via mobile phone? How can I request a phone consultant at JRF?', 'Contact us via hotline: 03-5733-4337. You can also contact us through Facebook', '2022-07-19 15:41:31', '2022-07-19 15:41:31'),
(83, 'en', 'other', 'What is ATM PIN?', 'ATM PIN is a 4-digit number, you can register your ATM PIN via:<br/>\n1. JRF Wallet App<br/>\n2. JRF Website<br/>\n3. JRF\'s office<br/><br/>\n\n* Note: The following sets of PIN shall not be accepted for our information security purpose<br/>\n- Birth Year<br/>\n- Date of Birth<br/>\n- Same four numbers such as 2222, 9999, etc.<br/>\n- Successive numbers such as 1234, 2345, 6789, etc.', '2022-07-19 15:42:26', '2022-07-19 15:42:26'),
(84, 'en', 'other', 'Does JRF offer a domestic money transfer service?', 'When making transaction with JRF cards, you can send money to more than 166 countries around the world as well as send money within Japan.', '2022-07-19 15:43:08', '2022-07-19 15:43:08'),
(85, 'vi', 'register', 'Tôi không tải được ứng dụng JRF Wallet', '\'Nguyên nhân khiến bạn không thể tải ứng dụng JRF Wallet có thể do:<br/> 1. Đường truyền mạng kém<br/> 2. Dung lượng trên điện thoại của bạn không đủ<br/> 3. Điện thoại đã bị can thiệp hệ điều hành (root máy)<br/> 4. Sai mã vùng.', '2022-07-20 09:17:50', '2022-07-20 09:17:50'),
(86, 'vi', 'register', 'Tôi không nhận được mã xác nhận', 'Các bước khắc phục khi bạn không nhận được mã xác nhận khi tiến hành đăng ký tài khoản trên ứng dụng JRF Wallet:<br/> - Bước 1: Kiểm tra lại địa chỉ email mà bạn đã nhập<br/> - Bước 2: Kiểm tra hộp thư spam (rác) hoặc Ads (quảng cáo). Có thể email bị gửi', '2022-07-20 09:18:26', '2022-07-20 09:18:26'),
(88, 'vi', 'register', 'Tôi nhập mã xác nhận nhưng hệ thống báo lỗi', 'Nguyên nhân dẫn đến việc này là do bạn đã nhấn \"Xác nhận Email\" quá nhiều lần. Để khắc phục lỗi này bạn vui lòng thực hiện như sau:<br/> - Bước 1: Xóa bớt các email cũ do hệ thống JRF đã gửi bạn trước đó (đặc biệt là email chứa mã xác nhận, mật khẩu đăng', '2022-07-20 10:19:18', '2022-07-20 10:19:18'),
(89, 'vi', 'register', 'Làm thế nào để tạo 1 mật khẩu hợp lệ?', 'Mật khẩu đăng nhập điều kiện là tối thiểu 8 ký tự, số và 1 chữ cái viết hoa và 1 ký tự đặc biệt .@?#..  Ví dụ: Jpremit@2<br/> Lưu ý: Mật khẩu trên chỉ là ví dụ và không được bắt chước. Để đảm bảo tính bảo mật thông tin, bạn tạo mật khẩu riêng và không chi', '2022-07-20 12:25:18', '2022-07-20 12:25:18'),
(90, 'vi', 'register', 'Mã số cá nhân là gì?', 'My number được cấp bởi Cơ quan An sinh Xã Hội và Hệ thống Mã số Thuế Nhật Bản. My number là mã gồm 12 chữ số gắn liền với mỗi cá nhân, chứa toàn bộ thông tin của cá nhân đó để chính phủ Nhật Bản có thể quản lý thông tin rõ ràng.', '2022-07-20 12:25:58', '2022-07-20 12:25:58'),
(91, 'vi', 'register', 'Tôi không có mã số cá nhân', 'Trong trường hợp bạn không tìm thấy hoặc đã làm mất Mã số cá nhân (Mynumber) của mình thì bạn có thể dùng Giấy đăng ký cư trú 住民票 (Jyuminhyo) để thay thế. <br/> <br/>  Giấy này có hiển thị mã số cá nhân 12 chữ số 個人番号(Kojinbango) xin tại ủy ban khu vực gầ', '2022-07-20 12:26:38', '2022-07-20 12:26:38'),
(92, 'vi', 'register', 'Tôi không có số điện thoại ở Nhật', 'Trong trường hợp bạn không có Số điện thoại tại Nhật, bạn có thể nhập dãy số bất kỳ gồm 10 chữ số. Không bắt đầu bằng số 0. Ví dụ: (+81)1234567890.', '2022-07-20 12:28:40', '2022-07-20 12:28:40'),
(93, 'vi', 'register', 'Tôi không có mã giới thiệu', 'Nếu bạn được bạn bè giới thiệu, bạn hãy xin mã từ bạn ấy. Trong trường hợp không có, bạn có thể bỏ qua mục này.', '2022-07-20 12:29:11', '2022-07-20 12:29:11'),
(94, 'vi', 'register', 'Tại sao phải chụp ảnh eKYC khi đăng ký trên ứng dụng JRF Wallet?', 'eKYC là giải pháp định danh khách hàng trực tuyến, cho phép ngân hàng hay công ty tài chính như JRF vượt qua mọi rào cản địa lý và thời gian để định danh khách hàng 100% online dựa vào các thông tin sinh trắc học (biometrics) mà không cần gặp mặt trực tiế', '2022-07-20 12:29:49', '2022-07-20 12:29:49'),
(95, 'vi', 'register', 'Khi nào thì tài khoản của tôi mới được xác thực?', 'Sau khi đăng ký thành công tài khoản, bạn vui lòng liên hệ đội ngũ nhân viên chăm sóc khách hàng của JRF để được hỗ trợ.', '2022-07-20 12:30:24', '2022-07-20 12:30:24'),
(96, 'vi', 'other', 'Đăng ký thẻ JRF có tốn phí không?', 'JRF hỗ trợ KH đăng ký thẻ chuyển tiền và gửi về địa chỉ hoàn toàn miễn phí.', '2022-07-20 12:35:03', '2022-07-20 12:35:03'),
(97, 'vi', 'other', 'Tôi đã đăng ký thành công trên website, khi nào tài khoản của tôi sẽ được xác nhận?', 'Sau khi đăng ký thành công tài khoản, bạn vui lòng liên hệ đội ngũ nhân viên chăm sóc khách hàng của JRF theo các cách thức sau để được hỗ trợ xác thực tài khoản:<br/> 1. Liên hệ JRF thông qua Trung tâm hỗ trợ trên ứng dụng JRF Wallet<br/> 2. Liên hệ JRF', '2022-07-20 12:35:46', '2022-07-20 12:35:46'),
(98, 'vi', 'other', 'Thẻ ngoại kiều của tôi đang gia hạn, tôi có đăng ký tài khoản tại JRF được không?', 'Đăng ký thẻ chuyển tiền cần thẻ ngoại kiều gốc, còn hạn. Bạn có thể liên hệ với JRF để đăng ký các thông tin còn lại trước, khi nào nhận được thẻ ngoại kiều mới, bạn chỉ cần cập nhật thẻ ngoại kiều để hoàn tất thông tin đăng ký theo luật và nhận thẻ để có', '2022-07-20 12:36:19', '2022-07-20 12:36:19'),
(99, 'vi', 'other', 'Người Nhật muốn đăng ký tài khoản chuyển tiền cần những thông tin gì', 'Nếu bạn hoặc người thân có quốc tịch Nhật, để đăng ký tài khoản tại JRF, bạn cần các thông tin sau:<br/> 1. Mynumber (bắt buộc)<br/> 2. Giấy phép lái xe hoặc Hộ chiếu Nhật Bản (yêu cầu xác nhận trang địa chỉ) hoặc Chứng chỉ lịch sử lái xe tại Nhật Bản<br/', '2022-07-20 12:36:47', '2022-07-20 12:36:47'),
(100, 'vi', 'send', 'Tỷ giá áp dụng như thế nào?', 'Thời gian áp dụng tỷ giá tuỳ vào từng hình thức gửi tiền. JRF luôn luôn cập nhật và công khai tỷ giá trên Fanpage, Website và ứng dụng JRF Wallet.', '2022-07-20 12:41:21', '2022-07-20 12:41:21'),
(101, 'vi', 'send', 'Tôi có thể xem tỷ giá ở đâu', 'Bạn có thể theo dõi tỷ giá tại:<br/> 1. Fanpage JRF: https://www.facebook.com/chuyentienjrfvietnam<br/> 2. Website JRF:  http://www.jpremit.com/en/today-rates <br/> 3. Ứng dụng JRF Wallet (có Tiếng Việt): https://www.jpremit.com/en/link', '2022-07-20 12:46:02', '2022-07-20 12:46:02'),
(103, 'vi', 'send', 'Nạp tiền vào thẻ JRF có tốn phí không?', 'Nạp tiền bằng thẻ đen/thẻ ECO JRF sẽ tốn phí nạp 500yen do ngân hàng bưu điện yucho thu, phí này ko phải của JRF. Phí ATM do bưu điện thu cho sự tiện lợi nạp tối đa 100 man/lần (đối với thẻ đen) và 200man/lần (đối với thẻ ECO) và công nghệ hiện đại kết nố', '2022-07-20 12:49:27', '2022-07-20 12:49:27'),
(104, 'vi', 'send', 'Tôi nạp tiền vào thẻ JRF nhưng ATM báo lỗi', 'Có thể thẻ ngoại kiều bạn hết hạn nhưng chưa được cập nhật hoặc thao tác chưa chính xác hoặc người nhận bạn đăng ký chưa được JRF kiểm tra và xác nhận. Bạn hãy liên hệ với nhân viên JRF để được tư vấn.', '2022-07-20 12:50:04', '2022-07-20 12:50:04'),
(105, 'vi', 'send', 'Tôi không thể tạo giao dịch trên ứng dụng JRF Wallet thì phải làm sao', 'Trong trường hợp thẻ ngoại kiều của bạn đăng ký tại JRF hết hạn thì bạn sẽ không thể thực hiện giao dịch trên ứng dụng JRF Wallet. Để biết thêm chi tiết, vui lòng liên hệ ngay đội ngũ nhân viên JRF.', '2022-07-20 12:50:47', '2022-07-20 12:50:47'),
(106, 'vi', 'send', 'Tôi giao dịch thành công nhưng chưa nhận được email', 'Nguyên nhân dẫn đến việc không nhận được mail giao dịch, có thể do hộp mail bạn đầy/ mạng yếu/mail bị đầy vào hộp thư rác/spam/ quảng cáo. Bạn vui lòng kiểm tra lại như sau:<br/> 1. Kiểm tra gần đây có nhận được mail<br/> 2. Tải lại hộp thư<br/> 3. Kiểm t', '2022-07-20 12:52:03', '2022-07-20 12:52:03'),
(107, 'vi', 'receive', 'Người nhà/bạn bè tôi nhận tiền bằng cách nào?', 'Hiện tại, JRF cung cấp cho khách hàng 3 hình thức nhận tiền như sau:<br/> 1 - Nhận tiền qua số tài khoản của tất cả các ngân hàng ở Việt Nam<br/> 2 - Nhận tiền bằng Chứng minh thư/ Căn cước công dân tại chi nhánh ngân hàng Agribank<br/> 3 - Nhận tiền tại', '2022-07-20 12:53:16', '2022-07-20 12:53:16'),
(108, 'vi', 'receive', 'JRF có hỗ trợ người nhà tôi ở Việt Nam nhận tiền mặt bằng chứng minh thư/căn cước công dân không? Cách nhận như thế nào?', 'Có. Người nhà bạn có thể nhận bằng Chứng minh thư hoặc Căn cước công dân tại ngân hàng Agribank gần nhà. Tuy nhiên, với hình thức nhận tiền này thì sau khi bạn thực hiện giao dịch, ngân hàng sẽ liên hệ với người nhận qua điện thoại để xác nhận các thông t', '2022-07-20 12:54:06', '2022-07-20 12:54:06'),
(109, 'vi', 'jrf-wallet-app', 'Tôi quên mật khẩu thì phải làm sao?', 'Bạn có thể đặt lại mật khẩu ứng dụng JRF Wallet bằng thao tác như sau:<br/> 1. Chọn Đăng nhập -> Quên mật khẩu<br/> 2. Nhập mail đã đăng ký tại JRF -> Gửi email <br/> 3. Kiểm tra và nhập mã xác nhận được JRF gửi qua mail để đăng nhập vào ứng dụng', '2022-07-20 12:55:00', '2022-07-20 12:55:00'),
(110, 'vi', 'jrf-wallet-app', 'Làm thế nào để đăng nhập vào ứng dụng bằng Vân tay/Face ID', 'Để cài đặt đăng nhập bằng Vân tay/ gương mặt bạn thực hiện như sau:<br/> 1. Đăng nhập vào ứng dụng JRF Wallet<br/> 2. Chọn Xem thêm <br/> 3. Bật nhận diện Vân tay/Gương mặt', '2022-07-20 12:55:40', '2022-07-20 12:55:40'),
(111, 'vi', 'jrf-wallet-app', 'Tôi tạo giao dịch trên ứng dụng nhưng không thành công', 'Bạn vui lòng kiểm tra lại số dư trong ví. Phải đảm bảo số dư của bạn còn đủ để thực hiện giao dịch, bao gồm số tiền bạn muốn chuyển và phí chuyển tiền. Khi thực hiện giao dịch bạn cần nhập số tiền cần chuyển và trừ phí riêng ra (phí chuyển sẽ trừ vào số d', '2022-07-20 12:56:21', '2022-07-20 12:56:21'),
(112, 'vi', 'jrf-wallet-app', 'Tôi quên mã bảo mật thì phải làm sao', 'Các bước đặt lại mã bảo mật:<br/> 1. Đăng nhập vào ứng dụng -> chọn Xem them<br/> 2. Chọn Đặt lại mã bảo mật -> chọn Khởi động lại<br/> 3. Nhập mã xác nhận được gửi qua mail -> chọn Xác nhận<br/> 4. Nhập lại mã bảo mật mới <br/> 5. Xác nhận lại mã bảo mật', '2022-07-20 12:57:02', '2022-07-20 12:57:02'),
(113, 'vi', 'jrf-wallet-app', 'Làm thế nào để kiểm tra lịch sử giao dịch của tôi', 'Có 2 cách kiểm tra:<br/> 1. Kiểm tra mail: sau khi bạn thực hiện giao dịch JRF có gửi thông báo chi tiết giao dịch qua mail cho bạn<br/> 2. Bạn có thể đăng nhập vào ứng dụng JRF Wallet, chọn mục Lịch sử sẽ kiểm tra được các giao dịch bạn đã thực hiện.', '2022-07-20 12:57:52', '2022-07-20 12:57:52'),
(114, 'vi', 'jrf-wallet-app', 'Tôi muốn thêm người nhận thì làm như thế nào', 'Bạn gửi thông tin người nhận JRF sẽ hỗ trợ bạn cập nhật, như vậy sẽ chính xác hơn, hoặc bạn có thể tự thêm người nhận trên app<br/> Các bước thêm người nhận trên app JRF Wallet: *tất cả thông tin người nhận phải viết hoa, không dấu* https://www.youtube.co', '2022-07-20 12:58:28', '2022-07-20 12:58:28'),
(115, 'vi', 'jrf-wallet-app', 'Tôi không gửi tiền được cho người nhận mới', 'Để đảm bảo mọi giao dịch đều được thực thực hiện một cách an toàn và nhanh chóng, các thông tin cần phải được kiểm duyệt trước đó. Chính vì thế, nếu bạn điều chỉnh/thêm thông tin người nhận trên ứng dụng, hãy báo lại với JRF để được kiểm tra và xác nhận b', '2022-07-20 12:59:15', '2022-07-20 12:59:15'),
(116, 'vi', 'jrf-card', 'Vì sao tôi nên chọn thẻ đen của JRF để gửi tiền về Việt Nam?', 'Những ưu điểm khi giao dịch bằng thẻ đen của JRF:<br/> - Mỗi thẻ tương ứng với một người nhận duy nhất<br/> - Chỉ cần nạp tiền tại ATM Yucho với những thao tác đơn giản<br/> - Hệ thống JRF sẽ tự động xử lý và gửi tiền vào tài khoản của người nhận ở Việt N', '2022-07-20 13:00:21', '2022-07-20 13:00:21'),
(117, 'vi', 'jrf-card', 'Tôi đang sử dụng thẻ đen thì làm như thế nào để thêm người nhận mới', 'Mỗi thẻ đen sẽ chỉ tương ứng với một người nhận duy nhất (tên của người nhận được ghi trên thẻ). JRF hỗ trợ bạn làm 3 thẻ đen miễn phí. Thẻ thứ 4 trở đi, phí sẽ là 1,100 yen/thẻ <br/> Bạn gửi thông tin người nhận qua Fanpage để JRF hỗ trợ thêm và làm thẻ', '2022-07-20 13:01:07', '2022-07-20 13:01:07'),
(118, 'vi', 'jrf-card', 'Tôi muốn thay đổi thông tin của người nhận hiện tại thì có cần làm thẻ mới không?', 'Không cần. Nếu bạn cần thay đổi thông tin ví dụ như: số tài khoản, địa chỉ, số điện thoại... của người nhận cũ thì bạn chỉ cần liên hệ trực tiếp cho JRF thông qua Fanpage, các Admin sẽ hỗ trợ bạn điều chỉnh ạ', '2022-07-20 13:01:44', '2022-07-20 13:01:44'),
(119, 'vi', 'jrf-card', 'Thông báo G61 khi nạp tiền tại ATM không thành công', 'G61: Lỗi xác thực thông tin người nhận. Nếu bạn đang sử dụng thẻ đen của JRF nhưng lại vào ứng dụng điều chỉnh thông tin người nhận thì sẽ dẫn đến lỗi này.<br/><br/>  Để đảm bảo mọi giao dịch đều được thực hiện một cách an toàn và nhanh chóng, các thông t', '2022-07-20 13:02:19', '2022-07-20 13:02:19'),
(120, 'vi', 'jrf-card', 'Thông báo G12 khi nạp tiền tại ATM không thành công', 'Lỗi G12 biểu thị thẻ ngoại kiều của bạn đăng ký tại JRF đã hết hạn dẫn đến giao dịch quốc tế sẽ bị gián đoạn. Bạn cần liên hệ với JRF để cập nhật thẻ ngoại kiều mới, sau khi JRF xác nhận, bạn có thể tiếp tục thực hiện giao dịch.', '2022-07-20 13:02:58', '2022-07-20 13:02:58'),
(121, 'vi', 'jrf-card', 'Làm thế nào để biết giao dịch của tôi đã thành công?', 'Nạp tiền xong biên nhận hiển thị JAPAN REMIT FINANCE- TRANSACTION ACCEPTED là đã thành công và đồng thời sau đó nhận được thông tin chi tiết giao dịch qua email đã đăng ký. (Bạn vui lòng giữ hóa đơn cho đến khi người nhà nhận được tiền nhé)', '2022-07-20 13:03:44', '2022-07-20 13:03:44'),
(122, 'vi', 'other', 'Tôi có thể chuyển tiền đến JRF bằng tài khoản ngân hàng tại Nhật của tôi không?', 'Các bước để gửi tiền về Việt Nam bằng cách chuyển khoản từ tài khoản ngân hàng cá nhân của bạn đến tài khoản của JRF:<br/><br/>  Bước 1: Chuyển khoản cho JRF<br/> Bước 2: Chụp hóa đơn gửi đến fanpage của JRF<br/> Bước 3: Gửi JRF thông tin người nhận<br/>', '2022-07-20 13:04:27', '2022-07-20 13:04:27'),
(123, 'vi', 'other', 'Tôi muốn nhận hóa đơn để làm giảm/hoàn thuế', 'Bạn vui lòng tham khảo lựa chọn 1 trong 3 hình thức dưới đây để JRF xuất hoá đơn tổng hợp gửi cho bạn :<br/> ①-Nhận hóa đơn trực tiếp về địa chỉ nhà <br/> ②-Nhận hóa đơn qua MAIL hoặc FAX <br/> ③- Nhận mã in hóa đơn tại combini Seveneleven', '2022-07-20 13:05:07', '2022-07-20 13:05:07'),
(124, 'vi', 'other', 'Sau bao lâu thì tôi mới nhận được thẻ', 'Khi bạn đã hoàn tất quá trình đăng ký thì sau đó 2-4 ngày làm việc, bạn sẽ nhận được thẻ chuyển tiền của JRF.', '2022-07-20 13:05:51', '2022-07-20 13:05:51'),
(125, 'vi', 'other', 'Tôi muốn được gọi điện để tư vấn kỹ hơn', '\'Cách 1: Bạn có thể liên hệ JRF theo hotline: 03-5733-4337// 080-9129-7356 // 070-1544-1842<br/> Cách 2: Để lại Số điện thoại và lời nhắn tại Fanpage JRF để được hỗ trợ<br/>', '2022-07-20 13:06:25', '2022-07-20 13:06:25'),
(126, 'vi', 'other', 'Mã PIN ATM là gì', '\'Mã PIN ATM bao gồm 4 chữ số. Khách hàng khi đăng ký thẻ ECO của JRF sẽ sử dụng mã PIN ATM để rút tiền tại ATM Yucho hoặc kiểm tra số dư có trong ví JRF Wallet.', '2022-07-20 13:07:01', '2022-07-20 13:07:01'),
(128, 'vi', 'other', 'Cách thiết lập mã PIN ATM', '\'Mã PIN sẽ bao gồm 4 chữ số, bạn có thể thiết lập mã PIN ATM thông qua:<br/> 1. Ứng dụng JRF Wallet<br/> 2. Website của JRF<br/> 3. Ngay tại văn phòng của JRF<br/><br/>  * Lưu ý: Để đảm bảo tính báo mật thông tin cho Quý khách hàng của JRF, những mã PIN A', '2022-07-20 13:09:02', '2022-07-20 13:09:02'),
(129, 'vi', 'other', 'Làm thế nào để đổi mã PIN ATM', '\'Mã PIN ATM sẽ được kết nối trực tiếp với thẻ ECO của JRF, mỗi thẻ tương ứng với 01 mã PIN duy nhất. Bạn sẽ không thể thay đổi trong quá trình sử dụng. <br/><br/>  Trong trường hợp bạn nhập sai mã PIN 3 lần trong một ngày, thẻ của bạn sẽ bị tạm khóa đến c', '2022-07-20 13:09:44', '2022-07-20 13:09:44'),
(130, 'vi', 'other', 'Thẻ của JRF có gửi tiền trong nước Nhật được không?', '\'Khi giao dịch tại JRF, bạn có thể gửi tiền đến hơn 166 quốc gia trên thế giới cũng như gửi tiền trong nước Nhật.', '2022-07-20 13:10:13', '2022-07-20 13:10:13'),
(131, 'en', 'send', 'Is it free to open JRF account and receive JRF card?', '<p>You can sign up for an account and get a JRF card for free.</p>', '2022-08-27 18:45:19', '2022-08-27 18:45:19');

-- --------------------------------------------------------

--
-- Table structure for table `red_wallet_cards`
--

CREATE TABLE `red_wallet_cards` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `online_trans_en` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `online_trans_ja` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `online_trans_cn` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `multi_benef_en` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `multi_benef_ja` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `multi_benef_cn` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `use_multi_atm_en` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `use_multi_atm_ja` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `use_multi_atm_cn` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `red_wallet_cards`
--

INSERT INTO `red_wallet_cards` (`id`, `online_trans_en`, `online_trans_ja`, `online_trans_cn`, `multi_benef_en`, `multi_benef_ja`, `multi_benef_cn`, `use_multi_atm_en`, `use_multi_atm_ja`, `use_multi_atm_cn`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Money transfer to more than 166 countries from Japan', '自分のパネルにアクセスして、自分で送金取引を作成します', '访问您自己的面板并自行创建汇款交易', 'Send money to any local bank accounts opened in Japan - our most cutting edge service', '複数の受益者がいる人に適しています', '适用于拥有多个受益人的人', 'Use your ATM PIN to withdraw money and check Wallet balance with eCO card', 'ゆうちょ銀行とファミリーマートゆうちょATMからの送金金額', '从邮局和 FAMILY MART YUCHO ATM 转账金额', 1, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `reviewer_name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reviewer_designation` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reviewer_image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `review` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `reviews`
--

INSERT INTO `reviews` (`id`, `reviewer_name`, `reviewer_designation`, `reviewer_image`, `review`, `created_at`, `updated_at`) VALUES
(25, 'Uma Farley', 'Totam eligendi lauda', 'uploads/artboard-2-copy-6-4.jpg', '<p>Ea porro rerum volup.</p>', '2022-09-03 22:30:10', '2022-09-03 22:30:10'),
(26, 'Christian Stephenson', 'Voluptatem Exceptur', 'uploads/image (4).jpg', '<p>Soluta nihil minima .</p>', '2022-09-03 22:30:26', '2022-09-03 22:30:26'),
(27, 'Risa Vaughn', 'Est qui in elit ess', 'uploads/amasud.jpg', '<p>Nulla dolores magni .</p>', '2022-09-04 00:37:21', '2022-09-04 00:37:21'),
(28, 'Leah Mccarthy', 'Dolorem rerum in quo', 'uploads/image (4).jpg', '<p>Laboriosam, natus es.</p>', '2022-09-04 00:37:28', '2022-09-04 00:37:28'),
(29, 'Erich Rivas', 'Sequi voluptatem Od', 'uploads/image (5).jpg', '<p>Nostrud dolorem cum .</p>', '2022-09-04 00:37:35', '2022-09-04 00:37:35');

-- --------------------------------------------------------

--
-- Table structure for table `service_rates`
--

CREATE TABLE `service_rates` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `country_id` int(10) UNSIGNED NOT NULL,
  `payment_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `range_from` bigint(20) NOT NULL,
  `range_to` bigint(20) NOT NULL,
  `service_fee` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `service_rates`
--

INSERT INTO `service_rates` (`id`, `country_id`, `payment_type`, `range_from`, `range_to`, `service_fee`, `created_at`, `updated_at`) VALUES
(1, 245, 'acc_depo', 1000, 10000, '115', '2022-06-05 09:28:00', '2022-06-05 09:30:12'),
(2, 245, 'acc_depo', 10001, 20000, '120', '2022-06-05 09:31:41', '2022-06-05 09:31:41'),
(5, 19, 'acc_depo', 1000, 50000, '850', '2022-06-09 01:25:27', '2022-06-15 19:46:11'),
(6, 19, 'acc_depo', 50001, 800000, '1000', '2022-06-09 01:26:03', '2022-06-15 19:47:08'),
(7, 19, 'acc_depo', 800001, 1000000, '1450', '2022-06-09 01:26:22', '2022-06-15 19:47:50'),
(8, 14, 'acc_depo', 1, 1000000, '1500', '2022-06-15 11:38:18', '2022-06-15 11:39:25'),
(9, 237, 'cash_pick', 1000, 1000000, '1500', '2022-06-15 19:41:25', '2022-06-15 19:41:25'),
(10, 19, 'cash_pick', 1000, 50000, '850', '2022-06-15 19:49:07', '2022-06-15 19:49:07'),
(14, 19, 'cash_pick', 50001, 800000, '1000', '2022-06-15 19:55:57', '2022-06-15 19:55:57'),
(15, 19, 'cash_pick', 800001, 1000000, '1450', '2022-06-15 19:56:10', '2022-06-15 19:56:10'),
(16, 19, 'wallet', 1000, 30000, '550', '2022-06-15 19:58:52', '2022-06-15 19:58:52'),
(17, 19, 'wallet', 30001, 70000, '850', '2022-06-15 19:59:37', '2022-06-15 19:59:37'),
(18, 19, 'wallet', 70001, 147100, '1000', '2022-06-15 20:00:03', '2022-06-15 20:00:03'),
(19, 32, 'acc_depo', 1000, 30000, '880', '2022-06-15 20:05:38', '2022-06-15 20:05:38'),
(20, 32, 'acc_depo', 30001, 500000, '1450', '2022-06-15 20:06:19', '2022-06-15 20:06:19'),
(21, 32, 'acc_depo', 500001, 1000000, '1650', '2022-06-15 20:06:38', '2022-06-15 20:06:38'),
(22, 32, 'wallet', 1, 30000, '880', '2022-06-15 20:10:41', '2022-06-15 20:10:41'),
(23, 32, 'wallet', 30001, 500000, '1450', '2022-06-15 20:11:55', '2022-06-15 20:11:55'),
(24, 32, 'wallet', 500001, 1000000, '1650', '2022-06-15 20:12:12', '2022-06-15 20:12:12'),
(25, 26, 'acc_depo', 1000, 30000, '1300', '2022-06-16 07:12:00', '2022-06-16 07:12:00'),
(26, 26, 'acc_depo', 30001, 150000, '1600', '2022-06-16 07:12:16', '2022-06-16 07:12:16'),
(27, 26, 'acc_depo', 150001, 1000000, '2000', '2022-06-16 07:12:37', '2022-06-16 07:12:37'),
(28, 26, 'cash_pick', 1000, 30000, '1300', '2022-06-16 07:13:01', '2022-06-16 07:13:01'),
(29, 26, 'cash_pick', 30001, 150000, '1600', '2022-06-16 07:13:21', '2022-06-16 07:13:21'),
(30, 26, 'cash_pick', 150001, 1000000, '2000', '2022-06-16 07:13:43', '2022-06-16 07:13:43'),
(31, 46, 'acc_depo', 1000, 10000, '850', '2022-06-16 07:15:25', '2022-06-16 07:15:25'),
(32, 46, 'wallet', 1000, 10000, '850', '2022-06-16 07:17:09', '2022-06-16 07:17:09'),
(33, 46, 'card_pay', 1000, 10000, '850', '2022-06-16 07:17:13', '2022-06-16 07:17:13'),
(34, 46, 'acc_depo', 10001, 300000, '1450', '2022-06-16 07:20:03', '2022-06-16 07:20:03'),
(35, 46, 'wallet', 10001, 300000, '1450', '2022-06-16 07:20:06', '2022-06-16 07:20:06'),
(36, 46, 'card_pay', 10001, 300000, '1450', '2022-06-16 07:20:09', '2022-06-16 07:20:09'),
(37, 46, 'acc_depo', 300001, 1000000, '1950', '2022-06-16 07:20:38', '2022-06-16 07:20:38'),
(38, 46, 'wallet', 300001, 1000000, '1950', '2022-06-16 07:20:42', '2022-06-16 07:20:42'),
(39, 46, 'card_pay', 300001, 1000000, '1950', '2022-06-16 07:20:46', '2022-06-16 07:20:46'),
(40, 100, 'acc_depo', 3400, 1000000, '3400', '2022-06-16 07:40:35', '2022-06-16 07:40:35'),
(41, 104, 'acc_depo', 1000, 60000, '850', '2022-06-16 07:42:16', '2022-06-16 07:42:16'),
(42, 104, 'acc_depo', 60001, 300000, '1450', '2022-06-16 07:42:33', '2022-06-16 07:42:33'),
(43, 104, 'acc_depo', 300001, 800000, '1950', '2022-06-16 07:42:51', '2022-06-16 07:42:51'),
(44, 104, 'wallet', 1000, 20000, '300', '2022-06-16 07:44:45', '2022-06-16 07:44:45'),
(45, 104, 'wallet', 20001, 75000, '500', '2022-06-16 07:45:27', '2022-06-16 07:45:27'),
(46, 103, 'acc_depo', 1000, 50000, '850', '2022-06-16 07:47:13', '2022-06-16 07:47:13'),
(47, 103, 'acc_depo', 50001, 100000, '1250', '2022-06-16 07:47:44', '2022-06-16 07:47:44'),
(48, 103, 'acc_depo', 100001, 1000000, '1500', '2022-06-16 07:48:06', '2022-06-16 07:48:06'),
(49, 118, 'acc_depo', 1000, 1000000, '1500', '2022-06-16 07:50:03', '2022-06-16 07:50:03'),
(50, 213, 'acc_depo', 1000, 300000, '880', '2022-06-16 07:50:56', '2022-06-16 07:50:56'),
(51, 213, 'acc_depo', 300001, 500000, '1500', '2022-06-16 07:53:25', '2022-06-16 07:53:25'),
(52, 213, 'acc_depo', 500001, 1000000, '1900', '2022-06-16 07:54:58', '2022-06-16 07:54:58'),
(54, 157, 'acc_depo', 1000, 30000, '500', '2022-06-16 07:57:04', '2022-06-16 07:57:04'),
(55, 157, 'cash_pick', 1000, 30000, '500', '2022-06-16 07:57:09', '2022-06-16 07:57:09'),
(56, 157, 'acc_depo', 30001, 150000, '1000', '2022-06-16 07:57:58', '2022-06-16 07:57:58'),
(57, 157, 'cash_pick', 30001, 150000, '1000', '2022-06-16 07:57:59', '2022-06-16 07:57:59'),
(58, 157, 'acc_depo', 150001, 1000000, '1500', '2022-06-16 07:58:17', '2022-06-16 07:58:17'),
(59, 157, 'cash_pick', 150001, 1000000, '1500', '2022-06-16 07:58:19', '2022-06-16 07:58:19'),
(60, 157, 'wallet', 1000, 100000, '300', '2022-06-16 07:58:50', '2022-06-16 07:58:50'),
(61, 177, 'acc_depo', 1000, 10000, '500', '2022-06-17 08:09:25', '2022-06-17 08:09:25'),
(62, 177, 'cash_pick', 1000, 10000, '500', '2022-06-17 08:09:28', '2022-06-17 08:09:28'),
(63, 177, 'acc_depo', 10001, 300000, '1000', '2022-06-17 08:09:47', '2022-06-17 08:09:47'),
(64, 177, 'cash_pick', 10001, 300000, '1000', '2022-06-17 08:09:50', '2022-06-17 08:09:50'),
(65, 177, 'acc_depo', 300001, 1000000, '1500', '2022-06-17 08:10:08', '2022-06-17 08:10:08'),
(66, 177, 'cash_pick', 300001, 1000000, '1500', '2022-06-17 08:10:12', '2022-06-17 08:10:12'),
(67, 177, 'wallet', 1, 10000, '500', '2022-06-17 10:05:29', '2022-06-17 10:05:29'),
(68, 177, 'wallet', 10001, 220000, '1000', '2022-06-17 10:05:40', '2022-06-17 10:05:40'),
(69, 170, 'acc_depo', 1000, 1000000, '1000', '2022-06-17 10:06:01', '2022-06-17 10:06:01'),
(70, 170, 'cash_pick', 1000, 500000, '1000', '2022-06-17 10:06:51', '2022-06-17 10:06:51'),
(72, 182, 'cash_pick', 1000, 1000000, '1000000', '2022-06-17 10:08:22', '2022-06-17 10:08:22'),
(73, 224, 'acc_depo', 1000, 30000, '850', '2022-06-17 10:09:25', '2022-06-17 10:09:25'),
(74, 224, 'acc_depo', 30001, 250000, '1450', '2022-06-17 10:09:45', '2022-06-17 10:09:45'),
(75, 224, 'acc_depo', 250001, 1000000, '1950', '2022-06-17 10:10:14', '2022-06-17 10:10:14'),
(76, 221, 'acc_depo', 1000, 1000000, '1950', '2022-06-17 10:11:15', '2022-06-17 10:11:15'),
(77, 239, 'cash_pick', 1000, 30000, '800', '2022-06-17 10:11:54', '2022-06-17 10:11:54'),
(78, 239, 'cash_pick', 30001, 200000, '1450', '2022-06-17 10:12:10', '2022-06-17 10:12:10'),
(79, 239, 'cash_pick', 200001, 1000000, '1950', '2022-06-17 10:12:24', '2022-06-17 10:12:24'),
(80, 245, 'acc_depo', 1000, 30000, '390', '2022-06-17 10:13:26', '2022-06-17 10:13:26'),
(81, 245, 'acc_depo', 30001, 50000, '629', '2022-06-17 10:13:52', '2022-06-17 10:13:52'),
(82, 245, 'acc_depo', 50001, 100000, '879', '2022-06-17 10:14:18', '2022-06-17 10:14:18'),
(83, 245, 'acc_depo', 100001, 250000, '995', '2022-06-17 10:14:41', '2022-06-17 10:14:41'),
(84, 245, 'acc_depo', 250001, 1000000, '1749', '2022-06-17 10:15:02', '2022-06-17 10:15:02'),
(85, 245, 'home_del', 1000, 30000, '890', '2022-06-17 10:15:27', '2022-06-17 10:15:27'),
(86, 245, 'home_del', 30001, 50000, '1129', '2022-06-17 10:16:02', '2022-06-17 10:16:02'),
(87, 245, 'home_del', 50001, 100000, '1379', '2022-06-17 10:16:24', '2022-06-17 10:16:24'),
(88, 245, 'home_del', 100001, 250000, '1495', '2022-06-17 10:16:48', '2022-06-17 10:16:48'),
(89, 245, 'home_del', 250000, 1000000, '2249', '2022-06-17 10:17:21', '2022-06-17 10:17:21'),
(90, 103, 'cash_pick', 1000, 50000, '850', '2022-06-19 09:28:31', '2022-06-19 09:28:31'),
(91, 103, 'cash_pick', 50001, 100000, '1250', '2022-06-19 09:28:48', '2022-06-19 09:28:48'),
(92, 103, 'cash_pick', 100001, 1000000, '1500', '2022-06-19 09:29:14', '2022-06-19 09:29:14'),
(93, 213, 'cash_pick', 1000, 300000, '880', '2022-06-19 09:30:12', '2022-06-19 09:30:12'),
(94, 213, 'cash_pick', 300001, 500000, '1500', '2022-06-19 09:30:22', '2022-06-19 09:30:22'),
(95, 213, 'cash_pick', 500001, 1000000, '1900', '2022-06-19 09:30:43', '2022-06-19 09:30:43'),
(96, 119, 'acc_depo', 1, 1000000, '1500', '2022-06-20 12:35:32', '2022-06-20 12:35:32'),
(97, 136, 'acc_depo', 1000, 1000000, '1500', '2022-07-03 11:21:39', '2022-07-03 11:21:39');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `file_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `role` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT 'user',
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `file_id`, `name`, `email`, `email_verified_at`, `role`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 58, 'Admin', 'admin@jpremit.jp', NULL, 'admin', '$2y$10$cwd15HRgON0ytqkkV5F9zupfUOkqaii7fpbB9Kjd9I7W46LRYY0Km', 'OCEVgT1h16BsM5BOIxvEc55uMeluOQnIBesgMT06xWDLJnvtBNwmRQXdcKOa', '2021-10-14 09:23:38', '2021-10-14 09:23:38');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `bank_location_services`
--
ALTER TABLE `bank_location_services`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `black_cards`
--
ALTER TABLE `black_cards`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `branch_addresses`
--
ALTER TABLE `branch_addresses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `countries`
--
ALTER TABLE `countries`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `country_payment_types`
--
ALTER TABLE `country_payment_types`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `files`
--
ALTER TABLE `files`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `foreign_exchange_rates`
--
ALTER TABLE `foreign_exchange_rates`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `galleries`
--
ALTER TABLE `galleries`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `how_to_send_registers`
--
ALTER TABLE `how_to_send_registers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `language_lines`
--
ALTER TABLE `language_lines`
  ADD PRIMARY KEY (`id`),
  ADD KEY `language_lines_group_index` (`group`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `office_addresses`
--
ALTER TABLE `office_addresses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `question_answers`
--
ALTER TABLE `question_answers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `red_wallet_cards`
--
ALTER TABLE `red_wallet_cards`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `service_rates`
--
ALTER TABLE `service_rates`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `bank_location_services`
--
ALTER TABLE `bank_location_services`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=199;

--
-- AUTO_INCREMENT for table `black_cards`
--
ALTER TABLE `black_cards`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `branch_addresses`
--
ALTER TABLE `branch_addresses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `countries`
--
ALTER TABLE `countries`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=253;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `files`
--
ALTER TABLE `files`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=270;

--
-- AUTO_INCREMENT for table `foreign_exchange_rates`
--
ALTER TABLE `foreign_exchange_rates`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `galleries`
--
ALTER TABLE `galleries`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=82;

--
-- AUTO_INCREMENT for table `how_to_send_registers`
--
ALTER TABLE `how_to_send_registers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=196;

--
-- AUTO_INCREMENT for table `language_lines`
--
ALTER TABLE `language_lines`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `office_addresses`
--
ALTER TABLE `office_addresses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `question_answers`
--
ALTER TABLE `question_answers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=132;

--
-- AUTO_INCREMENT for table `red_wallet_cards`
--
ALTER TABLE `red_wallet_cards`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `service_rates`
--
ALTER TABLE `service_rates`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=98;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
