-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 23, 2026 at 10:45 PM
-- Server version: 11.4.10-MariaDB-cll-lve
-- PHP Version: 8.1.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `firoswe1_purchasing_tulola_server`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_logs`
--

CREATE TABLE `activity_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `actor_id` bigint(20) UNSIGNED DEFAULT NULL,
  `action` varchar(80) NOT NULL,
  `entity_type` varchar(255) NOT NULL,
  `entity_id` bigint(20) UNSIGNED NOT NULL,
  `old_values` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`old_values`)),
  `new_values` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`new_values`)),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `activity_logs`
--

INSERT INTO `activity_logs` (`id`, `actor_id`, `action`, `entity_type`, `entity_id`, `old_values`, `new_values`, `created_at`) VALUES
(1, 1, 'user.created', 'App\\Models\\User', 2, NULL, '{\"name\":\"HRGA-Purchasing\",\"email\":\"hr@shoptulola.com\",\"role\":\"STORE_PIC\",\"is_active\":false}', '2026-10-16 07:26:46'),
(2, 1, 'user.deleted', 'App\\Models\\User', 2, '{\"name\":\"HRGA-Purchasing\",\"email\":\"hr@shoptulola.com\",\"role\":\"STORE_PIC\",\"is_active\":false}', NULL, '2026-10-16 07:30:11'),
(3, 1, 'user.created', 'App\\Models\\User', 3, NULL, '{\"name\":\"HRGA-Purchasing\",\"email\":\"hr@shoptulola.com\",\"role\":\"SUPER_ADMIN\",\"is_active\":false}', '2026-10-16 07:30:24'),
(4, 3, 'item.deleted', 'App\\Models\\Item', 30, '{\"sku\":\"PKG-BOX-SIGNATURE\",\"name\":\"Box Signature\",\"item_category_id\":5,\"unit_id\":1,\"cost_price\":0,\"min_stock\":0,\"target_stock\":0,\"is_active\":true}', NULL, '2026-10-16 07:46:30'),
(5, 3, 'item.deleted', 'App\\Models\\Item', 31, '{\"sku\":\"PKG-POUCH\",\"name\":\"Pouch\",\"item_category_id\":5,\"unit_id\":1,\"cost_price\":0,\"min_stock\":0,\"target_stock\":0,\"is_active\":true}', NULL, '2026-10-16 07:47:15'),
(6, 1, 'item.created', 'App\\Models\\Item', 33, NULL, '{\"sku\":\"test\",\"name\":\"test\",\"item_category_id\":\"2\",\"unit_id\":\"6\",\"cost_price\":null,\"is_active\":true}', '2026-10-16 19:08:59'),
(7, 1, 'item.deleted', 'App\\Models\\Item', 33, '{\"sku\":\"test\",\"name\":\"test\",\"item_category_id\":2,\"unit_id\":6,\"cost_price\":null,\"min_stock\":null,\"target_stock\":null,\"is_active\":true}', NULL, '2026-10-16 19:09:12'),
(8, 3, 'item.created', 'App\\Models\\Item', 34, NULL, '{\"sku\":\"OBT-BODREX\",\"name\":\"Bodrex\",\"item_category_id\":\"3\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 02:44:19'),
(9, 3, 'item.created', 'App\\Models\\Item', 35, NULL, '{\"sku\":\"OBT-PANADO-MERAH\",\"name\":\"Panadol Merah\",\"item_category_id\":\"3\",\"unit_id\":\"3\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 02:51:54'),
(10, 3, 'item.created', 'App\\Models\\Item', 36, NULL, '{\"sku\":\"ATK-MIKROFIBER\",\"name\":\"Mikrofiber Lap\",\"item_category_id\":\"2\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 03:34:07'),
(11, 3, 'item.created', 'App\\Models\\Item', 37, NULL, '{\"sku\":\"OBT-PANADO-HIJAU\",\"name\":\"Panadol Hijau\",\"item_category_id\":\"3\",\"unit_id\":\"3\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 03:36:09'),
(12, 3, 'item.created', 'App\\Models\\Item', 38, NULL, '{\"sku\":\"OBT-PROMAG\",\"name\":\"Promag\",\"item_category_id\":\"3\",\"unit_id\":\"3\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 03:37:24'),
(13, 3, 'item.created', 'App\\Models\\Item', 39, NULL, '{\"sku\":\"OBT-ENTRONSTOP\",\"name\":\"Entronstop\",\"item_category_id\":\"3\",\"unit_id\":\"3\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 03:38:16'),
(14, 3, 'item.created', 'App\\Models\\Item', 40, NULL, '{\"sku\":\"OBT-PANADO-BIRU\",\"name\":\"Panadol Biru\",\"item_category_id\":\"3\",\"unit_id\":\"3\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 03:38:48'),
(15, 3, 'item.created', 'App\\Models\\Item', 41, NULL, '{\"sku\":\"ATK-THERMAL-KECIL\",\"name\":\"Termal Kecil\",\"item_category_id\":\"4\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 03:40:10'),
(16, 3, 'item.created', 'App\\Models\\Item', 42, NULL, '{\"sku\":\"ATK-PEMBOLONG-KERTAS\",\"name\":\"Pembolong Kertas\",\"item_category_id\":\"4\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 03:40:53'),
(17, 3, 'item.created', 'App\\Models\\Item', 43, NULL, '{\"sku\":\"ATK-KALKULATOR\",\"name\":\"Kalkulator\",\"item_category_id\":\"4\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 03:42:20'),
(18, 3, 'item.created', 'App\\Models\\Item', 44, NULL, '{\"sku\":\"CLN-PEMBERSIH-BULU\",\"name\":\"Pembersih Bulu\",\"item_category_id\":\"2\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 03:43:37'),
(19, 3, 'item.created', 'App\\Models\\Item', 45, NULL, '{\"sku\":\"CLN-PLEDGE\",\"name\":\"Pledge\\/Lemon Oil\",\"item_category_id\":\"2\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 03:44:19'),
(20, 3, 'item.created', 'App\\Models\\Item', 46, NULL, '{\"sku\":\"CLN-CLING-REFIL\",\"name\":\"Cling Refil\",\"item_category_id\":\"2\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 03:45:07'),
(21, 3, 'item.created', 'App\\Models\\Item', 47, NULL, '{\"sku\":\"CLN-SUPER-PEL\",\"name\":\"Super Pel\",\"item_category_id\":\"2\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 03:45:43'),
(22, 3, 'item.created', 'App\\Models\\Item', 48, NULL, '{\"sku\":\"CLN-HANDSOAP\",\"name\":\"Handsoap\",\"item_category_id\":\"2\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 03:46:28'),
(23, 3, 'item.created', 'App\\Models\\Item', 49, NULL, '{\"sku\":\"CLN-DETOL\",\"name\":\"Detol\",\"item_category_id\":\"2\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 03:46:58'),
(24, 3, 'item.created', 'App\\Models\\Item', 50, NULL, '{\"sku\":\"CLN-TAF\",\"name\":\"Taf\",\"item_category_id\":\"2\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 03:47:14'),
(25, 3, 'item.created', 'App\\Models\\Item', 51, NULL, '{\"sku\":\"ATK-POSTIT-76-51\",\"name\":\"Post it 76x51\",\"item_category_id\":\"4\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 03:48:28'),
(26, 3, 'item.created', 'App\\Models\\Item', 52, NULL, '{\"sku\":\"ATK-PUSH-PIN\",\"name\":\"Push Pin\",\"item_category_id\":\"4\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 03:49:22'),
(27, 3, 'item.created', 'App\\Models\\Item', 53, NULL, '{\"sku\":\"ATK-CUTTER\",\"name\":\"Cutter\",\"item_category_id\":\"4\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 03:49:48'),
(28, 3, 'item.created', 'App\\Models\\Item', 54, NULL, '{\"sku\":\"ATK-BINDER-CLIP-111\",\"name\":\"Binder Clip 111\",\"item_category_id\":\"4\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 03:50:47'),
(29, 3, 'item.created', 'App\\Models\\Item', 55, NULL, '{\"sku\":\"ATK-POSTIT-127-76\",\"name\":\"Post it 127x76\",\"item_category_id\":\"4\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 03:51:36'),
(30, 3, 'item.created', 'App\\Models\\Item', 56, NULL, '{\"sku\":\"ATK-ISI-CUTTER\",\"name\":\"Isi Cutter\",\"item_category_id\":\"4\",\"unit_id\":\"3\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 03:52:11'),
(31, 3, 'item.created', 'App\\Models\\Item', 57, NULL, '{\"sku\":\"ATK-STABILO\",\"name\":\"Stabilo\",\"item_category_id\":\"4\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 03:52:43'),
(32, 3, 'item.created', 'App\\Models\\Item', 58, NULL, '{\"sku\":\"ATK-ISI-STAMPLES-10-M\",\"name\":\"Isi Steples 10-m\",\"item_category_id\":\"4\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 03:53:37'),
(33, 3, 'item.created', 'App\\Models\\Item', 59, NULL, '{\"sku\":\"ATK-SNOWMAN\",\"name\":\"Snowman\",\"item_category_id\":\"4\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 03:54:19'),
(34, 3, 'item.created', 'App\\Models\\Item', 60, NULL, '{\"sku\":\"ATK-PULPEN-MERAH\",\"name\":\"Pulpen Merah\",\"item_category_id\":\"4\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 03:54:55'),
(35, 3, 'item.created', 'App\\Models\\Item', 61, NULL, '{\"sku\":\"ATK-PULPEN-BIRU\",\"name\":\"Pulpen Biru\",\"item_category_id\":\"4\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 03:55:24'),
(36, 3, 'item.created', 'App\\Models\\Item', 62, NULL, '{\"sku\":\"ATK-BUKU-TULIS-KECIL\",\"name\":\"Buku Tulis Kecil\",\"item_category_id\":\"4\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 03:56:14'),
(37, 3, 'item.created', 'App\\Models\\Item', 63, NULL, '{\"sku\":\"ATK-BUKU-TULIS-BESAR\",\"name\":\"Buku Tulis Besar\",\"item_category_id\":\"4\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 03:56:48'),
(38, 3, 'item.created', 'App\\Models\\Item', 64, NULL, '{\"sku\":\"ATK-TOM-JERRY-103\",\"name\":\"Tom Jerry 103\",\"item_category_id\":\"4\",\"unit_id\":\"3\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 03:57:20'),
(39, 3, 'item.created', 'App\\Models\\Item', 65, NULL, '{\"sku\":\"ATK-TOM-JERRY-91\",\"name\":\"Tom Jerry 91\",\"item_category_id\":\"4\",\"unit_id\":\"3\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 03:57:59'),
(40, 3, 'item.created', 'App\\Models\\Item', 66, NULL, '{\"sku\":\"CLN-SAPU\",\"name\":\"Sapu\",\"item_category_id\":\"2\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 03:58:46'),
(41, 3, 'item.updated', 'App\\Models\\Item', 65, '{\"sku\":\"ATK-TOM-JERRY-91\",\"name\":\"Tom Jerry 91\",\"item_category_id\":4,\"unit_id\":3,\"cost_price\":null,\"is_active\":true}', '{\"sku\":\"ATK-TOM-JERRY-97\",\"name\":\"Tom Jerry 97\",\"item_category_id\":\"4\",\"unit_id\":\"3\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 04:09:24'),
(42, 3, 'item.created', 'App\\Models\\Item', 67, NULL, '{\"sku\":\"CLN-ESSENTIAL-OIL\",\"name\":\"Essential Oil\",\"item_category_id\":\"2\",\"unit_id\":\"5\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 04:18:14'),
(43, 3, 'item.updated', 'App\\Models\\Item', 36, '{\"sku\":\"ATK-MIKROFIBER\",\"name\":\"Mikrofiber Lap\",\"item_category_id\":2,\"unit_id\":1,\"cost_price\":null,\"is_active\":true}', '{\"sku\":\"ATK-MIKROFIBER\",\"name\":\"Lap Mikrofiber\",\"item_category_id\":\"2\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 05:02:16'),
(44, 3, 'item.deleted', 'App\\Models\\Item', 32, '{\"sku\":\"PKG-PAPERBAG-M\",\"name\":\"Paperbag M\",\"item_category_id\":5,\"unit_id\":1,\"cost_price\":0,\"min_stock\":0,\"target_stock\":0,\"is_active\":true}', NULL, '2026-10-19 05:05:12'),
(45, 3, 'item.created', 'App\\Models\\Item', 68, NULL, '{\"sku\":\"ATK-TOM-JERRY-110-111\",\"name\":\"Tom & Jerry 111 dan 110\",\"item_category_id\":\"4\",\"unit_id\":\"3\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 07:05:51'),
(46, 3, 'item.created', 'App\\Models\\Item', 69, NULL, '{\"sku\":\"ATK-PENGGARIS\",\"name\":\"Penggaris 30 cm\",\"item_category_id\":\"4\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 07:06:30'),
(47, 3, 'item.created', 'App\\Models\\Item', 70, NULL, '{\"sku\":\"ATK-PENGHAPUS-PENSIL\",\"name\":\"Penghapus pensil\",\"item_category_id\":\"4\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 07:07:52'),
(48, 3, 'item.created', 'App\\Models\\Item', 71, NULL, '{\"sku\":\"ATK-CORRECTION-TAPE\",\"name\":\"Correction tape (tip x roll)\",\"item_category_id\":\"4\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 07:08:32'),
(49, 3, 'item.created', 'App\\Models\\Item', 72, NULL, '{\"sku\":\"ATK-BUKU-KWARTO-A5\",\"name\":\"Buku kwarto A5\",\"item_category_id\":\"4\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 07:09:13'),
(50, 3, 'item.created', 'App\\Models\\Item', 73, NULL, '{\"sku\":\"ATK-BUKU-BESAR-KWARTO-F4\",\"name\":\"Buku besar (buku kwarto) F4\",\"item_category_id\":\"4\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 07:09:56'),
(51, 3, 'item.created', 'App\\Models\\Item', 74, NULL, '{\"sku\":\"CLN-REFIL-WIPOL\",\"name\":\"Refill Wipol\",\"item_category_id\":\"2\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 07:10:48'),
(52, 3, 'item.created', 'App\\Models\\Item', 75, NULL, '{\"sku\":\"CLN-PALSTIK-SAMPAH-60-40\",\"name\":\"Plastik sampah kecil 60x40\",\"item_category_id\":\"2\",\"unit_id\":\"3\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 07:11:45'),
(53, 3, 'item.updated', 'App\\Models\\Item', 75, '{\"sku\":\"CLN-PALSTIK-SAMPAH-60-40\",\"name\":\"Plastik sampah kecil 60x40\",\"item_category_id\":2,\"unit_id\":3,\"cost_price\":null,\"is_active\":true}', '{\"sku\":\"CLN-PLASTIK-SAMPAH-60-40\",\"name\":\"Plastik sampah kecil 60x40\",\"item_category_id\":\"2\",\"unit_id\":\"3\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 07:12:05'),
(54, 3, 'item.created', 'App\\Models\\Item', 76, NULL, '{\"sku\":\"ATK-PLASTIK-SAMPAH-50-60\",\"name\":\"Plastik sampah sedang 50x60\",\"item_category_id\":\"2\",\"unit_id\":\"3\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 07:12:37'),
(55, 3, 'item.created', 'App\\Models\\Item', 77, NULL, '{\"sku\":\"CLN-KANTONG-SAMPAH-40-50\",\"name\":\"Kantong sampah 40x50\",\"item_category_id\":\"2\",\"unit_id\":\"3\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 07:13:42'),
(56, 3, 'item.created', 'App\\Models\\Item', 78, NULL, '{\"sku\":\"CLN-SIKAT-GIGI\",\"name\":\"Sikat gigi\",\"item_category_id\":\"2\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 07:14:14'),
(57, 3, 'item.created', 'App\\Models\\Item', 79, NULL, '{\"sku\":\"CLN-KEMOCENG\",\"name\":\"Kemoceng\",\"item_category_id\":\"2\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 07:14:42'),
(58, 3, 'item.created', 'App\\Models\\Item', 80, NULL, '{\"sku\":\"CLN-PEL\",\"name\":\"Pel an\",\"item_category_id\":\"2\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 07:15:59'),
(59, 3, 'item.created', 'App\\Models\\Item', 81, NULL, '{\"sku\":\"ATK-BATERAI-A2\",\"name\":\"Baterai AA (A2)\",\"item_category_id\":\"4\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 07:16:37'),
(60, 3, 'item.created', 'App\\Models\\Item', 82, NULL, '{\"sku\":\"ATK-TINTA-PRINTER-HP-680-BLACK\",\"name\":\"Tinta printer HP 680 black\",\"item_category_id\":\"4\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 07:18:56'),
(61, 3, 'item.created', 'App\\Models\\Item', 83, NULL, '{\"sku\":\"ATK-TINTA-PRINTER-HP-683-COLOUR\",\"name\":\"Tinta HP 683 COLOUR\",\"item_category_id\":\"4\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 07:23:24'),
(62, 3, 'item.created', 'App\\Models\\Item', 84, NULL, '{\"sku\":\"ATK-TINTA-PRINTER-HP-683-BLACK\",\"name\":\"Tinta HP 683 black\",\"item_category_id\":\"4\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 07:25:28'),
(63, 3, 'item.created', 'App\\Models\\Item', 85, NULL, '{\"sku\":\"ATK-TINTA-PRINTER-HP-682-BLACK\",\"name\":\"Tinta printer HP 682 black\",\"item_category_id\":\"4\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 07:26:38'),
(64, 3, 'item.created', 'App\\Models\\Item', 86, NULL, '{\"sku\":\"ATK-TINTA-HP-682-COLOUR\",\"name\":\"Tinta printer HP 682 colour\",\"item_category_id\":\"4\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 07:28:38'),
(65, 3, 'item.created', 'App\\Models\\Item', 87, NULL, '{\"sku\":\"ATK-CLEAR-FILE\",\"name\":\"Clear file\",\"item_category_id\":\"4\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 07:29:49'),
(66, 3, 'item.created', 'App\\Models\\Item', 88, NULL, '{\"sku\":\"ATK-TINTA-PRINTER-HP-680-COLOUR\",\"name\":\"Tinta printer HP 680 Colour\",\"item_category_id\":\"4\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 07:30:40'),
(67, 3, 'item.updated', 'App\\Models\\Item', 22, '{\"sku\":\"ATK-BOLPOIN-HITAM\",\"name\":\"Bolpoin Hitam\",\"item_category_id\":4,\"unit_id\":1,\"cost_price\":0,\"is_active\":true}', '{\"sku\":\"ATK-PULPEN-HITAM\",\"name\":\"Pulpen Hitam\",\"item_category_id\":\"4\",\"unit_id\":\"1\",\"cost_price\":0,\"is_active\":true}', '2026-10-19 07:34:40'),
(68, 3, 'item.created', 'App\\Models\\Item', 89, NULL, '{\"sku\":\"CLN-PLASTIK-SAMPAH-60-100\",\"name\":\"Plastik sampah besar 60 x 100\",\"item_category_id\":\"2\",\"unit_id\":\"3\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 07:39:26'),
(69, 3, 'item.updated', 'App\\Models\\Item', 76, '{\"sku\":\"ATK-PLASTIK-SAMPAH-50-60\",\"name\":\"Plastik sampah sedang 50x60\",\"item_category_id\":2,\"unit_id\":3,\"cost_price\":null,\"is_active\":true}', '{\"sku\":\"CLN-PLASTIK-SAMPAH-50-60\",\"name\":\"Plastik sampah sedang 50x60\",\"item_category_id\":\"2\",\"unit_id\":\"3\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 07:39:42'),
(70, 3, 'item.created', 'App\\Models\\Item', 90, NULL, '{\"sku\":\"ATK-BATERAI-A3\",\"name\":\"Baterai AAA (A3)\",\"item_category_id\":\"4\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 07:41:06'),
(71, 3, 'item.deleted', 'App\\Models\\Item', 84, '{\"sku\":\"ATK-TINTA-PRINTER-HP-683-BLACK\",\"name\":\"Tinta HP 683 black\",\"item_category_id\":4,\"unit_id\":1,\"cost_price\":null,\"min_stock\":null,\"target_stock\":null,\"is_active\":true}', NULL, '2026-10-19 09:52:13'),
(72, 3, 'item.deleted', 'App\\Models\\Item', 83, '{\"sku\":\"ATK-TINTA-PRINTER-HP-683-COLOUR\",\"name\":\"Tinta HP 683 COLOUR\",\"item_category_id\":4,\"unit_id\":1,\"cost_price\":null,\"min_stock\":null,\"target_stock\":null,\"is_active\":true}', NULL, '2026-10-19 09:52:20'),
(73, 3, 'item.deleted', 'App\\Models\\Item', 82, '{\"sku\":\"ATK-TINTA-PRINTER-HP-680-BLACK\",\"name\":\"Tinta printer HP 680 black\",\"item_category_id\":4,\"unit_id\":1,\"cost_price\":null,\"min_stock\":null,\"target_stock\":null,\"is_active\":true}', NULL, '2026-10-19 09:52:26'),
(74, 3, 'item.deleted', 'App\\Models\\Item', 88, '{\"sku\":\"ATK-TINTA-PRINTER-HP-680-COLOUR\",\"name\":\"Tinta printer HP 680 Colour\",\"item_category_id\":4,\"unit_id\":1,\"cost_price\":null,\"min_stock\":null,\"target_stock\":null,\"is_active\":true}', NULL, '2026-10-19 09:52:33'),
(75, 3, 'item.deleted', 'App\\Models\\Item', 85, '{\"sku\":\"ATK-TINTA-PRINTER-HP-682-BLACK\",\"name\":\"Tinta printer HP 682 black\",\"item_category_id\":4,\"unit_id\":1,\"cost_price\":null,\"min_stock\":null,\"target_stock\":null,\"is_active\":true}', NULL, '2026-10-19 09:52:41'),
(76, 3, 'item.deleted', 'App\\Models\\Item', 86, '{\"sku\":\"ATK-TINTA-HP-682-COLOUR\",\"name\":\"Tinta printer HP 682 colour\",\"item_category_id\":4,\"unit_id\":1,\"cost_price\":null,\"min_stock\":null,\"target_stock\":null,\"is_active\":true}', NULL, '2026-10-19 09:52:47'),
(77, 3, 'item.deleted', 'App\\Models\\Item', 80, '{\"sku\":\"CLN-PEL\",\"name\":\"Pel an\",\"item_category_id\":2,\"unit_id\":1,\"cost_price\":null,\"min_stock\":null,\"target_stock\":null,\"is_active\":true}', NULL, '2026-10-19 09:53:14'),
(78, 3, 'item.deleted', 'App\\Models\\Item', 79, '{\"sku\":\"CLN-KEMOCENG\",\"name\":\"Kemoceng\",\"item_category_id\":2,\"unit_id\":1,\"cost_price\":null,\"min_stock\":null,\"target_stock\":null,\"is_active\":true}', NULL, '2026-10-19 09:53:25'),
(79, 3, 'item.created', 'App\\Models\\Item', 91, NULL, '{\"sku\":\"ATK-PLASTIK-SAMPAH-60-80\",\"name\":\"Plastik sampah 60 x 80\",\"item_category_id\":\"4\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 10:01:51'),
(80, 3, 'item.created', 'App\\Models\\Item', 92, NULL, '{\"sku\":\"ATK-ISI-TINTA-PULPEN-BIRU\",\"name\":\"Isi Tinta Pulpen Biru\",\"item_category_id\":\"4\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-19 10:05:09'),
(81, 3, 'item.deleted', 'App\\Models\\Item', 29, '{\"sku\":\"ATK-LAKBAN-BENING\",\"name\":\"Lakban Bening\",\"item_category_id\":4,\"unit_id\":4,\"cost_price\":0,\"min_stock\":0,\"target_stock\":0,\"is_active\":true}', NULL, '2026-10-19 10:15:27'),
(82, 3, 'item.deleted', 'App\\Models\\Item', 10, '{\"sku\":\"CLN-TRASHBAG-4050\",\"name\":\"Trashbag 40x50\",\"item_category_id\":2,\"unit_id\":3,\"cost_price\":0,\"min_stock\":0,\"target_stock\":0,\"is_active\":true}', NULL, '2026-10-23 02:37:02'),
(83, 3, 'item.updated', 'App\\Models\\Item', 92, '{\"sku\":\"ATK-ISI-TINTA-PULPEN-BIRU\",\"name\":\"Isi Tinta Pulpen Biru\",\"item_category_id\":4,\"unit_id\":1,\"cost_price\":null,\"is_active\":true}', '{\"sku\":\"ATK-ISI-TINTA-PULPEN-BIRU-FRIXION\",\"name\":\"Isi Tinta Pulpen Biru Frixion\",\"item_category_id\":\"4\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-23 03:20:49'),
(84, 3, 'item.created', 'App\\Models\\Item', 93, NULL, '{\"sku\":\"OBT-BODREX-EXTRA\",\"name\":\"Bodrex Extra\",\"item_category_id\":\"3\",\"unit_id\":\"3\",\"cost_price\":null,\"is_active\":true}', '2026-10-23 04:28:45'),
(85, 3, 'item.created', 'App\\Models\\Item', 94, NULL, '{\"sku\":\"ATK-LAKBAN-KECIL\",\"name\":\"Lakban Kecil\",\"item_category_id\":\"4\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-23 04:31:08'),
(86, 3, 'item.updated', 'App\\Models\\Item', 59, '{\"sku\":\"ATK-SNOWMAN\",\"name\":\"Snowman\",\"item_category_id\":4,\"unit_id\":1,\"cost_price\":null,\"is_active\":true}', '{\"sku\":\"ATK-SNOWMAN-PERMANEN\",\"name\":\"Snowman Permanen\",\"item_category_id\":\"4\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-23 04:31:32'),
(87, 3, 'item.updated', 'App\\Models\\Item', 41, '{\"sku\":\"ATK-THERMAL-KECIL\",\"name\":\"Termal Kecil\",\"item_category_id\":4,\"unit_id\":1,\"cost_price\":null,\"is_active\":true}', '{\"sku\":\"ATK-THERMAL-KECIL-58X30\",\"name\":\"Termal Kecil 58X30\",\"item_category_id\":\"4\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-10-23 04:32:29'),
(88, 3, 'item.updated', 'App\\Models\\Item', 77, '{\"sku\":\"CLN-KANTONG-SAMPAH-40-50\",\"name\":\"Kantong sampah 40x50\",\"item_category_id\":2,\"unit_id\":3,\"cost_price\":null,\"is_active\":true}', '{\"sku\":\"CLN-PLASTIK-SAMPAH-40-50\",\"name\":\"Plastik sampah 40x50\",\"item_category_id\":\"2\",\"unit_id\":\"3\",\"cost_price\":null,\"is_active\":true}', '2026-10-23 04:34:16'),
(89, 3, 'user.created', 'App\\Models\\User', 4, NULL, '{\"name\":\"Najiyulloh Firdaus Alfani\",\"email\":\"firdausalfani@shoptulola.com\",\"role\":\"CENTRAL_ADMIN\",\"is_active\":false}', '2026-10-23 06:43:19'),
(90, 3, 'user.created', 'App\\Models\\User', 5, NULL, '{\"name\":\"Alfan\",\"email\":\"najiyullohfirdausalfani@gmail.com\",\"role\":\"STORE_PIC\",\"is_active\":false}', '2026-10-23 06:46:20'),
(91, 3, 'store.created', 'App\\Models\\Store', 3, NULL, '{\"code\":\"Kemang\",\"name\":\"Store Kemang JKT\",\"address\":null,\"is_active\":true}', '2026-10-23 06:48:58'),
(92, 3, 'store.user_assigned', 'App\\Models\\Store', 3, NULL, '{\"user_id\":5,\"is_pic\":true,\"is_active\":true}', '2026-10-23 06:48:58'),
(93, 5, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 1, NULL, '{\"number\":\"REQ\\/KEMANG\\/2026\\/10\\/0001\",\"item_count\":3}', '2026-10-23 06:53:11'),
(94, 5, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 1, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-10-23 06:53:11'),
(95, 4, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 1, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"1\":1,\"2\":1,\"3\":1}}', '2026-10-23 06:54:04'),
(96, 4, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 1, NULL, '{\"number\":\"ORD\\/2026\\/10\\/0001\",\"purchase_request_id\":1,\"item_count\":3}', '2026-10-23 06:54:04'),
(97, 4, 'purchase_order.ordered', 'App\\Models\\PurchaseOrder', 1, '{\"status\":\"DRAFT\"}', '{\"status\":\"ORDERED\",\"notes\":null}', '2026-10-23 06:55:45'),
(98, 5, 'purchase_order.completed', 'App\\Models\\PurchaseOrder', 1, '{\"status\":\"ORDERED\"}', '{\"status\":\"COMPLETED\",\"notes\":\"Penerimaan toko dikonfirmasi.\"}', '2026-10-23 09:13:03'),
(99, 5, 'receipt.confirmed', 'App\\Models\\Receipt', 1, NULL, '{\"number\":\"RCV\\/Kemang\\/2026\\/10\\/0001\",\"purchase_order_id\":1,\"store_id\":3,\"item_count\":3}', '2026-10-23 09:13:03'),
(100, 3, 'store.created', 'App\\Models\\Store', 4, NULL, '{\"code\":\"SC\",\"name\":\"Senayan City\",\"address\":\"Jalan Simprug Golf II 2 Gelora Special Capital Region of Jakarta\",\"is_active\":true}', '2026-10-23 09:22:24'),
(101, 3, 'store.created', 'App\\Models\\Store', 5, NULL, '{\"code\":\"PIM\",\"name\":\"Pondok Indah Mall\",\"address\":\"Jalan Alam Elok 8 Ba23 Pondok Pinang Special Capital Region of Jakarta\",\"is_active\":true}', '2026-10-23 09:23:16'),
(102, 3, 'store.created', 'App\\Models\\Store', 6, NULL, '{\"code\":\"PS\",\"name\":\"Plaza Senayan\",\"address\":\"Jalan Asia Afrika 2nd 10270 Gelora Special Capital Region of Jakarta\",\"is_active\":true}', '2026-10-23 09:24:06'),
(103, 3, 'store.created', 'App\\Models\\Store', 7, NULL, '{\"code\":\"PI\",\"name\":\"Plaza Indonesia\",\"address\":\"Plaza Indonesia Lt. 3 10350 Jakarta Pusat Daerah Khusus Ibukota Jakarta\",\"is_active\":true}', '2026-10-23 09:24:45'),
(104, 3, 'store.created', 'App\\Models\\Store', 8, NULL, '{\"code\":\"JPO\",\"name\":\"Jakarta Premium Outlet\",\"address\":\"Jl. Jalur Sutera Boulevard No.41, RT.003\\/RW.006, Panunggangan Timur, Kecamatan Pinang, Kota Tangerang, Banten 15143\",\"is_active\":true}', '2026-10-23 09:51:45'),
(105, 3, 'store.created', 'App\\Models\\Store', 9, NULL, '{\"code\":\"KOKAS\",\"name\":\"Kota Kasablanka\",\"address\":\"Jl. Raya Casablanca No.Kav. 88, RT.14\\/RW.5, Menteng Dalam, Kecamatan Tebet, Kota Jakarta Selatan, Daerah Khusus Ibukota Jakarta 12870\",\"is_active\":true}', '2026-10-23 09:54:28'),
(106, 5, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 2, NULL, '{\"number\":\"REQ\\/KEMANG\\/2026\\/10\\/0002\",\"item_count\":3}', '2026-10-28 06:29:55'),
(107, 5, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 2, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-10-28 06:29:55'),
(108, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 2, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"4\":1,\"5\":4,\"6\":0}}', '2026-10-28 06:32:53'),
(109, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 2, NULL, '{\"number\":\"ORD\\/2026\\/10\\/0002\",\"purchase_request_id\":2,\"item_count\":2}', '2026-10-28 06:32:53'),
(110, 3, 'purchase_order.ordered', 'App\\Models\\PurchaseOrder', 2, '{\"status\":\"DRAFT\"}', '{\"status\":\"ORDERED\",\"notes\":null}', '2026-10-28 06:34:57'),
(111, 5, 'purchase_order.partially_received', 'App\\Models\\PurchaseOrder', 2, '{\"status\":\"ORDERED\"}', '{\"status\":\"PARTIALLY_RECEIVED\",\"notes\":\"Penerimaan toko dikonfirmasi.\"}', '2026-10-28 06:35:44'),
(112, 5, 'receipt.confirmed', 'App\\Models\\Receipt', 2, NULL, '{\"number\":\"RCV\\/Kemang\\/2026\\/10\\/0002\",\"purchase_order_id\":2,\"store_id\":3,\"item_count\":2}', '2026-10-28 06:35:44'),
(113, 5, 'purchase_order.completed', 'App\\Models\\PurchaseOrder', 2, '{\"status\":\"PARTIALLY_RECEIVED\"}', '{\"status\":\"COMPLETED\",\"notes\":\"Penerimaan toko dikonfirmasi.\"}', '2026-10-28 06:36:53'),
(114, 5, 'receipt.confirmed', 'App\\Models\\Receipt', 3, NULL, '{\"number\":\"RCV\\/Kemang\\/2026\\/10\\/0003\",\"purchase_order_id\":2,\"store_id\":3,\"item_count\":1}', '2026-10-28 06:36:53'),
(115, 3, 'purchase_order.created_from_bank', 'App\\Models\\PurchaseOrder', 3, NULL, '{\"number\":\"ORD\\/2026\\/10\\/0003\",\"store_id\":3,\"item_count\":1}', '2026-10-28 07:17:05'),
(116, 3, 'purchase_order.ordered', 'App\\Models\\PurchaseOrder', 3, '{\"status\":\"DRAFT\"}', '{\"status\":\"ORDERED\",\"notes\":null}', '2026-10-28 07:17:15'),
(117, 5, 'purchase_order.completed', 'App\\Models\\PurchaseOrder', 3, '{\"status\":\"ORDERED\"}', '{\"status\":\"COMPLETED\",\"notes\":\"Penerimaan toko dikonfirmasi.\"}', '2026-10-28 07:17:52'),
(118, 5, 'receipt.confirmed', 'App\\Models\\Receipt', 4, NULL, '{\"number\":\"RCV\\/Kemang\\/2026\\/10\\/0004\",\"purchase_order_id\":3,\"store_id\":3,\"item_count\":1}', '2026-10-28 07:17:52'),
(119, 3, 'user.created', 'App\\Models\\User', 6, NULL, '{\"name\":\"Store BIKU\",\"email\":\"store.biku@shoptulola.com\",\"role\":\"STORE_PIC\",\"is_active\":false}', '2026-10-29 08:47:20'),
(120, 3, 'user.created', 'App\\Models\\User', 7, NULL, '{\"name\":\"Store ICON\",\"email\":\"store.icon@shoptulola.com\",\"role\":\"STORE_PIC\",\"is_active\":false}', '2026-10-29 08:47:53'),
(121, 3, 'user.created', 'App\\Models\\User', 8, NULL, '{\"name\":\"Store MADE\",\"email\":\"store.bali@shoptulola.com\",\"role\":\"STORE_PIC\",\"is_active\":false}', '2026-10-29 08:48:53'),
(122, 3, 'user.created', 'App\\Models\\User', 9, NULL, '{\"name\":\"Store Grand Indonesia\",\"email\":\"tulola.grandindo@shoptulola.com\",\"role\":\"STORE_PIC\",\"is_active\":false}', '2026-10-29 08:50:31'),
(123, 3, 'user.created', 'App\\Models\\User', 10, NULL, '{\"name\":\"Tulola Senayan City\",\"email\":\"store.sc@shoptulola.com\",\"role\":\"STORE_PIC\",\"is_active\":false}', '2026-10-29 08:51:44'),
(124, 3, 'user.created', 'App\\Models\\User', 11, NULL, '{\"name\":\"Tulola Plaza Senayan\",\"email\":\"store.senayan@shoptulola.com\",\"role\":\"STORE_PIC\",\"is_active\":false}', '2026-10-29 08:52:53'),
(125, 3, 'user.created', 'App\\Models\\User', 12, NULL, '{\"name\":\"Tulola Pacific Place\",\"email\":\"store.pp@shoptulola.com\",\"role\":\"STORE_PIC\",\"is_active\":false}', '2026-10-29 08:53:51'),
(126, 3, 'user.created', 'App\\Models\\User', 13, NULL, '{\"name\":\"Store Kota Kasablanka\",\"email\":\"store.kokas@shoptulola.com\",\"role\":\"STORE_PIC\",\"is_active\":false}', '2026-10-29 08:54:55'),
(127, 3, 'user.created', 'App\\Models\\User', 14, NULL, '{\"name\":\"Store Plaza Indonesia\",\"email\":\"store.pi@shoptulola.com\",\"role\":\"STORE_PIC\",\"is_active\":false}', '2026-10-29 08:55:46'),
(128, 3, 'user.created', 'App\\Models\\User', 15, NULL, '{\"name\":\"Tulola PIM 2\",\"email\":\"store.pim2@shoptulola.com\",\"role\":\"STORE_PIC\",\"is_active\":false}', '2026-10-29 08:56:38'),
(129, 3, 'user.created', 'App\\Models\\User', 16, NULL, '{\"name\":\"Store Jakarta Premium Outlet\",\"email\":\"store.jpo@shoptulola.com\",\"role\":\"STORE_PIC\",\"is_active\":false}', '2026-10-29 08:57:37'),
(130, 3, 'user.updated', 'App\\Models\\User', 6, '{\"name\":\"Store BIKU\",\"email\":\"store.biku@shoptulola.com\",\"role\":\"STORE_PIC\",\"is_active\":true}', '{\"name\":\"Tuloa Biku\",\"email\":\"store.biku@shoptulola.com\",\"role\":\"STORE_PIC\",\"is_active\":true}', '2026-10-29 08:58:22'),
(131, 3, 'user.updated', 'App\\Models\\User', 9, '{\"name\":\"Store Grand Indonesia\",\"email\":\"tulola.grandindo@shoptulola.com\",\"role\":\"STORE_PIC\",\"is_active\":false}', '{\"name\":\"Tulola Grand Indonesia\",\"email\":\"tulola.grandindo@shoptulola.com\",\"role\":\"STORE_PIC\",\"is_active\":false}', '2026-10-29 08:58:36'),
(132, 3, 'user.updated', 'App\\Models\\User', 7, '{\"name\":\"Store ICON\",\"email\":\"store.icon@shoptulola.com\",\"role\":\"STORE_PIC\",\"is_active\":true}', '{\"name\":\"Tulola Icon\",\"email\":\"store.icon@shoptulola.com\",\"role\":\"STORE_PIC\",\"is_active\":true}', '2026-10-29 08:58:47'),
(133, 3, 'user.updated', 'App\\Models\\User', 16, '{\"name\":\"Store Jakarta Premium Outlet\",\"email\":\"store.jpo@shoptulola.com\",\"role\":\"STORE_PIC\",\"is_active\":false}', '{\"name\":\"Tulola Jakarta Premium Outlet\",\"email\":\"store.jpo@shoptulola.com\",\"role\":\"STORE_PIC\",\"is_active\":false}', '2026-10-29 08:59:01'),
(134, 3, 'user.updated', 'App\\Models\\User', 13, '{\"name\":\"Store Kota Kasablanka\",\"email\":\"store.kokas@shoptulola.com\",\"role\":\"STORE_PIC\",\"is_active\":false}', '{\"name\":\"Tulola Kota Kasablanka\",\"email\":\"store.kokas@shoptulola.com\",\"role\":\"STORE_PIC\",\"is_active\":false}', '2026-10-29 08:59:13'),
(135, 3, 'user.updated', 'App\\Models\\User', 8, '{\"name\":\"Store MADE\",\"email\":\"store.bali@shoptulola.com\",\"role\":\"STORE_PIC\",\"is_active\":true}', '{\"name\":\"Tulola Made\",\"email\":\"store.bali@shoptulola.com\",\"role\":\"STORE_PIC\",\"is_active\":true}', '2026-10-29 08:59:23'),
(136, 3, 'user.updated', 'App\\Models\\User', 14, '{\"name\":\"Store Plaza Indonesia\",\"email\":\"store.pi@shoptulola.com\",\"role\":\"STORE_PIC\",\"is_active\":false}', '{\"name\":\"Tulola Plaza Indonesia\",\"email\":\"store.pi@shoptulola.com\",\"role\":\"STORE_PIC\",\"is_active\":false}', '2026-10-29 08:59:33'),
(137, 3, 'store.created', 'App\\Models\\Store', 10, NULL, '{\"code\":\"MADE\",\"name\":\"Tulola Made\",\"address\":\"Made\'s Warung Jl. Raya Seminyak Badung, Kuta, Bali 80361. Indonesia.\",\"is_active\":true}', '2026-10-29 09:00:31'),
(138, 3, 'store.user_assigned', 'App\\Models\\Store', 10, NULL, '{\"user_id\":8,\"is_pic\":true,\"is_active\":true}', '2026-10-29 09:00:31'),
(139, 3, 'store.created', 'App\\Models\\Store', 11, NULL, '{\"code\":\"ICON\",\"name\":\"Tulola Icon\",\"address\":\"Jl. Danau Tamblingan No.27, Sanur, Denpasar Selatan, Kota Denpasar, Bali 80228.\",\"is_active\":true}', '2026-10-29 09:01:05'),
(140, 3, 'store.user_assigned', 'App\\Models\\Store', 11, NULL, '{\"user_id\":7,\"is_pic\":true,\"is_active\":true}', '2026-10-29 09:01:05'),
(141, 3, 'store.created', 'App\\Models\\Store', 12, NULL, '{\"code\":\"BIKU\",\"name\":\"Tulola Biku\",\"address\":\"Jl. Taman Ganesha Gg. Bina No.888, Kerobokan Kelod, Kec. Kuta Utara, Kabupaten Badung, Bali 80361.\",\"is_active\":true}', '2026-10-29 09:01:50'),
(142, 3, 'store.user_assigned', 'App\\Models\\Store', 12, NULL, '{\"user_id\":6,\"is_pic\":true,\"is_active\":true}', '2026-10-29 09:01:50'),
(143, 3, 'user.updated', 'App\\Models\\User', 6, '{\"name\":\"Tuloa Biku\",\"email\":\"store.biku@shoptulola.com\",\"role\":\"STORE_PIC\",\"is_active\":true}', '{\"name\":\"Tulola Biku\",\"email\":\"store.biku@shoptulola.com\",\"role\":\"STORE_PIC\",\"is_active\":true}', '2026-10-29 09:02:07'),
(144, 3, 'store.created', 'App\\Models\\Store', 13, NULL, '{\"code\":\"GI\",\"name\":\"Grand Indonesia\",\"address\":\"Unit WM, West Mall Grand Indonesia, Lantai 1, Jl. M.H. Thamrin No.1 1-03A, RT.1\\/RW.5, Menteng, Kec. Menteng, Kota Jakarta Pusat, Daerah Khusus Ibukota Jakarta 10310\",\"is_active\":true}', '2026-10-29 09:03:40'),
(145, 3, 'store.user_assigned', 'App\\Models\\Store', 13, NULL, '{\"user_id\":9,\"is_pic\":true,\"is_active\":true}', '2026-10-29 09:03:40'),
(146, 3, 'store.created', 'App\\Models\\Store', 14, NULL, '{\"code\":\"SENAYAN\",\"name\":\"Plaza Senayan\",\"address\":\"Jalan Asia Afrika.8 Plaza Senayan Mall, 2nd floor, Unit 118c, RT.1\\/RW.3, Gelora, Kecamatan Tanah Abang, Kota Jakarta Pusat, Daerah Khusus Ibukota Jakarta 12220\",\"is_active\":true}', '2026-10-29 09:07:31'),
(147, 3, 'user.deleted', 'App\\Models\\User', 12, '{\"name\":\"Tulola Pacific Place\",\"email\":\"store.pp@shoptulola.com\",\"role\":\"STORE_PIC\",\"is_active\":true}', NULL, '2026-10-30 02:53:50'),
(148, 3, 'user.created', 'App\\Models\\User', 17, NULL, '{\"name\":\"Tulola Pacific Place\",\"email\":\"store.pp@shoptulola.com\",\"role\":\"STORE_PIC\",\"is_active\":false}', '2026-10-30 02:54:13'),
(149, 3, 'stock_standard.updated', 'App\\Models\\StoreStockStandard', 1, NULL, '{\"standard_quantity\":\"12\",\"min_quantity\":\"5\"}', '2026-10-30 06:44:59'),
(150, 3, 'stock_standard.updated', 'App\\Models\\StoreStockStandard', 1, '{\"standard_quantity\":12,\"min_quantity\":5}', '{\"standard_quantity\":\"12\",\"min_quantity\":\"5\"}', '2026-10-30 06:45:02'),
(151, 3, 'stock_standard.updated', 'App\\Models\\StoreStockStandard', 1, '{\"standard_quantity\":12,\"min_quantity\":5}', '{\"standard_quantity\":\"12\",\"min_quantity\":\"5\"}', '2026-10-30 06:45:04'),
(152, 3, 'stock_standard.updated', 'App\\Models\\StoreStockStandard', 2, NULL, '{\"standard_quantity\":\"60\",\"min_quantity\":\"10\"}', '2026-10-30 06:46:10'),
(153, 3, 'stock_standard.updated', 'App\\Models\\StoreStockStandard', 3, NULL, '{\"standard_quantity\":\"60\",\"min_quantity\":\"15\"}', '2026-10-30 06:47:10'),
(154, 3, 'stock_standard.updated', 'App\\Models\\StoreStockStandard', 4, NULL, '{\"standard_quantity\":\"12\",\"min_quantity\":\"8\"}', '2026-10-30 06:48:18'),
(155, 3, 'stock_standard.updated', 'App\\Models\\StoreStockStandard', 5, NULL, '{\"standard_quantity\":\"2\",\"min_quantity\":\"1\"}', '2026-10-30 06:51:54'),
(156, 3, 'stock_standard.updated', 'App\\Models\\StoreStockStandard', 6, NULL, '{\"standard_quantity\":\"12\",\"min_quantity\":\"3\"}', '2026-10-30 06:55:42'),
(157, 13, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 3, NULL, '{\"number\":\"REQ\\/KOKAS\\/2026\\/10\\/0001\",\"item_count\":10}', '2026-10-31 08:48:20'),
(158, 13, 'purchase_request.draft_updated', 'App\\Models\\PurchaseRequest', 3, NULL, '{\"number\":\"REQ\\/KOKAS\\/2026\\/10\\/0001\",\"item_count\":10}', '2026-10-31 08:48:51'),
(159, 11, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 4, NULL, '{\"number\":\"REQ\\/PS\\/2026\\/11\\/0001\",\"item_count\":5}', '2026-11-02 03:35:22'),
(160, 11, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 4, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-02 03:35:22'),
(161, 16, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 5, NULL, '{\"number\":\"REQ\\/JPO\\/2026\\/11\\/0001\",\"item_count\":1}', '2026-11-02 03:39:04'),
(162, 13, 'purchase_request.draft_updated', 'App\\Models\\PurchaseRequest', 3, NULL, '{\"number\":\"REQ\\/KOKAS\\/2026\\/10\\/0001\",\"item_count\":11}', '2026-11-02 03:44:47'),
(163, 13, 'purchase_request.draft_updated', 'App\\Models\\PurchaseRequest', 3, NULL, '{\"number\":\"REQ\\/KOKAS\\/2026\\/10\\/0001\",\"item_count\":11}', '2026-11-02 03:46:12'),
(164, 13, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 3, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-02 03:46:12'),
(165, 16, 'purchase_request.draft_updated', 'App\\Models\\PurchaseRequest', 5, NULL, '{\"number\":\"REQ\\/JPO\\/2026\\/11\\/0001\",\"item_count\":6}', '2026-11-02 04:00:55'),
(166, 16, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 5, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-02 04:00:55'),
(167, 10, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 6, NULL, '{\"number\":\"REQ\\/SC\\/2026\\/11\\/0001\",\"item_count\":3}', '2026-11-02 08:05:39'),
(168, 10, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 6, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-02 08:05:39'),
(169, 3, 'user.updated', 'App\\Models\\User', 4, '{\"name\":\"Najiyulloh Firdaus Alfani\",\"email\":\"firdausalfani@shoptulola.com\",\"role\":\"CENTRAL_ADMIN\",\"is_active\":true}', '{\"name\":\"Najiyulloh Firdaus Alfani\",\"email\":\"firdausalfani@shoptulola.com\",\"role\":\"STORE_PIC\",\"is_active\":true}', '2026-11-02 08:18:40'),
(170, 3, 'user.updated', 'App\\Models\\User', 4, '{\"name\":\"Najiyulloh Firdaus Alfani\",\"email\":\"firdausalfani@shoptulola.com\",\"role\":\"STORE_PIC\",\"is_active\":true}', '{\"name\":\"Tulola Sarinah\",\"email\":\"firdausalfani@shoptulola.com\",\"role\":\"STORE_PIC\",\"is_active\":true}', '2026-11-02 08:18:52'),
(171, 3, 'store.updated', 'App\\Models\\Store', 14, '{\"code\":\"SENAYAN\",\"name\":\"Plaza Senayan\",\"address\":\"Jalan Asia Afrika.8 Plaza Senayan Mall, 2nd floor, Unit 118c, RT.1\\/RW.3, Gelora, Kecamatan Tanah Abang, Kota Jakarta Pusat, Daerah Khusus Ibukota Jakarta 12220\",\"is_active\":true}', '{\"code\":\"SARINAH\",\"name\":\"Sarinah\",\"address\":\"Jalan Asia Afrika.8 Plaza Senayan Mall, 2nd floor, Unit 118c, RT.1\\/RW.3, Gelora, Kecamatan Tanah Abang, Kota Jakarta Pusat, Daerah Khusus Ibukota Jakarta 12220\",\"is_active\":true}', '2026-11-02 08:20:01'),
(172, 3, 'store.user_assigned', 'App\\Models\\Store', 14, NULL, '{\"user_id\":4,\"is_pic\":true,\"is_active\":true}', '2026-11-02 08:20:14'),
(173, 14, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 7, NULL, '{\"number\":\"REQ\\/PI\\/2026\\/11\\/0001\",\"item_count\":8}', '2026-11-02 08:47:06'),
(174, 14, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 7, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-02 08:47:06'),
(175, 3, 'user.deleted', 'App\\Models\\User', 17, '{\"name\":\"Tulola Pacific Place\",\"email\":\"store.pp@shoptulola.com\",\"role\":\"STORE_PIC\",\"is_active\":false}', NULL, '2026-11-02 09:03:09'),
(176, 3, 'user.created', 'App\\Models\\User', 18, NULL, '{\"name\":\"Tulola Pacific Place\",\"email\":\"store.pp@shoptulola.com\",\"role\":\"STORE_PIC\",\"is_active\":true}', '2026-11-02 09:03:32'),
(177, 18, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 8, NULL, '{\"number\":\"REQ\\/PP\\/2026\\/11\\/0001\",\"item_count\":6}', '2026-11-02 10:53:05'),
(178, 18, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 8, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-02 10:53:05'),
(179, 15, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 9, NULL, '{\"number\":\"REQ\\/PIM\\/2026\\/11\\/0001\",\"item_count\":10}', '2026-11-03 13:10:45'),
(180, 15, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 9, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-03 13:10:45'),
(181, 15, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 10, NULL, '{\"number\":\"REQ\\/PIM\\/2026\\/11\\/0002\",\"item_count\":1}', '2026-11-03 13:38:27'),
(182, 15, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 10, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-03 13:38:27'),
(183, 9, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 11, NULL, '{\"number\":\"REQ\\/GI\\/2026\\/11\\/0001\",\"item_count\":9}', '2026-11-03 14:24:10'),
(184, 9, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 11, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-03 14:24:10'),
(185, 9, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 12, NULL, '{\"number\":\"REQ\\/GI\\/2026\\/11\\/0002\",\"item_count\":9}', '2026-11-03 14:31:30'),
(186, 9, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 12, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-03 14:31:30'),
(187, 9, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 13, NULL, '{\"number\":\"REQ\\/GI\\/2026\\/11\\/0003\",\"item_count\":1}', '2026-11-03 14:35:15'),
(188, 9, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 13, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-03 14:35:15'),
(189, 9, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 14, NULL, '{\"number\":\"REQ\\/GI\\/2026\\/11\\/0004\",\"item_count\":1}', '2026-11-03 14:36:46'),
(190, 9, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 14, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-03 14:36:46'),
(191, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 4, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"27\":1,\"28\":1,\"29\":1,\"30\":2,\"31\":1}}', '2026-11-05 10:08:39'),
(192, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 4, NULL, '{\"number\":\"ORD\\/2026\\/11\\/0001\",\"purchase_request_id\":4,\"item_count\":5}', '2026-11-05 10:08:39'),
(193, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 5, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"55\":4,\"56\":4,\"57\":2,\"58\":0,\"59\":0,\"60\":0}}', '2026-11-05 10:09:09'),
(194, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 5, NULL, '{\"number\":\"ORD\\/2026\\/11\\/0002\",\"purchase_request_id\":5,\"item_count\":3}', '2026-11-05 10:09:09'),
(195, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 6, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"61\":1,\"62\":1,\"63\":0}}', '2026-11-05 10:09:24'),
(196, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 6, NULL, '{\"number\":\"ORD\\/2026\\/11\\/0003\",\"purchase_request_id\":6,\"item_count\":2}', '2026-11-05 10:09:24'),
(197, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 3, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"44\":1,\"45\":2,\"46\":0,\"47\":2,\"48\":1,\"49\":1,\"50\":1,\"51\":2,\"52\":1,\"53\":0,\"54\":0}}', '2026-11-05 10:28:34'),
(198, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 7, NULL, '{\"number\":\"ORD\\/2026\\/11\\/0004\",\"purchase_request_id\":3,\"item_count\":8}', '2026-11-05 10:28:34'),
(199, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 7, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"64\":0,\"65\":2,\"66\":1,\"67\":0,\"68\":2,\"69\":1,\"70\":1,\"71\":1}}', '2026-11-05 10:38:51'),
(200, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 8, NULL, '{\"number\":\"ORD\\/2026\\/11\\/0005\",\"purchase_request_id\":7,\"item_count\":6}', '2026-11-05 10:38:51'),
(201, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 8, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"72\":1,\"73\":1,\"74\":0,\"75\":1,\"76\":1,\"77\":0}}', '2026-11-05 10:42:42'),
(202, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 9, NULL, '{\"number\":\"ORD\\/2026\\/11\\/0006\",\"purchase_request_id\":8,\"item_count\":4}', '2026-11-05 10:42:42'),
(203, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 9, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"78\":0,\"79\":2,\"80\":0,\"81\":1,\"82\":3,\"83\":1,\"84\":1,\"85\":1,\"86\":0,\"87\":1}}', '2026-11-05 10:44:30'),
(204, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 10, NULL, '{\"number\":\"ORD\\/2026\\/11\\/0007\",\"purchase_request_id\":9,\"item_count\":7}', '2026-11-05 10:44:31'),
(205, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 10, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"88\":0}}', '2026-11-05 10:48:56'),
(206, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 11, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"89\":1,\"90\":0,\"91\":1,\"92\":0,\"93\":1,\"94\":0,\"95\":2,\"96\":1,\"97\":0}}', '2026-11-05 10:50:49'),
(207, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 11, NULL, '{\"number\":\"ORD\\/2026\\/11\\/0008\",\"purchase_request_id\":11,\"item_count\":5}', '2026-11-05 10:50:49'),
(208, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 13, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"107\":0}}', '2026-11-05 10:51:20'),
(209, 3, 'purchase_order.ordered', 'App\\Models\\PurchaseOrder', 4, '{\"status\":\"DRAFT\"}', '{\"status\":\"ORDERED\",\"notes\":null}', '2026-11-05 13:26:28'),
(210, 3, 'purchase_order.ordered', 'App\\Models\\PurchaseOrder', 5, '{\"status\":\"DRAFT\"}', '{\"status\":\"ORDERED\",\"notes\":null}', '2026-11-05 13:27:06'),
(211, 3, 'purchase_order.ordered', 'App\\Models\\PurchaseOrder', 6, '{\"status\":\"DRAFT\"}', '{\"status\":\"ORDERED\",\"notes\":null}', '2026-11-05 13:27:44'),
(212, 3, 'purchase_order.ordered', 'App\\Models\\PurchaseOrder', 7, '{\"status\":\"DRAFT\"}', '{\"status\":\"ORDERED\",\"notes\":null}', '2026-11-05 13:30:03'),
(213, 3, 'purchase_order.ordered', 'App\\Models\\PurchaseOrder', 8, '{\"status\":\"DRAFT\"}', '{\"status\":\"ORDERED\",\"notes\":null}', '2026-11-05 13:30:20'),
(214, 3, 'purchase_order.ordered', 'App\\Models\\PurchaseOrder', 9, '{\"status\":\"DRAFT\"}', '{\"status\":\"ORDERED\",\"notes\":null}', '2026-11-05 13:30:39'),
(215, 3, 'purchase_order.ordered', 'App\\Models\\PurchaseOrder', 11, '{\"status\":\"DRAFT\"}', '{\"status\":\"ORDERED\",\"notes\":null}', '2026-11-05 13:30:58'),
(216, 3, 'purchase_order.ordered', 'App\\Models\\PurchaseOrder', 10, '{\"status\":\"DRAFT\"}', '{\"status\":\"ORDERED\",\"notes\":null}', '2026-11-05 13:31:18'),
(217, 10, 'purchase_order.completed', 'App\\Models\\PurchaseOrder', 6, '{\"status\":\"ORDERED\"}', '{\"status\":\"COMPLETED\",\"notes\":\"Penerimaan toko dikonfirmasi.\"}', '2026-11-06 05:46:35'),
(218, 10, 'receipt.confirmed', 'App\\Models\\Receipt', 5, NULL, '{\"number\":\"RCV\\/SC\\/2026\\/11\\/0001\",\"purchase_order_id\":6,\"store_id\":4,\"item_count\":2}', '2026-11-06 05:46:35'),
(219, 11, 'purchase_order.completed', 'App\\Models\\PurchaseOrder', 4, '{\"status\":\"ORDERED\"}', '{\"status\":\"COMPLETED\",\"notes\":\"Penerimaan toko dikonfirmasi.\"}', '2026-11-06 07:00:20'),
(220, 11, 'receipt.confirmed', 'App\\Models\\Receipt', 6, NULL, '{\"number\":\"RCV\\/PS\\/2026\\/11\\/0001\",\"purchase_order_id\":4,\"store_id\":6,\"item_count\":5}', '2026-11-06 07:00:20'),
(221, 18, 'purchase_order.completed', 'App\\Models\\PurchaseOrder', 9, '{\"status\":\"ORDERED\"}', '{\"status\":\"COMPLETED\",\"notes\":\"Penerimaan toko dikonfirmasi.\"}', '2026-11-06 08:16:30'),
(222, 18, 'receipt.confirmed', 'App\\Models\\Receipt', 7, NULL, '{\"number\":\"RCV\\/PP\\/2026\\/11\\/0001\",\"purchase_order_id\":9,\"store_id\":2,\"item_count\":4}', '2026-11-06 08:16:30'),
(223, 13, 'purchase_order.completed', 'App\\Models\\PurchaseOrder', 7, '{\"status\":\"ORDERED\"}', '{\"status\":\"COMPLETED\",\"notes\":\"Penerimaan toko dikonfirmasi.\"}', '2026-11-06 08:18:03'),
(224, 13, 'receipt.confirmed', 'App\\Models\\Receipt', 8, NULL, '{\"number\":\"RCV\\/KOKAS\\/2026\\/11\\/0001\",\"purchase_order_id\":7,\"store_id\":9,\"item_count\":8}', '2026-11-06 08:18:03'),
(225, 15, 'purchase_order.completed', 'App\\Models\\PurchaseOrder', 10, '{\"status\":\"ORDERED\"}', '{\"status\":\"COMPLETED\",\"notes\":\"Penerimaan toko dikonfirmasi.\"}', '2026-11-06 08:55:20'),
(226, 15, 'receipt.confirmed', 'App\\Models\\Receipt', 9, NULL, '{\"number\":\"RCV\\/PIM\\/2026\\/11\\/0001\",\"purchase_order_id\":10,\"store_id\":5,\"item_count\":7}', '2026-11-06 08:55:20'),
(227, 9, 'purchase_order.completed', 'App\\Models\\PurchaseOrder', 11, '{\"status\":\"ORDERED\"}', '{\"status\":\"COMPLETED\",\"notes\":\"Penerimaan toko dikonfirmasi.\"}', '2026-11-06 09:08:24'),
(228, 9, 'receipt.confirmed', 'App\\Models\\Receipt', 10, NULL, '{\"number\":\"RCV\\/GI\\/2026\\/11\\/0001\",\"purchase_order_id\":11,\"store_id\":13,\"item_count\":5}', '2026-11-06 09:08:24'),
(229, 16, 'purchase_order.partially_received', 'App\\Models\\PurchaseOrder', 5, '{\"status\":\"ORDERED\"}', '{\"status\":\"PARTIALLY_RECEIVED\",\"notes\":\"Penerimaan toko dikonfirmasi.\"}', '2026-11-06 12:16:19'),
(230, 16, 'receipt.confirmed', 'App\\Models\\Receipt', 11, NULL, '{\"number\":\"RCV\\/JPO\\/2026\\/11\\/0001\",\"purchase_order_id\":5,\"store_id\":8,\"item_count\":3}', '2026-11-06 12:16:19');
INSERT INTO `activity_logs` (`id`, `actor_id`, `action`, `entity_type`, `entity_id`, `old_values`, `new_values`, `created_at`) VALUES
(231, 14, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 15, NULL, '{\"number\":\"REQ\\/PI\\/2026\\/11\\/0002\",\"item_count\":7}', '2026-11-08 07:37:09'),
(232, 14, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 15, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-08 07:37:09'),
(233, 13, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 16, NULL, '{\"number\":\"REQ\\/KOKAS\\/2026\\/11\\/0001\",\"item_count\":3}', '2026-11-08 11:04:52'),
(234, 18, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 17, NULL, '{\"number\":\"REQ\\/PP\\/2026\\/11\\/0002\",\"item_count\":4}', '2026-11-09 03:46:19'),
(235, 18, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 17, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-09 03:46:19'),
(236, 3, 'stock_standard.updated', 'App\\Models\\StoreStockStandard', 7, NULL, '{\"standard_quantity\":\"0\",\"min_quantity\":\"10\"}', '2026-11-09 03:52:47'),
(237, 3, 'stock_standard.updated', 'App\\Models\\StoreStockStandard', 8, NULL, '{\"standard_quantity\":\"0\",\"min_quantity\":\"1\"}', '2026-11-09 03:53:21'),
(238, 3, 'stock_standard.updated', 'App\\Models\\StoreStockStandard', 2, '{\"standard_quantity\":60,\"min_quantity\":10}', '{\"standard_quantity\":\"32\",\"min_quantity\":\"5\"}', '2026-11-09 03:57:36'),
(239, 3, 'stock_standard.updated', 'App\\Models\\StoreStockStandard', 3, '{\"standard_quantity\":60,\"min_quantity\":15}', '{\"standard_quantity\":\"30\",\"min_quantity\":\"15\"}', '2026-11-09 04:02:55'),
(240, 3, 'stock_standard.updated', 'App\\Models\\StoreStockStandard', 8, '{\"standard_quantity\":0,\"min_quantity\":1}', '{\"standard_quantity\":\"5\",\"min_quantity\":\"1\"}', '2026-11-09 04:03:26'),
(241, 3, 'stock_standard.updated', 'App\\Models\\StoreStockStandard', 9, NULL, '{\"standard_quantity\":\"9\",\"min_quantity\":\"2\"}', '2026-11-09 04:04:30'),
(242, 3, 'stock_standard.updated', 'App\\Models\\StoreStockStandard', 9, '{\"standard_quantity\":9,\"min_quantity\":2}', '{\"standard_quantity\":\"5\",\"min_quantity\":\"2\"}', '2026-11-09 04:04:36'),
(243, 3, 'stock_standard.updated', 'App\\Models\\StoreStockStandard', 10, NULL, '{\"standard_quantity\":\"5\",\"min_quantity\":\"2\"}', '2026-11-09 04:05:03'),
(244, 11, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 18, NULL, '{\"number\":\"REQ\\/PS\\/2026\\/11\\/0002\",\"item_count\":2}', '2026-11-09 04:07:22'),
(245, 11, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 18, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-09 04:07:22'),
(246, 3, 'item.updated', 'App\\Models\\Item', 91, '{\"sku\":\"ATK-PLASTIK-SAMPAH-60-80\",\"name\":\"Plastik sampah 60 x 80\",\"item_category_id\":4,\"unit_id\":1,\"cost_price\":null,\"is_active\":true}', '{\"sku\":\"CLN-PLASTIK-SAMPAH-60-80\",\"name\":\"Plastik sampah 60 x 80\",\"item_category_id\":\"2\",\"unit_id\":\"1\",\"cost_price\":null,\"is_active\":true}', '2026-11-09 04:08:50'),
(247, 3, 'item.updated', 'App\\Models\\Item', 89, '{\"sku\":\"CLN-PLASTIK-SAMPAH-60-100\",\"name\":\"Plastik sampah besar 60 x 100\",\"item_category_id\":2,\"unit_id\":3,\"cost_price\":null,\"is_active\":true}', '{\"sku\":\"CLN-PLASTIK-SAMPAH-60-50\",\"name\":\"Plastik sampah besar 60 x 50\",\"item_category_id\":\"2\",\"unit_id\":\"3\",\"cost_price\":null,\"is_active\":true}', '2026-11-09 04:09:18'),
(248, 3, 'item.deleted', 'App\\Models\\Item', 76, '{\"sku\":\"CLN-PLASTIK-SAMPAH-50-60\",\"name\":\"Plastik sampah sedang 50x60\",\"item_category_id\":2,\"unit_id\":3,\"cost_price\":null,\"min_stock\":null,\"target_stock\":null,\"is_active\":true}', NULL, '2026-11-09 04:09:51'),
(249, 3, 'stock_standard.updated', 'App\\Models\\StoreStockStandard', 4, '{\"standard_quantity\":12,\"min_quantity\":8}', '{\"standard_quantity\":\"5\",\"min_quantity\":\"3\"}', '2026-11-09 04:11:59'),
(250, 15, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 19, NULL, '{\"number\":\"REQ\\/PIM\\/2026\\/11\\/0003\",\"item_count\":6}', '2026-11-09 04:19:21'),
(251, 15, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 19, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-09 04:19:21'),
(252, 10, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 20, NULL, '{\"number\":\"REQ\\/SC\\/2026\\/11\\/0002\",\"item_count\":4}', '2026-11-09 04:23:11'),
(253, 10, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 20, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-09 04:23:11'),
(254, 13, 'purchase_request.draft_updated', 'App\\Models\\PurchaseRequest', 16, NULL, '{\"number\":\"REQ\\/KOKAS\\/2026\\/11\\/0001\",\"item_count\":4}', '2026-11-09 04:30:56'),
(255, 13, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 16, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-09 04:30:56'),
(256, 4, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 21, NULL, '{\"number\":\"REQ\\/SARINAH\\/2026\\/11\\/0001\",\"item_count\":7}', '2026-11-09 04:41:13'),
(257, 4, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 21, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-09 04:41:13'),
(258, 9, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 22, NULL, '{\"number\":\"REQ\\/GI\\/2026\\/11\\/0005\",\"item_count\":2}', '2026-11-09 06:55:25'),
(259, 9, 'purchase_request.draft_updated', 'App\\Models\\PurchaseRequest', 22, NULL, '{\"number\":\"REQ\\/GI\\/2026\\/11\\/0005\",\"item_count\":14}', '2026-11-09 07:08:01'),
(260, 9, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 22, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-09 07:08:01'),
(261, 6, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 23, NULL, '{\"number\":\"REQ\\/BIKU\\/2026\\/11\\/0001\",\"item_count\":14}', '2026-11-09 07:42:57'),
(262, 6, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 24, NULL, '{\"number\":\"REQ\\/BIKU\\/2026\\/11\\/0002\",\"item_count\":14}', '2026-11-09 07:43:16'),
(263, 6, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 24, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-09 07:43:16'),
(264, 14, 'purchase_order.partially_received', 'App\\Models\\PurchaseOrder', 8, '{\"status\":\"ORDERED\"}', '{\"status\":\"PARTIALLY_RECEIVED\",\"notes\":\"Penerimaan toko dikonfirmasi.\"}', '2026-11-12 07:11:24'),
(265, 14, 'receipt.confirmed', 'App\\Models\\Receipt', 12, NULL, '{\"number\":\"RCV\\/PI\\/2026\\/11\\/0001\",\"purchase_order_id\":8,\"store_id\":7,\"item_count\":6}', '2026-11-12 07:11:24'),
(266, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 15, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"109\":2,\"110\":2,\"111\":1,\"112\":2,\"113\":0,\"114\":1,\"115\":1}}', '2026-11-12 09:09:44'),
(267, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 12, NULL, '{\"number\":\"ORD\\/2026\\/11\\/0009\",\"purchase_request_id\":15,\"item_count\":6}', '2026-11-12 09:09:44'),
(268, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 16, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"135\":1,\"136\":1,\"137\":1,\"138\":1}}', '2026-11-12 09:10:16'),
(269, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 13, NULL, '{\"number\":\"ORD\\/2026\\/11\\/0010\",\"purchase_request_id\":16,\"item_count\":4}', '2026-11-12 09:10:16'),
(270, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 17, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"119\":1,\"120\":1,\"121\":1,\"122\":1}}', '2026-11-12 09:11:23'),
(271, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 14, NULL, '{\"number\":\"ORD\\/2026\\/11\\/0011\",\"purchase_request_id\":17,\"item_count\":4}', '2026-11-12 09:11:23'),
(272, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 18, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"123\":1,\"124\":2}}', '2026-11-12 09:11:37'),
(273, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 15, NULL, '{\"number\":\"ORD\\/2026\\/11\\/0012\",\"purchase_request_id\":18,\"item_count\":2}', '2026-11-12 09:11:37'),
(274, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 19, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"125\":1,\"126\":2,\"127\":2,\"128\":1,\"129\":2,\"130\":1}}', '2026-11-12 09:12:00'),
(275, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 16, NULL, '{\"number\":\"ORD\\/2026\\/11\\/0013\",\"purchase_request_id\":19,\"item_count\":6}', '2026-11-12 09:12:00'),
(276, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 20, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"131\":1,\"132\":1,\"133\":2,\"134\":1}}', '2026-11-12 09:12:17'),
(277, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 17, NULL, '{\"number\":\"ORD\\/2026\\/11\\/0014\",\"purchase_request_id\":20,\"item_count\":4}', '2026-11-12 09:12:17'),
(278, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 21, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"139\":1,\"140\":1,\"141\":1,\"142\":2,\"143\":1,\"144\":1,\"145\":0}}', '2026-11-12 09:12:51'),
(279, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 18, NULL, '{\"number\":\"ORD\\/2026\\/11\\/0015\",\"purchase_request_id\":21,\"item_count\":6}', '2026-11-12 09:12:51'),
(280, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 22, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"148\":1,\"149\":1,\"150\":2,\"151\":2,\"152\":1,\"153\":2,\"154\":1,\"155\":2,\"156\":1,\"157\":3,\"158\":2,\"159\":1,\"160\":3,\"161\":1}}', '2026-11-12 09:13:23'),
(281, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 19, NULL, '{\"number\":\"ORD\\/2026\\/11\\/0016\",\"purchase_request_id\":22,\"item_count\":14}', '2026-11-12 09:13:23'),
(282, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 24, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"176\":1,\"177\":2,\"178\":3,\"179\":6,\"180\":1,\"181\":1,\"182\":1,\"183\":2,\"184\":1,\"185\":1,\"186\":2,\"187\":0,\"188\":0,\"189\":2}}', '2026-11-12 09:14:09'),
(283, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 20, NULL, '{\"number\":\"ORD\\/2026\\/11\\/0017\",\"purchase_request_id\":24,\"item_count\":12}', '2026-11-12 09:14:09'),
(284, 3, 'purchase_order.created_from_bank', 'App\\Models\\PurchaseOrder', 21, NULL, '{\"number\":\"ORD\\/2026\\/11\\/0018\",\"store_id\":8,\"item_count\":2}', '2026-11-12 09:47:33'),
(285, 3, 'purchase_order.created_from_bank', 'App\\Models\\PurchaseOrder', 22, NULL, '{\"number\":\"ORD\\/2026\\/11\\/0019\",\"store_id\":4,\"item_count\":1}', '2026-11-12 09:47:33'),
(286, 3, 'purchase_order.created_from_bank', 'App\\Models\\PurchaseOrder', 23, NULL, '{\"number\":\"ORD\\/2026\\/11\\/0020\",\"store_id\":2,\"item_count\":1}', '2026-11-12 09:47:33'),
(287, 3, 'purchase_order.ordered', 'App\\Models\\PurchaseOrder', 23, '{\"status\":\"DRAFT\"}', '{\"status\":\"ORDERED\",\"notes\":null}', '2026-11-14 02:12:37'),
(288, 3, 'purchase_order.ordered', 'App\\Models\\PurchaseOrder', 22, '{\"status\":\"DRAFT\"}', '{\"status\":\"ORDERED\",\"notes\":null}', '2026-11-14 02:12:58'),
(289, 3, 'purchase_order.ordered', 'App\\Models\\PurchaseOrder', 20, '{\"status\":\"DRAFT\"}', '{\"status\":\"ORDERED\",\"notes\":null}', '2026-11-14 02:13:27'),
(290, 3, 'purchase_order.ordered', 'App\\Models\\PurchaseOrder', 12, '{\"status\":\"DRAFT\"}', '{\"status\":\"ORDERED\",\"notes\":null}', '2026-11-14 02:15:07'),
(291, 3, 'purchase_order.ordered', 'App\\Models\\PurchaseOrder', 13, '{\"status\":\"DRAFT\"}', '{\"status\":\"ORDERED\",\"notes\":null}', '2026-11-14 02:15:40'),
(292, 3, 'purchase_order.ordered', 'App\\Models\\PurchaseOrder', 14, '{\"status\":\"DRAFT\"}', '{\"status\":\"ORDERED\",\"notes\":null}', '2026-11-14 02:15:58'),
(293, 3, 'purchase_order.ordered', 'App\\Models\\PurchaseOrder', 15, '{\"status\":\"DRAFT\"}', '{\"status\":\"ORDERED\",\"notes\":null}', '2026-11-14 02:16:14'),
(294, 3, 'purchase_order.ordered', 'App\\Models\\PurchaseOrder', 16, '{\"status\":\"DRAFT\"}', '{\"status\":\"ORDERED\",\"notes\":null}', '2026-11-14 02:16:28'),
(295, 3, 'purchase_order.ordered', 'App\\Models\\PurchaseOrder', 17, '{\"status\":\"DRAFT\"}', '{\"status\":\"ORDERED\",\"notes\":null}', '2026-11-14 02:16:56'),
(296, 3, 'purchase_order.ordered', 'App\\Models\\PurchaseOrder', 18, '{\"status\":\"DRAFT\"}', '{\"status\":\"ORDERED\",\"notes\":null}', '2026-11-14 02:17:15'),
(297, 3, 'purchase_order.ordered', 'App\\Models\\PurchaseOrder', 19, '{\"status\":\"DRAFT\"}', '{\"status\":\"ORDERED\",\"notes\":null}', '2026-11-14 02:17:30'),
(298, 11, 'purchase_order.completed', 'App\\Models\\PurchaseOrder', 15, '{\"status\":\"ORDERED\"}', '{\"status\":\"COMPLETED\",\"notes\":\"Penerimaan toko dikonfirmasi.\"}', '2026-11-14 03:29:03'),
(299, 11, 'receipt.confirmed', 'App\\Models\\Receipt', 13, NULL, '{\"number\":\"RCV\\/PS\\/2026\\/11\\/0002\",\"purchase_order_id\":15,\"store_id\":6,\"item_count\":2}', '2026-11-14 03:29:03'),
(300, 14, 'purchase_order.partially_received', 'App\\Models\\PurchaseOrder', 12, '{\"status\":\"ORDERED\"}', '{\"status\":\"PARTIALLY_RECEIVED\",\"notes\":\"Penerimaan toko dikonfirmasi.\"}', '2026-11-14 04:30:52'),
(301, 14, 'receipt.confirmed', 'App\\Models\\Receipt', 14, NULL, '{\"number\":\"RCV\\/PI\\/2026\\/11\\/0002\",\"purchase_order_id\":12,\"store_id\":7,\"item_count\":1}', '2026-11-14 04:30:52'),
(302, 14, 'purchase_order.completed', 'App\\Models\\PurchaseOrder', 12, '{\"status\":\"PARTIALLY_RECEIVED\"}', '{\"status\":\"COMPLETED\",\"notes\":\"Penerimaan toko dikonfirmasi.\"}', '2026-11-14 04:33:56'),
(303, 14, 'receipt.confirmed', 'App\\Models\\Receipt', 15, NULL, '{\"number\":\"RCV\\/PI\\/2026\\/11\\/0003\",\"purchase_order_id\":12,\"store_id\":7,\"item_count\":5}', '2026-11-14 04:33:56'),
(304, 13, 'purchase_order.completed', 'App\\Models\\PurchaseOrder', 13, '{\"status\":\"ORDERED\"}', '{\"status\":\"COMPLETED\",\"notes\":\"Penerimaan toko dikonfirmasi.\"}', '2026-11-14 05:39:37'),
(305, 13, 'receipt.confirmed', 'App\\Models\\Receipt', 16, NULL, '{\"number\":\"RCV\\/KOKAS\\/2026\\/11\\/0002\",\"purchase_order_id\":13,\"store_id\":9,\"item_count\":4}', '2026-11-14 05:39:37'),
(306, 15, 'purchase_order.completed', 'App\\Models\\PurchaseOrder', 16, '{\"status\":\"ORDERED\"}', '{\"status\":\"COMPLETED\",\"notes\":\"Penerimaan toko dikonfirmasi.\"}', '2026-11-14 06:49:47'),
(307, 15, 'receipt.confirmed', 'App\\Models\\Receipt', 17, NULL, '{\"number\":\"RCV\\/PIM\\/2026\\/11\\/0002\",\"purchase_order_id\":16,\"store_id\":5,\"item_count\":6}', '2026-11-14 06:49:47'),
(308, 18, 'purchase_order.completed', 'App\\Models\\PurchaseOrder', 14, '{\"status\":\"ORDERED\"}', '{\"status\":\"COMPLETED\",\"notes\":\"Penerimaan toko dikonfirmasi.\"}', '2026-11-14 08:03:15'),
(309, 18, 'receipt.confirmed', 'App\\Models\\Receipt', 18, NULL, '{\"number\":\"RCV\\/PP\\/2026\\/11\\/0002\",\"purchase_order_id\":14,\"store_id\":2,\"item_count\":4}', '2026-11-14 08:03:15'),
(310, 18, 'purchase_order.completed', 'App\\Models\\PurchaseOrder', 23, '{\"status\":\"ORDERED\"}', '{\"status\":\"COMPLETED\",\"notes\":\"Penerimaan toko dikonfirmasi.\"}', '2026-11-14 08:08:10'),
(311, 18, 'receipt.confirmed', 'App\\Models\\Receipt', 19, NULL, '{\"number\":\"RCV\\/PP\\/2026\\/11\\/0003\",\"purchase_order_id\":23,\"store_id\":2,\"item_count\":1}', '2026-11-14 08:08:10'),
(312, 10, 'purchase_order.completed', 'App\\Models\\PurchaseOrder', 22, '{\"status\":\"ORDERED\"}', '{\"status\":\"COMPLETED\",\"notes\":\"Penerimaan toko dikonfirmasi.\"}', '2026-11-15 04:50:45'),
(313, 10, 'receipt.confirmed', 'App\\Models\\Receipt', 20, NULL, '{\"number\":\"RCV\\/SC\\/2026\\/11\\/0002\",\"purchase_order_id\":22,\"store_id\":4,\"item_count\":1}', '2026-11-15 04:50:45'),
(314, 10, 'purchase_order.completed', 'App\\Models\\PurchaseOrder', 17, '{\"status\":\"ORDERED\"}', '{\"status\":\"COMPLETED\",\"notes\":\"Penerimaan toko dikonfirmasi.\"}', '2026-11-15 04:51:39'),
(315, 10, 'receipt.confirmed', 'App\\Models\\Receipt', 21, NULL, '{\"number\":\"RCV\\/SC\\/2026\\/11\\/0003\",\"purchase_order_id\":17,\"store_id\":4,\"item_count\":4}', '2026-11-15 04:51:39'),
(316, 13, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 25, NULL, '{\"number\":\"REQ\\/KOKAS\\/2026\\/11\\/0002\",\"item_count\":3}', '2026-11-15 06:05:01'),
(317, 4, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 26, NULL, '{\"number\":\"REQ\\/SARINAH\\/2026\\/11\\/0002\",\"item_count\":8}', '2026-11-15 12:49:07'),
(318, 4, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 26, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-15 12:49:07'),
(319, 16, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 27, NULL, '{\"number\":\"REQ\\/JPO\\/2026\\/11\\/0002\",\"item_count\":10}', '2026-11-16 03:10:51'),
(320, 16, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 27, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-16 03:10:51'),
(321, 13, 'purchase_request.draft_updated', 'App\\Models\\PurchaseRequest', 25, NULL, '{\"number\":\"REQ\\/KOKAS\\/2026\\/11\\/0002\",\"item_count\":4}', '2026-11-16 04:41:47'),
(322, 13, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 25, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-16 04:41:47'),
(323, 11, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 28, NULL, '{\"number\":\"REQ\\/PS\\/2026\\/11\\/0003\",\"item_count\":6}', '2026-11-16 05:06:10'),
(324, 11, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 28, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-16 05:06:10'),
(325, 15, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 29, NULL, '{\"number\":\"REQ\\/PIM\\/2026\\/11\\/0004\",\"item_count\":11}', '2026-11-16 05:54:53'),
(326, 15, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 29, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-16 05:54:53'),
(327, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 25, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"211\":2,\"212\":1,\"213\":1,\"214\":1}}', '2026-11-16 06:20:33'),
(328, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 24, NULL, '{\"number\":\"ORD\\/2026\\/11\\/0021\",\"purchase_request_id\":25,\"item_count\":4}', '2026-11-16 06:20:33'),
(329, 18, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 30, NULL, '{\"number\":\"REQ\\/PP\\/2026\\/11\\/0003\",\"item_count\":7}', '2026-11-16 06:50:12'),
(330, 18, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 30, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-16 06:50:12'),
(331, 9, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 31, NULL, '{\"number\":\"REQ\\/GI\\/2026\\/11\\/0006\",\"item_count\":9}', '2026-11-16 09:19:48'),
(332, 9, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 31, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-16 09:19:48'),
(333, 18, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 32, NULL, '{\"number\":\"REQ\\/PP\\/2026\\/11\\/0004\",\"item_count\":2}', '2026-11-16 11:35:16'),
(334, 18, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 32, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-16 11:35:16'),
(335, 10, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 33, NULL, '{\"number\":\"REQ\\/SC\\/2026\\/11\\/0003\",\"item_count\":6}', '2026-11-16 13:34:09'),
(336, 10, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 33, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-16 13:34:09'),
(337, 8, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 34, NULL, '{\"number\":\"REQ\\/MADE\\/2026\\/11\\/0001\",\"item_count\":12}', '2026-11-17 03:17:45'),
(338, 8, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 34, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-17 03:17:45'),
(339, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 26, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"193\":2,\"194\":0,\"195\":2,\"196\":2,\"197\":1,\"198\":1,\"199\":1,\"200\":0}}', '2026-11-19 04:32:58'),
(340, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 25, NULL, '{\"number\":\"ORD\\/2026\\/11\\/0022\",\"purchase_request_id\":26,\"item_count\":6}', '2026-11-19 04:32:58'),
(341, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 27, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"201\":2,\"202\":1,\"203\":4,\"204\":4,\"205\":1,\"206\":2,\"207\":1,\"208\":0,\"209\":1,\"210\":1}}', '2026-11-19 04:40:35'),
(342, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 26, NULL, '{\"number\":\"ORD\\/2026\\/11\\/0023\",\"purchase_request_id\":27,\"item_count\":9}', '2026-11-19 04:40:35'),
(343, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 28, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"215\":1,\"216\":2,\"217\":3,\"218\":2,\"219\":2,\"220\":1}}', '2026-11-19 04:40:49'),
(344, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 27, NULL, '{\"number\":\"ORD\\/2026\\/11\\/0024\",\"purchase_request_id\":28,\"item_count\":6}', '2026-11-19 04:40:50'),
(345, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 29, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"221\":1,\"222\":2,\"223\":1,\"224\":2,\"225\":1,\"226\":2,\"227\":1,\"228\":2,\"229\":2,\"230\":2,\"231\":0}}', '2026-11-19 04:41:06'),
(346, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 28, NULL, '{\"number\":\"ORD\\/2026\\/11\\/0025\",\"purchase_request_id\":29,\"item_count\":10}', '2026-11-19 04:41:06'),
(347, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 30, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"232\":1,\"233\":2,\"234\":1,\"235\":1,\"236\":1,\"237\":1,\"238\":2}}', '2026-11-19 04:41:36'),
(348, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 29, NULL, '{\"number\":\"ORD\\/2026\\/11\\/0026\",\"purchase_request_id\":30,\"item_count\":7}', '2026-11-19 04:41:36'),
(349, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 31, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"239\":3,\"240\":1,\"241\":2,\"242\":1,\"243\":1,\"244\":1,\"245\":1,\"246\":0,\"247\":1}}', '2026-11-19 04:42:01'),
(350, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 30, NULL, '{\"number\":\"ORD\\/2026\\/11\\/0027\",\"purchase_request_id\":31,\"item_count\":8}', '2026-11-19 04:42:01'),
(351, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 32, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"248\":0,\"249\":0}}', '2026-11-19 04:42:20'),
(352, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 33, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"250\":1,\"251\":2,\"252\":1,\"253\":1,\"254\":1,\"255\":2}}', '2026-11-19 04:42:37'),
(353, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 31, NULL, '{\"number\":\"ORD\\/2026\\/11\\/0028\",\"purchase_request_id\":33,\"item_count\":6}', '2026-11-19 04:42:37'),
(354, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 34, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"256\":7,\"257\":2,\"258\":3,\"259\":3,\"260\":2,\"261\":2,\"262\":0,\"263\":0,\"264\":0,\"265\":0,\"266\":1,\"267\":1}}', '2026-11-19 04:43:22'),
(355, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 32, NULL, '{\"number\":\"ORD\\/2026\\/11\\/0029\",\"purchase_request_id\":34,\"item_count\":8}', '2026-11-19 04:43:23'),
(356, 3, 'purchase_order.ordered', 'App\\Models\\PurchaseOrder', 32, '{\"status\":\"DRAFT\"}', '{\"status\":\"ORDERED\",\"notes\":null}', '2026-11-20 08:15:25'),
(357, 3, 'purchase_order.ordered', 'App\\Models\\PurchaseOrder', 30, '{\"status\":\"DRAFT\"}', '{\"status\":\"ORDERED\",\"notes\":null}', '2026-11-20 08:16:02'),
(358, 3, 'purchase_order.ordered', 'App\\Models\\PurchaseOrder', 31, '{\"status\":\"DRAFT\"}', '{\"status\":\"ORDERED\",\"notes\":null}', '2026-11-20 08:16:20'),
(359, 3, 'purchase_order.ordered', 'App\\Models\\PurchaseOrder', 29, '{\"status\":\"DRAFT\"}', '{\"status\":\"ORDERED\",\"notes\":null}', '2026-11-20 08:16:49'),
(360, 3, 'purchase_order.ordered', 'App\\Models\\PurchaseOrder', 28, '{\"status\":\"DRAFT\"}', '{\"status\":\"ORDERED\",\"notes\":null}', '2026-11-20 08:17:02'),
(361, 3, 'purchase_order.ordered', 'App\\Models\\PurchaseOrder', 27, '{\"status\":\"DRAFT\"}', '{\"status\":\"ORDERED\",\"notes\":null}', '2026-11-20 08:17:17'),
(362, 3, 'purchase_order.ordered', 'App\\Models\\PurchaseOrder', 26, '{\"status\":\"DRAFT\"}', '{\"status\":\"ORDERED\",\"notes\":null}', '2026-11-20 08:17:30'),
(363, 3, 'purchase_order.ordered', 'App\\Models\\PurchaseOrder', 25, '{\"status\":\"DRAFT\"}', '{\"status\":\"ORDERED\",\"notes\":null}', '2026-11-20 08:17:46'),
(364, 3, 'purchase_order.ordered', 'App\\Models\\PurchaseOrder', 24, '{\"status\":\"DRAFT\"}', '{\"status\":\"ORDERED\",\"notes\":null}', '2026-11-20 08:18:00'),
(365, 3, 'purchase_order.ordered', 'App\\Models\\PurchaseOrder', 21, '{\"status\":\"DRAFT\"}', '{\"status\":\"ORDERED\",\"notes\":null}', '2026-11-20 08:18:12'),
(366, 11, 'purchase_order.completed', 'App\\Models\\PurchaseOrder', 27, '{\"status\":\"ORDERED\"}', '{\"status\":\"COMPLETED\",\"notes\":\"Penerimaan toko dikonfirmasi.\"}', '2026-11-20 08:35:35'),
(367, 11, 'receipt.confirmed', 'App\\Models\\Receipt', 22, NULL, '{\"number\":\"RCV\\/PS\\/2026\\/11\\/0003\",\"purchase_order_id\":27,\"store_id\":6,\"item_count\":6}', '2026-11-20 08:35:35'),
(368, 18, 'purchase_order.completed', 'App\\Models\\PurchaseOrder', 29, '{\"status\":\"ORDERED\"}', '{\"status\":\"COMPLETED\",\"notes\":\"Penerimaan toko dikonfirmasi.\"}', '2026-11-20 08:36:30'),
(369, 18, 'receipt.confirmed', 'App\\Models\\Receipt', 23, NULL, '{\"number\":\"RCV\\/PP\\/2026\\/11\\/0004\",\"purchase_order_id\":29,\"store_id\":2,\"item_count\":7}', '2026-11-20 08:36:30'),
(370, 13, 'purchase_order.completed', 'App\\Models\\PurchaseOrder', 24, '{\"status\":\"ORDERED\"}', '{\"status\":\"COMPLETED\",\"notes\":\"Penerimaan toko dikonfirmasi.\"}', '2026-11-20 09:33:36'),
(371, 13, 'receipt.confirmed', 'App\\Models\\Receipt', 24, NULL, '{\"number\":\"RCV\\/KOKAS\\/2026\\/11\\/0003\",\"purchase_order_id\":24,\"store_id\":9,\"item_count\":4}', '2026-11-20 09:33:36'),
(372, 9, 'purchase_order.partially_received', 'App\\Models\\PurchaseOrder', 30, '{\"status\":\"ORDERED\"}', '{\"status\":\"PARTIALLY_RECEIVED\",\"notes\":\"Penerimaan toko dikonfirmasi.\"}', '2026-11-20 11:30:00'),
(373, 9, 'receipt.confirmed', 'App\\Models\\Receipt', 25, NULL, '{\"number\":\"RCV\\/GI\\/2026\\/11\\/0002\",\"purchase_order_id\":30,\"store_id\":13,\"item_count\":8}', '2026-11-20 11:30:00'),
(374, 10, 'purchase_order.completed', 'App\\Models\\PurchaseOrder', 31, '{\"status\":\"ORDERED\"}', '{\"status\":\"COMPLETED\",\"notes\":\"Penerimaan toko dikonfirmasi.\"}', '2026-11-21 05:44:01'),
(375, 10, 'receipt.confirmed', 'App\\Models\\Receipt', 26, NULL, '{\"number\":\"RCV\\/SC\\/2026\\/11\\/0004\",\"purchase_order_id\":31,\"store_id\":4,\"item_count\":6}', '2026-11-21 05:44:01'),
(376, 16, 'purchase_order.completed', 'App\\Models\\PurchaseOrder', 21, '{\"status\":\"ORDERED\"}', '{\"status\":\"COMPLETED\",\"notes\":\"Penerimaan toko dikonfirmasi.\"}', '2026-11-21 08:19:32'),
(377, 16, 'receipt.confirmed', 'App\\Models\\Receipt', 27, NULL, '{\"number\":\"RCV\\/JPO\\/2026\\/11\\/0002\",\"purchase_order_id\":21,\"store_id\":8,\"item_count\":2}', '2026-11-21 08:19:32'),
(378, 16, 'purchase_order.partially_received', 'App\\Models\\PurchaseOrder', 26, '{\"status\":\"ORDERED\"}', '{\"status\":\"PARTIALLY_RECEIVED\",\"notes\":\"Penerimaan toko dikonfirmasi.\"}', '2026-11-21 08:22:25'),
(379, 16, 'receipt.confirmed', 'App\\Models\\Receipt', 28, NULL, '{\"number\":\"RCV\\/JPO\\/2026\\/11\\/0003\",\"purchase_order_id\":26,\"store_id\":8,\"item_count\":9}', '2026-11-21 08:22:25'),
(380, 15, 'purchase_order.partially_received', 'App\\Models\\PurchaseOrder', 28, '{\"status\":\"ORDERED\"}', '{\"status\":\"PARTIALLY_RECEIVED\",\"notes\":\"Penerimaan toko dikonfirmasi.\"}', '2026-11-21 09:25:24'),
(381, 15, 'receipt.confirmed', 'App\\Models\\Receipt', 29, NULL, '{\"number\":\"RCV\\/PIM\\/2026\\/11\\/0003\",\"purchase_order_id\":28,\"store_id\":5,\"item_count\":10}', '2026-11-21 09:25:24'),
(382, 7, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 35, NULL, '{\"number\":\"REQ\\/ICON\\/2026\\/11\\/0001\",\"item_count\":1}', '2026-11-22 05:32:29'),
(383, 7, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 36, NULL, '{\"number\":\"REQ\\/ICON\\/2026\\/11\\/0002\",\"item_count\":12}', '2026-11-22 09:51:35'),
(384, 14, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 37, NULL, '{\"number\":\"REQ\\/PI\\/2026\\/11\\/0003\",\"item_count\":4}', '2026-11-22 12:20:40'),
(385, 14, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 37, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-22 12:20:40'),
(386, 14, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 38, NULL, '{\"number\":\"REQ\\/PI\\/2026\\/11\\/0004\",\"item_count\":1}', '2026-11-22 13:00:55'),
(387, 14, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 38, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-22 13:00:55'),
(388, 10, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 39, NULL, '{\"number\":\"REQ\\/SC\\/2026\\/11\\/0004\",\"item_count\":7}', '2026-11-22 13:43:50'),
(389, 11, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 40, NULL, '{\"number\":\"REQ\\/PS\\/2026\\/11\\/0004\",\"item_count\":5}', '2026-11-23 03:12:08'),
(390, 11, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 40, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-23 03:12:08'),
(391, 18, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 41, NULL, '{\"number\":\"REQ\\/PP\\/2026\\/11\\/0005\",\"item_count\":2}', '2026-11-23 03:29:22'),
(392, 18, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 41, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-23 03:29:22'),
(393, 7, 'purchase_request.draft_updated', 'App\\Models\\PurchaseRequest', 36, NULL, '{\"number\":\"REQ\\/ICON\\/2026\\/11\\/0002\",\"item_count\":12}', '2026-11-23 03:39:27'),
(394, 15, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 42, NULL, '{\"number\":\"REQ\\/PIM\\/2026\\/11\\/0005\",\"item_count\":10}', '2026-11-23 03:44:04'),
(395, 15, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 42, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-23 03:44:04'),
(396, 7, 'purchase_request.draft_updated', 'App\\Models\\PurchaseRequest', 36, NULL, '{\"number\":\"REQ\\/ICON\\/2026\\/11\\/0002\",\"item_count\":15}', '2026-11-23 03:58:07'),
(397, 7, 'purchase_request.draft_updated', 'App\\Models\\PurchaseRequest', 36, NULL, '{\"number\":\"REQ\\/ICON\\/2026\\/11\\/0002\",\"item_count\":15}', '2026-11-23 03:59:30'),
(398, 7, 'purchase_request.draft_updated', 'App\\Models\\PurchaseRequest', 36, NULL, '{\"number\":\"REQ\\/ICON\\/2026\\/11\\/0002\",\"item_count\":15}', '2026-11-23 04:13:51'),
(399, 7, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 36, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-23 04:13:51'),
(400, 13, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 43, NULL, '{\"number\":\"REQ\\/KOKAS\\/2026\\/11\\/0003\",\"item_count\":1}', '2026-11-23 04:36:43'),
(401, 13, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 43, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-23 04:37:08'),
(402, 13, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 44, NULL, '{\"number\":\"REQ\\/KOKAS\\/2026\\/11\\/0004\",\"item_count\":3}', '2026-11-23 04:47:18'),
(403, 13, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 44, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-23 04:47:18'),
(404, 9, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 45, NULL, '{\"number\":\"REQ\\/GI\\/2026\\/11\\/0007\",\"item_count\":8}', '2026-11-23 04:58:50'),
(405, 9, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 45, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-23 04:58:50'),
(406, 10, 'purchase_request.draft_updated', 'App\\Models\\PurchaseRequest', 39, NULL, '{\"number\":\"REQ\\/SC\\/2026\\/11\\/0004\",\"item_count\":9}', '2026-11-23 05:51:38'),
(407, 10, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 39, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-23 05:51:38'),
(408, 9, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 46, NULL, '{\"number\":\"REQ\\/GI\\/2026\\/11\\/0008\",\"item_count\":2}', '2026-11-23 06:14:46'),
(409, 9, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 46, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-23 06:14:46'),
(410, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 46, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"388\":1,\"389\":1}}', '2026-11-23 06:21:18'),
(411, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 33, NULL, '{\"number\":\"ORD\\/2026\\/11\\/0030\",\"purchase_request_id\":46,\"item_count\":2}', '2026-11-23 06:21:18'),
(412, 3, 'purchase_order.ordered', 'App\\Models\\PurchaseOrder', 33, '{\"status\":\"DRAFT\"}', '{\"status\":\"ORDERED\",\"notes\":null}', '2026-11-23 06:21:43'),
(413, 8, 'purchase_order.partially_received', 'App\\Models\\PurchaseOrder', 32, '{\"status\":\"ORDERED\"}', '{\"status\":\"PARTIALLY_RECEIVED\",\"notes\":\"Penerimaan toko dikonfirmasi.\"}', '2026-11-25 06:11:39'),
(414, 8, 'receipt.confirmed', 'App\\Models\\Receipt', 30, NULL, '{\"number\":\"RCV\\/MADE\\/2026\\/11\\/0001\",\"purchase_order_id\":32,\"store_id\":10,\"item_count\":7}', '2026-11-25 06:11:39'),
(415, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 45, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"371\":2,\"372\":1,\"373\":1,\"374\":1,\"375\":1,\"376\":1,\"377\":1,\"378\":1}}', '2026-11-26 13:09:12'),
(416, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 34, NULL, '{\"number\":\"ORD\\/2026\\/11\\/0031\",\"purchase_request_id\":45,\"item_count\":8}', '2026-11-26 13:09:12'),
(417, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 44, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"368\":1,\"369\":1,\"370\":1}}', '2026-11-26 13:31:45'),
(418, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 35, NULL, '{\"number\":\"ORD\\/2026\\/11\\/0032\",\"purchase_request_id\":44,\"item_count\":3}', '2026-11-26 13:31:45'),
(419, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 43, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"367\":1}}', '2026-11-26 13:32:15'),
(420, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 36, NULL, '{\"number\":\"ORD\\/2026\\/11\\/0033\",\"purchase_request_id\":43,\"item_count\":1}', '2026-11-26 13:32:15'),
(421, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 41, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"298\":0,\"299\":1}}', '2026-11-26 13:36:14'),
(422, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 37, NULL, '{\"number\":\"ORD\\/2026\\/11\\/0034\",\"purchase_request_id\":41,\"item_count\":1}', '2026-11-26 13:36:14'),
(423, 9, 'purchase_order.partially_received', 'App\\Models\\PurchaseOrder', 33, '{\"status\":\"ORDERED\"}', '{\"status\":\"PARTIALLY_RECEIVED\",\"notes\":\"Penerimaan toko dikonfirmasi.\"}', '2026-11-27 06:27:14'),
(424, 9, 'receipt.confirmed', 'App\\Models\\Receipt', 31, NULL, '{\"number\":\"RCV\\/GI\\/2026\\/11\\/0003\",\"purchase_order_id\":33,\"store_id\":13,\"item_count\":1}', '2026-11-27 06:27:14'),
(425, 9, 'purchase_order.partially_received', 'App\\Models\\PurchaseOrder', 19, '{\"status\":\"ORDERED\"}', '{\"status\":\"PARTIALLY_RECEIVED\",\"notes\":\"Penerimaan toko dikonfirmasi.\"}', '2026-11-27 08:33:43'),
(426, 9, 'receipt.confirmed', 'App\\Models\\Receipt', 32, NULL, '{\"number\":\"RCV\\/GI\\/2026\\/11\\/0004\",\"purchase_order_id\":19,\"store_id\":13,\"item_count\":13}', '2026-11-27 08:33:43'),
(427, 14, 'purchase_order.completed', 'App\\Models\\PurchaseOrder', 8, '{\"status\":\"PARTIALLY_RECEIVED\"}', '{\"status\":\"COMPLETED\",\"notes\":\"Penerimaan toko dikonfirmasi.\"}', '2026-11-27 08:59:54'),
(428, 14, 'receipt.confirmed', 'App\\Models\\Receipt', 33, NULL, '{\"number\":\"RCV\\/PI\\/2026\\/11\\/0004\",\"purchase_order_id\":8,\"store_id\":7,\"item_count\":1}', '2026-11-27 08:59:54'),
(429, 10, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 47, NULL, '{\"number\":\"REQ\\/SC\\/2026\\/11\\/0005\",\"item_count\":7}', '2026-11-29 12:09:38'),
(430, 10, 'purchase_request.draft_updated', 'App\\Models\\PurchaseRequest', 47, NULL, '{\"number\":\"REQ\\/SC\\/2026\\/11\\/0005\",\"item_count\":7}', '2026-11-30 03:12:50'),
(431, 10, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 47, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-30 03:12:50'),
(432, 9, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 48, NULL, '{\"number\":\"REQ\\/GI\\/2026\\/11\\/0009\",\"item_count\":11}', '2026-11-30 03:16:09'),
(433, 9, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 48, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-30 03:16:09'),
(434, 14, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 49, NULL, '{\"number\":\"REQ\\/PI\\/2026\\/11\\/0005\",\"item_count\":9}', '2026-11-30 03:28:15'),
(435, 14, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 49, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-30 03:28:15'),
(436, 18, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 50, NULL, '{\"number\":\"REQ\\/PP\\/2026\\/11\\/0006\",\"item_count\":5}', '2026-11-30 03:42:00'),
(437, 18, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 50, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-30 03:42:00'),
(438, 15, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 51, NULL, '{\"number\":\"REQ\\/PIM\\/2026\\/11\\/0006\",\"item_count\":6}', '2026-11-30 04:01:14'),
(439, 15, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 51, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-30 04:01:14'),
(440, 16, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 52, NULL, '{\"number\":\"REQ\\/JPO\\/2026\\/11\\/0003\",\"item_count\":12}', '2026-11-30 04:22:40'),
(441, 16, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 52, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-30 04:22:40'),
(442, 4, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 53, NULL, '{\"number\":\"REQ\\/SARINAH\\/2026\\/11\\/0003\",\"item_count\":4}', '2026-11-30 06:29:33'),
(443, 4, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 53, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-30 06:29:33'),
(444, 11, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 54, NULL, '{\"number\":\"REQ\\/PS\\/2026\\/11\\/0005\",\"item_count\":2}', '2026-11-30 06:49:04'),
(445, 11, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 54, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-30 06:49:04'),
(446, 13, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 55, NULL, '{\"number\":\"REQ\\/KOKAS\\/2026\\/11\\/0005\",\"item_count\":1}', '2026-11-30 08:09:28'),
(447, 13, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 55, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-11-30 08:09:28'),
(448, 6, 'purchase_order.partially_received', 'App\\Models\\PurchaseOrder', 20, '{\"status\":\"ORDERED\"}', '{\"status\":\"PARTIALLY_RECEIVED\",\"notes\":\"Penerimaan toko dikonfirmasi.\"}', '2026-11-30 12:14:57'),
(449, 6, 'receipt.confirmed', 'App\\Models\\Receipt', 34, NULL, '{\"number\":\"RCV\\/BIKU\\/2026\\/11\\/0001\",\"purchase_order_id\":20,\"store_id\":12,\"item_count\":11}', '2026-11-30 12:14:57'),
(450, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 52, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"435\":1,\"436\":2,\"437\":1,\"438\":1,\"439\":1,\"440\":2,\"441\":1,\"442\":1,\"443\":4,\"444\":4,\"445\":2,\"446\":2}}', '2026-12-03 02:37:50'),
(451, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 38, NULL, '{\"number\":\"ORD\\/2026\\/12\\/0001\",\"purchase_request_id\":52,\"item_count\":12}', '2026-12-03 02:37:50'),
(452, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 55, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"453\":1}}', '2026-12-03 03:50:34'),
(453, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 39, NULL, '{\"number\":\"ORD\\/2026\\/12\\/0002\",\"purchase_request_id\":55,\"item_count\":1}', '2026-12-03 03:50:34'),
(454, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 36, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"352\":3,\"353\":1,\"354\":1,\"355\":1,\"356\":6,\"357\":1,\"358\":1,\"359\":2,\"360\":1,\"361\":1,\"362\":1,\"363\":1,\"364\":3,\"365\":4,\"366\":1}}', '2026-12-07 03:46:39'),
(455, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 40, NULL, '{\"number\":\"ORD\\/2026\\/12\\/0003\",\"purchase_request_id\":36,\"item_count\":15}', '2026-12-07 03:46:39'),
(456, 13, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 56, NULL, '{\"number\":\"REQ\\/KOKAS\\/2026\\/12\\/0001\",\"item_count\":3}', '2026-12-07 04:13:07'),
(457, 13, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 56, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-12-07 04:13:07'),
(458, 18, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 57, NULL, '{\"number\":\"REQ\\/PP\\/2026\\/12\\/0001\",\"item_count\":3}', '2026-12-07 04:26:42'),
(459, 18, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 57, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-12-07 04:26:42'),
(460, 9, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 58, NULL, '{\"number\":\"REQ\\/GI\\/2026\\/12\\/0001\",\"item_count\":5}', '2026-12-07 04:50:09'),
(461, 9, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 58, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-12-07 04:50:09'),
(462, 11, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 59, NULL, '{\"number\":\"REQ\\/PS\\/2026\\/12\\/0001\",\"item_count\":3}', '2026-12-07 05:16:46'),
(463, 11, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 59, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-12-07 05:16:46'),
(464, 11, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 60, NULL, '{\"number\":\"REQ\\/PS\\/2026\\/12\\/0002\",\"item_count\":1}', '2026-12-07 06:30:58'),
(465, 11, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 60, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-12-07 06:30:58'),
(466, 15, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 61, NULL, '{\"number\":\"REQ\\/PIM\\/2026\\/12\\/0001\",\"item_count\":8}', '2026-12-07 06:48:41'),
(467, 15, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 61, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-12-07 06:48:41'),
(468, 4, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 62, NULL, '{\"number\":\"REQ\\/SARINAH\\/2026\\/12\\/0001\",\"item_count\":3}', '2026-12-07 12:47:41'),
(469, 4, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 62, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-12-07 12:47:41'),
(470, 8, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 63, NULL, '{\"number\":\"REQ\\/MADE\\/2026\\/12\\/0001\",\"item_count\":12}', '2026-12-08 05:32:23'),
(471, 8, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 63, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-12-08 05:32:23'),
(472, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 60, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"468\":2}}', '2026-12-10 04:09:49'),
(473, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 41, NULL, '{\"number\":\"ORD\\/2026\\/12\\/0004\",\"purchase_request_id\":60,\"item_count\":1}', '2026-12-10 04:09:49'),
(474, 10, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 64, NULL, '{\"number\":\"REQ\\/SC\\/2026\\/12\\/0001\",\"item_count\":10}', '2026-12-13 13:50:25'),
(475, 10, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 64, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-12-14 01:29:22'),
(476, 13, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 65, NULL, '{\"number\":\"REQ\\/KOKAS\\/2026\\/12\\/0002\",\"item_count\":3}', '2026-12-14 02:06:41'),
(477, 13, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 65, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-12-14 02:06:41'),
(478, 18, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 66, NULL, '{\"number\":\"REQ\\/PP\\/2026\\/12\\/0002\",\"item_count\":4}', '2026-12-14 04:16:59'),
(479, 18, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 66, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-12-14 04:16:59'),
(480, 16, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 67, NULL, '{\"number\":\"REQ\\/JPO\\/2026\\/12\\/0001\",\"item_count\":7}', '2026-12-14 05:09:04'),
(481, 16, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 67, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-12-14 05:09:04'),
(482, 18, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 68, NULL, '{\"number\":\"REQ\\/PP\\/2026\\/12\\/0003\",\"item_count\":2}', '2026-12-14 06:27:39'),
(483, 18, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 68, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-12-14 06:27:39'),
(484, 9, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 69, NULL, '{\"number\":\"REQ\\/GI\\/2026\\/12\\/0002\",\"item_count\":1}', '2026-12-14 07:04:56'),
(485, 9, 'purchase_request.draft_updated', 'App\\Models\\PurchaseRequest', 69, NULL, '{\"number\":\"REQ\\/GI\\/2026\\/12\\/0002\",\"item_count\":3}', '2026-12-14 07:43:24'),
(486, 9, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 69, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-12-14 07:43:24'),
(487, 14, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 70, NULL, '{\"number\":\"REQ\\/PI\\/2026\\/12\\/0001\",\"item_count\":8}', '2026-12-14 08:15:19'),
(488, 14, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 70, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-12-14 08:15:19'),
(489, 3, 'stock_standard.updated', 'App\\Models\\StoreStockStandard', 7, '{\"standard_quantity\":0,\"min_quantity\":10}', '{\"standard_quantity\":\"0\",\"min_quantity\":\"4\"}', '2026-12-18 08:47:42'),
(490, 3, 'stock_standard.updated', 'App\\Models\\StoreStockStandard', 7, '{\"standard_quantity\":0,\"min_quantity\":4}', '{\"standard_quantity\":\"1\",\"min_quantity\":\"4\"}', '2026-12-18 08:48:10'),
(491, 3, 'stock_standard.updated', 'App\\Models\\StoreStockStandard', 7, '{\"standard_quantity\":1,\"min_quantity\":4}', '{\"standard_quantity\":\"0\",\"min_quantity\":\"4\"}', '2026-12-18 08:48:20'),
(492, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 64, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"492\":1,\"493\":1,\"494\":0,\"495\":0,\"496\":1,\"497\":0,\"498\":1,\"499\":0,\"500\":2,\"501\":1}}', '2026-12-18 08:50:58'),
(493, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 42, NULL, '{\"number\":\"ORD\\/2026\\/12\\/0005\",\"purchase_request_id\":64,\"item_count\":6}', '2026-12-18 08:50:58'),
(494, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 65, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"502\":1,\"503\":1,\"504\":0}}', '2026-12-18 08:51:59'),
(495, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 43, NULL, '{\"number\":\"ORD\\/2026\\/12\\/0006\",\"purchase_request_id\":65,\"item_count\":2}', '2026-12-18 08:51:59'),
(496, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 63, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"480\":2,\"481\":0,\"482\":2,\"483\":2,\"484\":0,\"485\":0,\"486\":3,\"487\":0,\"488\":0,\"489\":0,\"490\":0,\"491\":3}}', '2026-12-18 08:59:02'),
(497, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 44, NULL, '{\"number\":\"ORD\\/2026\\/12\\/0007\",\"purchase_request_id\":63,\"item_count\":5}', '2026-12-18 08:59:02'),
(498, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 66, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"505\":1,\"506\":1,\"507\":0,\"508\":0}}', '2026-12-18 09:09:18');
INSERT INTO `activity_logs` (`id`, `actor_id`, `action`, `entity_type`, `entity_id`, `old_values`, `new_values`, `created_at`) VALUES
(499, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 45, NULL, '{\"number\":\"ORD\\/2026\\/12\\/0008\",\"purchase_request_id\":66,\"item_count\":2}', '2026-12-18 09:09:18'),
(500, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 68, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"516\":2,\"517\":0}}', '2026-12-18 09:09:43'),
(501, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 46, NULL, '{\"number\":\"ORD\\/2026\\/12\\/0009\",\"purchase_request_id\":68,\"item_count\":1}', '2026-12-18 09:09:43'),
(502, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 67, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"509\":1,\"510\":1,\"511\":0,\"512\":2,\"513\":2,\"514\":1,\"515\":0}}', '2026-12-18 09:11:02'),
(503, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 47, NULL, '{\"number\":\"ORD\\/2026\\/12\\/0010\",\"purchase_request_id\":67,\"item_count\":5}', '2026-12-18 09:11:02'),
(504, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 69, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"519\":1,\"520\":1,\"521\":0}}', '2026-12-18 09:13:19'),
(505, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 48, NULL, '{\"number\":\"ORD\\/2026\\/12\\/0011\",\"purchase_request_id\":69,\"item_count\":2}', '2026-12-18 09:13:19'),
(506, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 70, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"522\":1,\"523\":0,\"524\":2,\"525\":0,\"526\":1,\"527\":1,\"528\":0,\"529\":1}}', '2026-12-18 09:14:21'),
(507, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 49, NULL, '{\"number\":\"ORD\\/2026\\/12\\/0012\",\"purchase_request_id\":70,\"item_count\":5}', '2026-12-18 09:14:21'),
(508, 13, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 71, NULL, '{\"number\":\"REQ\\/KOKAS\\/2026\\/12\\/0003\",\"item_count\":2}', '2026-12-18 09:23:47'),
(509, 11, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 72, NULL, '{\"number\":\"REQ\\/PS\\/2026\\/12\\/0003\",\"item_count\":8}', '2026-12-18 10:10:56'),
(510, 11, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 72, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-12-18 10:10:56'),
(511, 13, 'purchase_request.draft_updated', 'App\\Models\\PurchaseRequest', 71, NULL, '{\"number\":\"REQ\\/KOKAS\\/2026\\/12\\/0003\",\"item_count\":1}', '2026-12-18 10:18:18'),
(512, 13, 'purchase_request.draft_updated', 'App\\Models\\PurchaseRequest', 71, NULL, '{\"number\":\"REQ\\/KOKAS\\/2026\\/12\\/0003\",\"item_count\":3}', '2026-12-18 10:19:15'),
(513, 6, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 73, NULL, '{\"number\":\"REQ\\/BIKU\\/2026\\/12\\/0001\",\"item_count\":8}', '2026-12-19 09:32:14'),
(514, 13, 'purchase_request.draft_updated', 'App\\Models\\PurchaseRequest', 71, NULL, '{\"number\":\"REQ\\/KOKAS\\/2026\\/12\\/0003\",\"item_count\":5}', '2026-12-21 03:54:58'),
(515, 13, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 71, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-12-21 03:55:20'),
(516, 9, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 74, NULL, '{\"number\":\"REQ\\/GI\\/2026\\/12\\/0003\",\"item_count\":13}', '2026-12-21 04:02:51'),
(517, 9, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 74, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-12-21 04:02:51'),
(518, 10, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 75, NULL, '{\"number\":\"REQ\\/SC\\/2026\\/12\\/0002\",\"item_count\":9}', '2026-12-21 04:23:19'),
(519, 10, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 75, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-12-21 04:23:19'),
(520, 13, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 76, NULL, '{\"number\":\"REQ\\/KOKAS\\/2026\\/12\\/0004\",\"item_count\":4}', '2026-12-21 04:25:03'),
(521, 13, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 76, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-12-21 04:25:03'),
(522, 15, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 77, NULL, '{\"number\":\"REQ\\/PIM\\/2026\\/12\\/0002\",\"item_count\":11}', '2026-12-21 05:18:17'),
(523, 15, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 77, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-12-21 05:18:17'),
(524, 4, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 78, NULL, '{\"number\":\"REQ\\/SARINAH\\/2026\\/12\\/0002\",\"item_count\":5}', '2026-12-21 05:31:45'),
(525, 14, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 79, NULL, '{\"number\":\"REQ\\/PI\\/2026\\/12\\/0002\",\"item_count\":7}', '2026-12-21 05:56:02'),
(526, 14, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 79, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-12-21 05:56:02'),
(527, 8, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 80, NULL, '{\"number\":\"REQ\\/MADE\\/2026\\/12\\/0002\",\"item_count\":5}', '2026-12-21 06:59:26'),
(528, 8, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 80, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-12-21 06:59:26'),
(529, 9, 'purchase_request.draft_created', 'App\\Models\\PurchaseRequest', 81, NULL, '{\"number\":\"REQ\\/GI\\/2026\\/12\\/0004\",\"item_count\":3}', '2026-12-21 07:59:47'),
(530, 9, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 81, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-12-21 07:59:47'),
(531, 6, 'purchase_request.draft_updated', 'App\\Models\\PurchaseRequest', 73, NULL, '{\"number\":\"REQ\\/BIKU\\/2026\\/12\\/0001\",\"item_count\":11}', '2026-12-21 09:26:32'),
(532, 6, 'purchase_request.submitted', 'App\\Models\\PurchaseRequest', 73, '{\"status\":\"DRAFT\"}', '{\"status\":\"SUBMITTED\"}', '2026-12-21 09:27:01'),
(533, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 81, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"611\":1,\"612\":1,\"613\":1}}', '2026-12-22 03:31:55'),
(534, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 50, NULL, '{\"number\":\"ORD\\/2026\\/12\\/0013\",\"purchase_request_id\":81,\"item_count\":3}', '2026-12-22 03:31:55'),
(535, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 80, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"606\":1,\"607\":2,\"608\":7,\"609\":2,\"610\":1}}', '2026-12-22 03:53:07'),
(536, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 51, NULL, '{\"number\":\"ORD\\/2026\\/12\\/0014\",\"purchase_request_id\":80,\"item_count\":5}', '2026-12-22 03:53:07'),
(537, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 79, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"599\":1,\"600\":1,\"601\":2,\"602\":1,\"603\":1,\"604\":2,\"605\":0}}', '2026-12-22 03:56:39'),
(538, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 52, NULL, '{\"number\":\"ORD\\/2026\\/12\\/0015\",\"purchase_request_id\":79,\"item_count\":6}', '2026-12-22 03:56:39'),
(539, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 77, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"583\":1,\"584\":1,\"585\":1,\"586\":1,\"587\":1,\"588\":2,\"589\":1,\"590\":2,\"591\":1,\"592\":1,\"593\":2}}', '2026-12-22 03:57:56'),
(540, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 53, NULL, '{\"number\":\"ORD\\/2026\\/12\\/0016\",\"purchase_request_id\":77,\"item_count\":11}', '2026-12-22 03:57:56'),
(541, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 76, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"579\":1,\"580\":2,\"581\":2,\"582\":2}}', '2026-12-22 03:58:22'),
(542, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 54, NULL, '{\"number\":\"ORD\\/2026\\/12\\/0017\",\"purchase_request_id\":76,\"item_count\":4}', '2026-12-22 03:58:22'),
(543, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 75, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"570\":1,\"571\":2,\"572\":2,\"573\":2,\"574\":1,\"575\":1,\"576\":1,\"577\":1,\"578\":0}}', '2026-12-22 03:59:50'),
(544, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 55, NULL, '{\"number\":\"ORD\\/2026\\/12\\/0018\",\"purchase_request_id\":75,\"item_count\":8}', '2026-12-22 03:59:50'),
(545, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 74, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"557\":1,\"558\":1,\"559\":1,\"560\":2,\"561\":1,\"562\":1,\"563\":1,\"564\":1,\"565\":1,\"566\":1,\"567\":3,\"568\":1,\"569\":1}}', '2026-12-22 04:00:23'),
(546, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 56, NULL, '{\"number\":\"ORD\\/2026\\/12\\/0019\",\"purchase_request_id\":74,\"item_count\":13}', '2026-12-22 04:00:23'),
(547, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 73, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"614\":2,\"615\":1,\"616\":1,\"617\":2,\"618\":6,\"619\":1,\"620\":6,\"621\":2,\"622\":1,\"623\":2,\"624\":0}}', '2026-12-22 04:01:24'),
(548, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 57, NULL, '{\"number\":\"ORD\\/2026\\/12\\/0020\",\"purchase_request_id\":73,\"item_count\":10}', '2026-12-22 04:01:24'),
(549, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 72, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"532\":2,\"533\":3,\"534\":3,\"535\":1,\"536\":1,\"537\":1,\"538\":1,\"539\":3}}', '2026-12-22 04:01:45'),
(550, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 58, NULL, '{\"number\":\"ORD\\/2026\\/12\\/0021\",\"purchase_request_id\":72,\"item_count\":8}', '2026-12-22 04:01:45'),
(551, 3, 'purchase_request.processed', 'App\\Models\\PurchaseRequest', 71, '{\"status\":\"SUBMITTED\"}', '{\"status\":\"PROCESSED\",\"approved_quantities\":{\"552\":3,\"553\":2,\"554\":1,\"555\":1,\"556\":1}}', '2026-12-22 04:02:11'),
(552, 3, 'purchase_order.created', 'App\\Models\\PurchaseOrder', 59, NULL, '{\"number\":\"ORD\\/2026\\/12\\/0022\",\"purchase_request_id\":71,\"item_count\":5}', '2026-12-22 04:02:11');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('purchasing-tulola-cache-0d8392d07bdea9b9b7c01de9de396659', 'i:1;', 1797829457),
('purchasing-tulola-cache-0d8392d07bdea9b9b7c01de9de396659:timer', 'i:1797829457;', 1797829457),
('purchasing-tulola-cache-13962f44354bbb52e67de62e9ebf2eb8', 'i:1;', 1797588086),
('purchasing-tulola-cache-13962f44354bbb52e67de62e9ebf2eb8:timer', 'i:1797588086;', 1797588086),
('purchasing-tulola-cache-144a1285dda75b8d4155c0d5fc1b2f1f', 'i:1;', 1798008213),
('purchasing-tulola-cache-144a1285dda75b8d4155c0d5fc1b2f1f:timer', 'i:1798008213;', 1798008213),
('purchasing-tulola-cache-14d3ec151ea6fbc2c8a398c2aadf9e79', 'i:1;', 1796009786),
('purchasing-tulola-cache-14d3ec151ea6fbc2c8a398c2aadf9e79:timer', 'i:1796009786;', 1796009786),
('purchasing-tulola-cache-1a368589717e27b2befb9149cc334262', 'i:1;', 1797737168),
('purchasing-tulola-cache-1a368589717e27b2befb9149cc334262:timer', 'i:1797737168;', 1797737168),
('purchasing-tulola-cache-39e940b0c8bb45d24f5d184cb1627a26', 'i:1;', 1796375111),
('purchasing-tulola-cache-39e940b0c8bb45d24f5d184cb1627a26:timer', 'i:1796375111;', 1796375111),
('purchasing-tulola-cache-3bd1c09ab3f94d5f713e911ecb84a9db', 'i:1;', 1797582548),
('purchasing-tulola-cache-3bd1c09ab3f94d5f713e911ecb84a9db:timer', 'i:1797582548;', 1797582548),
('purchasing-tulola-cache-5d829914e820e0328c2b2409c803fdb7', 'i:1;', 1796112079),
('purchasing-tulola-cache-5d829914e820e0328c2b2409c803fdb7:timer', 'i:1796112079;', 1796112079),
('purchasing-tulola-cache-600bbf2a8f6391b21f4acac00609f470', 'i:1;', 1795928866),
('purchasing-tulola-cache-600bbf2a8f6391b21f4acac00609f470:timer', 'i:1795928866;', 1795928866),
('purchasing-tulola-cache-606827ec1a1f75aa44d47c6e0f136a46', 'i:1;', 1796638549),
('purchasing-tulola-cache-606827ec1a1f75aa44d47c6e0f136a46:timer', 'i:1796638549;', 1796638549),
('purchasing-tulola-cache-69502b97080bf989c82dbe797bc1a9f9', 'i:1;', 1796020014),
('purchasing-tulola-cache-69502b97080bf989c82dbe797bc1a9f9:timer', 'i:1796020014;', 1796020014),
('purchasing-tulola-cache-8b85453550d23b4060497c897aeeb480', 'i:1;', 1797066672),
('purchasing-tulola-cache-8b85453550d23b4060497c897aeeb480:timer', 'i:1797066672;', 1797066672),
('purchasing-tulola-cache-9583e28ef9cd725b4c8088f5bc19cde2', 'i:1;', 1797843510),
('purchasing-tulola-cache-9583e28ef9cd725b4c8088f5bc19cde2:timer', 'i:1797843510;', 1797843510),
('purchasing-tulola-cache-95ea428035551d62e751dfff8b7aef6a', 'i:1;', 1798031043),
('purchasing-tulola-cache-95ea428035551d62e751dfff8b7aef6a:timer', 'i:1798031043;', 1798031043),
('purchasing-tulola-cache-9ef12970a82a8012423cf248253ac5c8', 'i:1;', 1796703195),
('purchasing-tulola-cache-9ef12970a82a8012423cf248253ac5c8:timer', 'i:1796703195;', 1796703195),
('purchasing-tulola-cache-aaf2f58bed68adce1c40c682285c9702', 'i:1;', 1797830969),
('purchasing-tulola-cache-aaf2f58bed68adce1c40c682285c9702:timer', 'i:1797830969;', 1797830969),
('purchasing-tulola-cache-b47f8966d3bc8583634ea2ae987211a5', 'i:1;', 1797826347),
('purchasing-tulola-cache-b47f8966d3bc8583634ea2ae987211a5:timer', 'i:1797826347;', 1797826347),
('purchasing-tulola-cache-b671cf411b5d5f6b3978684c5ad40da6', 'i:1;', 1797051438),
('purchasing-tulola-cache-b671cf411b5d5f6b3978684c5ad40da6:timer', 'i:1797051438;', 1797051438),
('purchasing-tulola-cache-c0f77912d24dfc43cf8776d51e8bf74e', 'i:1;', 1798006524),
('purchasing-tulola-cache-c0f77912d24dfc43cf8776d51e8bf74e:timer', 'i:1798006524;', 1798006524),
('purchasing-tulola-cache-c0faeb68fcd3439d1eb30a9a6b2b923b', 'i:1;', 1797169501),
('purchasing-tulola-cache-c0faeb68fcd3439d1eb30a9a6b2b923b:timer', 'i:1797169501;', 1797169501),
('purchasing-tulola-cache-d1350f8d329729a119e00c68a08444d7', 'i:1;', 1797222375),
('purchasing-tulola-cache-d1350f8d329729a119e00c68a08444d7:timer', 'i:1797222375;', 1797222375),
('purchasing-tulola-cache-d1500b7718d5bcf4b4a80e233104e363', 'i:1;', 1797826396),
('purchasing-tulola-cache-d1500b7718d5bcf4b4a80e233104e363:timer', 'i:1797826396;', 1797826396),
('purchasing-tulola-cache-d9764236801f11fed498ca9244215d31', 'i:1;', 1797221236),
('purchasing-tulola-cache-d9764236801f11fed498ca9244215d31:timer', 'i:1797221236;', 1797221236),
('purchasing-tulola-cache-da4737fd738bda61092c50758b52d560', 'i:1;', 1796536715),
('purchasing-tulola-cache-da4737fd738bda61092c50758b52d560:timer', 'i:1796536715;', 1796536715),
('purchasing-tulola-cache-e0efb37b18b79c888d57f26b337b296f', 'i:1;', 1797682427),
('purchasing-tulola-cache-e0efb37b18b79c888d57f26b337b296f:timer', 'i:1797682427;', 1797682427),
('purchasing-tulola-cache-e51d6d44041f0631c07b46c3a152cc4d', 'i:1;', 1796463658),
('purchasing-tulola-cache-e51d6d44041f0631c07b46c3a152cc4d:timer', 'i:1796463658;', 1796463658),
('purchasing-tulola-cache-e8e4f32a863eb5e55e3e6e394120ffc0', 'i:1;', 1796646832),
('purchasing-tulola-cache-e8e4f32a863eb5e55e3e6e394120ffc0:timer', 'i:1796646832;', 1796646832),
('purchasing-tulola-cache-f85a2b5a5de84d9cc1062ec01a82db33', 'i:1;', 1797756699),
('purchasing-tulola-cache-f85a2b5a5de84d9cc1062ec01a82db33:timer', 'i:1797756699;', 1797756699),
('purchasing-tulola-cache-f8d66fd10b1e365d889385353796a828', 'i:1;', 1796612866),
('purchasing-tulola-cache-f8d66fd10b1e365d889385353796a828:timer', 'i:1796612866;', 1796612866),
('purchasing-tulola-cache-illuminate:queue:restart', 'i:1795928031;', 2111288031);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` varchar(255) NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `items`
--

CREATE TABLE `items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `sku` varchar(64) NOT NULL,
  `name` varchar(255) NOT NULL,
  `item_category_id` bigint(20) UNSIGNED NOT NULL,
  `unit_id` bigint(20) UNSIGNED NOT NULL,
  `cost_price` bigint(20) UNSIGNED DEFAULT NULL,
  `min_stock` bigint(20) UNSIGNED DEFAULT NULL,
  `target_stock` bigint(20) UNSIGNED DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `items`
--

INSERT INTO `items` (`id`, `sku`, `name`, `item_category_id`, `unit_id`, `cost_price`, `min_stock`, `target_stock`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'KON-AQUA-220', 'Aqua Cube 220 ml', 1, 6, 0, 0, 0, 1, '2026-10-13 17:48:27', '2026-10-13 17:48:27'),
(2, 'KON-AQUA-330', 'Aqua 330 ml', 1, 6, 0, 4, 0, 1, '2026-10-13 17:48:27', '2026-12-18 08:48:20'),
(3, 'KON-BISCOFF', 'Biscoff', 1, 3, 0, 1, 2, 1, '2026-10-13 17:48:27', '2026-10-30 06:51:54'),
(4, 'CLN-ALKOHOL-SWAB', 'Alkohol Swab', 2, 2, 0, 1, 5, 1, '2026-10-13 17:48:27', '2026-11-09 04:03:26'),
(5, 'CLN-TISSUE-BASAH', 'Tissue Basah', 2, 3, 0, 5, 32, 1, '2026-10-13 17:48:27', '2026-11-09 03:57:36'),
(6, 'CLN-TISSUE-NICE', 'Tissue Nice Kotak', 2, 2, 0, 15, 30, 1, '2026-10-13 17:48:27', '2026-11-09 04:02:55'),
(7, 'CLN-MASKER-HITAM', 'Masker Hitam', 2, 2, 0, 2, 5, 1, '2026-10-13 17:48:27', '2026-11-09 04:04:36'),
(8, 'CLN-PENGHARUM', 'Pengharum Ruangan', 2, 5, 0, 0, 0, 1, '2026-10-13 17:48:27', '2026-10-13 17:48:27'),
(9, 'CLN-HIT', 'Hit', 2, 5, 0, 2, 5, 1, '2026-10-13 17:48:27', '2026-11-09 04:05:03'),
(11, 'CLN-RINSO', 'Rinso Detergen', 2, 3, 0, 0, 0, 1, '2026-10-13 17:48:27', '2026-10-13 17:48:27'),
(12, 'CLN-MUSCLE-LANTAI', 'Muscle Pembersih Lantai', 2, 5, 0, 0, 0, 1, '2026-10-13 17:48:27', '2026-10-13 17:48:27'),
(13, 'CLN-REFILL-SERAP', 'Refill Serap Air', 2, 3, 0, 0, 0, 1, '2026-10-13 17:48:27', '2026-10-13 17:48:27'),
(14, 'CLN-SUNLIGHT', 'Sunlight', 2, 5, 0, 0, 0, 1, '2026-10-13 17:48:27', '2026-10-13 17:48:27'),
(15, 'OBT-TOLAK-ANGIN', 'Tolak Angin', 3, 2, 0, 3, 5, 1, '2026-10-13 17:48:27', '2026-11-09 04:11:59'),
(16, 'OBT-VITAMIN-C', 'Vitamin C', 3, 2, 0, 3, 12, 1, '2026-10-13 17:48:27', '2026-10-30 06:55:42'),
(17, 'OBT-KAYU-PUTIH', 'Kayu Putih', 3, 5, 0, 0, 0, 1, '2026-10-13 17:48:27', '2026-10-13 17:48:27'),
(18, 'OBT-FRESHCARE', 'Freshcare', 3, 5, 0, 0, 0, 1, '2026-10-13 17:48:27', '2026-10-13 17:48:27'),
(19, 'OBT-HANSAPLAST', 'Hansaplast', 3, 2, 0, 0, 0, 1, '2026-10-13 17:48:27', '2026-10-13 17:48:27'),
(20, 'OBT-BETADINE', 'Betadine', 3, 5, 0, 0, 0, 1, '2026-10-13 17:48:27', '2026-10-13 17:48:27'),
(21, 'ATK-THERMAL-ROLL', 'Thermal Paper Roll', 4, 4, 0, 0, 0, 1, '2026-10-13 17:48:27', '2026-10-13 17:48:27'),
(22, 'ATK-PULPEN-HITAM', 'Pulpen Hitam', 4, 1, 0, 5, 12, 1, '2026-10-13 17:48:27', '2026-10-30 06:44:59'),
(23, 'ATK-HVS-A4', 'Kertas HVS A4', 4, 3, 0, 0, 0, 1, '2026-10-13 17:48:27', '2026-10-13 17:48:27'),
(24, 'ATK-POSTIT-7676', 'Post-it 76 x 76 mm', 4, 3, 0, 0, 0, 1, '2026-10-13 17:48:27', '2026-10-13 17:48:27'),
(25, 'ATK-POSTIT-3850', 'Post-it 38 x 50 mm', 4, 3, 0, 0, 0, 1, '2026-10-13 17:48:27', '2026-10-13 17:48:27'),
(26, 'ATK-GUNTING', 'Gunting', 4, 1, 0, 0, 0, 1, '2026-10-13 17:48:27', '2026-10-13 17:48:27'),
(27, 'ATK-DOUBLE-TAPE', 'Double Tape', 4, 4, 0, 0, 0, 1, '2026-10-13 17:48:27', '2026-10-13 17:48:27'),
(28, 'ATK-BINDER-105', 'Binder Klip 105', 4, 2, 0, 0, 0, 1, '2026-10-13 17:48:27', '2026-10-13 17:48:27'),
(34, 'OBT-BODREX', 'Bodrex', 3, 1, NULL, NULL, NULL, 1, '2026-10-19 02:44:19', '2026-10-19 02:44:19'),
(35, 'OBT-PANADO-MERAH', 'Panadol Merah', 3, 3, NULL, NULL, NULL, 1, '2026-10-19 02:51:54', '2026-10-19 02:51:54'),
(36, 'ATK-MIKROFIBER', 'Lap Mikrofiber', 2, 1, NULL, NULL, NULL, 1, '2026-10-19 03:34:07', '2026-10-19 05:02:16'),
(37, 'OBT-PANADO-HIJAU', 'Panadol Hijau', 3, 3, NULL, NULL, NULL, 1, '2026-10-19 03:36:09', '2026-10-19 03:36:09'),
(38, 'OBT-PROMAG', 'Promag', 3, 3, NULL, NULL, NULL, 1, '2026-10-19 03:37:24', '2026-10-19 03:37:24'),
(39, 'OBT-ENTRONSTOP', 'Entronstop', 3, 3, NULL, NULL, NULL, 1, '2026-10-19 03:38:16', '2026-10-19 03:38:16'),
(40, 'OBT-PANADO-BIRU', 'Panadol Biru', 3, 3, NULL, NULL, NULL, 1, '2026-10-19 03:38:48', '2026-10-19 03:38:48'),
(41, 'ATK-THERMAL-KECIL-58X30', 'Termal Kecil 58X30', 4, 1, NULL, NULL, NULL, 1, '2026-10-19 03:40:10', '2026-10-23 04:32:29'),
(42, 'ATK-PEMBOLONG-KERTAS', 'Pembolong Kertas', 4, 1, NULL, NULL, NULL, 1, '2026-10-19 03:40:53', '2026-10-19 03:40:53'),
(43, 'ATK-KALKULATOR', 'Kalkulator', 4, 1, NULL, NULL, NULL, 1, '2026-10-19 03:42:20', '2026-10-19 03:42:20'),
(44, 'CLN-PEMBERSIH-BULU', 'Pembersih Bulu', 2, 1, NULL, NULL, NULL, 1, '2026-10-19 03:43:37', '2026-10-19 03:43:37'),
(45, 'CLN-PLEDGE', 'Pledge/Lemon Oil', 2, 1, NULL, NULL, NULL, 1, '2026-10-19 03:44:18', '2026-10-19 03:44:18'),
(46, 'CLN-CLING-REFIL', 'Cling Refil', 2, 1, NULL, NULL, NULL, 1, '2026-10-19 03:45:07', '2026-10-19 03:45:07'),
(47, 'CLN-SUPER-PEL', 'Super Pel', 2, 1, NULL, NULL, NULL, 1, '2026-10-19 03:45:43', '2026-10-19 03:45:43'),
(48, 'CLN-HANDSOAP', 'Handsoap', 2, 1, NULL, NULL, NULL, 1, '2026-10-19 03:46:28', '2026-10-19 03:46:28'),
(49, 'CLN-DETOL', 'Detol', 2, 1, NULL, NULL, NULL, 1, '2026-10-19 03:46:58', '2026-10-19 03:46:58'),
(50, 'CLN-TAF', 'Taf', 2, 1, NULL, NULL, NULL, 1, '2026-10-19 03:47:14', '2026-10-19 03:47:14'),
(51, 'ATK-POSTIT-76-51', 'Post it 76x51', 4, 1, NULL, NULL, NULL, 1, '2026-10-19 03:48:28', '2026-10-19 03:48:28'),
(52, 'ATK-PUSH-PIN', 'Push Pin', 4, 1, NULL, NULL, NULL, 1, '2026-10-19 03:49:22', '2026-10-19 03:49:22'),
(53, 'ATK-CUTTER', 'Cutter', 4, 1, NULL, NULL, NULL, 1, '2026-10-19 03:49:48', '2026-10-19 03:49:48'),
(54, 'ATK-BINDER-CLIP-111', 'Binder Clip 111', 4, 1, NULL, NULL, NULL, 1, '2026-10-19 03:50:47', '2026-10-19 03:50:47'),
(55, 'ATK-POSTIT-127-76', 'Post it 127x76', 4, 1, NULL, NULL, NULL, 1, '2026-10-19 03:51:36', '2026-10-19 03:51:36'),
(56, 'ATK-ISI-CUTTER', 'Isi Cutter', 4, 3, NULL, NULL, NULL, 1, '2026-10-19 03:52:11', '2026-10-19 03:52:11'),
(57, 'ATK-STABILO', 'Stabilo', 4, 1, NULL, NULL, NULL, 1, '2026-10-19 03:52:43', '2026-10-19 03:52:43'),
(58, 'ATK-ISI-STAMPLES-10-M', 'Isi Steples 10-m', 4, 1, NULL, NULL, NULL, 1, '2026-10-19 03:53:37', '2026-10-19 03:53:37'),
(59, 'ATK-SNOWMAN-PERMANEN', 'Snowman Permanen', 4, 1, NULL, NULL, NULL, 1, '2026-10-19 03:54:19', '2026-10-23 04:31:32'),
(60, 'ATK-PULPEN-MERAH', 'Pulpen Merah', 4, 1, NULL, NULL, NULL, 1, '2026-10-19 03:54:55', '2026-10-19 03:54:55'),
(61, 'ATK-PULPEN-BIRU', 'Pulpen Biru', 4, 1, NULL, NULL, NULL, 1, '2026-10-19 03:55:24', '2026-10-19 03:55:24'),
(62, 'ATK-BUKU-TULIS-KECIL', 'Buku Tulis Kecil', 4, 1, NULL, NULL, NULL, 1, '2026-10-19 03:56:14', '2026-10-19 03:56:14'),
(63, 'ATK-BUKU-TULIS-BESAR', 'Buku Tulis Besar', 4, 1, NULL, NULL, NULL, 1, '2026-10-19 03:56:48', '2026-10-19 03:56:48'),
(64, 'ATK-TOM-JERRY-103', 'Tom Jerry 103', 4, 3, NULL, NULL, NULL, 1, '2026-10-19 03:57:20', '2026-10-19 03:57:20'),
(65, 'ATK-TOM-JERRY-97', 'Tom Jerry 97', 4, 3, NULL, NULL, NULL, 1, '2026-10-19 03:57:59', '2026-10-19 04:09:24'),
(66, 'CLN-SAPU', 'Sapu', 2, 1, NULL, NULL, NULL, 1, '2026-10-19 03:58:46', '2026-10-19 03:58:46'),
(67, 'CLN-ESSENTIAL-OIL', 'Essential Oil', 2, 5, NULL, NULL, NULL, 1, '2026-10-19 04:18:14', '2026-10-19 04:18:14'),
(68, 'ATK-TOM-JERRY-110-111', 'Tom & Jerry 111 dan 110', 4, 3, NULL, NULL, NULL, 1, '2026-10-19 07:05:51', '2026-10-19 07:05:51'),
(69, 'ATK-PENGGARIS', 'Penggaris 30 cm', 4, 1, NULL, NULL, NULL, 1, '2026-10-19 07:06:30', '2026-10-19 07:06:30'),
(70, 'ATK-PENGHAPUS-PENSIL', 'Penghapus pensil', 4, 1, NULL, NULL, NULL, 1, '2026-10-19 07:07:52', '2026-10-19 07:07:52'),
(71, 'ATK-CORRECTION-TAPE', 'Correction tape (tip x roll)', 4, 1, NULL, NULL, NULL, 1, '2026-10-19 07:08:32', '2026-10-19 07:08:32'),
(72, 'ATK-BUKU-KWARTO-A5', 'Buku kwarto A5', 4, 1, NULL, NULL, NULL, 1, '2026-10-19 07:09:13', '2026-10-19 07:09:13'),
(73, 'ATK-BUKU-BESAR-KWARTO-F4', 'Buku besar (buku kwarto) F4', 4, 1, NULL, NULL, NULL, 1, '2026-10-19 07:09:56', '2026-10-19 07:09:56'),
(74, 'CLN-REFIL-WIPOL', 'Refill Wipol', 2, 1, NULL, NULL, NULL, 1, '2026-10-19 07:10:48', '2026-10-19 07:10:48'),
(75, 'CLN-PLASTIK-SAMPAH-60-40', 'Plastik sampah kecil 60x40', 2, 3, NULL, NULL, NULL, 1, '2026-10-19 07:11:45', '2026-10-19 07:12:05'),
(77, 'CLN-PLASTIK-SAMPAH-40-50', 'Plastik sampah 40x50', 2, 3, NULL, NULL, NULL, 1, '2026-10-19 07:13:42', '2026-10-23 04:34:16'),
(78, 'CLN-SIKAT-GIGI', 'Sikat gigi', 2, 1, NULL, NULL, NULL, 1, '2026-10-19 07:14:14', '2026-10-19 07:14:14'),
(81, 'ATK-BATERAI-A2', 'Baterai AA (A2)', 4, 1, NULL, NULL, NULL, 1, '2026-10-19 07:16:37', '2026-10-19 07:16:37'),
(87, 'ATK-CLEAR-FILE', 'Clear file', 4, 1, NULL, NULL, NULL, 1, '2026-10-19 07:29:49', '2026-10-19 07:29:49'),
(89, 'CLN-PLASTIK-SAMPAH-60-50', 'Plastik sampah besar 60 x 50', 2, 3, NULL, NULL, NULL, 1, '2026-10-19 07:39:26', '2026-11-09 04:09:18'),
(90, 'ATK-BATERAI-A3', 'Baterai AAA (A3)', 4, 1, NULL, NULL, NULL, 1, '2026-10-19 07:41:06', '2026-10-19 07:41:06'),
(91, 'CLN-PLASTIK-SAMPAH-60-80', 'Plastik sampah 60 x 80', 2, 1, NULL, NULL, NULL, 1, '2026-10-19 10:01:51', '2026-11-09 04:08:50'),
(92, 'ATK-ISI-TINTA-PULPEN-BIRU-FRIXION', 'Isi Tinta Pulpen Biru Frixion', 4, 1, NULL, NULL, NULL, 1, '2026-10-19 10:05:09', '2026-10-23 03:20:49'),
(93, 'OBT-BODREX-EXTRA', 'Bodrex Extra', 3, 3, NULL, NULL, NULL, 1, '2026-10-23 04:28:45', '2026-10-23 04:28:45'),
(94, 'ATK-LAKBAN-KECIL', 'Lakban Kecil', 4, 1, NULL, NULL, NULL, 1, '2026-10-23 04:31:08', '2026-10-23 04:31:08');

-- --------------------------------------------------------

--
-- Table structure for table `item_categories`
--

CREATE TABLE `item_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `code` varchar(24) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `item_categories`
--

INSERT INTO `item_categories` (`id`, `name`, `code`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Konsumsi', 'KON', 1, '2026-10-13 17:48:27', '2026-10-13 17:48:27'),
(2, 'Cleaning', 'CLN', 1, '2026-10-13 17:48:27', '2026-10-13 17:48:27'),
(3, 'Obat-obatan', 'OBT', 1, '2026-10-13 17:48:27', '2026-10-13 17:48:27'),
(4, 'ATK', 'ATK', 1, '2026-10-13 17:48:27', '2026-10-13 17:48:27'),
(5, 'Packaging', 'PKG', 1, '2026-10-13 17:48:27', '2026-10-13 17:48:27'),
(6, 'Other', 'OTH', 1, '2026-10-13 17:48:27', '2026-10-13 17:48:27');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` smallint(5) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2024_01_01_000000_create_passkeys_table', 1),
(5, '2025_08_14_170933_add_two_factor_columns_to_users_table', 1),
(6, '2026_10_07_000000_add_role_and_active_status_to_users_table', 1),
(7, '2026_10_07_010000_create_stores_and_memberships_tables', 1),
(8, '2026_10_07_020000_create_master_data_tables', 1),
(9, '2026_10_07_030000_create_inventory_tables', 1),
(10, '2026_10_07_040000_create_purchase_request_tables', 1),
(11, '2026_10_07_050000_create_purchase_order_tables', 1),
(12, '2026_10_07_060000_create_receipt_tables', 1),
(13, '2026_10_07_070000_add_stock_application_tracking', 1),
(14, '2026_10_07_115537_add_invitation_columns_to_users_table', 1),
(15, '2026_10_08_000000_simplify_internal_orders_and_add_stock_valuation', 1),
(16, '2026_10_08_010000_mark_completed_invitations_as_verified', 1),
(17, '2026_10_09_000000_add_cost_price_and_min_stock_to_items_table', 1),
(18, '2026_10_09_010000_convert_quantities_and_money_to_integers', 1),
(19, '2026_10_10_000000_add_sample_image_path_to_purchase_request_items_table', 1),
(20, '2026_10_10_010000_end_purchase_requests_at_approval', 1),
(21, '2026_10_10_020000_create_stock_batches_table', 1),
(22, '2026_10_10_030000_add_target_stock_and_store_stock_min_quantity', 1),
(23, '2026_10_12_000000_allow_multiple_purchase_orders_per_request', 1),
(24, '2026_10_12_010000_add_bank_quantity_to_purchase_request_items_table', 1),
(25, '2026_10_16_000000_make_item_cost_price_nullable', 2),
(26, '2026_10_17_000000_make_item_stock_thresholds_nullable', 2);

-- --------------------------------------------------------

--
-- Table structure for table `passkeys`
--

CREATE TABLE `passkeys` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `credential_id` varchar(255) NOT NULL,
  `credential` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`credential`)),
  `last_used_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_orders`
--

CREATE TABLE `purchase_orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `number` varchar(48) NOT NULL,
  `purchase_request_id` bigint(20) UNSIGNED DEFAULT NULL,
  `order_date` date NOT NULL,
  `expected_date` date DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `status` varchar(24) NOT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `purchase_orders`
--

INSERT INTO `purchase_orders` (`id`, `number`, `purchase_request_id`, `order_date`, `expected_date`, `notes`, `status`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 'ORD/2026/10/0001', 1, '2026-10-23', NULL, NULL, 'COMPLETED', 4, '2026-10-23 06:54:04', '2026-10-23 09:13:03'),
(2, 'ORD/2026/10/0002', 2, '2026-10-28', '2026-10-30', 'Week4', 'COMPLETED', 3, '2026-10-28 06:32:53', '2026-10-28 06:36:53'),
(3, 'ORD/2026/10/0003', 2, '2026-10-28', NULL, 'Order pengadaan dari Bank Permintaan.', 'COMPLETED', 3, '2026-10-28 07:17:05', '2026-10-28 07:17:52'),
(4, 'ORD/2026/11/0001', 4, '2026-11-05', '2026-11-06', 'Week 1', 'COMPLETED', 3, '2026-11-05 10:08:39', '2026-11-06 07:00:20'),
(5, 'ORD/2026/11/0002', 5, '2026-11-05', '2026-11-02', 'Req Kebutuhan 2 Minggu Kedapan', 'PARTIALLY_RECEIVED', 3, '2026-11-05 10:09:09', '2026-11-06 12:16:19'),
(6, 'ORD/2026/11/0003', 6, '2026-11-05', '2026-11-02', 'Purchasing week 1', 'COMPLETED', 3, '2026-11-05 10:09:24', '2026-11-06 05:46:35'),
(7, 'ORD/2026/11/0004', 3, '2026-11-05', '2026-11-02', 'November week 1', 'COMPLETED', 3, '2026-11-05 10:28:34', '2026-11-06 08:18:03'),
(8, 'ORD/2026/11/0005', 7, '2026-11-05', '2026-11-06', 'Req PI Nov (week1)', 'COMPLETED', 3, '2026-11-05 10:38:51', '2026-11-27 08:59:54'),
(9, 'ORD/2026/11/0006', 8, '2026-11-05', '2026-11-06', 'Week 1', 'COMPLETED', 3, '2026-11-05 10:42:42', '2026-11-06 08:16:30'),
(10, 'ORD/2026/11/0007', 9, '2026-11-05', '2026-11-06', 'Request Purchasing Store PIM 02 November 2026', 'COMPLETED', 3, '2026-11-05 10:44:31', '2026-11-06 08:55:20'),
(11, 'ORD/2026/11/0008', 11, '2026-11-05', '2026-11-06', 'Kebutuhan store week 1', 'COMPLETED', 3, '2026-11-05 10:50:49', '2026-11-06 09:08:24'),
(12, 'ORD/2026/11/0009', 15, '2026-11-12', '2026-11-13', 'Req PI Nov (week2)', 'COMPLETED', 3, '2026-11-12 09:09:44', '2026-11-14 04:33:56'),
(13, 'ORD/2026/11/0010', 16, '2026-11-12', '2026-11-12', 'Kebutuhan Store KOKAS', 'COMPLETED', 3, '2026-11-12 09:10:16', '2026-11-14 05:39:37'),
(14, 'ORD/2026/11/0011', 17, '2026-11-12', '2026-11-13', 'Week 2', 'COMPLETED', 3, '2026-11-12 09:11:23', '2026-11-14 08:03:15'),
(15, 'ORD/2026/11/0012', 18, '2026-11-12', '2026-11-13', 'week 2', 'COMPLETED', 3, '2026-11-12 09:11:37', '2026-11-14 03:29:03'),
(16, 'ORD/2026/11/0013', 19, '2026-11-12', '2026-11-13', 'Request Purchasing Store PIM 13 November 2026 - Week 2', 'COMPLETED', 3, '2026-11-12 09:12:00', '2026-11-14 06:49:47'),
(17, 'ORD/2026/11/0014', 20, '2026-11-12', '2026-11-09', 'Purchasing Week 2', 'COMPLETED', 3, '2026-11-12 09:12:17', '2026-11-15 04:51:39'),
(18, 'ORD/2026/11/0015', 21, '2026-11-12', '2026-11-13', NULL, 'ORDERED', 3, '2026-11-12 09:12:51', '2026-11-14 02:17:15'),
(19, 'ORD/2026/11/0016', 22, '2026-11-12', '2026-11-09', 'Kebutuhan store week 2', 'PARTIALLY_RECEIVED', 3, '2026-11-12 09:13:23', '2026-11-27 08:33:43'),
(20, 'ORD/2026/11/0017', 24, '2026-11-12', '2026-11-17', 'Week II', 'PARTIALLY_RECEIVED', 3, '2026-11-12 09:14:09', '2026-11-30 12:14:57'),
(21, 'ORD/2026/11/0018', 5, '2026-11-12', '2026-11-13', 'Order pengadaan dari Bank Permintaan.', 'COMPLETED', 3, '2026-11-12 09:47:33', '2026-11-21 08:19:32'),
(22, 'ORD/2026/11/0019', 6, '2026-11-12', '2026-11-13', 'Order pengadaan dari Bank Permintaan.', 'COMPLETED', 3, '2026-11-12 09:47:33', '2026-11-15 04:50:45'),
(23, 'ORD/2026/11/0020', 8, '2026-11-12', '2026-11-13', 'Order pengadaan dari Bank Permintaan.', 'COMPLETED', 3, '2026-11-12 09:47:33', '2026-11-14 08:08:10'),
(24, 'ORD/2026/11/0021', 25, '2026-11-16', '2026-11-19', 'Kebutuhan Store KOKAS', 'COMPLETED', 3, '2026-11-16 06:20:33', '2026-11-20 09:33:36'),
(25, 'ORD/2026/11/0022', 26, '2026-11-19', '2026-11-20', 'kebutuhan depstore', 'ORDERED', 3, '2026-11-19 04:32:58', '2026-11-20 08:17:46'),
(26, 'ORD/2026/11/0023', 27, '2026-11-19', '2026-11-16', 'Kebutuhan 2 Minggu Kedepan', 'PARTIALLY_RECEIVED', 3, '2026-11-19 04:40:35', '2026-11-21 08:22:25'),
(27, 'ORD/2026/11/0024', 28, '2026-11-19', '2026-11-20', 'week 3', 'COMPLETED', 3, '2026-11-19 04:40:50', '2026-11-20 08:35:35'),
(28, 'ORD/2026/11/0025', 29, '2026-11-19', '2026-11-20', 'Request Purchasing Store PIM 16 November 2026', 'PARTIALLY_RECEIVED', 3, '2026-11-19 04:41:06', '2026-11-21 09:25:24'),
(29, 'ORD/2026/11/0026', 30, '2026-11-19', '2026-11-20', 'week 3', 'COMPLETED', 3, '2026-11-19 04:41:36', '2026-11-20 08:36:30'),
(30, 'ORD/2026/11/0027', 31, '2026-11-19', '2026-11-20', 'Kebutuhan store week 3', 'PARTIALLY_RECEIVED', 3, '2026-11-19 04:42:01', '2026-11-20 11:30:00'),
(31, 'ORD/2026/11/0028', 33, '2026-11-19', '2026-11-16', 'Purchasing Week 3', 'COMPLETED', 3, '2026-11-19 04:42:37', '2026-11-21 05:44:01'),
(32, 'ORD/2026/11/0029', 34, '2026-11-19', '2026-11-30', NULL, 'PARTIALLY_RECEIVED', 3, '2026-11-19 04:43:22', '2026-11-25 06:11:39'),
(33, 'ORD/2026/11/0030', 46, '2026-11-23', '2026-11-23', 'Kebutuhan store ( Campus Visit )', 'PARTIALLY_RECEIVED', 3, '2026-11-23 06:21:18', '2026-11-27 06:27:14'),
(34, 'ORD/2026/11/0031', 45, '2026-11-26', '2026-11-27', 'Kebutuhan store week 4', 'DRAFT', 3, '2026-11-26 13:09:12', '2026-11-26 13:09:12'),
(35, 'ORD/2026/11/0032', 44, '2026-11-26', '2026-11-23', 'Kebutuhan Store KOKAS', 'DRAFT', 3, '2026-11-26 13:31:45', '2026-11-26 13:31:45'),
(36, 'ORD/2026/11/0033', 43, '2026-11-26', '2026-11-23', 'Kebutuhan Store KOKAS', 'DRAFT', 3, '2026-11-26 13:32:15', '2026-11-26 13:32:15'),
(37, 'ORD/2026/11/0034', 41, '2026-11-26', '2026-11-27', 'week 4', 'DRAFT', 3, '2026-11-26 13:36:14', '2026-11-26 13:36:14'),
(38, 'ORD/2026/12/0001', 52, '2026-12-03', '2026-11-30', 'Kebutuhan 2 Minggu Kedepan', 'DRAFT', 3, '2026-12-03 02:37:50', '2026-12-03 02:37:50'),
(39, 'ORD/2026/12/0002', 55, '2026-12-03', '2026-11-30', 'Kebutuhan Store KOKAS', 'DRAFT', 3, '2026-12-03 03:50:34', '2026-12-03 03:50:34'),
(40, 'ORD/2026/12/0003', 36, '2026-12-07', '2026-11-27', 'Purchasing store Icon', 'DRAFT', 3, '2026-12-07 03:46:39', '2026-12-07 03:46:39'),
(41, 'ORD/2026/12/0004', 60, '2026-12-10', '2026-12-11', 'Tambahan week 2', 'DRAFT', 3, '2026-12-10 04:09:49', '2026-12-10 04:09:49'),
(42, 'ORD/2026/12/0005', 64, '2026-12-18', '2026-12-14', 'Purchasing Week 2', 'DRAFT', 3, '2026-12-18 08:50:58', '2026-12-18 08:50:58'),
(43, 'ORD/2026/12/0006', 65, '2026-12-18', '2026-12-18', 'Kebutuhan Store KOKAS', 'DRAFT', 3, '2026-12-18 08:51:59', '2026-12-18 08:51:59'),
(44, 'ORD/2026/12/0007', 63, '2026-12-18', '2026-12-22', NULL, 'DRAFT', 3, '2026-12-18 08:59:02', '2026-12-18 08:59:02'),
(45, 'ORD/2026/12/0008', 66, '2026-12-18', '2026-12-14', 'Week 2', 'DRAFT', 3, '2026-12-18 09:09:18', '2026-12-18 09:09:18'),
(46, 'ORD/2026/12/0009', 68, '2026-12-18', '2026-12-14', 'Week 2', 'DRAFT', 3, '2026-12-18 09:09:43', '2026-12-18 09:09:43'),
(47, 'ORD/2026/12/0010', 67, '2026-12-18', '2026-12-14', 'Kebutuhan 2 Minggu Kedepan', 'DRAFT', 3, '2026-12-18 09:11:02', '2026-12-18 09:11:02'),
(48, 'ORD/2026/12/0011', 69, '2026-12-18', '2026-12-17', 'Kebutuhan store week 3', 'DRAFT', 3, '2026-12-18 09:13:19', '2026-12-18 09:13:19'),
(49, 'ORD/2026/12/0012', 70, '2026-12-18', '2026-12-14', 'Req PI Des Week 3', 'DRAFT', 3, '2026-12-18 09:14:21', '2026-12-18 09:14:21'),
(50, 'ORD/2026/12/0013', 81, '2026-12-22', '2026-12-24', 'Kebutuhan store week 4', 'DRAFT', 3, '2026-12-22 03:31:55', '2026-12-22 03:31:55'),
(51, 'ORD/2026/12/0014', 80, '2026-12-22', '2027-01-04', NULL, 'DRAFT', 3, '2026-12-22 03:53:07', '2026-12-22 03:53:07'),
(52, 'ORD/2026/12/0015', 79, '2026-12-22', '2026-12-25', 'Req PI Des (Week 4)', 'DRAFT', 3, '2026-12-22 03:56:39', '2026-12-22 03:56:39'),
(53, 'ORD/2026/12/0016', 77, '2026-12-22', '2026-12-25', 'Request purchasing week 4', 'DRAFT', 3, '2026-12-22 03:57:56', '2026-12-22 03:57:56'),
(54, 'ORD/2026/12/0017', 76, '2026-12-22', '2026-12-21', 'Kebutuhan Store KOKAS', 'DRAFT', 3, '2026-12-22 03:58:22', '2026-12-22 03:58:22'),
(55, 'ORD/2026/12/0018', 75, '2026-12-22', '2026-12-21', 'Purchasing Week 4', 'DRAFT', 3, '2026-12-22 03:59:50', '2026-12-22 03:59:50'),
(56, 'ORD/2026/12/0019', 74, '2026-12-22', '2026-12-24', 'Kebutuhan store week 4', 'DRAFT', 3, '2026-12-22 04:00:23', '2026-12-22 04:00:23'),
(57, 'ORD/2026/12/0020', 73, '2026-12-22', '2027-01-03', NULL, 'DRAFT', 3, '2026-12-22 04:01:24', '2026-12-22 04:01:24'),
(58, 'ORD/2026/12/0021', 72, '2026-12-22', '2026-12-25', 'week 4', 'DRAFT', 3, '2026-12-22 04:01:45', '2026-12-22 04:01:45'),
(59, 'ORD/2026/12/0022', 71, '2026-12-22', '2026-12-21', 'Kebutuhan Store KOKAS', 'DRAFT', 3, '2026-12-22 04:02:11', '2026-12-22 04:02:11');

-- --------------------------------------------------------

--
-- Table structure for table `purchase_order_items`
--

CREATE TABLE `purchase_order_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `purchase_order_id` bigint(20) UNSIGNED NOT NULL,
  `item_type` varchar(16) NOT NULL,
  `item_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `unit_id` bigint(20) UNSIGNED NOT NULL,
  `quantity` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `purchase_order_items`
--

INSERT INTO `purchase_order_items` (`id`, `purchase_order_id`, `item_type`, `item_id`, `name`, `unit_id`, `quantity`, `created_at`, `updated_at`) VALUES
(1, 1, 'STOCK', 1, NULL, 6, 1, '2026-10-23 06:54:04', '2026-10-23 06:54:04'),
(2, 1, 'STOCK', 4, NULL, 2, 1, '2026-10-23 06:54:04', '2026-10-23 06:54:04'),
(3, 1, 'STOCK', 49, NULL, 1, 1, '2026-10-23 06:54:04', '2026-10-23 06:54:04'),
(4, 2, 'STOCK', 1, NULL, 6, 1, '2026-10-28 06:32:53', '2026-10-28 06:32:53'),
(5, 2, 'STOCK', 4, NULL, 2, 4, '2026-10-28 06:32:53', '2026-10-28 06:32:53'),
(6, 3, 'SPECIAL', NULL, 'Kain pel', 1, 1, '2026-10-28 07:17:05', '2026-10-28 07:17:05'),
(7, 4, 'STOCK', 2, NULL, 6, 1, '2026-11-05 10:08:39', '2026-11-05 10:08:39'),
(8, 4, 'STOCK', 67, NULL, 5, 1, '2026-11-05 10:08:39', '2026-11-05 10:08:39'),
(9, 4, 'STOCK', 24, NULL, 3, 1, '2026-11-05 10:08:39', '2026-11-05 10:08:39'),
(10, 4, 'STOCK', 5, NULL, 3, 2, '2026-11-05 10:08:39', '2026-11-05 10:08:39'),
(11, 4, 'STOCK', 3, NULL, 3, 1, '2026-11-05 10:08:39', '2026-11-05 10:08:39'),
(12, 5, 'STOCK', 5, NULL, 3, 4, '2026-11-05 10:09:09', '2026-11-05 10:09:09'),
(13, 5, 'STOCK', 6, NULL, 2, 4, '2026-11-05 10:09:09', '2026-11-05 10:09:09'),
(14, 5, 'STOCK', 67, NULL, 5, 2, '2026-11-05 10:09:09', '2026-11-05 10:09:09'),
(15, 6, 'STOCK', 67, NULL, 5, 1, '2026-11-05 10:09:24', '2026-11-05 10:09:24'),
(16, 6, 'STOCK', 21, NULL, 4, 1, '2026-11-05 10:09:24', '2026-11-05 10:09:24'),
(17, 7, 'STOCK', 67, NULL, 5, 1, '2026-11-05 10:28:34', '2026-11-05 10:28:34'),
(18, 7, 'STOCK', 6, NULL, 2, 2, '2026-11-05 10:28:34', '2026-11-05 10:28:34'),
(19, 7, 'STOCK', 36, NULL, 1, 2, '2026-11-05 10:28:34', '2026-11-05 10:28:34'),
(20, 7, 'STOCK', 34, NULL, 1, 1, '2026-11-05 10:28:34', '2026-11-05 10:28:34'),
(21, 7, 'STOCK', 16, NULL, 2, 1, '2026-11-05 10:28:34', '2026-11-05 10:28:34'),
(22, 7, 'STOCK', 87, NULL, 1, 1, '2026-11-05 10:28:34', '2026-11-05 10:28:34'),
(23, 7, 'STOCK', 60, NULL, 1, 2, '2026-11-05 10:28:34', '2026-11-05 10:28:34'),
(24, 7, 'STOCK', 7, NULL, 2, 1, '2026-11-05 10:28:34', '2026-11-05 10:28:34'),
(25, 8, 'STOCK', 67, NULL, 5, 2, '2026-11-05 10:38:51', '2026-11-05 10:38:51'),
(26, 8, 'STOCK', 7, NULL, 2, 1, '2026-11-05 10:38:51', '2026-11-05 10:38:51'),
(27, 8, 'STOCK', 6, NULL, 2, 2, '2026-11-05 10:38:51', '2026-11-05 10:38:51'),
(28, 8, 'STOCK', 40, NULL, 3, 1, '2026-11-05 10:38:51', '2026-11-05 10:38:51'),
(29, 8, 'STOCK', 15, NULL, 2, 1, '2026-11-05 10:38:51', '2026-11-05 10:38:51'),
(30, 8, 'STOCK', 25, NULL, 3, 1, '2026-11-05 10:38:51', '2026-11-05 10:38:51'),
(31, 9, 'STOCK', 40, NULL, 3, 1, '2026-11-05 10:42:42', '2026-11-05 10:42:42'),
(32, 9, 'STOCK', 16, NULL, 2, 1, '2026-11-05 10:42:42', '2026-11-05 10:42:42'),
(33, 9, 'STOCK', 6, NULL, 2, 1, '2026-11-05 10:42:42', '2026-11-05 10:42:42'),
(34, 9, 'STOCK', 67, NULL, 5, 1, '2026-11-05 10:42:42', '2026-11-05 10:42:42'),
(35, 10, 'STOCK', 6, NULL, 2, 2, '2026-11-05 10:44:31', '2026-11-05 10:44:31'),
(36, 10, 'STOCK', 67, NULL, 5, 1, '2026-11-05 10:44:31', '2026-11-05 10:44:31'),
(37, 10, 'STOCK', 21, NULL, 4, 3, '2026-11-05 10:44:31', '2026-11-05 10:44:31'),
(38, 10, 'STOCK', 25, NULL, 3, 1, '2026-11-05 10:44:31', '2026-11-05 10:44:31'),
(39, 10, 'STOCK', 22, NULL, 1, 1, '2026-11-05 10:44:31', '2026-11-05 10:44:31'),
(40, 10, 'STOCK', 7, NULL, 2, 1, '2026-11-05 10:44:31', '2026-11-05 10:44:31'),
(41, 10, 'STOCK', 15, NULL, 2, 1, '2026-11-05 10:44:31', '2026-11-05 10:44:31'),
(42, 11, 'STOCK', 67, NULL, 5, 1, '2026-11-05 10:50:49', '2026-11-05 10:50:49'),
(43, 11, 'STOCK', 12, NULL, 5, 1, '2026-11-05 10:50:49', '2026-11-05 10:50:49'),
(44, 11, 'STOCK', 44, NULL, 1, 1, '2026-11-05 10:50:49', '2026-11-05 10:50:49'),
(45, 11, 'STOCK', 6, NULL, 2, 2, '2026-11-05 10:50:49', '2026-11-05 10:50:49'),
(46, 11, 'STOCK', 15, NULL, 2, 1, '2026-11-05 10:50:49', '2026-11-05 10:50:49'),
(47, 12, 'SPECIAL', NULL, 'Essential Oil', 5, 1, '2026-11-12 09:09:44', '2026-11-12 09:09:44'),
(48, 12, 'SPECIAL', NULL, 'Tissu Basah', 3, 2, '2026-11-12 09:09:44', '2026-11-12 09:09:44'),
(49, 12, 'SPECIAL', NULL, 'Plastik Sampah Hitam', 3, 1, '2026-11-12 09:09:44', '2026-11-12 09:09:44'),
(50, 12, 'SPECIAL', NULL, 'Refil Cling', 3, 1, '2026-11-12 09:09:44', '2026-11-12 09:09:44'),
(51, 12, 'STOCK', 6, NULL, 2, 2, '2026-11-12 09:09:44', '2026-11-12 09:09:44'),
(52, 12, 'STOCK', 21, NULL, 4, 2, '2026-11-12 09:09:44', '2026-11-12 09:09:44'),
(53, 13, 'SPECIAL', NULL, 'Essential Oil', 5, 1, '2026-11-12 09:10:16', '2026-11-12 09:10:16'),
(54, 13, 'STOCK', 6, NULL, 2, 1, '2026-11-12 09:10:16', '2026-11-12 09:10:16'),
(55, 13, 'STOCK', 15, NULL, 2, 1, '2026-11-12 09:10:16', '2026-11-12 09:10:16'),
(56, 13, 'STOCK', 1, NULL, 6, 1, '2026-11-12 09:10:16', '2026-11-12 09:10:16'),
(57, 14, 'SPECIAL', NULL, 'Lakban Besar', 1, 1, '2026-11-12 09:11:23', '2026-11-12 09:11:23'),
(58, 14, 'SPECIAL', NULL, 'Salonpas', 3, 1, '2026-11-12 09:11:23', '2026-11-12 09:11:23'),
(59, 14, 'STOCK', 38, NULL, 3, 1, '2026-11-12 09:11:23', '2026-11-12 09:11:23'),
(60, 14, 'STOCK', 4, NULL, 2, 1, '2026-11-12 09:11:23', '2026-11-12 09:11:23'),
(61, 15, 'STOCK', 2, NULL, 6, 1, '2026-11-12 09:11:37', '2026-11-12 09:11:37'),
(62, 15, 'STOCK', 21, NULL, 4, 2, '2026-11-12 09:11:37', '2026-11-12 09:11:37'),
(63, 16, 'STOCK', 1, NULL, 6, 1, '2026-11-12 09:12:00', '2026-11-12 09:12:00'),
(64, 16, 'STOCK', 5, NULL, 3, 2, '2026-11-12 09:12:00', '2026-11-12 09:12:00'),
(65, 16, 'STOCK', 6, NULL, 2, 2, '2026-11-12 09:12:00', '2026-11-12 09:12:00'),
(66, 16, 'STOCK', 87, NULL, 1, 1, '2026-11-12 09:12:00', '2026-11-12 09:12:00'),
(67, 16, 'STOCK', 58, NULL, 1, 2, '2026-11-12 09:12:00', '2026-11-12 09:12:00'),
(68, 16, 'STOCK', 91, NULL, 1, 1, '2026-11-12 09:12:00', '2026-11-12 09:12:00'),
(69, 17, 'SPECIAL', NULL, 'Essentials Oil', 5, 1, '2026-11-12 09:12:17', '2026-11-12 09:12:17'),
(70, 17, 'STOCK', 1, NULL, 6, 1, '2026-11-12 09:12:17', '2026-11-12 09:12:17'),
(71, 17, 'STOCK', 46, NULL, 1, 1, '2026-11-12 09:12:17', '2026-11-12 09:12:17'),
(72, 17, 'STOCK', 6, NULL, 2, 2, '2026-11-12 09:12:17', '2026-11-12 09:12:17'),
(73, 18, 'STOCK', 4, NULL, 2, 1, '2026-11-12 09:12:51', '2026-11-12 09:12:51'),
(74, 18, 'STOCK', 15, NULL, 2, 1, '2026-11-12 09:12:51', '2026-11-12 09:12:51'),
(75, 18, 'STOCK', 46, NULL, 1, 1, '2026-11-12 09:12:51', '2026-11-12 09:12:51'),
(76, 18, 'STOCK', 6, NULL, 2, 2, '2026-11-12 09:12:51', '2026-11-12 09:12:51'),
(77, 18, 'STOCK', 5, NULL, 3, 1, '2026-11-12 09:12:51', '2026-11-12 09:12:51'),
(78, 18, 'STOCK', 17, NULL, 5, 1, '2026-11-12 09:12:51', '2026-11-12 09:12:51'),
(79, 19, 'STOCK', 7, NULL, 2, 1, '2026-11-12 09:13:23', '2026-11-12 09:13:23'),
(80, 19, 'STOCK', 15, NULL, 2, 1, '2026-11-12 09:13:23', '2026-11-12 09:13:23'),
(81, 19, 'STOCK', 5, NULL, 3, 2, '2026-11-12 09:13:23', '2026-11-12 09:13:23'),
(82, 19, 'STOCK', 6, NULL, 2, 2, '2026-11-12 09:13:23', '2026-11-12 09:13:23'),
(83, 19, 'STOCK', 17, NULL, 5, 1, '2026-11-12 09:13:23', '2026-11-12 09:13:23'),
(84, 19, 'STOCK', 16, NULL, 2, 2, '2026-11-12 09:13:23', '2026-11-12 09:13:23'),
(85, 19, 'STOCK', 35, NULL, 3, 1, '2026-11-12 09:13:23', '2026-11-12 09:13:23'),
(86, 19, 'STOCK', 36, NULL, 1, 2, '2026-11-12 09:13:23', '2026-11-12 09:13:23'),
(87, 19, 'STOCK', 14, NULL, 5, 1, '2026-11-12 09:13:23', '2026-11-12 09:13:23'),
(88, 19, 'STOCK', 22, NULL, 1, 3, '2026-11-12 09:13:23', '2026-11-12 09:13:23'),
(89, 19, 'STOCK', 58, NULL, 1, 2, '2026-11-12 09:13:23', '2026-11-12 09:13:23'),
(90, 19, 'STOCK', 68, NULL, 3, 1, '2026-11-12 09:13:23', '2026-11-12 09:13:23'),
(91, 19, 'STOCK', 21, NULL, 4, 3, '2026-11-12 09:13:23', '2026-11-12 09:13:23'),
(92, 19, 'STOCK', 24, NULL, 3, 1, '2026-11-12 09:13:23', '2026-11-12 09:13:23'),
(93, 20, 'SPECIAL', NULL, 'Lakban besar', 1, 2, '2026-11-12 09:14:09', '2026-11-12 09:14:09'),
(94, 20, 'STOCK', 4, NULL, 2, 1, '2026-11-12 09:14:09', '2026-11-12 09:14:09'),
(95, 20, 'STOCK', 36, NULL, 1, 2, '2026-11-12 09:14:09', '2026-11-12 09:14:09'),
(96, 20, 'STOCK', 5, NULL, 3, 3, '2026-11-12 09:14:09', '2026-11-12 09:14:09'),
(97, 20, 'STOCK', 6, NULL, 2, 6, '2026-11-12 09:14:09', '2026-11-12 09:14:09'),
(98, 20, 'STOCK', 68, NULL, 3, 1, '2026-11-12 09:14:09', '2026-11-12 09:14:09'),
(99, 20, 'STOCK', 17, NULL, 5, 1, '2026-11-12 09:14:09', '2026-11-12 09:14:09'),
(100, 20, 'STOCK', 54, NULL, 1, 1, '2026-11-12 09:14:09', '2026-11-12 09:14:09'),
(101, 20, 'STOCK', 75, NULL, 3, 2, '2026-11-12 09:14:09', '2026-11-12 09:14:09'),
(102, 20, 'STOCK', 12, NULL, 5, 1, '2026-11-12 09:14:09', '2026-11-12 09:14:09'),
(103, 20, 'STOCK', 46, NULL, 1, 1, '2026-11-12 09:14:09', '2026-11-12 09:14:09'),
(104, 20, 'STOCK', 58, NULL, 1, 2, '2026-11-12 09:14:09', '2026-11-12 09:14:09'),
(105, 21, 'SPECIAL', NULL, 'Aqua Cube', 2, 1, '2026-11-12 09:47:33', '2026-11-12 09:47:33'),
(106, 21, 'SPECIAL', NULL, 'Salonpas', 3, 1, '2026-11-12 09:47:33', '2026-11-12 09:47:33'),
(107, 22, 'SPECIAL', NULL, 'Aqua Cube', 6, 1, '2026-11-12 09:47:33', '2026-11-12 09:47:33'),
(108, 23, 'SPECIAL', NULL, 'Aqua', 3, 1, '2026-11-12 09:47:33', '2026-11-12 09:47:33'),
(109, 24, 'STOCK', 5, NULL, 3, 2, '2026-11-16 06:20:33', '2026-11-16 06:20:33'),
(110, 24, 'STOCK', 6, NULL, 2, 1, '2026-11-16 06:20:33', '2026-11-16 06:20:33'),
(111, 24, 'STOCK', 67, NULL, 5, 1, '2026-11-16 06:20:33', '2026-11-16 06:20:33'),
(112, 24, 'STOCK', 2, NULL, 6, 1, '2026-11-16 06:20:33', '2026-11-16 06:20:33'),
(113, 25, 'STOCK', 22, NULL, 1, 2, '2026-11-19 04:32:58', '2026-11-19 04:32:58'),
(114, 25, 'STOCK', 5, NULL, 3, 2, '2026-11-19 04:32:58', '2026-11-19 04:32:58'),
(115, 25, 'STOCK', 6, NULL, 2, 2, '2026-11-19 04:32:58', '2026-11-19 04:32:58'),
(116, 25, 'STOCK', 57, NULL, 1, 1, '2026-11-19 04:32:58', '2026-11-19 04:32:58'),
(117, 25, 'STOCK', 61, NULL, 1, 1, '2026-11-19 04:32:58', '2026-11-19 04:32:58'),
(118, 25, 'STOCK', 60, NULL, 1, 1, '2026-11-19 04:32:58', '2026-11-19 04:32:58'),
(119, 26, 'SPECIAL', NULL, 'Batrai Alkaline', 3, 1, '2026-11-19 04:40:35', '2026-11-19 04:40:35'),
(120, 26, 'SPECIAL', NULL, 'Aqua Cube', 2, 1, '2026-11-19 04:40:35', '2026-11-19 04:40:35'),
(121, 26, 'SPECIAL', NULL, 'Salonpas', 3, 1, '2026-11-19 04:40:35', '2026-11-19 04:40:35'),
(122, 26, 'STOCK', 67, NULL, 5, 2, '2026-11-19 04:40:35', '2026-11-19 04:40:35'),
(123, 26, 'STOCK', 7, NULL, 2, 1, '2026-11-19 04:40:35', '2026-11-19 04:40:35'),
(124, 26, 'STOCK', 5, NULL, 3, 4, '2026-11-19 04:40:35', '2026-11-19 04:40:35'),
(125, 26, 'STOCK', 6, NULL, 2, 4, '2026-11-19 04:40:35', '2026-11-19 04:40:35'),
(126, 26, 'STOCK', 15, NULL, 2, 1, '2026-11-19 04:40:35', '2026-11-19 04:40:35'),
(127, 26, 'STOCK', 22, NULL, 1, 2, '2026-11-19 04:40:35', '2026-11-19 04:40:35'),
(128, 27, 'STOCK', 67, NULL, 5, 1, '2026-11-19 04:40:50', '2026-11-19 04:40:50'),
(129, 27, 'STOCK', 5, NULL, 3, 2, '2026-11-19 04:40:50', '2026-11-19 04:40:50'),
(130, 27, 'STOCK', 15, NULL, 2, 3, '2026-11-19 04:40:50', '2026-11-19 04:40:50'),
(131, 27, 'STOCK', 46, NULL, 1, 2, '2026-11-19 04:40:50', '2026-11-19 04:40:50'),
(132, 27, 'STOCK', 6, NULL, 2, 2, '2026-11-19 04:40:50', '2026-11-19 04:40:50'),
(133, 27, 'STOCK', 78, NULL, 1, 1, '2026-11-19 04:40:50', '2026-11-19 04:40:50'),
(134, 28, 'STOCK', 67, NULL, 5, 1, '2026-11-19 04:41:06', '2026-11-19 04:41:06'),
(135, 28, 'STOCK', 4, NULL, 2, 2, '2026-11-19 04:41:06', '2026-11-19 04:41:06'),
(136, 28, 'STOCK', 89, NULL, 3, 1, '2026-11-19 04:41:06', '2026-11-19 04:41:06'),
(137, 28, 'STOCK', 22, NULL, 1, 2, '2026-11-19 04:41:06', '2026-11-19 04:41:06'),
(138, 28, 'STOCK', 14, NULL, 5, 1, '2026-11-19 04:41:06', '2026-11-19 04:41:06'),
(139, 28, 'STOCK', 46, NULL, 1, 2, '2026-11-19 04:41:06', '2026-11-19 04:41:06'),
(140, 28, 'STOCK', 2, NULL, 6, 1, '2026-11-19 04:41:06', '2026-11-19 04:41:06'),
(141, 28, 'STOCK', 24, NULL, 3, 2, '2026-11-19 04:41:06', '2026-11-19 04:41:06'),
(142, 28, 'STOCK', 6, NULL, 2, 2, '2026-11-19 04:41:06', '2026-11-19 04:41:06'),
(143, 28, 'STOCK', 5, NULL, 3, 2, '2026-11-19 04:41:06', '2026-11-19 04:41:06'),
(144, 29, 'SPECIAL', NULL, 'Solasi Besar', 1, 1, '2026-11-19 04:41:36', '2026-11-19 04:41:36'),
(145, 29, 'SPECIAL', NULL, 'correction tape', 1, 1, '2026-11-19 04:41:36', '2026-11-19 04:41:36'),
(146, 29, 'SPECIAL', NULL, 'tissue basah', 3, 2, '2026-11-19 04:41:36', '2026-11-19 04:41:36'),
(147, 29, 'STOCK', 7, NULL, 2, 1, '2026-11-19 04:41:36', '2026-11-19 04:41:36'),
(148, 29, 'STOCK', 6, NULL, 2, 2, '2026-11-19 04:41:36', '2026-11-19 04:41:36'),
(149, 29, 'STOCK', 21, NULL, 4, 1, '2026-11-19 04:41:36', '2026-11-19 04:41:36'),
(150, 29, 'STOCK', 67, NULL, 5, 1, '2026-11-19 04:41:36', '2026-11-19 04:41:36'),
(151, 30, 'STOCK', 4, NULL, 2, 3, '2026-11-19 04:42:01', '2026-11-19 04:42:01'),
(152, 30, 'STOCK', 2, NULL, 6, 1, '2026-11-19 04:42:01', '2026-11-19 04:42:01'),
(153, 30, 'STOCK', 6, NULL, 2, 2, '2026-11-19 04:42:01', '2026-11-19 04:42:01'),
(154, 30, 'STOCK', 67, NULL, 5, 1, '2026-11-19 04:42:01', '2026-11-19 04:42:01'),
(155, 30, 'STOCK', 7, NULL, 2, 1, '2026-11-19 04:42:01', '2026-11-19 04:42:01'),
(156, 30, 'STOCK', 15, NULL, 2, 1, '2026-11-19 04:42:01', '2026-11-19 04:42:01'),
(157, 30, 'STOCK', 19, NULL, 2, 1, '2026-11-19 04:42:01', '2026-11-19 04:42:01'),
(158, 30, 'STOCK', 75, NULL, 3, 1, '2026-11-19 04:42:01', '2026-11-19 04:42:01'),
(159, 31, 'SPECIAL', NULL, 'Aqua Cube', 6, 1, '2026-11-19 04:42:37', '2026-11-19 04:42:37'),
(160, 31, 'SPECIAL', NULL, 'essential oil', 5, 1, '2026-11-19 04:42:37', '2026-11-19 04:42:37'),
(161, 31, 'SPECIAL', NULL, 'Tissue Basah', 1, 2, '2026-11-19 04:42:37', '2026-11-19 04:42:37'),
(162, 31, 'STOCK', 12, NULL, 5, 1, '2026-11-19 04:42:37', '2026-11-19 04:42:37'),
(163, 31, 'STOCK', 6, NULL, 2, 2, '2026-11-19 04:42:37', '2026-11-19 04:42:37'),
(164, 31, 'STOCK', 45, NULL, 1, 1, '2026-11-19 04:42:37', '2026-11-19 04:42:37'),
(165, 32, 'SPECIAL', NULL, 'tissu basah', 1, 1, '2026-11-19 04:43:22', '2026-11-19 04:43:22'),
(166, 32, 'SPECIAL', NULL, 'Lakban Bening', 1, 1, '2026-11-19 04:43:22', '2026-11-19 04:43:22'),
(167, 32, 'STOCK', 6, NULL, 2, 7, '2026-11-19 04:43:22', '2026-11-19 04:43:22'),
(168, 32, 'STOCK', 4, NULL, 2, 2, '2026-11-19 04:43:22', '2026-11-19 04:43:22'),
(169, 32, 'STOCK', 91, NULL, 1, 3, '2026-11-19 04:43:22', '2026-11-19 04:43:22'),
(170, 32, 'STOCK', 21, NULL, 4, 3, '2026-11-19 04:43:22', '2026-11-19 04:43:22'),
(171, 32, 'STOCK', 51, NULL, 1, 2, '2026-11-19 04:43:22', '2026-11-19 04:43:22'),
(172, 32, 'STOCK', 24, NULL, 3, 2, '2026-11-19 04:43:23', '2026-11-19 04:43:23'),
(173, 33, 'STOCK', 1, NULL, 6, 1, '2026-11-23 06:21:18', '2026-11-23 06:21:18'),
(174, 33, 'STOCK', 3, NULL, 3, 1, '2026-11-23 06:21:18', '2026-11-23 06:21:18'),
(175, 34, 'STOCK', 6, NULL, 2, 2, '2026-11-26 13:09:12', '2026-11-26 13:09:12'),
(176, 34, 'STOCK', 46, NULL, 1, 1, '2026-11-26 13:09:12', '2026-11-26 13:09:12'),
(177, 34, 'STOCK', 7, NULL, 2, 1, '2026-11-26 13:09:12', '2026-11-26 13:09:12'),
(178, 34, 'STOCK', 75, NULL, 3, 1, '2026-11-26 13:09:12', '2026-11-26 13:09:12'),
(179, 34, 'STOCK', 17, NULL, 5, 1, '2026-11-26 13:09:12', '2026-11-26 13:09:12'),
(180, 34, 'STOCK', 35, NULL, 3, 1, '2026-11-26 13:09:12', '2026-11-26 13:09:12'),
(181, 34, 'STOCK', 9, NULL, 5, 1, '2026-11-26 13:09:12', '2026-11-26 13:09:12'),
(182, 34, 'STOCK', 38, NULL, 3, 1, '2026-11-26 13:09:12', '2026-11-26 13:09:12'),
(183, 35, 'STOCK', 6, NULL, 2, 1, '2026-11-26 13:31:45', '2026-11-26 13:31:45'),
(184, 35, 'STOCK', 51, NULL, 1, 1, '2026-11-26 13:31:45', '2026-11-26 13:31:45'),
(185, 35, 'STOCK', 91, NULL, 1, 1, '2026-11-26 13:31:45', '2026-11-26 13:31:45'),
(186, 36, 'STOCK', 77, NULL, 3, 1, '2026-11-26 13:32:15', '2026-11-26 13:32:15'),
(187, 37, 'SPECIAL', NULL, 'Aqua', 3, 1, '2026-11-26 13:36:14', '2026-11-26 13:36:14'),
(188, 38, 'SPECIAL', NULL, 'Tolak Angin', 3, 1, '2026-12-03 02:37:50', '2026-12-03 02:37:50'),
(189, 38, 'SPECIAL', NULL, 'Tisu Basah', 1, 4, '2026-12-03 02:37:50', '2026-12-03 02:37:50'),
(190, 38, 'SPECIAL', NULL, 'Tisu Kering', 1, 4, '2026-12-03 02:37:50', '2026-12-03 02:37:50'),
(191, 38, 'SPECIAL', NULL, 'Essensial Oil', 5, 2, '2026-12-03 02:37:50', '2026-12-03 02:37:50'),
(192, 38, 'SPECIAL', NULL, 'Post it', 1, 2, '2026-12-03 02:37:50', '2026-12-03 02:37:50'),
(193, 38, 'STOCK', 1, NULL, 6, 1, '2026-12-03 02:37:50', '2026-12-03 02:37:50'),
(194, 38, 'STOCK', 4, NULL, 2, 2, '2026-12-03 02:37:50', '2026-12-03 02:37:50'),
(195, 38, 'STOCK', 14, NULL, 5, 1, '2026-12-03 02:37:50', '2026-12-03 02:37:50'),
(196, 38, 'STOCK', 17, NULL, 5, 1, '2026-12-03 02:37:50', '2026-12-03 02:37:50'),
(197, 38, 'STOCK', 38, NULL, 3, 1, '2026-12-03 02:37:50', '2026-12-03 02:37:50'),
(198, 38, 'STOCK', 58, NULL, 1, 2, '2026-12-03 02:37:50', '2026-12-03 02:37:50'),
(199, 38, 'STOCK', 78, NULL, 1, 1, '2026-12-03 02:37:50', '2026-12-03 02:37:50'),
(200, 39, 'STOCK', 1, NULL, 6, 1, '2026-12-03 03:50:34', '2026-12-03 03:50:34'),
(201, 40, 'SPECIAL', NULL, 'Essential Oil', 5, 3, '2026-12-07 03:46:39', '2026-12-07 03:46:39'),
(202, 40, 'SPECIAL', NULL, 'Tissue Basah', 1, 4, '2026-12-07 03:46:39', '2026-12-07 03:46:39'),
(203, 40, 'SPECIAL', NULL, 'Tinta Printer Hp Black', 8, 1, '2026-12-07 03:46:39', '2026-12-07 03:46:39'),
(204, 40, 'STOCK', 4, NULL, 2, 3, '2026-12-07 03:46:39', '2026-12-07 03:46:39'),
(205, 40, 'STOCK', 46, NULL, 1, 1, '2026-12-07 03:46:39', '2026-12-07 03:46:39'),
(206, 40, 'STOCK', 45, NULL, 1, 1, '2026-12-07 03:46:39', '2026-12-07 03:46:39'),
(207, 40, 'STOCK', 74, NULL, 1, 1, '2026-12-07 03:46:39', '2026-12-07 03:46:39'),
(208, 40, 'STOCK', 6, NULL, 2, 6, '2026-12-07 03:46:39', '2026-12-07 03:46:39'),
(209, 40, 'STOCK', 28, NULL, 2, 1, '2026-12-07 03:46:39', '2026-12-07 03:46:39'),
(210, 40, 'STOCK', 58, NULL, 1, 1, '2026-12-07 03:46:39', '2026-12-07 03:46:39'),
(211, 40, 'STOCK', 25, NULL, 3, 2, '2026-12-07 03:46:39', '2026-12-07 03:46:39'),
(212, 40, 'STOCK', 22, NULL, 1, 1, '2026-12-07 03:46:39', '2026-12-07 03:46:39'),
(213, 40, 'STOCK', 17, NULL, 5, 1, '2026-12-07 03:46:39', '2026-12-07 03:46:39'),
(214, 40, 'STOCK', 14, NULL, 5, 1, '2026-12-07 03:46:39', '2026-12-07 03:46:39'),
(215, 40, 'STOCK', 16, NULL, 2, 1, '2026-12-07 03:46:39', '2026-12-07 03:46:39'),
(216, 41, 'STOCK', 27, NULL, 4, 2, '2026-12-10 04:09:49', '2026-12-10 04:09:49'),
(217, 42, 'SPECIAL', NULL, 'Pulpen Hitam', 2, 1, '2026-12-18 08:50:58', '2026-12-18 08:50:58'),
(218, 42, 'SPECIAL', NULL, 'Post it 76x76mm', 1, 1, '2026-12-18 08:50:58', '2026-12-18 08:50:58'),
(219, 42, 'SPECIAL', NULL, 'Tisu kering', 1, 2, '2026-12-18 08:50:58', '2026-12-18 08:50:58'),
(220, 42, 'SPECIAL', NULL, 'Thermal Paper Roll Inv', 4, 1, '2026-12-18 08:50:58', '2026-12-18 08:50:58'),
(221, 42, 'STOCK', 1, NULL, 6, 1, '2026-12-18 08:50:58', '2026-12-18 08:50:58'),
(222, 42, 'STOCK', 67, NULL, 5, 1, '2026-12-18 08:50:58', '2026-12-18 08:50:58'),
(223, 43, 'STOCK', 1, NULL, 6, 1, '2026-12-18 08:51:59', '2026-12-18 08:51:59'),
(224, 43, 'STOCK', 77, NULL, 3, 1, '2026-12-18 08:51:59', '2026-12-18 08:51:59'),
(225, 44, 'SPECIAL', NULL, 'Lakban bening Besar', 1, 3, '2026-12-18 08:59:02', '2026-12-18 08:59:02'),
(226, 44, 'STOCK', 4, NULL, 2, 2, '2026-12-18 08:59:02', '2026-12-18 08:59:02'),
(227, 44, 'STOCK', 91, NULL, 1, 2, '2026-12-18 08:59:02', '2026-12-18 08:59:02'),
(228, 44, 'STOCK', 58, NULL, 1, 2, '2026-12-18 08:59:02', '2026-12-18 08:59:02'),
(229, 44, 'STOCK', 60, NULL, 1, 3, '2026-12-18 08:59:02', '2026-12-18 08:59:02'),
(230, 45, 'STOCK', 1, NULL, 6, 1, '2026-12-18 09:09:18', '2026-12-18 09:09:18'),
(231, 45, 'STOCK', 34, NULL, 1, 1, '2026-12-18 09:09:18', '2026-12-18 09:09:18'),
(232, 46, 'SPECIAL', NULL, 'Tisu Kering', 1, 2, '2026-12-18 09:09:43', '2026-12-18 09:09:43'),
(233, 47, 'SPECIAL', NULL, 'Baterai Alkaline AA2', 3, 1, '2026-12-18 09:11:02', '2026-12-18 09:11:02'),
(234, 47, 'SPECIAL', NULL, 'Tisu Kering', 1, 2, '2026-12-18 09:11:02', '2026-12-18 09:11:02'),
(235, 47, 'SPECIAL', NULL, 'Essensial Oil', 5, 2, '2026-12-18 09:11:02', '2026-12-18 09:11:02'),
(236, 47, 'SPECIAL', NULL, 'Baterai AAA (A3)', 3, 1, '2026-12-18 09:11:02', '2026-12-18 09:11:02'),
(237, 47, 'STOCK', 1, NULL, 6, 1, '2026-12-18 09:11:02', '2026-12-18 09:11:02'),
(238, 48, 'STOCK', 1, NULL, 6, 1, '2026-12-18 09:13:19', '2026-12-18 09:13:19'),
(239, 48, 'STOCK', 35, NULL, 3, 1, '2026-12-18 09:13:19', '2026-12-18 09:13:19'),
(240, 49, 'SPECIAL', NULL, 'Tissue', 3, 2, '2026-12-18 09:14:21', '2026-12-18 09:14:21'),
(241, 49, 'SPECIAL', NULL, 'Tolak Angin', 3, 1, '2026-12-18 09:14:21', '2026-12-18 09:14:21'),
(242, 49, 'SPECIAL', NULL, 'Thermal Roll', 3, 1, '2026-12-18 09:14:21', '2026-12-18 09:14:21'),
(243, 49, 'SPECIAL', NULL, 'Masker Hitam', 3, 1, '2026-12-18 09:14:21', '2026-12-18 09:14:21'),
(244, 49, 'STOCK', 77, NULL, 3, 1, '2026-12-18 09:14:21', '2026-12-18 09:14:21'),
(245, 50, 'SPECIAL', NULL, 'Tissue Kering', 3, 1, '2026-12-22 03:31:55', '2026-12-22 03:31:55'),
(246, 50, 'SPECIAL', NULL, 'Aqua Cube 220', 2, 1, '2026-12-22 03:31:55', '2026-12-22 03:31:55'),
(247, 50, 'SPECIAL', NULL, 'Esensial Oil', 1, 1, '2026-12-22 03:31:55', '2026-12-22 03:31:55'),
(248, 51, 'SPECIAL', NULL, 'Pulpen Jel Hitam', 3, 1, '2026-12-22 03:53:07', '2026-12-22 03:53:07'),
(249, 51, 'SPECIAL', NULL, 'Tinta Stampel', 5, 2, '2026-12-22 03:53:07', '2026-12-22 03:53:07'),
(250, 51, 'SPECIAL', NULL, 'Tissue Nice', 1, 7, '2026-12-22 03:53:07', '2026-12-22 03:53:07'),
(251, 51, 'SPECIAL', NULL, 'Tissue Basah Cusson Baby', 1, 2, '2026-12-22 03:53:07', '2026-12-22 03:53:07'),
(252, 51, 'SPECIAL', NULL, 'Esential Oil', 5, 1, '2026-12-22 03:53:07', '2026-12-22 03:53:07'),
(253, 52, 'SPECIAL', NULL, 'Tissue Kering', 1, 2, '2026-12-22 03:56:39', '2026-12-22 03:56:39'),
(254, 52, 'STOCK', 46, NULL, 1, 1, '2026-12-22 03:56:39', '2026-12-22 03:56:39'),
(255, 52, 'STOCK', 75, NULL, 3, 1, '2026-12-22 03:56:39', '2026-12-22 03:56:39'),
(256, 52, 'STOCK', 5, NULL, 3, 2, '2026-12-22 03:56:39', '2026-12-22 03:56:39'),
(257, 52, 'STOCK', 15, NULL, 2, 1, '2026-12-22 03:56:39', '2026-12-22 03:56:39'),
(258, 52, 'STOCK', 22, NULL, 1, 1, '2026-12-22 03:56:39', '2026-12-22 03:56:39'),
(259, 53, 'SPECIAL', NULL, 'Alcohol Swab', 2, 2, '2026-12-22 03:57:56', '2026-12-22 03:57:56'),
(260, 53, 'SPECIAL', NULL, 'Essential Oil', 5, 1, '2026-12-22 03:57:56', '2026-12-22 03:57:56'),
(261, 53, 'SPECIAL', NULL, 'Aqua', 3, 1, '2026-12-22 03:57:56', '2026-12-22 03:57:56'),
(262, 53, 'SPECIAL', NULL, 'Tissue Kering', 3, 2, '2026-12-22 03:57:56', '2026-12-22 03:57:56'),
(263, 53, 'STOCK', 7, NULL, 2, 1, '2026-12-22 03:57:56', '2026-12-22 03:57:56'),
(264, 53, 'STOCK', 89, NULL, 3, 1, '2026-12-22 03:57:56', '2026-12-22 03:57:56'),
(265, 53, 'STOCK', 14, NULL, 5, 1, '2026-12-22 03:57:56', '2026-12-22 03:57:56'),
(266, 53, 'STOCK', 47, NULL, 1, 1, '2026-12-22 03:57:56', '2026-12-22 03:57:56'),
(267, 53, 'STOCK', 71, NULL, 1, 1, '2026-12-22 03:57:56', '2026-12-22 03:57:56'),
(268, 53, 'STOCK', 22, NULL, 1, 2, '2026-12-22 03:57:56', '2026-12-22 03:57:56'),
(269, 53, 'STOCK', 45, NULL, 1, 1, '2026-12-22 03:57:56', '2026-12-22 03:57:56'),
(270, 54, 'SPECIAL', NULL, 'Aqua Cube', 6, 1, '2026-12-22 03:58:22', '2026-12-22 03:58:22'),
(271, 54, 'SPECIAL', NULL, 'tissue kering', 1, 2, '2026-12-22 03:58:22', '2026-12-22 03:58:22'),
(272, 54, 'SPECIAL', NULL, 'Post It', 1, 2, '2026-12-22 03:58:22', '2026-12-22 03:58:22'),
(273, 54, 'SPECIAL', NULL, 'essential oil', 5, 2, '2026-12-22 03:58:22', '2026-12-22 03:58:22'),
(274, 55, 'SPECIAL', NULL, 'Aqua Cube', 6, 1, '2026-12-22 03:59:50', '2026-12-22 03:59:50'),
(275, 55, 'SPECIAL', NULL, 'essential oil', 5, 1, '2026-12-22 03:59:50', '2026-12-22 03:59:50'),
(276, 55, 'STOCK', 14, NULL, 5, 1, '2026-12-22 03:59:50', '2026-12-22 03:59:50'),
(277, 55, 'STOCK', 5, NULL, 3, 2, '2026-12-22 03:59:50', '2026-12-22 03:59:50'),
(278, 55, 'STOCK', 81, NULL, 1, 2, '2026-12-22 03:59:50', '2026-12-22 03:59:50'),
(279, 55, 'STOCK', 22, NULL, 1, 2, '2026-12-22 03:59:50', '2026-12-22 03:59:50'),
(280, 55, 'STOCK', 21, NULL, 4, 1, '2026-12-22 03:59:50', '2026-12-22 03:59:50'),
(281, 55, 'STOCK', 87, NULL, 1, 1, '2026-12-22 03:59:50', '2026-12-22 03:59:50'),
(282, 56, 'STOCK', 4, NULL, 2, 1, '2026-12-22 04:00:23', '2026-12-22 04:00:23'),
(283, 56, 'STOCK', 46, NULL, 1, 1, '2026-12-22 04:00:23', '2026-12-22 04:00:23'),
(284, 56, 'STOCK', 7, NULL, 2, 1, '2026-12-22 04:00:23', '2026-12-22 04:00:23'),
(285, 56, 'STOCK', 5, NULL, 3, 2, '2026-12-22 04:00:23', '2026-12-22 04:00:23'),
(286, 56, 'STOCK', 6, NULL, 2, 1, '2026-12-22 04:00:23', '2026-12-22 04:00:23'),
(287, 56, 'STOCK', 77, NULL, 3, 1, '2026-12-22 04:00:23', '2026-12-22 04:00:23'),
(288, 56, 'STOCK', 17, NULL, 5, 1, '2026-12-22 04:00:23', '2026-12-22 04:00:23'),
(289, 56, 'STOCK', 37, NULL, 3, 1, '2026-12-22 04:00:23', '2026-12-22 04:00:23'),
(290, 56, 'STOCK', 35, NULL, 3, 1, '2026-12-22 04:00:23', '2026-12-22 04:00:23'),
(291, 56, 'STOCK', 55, NULL, 1, 1, '2026-12-22 04:00:23', '2026-12-22 04:00:23'),
(292, 56, 'STOCK', 21, NULL, 4, 3, '2026-12-22 04:00:23', '2026-12-22 04:00:23'),
(293, 56, 'STOCK', 68, NULL, 3, 1, '2026-12-22 04:00:23', '2026-12-22 04:00:23'),
(294, 56, 'STOCK', 71, NULL, 1, 1, '2026-12-22 04:00:23', '2026-12-22 04:00:23'),
(295, 57, 'SPECIAL', NULL, 'Alcohol Swab', 2, 1, '2026-12-22 04:01:24', '2026-12-22 04:01:24'),
(296, 57, 'SPECIAL', NULL, 'Tissue Nice Kotak', 1, 6, '2026-12-22 04:01:24', '2026-12-22 04:01:24'),
(297, 57, 'SPECIAL', NULL, 'Baterai AA (A2)', 3, 2, '2026-12-22 04:01:24', '2026-12-22 04:01:24'),
(298, 57, 'SPECIAL', NULL, 'Essential Oil', 5, 1, '2026-12-22 04:01:24', '2026-12-22 04:01:24'),
(299, 57, 'SPECIAL', NULL, 'Post it', 1, 2, '2026-12-22 04:01:24', '2026-12-22 04:01:24'),
(300, 57, 'STOCK', 21, NULL, 4, 2, '2026-12-22 04:01:24', '2026-12-22 04:01:24'),
(301, 57, 'STOCK', 71, NULL, 1, 1, '2026-12-22 04:01:24', '2026-12-22 04:01:24'),
(302, 57, 'STOCK', 12, NULL, 5, 1, '2026-12-22 04:01:24', '2026-12-22 04:01:24'),
(303, 57, 'STOCK', 77, NULL, 3, 2, '2026-12-22 04:01:24', '2026-12-22 04:01:24'),
(304, 57, 'STOCK', 5, NULL, 3, 6, '2026-12-22 04:01:24', '2026-12-22 04:01:24'),
(305, 58, 'STOCK', 5, NULL, 3, 2, '2026-12-22 04:01:45', '2026-12-22 04:01:45'),
(306, 58, 'STOCK', 6, NULL, 2, 3, '2026-12-22 04:01:45', '2026-12-22 04:01:45'),
(307, 58, 'STOCK', 4, NULL, 2, 3, '2026-12-22 04:01:45', '2026-12-22 04:01:45'),
(308, 58, 'STOCK', 46, NULL, 1, 1, '2026-12-22 04:01:45', '2026-12-22 04:01:45'),
(309, 58, 'STOCK', 7, NULL, 2, 1, '2026-12-22 04:01:45', '2026-12-22 04:01:45'),
(310, 58, 'STOCK', 90, NULL, 1, 1, '2026-12-22 04:01:45', '2026-12-22 04:01:45'),
(311, 58, 'STOCK', 27, NULL, 4, 1, '2026-12-22 04:01:45', '2026-12-22 04:01:45'),
(312, 58, 'STOCK', 21, NULL, 4, 3, '2026-12-22 04:01:45', '2026-12-22 04:01:45'),
(313, 59, 'STOCK', 21, NULL, 4, 3, '2026-12-22 04:02:11', '2026-12-22 04:02:11'),
(314, 59, 'STOCK', 6, NULL, 2, 2, '2026-12-22 04:02:11', '2026-12-22 04:02:11'),
(315, 59, 'STOCK', 5, NULL, 3, 1, '2026-12-22 04:02:11', '2026-12-22 04:02:11'),
(316, 59, 'STOCK', 7, NULL, 2, 1, '2026-12-22 04:02:11', '2026-12-22 04:02:11'),
(317, 59, 'STOCK', 19, NULL, 2, 1, '2026-12-22 04:02:11', '2026-12-22 04:02:11');

-- --------------------------------------------------------

--
-- Table structure for table `purchase_order_request_items`
--

CREATE TABLE `purchase_order_request_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `purchase_order_item_id` bigint(20) UNSIGNED NOT NULL,
  `purchase_request_item_id` bigint(20) UNSIGNED NOT NULL,
  `allocated_quantity` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `purchase_order_request_items`
--

INSERT INTO `purchase_order_request_items` (`id`, `purchase_order_item_id`, `purchase_request_item_id`, `allocated_quantity`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 1, '2026-10-23 06:54:04', '2026-10-23 06:54:04'),
(2, 2, 2, 1, '2026-10-23 06:54:04', '2026-10-23 06:54:04'),
(3, 3, 3, 1, '2026-10-23 06:54:04', '2026-10-23 06:54:04'),
(4, 4, 4, 1, '2026-10-28 06:32:53', '2026-10-28 06:32:53'),
(5, 5, 5, 4, '2026-10-28 06:32:53', '2026-10-28 06:32:53'),
(6, 6, 6, 1, '2026-10-28 07:17:05', '2026-10-28 07:17:05'),
(7, 7, 27, 1, '2026-11-05 10:08:39', '2026-11-05 10:08:39'),
(8, 8, 28, 1, '2026-11-05 10:08:39', '2026-11-05 10:08:39'),
(9, 9, 29, 1, '2026-11-05 10:08:39', '2026-11-05 10:08:39'),
(10, 10, 30, 2, '2026-11-05 10:08:39', '2026-11-05 10:08:39'),
(11, 11, 31, 1, '2026-11-05 10:08:39', '2026-11-05 10:08:39'),
(12, 12, 55, 4, '2026-11-05 10:09:09', '2026-11-05 10:09:09'),
(13, 13, 56, 4, '2026-11-05 10:09:09', '2026-11-05 10:09:09'),
(14, 14, 57, 2, '2026-11-05 10:09:09', '2026-11-05 10:09:09'),
(15, 15, 61, 1, '2026-11-05 10:09:24', '2026-11-05 10:09:24'),
(16, 16, 62, 1, '2026-11-05 10:09:24', '2026-11-05 10:09:24'),
(17, 17, 44, 1, '2026-11-05 10:28:34', '2026-11-05 10:28:34'),
(18, 18, 45, 2, '2026-11-05 10:28:34', '2026-11-05 10:28:34'),
(19, 19, 47, 2, '2026-11-05 10:28:34', '2026-11-05 10:28:34'),
(20, 20, 48, 1, '2026-11-05 10:28:34', '2026-11-05 10:28:34'),
(21, 21, 49, 1, '2026-11-05 10:28:34', '2026-11-05 10:28:34'),
(22, 22, 50, 1, '2026-11-05 10:28:34', '2026-11-05 10:28:34'),
(23, 23, 51, 2, '2026-11-05 10:28:34', '2026-11-05 10:28:34'),
(24, 24, 52, 1, '2026-11-05 10:28:34', '2026-11-05 10:28:34'),
(25, 25, 65, 2, '2026-11-05 10:38:51', '2026-11-05 10:38:51'),
(26, 26, 66, 1, '2026-11-05 10:38:51', '2026-11-05 10:38:51'),
(27, 27, 68, 2, '2026-11-05 10:38:51', '2026-11-05 10:38:51'),
(28, 28, 69, 1, '2026-11-05 10:38:51', '2026-11-05 10:38:51'),
(29, 29, 70, 1, '2026-11-05 10:38:51', '2026-11-05 10:38:51'),
(30, 30, 71, 1, '2026-11-05 10:38:51', '2026-11-05 10:38:51'),
(31, 31, 72, 1, '2026-11-05 10:42:42', '2026-11-05 10:42:42'),
(32, 32, 73, 1, '2026-11-05 10:42:42', '2026-11-05 10:42:42'),
(33, 33, 75, 1, '2026-11-05 10:42:42', '2026-11-05 10:42:42'),
(34, 34, 76, 1, '2026-11-05 10:42:42', '2026-11-05 10:42:42'),
(35, 35, 79, 2, '2026-11-05 10:44:31', '2026-11-05 10:44:31'),
(36, 36, 81, 1, '2026-11-05 10:44:31', '2026-11-05 10:44:31'),
(37, 37, 82, 3, '2026-11-05 10:44:31', '2026-11-05 10:44:31'),
(38, 38, 83, 1, '2026-11-05 10:44:31', '2026-11-05 10:44:31'),
(39, 39, 84, 1, '2026-11-05 10:44:31', '2026-11-05 10:44:31'),
(40, 40, 85, 1, '2026-11-05 10:44:31', '2026-11-05 10:44:31'),
(41, 41, 87, 1, '2026-11-05 10:44:31', '2026-11-05 10:44:31'),
(42, 42, 89, 1, '2026-11-05 10:50:49', '2026-11-05 10:50:49'),
(43, 43, 91, 1, '2026-11-05 10:50:49', '2026-11-05 10:50:49'),
(44, 44, 93, 1, '2026-11-05 10:50:49', '2026-11-05 10:50:49'),
(45, 45, 95, 2, '2026-11-05 10:50:49', '2026-11-05 10:50:49'),
(46, 46, 96, 1, '2026-11-05 10:50:49', '2026-11-05 10:50:49'),
(47, 47, 111, 1, '2026-11-12 09:09:44', '2026-11-12 09:09:44'),
(48, 48, 112, 2, '2026-11-12 09:09:44', '2026-11-12 09:09:44'),
(49, 49, 114, 1, '2026-11-12 09:09:44', '2026-11-12 09:09:44'),
(50, 50, 115, 1, '2026-11-12 09:09:44', '2026-11-12 09:09:44'),
(51, 51, 109, 2, '2026-11-12 09:09:44', '2026-11-12 09:09:44'),
(52, 52, 110, 2, '2026-11-12 09:09:44', '2026-11-12 09:09:44'),
(53, 53, 138, 1, '2026-11-12 09:10:16', '2026-11-12 09:10:16'),
(54, 54, 135, 1, '2026-11-12 09:10:16', '2026-11-12 09:10:16'),
(55, 55, 136, 1, '2026-11-12 09:10:16', '2026-11-12 09:10:16'),
(56, 56, 137, 1, '2026-11-12 09:10:16', '2026-11-12 09:10:16'),
(57, 57, 121, 1, '2026-11-12 09:11:23', '2026-11-12 09:11:23'),
(58, 58, 122, 1, '2026-11-12 09:11:23', '2026-11-12 09:11:23'),
(59, 59, 119, 1, '2026-11-12 09:11:23', '2026-11-12 09:11:23'),
(60, 60, 120, 1, '2026-11-12 09:11:23', '2026-11-12 09:11:23'),
(61, 61, 123, 1, '2026-11-12 09:11:37', '2026-11-12 09:11:37'),
(62, 62, 124, 2, '2026-11-12 09:11:37', '2026-11-12 09:11:37'),
(63, 63, 125, 1, '2026-11-12 09:12:00', '2026-11-12 09:12:00'),
(64, 64, 126, 2, '2026-11-12 09:12:00', '2026-11-12 09:12:00'),
(65, 65, 127, 2, '2026-11-12 09:12:00', '2026-11-12 09:12:00'),
(66, 66, 128, 1, '2026-11-12 09:12:00', '2026-11-12 09:12:00'),
(67, 67, 129, 2, '2026-11-12 09:12:00', '2026-11-12 09:12:00'),
(68, 68, 130, 1, '2026-11-12 09:12:00', '2026-11-12 09:12:00'),
(69, 69, 134, 1, '2026-11-12 09:12:17', '2026-11-12 09:12:17'),
(70, 70, 131, 1, '2026-11-12 09:12:17', '2026-11-12 09:12:17'),
(71, 71, 132, 1, '2026-11-12 09:12:17', '2026-11-12 09:12:17'),
(72, 72, 133, 2, '2026-11-12 09:12:17', '2026-11-12 09:12:17'),
(73, 73, 139, 1, '2026-11-12 09:12:51', '2026-11-12 09:12:51'),
(74, 74, 140, 1, '2026-11-12 09:12:51', '2026-11-12 09:12:51'),
(75, 75, 141, 1, '2026-11-12 09:12:51', '2026-11-12 09:12:51'),
(76, 76, 142, 2, '2026-11-12 09:12:51', '2026-11-12 09:12:51'),
(77, 77, 143, 1, '2026-11-12 09:12:51', '2026-11-12 09:12:51'),
(78, 78, 144, 1, '2026-11-12 09:12:51', '2026-11-12 09:12:51'),
(79, 79, 148, 1, '2026-11-12 09:13:23', '2026-11-12 09:13:23'),
(80, 80, 149, 1, '2026-11-12 09:13:23', '2026-11-12 09:13:23'),
(81, 81, 150, 2, '2026-11-12 09:13:23', '2026-11-12 09:13:23'),
(82, 82, 151, 2, '2026-11-12 09:13:23', '2026-11-12 09:13:23'),
(83, 83, 152, 1, '2026-11-12 09:13:23', '2026-11-12 09:13:23'),
(84, 84, 153, 2, '2026-11-12 09:13:23', '2026-11-12 09:13:23'),
(85, 85, 154, 1, '2026-11-12 09:13:23', '2026-11-12 09:13:23'),
(86, 86, 155, 2, '2026-11-12 09:13:23', '2026-11-12 09:13:23'),
(87, 87, 156, 1, '2026-11-12 09:13:23', '2026-11-12 09:13:23'),
(88, 88, 157, 3, '2026-11-12 09:13:23', '2026-11-12 09:13:23'),
(89, 89, 158, 2, '2026-11-12 09:13:23', '2026-11-12 09:13:23'),
(90, 90, 159, 1, '2026-11-12 09:13:23', '2026-11-12 09:13:23'),
(91, 91, 160, 3, '2026-11-12 09:13:23', '2026-11-12 09:13:23'),
(92, 92, 161, 1, '2026-11-12 09:13:23', '2026-11-12 09:13:23'),
(93, 93, 189, 2, '2026-11-12 09:14:09', '2026-11-12 09:14:09'),
(94, 94, 176, 1, '2026-11-12 09:14:09', '2026-11-12 09:14:09'),
(95, 95, 177, 2, '2026-11-12 09:14:09', '2026-11-12 09:14:09'),
(96, 96, 178, 3, '2026-11-12 09:14:09', '2026-11-12 09:14:09'),
(97, 97, 179, 6, '2026-11-12 09:14:09', '2026-11-12 09:14:09'),
(98, 98, 180, 1, '2026-11-12 09:14:09', '2026-11-12 09:14:09'),
(99, 99, 181, 1, '2026-11-12 09:14:09', '2026-11-12 09:14:09'),
(100, 100, 182, 1, '2026-11-12 09:14:09', '2026-11-12 09:14:09'),
(101, 101, 183, 2, '2026-11-12 09:14:09', '2026-11-12 09:14:09'),
(102, 102, 184, 1, '2026-11-12 09:14:09', '2026-11-12 09:14:09'),
(103, 103, 185, 1, '2026-11-12 09:14:09', '2026-11-12 09:14:09'),
(104, 104, 186, 2, '2026-11-12 09:14:09', '2026-11-12 09:14:09'),
(105, 105, 58, 1, '2026-11-12 09:47:33', '2026-11-12 09:47:33'),
(106, 106, 59, 1, '2026-11-12 09:47:33', '2026-11-12 09:47:33'),
(107, 107, 63, 1, '2026-11-12 09:47:33', '2026-11-12 09:47:33'),
(108, 108, 77, 1, '2026-11-12 09:47:33', '2026-11-12 09:47:33'),
(109, 109, 211, 2, '2026-11-16 06:20:33', '2026-11-16 06:20:33'),
(110, 110, 212, 1, '2026-11-16 06:20:33', '2026-11-16 06:20:33'),
(111, 111, 213, 1, '2026-11-16 06:20:33', '2026-11-16 06:20:33'),
(112, 112, 214, 1, '2026-11-16 06:20:33', '2026-11-16 06:20:33'),
(113, 113, 193, 2, '2026-11-19 04:32:58', '2026-11-19 04:32:58'),
(114, 114, 195, 2, '2026-11-19 04:32:58', '2026-11-19 04:32:58'),
(115, 115, 196, 2, '2026-11-19 04:32:58', '2026-11-19 04:32:58'),
(116, 116, 197, 1, '2026-11-19 04:32:58', '2026-11-19 04:32:58'),
(117, 117, 198, 1, '2026-11-19 04:32:58', '2026-11-19 04:32:58'),
(118, 118, 199, 1, '2026-11-19 04:32:58', '2026-11-19 04:32:58'),
(119, 119, 207, 1, '2026-11-19 04:40:35', '2026-11-19 04:40:35'),
(120, 120, 209, 1, '2026-11-19 04:40:35', '2026-11-19 04:40:35'),
(121, 121, 210, 1, '2026-11-19 04:40:35', '2026-11-19 04:40:35'),
(122, 122, 201, 2, '2026-11-19 04:40:35', '2026-11-19 04:40:35'),
(123, 123, 202, 1, '2026-11-19 04:40:35', '2026-11-19 04:40:35'),
(124, 124, 203, 4, '2026-11-19 04:40:35', '2026-11-19 04:40:35'),
(125, 125, 204, 4, '2026-11-19 04:40:35', '2026-11-19 04:40:35'),
(126, 126, 205, 1, '2026-11-19 04:40:35', '2026-11-19 04:40:35'),
(127, 127, 206, 2, '2026-11-19 04:40:35', '2026-11-19 04:40:35'),
(128, 128, 215, 1, '2026-11-19 04:40:50', '2026-11-19 04:40:50'),
(129, 129, 216, 2, '2026-11-19 04:40:50', '2026-11-19 04:40:50'),
(130, 130, 217, 3, '2026-11-19 04:40:50', '2026-11-19 04:40:50'),
(131, 131, 218, 2, '2026-11-19 04:40:50', '2026-11-19 04:40:50'),
(132, 132, 219, 2, '2026-11-19 04:40:50', '2026-11-19 04:40:50'),
(133, 133, 220, 1, '2026-11-19 04:40:50', '2026-11-19 04:40:50'),
(134, 134, 221, 1, '2026-11-19 04:41:06', '2026-11-19 04:41:06'),
(135, 135, 222, 2, '2026-11-19 04:41:06', '2026-11-19 04:41:06'),
(136, 136, 223, 1, '2026-11-19 04:41:06', '2026-11-19 04:41:06'),
(137, 137, 224, 2, '2026-11-19 04:41:06', '2026-11-19 04:41:06'),
(138, 138, 225, 1, '2026-11-19 04:41:06', '2026-11-19 04:41:06'),
(139, 139, 226, 2, '2026-11-19 04:41:06', '2026-11-19 04:41:06'),
(140, 140, 227, 1, '2026-11-19 04:41:06', '2026-11-19 04:41:06'),
(141, 141, 228, 2, '2026-11-19 04:41:06', '2026-11-19 04:41:06'),
(142, 142, 229, 2, '2026-11-19 04:41:06', '2026-11-19 04:41:06'),
(143, 143, 230, 2, '2026-11-19 04:41:06', '2026-11-19 04:41:06'),
(144, 144, 236, 1, '2026-11-19 04:41:36', '2026-11-19 04:41:36'),
(145, 145, 237, 1, '2026-11-19 04:41:36', '2026-11-19 04:41:36'),
(146, 146, 238, 2, '2026-11-19 04:41:36', '2026-11-19 04:41:36'),
(147, 147, 232, 1, '2026-11-19 04:41:36', '2026-11-19 04:41:36'),
(148, 148, 233, 2, '2026-11-19 04:41:36', '2026-11-19 04:41:36'),
(149, 149, 234, 1, '2026-11-19 04:41:36', '2026-11-19 04:41:36'),
(150, 150, 235, 1, '2026-11-19 04:41:36', '2026-11-19 04:41:36'),
(151, 151, 239, 3, '2026-11-19 04:42:01', '2026-11-19 04:42:01'),
(152, 152, 240, 1, '2026-11-19 04:42:01', '2026-11-19 04:42:01'),
(153, 153, 241, 2, '2026-11-19 04:42:01', '2026-11-19 04:42:01'),
(154, 154, 242, 1, '2026-11-19 04:42:01', '2026-11-19 04:42:01'),
(155, 155, 243, 1, '2026-11-19 04:42:01', '2026-11-19 04:42:01'),
(156, 156, 244, 1, '2026-11-19 04:42:01', '2026-11-19 04:42:01'),
(157, 157, 245, 1, '2026-11-19 04:42:01', '2026-11-19 04:42:01'),
(158, 158, 247, 1, '2026-11-19 04:42:01', '2026-11-19 04:42:01'),
(159, 159, 253, 1, '2026-11-19 04:42:37', '2026-11-19 04:42:37'),
(160, 160, 254, 1, '2026-11-19 04:42:37', '2026-11-19 04:42:37'),
(161, 161, 255, 2, '2026-11-19 04:42:37', '2026-11-19 04:42:37'),
(162, 162, 250, 1, '2026-11-19 04:42:37', '2026-11-19 04:42:37'),
(163, 163, 251, 2, '2026-11-19 04:42:37', '2026-11-19 04:42:37'),
(164, 164, 252, 1, '2026-11-19 04:42:37', '2026-11-19 04:42:37'),
(165, 165, 266, 1, '2026-11-19 04:43:22', '2026-11-19 04:43:22'),
(166, 166, 267, 1, '2026-11-19 04:43:22', '2026-11-19 04:43:22'),
(167, 167, 256, 7, '2026-11-19 04:43:22', '2026-11-19 04:43:22'),
(168, 168, 257, 2, '2026-11-19 04:43:22', '2026-11-19 04:43:22'),
(169, 169, 258, 3, '2026-11-19 04:43:22', '2026-11-19 04:43:22'),
(170, 170, 259, 3, '2026-11-19 04:43:22', '2026-11-19 04:43:22'),
(171, 171, 260, 2, '2026-11-19 04:43:23', '2026-11-19 04:43:23'),
(172, 172, 261, 2, '2026-11-19 04:43:23', '2026-11-19 04:43:23'),
(173, 173, 388, 1, '2026-11-23 06:21:18', '2026-11-23 06:21:18'),
(174, 174, 389, 1, '2026-11-23 06:21:18', '2026-11-23 06:21:18'),
(175, 175, 371, 2, '2026-11-26 13:09:12', '2026-11-26 13:09:12'),
(176, 176, 372, 1, '2026-11-26 13:09:12', '2026-11-26 13:09:12'),
(177, 177, 373, 1, '2026-11-26 13:09:12', '2026-11-26 13:09:12'),
(178, 178, 374, 1, '2026-11-26 13:09:12', '2026-11-26 13:09:12'),
(179, 179, 375, 1, '2026-11-26 13:09:12', '2026-11-26 13:09:12'),
(180, 180, 376, 1, '2026-11-26 13:09:12', '2026-11-26 13:09:12'),
(181, 181, 377, 1, '2026-11-26 13:09:12', '2026-11-26 13:09:12'),
(182, 182, 378, 1, '2026-11-26 13:09:12', '2026-11-26 13:09:12'),
(183, 183, 368, 1, '2026-11-26 13:31:45', '2026-11-26 13:31:45'),
(184, 184, 369, 1, '2026-11-26 13:31:45', '2026-11-26 13:31:45'),
(185, 185, 370, 1, '2026-11-26 13:31:45', '2026-11-26 13:31:45'),
(186, 186, 367, 1, '2026-11-26 13:32:15', '2026-11-26 13:32:15'),
(187, 187, 299, 1, '2026-11-26 13:36:14', '2026-11-26 13:36:14'),
(188, 188, 442, 1, '2026-12-03 02:37:50', '2026-12-03 02:37:50'),
(189, 189, 443, 4, '2026-12-03 02:37:50', '2026-12-03 02:37:50'),
(190, 190, 444, 4, '2026-12-03 02:37:50', '2026-12-03 02:37:50'),
(191, 191, 445, 2, '2026-12-03 02:37:50', '2026-12-03 02:37:50'),
(192, 192, 446, 2, '2026-12-03 02:37:50', '2026-12-03 02:37:50'),
(193, 193, 435, 1, '2026-12-03 02:37:50', '2026-12-03 02:37:50'),
(194, 194, 436, 2, '2026-12-03 02:37:50', '2026-12-03 02:37:50'),
(195, 195, 437, 1, '2026-12-03 02:37:50', '2026-12-03 02:37:50'),
(196, 196, 438, 1, '2026-12-03 02:37:50', '2026-12-03 02:37:50'),
(197, 197, 439, 1, '2026-12-03 02:37:50', '2026-12-03 02:37:50'),
(198, 198, 440, 2, '2026-12-03 02:37:50', '2026-12-03 02:37:50'),
(199, 199, 441, 1, '2026-12-03 02:37:50', '2026-12-03 02:37:50'),
(200, 200, 453, 1, '2026-12-03 03:50:34', '2026-12-03 03:50:34'),
(201, 201, 364, 3, '2026-12-07 03:46:39', '2026-12-07 03:46:39'),
(202, 202, 365, 4, '2026-12-07 03:46:39', '2026-12-07 03:46:39'),
(203, 203, 366, 1, '2026-12-07 03:46:39', '2026-12-07 03:46:39'),
(204, 204, 352, 3, '2026-12-07 03:46:39', '2026-12-07 03:46:39'),
(205, 205, 353, 1, '2026-12-07 03:46:39', '2026-12-07 03:46:39'),
(206, 206, 354, 1, '2026-12-07 03:46:39', '2026-12-07 03:46:39'),
(207, 207, 355, 1, '2026-12-07 03:46:39', '2026-12-07 03:46:39'),
(208, 208, 356, 6, '2026-12-07 03:46:39', '2026-12-07 03:46:39'),
(209, 209, 357, 1, '2026-12-07 03:46:39', '2026-12-07 03:46:39'),
(210, 210, 358, 1, '2026-12-07 03:46:39', '2026-12-07 03:46:39'),
(211, 211, 359, 2, '2026-12-07 03:46:39', '2026-12-07 03:46:39'),
(212, 212, 360, 1, '2026-12-07 03:46:39', '2026-12-07 03:46:39'),
(213, 213, 361, 1, '2026-12-07 03:46:39', '2026-12-07 03:46:39'),
(214, 214, 362, 1, '2026-12-07 03:46:39', '2026-12-07 03:46:39'),
(215, 215, 363, 1, '2026-12-07 03:46:39', '2026-12-07 03:46:39'),
(216, 216, 468, 2, '2026-12-10 04:09:49', '2026-12-10 04:09:49'),
(217, 217, 496, 1, '2026-12-18 08:50:58', '2026-12-18 08:50:58'),
(218, 218, 498, 1, '2026-12-18 08:50:58', '2026-12-18 08:50:58'),
(219, 219, 500, 2, '2026-12-18 08:50:58', '2026-12-18 08:50:58'),
(220, 220, 501, 1, '2026-12-18 08:50:58', '2026-12-18 08:50:58'),
(221, 221, 492, 1, '2026-12-18 08:50:58', '2026-12-18 08:50:58'),
(222, 222, 493, 1, '2026-12-18 08:50:58', '2026-12-18 08:50:58'),
(223, 223, 502, 1, '2026-12-18 08:51:59', '2026-12-18 08:51:59'),
(224, 224, 503, 1, '2026-12-18 08:51:59', '2026-12-18 08:51:59'),
(225, 225, 491, 3, '2026-12-18 08:59:02', '2026-12-18 08:59:02'),
(226, 226, 480, 2, '2026-12-18 08:59:02', '2026-12-18 08:59:02'),
(227, 227, 482, 2, '2026-12-18 08:59:02', '2026-12-18 08:59:02'),
(228, 228, 483, 2, '2026-12-18 08:59:02', '2026-12-18 08:59:02'),
(229, 229, 486, 3, '2026-12-18 08:59:02', '2026-12-18 08:59:02'),
(230, 230, 505, 1, '2026-12-18 09:09:18', '2026-12-18 09:09:18'),
(231, 231, 506, 1, '2026-12-18 09:09:18', '2026-12-18 09:09:18'),
(232, 232, 516, 2, '2026-12-18 09:09:43', '2026-12-18 09:09:43'),
(233, 233, 510, 1, '2026-12-18 09:11:02', '2026-12-18 09:11:02'),
(234, 234, 512, 2, '2026-12-18 09:11:02', '2026-12-18 09:11:02'),
(235, 235, 513, 2, '2026-12-18 09:11:02', '2026-12-18 09:11:02'),
(236, 236, 514, 1, '2026-12-18 09:11:02', '2026-12-18 09:11:02'),
(237, 237, 509, 1, '2026-12-18 09:11:02', '2026-12-18 09:11:02'),
(238, 238, 519, 1, '2026-12-18 09:13:19', '2026-12-18 09:13:19'),
(239, 239, 520, 1, '2026-12-18 09:13:19', '2026-12-18 09:13:19'),
(240, 240, 524, 2, '2026-12-18 09:14:21', '2026-12-18 09:14:21'),
(241, 241, 526, 1, '2026-12-18 09:14:21', '2026-12-18 09:14:21'),
(242, 242, 527, 1, '2026-12-18 09:14:21', '2026-12-18 09:14:21'),
(243, 243, 529, 1, '2026-12-18 09:14:21', '2026-12-18 09:14:21'),
(244, 244, 522, 1, '2026-12-18 09:14:21', '2026-12-18 09:14:21'),
(245, 245, 611, 1, '2026-12-22 03:31:55', '2026-12-22 03:31:55'),
(246, 246, 612, 1, '2026-12-22 03:31:55', '2026-12-22 03:31:55'),
(247, 247, 613, 1, '2026-12-22 03:31:55', '2026-12-22 03:31:55'),
(248, 248, 606, 1, '2026-12-22 03:53:07', '2026-12-22 03:53:07'),
(249, 249, 607, 2, '2026-12-22 03:53:07', '2026-12-22 03:53:07'),
(250, 250, 608, 7, '2026-12-22 03:53:07', '2026-12-22 03:53:07'),
(251, 251, 609, 2, '2026-12-22 03:53:07', '2026-12-22 03:53:07'),
(252, 252, 610, 1, '2026-12-22 03:53:07', '2026-12-22 03:53:07'),
(253, 253, 604, 2, '2026-12-22 03:56:39', '2026-12-22 03:56:39'),
(254, 254, 599, 1, '2026-12-22 03:56:39', '2026-12-22 03:56:39'),
(255, 255, 600, 1, '2026-12-22 03:56:39', '2026-12-22 03:56:39'),
(256, 256, 601, 2, '2026-12-22 03:56:39', '2026-12-22 03:56:39'),
(257, 257, 602, 1, '2026-12-22 03:56:39', '2026-12-22 03:56:39'),
(258, 258, 603, 1, '2026-12-22 03:56:39', '2026-12-22 03:56:39'),
(259, 259, 590, 2, '2026-12-22 03:57:56', '2026-12-22 03:57:56'),
(260, 260, 591, 1, '2026-12-22 03:57:56', '2026-12-22 03:57:56'),
(261, 261, 592, 1, '2026-12-22 03:57:56', '2026-12-22 03:57:56'),
(262, 262, 593, 2, '2026-12-22 03:57:56', '2026-12-22 03:57:56'),
(263, 263, 583, 1, '2026-12-22 03:57:56', '2026-12-22 03:57:56'),
(264, 264, 584, 1, '2026-12-22 03:57:56', '2026-12-22 03:57:56'),
(265, 265, 585, 1, '2026-12-22 03:57:56', '2026-12-22 03:57:56'),
(266, 266, 586, 1, '2026-12-22 03:57:56', '2026-12-22 03:57:56'),
(267, 267, 587, 1, '2026-12-22 03:57:56', '2026-12-22 03:57:56'),
(268, 268, 588, 2, '2026-12-22 03:57:56', '2026-12-22 03:57:56'),
(269, 269, 589, 1, '2026-12-22 03:57:56', '2026-12-22 03:57:56'),
(270, 270, 579, 1, '2026-12-22 03:58:22', '2026-12-22 03:58:22'),
(271, 271, 580, 2, '2026-12-22 03:58:22', '2026-12-22 03:58:22'),
(272, 272, 581, 2, '2026-12-22 03:58:22', '2026-12-22 03:58:22'),
(273, 273, 582, 2, '2026-12-22 03:58:22', '2026-12-22 03:58:22'),
(274, 274, 576, 1, '2026-12-22 03:59:50', '2026-12-22 03:59:50'),
(275, 275, 577, 1, '2026-12-22 03:59:50', '2026-12-22 03:59:50'),
(276, 276, 570, 1, '2026-12-22 03:59:50', '2026-12-22 03:59:50'),
(277, 277, 571, 2, '2026-12-22 03:59:50', '2026-12-22 03:59:50'),
(278, 278, 572, 2, '2026-12-22 03:59:50', '2026-12-22 03:59:50'),
(279, 279, 573, 2, '2026-12-22 03:59:50', '2026-12-22 03:59:50'),
(280, 280, 574, 1, '2026-12-22 03:59:50', '2026-12-22 03:59:50'),
(281, 281, 575, 1, '2026-12-22 03:59:50', '2026-12-22 03:59:50'),
(282, 282, 557, 1, '2026-12-22 04:00:23', '2026-12-22 04:00:23'),
(283, 283, 558, 1, '2026-12-22 04:00:23', '2026-12-22 04:00:23'),
(284, 284, 559, 1, '2026-12-22 04:00:23', '2026-12-22 04:00:23'),
(285, 285, 560, 2, '2026-12-22 04:00:23', '2026-12-22 04:00:23'),
(286, 286, 561, 1, '2026-12-22 04:00:23', '2026-12-22 04:00:23'),
(287, 287, 562, 1, '2026-12-22 04:00:23', '2026-12-22 04:00:23'),
(288, 288, 563, 1, '2026-12-22 04:00:23', '2026-12-22 04:00:23'),
(289, 289, 564, 1, '2026-12-22 04:00:23', '2026-12-22 04:00:23'),
(290, 290, 565, 1, '2026-12-22 04:00:23', '2026-12-22 04:00:23'),
(291, 291, 566, 1, '2026-12-22 04:00:23', '2026-12-22 04:00:23'),
(292, 292, 567, 3, '2026-12-22 04:00:23', '2026-12-22 04:00:23'),
(293, 293, 568, 1, '2026-12-22 04:00:23', '2026-12-22 04:00:23'),
(294, 294, 569, 1, '2026-12-22 04:00:23', '2026-12-22 04:00:23'),
(295, 295, 619, 1, '2026-12-22 04:01:24', '2026-12-22 04:01:24'),
(296, 296, 620, 6, '2026-12-22 04:01:24', '2026-12-22 04:01:24'),
(297, 297, 621, 2, '2026-12-22 04:01:24', '2026-12-22 04:01:24'),
(298, 298, 622, 1, '2026-12-22 04:01:24', '2026-12-22 04:01:24'),
(299, 299, 623, 2, '2026-12-22 04:01:24', '2026-12-22 04:01:24'),
(300, 300, 614, 2, '2026-12-22 04:01:24', '2026-12-22 04:01:24'),
(301, 301, 615, 1, '2026-12-22 04:01:24', '2026-12-22 04:01:24'),
(302, 302, 616, 1, '2026-12-22 04:01:24', '2026-12-22 04:01:24'),
(303, 303, 617, 2, '2026-12-22 04:01:24', '2026-12-22 04:01:24'),
(304, 304, 618, 6, '2026-12-22 04:01:24', '2026-12-22 04:01:24'),
(305, 305, 532, 2, '2026-12-22 04:01:45', '2026-12-22 04:01:45'),
(306, 306, 533, 3, '2026-12-22 04:01:45', '2026-12-22 04:01:45'),
(307, 307, 534, 3, '2026-12-22 04:01:45', '2026-12-22 04:01:45'),
(308, 308, 535, 1, '2026-12-22 04:01:45', '2026-12-22 04:01:45'),
(309, 309, 536, 1, '2026-12-22 04:01:45', '2026-12-22 04:01:45'),
(310, 310, 537, 1, '2026-12-22 04:01:45', '2026-12-22 04:01:45'),
(311, 311, 538, 1, '2026-12-22 04:01:45', '2026-12-22 04:01:45'),
(312, 312, 539, 3, '2026-12-22 04:01:45', '2026-12-22 04:01:45'),
(313, 313, 552, 3, '2026-12-22 04:02:11', '2026-12-22 04:02:11'),
(314, 314, 553, 2, '2026-12-22 04:02:11', '2026-12-22 04:02:11'),
(315, 315, 554, 1, '2026-12-22 04:02:11', '2026-12-22 04:02:11'),
(316, 316, 555, 1, '2026-12-22 04:02:11', '2026-12-22 04:02:11'),
(317, 317, 556, 1, '2026-12-22 04:02:11', '2026-12-22 04:02:11');

-- --------------------------------------------------------

--
-- Table structure for table `purchase_order_sequences`
--

CREATE TABLE `purchase_order_sequences` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `period` varchar(7) NOT NULL,
  `last_number` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `purchase_order_sequences`
--

INSERT INTO `purchase_order_sequences` (`id`, `period`, `last_number`, `created_at`, `updated_at`) VALUES
(1, '2026/10', 3, '2026-10-23 06:54:04', '2026-10-28 07:17:05'),
(4, '2026/11', 34, '2026-11-05 10:08:39', '2026-11-26 13:36:14'),
(38, '2026/12', 22, '2026-12-03 02:37:50', '2026-12-22 04:02:11');

-- --------------------------------------------------------

--
-- Table structure for table `purchase_requests`
--

CREATE TABLE `purchase_requests` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `number` varchar(48) NOT NULL,
  `store_id` bigint(20) UNSIGNED NOT NULL,
  `requested_by` bigint(20) UNSIGNED NOT NULL,
  `required_date` date DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `status` varchar(24) NOT NULL,
  `submitted_at` timestamp NULL DEFAULT NULL,
  `processed_at` timestamp NULL DEFAULT NULL,
  `ordered_at` timestamp NULL DEFAULT NULL,
  `completed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `purchase_requests`
--

INSERT INTO `purchase_requests` (`id`, `number`, `store_id`, `requested_by`, `required_date`, `notes`, `status`, `submitted_at`, `processed_at`, `ordered_at`, `completed_at`, `created_at`, `updated_at`) VALUES
(1, 'REQ/KEMANG/2026/10/0001', 3, 5, NULL, NULL, 'PROCESSED', '2026-10-23 06:53:11', '2026-10-23 06:54:04', NULL, NULL, '2026-10-23 06:53:11', '2026-10-23 06:54:04'),
(2, 'REQ/KEMANG/2026/10/0002', 3, 5, '2026-10-30', 'Week4', 'PROCESSED', '2026-10-28 06:29:55', '2026-10-28 06:32:53', NULL, NULL, '2026-10-28 06:29:55', '2026-10-28 06:32:53'),
(3, 'REQ/KOKAS/2026/10/0001', 9, 13, '2026-11-02', 'November week 1', 'PROCESSED', '2026-11-02 03:46:12', '2026-11-05 10:28:34', NULL, NULL, '2026-10-31 08:48:20', '2026-11-05 10:28:34'),
(4, 'REQ/PS/2026/11/0001', 6, 11, '2026-11-06', 'Week 1', 'PROCESSED', '2026-11-02 03:35:22', '2026-11-05 10:08:39', NULL, NULL, '2026-11-02 03:35:22', '2026-11-05 10:08:39'),
(5, 'REQ/JPO/2026/11/0001', 8, 16, '2026-11-02', 'Req Kebutuhan 2 Minggu Kedapan', 'PROCESSED', '2026-11-02 04:00:55', '2026-11-05 10:09:09', NULL, NULL, '2026-11-02 03:39:04', '2026-11-05 10:09:09'),
(6, 'REQ/SC/2026/11/0001', 4, 10, '2026-11-02', 'Purchasing week 1', 'PROCESSED', '2026-11-02 08:05:39', '2026-11-05 10:09:24', NULL, NULL, '2026-11-02 08:05:39', '2026-11-05 10:09:24'),
(7, 'REQ/PI/2026/11/0001', 7, 14, '2026-11-06', 'Req PI Nov (week1)', 'PROCESSED', '2026-11-02 08:47:06', '2026-11-05 10:38:51', NULL, NULL, '2026-11-02 08:47:06', '2026-11-05 10:38:51'),
(8, 'REQ/PP/2026/11/0001', 2, 18, '2026-11-06', 'Week 1', 'PROCESSED', '2026-11-02 10:53:05', '2026-11-05 10:42:42', NULL, NULL, '2026-11-02 10:53:05', '2026-11-05 10:42:42'),
(9, 'REQ/PIM/2026/11/0001', 5, 15, '2026-11-06', 'Request Purchasing Store PIM 02 November 2026', 'PROCESSED', '2026-11-03 13:10:45', '2026-11-05 10:44:30', NULL, NULL, '2026-11-03 13:10:45', '2026-11-05 10:44:30'),
(10, 'REQ/PIM/2026/11/0002', 5, 15, '2026-11-06', 'Request Pompa Galon PIM', 'PROCESSED', '2026-11-03 13:38:27', '2026-11-05 10:48:56', NULL, NULL, '2026-11-03 13:38:27', '2026-11-05 10:48:56'),
(11, 'REQ/GI/2026/11/0001', 13, 9, '2026-11-06', 'Kebutuhan store week 1', 'PROCESSED', '2026-11-03 14:24:10', '2026-11-05 10:50:49', NULL, NULL, '2026-11-03 14:24:10', '2026-11-05 10:50:49'),
(12, 'REQ/GI/2026/11/0002', 13, 9, '2026-11-06', 'Kebutuhan store week 1', 'SUBMITTED', '2026-11-03 14:31:30', NULL, NULL, NULL, '2026-11-03 14:31:30', '2026-11-03 14:31:30'),
(13, 'REQ/GI/2026/11/0003', 13, 9, '2026-11-06', NULL, 'PROCESSED', '2026-11-03 14:35:15', '2026-11-05 10:51:20', NULL, NULL, '2026-11-03 14:35:15', '2026-11-05 10:51:20'),
(14, 'REQ/GI/2026/11/0004', 13, 9, '2026-11-06', 'Kebutuhan store week 1', 'SUBMITTED', '2026-11-03 14:36:46', NULL, NULL, NULL, '2026-11-03 14:36:46', '2026-11-03 14:36:46'),
(15, 'REQ/PI/2026/11/0002', 7, 14, '2026-11-13', 'Req PI Nov (week2)', 'PROCESSED', '2026-11-08 07:37:09', '2026-11-12 09:09:44', NULL, NULL, '2026-11-08 07:37:09', '2026-11-12 09:09:44'),
(16, 'REQ/KOKAS/2026/11/0001', 9, 13, '2026-11-12', 'Kebutuhan Store KOKAS', 'PROCESSED', '2026-11-09 04:30:56', '2026-11-12 09:10:16', NULL, NULL, '2026-11-08 11:04:52', '2026-11-12 09:10:16'),
(17, 'REQ/PP/2026/11/0002', 2, 18, '2026-11-13', 'Week 2', 'PROCESSED', '2026-11-09 03:46:19', '2026-11-12 09:11:23', NULL, NULL, '2026-11-09 03:46:19', '2026-11-12 09:11:23'),
(18, 'REQ/PS/2026/11/0002', 6, 11, '2026-11-13', 'week 2', 'PROCESSED', '2026-11-09 04:07:22', '2026-11-12 09:11:37', NULL, NULL, '2026-11-09 04:07:22', '2026-11-12 09:11:37'),
(19, 'REQ/PIM/2026/11/0003', 5, 15, '2026-11-13', 'Request Purchasing Store PIM 13 November 2026 - Week 2', 'PROCESSED', '2026-11-09 04:19:21', '2026-11-12 09:12:00', NULL, NULL, '2026-11-09 04:19:21', '2026-11-12 09:12:00'),
(20, 'REQ/SC/2026/11/0002', 4, 10, '2026-11-09', 'Purchasing Week 2', 'PROCESSED', '2026-11-09 04:23:11', '2026-11-12 09:12:17', NULL, NULL, '2026-11-09 04:23:11', '2026-11-12 09:12:17'),
(21, 'REQ/SARINAH/2026/11/0001', 14, 4, '2026-11-13', NULL, 'PROCESSED', '2026-11-09 04:41:13', '2026-11-12 09:12:51', NULL, NULL, '2026-11-09 04:41:13', '2026-11-12 09:12:51'),
(22, 'REQ/GI/2026/11/0005', 13, 9, '2026-11-09', 'Kebutuhan store week 2', 'PROCESSED', '2026-11-09 07:08:01', '2026-11-12 09:13:23', NULL, NULL, '2026-11-09 06:55:25', '2026-11-12 09:13:23'),
(23, 'REQ/BIKU/2026/11/0001', 12, 6, '2026-11-17', 'Week II', 'DRAFT', NULL, NULL, NULL, NULL, '2026-11-09 07:42:57', '2026-11-09 07:42:57'),
(24, 'REQ/BIKU/2026/11/0002', 12, 6, '2026-11-17', 'Week II', 'PROCESSED', '2026-11-09 07:43:16', '2026-11-12 09:14:09', NULL, NULL, '2026-11-09 07:43:16', '2026-11-12 09:14:09'),
(25, 'REQ/KOKAS/2026/11/0002', 9, 13, '2026-11-19', 'Kebutuhan Store KOKAS', 'PROCESSED', '2026-11-16 04:41:47', '2026-11-16 06:20:33', NULL, NULL, '2026-11-15 06:05:01', '2026-11-16 06:20:33'),
(26, 'REQ/SARINAH/2026/11/0002', 14, 4, '2026-11-20', 'kebutuhan depstore', 'PROCESSED', '2026-11-15 12:49:07', '2026-11-19 04:32:58', NULL, NULL, '2026-11-15 12:49:07', '2026-11-19 04:32:58'),
(27, 'REQ/JPO/2026/11/0002', 8, 16, '2026-11-16', 'Kebutuhan 2 Minggu Kedepan', 'PROCESSED', '2026-11-16 03:10:51', '2026-11-19 04:40:35', NULL, NULL, '2026-11-16 03:10:51', '2026-11-19 04:40:35'),
(28, 'REQ/PS/2026/11/0003', 6, 11, '2026-11-20', 'week 3', 'PROCESSED', '2026-11-16 05:06:10', '2026-11-19 04:40:49', NULL, NULL, '2026-11-16 05:06:10', '2026-11-19 04:40:49'),
(29, 'REQ/PIM/2026/11/0004', 5, 15, '2026-11-20', 'Request Purchasing Store PIM 16 November 2026', 'PROCESSED', '2026-11-16 05:54:53', '2026-11-19 04:41:06', NULL, NULL, '2026-11-16 05:54:53', '2026-11-19 04:41:06'),
(30, 'REQ/PP/2026/11/0003', 2, 18, '2026-11-20', 'week 3', 'PROCESSED', '2026-11-16 06:50:12', '2026-11-19 04:41:36', NULL, NULL, '2026-11-16 06:50:12', '2026-11-19 04:41:36'),
(31, 'REQ/GI/2026/11/0006', 13, 9, '2026-11-20', 'Kebutuhan store week 3', 'PROCESSED', '2026-11-16 09:19:48', '2026-11-19 04:42:01', NULL, NULL, '2026-11-16 09:19:48', '2026-11-19 04:42:01'),
(32, 'REQ/PP/2026/11/0004', 2, 18, '2026-11-20', 'week 3', 'PROCESSED', '2026-11-16 11:35:16', '2026-11-19 04:42:20', NULL, NULL, '2026-11-16 11:35:16', '2026-11-19 04:42:20'),
(33, 'REQ/SC/2026/11/0003', 4, 10, '2026-11-16', 'Purchasing Week 3', 'PROCESSED', '2026-11-16 13:34:09', '2026-11-19 04:42:37', NULL, NULL, '2026-11-16 13:34:09', '2026-11-19 04:42:37'),
(34, 'REQ/MADE/2026/11/0001', 10, 8, '2026-11-30', NULL, 'PROCESSED', '2026-11-17 03:17:45', '2026-11-19 04:43:22', NULL, NULL, '2026-11-17 03:17:45', '2026-11-19 04:43:22'),
(35, 'REQ/ICON/2026/11/0001', 11, 7, '2026-11-27', 'purchasing store Icon', 'DRAFT', NULL, NULL, NULL, NULL, '2026-11-22 05:32:29', '2026-11-22 05:32:29'),
(36, 'REQ/ICON/2026/11/0002', 11, 7, '2026-11-27', 'Purchasing store Icon', 'PROCESSED', '2026-11-23 04:13:51', '2026-12-07 03:46:39', NULL, NULL, '2026-11-22 09:51:35', '2026-12-07 03:46:39'),
(37, 'REQ/PI/2026/11/0003', 7, 14, '2026-11-27', 'Req PI Nov week 4', 'SUBMITTED', '2026-11-22 12:20:40', NULL, NULL, NULL, '2026-11-22 12:20:40', '2026-11-22 12:20:40'),
(38, 'REQ/PI/2026/11/0004', 7, 14, '2026-11-27', 'Req PI Nov week 4', 'SUBMITTED', '2026-11-22 13:00:55', NULL, NULL, NULL, '2026-11-22 13:00:55', '2026-11-22 13:00:55'),
(39, 'REQ/SC/2026/11/0004', 4, 10, '2026-11-23', 'Purchasing Week 4', 'SUBMITTED', '2026-11-23 05:51:38', NULL, NULL, NULL, '2026-11-22 13:43:50', '2026-11-23 05:51:38'),
(40, 'REQ/PS/2026/11/0004', 6, 11, '2026-11-27', 'week 4', 'SUBMITTED', '2026-11-23 03:12:08', NULL, NULL, NULL, '2026-11-23 03:12:08', '2026-11-23 03:12:08'),
(41, 'REQ/PP/2026/11/0005', 2, 18, '2026-11-27', 'week 4', 'PROCESSED', '2026-11-23 03:29:22', '2026-11-26 13:36:14', NULL, NULL, '2026-11-23 03:29:22', '2026-11-26 13:36:14'),
(42, 'REQ/PIM/2026/11/0005', 5, 15, '2026-11-27', 'Request Purchasing Store PIM 27 November 2026 Week 4', 'SUBMITTED', '2026-11-23 03:44:04', NULL, NULL, NULL, '2026-11-23 03:44:04', '2026-11-23 03:44:04'),
(43, 'REQ/KOKAS/2026/11/0003', 9, 13, '2026-11-23', 'Kebutuhan Store KOKAS', 'PROCESSED', '2026-11-23 04:37:08', '2026-11-26 13:32:15', NULL, NULL, '2026-11-23 04:36:43', '2026-11-26 13:32:15'),
(44, 'REQ/KOKAS/2026/11/0004', 9, 13, '2026-11-23', 'Kebutuhan Store KOKAS', 'PROCESSED', '2026-11-23 04:47:18', '2026-11-26 13:31:45', NULL, NULL, '2026-11-23 04:47:18', '2026-11-26 13:31:45'),
(45, 'REQ/GI/2026/11/0007', 13, 9, '2026-11-27', 'Kebutuhan store week 4', 'PROCESSED', '2026-11-23 04:58:50', '2026-11-26 13:09:12', NULL, NULL, '2026-11-23 04:58:50', '2026-11-26 13:09:12'),
(46, 'REQ/GI/2026/11/0008', 13, 9, '2026-11-23', 'Kebutuhan store ( Campus Visit )', 'PROCESSED', '2026-11-23 06:14:46', '2026-11-23 06:21:18', NULL, NULL, '2026-11-23 06:14:46', '2026-11-23 06:21:18'),
(47, 'REQ/SC/2026/11/0005', 4, 10, '2026-11-30', 'Purchasing Week 5', 'SUBMITTED', '2026-11-30 03:12:50', NULL, NULL, NULL, '2026-11-29 12:09:38', '2026-11-30 03:12:50'),
(48, 'REQ/GI/2026/11/0009', 13, 9, '2026-12-04', 'Kebutuhan store week 1', 'SUBMITTED', '2026-11-30 03:16:09', NULL, NULL, NULL, '2026-11-30 03:16:09', '2026-11-30 03:16:09'),
(49, 'REQ/PI/2026/11/0005', 7, 14, '2026-12-04', 'Req PI Nov week 5', 'SUBMITTED', '2026-11-30 03:28:15', NULL, NULL, NULL, '2026-11-30 03:28:15', '2026-11-30 03:28:15'),
(50, 'REQ/PP/2026/11/0006', 2, 18, '2026-12-04', 'week 1', 'SUBMITTED', '2026-11-30 03:42:00', NULL, NULL, NULL, '2026-11-30 03:41:59', '2026-11-30 03:42:00'),
(51, 'REQ/PIM/2026/11/0006', 5, 15, '2026-12-04', 'Request Purchasing Store PIM Week 1 - 04 Desember 2026', 'SUBMITTED', '2026-11-30 04:01:14', NULL, NULL, NULL, '2026-11-30 04:01:14', '2026-11-30 04:01:14'),
(52, 'REQ/JPO/2026/11/0003', 8, 16, '2026-11-30', 'Kebutuhan 2 Minggu Kedepan', 'PROCESSED', '2026-11-30 04:22:40', '2026-12-03 02:37:50', NULL, NULL, '2026-11-30 04:22:40', '2026-12-03 02:37:50'),
(53, 'REQ/SARINAH/2026/11/0003', 14, 4, '2026-12-04', 'kebutuhan toko', 'SUBMITTED', '2026-11-30 06:29:33', NULL, NULL, NULL, '2026-11-30 06:29:33', '2026-11-30 06:29:33'),
(54, 'REQ/PS/2026/11/0005', 6, 11, '2026-12-04', 'week 1', 'SUBMITTED', '2026-11-30 06:49:04', NULL, NULL, NULL, '2026-11-30 06:49:04', '2026-11-30 06:49:04'),
(55, 'REQ/KOKAS/2026/11/0005', 9, 13, '2026-11-30', 'Kebutuhan Store KOKAS', 'PROCESSED', '2026-11-30 08:09:28', '2026-12-03 03:50:34', NULL, NULL, '2026-11-30 08:09:28', '2026-12-03 03:50:34'),
(56, 'REQ/KOKAS/2026/12/0001', 9, 13, '2026-12-07', 'Kebutuhan Store KOKAS', 'SUBMITTED', '2026-12-07 04:13:07', NULL, NULL, NULL, '2026-12-07 04:13:07', '2026-12-07 04:13:07'),
(57, 'REQ/PP/2026/12/0001', 2, 18, '2026-12-11', 'week 2', 'SUBMITTED', '2026-12-07 04:26:42', NULL, NULL, NULL, '2026-12-07 04:26:42', '2026-12-07 04:26:42'),
(58, 'REQ/GI/2026/12/0001', 13, 9, '2026-12-11', 'Kebutuhan store week 1', 'SUBMITTED', '2026-12-07 04:50:09', NULL, NULL, NULL, '2026-12-07 04:50:09', '2026-12-07 04:50:09'),
(59, 'REQ/PS/2026/12/0001', 6, 11, '2026-12-11', 'week 2', 'SUBMITTED', '2026-12-07 05:16:46', NULL, NULL, NULL, '2026-12-07 05:16:46', '2026-12-07 05:16:46'),
(60, 'REQ/PS/2026/12/0002', 6, 11, '2026-12-11', 'Tambahan week 2', 'PROCESSED', '2026-12-07 06:30:58', '2026-12-10 04:09:49', NULL, NULL, '2026-12-07 06:30:58', '2026-12-10 04:09:49'),
(61, 'REQ/PIM/2026/12/0001', 5, 15, '2026-12-11', 'Request purchasing week 1 ( 11 Desember 2026 )', 'SUBMITTED', '2026-12-07 06:48:41', NULL, NULL, NULL, '2026-12-07 06:48:41', '2026-12-07 06:48:41'),
(62, 'REQ/SARINAH/2026/12/0001', 14, 4, '2026-12-07', NULL, 'SUBMITTED', '2026-12-07 12:47:41', NULL, NULL, NULL, '2026-12-07 12:47:41', '2026-12-07 12:47:41'),
(63, 'REQ/MADE/2026/12/0001', 10, 8, '2026-12-22', NULL, 'PROCESSED', '2026-12-08 05:32:23', '2026-12-18 08:59:02', NULL, NULL, '2026-12-08 05:32:23', '2026-12-18 08:59:02'),
(64, 'REQ/SC/2026/12/0001', 4, 10, '2026-12-14', 'Purchasing Week 2', 'PROCESSED', '2026-12-14 01:29:22', '2026-12-18 08:50:58', NULL, NULL, '2026-12-13 13:50:25', '2026-12-18 08:50:58'),
(65, 'REQ/KOKAS/2026/12/0002', 9, 13, '2026-12-18', 'Kebutuhan Store KOKAS', 'PROCESSED', '2026-12-14 02:06:41', '2026-12-18 08:51:59', NULL, NULL, '2026-12-14 02:06:41', '2026-12-18 08:51:59'),
(66, 'REQ/PP/2026/12/0002', 2, 18, '2026-12-14', 'Week 2', 'PROCESSED', '2026-12-14 04:16:59', '2026-12-18 09:09:18', NULL, NULL, '2026-12-14 04:16:59', '2026-12-18 09:09:18'),
(67, 'REQ/JPO/2026/12/0001', 8, 16, '2026-12-14', 'Kebutuhan 2 Minggu Kedepan', 'PROCESSED', '2026-12-14 05:09:04', '2026-12-18 09:11:02', NULL, NULL, '2026-12-14 05:09:04', '2026-12-18 09:11:02'),
(68, 'REQ/PP/2026/12/0003', 2, 18, '2026-12-14', 'Week 2', 'PROCESSED', '2026-12-14 06:27:39', '2026-12-18 09:09:43', NULL, NULL, '2026-12-14 06:27:39', '2026-12-18 09:09:43'),
(69, 'REQ/GI/2026/12/0002', 13, 9, '2026-12-17', 'Kebutuhan store week 3', 'PROCESSED', '2026-12-14 07:43:24', '2026-12-18 09:13:19', NULL, NULL, '2026-12-14 07:04:56', '2026-12-18 09:13:19'),
(70, 'REQ/PI/2026/12/0001', 7, 14, '2026-12-14', 'Req PI Des Week 3', 'PROCESSED', '2026-12-14 08:15:19', '2026-12-18 09:14:21', NULL, NULL, '2026-12-14 08:15:18', '2026-12-18 09:14:21'),
(71, 'REQ/KOKAS/2026/12/0003', 9, 13, '2026-12-21', 'Kebutuhan Store KOKAS', 'PROCESSED', '2026-12-21 03:55:20', '2026-12-22 04:02:11', NULL, NULL, '2026-12-18 09:23:47', '2026-12-22 04:02:11'),
(72, 'REQ/PS/2026/12/0003', 6, 11, '2026-12-25', 'week 4', 'PROCESSED', '2026-12-18 10:10:56', '2026-12-22 04:01:45', NULL, NULL, '2026-12-18 10:10:56', '2026-12-22 04:01:45'),
(73, 'REQ/BIKU/2026/12/0001', 12, 6, '2027-01-03', NULL, 'PROCESSED', '2026-12-21 09:27:01', '2026-12-22 04:01:24', NULL, NULL, '2026-12-19 09:32:14', '2026-12-22 04:01:24'),
(74, 'REQ/GI/2026/12/0003', 13, 9, '2026-12-24', 'Kebutuhan store week 4', 'PROCESSED', '2026-12-21 04:02:51', '2026-12-22 04:00:23', NULL, NULL, '2026-12-21 04:02:51', '2026-12-22 04:00:23'),
(75, 'REQ/SC/2026/12/0002', 4, 10, '2026-12-21', 'Purchasing Week 4', 'PROCESSED', '2026-12-21 04:23:19', '2026-12-22 03:59:50', NULL, NULL, '2026-12-21 04:23:19', '2026-12-22 03:59:50'),
(76, 'REQ/KOKAS/2026/12/0004', 9, 13, '2026-12-21', 'Kebutuhan Store KOKAS', 'PROCESSED', '2026-12-21 04:25:03', '2026-12-22 03:58:22', NULL, NULL, '2026-12-21 04:25:03', '2026-12-22 03:58:22'),
(77, 'REQ/PIM/2026/12/0002', 5, 15, '2026-12-25', 'Request purchasing week 4', 'PROCESSED', '2026-12-21 05:18:17', '2026-12-22 03:57:56', NULL, NULL, '2026-12-21 05:18:17', '2026-12-22 03:57:56'),
(78, 'REQ/SARINAH/2026/12/0002', 14, 4, '2026-12-21', NULL, 'DRAFT', NULL, NULL, NULL, NULL, '2026-12-21 05:31:45', '2026-12-21 05:31:45'),
(79, 'REQ/PI/2026/12/0002', 7, 14, '2026-12-25', 'Req PI Des (Week 4)', 'PROCESSED', '2026-12-21 05:56:02', '2026-12-22 03:56:39', NULL, NULL, '2026-12-21 05:56:02', '2026-12-22 03:56:39'),
(80, 'REQ/MADE/2026/12/0002', 10, 8, '2027-01-04', NULL, 'PROCESSED', '2026-12-21 06:59:26', '2026-12-22 03:53:07', NULL, NULL, '2026-12-21 06:59:26', '2026-12-22 03:53:07'),
(81, 'REQ/GI/2026/12/0004', 13, 9, '2026-12-24', 'Kebutuhan store week 4', 'PROCESSED', '2026-12-21 07:59:47', '2026-12-22 03:31:55', NULL, NULL, '2026-12-21 07:59:47', '2026-12-22 03:31:55');

-- --------------------------------------------------------

--
-- Table structure for table `purchase_request_items`
--

CREATE TABLE `purchase_request_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `purchase_request_id` bigint(20) UNSIGNED NOT NULL,
  `type` varchar(16) NOT NULL,
  `item_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `sample_image_path` varchar(255) DEFAULT NULL,
  `unit_id` bigint(20) UNSIGNED NOT NULL,
  `current_stock_snapshot` bigint(20) UNSIGNED DEFAULT NULL,
  `standard_stock_snapshot` bigint(20) UNSIGNED DEFAULT NULL,
  `suggested_quantity` bigint(20) UNSIGNED DEFAULT NULL,
  `requested_quantity` bigint(20) UNSIGNED NOT NULL,
  `approved_quantity` bigint(20) UNSIGNED DEFAULT NULL,
  `bank_quantity` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `bank_ordered_at` timestamp NULL DEFAULT NULL,
  `required_date` date DEFAULT NULL,
  `reason` text DEFAULT NULL,
  `status` varchar(24) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `purchase_request_items`
--

INSERT INTO `purchase_request_items` (`id`, `purchase_request_id`, `type`, `item_id`, `name`, `description`, `sample_image_path`, `unit_id`, `current_stock_snapshot`, `standard_stock_snapshot`, `suggested_quantity`, `requested_quantity`, `approved_quantity`, `bank_quantity`, `bank_ordered_at`, `required_date`, `reason`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 'STOCK', 1, NULL, NULL, NULL, 6, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-10-23 06:53:11', '2026-10-23 06:54:04'),
(2, 1, 'STOCK', 4, NULL, NULL, NULL, 2, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-10-23 06:53:11', '2026-10-23 06:54:04'),
(3, 1, 'STOCK', 49, NULL, NULL, NULL, 1, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-10-23 06:53:11', '2026-10-23 06:54:04'),
(4, 2, 'STOCK', 1, NULL, NULL, NULL, 6, 1, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-10-28 06:29:55', '2026-10-28 06:32:53'),
(5, 2, 'STOCK', 4, NULL, NULL, NULL, 2, 1, 0, 0, 4, 4, 0, NULL, NULL, NULL, 'APPROVED', '2026-10-28 06:29:55', '2026-10-28 06:32:53'),
(6, 2, 'SPECIAL', NULL, 'Kain pel', 'Kecil', NULL, 1, NULL, NULL, NULL, 1, 0, 1, '2026-10-28 07:17:05', '2026-10-30', 'Rusak', 'APPROVED', '2026-10-28 06:29:55', '2026-10-28 07:17:05'),
(27, 4, 'STOCK', 2, NULL, NULL, NULL, 6, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-02 03:35:22', '2026-11-05 10:08:39'),
(28, 4, 'STOCK', 67, NULL, NULL, NULL, 5, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-02 03:35:22', '2026-11-05 10:08:39'),
(29, 4, 'STOCK', 24, NULL, NULL, NULL, 3, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-02 03:35:22', '2026-11-05 10:08:39'),
(30, 4, 'STOCK', 5, NULL, NULL, NULL, 3, 0, 60, 60, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-02 03:35:22', '2026-11-05 10:08:39'),
(31, 4, 'STOCK', 3, NULL, NULL, NULL, 3, 0, 2, 2, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-02 03:35:22', '2026-11-05 10:08:39'),
(44, 3, 'STOCK', 67, NULL, NULL, NULL, 5, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-02 03:46:12', '2026-11-05 10:28:34'),
(45, 3, 'STOCK', 6, NULL, NULL, NULL, 2, 0, 60, 60, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-02 03:46:12', '2026-11-05 10:28:34'),
(46, 3, 'STOCK', 8, NULL, NULL, NULL, 5, 0, 0, 0, 1, 0, 0, NULL, NULL, NULL, 'REJECTED', '2026-11-02 03:46:12', '2026-11-05 10:28:34'),
(47, 3, 'STOCK', 36, NULL, NULL, NULL, 1, 0, 0, 0, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-02 03:46:12', '2026-11-05 10:28:34'),
(48, 3, 'STOCK', 34, NULL, NULL, NULL, 1, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-02 03:46:12', '2026-11-05 10:28:34'),
(49, 3, 'STOCK', 16, NULL, NULL, NULL, 2, 0, 12, 12, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-02 03:46:12', '2026-11-05 10:28:34'),
(50, 3, 'STOCK', 87, NULL, NULL, NULL, 1, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-02 03:46:12', '2026-11-05 10:28:34'),
(51, 3, 'STOCK', 60, NULL, NULL, NULL, 1, 0, 0, 0, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-02 03:46:12', '2026-11-05 10:28:34'),
(52, 3, 'STOCK', 7, NULL, NULL, NULL, 2, 0, 0, 0, 3, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-02 03:46:12', '2026-11-05 10:28:34'),
(53, 3, 'SPECIAL', NULL, 'Aqua Cube', '220', NULL, 2, NULL, NULL, NULL, 1, 0, 1, NULL, '2026-11-02', 'Aqua sangat habis', 'BANK_PERMINTAAN', '2026-11-02 03:46:12', '2026-11-05 10:28:34'),
(54, 3, 'SPECIAL', NULL, 'Tali Troly', '1 Meter', 'purchase-request-samples/qZjqvaAGJ8ohx4Nv03uNcMdZweR35DFpArQfEQT1.jpg', 1, NULL, NULL, NULL, 1, 0, 1, NULL, '2026-11-02', 'https://shopee.co.id/Tali-bagasi-pengikat-1M-mobil-motor-troli-trolley-rope-karet-ikat-barang-flexible-pengikat-i.1868451562.48916848825?extraParams=%7B%22display_model_id%22%3A426430661013%2C%22model_selection_logic%22%3A3%7D&image_ids=id-11134207-81ztc-msdx5fnh7ked32', 'BANK_PERMINTAAN', '2026-11-02 03:46:12', '2026-11-05 10:28:34'),
(55, 5, 'STOCK', 5, NULL, NULL, NULL, 3, 0, 60, 60, 4, 4, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-02 04:00:55', '2026-11-05 10:09:09'),
(56, 5, 'STOCK', 6, NULL, NULL, NULL, 2, 0, 60, 60, 4, 4, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-02 04:00:55', '2026-11-05 10:09:09'),
(57, 5, 'STOCK', 67, NULL, NULL, NULL, 5, 0, 0, 0, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-02 04:00:55', '2026-11-05 10:09:09'),
(58, 5, 'SPECIAL', NULL, 'Aqua Cube', '220', NULL, 2, NULL, NULL, NULL, 1, 0, 1, '2026-11-12 09:47:33', '2026-11-02', 'stok aqua kosong', 'APPROVED', '2026-11-02 04:00:55', '2026-11-12 09:47:33'),
(59, 5, 'SPECIAL', NULL, 'Salonpas', 'salonpas koyo', NULL, 3, NULL, NULL, NULL, 1, 0, 1, '2026-11-12 09:47:33', '2026-11-02', 'tidak ada kolom salonpas', 'APPROVED', '2026-11-02 04:00:55', '2026-11-12 09:47:33'),
(60, 5, 'SPECIAL', NULL, 'Charger Hp', 'Charger Type C 1 set', NULL, 7, NULL, NULL, NULL, 1, 0, 1, NULL, '2026-11-02', 'Untuk keperluan operasional toko', 'BANK_PERMINTAAN', '2026-11-02 04:00:55', '2026-11-05 10:09:09'),
(61, 6, 'STOCK', 67, NULL, NULL, NULL, 5, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-02 08:05:39', '2026-11-05 10:09:24'),
(62, 6, 'STOCK', 21, NULL, NULL, NULL, 4, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-02 08:05:39', '2026-11-05 10:09:24'),
(63, 6, 'SPECIAL', NULL, 'Aqua Cube', '220ml', NULL, 6, NULL, NULL, NULL, 1, 0, 1, '2026-11-12 09:47:33', '2026-11-02', 'Stok store menipis', 'APPROVED', '2026-11-02 08:05:39', '2026-11-12 09:47:33'),
(64, 7, 'STOCK', 2, NULL, NULL, NULL, 6, 0, 0, 0, 1, 0, 0, NULL, NULL, NULL, 'REJECTED', '2026-11-02 08:47:06', '2026-11-05 10:38:51'),
(65, 7, 'STOCK', 67, NULL, NULL, NULL, 5, 0, 0, 0, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-02 08:47:06', '2026-11-05 10:38:51'),
(66, 7, 'STOCK', 7, NULL, NULL, NULL, 2, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-02 08:47:06', '2026-11-05 10:38:51'),
(67, 7, 'STOCK', 5, NULL, NULL, NULL, 3, 0, 60, 60, 2, 0, 0, NULL, NULL, NULL, 'REJECTED', '2026-11-02 08:47:06', '2026-11-05 10:38:51'),
(68, 7, 'STOCK', 6, NULL, NULL, NULL, 2, 0, 60, 60, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-02 08:47:06', '2026-11-05 10:38:51'),
(69, 7, 'STOCK', 40, NULL, NULL, NULL, 3, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-02 08:47:06', '2026-11-05 10:38:51'),
(70, 7, 'STOCK', 15, NULL, NULL, NULL, 2, 0, 12, 12, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-02 08:47:06', '2026-11-05 10:38:51'),
(71, 7, 'STOCK', 25, NULL, NULL, NULL, 3, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-02 08:47:06', '2026-11-05 10:38:51'),
(72, 8, 'STOCK', 40, NULL, NULL, NULL, 3, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-02 10:53:05', '2026-11-05 10:42:42'),
(73, 8, 'STOCK', 16, NULL, NULL, NULL, 2, 0, 12, 12, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-02 10:53:05', '2026-11-05 10:42:42'),
(74, 8, 'STOCK', 5, NULL, NULL, NULL, 3, 0, 60, 60, 1, 0, 0, NULL, NULL, NULL, 'REJECTED', '2026-11-02 10:53:05', '2026-11-05 10:42:42'),
(75, 8, 'STOCK', 6, NULL, NULL, NULL, 2, 0, 60, 60, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-02 10:53:05', '2026-11-05 10:42:42'),
(76, 8, 'STOCK', 67, NULL, NULL, NULL, 5, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-02 10:53:05', '2026-11-05 10:42:42'),
(77, 8, 'SPECIAL', NULL, 'Aqua', 'cube 220 ml', NULL, 3, NULL, NULL, NULL, 1, 0, 1, '2026-11-12 09:47:33', '2026-11-06', 'kebutuhan toko', 'APPROVED', '2026-11-02 10:53:05', '2026-11-12 09:47:33'),
(78, 9, 'STOCK', 5, NULL, NULL, NULL, 3, 0, 60, 60, 2, 0, 0, NULL, NULL, NULL, 'REJECTED', '2026-11-03 13:10:45', '2026-11-05 10:44:30'),
(79, 9, 'STOCK', 6, NULL, NULL, NULL, 2, 0, 60, 60, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-03 13:10:45', '2026-11-05 10:44:30'),
(80, 9, 'STOCK', 2, NULL, NULL, NULL, 6, 0, 0, 0, 1, 0, 0, NULL, NULL, NULL, 'REJECTED', '2026-11-03 13:10:45', '2026-11-05 10:44:30'),
(81, 9, 'STOCK', 67, NULL, NULL, NULL, 5, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-03 13:10:45', '2026-11-05 10:44:30'),
(82, 9, 'STOCK', 21, NULL, NULL, NULL, 4, 0, 0, 0, 3, 3, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-03 13:10:45', '2026-11-05 10:44:30'),
(83, 9, 'STOCK', 25, NULL, NULL, NULL, 3, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-03 13:10:45', '2026-11-05 10:44:30'),
(84, 9, 'STOCK', 22, NULL, NULL, NULL, 1, 0, 12, 12, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-03 13:10:45', '2026-11-05 10:44:30'),
(85, 9, 'STOCK', 7, NULL, NULL, NULL, 2, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-03 13:10:45', '2026-11-05 10:44:30'),
(86, 9, 'STOCK', 8, NULL, NULL, NULL, 5, 0, 0, 0, 1, 0, 0, NULL, NULL, NULL, 'REJECTED', '2026-11-03 13:10:45', '2026-11-05 10:44:30'),
(87, 9, 'STOCK', 15, NULL, NULL, NULL, 2, 0, 12, 12, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-03 13:10:45', '2026-11-05 10:44:30'),
(88, 10, 'SPECIAL', NULL, 'Pompa Air Galon', 'HAN RIVER Dispenser HRCSQ03 Pompa Galon Electric', 'purchase-request-samples/cKZUBN8Ck40UPYP2f0QB2uMogTWcwO9AWVRL7Lar.jpg', 8, NULL, NULL, NULL, 1, 0, 1, NULL, '2026-11-06', 'https://s.shopee.co.id/5LDBlYqWNQ?share_channel_code=1', 'BANK_PERMINTAAN', '2026-11-03 13:38:27', '2026-11-05 10:48:56'),
(89, 11, 'STOCK', 67, NULL, NULL, NULL, 5, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-03 14:24:10', '2026-11-05 10:50:49'),
(90, 11, 'STOCK', 7, NULL, NULL, NULL, 2, 0, 0, 0, 1, 0, 0, NULL, NULL, NULL, 'REJECTED', '2026-11-03 14:24:10', '2026-11-05 10:50:49'),
(91, 11, 'STOCK', 12, NULL, NULL, NULL, 5, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-03 14:24:10', '2026-11-05 10:50:49'),
(92, 11, 'STOCK', 8, NULL, NULL, NULL, 5, 0, 0, 0, 1, 0, 0, NULL, NULL, NULL, 'REJECTED', '2026-11-03 14:24:10', '2026-11-05 10:50:49'),
(93, 11, 'STOCK', 44, NULL, NULL, NULL, 1, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-03 14:24:10', '2026-11-05 10:50:49'),
(94, 11, 'STOCK', 5, NULL, NULL, NULL, 3, 0, 60, 60, 2, 0, 0, NULL, NULL, NULL, 'REJECTED', '2026-11-03 14:24:10', '2026-11-05 10:50:49'),
(95, 11, 'STOCK', 6, NULL, NULL, NULL, 2, 0, 60, 60, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-03 14:24:10', '2026-11-05 10:50:49'),
(96, 11, 'STOCK', 15, NULL, NULL, NULL, 2, 0, 12, 12, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-03 14:24:10', '2026-11-05 10:50:49'),
(97, 11, 'STOCK', 2, NULL, NULL, NULL, 6, 0, 0, 0, 1, 0, 0, NULL, NULL, NULL, 'REJECTED', '2026-11-03 14:24:10', '2026-11-05 10:50:49'),
(98, 12, 'STOCK', 67, NULL, NULL, NULL, 5, 0, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-03 14:31:30', '2026-11-03 14:31:30'),
(99, 12, 'STOCK', 7, NULL, NULL, NULL, 2, 0, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-03 14:31:30', '2026-11-03 14:31:30'),
(100, 12, 'STOCK', 12, NULL, NULL, NULL, 5, 0, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-03 14:31:30', '2026-11-03 14:31:30'),
(101, 12, 'STOCK', 8, NULL, NULL, NULL, 5, 0, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-03 14:31:30', '2026-11-03 14:31:30'),
(102, 12, 'STOCK', 44, NULL, NULL, NULL, 1, 0, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-03 14:31:30', '2026-11-03 14:31:30'),
(103, 12, 'STOCK', 5, NULL, NULL, NULL, 3, 0, 60, 60, 2, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-03 14:31:30', '2026-11-03 14:31:30'),
(104, 12, 'STOCK', 6, NULL, NULL, NULL, 2, 0, 60, 60, 2, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-03 14:31:30', '2026-11-03 14:31:30'),
(105, 12, 'STOCK', 15, NULL, NULL, NULL, 2, 0, 12, 12, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-03 14:31:30', '2026-11-03 14:31:30'),
(106, 12, 'STOCK', 2, NULL, NULL, NULL, 6, 0, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-03 14:31:30', '2026-11-03 14:31:30'),
(107, 13, 'SPECIAL', NULL, 'Tinta Printer Black', 'HP', 'purchase-request-samples/K9XU8czurcHa9ia7XsAyhLoyAOAzafA5ltDn4LJA.png', 1, NULL, NULL, NULL, 1, 0, 1, NULL, '2026-11-05', 'Tinta Habis Urgent', 'BANK_PERMINTAAN', '2026-11-03 14:35:15', '2026-11-05 10:51:20'),
(108, 14, 'SPECIAL', NULL, 'Tinta Printer Colour', 'HP ( Tinta type 683 Colour )', 'purchase-request-samples/6cwcGH6vVat5hHgLLhF5QidfnZkodssV0epWFpJG.png', 1, NULL, NULL, NULL, 1, NULL, 0, NULL, NULL, 'Tinta Habis Urgent', NULL, '2026-11-03 14:36:46', '2026-11-03 14:36:46'),
(109, 15, 'STOCK', 6, NULL, NULL, NULL, 2, 0, 60, 60, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-08 07:37:09', '2026-11-12 09:09:44'),
(110, 15, 'STOCK', 21, NULL, NULL, NULL, 4, 0, 0, 0, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-08 07:37:09', '2026-11-12 09:09:44'),
(111, 15, 'SPECIAL', NULL, 'Essential Oil', '1 Botol', NULL, 5, NULL, NULL, NULL, 1, 1, 0, NULL, '2026-11-13', 'Habis', 'APPROVED', '2026-11-08 07:37:09', '2026-11-12 09:09:44'),
(112, 15, 'SPECIAL', NULL, 'Tissu Basah', '1 Pack', NULL, 3, NULL, NULL, NULL, 2, 2, 0, NULL, '2026-11-13', 'Habis', 'APPROVED', '2026-11-08 07:37:09', '2026-11-12 09:09:44'),
(113, 15, 'SPECIAL', NULL, 'Fress Care', 'Fresscare', NULL, 5, NULL, NULL, NULL, 1, 0, 0, NULL, '2026-11-13', 'Habis', 'REJECTED', '2026-11-08 07:37:09', '2026-11-12 09:09:44'),
(114, 15, 'SPECIAL', NULL, 'Plastik Sampah Hitam', '60x80', NULL, 3, NULL, NULL, NULL, 1, 1, 0, NULL, '2026-11-13', 'Habis', 'APPROVED', '2026-11-08 07:37:09', '2026-11-12 09:09:44'),
(115, 15, 'SPECIAL', NULL, 'Refil Cling', '1 Pack', NULL, 3, NULL, NULL, NULL, 1, 1, 0, NULL, '2026-11-13', 'Habis', 'APPROVED', '2026-11-08 07:37:09', '2026-11-12 09:09:44'),
(119, 17, 'STOCK', 38, NULL, NULL, NULL, 3, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 03:46:19', '2026-11-12 09:11:23'),
(120, 17, 'STOCK', 4, NULL, NULL, NULL, 2, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 03:46:19', '2026-11-12 09:11:23'),
(121, 17, 'SPECIAL', NULL, 'Lakban Besar', 'Besar', NULL, 1, NULL, NULL, NULL, 1, 1, 0, NULL, '2026-11-13', 'kebutuhan toko', 'APPROVED', '2026-11-09 03:46:19', '2026-11-12 09:11:23'),
(122, 17, 'SPECIAL', NULL, 'Salonpas', 'Salonpas', NULL, 3, NULL, NULL, NULL, 1, 1, 0, NULL, '2026-11-13', 'kebutuhan toko', 'APPROVED', '2026-11-09 03:46:19', '2026-11-12 09:11:23'),
(123, 18, 'STOCK', 2, NULL, NULL, NULL, 6, 1, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 04:07:22', '2026-11-12 09:11:37'),
(124, 18, 'STOCK', 21, NULL, NULL, NULL, 4, 0, 0, 0, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 04:07:22', '2026-11-12 09:11:37'),
(125, 19, 'STOCK', 1, NULL, NULL, NULL, 6, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 04:19:21', '2026-11-12 09:12:00'),
(126, 19, 'STOCK', 5, NULL, NULL, NULL, 3, 0, 32, 32, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 04:19:21', '2026-11-12 09:12:00'),
(127, 19, 'STOCK', 6, NULL, NULL, NULL, 2, 2, 30, 28, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 04:19:21', '2026-11-12 09:12:00'),
(128, 19, 'STOCK', 87, NULL, NULL, NULL, 1, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 04:19:21', '2026-11-12 09:12:00'),
(129, 19, 'STOCK', 58, NULL, NULL, NULL, 1, 0, 0, 0, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 04:19:21', '2026-11-12 09:12:00'),
(130, 19, 'STOCK', 91, NULL, NULL, NULL, 1, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 04:19:21', '2026-11-12 09:12:00'),
(131, 20, 'STOCK', 1, NULL, NULL, NULL, 6, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 04:23:11', '2026-11-12 09:12:17'),
(132, 20, 'STOCK', 46, NULL, NULL, NULL, 1, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 04:23:11', '2026-11-12 09:12:17'),
(133, 20, 'STOCK', 6, NULL, NULL, NULL, 2, 0, 30, 30, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 04:23:11', '2026-11-12 09:12:17'),
(134, 20, 'SPECIAL', NULL, 'Essentials Oil', NULL, NULL, 5, NULL, NULL, NULL, 1, 1, 0, NULL, '2026-11-13', 'Stok di store menipis', 'APPROVED', '2026-11-09 04:23:11', '2026-11-12 09:12:17'),
(135, 16, 'STOCK', 6, NULL, NULL, NULL, 2, 2, 30, 28, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 04:30:56', '2026-11-12 09:10:16'),
(136, 16, 'STOCK', 15, NULL, NULL, NULL, 2, 0, 5, 5, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 04:30:56', '2026-11-12 09:10:16'),
(137, 16, 'STOCK', 1, NULL, NULL, NULL, 6, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 04:30:56', '2026-11-12 09:10:16'),
(138, 16, 'SPECIAL', NULL, 'Essential Oil', '1', NULL, 5, NULL, NULL, NULL, 1, 1, 0, NULL, '2026-11-13', 'Kebutuhan toko', 'APPROVED', '2026-11-09 04:30:56', '2026-11-12 09:10:16'),
(139, 21, 'STOCK', 4, NULL, NULL, NULL, 2, 0, 5, 5, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 04:41:13', '2026-11-12 09:12:51'),
(140, 21, 'STOCK', 15, NULL, NULL, NULL, 2, 0, 5, 5, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 04:41:13', '2026-11-12 09:12:51'),
(141, 21, 'STOCK', 46, NULL, NULL, NULL, 1, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 04:41:13', '2026-11-12 09:12:51'),
(142, 21, 'STOCK', 6, NULL, NULL, NULL, 2, 0, 30, 30, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 04:41:13', '2026-11-12 09:12:51'),
(143, 21, 'STOCK', 5, NULL, NULL, NULL, 3, 0, 32, 32, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 04:41:13', '2026-11-12 09:12:51'),
(144, 21, 'STOCK', 17, NULL, NULL, NULL, 5, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 04:41:13', '2026-11-12 09:12:51'),
(145, 21, 'SPECIAL', NULL, 'hairnet jaring', 'hairnet jaring untuk cepol rambut SA', NULL, 3, NULL, NULL, NULL, 1, 0, 0, NULL, '2026-11-13', 'untuk cepol rambut SA sesuai SOP', 'REJECTED', '2026-11-09 04:41:13', '2026-11-12 09:12:51'),
(148, 22, 'STOCK', 7, NULL, NULL, NULL, 2, 0, 5, 5, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 07:08:01', '2026-11-12 09:13:23'),
(149, 22, 'STOCK', 15, NULL, NULL, NULL, 2, 1, 5, 4, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 07:08:01', '2026-11-12 09:13:23'),
(150, 22, 'STOCK', 5, NULL, NULL, NULL, 3, 0, 32, 32, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 07:08:01', '2026-11-12 09:13:23'),
(151, 22, 'STOCK', 6, NULL, NULL, NULL, 2, 2, 30, 28, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 07:08:01', '2026-11-12 09:13:23'),
(152, 22, 'STOCK', 17, NULL, NULL, NULL, 5, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 07:08:01', '2026-11-12 09:13:23'),
(153, 22, 'STOCK', 16, NULL, NULL, NULL, 2, 0, 12, 12, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 07:08:01', '2026-11-12 09:13:23'),
(154, 22, 'STOCK', 35, NULL, NULL, NULL, 3, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 07:08:01', '2026-11-12 09:13:23'),
(155, 22, 'STOCK', 36, NULL, NULL, NULL, 1, 0, 0, 0, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 07:08:01', '2026-11-12 09:13:23'),
(156, 22, 'STOCK', 14, NULL, NULL, NULL, 5, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 07:08:01', '2026-11-12 09:13:23'),
(157, 22, 'STOCK', 22, NULL, NULL, NULL, 1, 0, 12, 12, 3, 3, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 07:08:01', '2026-11-12 09:13:23'),
(158, 22, 'STOCK', 58, NULL, NULL, NULL, 1, 0, 0, 0, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 07:08:01', '2026-11-12 09:13:23'),
(159, 22, 'STOCK', 68, NULL, NULL, NULL, 3, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 07:08:01', '2026-11-12 09:13:23'),
(160, 22, 'STOCK', 21, NULL, NULL, NULL, 4, 0, 0, 0, 3, 3, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 07:08:01', '2026-11-12 09:13:23'),
(161, 22, 'STOCK', 24, NULL, NULL, NULL, 3, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 07:08:01', '2026-11-12 09:13:23'),
(162, 23, 'STOCK', 4, NULL, NULL, NULL, 2, NULL, NULL, NULL, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-09 07:42:57', '2026-11-09 07:42:57'),
(163, 23, 'STOCK', 36, NULL, NULL, NULL, 1, NULL, NULL, NULL, 2, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-09 07:42:57', '2026-11-09 07:42:57'),
(164, 23, 'STOCK', 5, NULL, NULL, NULL, 3, NULL, NULL, NULL, 3, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-09 07:42:57', '2026-11-09 07:42:57'),
(165, 23, 'STOCK', 6, NULL, NULL, NULL, 2, NULL, NULL, NULL, 6, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-09 07:42:57', '2026-11-09 07:42:57'),
(166, 23, 'STOCK', 68, NULL, NULL, NULL, 3, NULL, NULL, NULL, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-09 07:42:57', '2026-11-09 07:42:57'),
(167, 23, 'STOCK', 17, NULL, NULL, NULL, 5, NULL, NULL, NULL, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-09 07:42:57', '2026-11-09 07:42:57'),
(168, 23, 'STOCK', 54, NULL, NULL, NULL, 1, NULL, NULL, NULL, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-09 07:42:57', '2026-11-09 07:42:57'),
(169, 23, 'STOCK', 75, NULL, NULL, NULL, 3, NULL, NULL, NULL, 2, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-09 07:42:57', '2026-11-09 07:42:57'),
(170, 23, 'STOCK', 12, NULL, NULL, NULL, 5, NULL, NULL, NULL, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-09 07:42:57', '2026-11-09 07:42:57'),
(171, 23, 'STOCK', 46, NULL, NULL, NULL, 1, NULL, NULL, NULL, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-09 07:42:57', '2026-11-09 07:42:57'),
(172, 23, 'STOCK', 58, NULL, NULL, NULL, 1, NULL, NULL, NULL, 2, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-09 07:42:57', '2026-11-09 07:42:57'),
(173, 23, 'SPECIAL', NULL, 'Kain pel', 'AZKO Proclean Set Alat Pel Putar Dengan Ember Peras - Krem Mop Set Pel Alat Kebersihan Cleaning Set https://s.shopee.co.id/5VWl4QheOF?share_channel_code=1', 'purchase-request-samples/hD08EdcjQz9UNHDds6uEGWKUhNHUOCsyxVhxMwbJ.jpg', 7, NULL, NULL, NULL, 1, NULL, 0, NULL, '2026-11-17', 'Kain pel sudah hampir rusak', NULL, '2026-11-09 07:42:57', '2026-11-09 07:42:57'),
(174, 23, 'SPECIAL', NULL, 'Lem uhu', 'UHU ALL PURPOSE ADHESIVE LEM UHU CAIR BENING 125 ml  https://s.shopee.co.id/5LDKtBzl7j?share_channel_code=1', 'purchase-request-samples/ocqXtJiU22Rpa8V5HzvD7nczv9BhBqb3M0dC9dVR.jpg', 1, NULL, NULL, NULL, 1, NULL, 0, NULL, '2026-11-17', 'Untuk lem beberapa alat display yang sudah rusak', NULL, '2026-11-09 07:42:57', '2026-11-09 07:42:57'),
(175, 23, 'SPECIAL', NULL, 'Lakban besar', 'Daimaru OPP Lakban Bening 2 Inch 48mm x 90 Yard - https://s.shopee.co.id/9pfkIKGiqv?share_channel_code=1', 'purchase-request-samples/NfiAGZjUc6bllV98Vj1LWrBGcFUkKMzFEwOwccla.jpg', 1, NULL, NULL, NULL, 2, NULL, 0, NULL, '2026-11-17', 'Untuk packing item', NULL, '2026-11-09 07:42:57', '2026-11-09 07:42:57'),
(176, 24, 'STOCK', 4, NULL, NULL, NULL, 2, 0, 5, 5, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 07:43:16', '2026-11-12 09:14:09'),
(177, 24, 'STOCK', 36, NULL, NULL, NULL, 1, 0, 0, 0, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 07:43:16', '2026-11-12 09:14:09'),
(178, 24, 'STOCK', 5, NULL, NULL, NULL, 3, 0, 32, 32, 3, 3, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 07:43:16', '2026-11-12 09:14:09'),
(179, 24, 'STOCK', 6, NULL, NULL, NULL, 2, 0, 30, 30, 6, 6, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 07:43:16', '2026-11-12 09:14:09'),
(180, 24, 'STOCK', 68, NULL, NULL, NULL, 3, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 07:43:16', '2026-11-12 09:14:09'),
(181, 24, 'STOCK', 17, NULL, NULL, NULL, 5, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 07:43:16', '2026-11-12 09:14:09'),
(182, 24, 'STOCK', 54, NULL, NULL, NULL, 1, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 07:43:16', '2026-11-12 09:14:09'),
(183, 24, 'STOCK', 75, NULL, NULL, NULL, 3, 0, 0, 0, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 07:43:16', '2026-11-12 09:14:09'),
(184, 24, 'STOCK', 12, NULL, NULL, NULL, 5, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 07:43:16', '2026-11-12 09:14:09'),
(185, 24, 'STOCK', 46, NULL, NULL, NULL, 1, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 07:43:16', '2026-11-12 09:14:09'),
(186, 24, 'STOCK', 58, NULL, NULL, NULL, 1, 0, 0, 0, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-09 07:43:16', '2026-11-12 09:14:09'),
(187, 24, 'SPECIAL', NULL, 'Kain pel', 'AZKO Proclean Set Alat Pel Putar Dengan Ember Peras - Krem Mop Set Pel Alat Kebersihan Cleaning Set https://s.shopee.co.id/5VWl4QheOF?share_channel_code=1', 'purchase-request-samples/N03uoonnQhkxHx6Pmsksv9tVG030QIMc5cEyqbnB.jpg', 7, NULL, NULL, NULL, 1, 0, 1, NULL, '2026-11-17', 'Kain pel sudah hampir rusak', 'BANK_PERMINTAAN', '2026-11-09 07:43:16', '2026-11-12 09:14:09'),
(188, 24, 'SPECIAL', NULL, 'Lem uhu', 'UHU ALL PURPOSE ADHESIVE LEM UHU CAIR BENING 125 ml  https://s.shopee.co.id/5LDKtBzl7j?share_channel_code=1', 'purchase-request-samples/XmUz3J4gFwsjQO2lm4SC7x9JW1bLPhRD9b6CKxGp.jpg', 1, NULL, NULL, NULL, 1, 0, 1, NULL, '2026-11-17', 'Untuk lem beberapa alat display yang sudah rusak', 'BANK_PERMINTAAN', '2026-11-09 07:43:16', '2026-11-12 09:14:09'),
(189, 24, 'SPECIAL', NULL, 'Lakban besar', 'Daimaru OPP Lakban Bening 2 Inch 48mm x 90 Yard - https://s.shopee.co.id/9pfkIKGiqv?share_channel_code=1', 'purchase-request-samples/9UcrIoGeXcXDEWyTolEYzReZoAwlNULkBeb0bhGY.jpg', 1, NULL, NULL, NULL, 2, 2, 0, NULL, '2026-11-17', 'Untuk packing item', 'APPROVED', '2026-11-09 07:43:16', '2026-11-12 09:14:09'),
(193, 26, 'STOCK', 22, NULL, NULL, NULL, 1, 0, 12, 12, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-15 12:49:07', '2026-11-19 04:32:58'),
(194, 26, 'STOCK', 68, NULL, NULL, NULL, 3, 0, 0, 0, 1, 0, 0, NULL, NULL, NULL, 'REJECTED', '2026-11-15 12:49:07', '2026-11-19 04:32:58'),
(195, 26, 'STOCK', 5, NULL, NULL, NULL, 3, 0, 32, 32, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-15 12:49:07', '2026-11-19 04:32:58'),
(196, 26, 'STOCK', 6, NULL, NULL, NULL, 2, 0, 30, 30, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-15 12:49:07', '2026-11-19 04:32:58'),
(197, 26, 'STOCK', 57, NULL, NULL, NULL, 1, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-15 12:49:07', '2026-11-19 04:32:58'),
(198, 26, 'STOCK', 61, NULL, NULL, NULL, 1, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-15 12:49:07', '2026-11-19 04:32:58'),
(199, 26, 'STOCK', 60, NULL, NULL, NULL, 1, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-15 12:49:07', '2026-11-19 04:32:58'),
(200, 26, 'SPECIAL', NULL, 'hairnet rambut', 'jaring cepol rambut', 'purchase-request-samples/Ywb5fhNzDt8yhsUYpCciAE1wUS7JPUPC1fbJou1D.jpg', 4, NULL, NULL, NULL, 1, 0, 0, NULL, '2026-11-20', 'untuk cepol rambut sesuai dengan SOP', 'REJECTED', '2026-11-15 12:49:07', '2026-11-19 04:32:58'),
(201, 27, 'STOCK', 67, NULL, NULL, NULL, 5, 1, 0, 0, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-16 03:10:51', '2026-11-19 04:40:35'),
(202, 27, 'STOCK', 7, NULL, NULL, NULL, 2, 0, 5, 5, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-16 03:10:51', '2026-11-19 04:40:35'),
(203, 27, 'STOCK', 5, NULL, NULL, NULL, 3, 4, 32, 28, 4, 4, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-16 03:10:51', '2026-11-19 04:40:35'),
(204, 27, 'STOCK', 6, NULL, NULL, NULL, 2, 4, 30, 26, 4, 4, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-16 03:10:51', '2026-11-19 04:40:35'),
(205, 27, 'STOCK', 15, NULL, NULL, NULL, 2, 0, 5, 5, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-16 03:10:51', '2026-11-19 04:40:35'),
(206, 27, 'STOCK', 22, NULL, NULL, NULL, 1, 0, 12, 12, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-16 03:10:51', '2026-11-19 04:40:35'),
(207, 27, 'SPECIAL', NULL, 'Batrai Alkaline', 'AA A2', NULL, 3, NULL, NULL, NULL, 1, 1, 0, NULL, '2026-11-16', 'Stock Habis', 'APPROVED', '2026-11-16 03:10:51', '2026-11-19 04:40:35'),
(208, 27, 'SPECIAL', NULL, 'Charger type C', 'Type C', NULL, 7, NULL, NULL, NULL, 1, 0, 1, NULL, '2026-11-16', 'Urgent kebutuhan store Charger 1 set', 'BANK_PERMINTAAN', '2026-11-16 03:10:51', '2026-11-19 04:40:35'),
(209, 27, 'SPECIAL', NULL, 'Aqua Cube', '220ml', NULL, 2, NULL, NULL, NULL, 1, 1, 0, NULL, '2026-11-16', 'Habis untuk kebutuhan customer', 'APPROVED', '2026-11-16 03:10:51', '2026-11-19 04:40:35'),
(210, 27, 'SPECIAL', NULL, 'Salonpas', 'koyo', NULL, 3, NULL, NULL, NULL, 1, 1, 0, NULL, '2026-11-16', 'Urgent musim Flu', 'APPROVED', '2026-11-16 03:10:51', '2026-11-19 04:40:35'),
(211, 25, 'STOCK', 5, NULL, NULL, NULL, 3, 0, 32, 32, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-16 04:41:47', '2026-11-16 06:20:33'),
(212, 25, 'STOCK', 6, NULL, NULL, NULL, 2, 3, 30, 27, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-16 04:41:47', '2026-11-16 06:20:33'),
(213, 25, 'STOCK', 67, NULL, NULL, NULL, 5, 1, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-16 04:41:47', '2026-11-16 06:20:33'),
(214, 25, 'STOCK', 2, NULL, NULL, NULL, 6, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-16 04:41:47', '2026-11-16 06:20:33'),
(215, 28, 'STOCK', 67, NULL, NULL, NULL, 5, 1, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-16 05:06:10', '2026-11-19 04:40:49'),
(216, 28, 'STOCK', 5, NULL, NULL, NULL, 3, 2, 32, 30, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-16 05:06:10', '2026-11-19 04:40:49'),
(217, 28, 'STOCK', 15, NULL, NULL, NULL, 2, 0, 5, 5, 3, 3, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-16 05:06:10', '2026-11-19 04:40:49'),
(218, 28, 'STOCK', 46, NULL, NULL, NULL, 1, 0, 0, 0, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-16 05:06:10', '2026-11-19 04:40:49'),
(219, 28, 'STOCK', 6, NULL, NULL, NULL, 2, 0, 30, 30, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-16 05:06:10', '2026-11-19 04:40:49'),
(220, 28, 'STOCK', 78, NULL, NULL, NULL, 1, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-16 05:06:10', '2026-11-19 04:40:49'),
(221, 29, 'STOCK', 67, NULL, NULL, NULL, 5, 1, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-16 05:54:53', '2026-11-19 04:41:06'),
(222, 29, 'STOCK', 4, NULL, NULL, NULL, 2, 0, 5, 5, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-16 05:54:53', '2026-11-19 04:41:06'),
(223, 29, 'STOCK', 89, NULL, NULL, NULL, 3, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-16 05:54:53', '2026-11-19 04:41:06'),
(224, 29, 'STOCK', 22, NULL, NULL, NULL, 1, 1, 12, 11, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-16 05:54:53', '2026-11-19 04:41:06'),
(225, 29, 'STOCK', 14, NULL, NULL, NULL, 5, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-16 05:54:53', '2026-11-19 04:41:06'),
(226, 29, 'STOCK', 46, NULL, NULL, NULL, 1, 0, 0, 0, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-16 05:54:53', '2026-11-19 04:41:06'),
(227, 29, 'STOCK', 2, NULL, NULL, NULL, 6, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-16 05:54:53', '2026-11-19 04:41:06'),
(228, 29, 'STOCK', 24, NULL, NULL, NULL, 3, 0, 0, 0, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-16 05:54:53', '2026-11-19 04:41:06'),
(229, 29, 'STOCK', 6, NULL, NULL, NULL, 2, 4, 30, 26, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-16 05:54:53', '2026-11-19 04:41:06'),
(230, 29, 'STOCK', 5, NULL, NULL, NULL, 3, 2, 32, 30, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-16 05:54:53', '2026-11-19 04:41:06'),
(231, 29, 'SPECIAL', NULL, 'Tinta Printer', 'HP no. 682 ( colour & black )', 'purchase-request-samples/DSJYCDkiuErCJMxfJYsh8j0qIg6eQyETwCzOr9pH.jpg', 1, NULL, NULL, NULL, 2, 0, 2, NULL, '2026-11-20', 'untuk mengisi tinta printer di store PIM', 'BANK_PERMINTAAN', '2026-11-16 05:54:53', '2026-11-19 04:41:06'),
(232, 30, 'STOCK', 7, NULL, NULL, NULL, 2, 0, 5, 5, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-16 06:50:12', '2026-11-19 04:41:36'),
(233, 30, 'STOCK', 6, NULL, NULL, NULL, 2, 1, 30, 29, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-16 06:50:12', '2026-11-19 04:41:36'),
(234, 30, 'STOCK', 21, NULL, NULL, NULL, 4, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-16 06:50:12', '2026-11-19 04:41:36'),
(235, 30, 'STOCK', 67, NULL, NULL, NULL, 5, 1, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-16 06:50:12', '2026-11-19 04:41:36'),
(236, 30, 'SPECIAL', NULL, 'Solasi Besar', 'Besar', NULL, 1, NULL, NULL, NULL, 1, 1, 0, NULL, '2026-11-20', 'kebutuhan toko', 'APPROVED', '2026-11-16 06:50:12', '2026-11-19 04:41:36'),
(237, 30, 'SPECIAL', NULL, 'correction tape', 'tip x roll', NULL, 1, NULL, NULL, NULL, 1, 1, 0, NULL, '2026-11-20', 'kebutuhan toko', 'APPROVED', '2026-11-16 06:50:12', '2026-11-19 04:41:36'),
(238, 30, 'SPECIAL', NULL, 'tissue basah', NULL, NULL, 3, NULL, NULL, NULL, 2, 2, 0, NULL, '2026-11-20', 'kebutuhan toko', 'APPROVED', '2026-11-16 06:50:12', '2026-11-19 04:41:36'),
(239, 31, 'STOCK', 4, NULL, NULL, NULL, 2, 0, 5, 5, 3, 3, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-16 09:19:48', '2026-11-19 04:42:01'),
(240, 31, 'STOCK', 2, NULL, NULL, NULL, 6, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-16 09:19:48', '2026-11-19 04:42:01'),
(241, 31, 'STOCK', 6, NULL, NULL, NULL, 2, 2, 30, 28, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-16 09:19:48', '2026-11-19 04:42:01'),
(242, 31, 'STOCK', 67, NULL, NULL, NULL, 5, 1, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-16 09:19:48', '2026-11-19 04:42:01'),
(243, 31, 'STOCK', 7, NULL, NULL, NULL, 2, 0, 5, 5, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-16 09:19:48', '2026-11-19 04:42:01'),
(244, 31, 'STOCK', 15, NULL, NULL, NULL, 2, 1, 5, 4, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-16 09:19:48', '2026-11-19 04:42:01'),
(245, 31, 'STOCK', 19, NULL, NULL, NULL, 2, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-16 09:19:48', '2026-11-19 04:42:01'),
(246, 31, 'STOCK', 68, NULL, NULL, NULL, 3, 0, 0, 0, 1, 0, 0, NULL, NULL, NULL, 'REJECTED', '2026-11-16 09:19:48', '2026-11-19 04:42:01'),
(247, 31, 'STOCK', 75, NULL, NULL, NULL, 3, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-16 09:19:48', '2026-11-19 04:42:01'),
(248, 32, 'SPECIAL', NULL, 'Tinta printer HP 682 Colour', '682 Colour', NULL, 1, NULL, NULL, NULL, 1, 0, 1, NULL, '2026-11-20', 'kebutuhan toko', 'BANK_PERMINTAAN', '2026-11-16 11:35:16', '2026-11-19 04:42:20'),
(249, 32, 'SPECIAL', NULL, 'Tinta stamp warna hitam', NULL, 'purchase-request-samples/JVgdX7bWx27udR95zoQUpLMUBpSiWAfMYQFTA672.jpg', 1, NULL, NULL, NULL, 1, 0, 1, NULL, '2026-11-20', 'kebutuhan toko karna belum ada', 'BANK_PERMINTAAN', '2026-11-16 11:35:16', '2026-11-19 04:42:20'),
(250, 33, 'STOCK', 12, NULL, NULL, NULL, 5, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-16 13:34:09', '2026-11-19 04:42:37'),
(251, 33, 'STOCK', 6, NULL, NULL, NULL, 2, 2, 30, 28, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-16 13:34:09', '2026-11-19 04:42:37'),
(252, 33, 'STOCK', 45, NULL, NULL, NULL, 1, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-16 13:34:09', '2026-11-19 04:42:37'),
(253, 33, 'SPECIAL', NULL, 'Aqua Cube', '220ml', NULL, 6, NULL, NULL, NULL, 1, 1, 0, NULL, '2026-11-16', 'Stok store menipis', 'APPROVED', '2026-11-16 13:34:09', '2026-11-19 04:42:37'),
(254, 33, 'SPECIAL', NULL, 'essential oil', NULL, NULL, 5, NULL, NULL, NULL, 1, 1, 0, NULL, '2026-11-16', 'Stok store menipis', 'APPROVED', '2026-11-16 13:34:09', '2026-11-19 04:42:37'),
(255, 33, 'SPECIAL', NULL, 'Tissue Basah', NULL, NULL, 1, NULL, NULL, NULL, 2, 2, 0, NULL, '2026-11-16', 'Stok di store habis', 'APPROVED', '2026-11-16 13:34:09', '2026-11-19 04:42:37'),
(256, 34, 'STOCK', 6, NULL, NULL, NULL, 2, 0, 30, 30, 7, 7, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-17 03:17:45', '2026-11-19 04:43:22'),
(257, 34, 'STOCK', 4, NULL, NULL, NULL, 2, 0, 5, 5, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-17 03:17:45', '2026-11-19 04:43:22'),
(258, 34, 'STOCK', 91, NULL, NULL, NULL, 1, 0, 0, 0, 3, 3, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-17 03:17:45', '2026-11-19 04:43:22'),
(259, 34, 'STOCK', 21, NULL, NULL, NULL, 4, 0, 0, 0, 3, 3, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-17 03:17:45', '2026-11-19 04:43:22'),
(260, 34, 'STOCK', 51, NULL, NULL, NULL, 1, 0, 0, 0, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-17 03:17:45', '2026-11-19 04:43:22'),
(261, 34, 'STOCK', 24, NULL, NULL, NULL, 3, 0, 0, 0, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-17 03:17:45', '2026-11-19 04:43:22'),
(262, 34, 'SPECIAL', NULL, 'Tinta Printer Collor', 'HP682', 'purchase-request-samples/aJyV6pm2jHfeboW14QNyHGykdqviVWNmVgv8gp82.jpg', 1, NULL, NULL, NULL, 1, 0, 1, NULL, '2026-11-30', 'Kebutuhan printer oprational', 'BANK_PERMINTAAN', '2026-11-17 03:17:45', '2026-11-19 04:43:22'),
(263, 34, 'SPECIAL', NULL, 'Tinta Printer Hitam', 'HP682', 'purchase-request-samples/aifJ3vTFIDTHkQ3DG7gEscPaOvZqolswmA6vPn6z.jpg', 1, NULL, NULL, NULL, 1, 0, 1, NULL, '2026-11-30', 'Kebutuhan printer oprational', 'BANK_PERMINTAAN', '2026-11-17 03:17:45', '2026-11-19 04:43:22'),
(264, 34, 'SPECIAL', NULL, 'MARKAS88 Alat Pembersih Kaca Tongkat Pembersih Kaca', 'Teleskopik Wiper Jendela 2in1 Glass Cleaning Brush', 'purchase-request-samples/XaMjg2TxykuFCnY5y2TeWFqQ2oyzSW1zL8iRbsPX.jpg', 1, NULL, NULL, NULL, 1, 0, 1, NULL, '2026-11-30', 'panjang 183cm, alat ini diperlukan karena start des tidak ada security yang bantu clening kaca', 'BANK_PERMINTAAN', '2026-11-17 03:17:45', '2026-11-19 04:43:22'),
(265, 34, 'SPECIAL', NULL, 'Samsung Case', 'A52S', 'purchase-request-samples/lZzMeF1tQDXqsQHw0NgkDgGl7u4ITgqAWq4udcyH.jpg', 1, NULL, NULL, NULL, 1, 0, 1, NULL, '2026-11-30', 'Sebagai pengganti yang sudah rusak', 'BANK_PERMINTAAN', '2026-11-17 03:17:45', '2026-11-19 04:43:22'),
(266, 34, 'SPECIAL', NULL, 'tissu basah', 'Cushion baby', 'purchase-request-samples/lrV7jwmgw9URRAymnlvoNq00KgtefSgelICvnLpR.jpg', 1, NULL, NULL, NULL, 3, 1, 2, NULL, '2026-11-30', 'Stock barang ready tidak tersedia', 'PARTIALLY_APPROVED', '2026-11-17 03:17:45', '2026-11-19 04:43:22'),
(267, 34, 'SPECIAL', NULL, 'Lakban Bening', 'Besar', 'purchase-request-samples/wzWCNe7FTHDM2qnObnDG1HVZSx4GL3GKUYm7RvcR.jpg', 1, NULL, NULL, NULL, 3, 1, 2, NULL, '2026-11-30', 'Stock barang ready tidak tersedia', 'PARTIALLY_APPROVED', '2026-11-17 03:17:45', '2026-11-19 04:43:22'),
(268, 35, 'STOCK', 4, NULL, NULL, NULL, 2, NULL, NULL, NULL, 2, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-22 05:32:29', '2026-11-22 05:32:29'),
(281, 37, 'STOCK', 25, NULL, NULL, NULL, 3, 1, 0, 0, 2, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-22 12:20:40', '2026-11-22 12:20:40'),
(282, 37, 'SPECIAL', NULL, 'Wipper Kaca', '1', NULL, 1, NULL, NULL, NULL, 1, NULL, 0, NULL, '2026-11-27', 'Karna patah', NULL, '2026-11-22 12:20:40', '2026-11-22 12:20:40'),
(283, 37, 'SPECIAL', NULL, 'Solatip', '2', NULL, 1, NULL, NULL, NULL, 1, NULL, 0, NULL, '2026-11-27', 'Habis', NULL, '2026-11-22 12:20:40', '2026-11-22 12:20:40'),
(284, 37, 'SPECIAL', NULL, 'Aqua', 'kecil', NULL, 2, NULL, NULL, NULL, 2, NULL, 0, NULL, '2026-11-27', 'Habis', NULL, '2026-11-22 12:20:40', '2026-11-22 12:20:40'),
(285, 38, 'SPECIAL', NULL, 'Essential Oil', '1 Botol', NULL, 5, NULL, NULL, NULL, 2, NULL, 0, NULL, '2026-11-27', 'Habis', NULL, '2026-11-22 13:00:55', '2026-11-22 13:00:55'),
(293, 40, 'STOCK', 2, NULL, NULL, NULL, 6, 2, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-23 03:12:08', '2026-11-23 03:12:08'),
(294, 40, 'STOCK', 4, NULL, NULL, NULL, 2, 0, 5, 5, 2, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-23 03:12:08', '2026-11-23 03:12:08'),
(295, 40, 'STOCK', 7, NULL, NULL, NULL, 2, 0, 5, 5, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-23 03:12:08', '2026-11-23 03:12:08'),
(296, 40, 'STOCK', 6, NULL, NULL, NULL, 2, 2, 30, 28, 2, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-23 03:12:08', '2026-11-23 03:12:08'),
(297, 40, 'STOCK', 15, NULL, NULL, NULL, 2, 3, 5, 2, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-23 03:12:08', '2026-11-23 03:12:08'),
(298, 41, 'STOCK', 68, NULL, NULL, NULL, 3, 0, 0, 0, 1, 0, 0, NULL, NULL, NULL, 'REJECTED', '2026-11-23 03:29:22', '2026-11-26 13:36:14'),
(299, 41, 'SPECIAL', NULL, 'Aqua', 'cube 220 ml', NULL, 3, NULL, NULL, NULL, 1, 1, 0, NULL, '2026-11-27', 'kebutuhan toko', 'APPROVED', '2026-11-23 03:29:22', '2026-11-26 13:36:14'),
(312, 42, 'STOCK', 2, NULL, NULL, NULL, 6, 1, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-23 03:44:04', '2026-11-23 03:44:04'),
(313, 42, 'STOCK', 15, NULL, NULL, NULL, 2, 1, 5, 4, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-23 03:44:04', '2026-11-23 03:44:04'),
(314, 42, 'STOCK', 89, NULL, NULL, NULL, 3, 1, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-23 03:44:04', '2026-11-23 03:44:04'),
(315, 42, 'STOCK', 23, NULL, NULL, NULL, 3, 0, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-23 03:44:04', '2026-11-23 03:44:04'),
(316, 42, 'STOCK', 21, NULL, NULL, NULL, 4, 3, 0, 0, 2, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-23 03:44:04', '2026-11-23 03:44:04'),
(317, 42, 'STOCK', 6, NULL, NULL, NULL, 2, 6, 30, 24, 2, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-23 03:44:04', '2026-11-23 03:44:04'),
(318, 42, 'STOCK', 7, NULL, NULL, NULL, 2, 1, 5, 4, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-23 03:44:04', '2026-11-23 03:44:04'),
(319, 42, 'STOCK', 19, NULL, NULL, NULL, 2, 0, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-23 03:44:04', '2026-11-23 03:44:04'),
(320, 42, 'STOCK', 17, NULL, NULL, NULL, 5, 0, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-23 03:44:04', '2026-11-23 03:44:04'),
(321, 42, 'STOCK', 22, NULL, NULL, NULL, 1, 3, 12, 9, 2, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-23 03:44:04', '2026-11-23 03:44:04'),
(352, 36, 'STOCK', 4, NULL, NULL, NULL, 2, 0, 5, 5, 3, 3, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-23 04:13:51', '2026-12-07 03:46:39'),
(353, 36, 'STOCK', 46, NULL, NULL, NULL, 1, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-23 04:13:51', '2026-12-07 03:46:39'),
(354, 36, 'STOCK', 45, NULL, NULL, NULL, 1, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-23 04:13:51', '2026-12-07 03:46:39'),
(355, 36, 'STOCK', 74, NULL, NULL, NULL, 1, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-23 04:13:51', '2026-12-07 03:46:39'),
(356, 36, 'STOCK', 6, NULL, NULL, NULL, 2, 0, 30, 30, 6, 6, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-23 04:13:51', '2026-12-07 03:46:39'),
(357, 36, 'STOCK', 28, NULL, NULL, NULL, 2, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-23 04:13:51', '2026-12-07 03:46:39'),
(358, 36, 'STOCK', 58, NULL, NULL, NULL, 1, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-23 04:13:51', '2026-12-07 03:46:39'),
(359, 36, 'STOCK', 25, NULL, NULL, NULL, 3, 0, 0, 0, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-23 04:13:51', '2026-12-07 03:46:39'),
(360, 36, 'STOCK', 22, NULL, NULL, NULL, 1, 0, 12, 12, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-23 04:13:51', '2026-12-07 03:46:39'),
(361, 36, 'STOCK', 17, NULL, NULL, NULL, 5, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-23 04:13:51', '2026-12-07 03:46:39'),
(362, 36, 'STOCK', 14, NULL, NULL, NULL, 5, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-23 04:13:51', '2026-12-07 03:46:39'),
(363, 36, 'STOCK', 16, NULL, NULL, NULL, 2, 0, 12, 12, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-23 04:13:51', '2026-12-07 03:46:39'),
(364, 36, 'SPECIAL', NULL, 'Essential Oil', 'utama spice', 'purchase-request-samples/qMrDlkOKPESMrKt7axLNwHnckWA9rEMMQdg08G8O.png', 5, NULL, NULL, NULL, 3, 3, 0, NULL, '2026-11-27', 'Dikarenakan essential ini sangat dibutuhkan mengingat di store icon ruangan terbuka.', 'APPROVED', '2026-11-23 04:13:51', '2026-12-07 03:46:39'),
(365, 36, 'SPECIAL', NULL, 'Tissue Basah', '-', 'purchase-request-samples/1pFcYA1Oe4ZPcN4SeLccjcSBfulpE3WoyOT1YoT1.png', 1, NULL, NULL, NULL, 4, 4, 0, NULL, '2026-11-27', 'Untuk kebutuhan bersama', 'APPROVED', '2026-11-23 04:13:51', '2026-12-07 03:46:39'),
(366, 36, 'SPECIAL', NULL, 'Tinta Printer Hp Black', 'HP original 682', 'purchase-request-samples/WGlKbpz3g9k1d3CjHqAPBy9U3SezLmWXm23WsVx5.png', 8, NULL, NULL, NULL, 1, 1, 0, NULL, '2026-11-27', 'Keperluan untuk tinta printer Hp deskjet', 'APPROVED', '2026-11-23 04:13:51', '2026-12-07 03:46:39'),
(367, 43, 'STOCK', 77, NULL, NULL, NULL, 3, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-23 04:36:43', '2026-11-26 13:32:15'),
(368, 44, 'STOCK', 6, NULL, NULL, NULL, 2, 4, 30, 26, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-23 04:47:18', '2026-11-26 13:31:45'),
(369, 44, 'STOCK', 51, NULL, NULL, NULL, 1, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-23 04:47:18', '2026-11-26 13:31:45'),
(370, 44, 'STOCK', 91, NULL, NULL, NULL, 1, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-23 04:47:18', '2026-11-26 13:31:45'),
(371, 45, 'STOCK', 6, NULL, NULL, NULL, 2, 4, 30, 26, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-23 04:58:50', '2026-11-26 13:09:12'),
(372, 45, 'STOCK', 46, NULL, NULL, NULL, 1, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-23 04:58:50', '2026-11-26 13:09:12'),
(373, 45, 'STOCK', 7, NULL, NULL, NULL, 2, 1, 5, 4, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-23 04:58:50', '2026-11-26 13:09:12'),
(374, 45, 'STOCK', 75, NULL, NULL, NULL, 3, 1, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-23 04:58:50', '2026-11-26 13:09:12'),
(375, 45, 'STOCK', 17, NULL, NULL, NULL, 5, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-23 04:58:50', '2026-11-26 13:09:12'),
(376, 45, 'STOCK', 35, NULL, NULL, NULL, 3, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-23 04:58:50', '2026-11-26 13:09:12'),
(377, 45, 'STOCK', 9, NULL, NULL, NULL, 5, 0, 5, 5, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-23 04:58:50', '2026-11-26 13:09:12'),
(378, 45, 'STOCK', 38, NULL, NULL, NULL, 3, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-23 04:58:50', '2026-11-26 13:09:12'),
(379, 39, 'STOCK', 12, NULL, NULL, NULL, 5, 1, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-23 05:51:38', '2026-11-23 05:51:38'),
(380, 39, 'STOCK', 16, NULL, NULL, NULL, 2, 0, 12, 12, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-23 05:51:38', '2026-11-23 05:51:38'),
(381, 39, 'STOCK', 21, NULL, NULL, NULL, 4, 1, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-23 05:51:38', '2026-11-23 05:51:38'),
(382, 39, 'STOCK', 62, NULL, NULL, NULL, 1, 0, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-23 05:51:38', '2026-11-23 05:51:38'),
(383, 39, 'STOCK', 23, NULL, NULL, NULL, 3, 0, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-23 05:51:38', '2026-11-23 05:51:38'),
(384, 39, 'STOCK', 61, NULL, NULL, NULL, 1, 0, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-23 05:51:38', '2026-11-23 05:51:38'),
(385, 39, 'STOCK', 2, NULL, NULL, NULL, 6, 0, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-23 05:51:38', '2026-11-23 05:51:38'),
(386, 39, 'SPECIAL', NULL, 'essential oil', NULL, NULL, 5, NULL, NULL, NULL, 1, NULL, 0, NULL, '2026-11-23', 'Stok store menipis', NULL, '2026-11-23 05:51:38', '2026-11-23 05:51:38'),
(387, 39, 'SPECIAL', NULL, 'Salonpas', NULL, NULL, 3, NULL, NULL, NULL, 1, NULL, 0, NULL, '2026-11-23', 'Stok di store habis', NULL, '2026-11-23 05:51:38', '2026-11-23 05:51:38'),
(388, 46, 'STOCK', 1, NULL, NULL, NULL, 6, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-23 06:14:46', '2026-11-23 06:21:18'),
(389, 46, 'STOCK', 3, NULL, NULL, NULL, 3, 0, 2, 2, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-23 06:14:46', '2026-11-23 06:21:18'),
(397, 47, 'STOCK', 1, NULL, NULL, NULL, 6, 1, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-30 03:12:50', '2026-11-30 03:12:50'),
(398, 47, 'STOCK', 6, NULL, NULL, NULL, 2, 4, 30, 26, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-30 03:12:50', '2026-11-30 03:12:50'),
(399, 47, 'STOCK', 12, NULL, NULL, NULL, 5, 1, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-30 03:12:50', '2026-11-30 03:12:50'),
(400, 47, 'STOCK', 21, NULL, NULL, NULL, 4, 1, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-30 03:12:50', '2026-11-30 03:12:50'),
(401, 47, 'STOCK', 68, NULL, NULL, NULL, 3, 0, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-30 03:12:50', '2026-11-30 03:12:50'),
(402, 47, 'SPECIAL', NULL, 'Essentials Oil', NULL, NULL, 5, NULL, NULL, NULL, 1, NULL, 0, NULL, '2026-12-04', 'stock sudah habis', NULL, '2026-11-30 03:12:50', '2026-11-30 03:12:50'),
(403, 47, 'SPECIAL', NULL, 'pulpen hitam', NULL, NULL, 1, NULL, NULL, NULL, 1, NULL, 0, NULL, '2026-12-04', 'stock habis', NULL, '2026-11-30 03:12:50', '2026-11-30 03:12:50'),
(404, 48, 'STOCK', 1, NULL, NULL, NULL, 6, 1, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-30 03:16:09', '2026-11-30 03:16:09'),
(405, 48, 'STOCK', 46, NULL, NULL, NULL, 1, 0, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-30 03:16:09', '2026-11-30 03:16:09'),
(406, 48, 'STOCK', 75, NULL, NULL, NULL, 3, 1, 0, 0, 2, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-30 03:16:09', '2026-11-30 03:16:09'),
(407, 48, 'STOCK', 14, NULL, NULL, NULL, 5, 0, 0, 0, 2, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-30 03:16:09', '2026-11-30 03:16:09'),
(408, 48, 'STOCK', 6, NULL, NULL, NULL, 2, 6, 30, 24, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-30 03:16:09', '2026-11-30 03:16:09'),
(409, 48, 'STOCK', 17, NULL, NULL, NULL, 5, 1, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-30 03:16:09', '2026-11-30 03:16:09'),
(410, 48, 'STOCK', 24, NULL, NULL, NULL, 3, 1, 0, 0, 2, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-30 03:16:09', '2026-11-30 03:16:09'),
(411, 48, 'STOCK', 68, NULL, NULL, NULL, 3, 1, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-30 03:16:09', '2026-11-30 03:16:09'),
(412, 48, 'STOCK', 4, NULL, NULL, NULL, 2, 1, 5, 4, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-30 03:16:09', '2026-11-30 03:16:09'),
(413, 48, 'STOCK', 9, NULL, NULL, NULL, 5, 0, 5, 5, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-30 03:16:09', '2026-11-30 03:16:09'),
(414, 48, 'STOCK', 21, NULL, NULL, NULL, 4, 3, 0, 0, 2, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-30 03:16:09', '2026-11-30 03:16:09'),
(415, 49, 'STOCK', 1, NULL, NULL, NULL, 6, 0, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-30 03:28:15', '2026-11-30 03:28:15'),
(416, 49, 'STOCK', 46, NULL, NULL, NULL, 1, 0, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-30 03:28:15', '2026-11-30 03:28:15'),
(417, 49, 'STOCK', 91, NULL, NULL, NULL, 1, 0, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-30 03:28:15', '2026-11-30 03:28:15'),
(418, 49, 'STOCK', 13, NULL, NULL, NULL, 3, 0, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-30 03:28:15', '2026-11-30 03:28:15'),
(419, 49, 'STOCK', 14, NULL, NULL, NULL, 5, 0, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-30 03:28:15', '2026-11-30 03:28:15'),
(420, 49, 'STOCK', 17, NULL, NULL, NULL, 5, 0, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-30 03:28:15', '2026-11-30 03:28:15'),
(421, 49, 'SPECIAL', NULL, 'Essential Oil', '1 Botol', NULL, 5, NULL, NULL, NULL, 1, NULL, 0, NULL, '2026-12-04', 'Habis', NULL, '2026-11-30 03:28:15', '2026-11-30 03:28:15'),
(422, 49, 'SPECIAL', NULL, 'Tissu Basah', '2', NULL, 3, NULL, NULL, NULL, 2, NULL, 0, NULL, '2026-12-04', 'Habis', NULL, '2026-11-30 03:28:15', '2026-11-30 03:28:15'),
(423, 49, 'SPECIAL', NULL, 'Tissu Kering', 'Nice', NULL, 1, NULL, NULL, NULL, 2, NULL, 0, NULL, '2026-12-04', 'Habis', NULL, '2026-11-30 03:28:15', '2026-11-30 03:28:15'),
(424, 50, 'STOCK', 1, NULL, NULL, NULL, 6, 0, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-30 03:41:59', '2026-11-30 03:42:00'),
(425, 50, 'STOCK', 21, NULL, NULL, NULL, 4, 1, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-30 03:41:59', '2026-11-30 03:42:00'),
(426, 50, 'SPECIAL', NULL, 'tissue basah', NULL, NULL, 3, NULL, NULL, NULL, 2, NULL, 0, NULL, '2026-12-04', 'kebutuhan toko', NULL, '2026-11-30 03:41:59', '2026-11-30 03:41:59');
INSERT INTO `purchase_request_items` (`id`, `purchase_request_id`, `type`, `item_id`, `name`, `description`, `sample_image_path`, `unit_id`, `current_stock_snapshot`, `standard_stock_snapshot`, `suggested_quantity`, `requested_quantity`, `approved_quantity`, `bank_quantity`, `bank_ordered_at`, `required_date`, `reason`, `status`, `created_at`, `updated_at`) VALUES
(427, 50, 'SPECIAL', NULL, 'tissue kering', NULL, NULL, 3, NULL, NULL, NULL, 2, NULL, 0, NULL, '2026-12-04', 'kebutuhan toko', NULL, '2026-11-30 03:41:59', '2026-11-30 03:41:59'),
(428, 50, 'SPECIAL', NULL, 'essential oil', NULL, NULL, 5, NULL, NULL, NULL, 1, NULL, 0, NULL, '2026-12-04', 'kebutuhan toko', NULL, '2026-11-30 03:41:59', '2026-11-30 03:41:59'),
(429, 51, 'STOCK', 1, NULL, NULL, NULL, 6, 1, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-30 04:01:14', '2026-11-30 04:01:14'),
(430, 51, 'STOCK', 4, NULL, NULL, NULL, 2, 1, 5, 4, 2, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-30 04:01:14', '2026-11-30 04:01:14'),
(431, 51, 'STOCK', 89, NULL, NULL, NULL, 3, 1, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-30 04:01:14', '2026-11-30 04:01:14'),
(432, 51, 'STOCK', 58, NULL, NULL, NULL, 1, 2, 0, 0, 2, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-30 04:01:14', '2026-11-30 04:01:14'),
(433, 51, 'STOCK', 24, NULL, NULL, NULL, 3, 2, 0, 0, 2, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-30 04:01:14', '2026-11-30 04:01:14'),
(434, 51, 'STOCK', 21, NULL, NULL, NULL, 4, 3, 0, 0, 3, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-30 04:01:14', '2026-11-30 04:01:14'),
(435, 52, 'STOCK', 1, NULL, NULL, NULL, 6, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-30 04:22:40', '2026-12-03 02:37:50'),
(436, 52, 'STOCK', 4, NULL, NULL, NULL, 2, 0, 5, 5, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-30 04:22:40', '2026-12-03 02:37:50'),
(437, 52, 'STOCK', 14, NULL, NULL, NULL, 5, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-30 04:22:40', '2026-12-03 02:37:50'),
(438, 52, 'STOCK', 17, NULL, NULL, NULL, 5, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-30 04:22:40', '2026-12-03 02:37:50'),
(439, 52, 'STOCK', 38, NULL, NULL, NULL, 3, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-30 04:22:40', '2026-12-03 02:37:50'),
(440, 52, 'STOCK', 58, NULL, NULL, NULL, 1, 0, 0, 0, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-30 04:22:40', '2026-12-03 02:37:50'),
(441, 52, 'STOCK', 78, NULL, NULL, NULL, 1, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-30 04:22:40', '2026-12-03 02:37:50'),
(442, 52, 'SPECIAL', NULL, 'Tolak Angin', '-', NULL, 3, NULL, NULL, NULL, 1, 1, 0, NULL, '2026-11-30', 'Stock Habis Musim flu', 'APPROVED', '2026-11-30 04:22:40', '2026-12-03 02:37:50'),
(443, 52, 'SPECIAL', NULL, 'Tisu Basah', '-', NULL, 1, NULL, NULL, NULL, 4, 4, 0, NULL, '2026-11-30', 'Stock Habis pengajuan 2 minggu sekali', 'APPROVED', '2026-11-30 04:22:40', '2026-12-03 02:37:50'),
(444, 52, 'SPECIAL', NULL, 'Tisu Kering', '-', NULL, 1, NULL, NULL, NULL, 4, 4, 0, NULL, '2026-11-30', 'Stock Habis pengajuan 2 minggu sekali', 'APPROVED', '2026-11-30 04:22:40', '2026-12-03 02:37:50'),
(445, 52, 'SPECIAL', NULL, 'Essensial Oil', '-', NULL, 5, NULL, NULL, NULL, 2, 2, 0, NULL, '2026-11-30', 'Stock Habis, minggu lalu dateng hanya 1 botol padahal req 2 minggu sekali, 1 botol bertahan hanya 3 hari dikarenakan isi yang sangat sedikit', 'APPROVED', '2026-11-30 04:22:40', '2026-12-03 02:37:50'),
(446, 52, 'SPECIAL', NULL, 'Post it', '7,6 x 7,6 mm', NULL, 1, NULL, NULL, NULL, 2, 2, 0, NULL, '2026-11-30', 'Stock Habis', 'APPROVED', '2026-11-30 04:22:40', '2026-12-03 02:37:50'),
(447, 53, 'STOCK', 61, NULL, NULL, NULL, 1, 0, 0, 0, 2, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-30 06:29:33', '2026-11-30 06:29:33'),
(448, 53, 'STOCK', 48, NULL, NULL, NULL, 1, 0, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-30 06:29:33', '2026-11-30 06:29:33'),
(449, 53, 'STOCK', 17, NULL, NULL, NULL, 5, 0, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-30 06:29:33', '2026-11-30 06:29:33'),
(450, 53, 'STOCK', 55, NULL, NULL, NULL, 1, 0, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-30 06:29:33', '2026-11-30 06:29:33'),
(451, 54, 'STOCK', 3, NULL, NULL, NULL, 3, 1, 2, 1, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-30 06:49:04', '2026-11-30 06:49:04'),
(452, 54, 'STOCK', 21, NULL, NULL, NULL, 4, 2, 0, 0, 2, NULL, 0, NULL, NULL, NULL, NULL, '2026-11-30 06:49:04', '2026-11-30 06:49:04'),
(453, 55, 'STOCK', 1, NULL, NULL, NULL, 6, 1, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-11-30 08:09:28', '2026-12-03 03:50:34'),
(454, 56, 'STOCK', 67, NULL, NULL, NULL, 5, 2, 0, 0, 2, NULL, 0, NULL, NULL, NULL, NULL, '2026-12-07 04:13:07', '2026-12-07 04:13:07'),
(455, 56, 'STOCK', 1, NULL, NULL, NULL, 6, 1, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-12-07 04:13:07', '2026-12-07 04:13:07'),
(456, 56, 'STOCK', 4, NULL, NULL, NULL, 2, 0, 5, 5, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-12-07 04:13:07', '2026-12-07 04:13:07'),
(457, 57, 'STOCK', 1, NULL, NULL, NULL, 6, 0, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-12-07 04:26:42', '2026-12-07 04:26:42'),
(458, 57, 'STOCK', 67, NULL, NULL, NULL, 5, 2, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-12-07 04:26:42', '2026-12-07 04:26:42'),
(459, 57, 'STOCK', 91, NULL, NULL, NULL, 1, 0, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-12-07 04:26:42', '2026-12-07 04:26:42'),
(460, 58, 'STOCK', 1, NULL, NULL, NULL, 6, 1, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-12-07 04:50:09', '2026-12-07 04:50:09'),
(461, 58, 'STOCK', 67, NULL, NULL, NULL, 5, 2, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-12-07 04:50:09', '2026-12-07 04:50:09'),
(462, 58, 'STOCK', 77, NULL, NULL, NULL, 3, 0, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-12-07 04:50:09', '2026-12-07 04:50:09'),
(463, 58, 'STOCK', 16, NULL, NULL, NULL, 2, 2, 12, 10, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-12-07 04:50:09', '2026-12-07 04:50:09'),
(464, 58, 'STOCK', 66, NULL, NULL, NULL, 1, 0, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-12-07 04:50:09', '2026-12-07 04:50:09'),
(465, 59, 'STOCK', 1, NULL, NULL, NULL, 6, 0, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-12-07 05:16:46', '2026-12-07 05:16:46'),
(466, 59, 'STOCK', 67, NULL, NULL, NULL, 5, 2, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-12-07 05:16:46', '2026-12-07 05:16:46'),
(467, 59, 'STOCK', 21, NULL, NULL, NULL, 4, 2, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-12-07 05:16:46', '2026-12-07 05:16:46'),
(468, 60, 'STOCK', 27, NULL, NULL, NULL, 4, 0, 0, 0, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-07 06:30:58', '2026-12-10 04:09:49'),
(469, 61, 'STOCK', 1, NULL, NULL, NULL, 6, 1, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-12-07 06:48:41', '2026-12-07 06:48:41'),
(470, 61, 'STOCK', 21, NULL, NULL, NULL, 4, 3, 0, 0, 2, NULL, 0, NULL, NULL, NULL, NULL, '2026-12-07 06:48:41', '2026-12-07 06:48:41'),
(471, 61, 'STOCK', 67, NULL, NULL, NULL, 5, 2, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-12-07 06:48:41', '2026-12-07 06:48:41'),
(472, 61, 'STOCK', 4, NULL, NULL, NULL, 2, 1, 5, 4, 2, NULL, 0, NULL, NULL, NULL, NULL, '2026-12-07 06:48:41', '2026-12-07 06:48:41'),
(473, 61, 'STOCK', 89, NULL, NULL, NULL, 3, 1, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-12-07 06:48:41', '2026-12-07 06:48:41'),
(474, 61, 'STOCK', 27, NULL, NULL, NULL, 4, 0, 0, 0, 2, NULL, 0, NULL, NULL, NULL, NULL, '2026-12-07 06:48:41', '2026-12-07 06:48:41'),
(475, 61, 'STOCK', 47, NULL, NULL, NULL, 1, 0, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-12-07 06:48:41', '2026-12-07 06:48:41'),
(476, 61, 'STOCK', 45, NULL, NULL, NULL, 1, 0, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-12-07 06:48:41', '2026-12-07 06:48:41'),
(477, 62, 'STOCK', 16, NULL, NULL, NULL, 2, 0, 12, 12, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-12-07 12:47:41', '2026-12-07 12:47:41'),
(478, 62, 'STOCK', 64, NULL, NULL, NULL, 3, 0, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-12-07 12:47:41', '2026-12-07 12:47:41'),
(479, 62, 'STOCK', 19, NULL, NULL, NULL, 2, 0, 0, 0, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-12-07 12:47:41', '2026-12-07 12:47:41'),
(480, 63, 'STOCK', 4, NULL, NULL, NULL, 2, 0, 5, 5, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-08 05:32:23', '2026-12-18 08:59:02'),
(481, 63, 'STOCK', 12, NULL, NULL, NULL, 5, 0, 0, 0, 1, 0, 0, NULL, NULL, NULL, 'REJECTED', '2026-12-08 05:32:23', '2026-12-18 08:59:02'),
(482, 63, 'STOCK', 91, NULL, NULL, NULL, 1, 3, 0, 0, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-08 05:32:23', '2026-12-18 08:59:02'),
(483, 63, 'STOCK', 58, NULL, NULL, NULL, 1, 0, 0, 0, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-08 05:32:23', '2026-12-18 08:59:02'),
(484, 63, 'STOCK', 21, NULL, NULL, NULL, 4, 3, 0, 0, 2, 0, 0, NULL, NULL, NULL, 'REJECTED', '2026-12-08 05:32:23', '2026-12-18 08:59:02'),
(485, 63, 'STOCK', 61, NULL, NULL, NULL, 1, 0, 0, 0, 4, 0, 0, NULL, NULL, NULL, 'REJECTED', '2026-12-08 05:32:23', '2026-12-18 08:59:02'),
(486, 63, 'STOCK', 60, NULL, NULL, NULL, 1, 0, 0, 0, 3, 3, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-08 05:32:23', '2026-12-18 08:59:02'),
(487, 63, 'SPECIAL', NULL, 'Joyko Automatic Stamp INK ASI-27 Waterproof 10 ML', 'Joyko  Stamp INK ASI-27', 'purchase-request-samples/UaddnJ2CSxmKbWEWJPgxyewkOQaB5pwFk54Tl7Oe.jpg', 5, NULL, NULL, NULL, 2, 0, 0, NULL, '2026-12-22', 'Stamp Date untuk operasional', 'REJECTED', '2026-12-08 05:32:23', '2026-12-18 08:59:02'),
(488, 63, 'SPECIAL', NULL, 'Joyko Pulpen Gel GP-265NT Q3', 'Joyko GP-265NT Q3 Gel 0.5mm', 'purchase-request-samples/hLyogKrPmCtKM95E6QR7FXowP6gr5lRnMyLhzwWX.jpg', 3, NULL, NULL, NULL, 1, 0, 0, NULL, '2026-12-22', 'Kebutuhan Operasional', 'REJECTED', '2026-12-08 05:32:23', '2026-12-18 08:59:02'),
(489, 63, 'SPECIAL', NULL, 'Tissue Nice', 'Tissue Nice 360 helai', 'purchase-request-samples/eUM6EywA6bFHBeA2B1I6TDztSUpBngaNFZkALpYZ.jpg', 1, NULL, NULL, NULL, 2, 0, 0, NULL, '2026-12-22', 'kebutuhan operasional Store Made', 'REJECTED', '2026-12-08 05:32:23', '2026-12-18 08:59:02'),
(490, 63, 'SPECIAL', NULL, 'Tissue Basah Cusson Baby', 'Cussons Baby', 'purchase-request-samples/5opw3gpdnGikV8bHq1EpzkaPgbeMldZaVHf9QGTN.jpg', 1, NULL, NULL, NULL, 2, 0, 0, NULL, '2026-12-22', 'Untuk operational Store Made', 'REJECTED', '2026-12-08 05:32:23', '2026-12-18 08:59:02'),
(491, 63, 'SPECIAL', NULL, 'Lakban bening Besar', 'Lakban bening Besar', 'purchase-request-samples/6R1c1MTv5PM2oJ39FFeRVJQFvNmKKoNgwRb34ohl.jpg', 1, NULL, NULL, NULL, 3, 3, 0, NULL, '2026-12-22', 'Stok barang pada katalog tidak tersedia', 'APPROVED', '2026-12-08 05:32:23', '2026-12-18 08:59:02'),
(492, 64, 'STOCK', 1, NULL, NULL, NULL, 6, 1, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-13 13:50:25', '2026-12-18 08:50:58'),
(493, 64, 'STOCK', 67, NULL, NULL, NULL, 5, 1, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-13 13:50:25', '2026-12-18 08:50:58'),
(494, 64, 'STOCK', 12, NULL, NULL, NULL, 5, 1, 0, 0, 1, 0, 0, NULL, NULL, NULL, 'REJECTED', '2026-12-13 13:50:25', '2026-12-18 08:50:58'),
(495, 64, 'STOCK', 27, NULL, NULL, NULL, 4, 0, 0, 0, 1, 0, 0, NULL, NULL, NULL, 'REJECTED', '2026-12-13 13:50:25', '2026-12-18 08:50:58'),
(496, 64, 'SPECIAL', NULL, 'Pulpen Hitam', NULL, NULL, 2, NULL, NULL, NULL, 1, 1, 0, NULL, '2026-12-14', 'Stok pulpen store sudah habis', 'APPROVED', '2026-12-13 13:50:25', '2026-12-18 08:50:58'),
(497, 64, 'SPECIAL', NULL, 'Alcohol swab', NULL, NULL, 2, NULL, NULL, NULL, 1, 0, 0, NULL, '2026-12-14', 'Stock menipis', 'REJECTED', '2026-12-13 13:50:25', '2026-12-18 08:50:58'),
(498, 64, 'SPECIAL', NULL, 'Post it 76x76mm', NULL, NULL, 1, NULL, NULL, NULL, 1, 1, 0, NULL, '2026-12-14', 'Stok di store habis', 'APPROVED', '2026-12-13 13:50:25', '2026-12-18 08:50:58'),
(499, 64, 'SPECIAL', NULL, 'Tissue Basah', NULL, NULL, 1, NULL, NULL, NULL, 2, 0, 0, NULL, NULL, 'stock di store sudah habis', 'REJECTED', '2026-12-13 13:50:25', '2026-12-18 08:50:58'),
(500, 64, 'SPECIAL', NULL, 'Tisu kering', NULL, NULL, 1, NULL, NULL, NULL, 2, 2, 0, NULL, '2026-12-14', 'Stok di store sudah habis', 'APPROVED', '2026-12-13 13:50:25', '2026-12-18 08:50:58'),
(501, 64, 'SPECIAL', NULL, 'Thermal Paper Roll Inv', NULL, NULL, 4, NULL, NULL, NULL, 1, 1, 0, NULL, '2026-12-14', 'Stock di store Habis', 'APPROVED', '2026-12-13 13:50:25', '2026-12-18 08:50:58'),
(502, 65, 'STOCK', 1, NULL, NULL, NULL, 6, 1, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-14 02:06:41', '2026-12-18 08:51:59'),
(503, 65, 'STOCK', 77, NULL, NULL, NULL, 3, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-14 02:06:41', '2026-12-18 08:51:59'),
(504, 65, 'STOCK', 16, NULL, NULL, NULL, 2, 1, 12, 11, 1, 0, 0, NULL, NULL, NULL, 'REJECTED', '2026-12-14 02:06:41', '2026-12-18 08:51:59'),
(505, 66, 'STOCK', 1, NULL, NULL, NULL, 6, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-14 04:16:59', '2026-12-18 09:09:18'),
(506, 66, 'STOCK', 34, NULL, NULL, NULL, 1, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-14 04:16:59', '2026-12-18 09:09:18'),
(507, 66, 'STOCK', 16, NULL, NULL, NULL, 2, 1, 12, 11, 1, 0, 0, NULL, NULL, NULL, 'REJECTED', '2026-12-14 04:16:59', '2026-12-18 09:09:18'),
(508, 66, 'SPECIAL', NULL, 'Kabel charger Tab store', 'Apple Tab', NULL, 1, NULL, NULL, NULL, 1, 0, 0, NULL, '2026-12-14', 'Rusak', 'REJECTED', '2026-12-14 04:16:59', '2026-12-18 09:09:18'),
(509, 67, 'STOCK', 1, NULL, NULL, NULL, 6, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-14 05:09:04', '2026-12-18 09:11:02'),
(510, 67, 'SPECIAL', NULL, 'Baterai Alkaline AA2', NULL, NULL, 3, NULL, NULL, NULL, 1, 1, 0, NULL, '2026-12-14', 'Stock Habis', 'APPROVED', '2026-12-14 05:09:04', '2026-12-18 09:11:02'),
(511, 67, 'SPECIAL', NULL, 'Tisu Basah', NULL, NULL, 1, NULL, NULL, NULL, 2, 0, 0, NULL, '2026-12-14', 'Stock Habis pengajuan 2 minggu sekali', 'REJECTED', '2026-12-14 05:09:04', '2026-12-18 09:11:02'),
(512, 67, 'SPECIAL', NULL, 'Tisu Kering', NULL, NULL, 1, NULL, NULL, NULL, 2, 2, 0, NULL, '2026-12-14', 'Stock Habis pengajuan 2 minggu sekali', 'APPROVED', '2026-12-14 05:09:04', '2026-12-18 09:11:02'),
(513, 67, 'SPECIAL', NULL, 'Essensial Oil', NULL, NULL, 5, NULL, NULL, NULL, 2, 2, 0, NULL, '2026-12-14', 'Stock Habis, minggu lalu dateng hanya 1 botol padahal req 2 minggu sekali, 1 botol bertahan hanya 3 hari dikarenakan isi yang sangat sedikit', 'APPROVED', '2026-12-14 05:09:04', '2026-12-18 09:11:02'),
(514, 67, 'SPECIAL', NULL, 'Baterai AAA (A3)', NULL, NULL, 3, NULL, NULL, NULL, 1, 1, 0, NULL, '2026-12-14', 'Stock Habis', 'APPROVED', '2026-12-14 05:09:04', '2026-12-18 09:11:02'),
(515, 67, 'SPECIAL', NULL, 'Double Tape', NULL, NULL, 1, NULL, NULL, NULL, 1, 0, 0, NULL, '2026-12-14', 'Stock Habis', 'REJECTED', '2026-12-14 05:09:04', '2026-12-18 09:11:02'),
(516, 68, 'SPECIAL', NULL, 'Tisu Kering', 'Nice', NULL, 1, NULL, NULL, NULL, 2, 2, 0, NULL, '2026-12-14', 'kebutuhan toko', 'APPROVED', '2026-12-14 06:27:39', '2026-12-18 09:09:43'),
(517, 68, 'SPECIAL', NULL, 'Tisu Basah', 'Cussons Baby', NULL, 1, NULL, NULL, NULL, 2, 0, 0, NULL, '2026-12-14', 'kebutuhan toko', 'REJECTED', '2026-12-14 06:27:39', '2026-12-18 09:09:43'),
(519, 69, 'STOCK', 1, NULL, NULL, NULL, 6, 1, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-14 07:43:24', '2026-12-18 09:13:19'),
(520, 69, 'STOCK', 35, NULL, NULL, NULL, 3, 1, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-14 07:43:24', '2026-12-18 09:13:19'),
(521, 69, 'STOCK', 16, NULL, NULL, NULL, 2, 2, 12, 10, 2, 0, 0, NULL, NULL, NULL, 'REJECTED', '2026-12-14 07:43:24', '2026-12-18 09:13:19'),
(522, 70, 'STOCK', 77, NULL, NULL, NULL, 3, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-14 08:15:19', '2026-12-18 09:14:21'),
(523, 70, 'STOCK', 17, NULL, NULL, NULL, 5, 0, 0, 0, 1, 0, 0, NULL, NULL, NULL, 'REJECTED', '2026-12-14 08:15:19', '2026-12-18 09:14:21'),
(524, 70, 'SPECIAL', NULL, 'Tissue', '2', NULL, 3, NULL, NULL, NULL, 2, 2, 0, NULL, '2026-12-18', 'Untuk Mencuci item', 'APPROVED', '2026-12-14 08:15:19', '2026-12-18 09:14:21'),
(525, 70, 'SPECIAL', NULL, 'Tissue Basah', '2', NULL, 3, NULL, NULL, NULL, 2, 0, 0, NULL, '2026-12-18', 'Habis', 'REJECTED', '2026-12-14 08:15:19', '2026-12-18 09:14:21'),
(526, 70, 'SPECIAL', NULL, 'Tolak Angin', '1', NULL, 3, NULL, NULL, NULL, 1, 1, 0, NULL, '2026-12-18', 'Habis', 'APPROVED', '2026-12-14 08:15:19', '2026-12-18 09:14:21'),
(527, 70, 'SPECIAL', NULL, 'Thermal Roll', '1', NULL, 3, NULL, NULL, NULL, 1, 1, 0, NULL, '2026-12-18', 'Habis', 'APPROVED', '2026-12-14 08:15:19', '2026-12-18 09:14:21'),
(528, 70, 'SPECIAL', NULL, 'Pembersih Bulu', '1 Pack', NULL, 4, NULL, NULL, NULL, 1, 0, 0, NULL, '2026-12-18', 'Habis', 'REJECTED', '2026-12-14 08:15:19', '2026-12-18 09:14:21'),
(529, 70, 'SPECIAL', NULL, 'Masker Hitam', '1', NULL, 3, NULL, NULL, NULL, 1, 1, 0, NULL, '2026-12-18', 'Habis', 'APPROVED', '2026-12-14 08:15:19', '2026-12-18 09:14:21'),
(532, 72, 'STOCK', 5, NULL, NULL, NULL, 3, 4, 32, 28, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-18 10:10:56', '2026-12-22 04:01:45'),
(533, 72, 'STOCK', 6, NULL, NULL, NULL, 2, 2, 30, 28, 3, 3, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-18 10:10:56', '2026-12-22 04:01:45'),
(534, 72, 'STOCK', 4, NULL, NULL, NULL, 2, 0, 5, 5, 3, 3, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-18 10:10:56', '2026-12-22 04:01:45'),
(535, 72, 'STOCK', 46, NULL, NULL, NULL, 1, 2, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-18 10:10:56', '2026-12-22 04:01:45'),
(536, 72, 'STOCK', 7, NULL, NULL, NULL, 2, 0, 5, 5, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-18 10:10:56', '2026-12-22 04:01:45'),
(537, 72, 'STOCK', 90, NULL, NULL, NULL, 1, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-18 10:10:56', '2026-12-22 04:01:45'),
(538, 72, 'STOCK', 27, NULL, NULL, NULL, 4, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-18 10:10:56', '2026-12-22 04:01:45'),
(539, 72, 'STOCK', 21, NULL, NULL, NULL, 4, 2, 0, 0, 3, 3, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-18 10:10:56', '2026-12-22 04:01:45'),
(552, 71, 'STOCK', 21, NULL, NULL, NULL, 4, 0, 0, 0, 3, 3, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-21 03:54:58', '2026-12-22 04:02:11'),
(553, 71, 'STOCK', 6, NULL, NULL, NULL, 2, 4, 30, 26, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-21 03:54:58', '2026-12-22 04:02:11'),
(554, 71, 'STOCK', 5, NULL, NULL, NULL, 3, 2, 32, 30, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-21 03:54:58', '2026-12-22 04:02:11'),
(555, 71, 'STOCK', 7, NULL, NULL, NULL, 2, 1, 5, 4, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-21 03:54:58', '2026-12-22 04:02:11'),
(556, 71, 'STOCK', 19, NULL, NULL, NULL, 2, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-21 03:54:58', '2026-12-22 04:02:11'),
(557, 74, 'STOCK', 4, NULL, NULL, NULL, 2, 1, 5, 4, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-21 04:02:51', '2026-12-22 04:00:23'),
(558, 74, 'STOCK', 46, NULL, NULL, NULL, 1, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-21 04:02:51', '2026-12-22 04:00:23'),
(559, 74, 'STOCK', 7, NULL, NULL, NULL, 2, 2, 5, 3, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-21 04:02:51', '2026-12-22 04:00:23'),
(560, 74, 'STOCK', 5, NULL, NULL, NULL, 3, 2, 32, 30, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-21 04:02:51', '2026-12-22 04:00:23'),
(561, 74, 'STOCK', 6, NULL, NULL, NULL, 2, 6, 30, 24, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-21 04:02:51', '2026-12-22 04:00:23'),
(562, 74, 'STOCK', 77, NULL, NULL, NULL, 3, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-21 04:02:51', '2026-12-22 04:00:23'),
(563, 74, 'STOCK', 17, NULL, NULL, NULL, 5, 1, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-21 04:02:51', '2026-12-22 04:00:23'),
(564, 74, 'STOCK', 37, NULL, NULL, NULL, 3, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-21 04:02:51', '2026-12-22 04:00:23'),
(565, 74, 'STOCK', 35, NULL, NULL, NULL, 3, 1, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-21 04:02:51', '2026-12-22 04:00:23'),
(566, 74, 'STOCK', 55, NULL, NULL, NULL, 1, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-21 04:02:51', '2026-12-22 04:00:23'),
(567, 74, 'STOCK', 21, NULL, NULL, NULL, 4, 3, 0, 0, 3, 3, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-21 04:02:51', '2026-12-22 04:00:23'),
(568, 74, 'STOCK', 68, NULL, NULL, NULL, 3, 1, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-21 04:02:51', '2026-12-22 04:00:23'),
(569, 74, 'STOCK', 71, NULL, NULL, NULL, 1, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-21 04:02:51', '2026-12-22 04:00:23'),
(570, 75, 'STOCK', 14, NULL, NULL, NULL, 5, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-21 04:23:19', '2026-12-22 03:59:50'),
(571, 75, 'STOCK', 5, NULL, NULL, NULL, 3, 0, 32, 32, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-21 04:23:19', '2026-12-22 03:59:50'),
(572, 75, 'STOCK', 81, NULL, NULL, NULL, 1, 0, 0, 0, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-21 04:23:19', '2026-12-22 03:59:50'),
(573, 75, 'STOCK', 22, NULL, NULL, NULL, 1, 0, 12, 12, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-21 04:23:19', '2026-12-22 03:59:50'),
(574, 75, 'STOCK', 21, NULL, NULL, NULL, 4, 1, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-21 04:23:19', '2026-12-22 03:59:50'),
(575, 75, 'STOCK', 87, NULL, NULL, NULL, 1, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-21 04:23:19', '2026-12-22 03:59:50'),
(576, 75, 'SPECIAL', NULL, 'Aqua Cube', '220ml', NULL, 6, NULL, NULL, NULL, 1, 1, 0, NULL, '2026-12-21', 'stock sudah habis', 'APPROVED', '2026-12-21 04:23:19', '2026-12-22 03:59:50'),
(577, 75, 'SPECIAL', NULL, 'essential oil', NULL, NULL, 5, NULL, NULL, NULL, 1, 1, 0, NULL, '2026-12-21', 'Stok di store habis', 'APPROVED', '2026-12-21 04:23:19', '2026-12-22 03:59:50'),
(578, 75, 'SPECIAL', NULL, 'Tinta Print HP DeskJet - Ink Advantage 2275', '682 Black : 1pcs', 'purchase-request-samples/a8fiiTQLDZcJmbNZihC6HFflyi0JZc2AOzKFomNx.jpg', 1, NULL, NULL, NULL, 1, 0, 1, NULL, '2026-12-21', 'Tinta printer habis (urgent)', 'BANK_PERMINTAAN', '2026-12-21 04:23:19', '2026-12-22 03:59:50'),
(579, 76, 'SPECIAL', NULL, 'Aqua Cube', '220', NULL, 6, NULL, NULL, NULL, 1, 1, 0, NULL, '2026-12-21', 'Aqua sangat habis', 'APPROVED', '2026-12-21 04:25:03', '2026-12-22 03:58:22'),
(580, 76, 'SPECIAL', NULL, 'tissue kering', '1', NULL, 1, NULL, NULL, NULL, 2, 2, 0, NULL, '2026-12-21', 'Habis', 'APPROVED', '2026-12-21 04:25:03', '2026-12-22 03:58:22'),
(581, 76, 'SPECIAL', NULL, 'Post It', '38x50', NULL, 1, NULL, NULL, NULL, 2, 2, 0, NULL, '2026-12-21', 'habis', 'APPROVED', '2026-12-21 04:25:03', '2026-12-22 03:58:22'),
(582, 76, 'SPECIAL', NULL, 'essential oil', '1', NULL, 5, NULL, NULL, NULL, 2, 2, 0, NULL, '2026-12-21', 'sangat habis', 'APPROVED', '2026-12-21 04:25:03', '2026-12-22 03:58:22'),
(583, 77, 'STOCK', 7, NULL, NULL, NULL, 2, 1, 5, 4, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-21 05:18:17', '2026-12-22 03:57:56'),
(584, 77, 'STOCK', 89, NULL, NULL, NULL, 3, 1, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-21 05:18:17', '2026-12-22 03:57:56'),
(585, 77, 'STOCK', 14, NULL, NULL, NULL, 5, 1, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-21 05:18:17', '2026-12-22 03:57:56'),
(586, 77, 'STOCK', 47, NULL, NULL, NULL, 1, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-21 05:18:17', '2026-12-22 03:57:56'),
(587, 77, 'STOCK', 71, NULL, NULL, NULL, 1, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-21 05:18:17', '2026-12-22 03:57:56'),
(588, 77, 'STOCK', 22, NULL, NULL, NULL, 1, 3, 12, 9, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-21 05:18:17', '2026-12-22 03:57:56'),
(589, 77, 'STOCK', 45, NULL, NULL, NULL, 1, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-21 05:18:17', '2026-12-22 03:57:56'),
(590, 77, 'SPECIAL', NULL, 'Alcohol Swab', 'box', NULL, 2, NULL, NULL, NULL, 2, 2, 0, NULL, '2026-12-25', 'untuk kebutuhan store', 'APPROVED', '2026-12-21 05:18:17', '2026-12-22 03:57:56'),
(591, 77, 'SPECIAL', NULL, 'Essential Oil', 'botol', NULL, 5, NULL, NULL, NULL, 1, 1, 0, NULL, '2026-12-25', 'kebutuhan untuk customer', 'APPROVED', '2026-12-21 05:18:17', '2026-12-22 03:57:56'),
(592, 77, 'SPECIAL', NULL, 'Aqua', '330 ml', NULL, 3, NULL, NULL, NULL, 1, 1, 0, NULL, '2026-12-25', 'untuk kebutuhan customer', 'APPROVED', '2026-12-21 05:18:17', '2026-12-22 03:57:56'),
(593, 77, 'SPECIAL', NULL, 'Tissue Kering', 'passeo', NULL, 3, NULL, NULL, NULL, 2, 2, 0, NULL, '2026-12-25', 'untuk kebutuhaN customer', 'APPROVED', '2026-12-21 05:18:17', '2026-12-22 03:57:56'),
(594, 78, 'STOCK', 46, NULL, NULL, NULL, 1, NULL, NULL, NULL, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-12-21 05:31:45', '2026-12-21 05:31:45'),
(595, 78, 'STOCK', 5, NULL, NULL, NULL, 3, NULL, NULL, NULL, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-12-21 05:31:45', '2026-12-21 05:31:45'),
(596, 78, 'STOCK', 40, NULL, NULL, NULL, 3, NULL, NULL, NULL, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-12-21 05:31:45', '2026-12-21 05:31:45'),
(597, 78, 'STOCK', 15, NULL, NULL, NULL, 2, NULL, NULL, NULL, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-12-21 05:31:45', '2026-12-21 05:31:45'),
(598, 78, 'STOCK', 16, NULL, NULL, NULL, 2, NULL, NULL, NULL, 1, NULL, 0, NULL, NULL, NULL, NULL, '2026-12-21 05:31:45', '2026-12-21 05:31:45'),
(599, 79, 'STOCK', 46, NULL, NULL, NULL, 1, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-21 05:56:02', '2026-12-22 03:56:39'),
(600, 79, 'STOCK', 75, NULL, NULL, NULL, 3, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-21 05:56:02', '2026-12-22 03:56:39'),
(601, 79, 'STOCK', 5, NULL, NULL, NULL, 3, 0, 32, 32, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-21 05:56:02', '2026-12-22 03:56:39'),
(602, 79, 'STOCK', 15, NULL, NULL, NULL, 2, 1, 5, 4, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-21 05:56:02', '2026-12-22 03:56:39'),
(603, 79, 'STOCK', 22, NULL, NULL, NULL, 1, 0, 12, 12, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-21 05:56:02', '2026-12-22 03:56:39'),
(604, 79, 'SPECIAL', NULL, 'Tissue Kering', 'Nice', NULL, 1, NULL, NULL, NULL, 2, 2, 0, NULL, '2026-12-25', 'Habis', 'APPROVED', '2026-12-21 05:56:02', '2026-12-22 03:56:39'),
(605, 79, 'SPECIAL', NULL, 'Kabel Charger + Adapor Tab apple', 'Tab Apple', NULL, 7, NULL, NULL, NULL, 1, 0, 1, NULL, '2026-12-25', 'Charger mati dan tidak bisa mengisi batrai untuk Tab', 'BANK_PERMINTAAN', '2026-12-21 05:56:02', '2026-12-22 03:56:39'),
(606, 80, 'SPECIAL', NULL, 'Pulpen Jel Hitam', 'Joyko GP-265NT Q3 Gel 0.5mm', 'purchase-request-samples/GUIJ2RLjHRqXWM2PTj8kywu8IM8nw3l9mWWyqc0H.jpg', 3, NULL, NULL, NULL, 1, 1, 0, NULL, '2026-12-29', 'Kebutuhan oprational', 'APPROVED', '2026-12-21 06:59:26', '2026-12-22 03:53:07'),
(607, 80, 'SPECIAL', NULL, 'Tinta Stampel', 'Joyko Stamp INK ASI-27', 'purchase-request-samples/sUzSSU3ssfkywediXSJSiwLQhbvcE7NU7WVYveFj.jpg', 5, NULL, NULL, NULL, 2, 2, 0, NULL, '2026-12-29', 'Kebutuhan Operasional', 'APPROVED', '2026-12-21 06:59:26', '2026-12-22 03:53:07'),
(608, 80, 'SPECIAL', NULL, 'Tissue Nice', 'Tissue Nice 360 helai', 'purchase-request-samples/Vs9eh3t9kgnblef1n6XuYnJv98H4SRmwtZNobLVL.jpg', 1, NULL, NULL, NULL, 7, 7, 0, NULL, '2026-12-29', 'kebutuhan operasional Store Made', 'APPROVED', '2026-12-21 06:59:26', '2026-12-22 03:53:07'),
(609, 80, 'SPECIAL', NULL, 'Tissue Basah Cusson Baby', 'Cussons Baby', 'purchase-request-samples/UlV2LZAh54B23XNg2sPo2Q1W59f45Tdz3p5ymobR.jpg', 1, NULL, NULL, NULL, 2, 2, 0, NULL, '2026-12-29', 'Untuk operational Store Made', 'APPROVED', '2026-12-21 06:59:26', '2026-12-22 03:53:07'),
(610, 80, 'SPECIAL', NULL, 'Esential Oil', 'Utama Spice wangian Bliss 100ml', 'purchase-request-samples/VPKTj8z4jlJBYZLveImQZobpb27CtFlLkjikFaQm.jpg', 5, NULL, NULL, NULL, 1, 1, 0, NULL, '2026-12-29', 'Kebutuhan Oprasional', 'APPROVED', '2026-12-21 06:59:26', '2026-12-22 03:53:07'),
(611, 81, 'SPECIAL', NULL, 'Tissue Kering', 'Nice', NULL, 3, NULL, NULL, NULL, 1, 1, 0, NULL, '2026-12-24', 'Link Purchasing sedang Eror', 'APPROVED', '2026-12-21 07:59:47', '2026-12-22 03:31:55'),
(612, 81, 'SPECIAL', NULL, 'Aqua Cube 220', 'Aqua', NULL, 2, NULL, NULL, NULL, 1, 1, 0, NULL, '2026-12-24', 'Link Purchasing sedang Eror', 'APPROVED', '2026-12-21 07:59:47', '2026-12-22 03:31:55'),
(613, 81, 'SPECIAL', NULL, 'Esensial Oil', 'Pewangi', NULL, 1, NULL, NULL, NULL, 1, 1, 0, NULL, '2026-12-24', 'Link Purchasing sedang Eror', 'APPROVED', '2026-12-21 07:59:47', '2026-12-22 03:31:55'),
(614, 73, 'STOCK', 21, NULL, NULL, NULL, 4, 0, 0, 0, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-21 09:26:32', '2026-12-22 04:01:24'),
(615, 73, 'STOCK', 71, NULL, NULL, NULL, 1, 0, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-21 09:26:32', '2026-12-22 04:01:24'),
(616, 73, 'STOCK', 12, NULL, NULL, NULL, 5, 1, 0, 0, 1, 1, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-21 09:26:32', '2026-12-22 04:01:24'),
(617, 73, 'STOCK', 77, NULL, NULL, NULL, 3, 0, 0, 0, 2, 2, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-21 09:26:32', '2026-12-22 04:01:24'),
(618, 73, 'STOCK', 5, NULL, NULL, NULL, 3, 3, 32, 29, 6, 6, 0, NULL, NULL, NULL, 'APPROVED', '2026-12-21 09:26:32', '2026-12-22 04:01:24'),
(619, 73, 'SPECIAL', NULL, 'Alcohol Swab', 'ONEMED', 'purchase-request-samples/zLDd3AaAngEXY5MMdnyG2mPIwVVKhYruabsuv36X.jpg', 2, NULL, NULL, NULL, 1, 1, 0, NULL, '2027-01-04', 'Untuk steril item yang akan dicoba customer', 'APPROVED', '2026-12-21 09:26:32', '2026-12-22 04:01:24'),
(620, 73, 'SPECIAL', NULL, 'Tissue Nice Kotak', 'NICE', 'purchase-request-samples/Pv7ARWl87v135niDi1PSdCkB9nKGoVqDRaHHmR90.jpg', 1, NULL, NULL, NULL, 6, 6, 0, NULL, '2027-01-04', 'Untuk keperluan operasional Store Biku', 'APPROVED', '2026-12-21 09:26:32', '2026-12-22 04:01:24'),
(621, 73, 'SPECIAL', NULL, 'Baterai AA (A2)', 'Battery ABC Alkaline AA', 'purchase-request-samples/mD93IaBO3idULNjByLHvG9JiWpPTIS2uxk0AVveL.jpg', 3, NULL, NULL, NULL, 2, 2, 0, NULL, '2027-01-04', 'Untuk mengganti baterai mouse dan baterai brankas Store Biku', 'APPROVED', '2026-12-21 09:26:32', '2026-12-22 04:01:24'),
(622, 73, 'SPECIAL', NULL, 'Essential Oil', 'Utama Spice Varian Bliss 220 ml', 'purchase-request-samples/3NDszW81jjFQRGFid92YCCLhOiFZkLW8mFh9NSBK.jpg', 5, NULL, NULL, NULL, 1, 1, 0, NULL, '2027-01-04', 'Untuk mengharumkan ruangan Store Biku', 'APPROVED', '2026-12-21 09:26:32', '2026-12-22 04:01:24'),
(623, 73, 'SPECIAL', NULL, 'Post it', 'Ukuran 76 x 76 mm', 'purchase-request-samples/snjq5ApW7LCXZwldKS5RdUrg6MkERpmd1GBqDKEn.jpg', 1, NULL, NULL, NULL, 2, 2, 0, NULL, '2027-01-04', 'Untuk keperluan operasional Store Biku', 'APPROVED', '2026-12-21 09:26:32', '2026-12-22 04:01:24'),
(624, 73, 'SPECIAL', NULL, 'Kertas HVS', 'A4 Paper One 75gsm 1 Rim', 'purchase-request-samples/L7Qz5txLdDFh1MIx9KeMOAXXcRSiWjDJ2kP2Is7u.jpg', 3, NULL, NULL, NULL, 1, 0, 1, NULL, '2027-01-04', 'Untuk keperluan operasional Store Biku', 'BANK_PERMINTAAN', '2026-12-21 09:26:32', '2026-12-22 04:01:24');

-- --------------------------------------------------------

--
-- Table structure for table `purchase_request_sequences`
--

CREATE TABLE `purchase_request_sequences` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `store_id` bigint(20) UNSIGNED NOT NULL,
  `period` varchar(7) NOT NULL,
  `last_number` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `purchase_request_sequences`
--

INSERT INTO `purchase_request_sequences` (`id`, `store_id`, `period`, `last_number`, `created_at`, `updated_at`) VALUES
(1, 3, '2026/10', 2, '2026-10-23 06:53:11', '2026-10-28 06:29:55'),
(3, 9, '2026/10', 1, '2026-10-31 08:48:20', '2026-10-31 08:48:20'),
(4, 6, '2026/11', 5, '2026-11-02 03:35:22', '2026-11-30 06:49:04'),
(5, 8, '2026/11', 3, '2026-11-02 03:39:04', '2026-11-30 04:22:40'),
(6, 4, '2026/11', 5, '2026-11-02 08:05:39', '2026-11-29 12:09:38'),
(7, 7, '2026/11', 5, '2026-11-02 08:47:06', '2026-11-30 03:28:15'),
(8, 2, '2026/11', 6, '2026-11-02 10:53:05', '2026-11-30 03:41:59'),
(9, 5, '2026/11', 6, '2026-11-03 13:10:45', '2026-11-30 04:01:14'),
(11, 13, '2026/11', 9, '2026-11-03 14:24:10', '2026-11-30 03:16:09'),
(16, 9, '2026/11', 5, '2026-11-08 11:04:52', '2026-11-30 08:09:28'),
(21, 14, '2026/11', 3, '2026-11-09 04:41:13', '2026-11-30 06:29:33'),
(23, 12, '2026/11', 2, '2026-11-09 07:42:57', '2026-11-09 07:43:16'),
(34, 10, '2026/11', 1, '2026-11-17 03:17:45', '2026-11-17 03:17:45'),
(35, 11, '2026/11', 2, '2026-11-22 05:32:29', '2026-11-22 09:51:35'),
(56, 9, '2026/12', 4, '2026-12-07 04:13:07', '2026-12-21 04:25:03'),
(57, 2, '2026/12', 3, '2026-12-07 04:26:42', '2026-12-14 06:27:39'),
(58, 13, '2026/12', 4, '2026-12-07 04:50:09', '2026-12-21 07:59:47'),
(59, 6, '2026/12', 3, '2026-12-07 05:16:46', '2026-12-18 10:10:56'),
(61, 5, '2026/12', 2, '2026-12-07 06:48:41', '2026-12-21 05:18:17'),
(62, 14, '2026/12', 2, '2026-12-07 12:47:41', '2026-12-21 05:31:45'),
(63, 10, '2026/12', 2, '2026-12-08 05:32:23', '2026-12-21 06:59:26'),
(64, 4, '2026/12', 2, '2026-12-13 13:50:25', '2026-12-21 04:23:19'),
(67, 8, '2026/12', 1, '2026-12-14 05:09:04', '2026-12-14 05:09:04'),
(70, 7, '2026/12', 2, '2026-12-14 08:15:18', '2026-12-21 05:56:02'),
(73, 12, '2026/12', 1, '2026-12-19 09:32:14', '2026-12-19 09:32:14');

-- --------------------------------------------------------

--
-- Table structure for table `purchase_request_status_histories`
--

CREATE TABLE `purchase_request_status_histories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `purchase_request_id` bigint(20) UNSIGNED NOT NULL,
  `from_status` varchar(24) DEFAULT NULL,
  `to_status` varchar(24) NOT NULL,
  `changed_by` bigint(20) UNSIGNED DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `purchase_request_status_histories`
--

INSERT INTO `purchase_request_status_histories` (`id`, `purchase_request_id`, `from_status`, `to_status`, `changed_by`, `notes`, `created_at`) VALUES
(1, 1, NULL, 'DRAFT', 5, NULL, '2026-10-23 06:53:11'),
(2, 1, 'DRAFT', 'SUBMITTED', 5, NULL, '2026-10-23 06:53:11'),
(3, 1, 'SUBMITTED', 'PROCESSED', 4, NULL, '2026-10-23 06:54:04'),
(4, 2, NULL, 'DRAFT', 5, NULL, '2026-10-28 06:29:55'),
(5, 2, 'DRAFT', 'SUBMITTED', 5, NULL, '2026-10-28 06:29:55'),
(6, 2, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-10-28 06:32:53'),
(7, 3, NULL, 'DRAFT', 13, NULL, '2026-10-31 08:48:20'),
(8, 4, NULL, 'DRAFT', 11, NULL, '2026-11-02 03:35:22'),
(9, 4, 'DRAFT', 'SUBMITTED', 11, NULL, '2026-11-02 03:35:22'),
(10, 5, NULL, 'DRAFT', 16, NULL, '2026-11-02 03:39:04'),
(11, 3, 'DRAFT', 'SUBMITTED', 13, NULL, '2026-11-02 03:46:12'),
(12, 5, 'DRAFT', 'SUBMITTED', 16, NULL, '2026-11-02 04:00:55'),
(13, 6, NULL, 'DRAFT', 10, NULL, '2026-11-02 08:05:39'),
(14, 6, 'DRAFT', 'SUBMITTED', 10, NULL, '2026-11-02 08:05:39'),
(15, 7, NULL, 'DRAFT', 14, NULL, '2026-11-02 08:47:06'),
(16, 7, 'DRAFT', 'SUBMITTED', 14, NULL, '2026-11-02 08:47:06'),
(17, 8, NULL, 'DRAFT', 18, NULL, '2026-11-02 10:53:05'),
(18, 8, 'DRAFT', 'SUBMITTED', 18, NULL, '2026-11-02 10:53:05'),
(19, 9, NULL, 'DRAFT', 15, NULL, '2026-11-03 13:10:45'),
(20, 9, 'DRAFT', 'SUBMITTED', 15, NULL, '2026-11-03 13:10:45'),
(21, 10, NULL, 'DRAFT', 15, NULL, '2026-11-03 13:38:27'),
(22, 10, 'DRAFT', 'SUBMITTED', 15, NULL, '2026-11-03 13:38:27'),
(23, 11, NULL, 'DRAFT', 9, NULL, '2026-11-03 14:24:10'),
(24, 11, 'DRAFT', 'SUBMITTED', 9, NULL, '2026-11-03 14:24:10'),
(25, 12, NULL, 'DRAFT', 9, NULL, '2026-11-03 14:31:30'),
(26, 12, 'DRAFT', 'SUBMITTED', 9, NULL, '2026-11-03 14:31:30'),
(27, 13, NULL, 'DRAFT', 9, NULL, '2026-11-03 14:35:15'),
(28, 13, 'DRAFT', 'SUBMITTED', 9, NULL, '2026-11-03 14:35:15'),
(29, 14, NULL, 'DRAFT', 9, NULL, '2026-11-03 14:36:46'),
(30, 14, 'DRAFT', 'SUBMITTED', 9, NULL, '2026-11-03 14:36:46'),
(31, 4, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-11-05 10:08:39'),
(32, 5, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-11-05 10:09:09'),
(33, 6, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-11-05 10:09:24'),
(34, 3, 'SUBMITTED', 'PROCESSED', 3, 'masker disetujui 1, stok menipis dan harus dibagi ke store lain. pengharum ruangan akan dihilangkand dari stok (permintaan bu vita)', '2026-11-05 10:28:34'),
(35, 7, 'SUBMITTED', 'PROCESSED', 3, 'aqua akan diprioritaskan untuk PS, lalu tisu basa kemasan rusak, jadi blm bisa dikirim.', '2026-11-05 10:38:51'),
(36, 8, 'SUBMITTED', 'PROCESSED', 3, 'Tisu basah rusak, tidak bisa dikirim', '2026-11-05 10:42:42'),
(37, 9, 'SUBMITTED', 'PROCESSED', 3, 'tisu basah kemasan rusak tidak bisa dikirim, aqua 330 utk PS, pengharum ruangan akan dihapus dari stok.', '2026-11-05 10:44:30'),
(38, 10, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-11-05 10:48:56'),
(39, 11, 'SUBMITTED', 'PROCESSED', 3, 'aqua 330 diprioritaskan ke PS, tisu basah kemasan rusak, tidak bisa dikirim, pengharum ruangan akan dihapus dari stok, masker hitam tidak lengkap dan rusak', '2026-11-05 10:50:49'),
(40, 13, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-11-05 10:51:20'),
(41, 15, NULL, 'DRAFT', 14, NULL, '2026-11-08 07:37:09'),
(42, 15, 'DRAFT', 'SUBMITTED', 14, NULL, '2026-11-08 07:37:09'),
(43, 16, NULL, 'DRAFT', 13, NULL, '2026-11-08 11:04:52'),
(44, 17, NULL, 'DRAFT', 18, NULL, '2026-11-09 03:46:19'),
(45, 17, 'DRAFT', 'SUBMITTED', 18, NULL, '2026-11-09 03:46:19'),
(46, 18, NULL, 'DRAFT', 11, NULL, '2026-11-09 04:07:22'),
(47, 18, 'DRAFT', 'SUBMITTED', 11, NULL, '2026-11-09 04:07:22'),
(48, 19, NULL, 'DRAFT', 15, NULL, '2026-11-09 04:19:21'),
(49, 19, 'DRAFT', 'SUBMITTED', 15, NULL, '2026-11-09 04:19:21'),
(50, 20, NULL, 'DRAFT', 10, NULL, '2026-11-09 04:23:11'),
(51, 20, 'DRAFT', 'SUBMITTED', 10, NULL, '2026-11-09 04:23:11'),
(52, 16, 'DRAFT', 'SUBMITTED', 13, NULL, '2026-11-09 04:30:56'),
(53, 21, NULL, 'DRAFT', 4, NULL, '2026-11-09 04:41:13'),
(54, 21, 'DRAFT', 'SUBMITTED', 4, NULL, '2026-11-09 04:41:13'),
(55, 22, NULL, 'DRAFT', 9, NULL, '2026-11-09 06:55:25'),
(56, 22, 'DRAFT', 'SUBMITTED', 9, NULL, '2026-11-09 07:08:01'),
(57, 23, NULL, 'DRAFT', 6, NULL, '2026-11-09 07:42:57'),
(58, 24, NULL, 'DRAFT', 6, NULL, '2026-11-09 07:43:16'),
(59, 24, 'DRAFT', 'SUBMITTED', 6, NULL, '2026-11-09 07:43:16'),
(60, 15, 'SUBMITTED', 'PROCESSED', 3, 'freshcare akan dihilangkan dari data stok', '2026-11-12 09:09:44'),
(61, 16, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-11-12 09:10:16'),
(62, 17, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-11-12 09:11:23'),
(63, 18, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-11-12 09:11:37'),
(64, 19, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-11-12 09:12:00'),
(65, 20, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-11-12 09:12:17'),
(66, 21, 'SUBMITTED', 'PROCESSED', 3, 'hairnet jaring mohon konfirmasi ke packaging', '2026-11-12 09:12:51'),
(67, 22, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-11-12 09:13:23'),
(68, 24, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-11-12 09:14:09'),
(69, 25, NULL, 'DRAFT', 13, NULL, '2026-11-15 06:05:01'),
(70, 26, NULL, 'DRAFT', 4, NULL, '2026-11-15 12:49:07'),
(71, 26, 'DRAFT', 'SUBMITTED', 4, NULL, '2026-11-15 12:49:07'),
(72, 27, NULL, 'DRAFT', 16, NULL, '2026-11-16 03:10:51'),
(73, 27, 'DRAFT', 'SUBMITTED', 16, NULL, '2026-11-16 03:10:51'),
(74, 25, 'DRAFT', 'SUBMITTED', 13, NULL, '2026-11-16 04:41:47'),
(75, 28, NULL, 'DRAFT', 11, NULL, '2026-11-16 05:06:10'),
(76, 28, 'DRAFT', 'SUBMITTED', 11, NULL, '2026-11-16 05:06:10'),
(77, 29, NULL, 'DRAFT', 15, NULL, '2026-11-16 05:54:53'),
(78, 29, 'DRAFT', 'SUBMITTED', 15, NULL, '2026-11-16 05:54:53'),
(79, 25, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-11-16 06:20:33'),
(80, 30, NULL, 'DRAFT', 18, NULL, '2026-11-16 06:50:12'),
(81, 30, 'DRAFT', 'SUBMITTED', 18, NULL, '2026-11-16 06:50:12'),
(82, 31, NULL, 'DRAFT', 9, NULL, '2026-11-16 09:19:48'),
(83, 31, 'DRAFT', 'SUBMITTED', 9, NULL, '2026-11-16 09:19:48'),
(84, 32, NULL, 'DRAFT', 18, NULL, '2026-11-16 11:35:16'),
(85, 32, 'DRAFT', 'SUBMITTED', 18, NULL, '2026-11-16 11:35:16'),
(86, 33, NULL, 'DRAFT', 10, NULL, '2026-11-16 13:34:09'),
(87, 33, 'DRAFT', 'SUBMITTED', 10, NULL, '2026-11-16 13:34:09'),
(88, 34, NULL, 'DRAFT', 8, NULL, '2026-11-17 03:17:45'),
(89, 34, 'DRAFT', 'SUBMITTED', 8, NULL, '2026-11-17 03:17:45'),
(90, 26, 'SUBMITTED', 'PROCESSED', 3, 'utk stiker 110 dan 111 stok habis, hairnet rambut permohonan ke packaging', '2026-11-19 04:32:58'),
(91, 27, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-11-19 04:40:35'),
(92, 28, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-11-19 04:40:49'),
(93, 29, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-11-19 04:41:06'),
(94, 30, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-11-19 04:41:36'),
(95, 31, 'SUBMITTED', 'PROCESSED', 3, 'Tom & Jerry 111 dan 110 habis', '2026-11-19 04:42:01'),
(96, 32, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-11-19 04:42:20'),
(97, 33, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-11-19 04:42:37'),
(98, 34, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-11-19 04:43:22'),
(99, 35, NULL, 'DRAFT', 7, NULL, '2026-11-22 05:32:29'),
(100, 36, NULL, 'DRAFT', 7, NULL, '2026-11-22 09:51:35'),
(101, 37, NULL, 'DRAFT', 14, NULL, '2026-11-22 12:20:40'),
(102, 37, 'DRAFT', 'SUBMITTED', 14, NULL, '2026-11-22 12:20:40'),
(103, 38, NULL, 'DRAFT', 14, NULL, '2026-11-22 13:00:55'),
(104, 38, 'DRAFT', 'SUBMITTED', 14, NULL, '2026-11-22 13:00:55'),
(105, 39, NULL, 'DRAFT', 10, NULL, '2026-11-22 13:43:50'),
(106, 40, NULL, 'DRAFT', 11, NULL, '2026-11-23 03:12:08'),
(107, 40, 'DRAFT', 'SUBMITTED', 11, NULL, '2026-11-23 03:12:08'),
(108, 41, NULL, 'DRAFT', 18, NULL, '2026-11-23 03:29:22'),
(109, 41, 'DRAFT', 'SUBMITTED', 18, NULL, '2026-11-23 03:29:22'),
(110, 42, NULL, 'DRAFT', 15, NULL, '2026-11-23 03:44:04'),
(111, 42, 'DRAFT', 'SUBMITTED', 15, NULL, '2026-11-23 03:44:04'),
(112, 36, 'DRAFT', 'SUBMITTED', 7, NULL, '2026-11-23 04:13:51'),
(113, 43, NULL, 'DRAFT', 13, NULL, '2026-11-23 04:36:43'),
(114, 43, 'DRAFT', 'SUBMITTED', 13, NULL, '2026-11-23 04:37:08'),
(115, 44, NULL, 'DRAFT', 13, NULL, '2026-11-23 04:47:18'),
(116, 44, 'DRAFT', 'SUBMITTED', 13, NULL, '2026-11-23 04:47:18'),
(117, 45, NULL, 'DRAFT', 9, NULL, '2026-11-23 04:58:50'),
(118, 45, 'DRAFT', 'SUBMITTED', 9, NULL, '2026-11-23 04:58:50'),
(119, 39, 'DRAFT', 'SUBMITTED', 10, NULL, '2026-11-23 05:51:38'),
(120, 46, NULL, 'DRAFT', 9, NULL, '2026-11-23 06:14:46'),
(121, 46, 'DRAFT', 'SUBMITTED', 9, NULL, '2026-11-23 06:14:46'),
(122, 46, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-11-23 06:21:18'),
(123, 45, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-11-26 13:09:12'),
(124, 44, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-11-26 13:31:45'),
(125, 43, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-11-26 13:32:15'),
(126, 41, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-11-26 13:36:14'),
(127, 47, NULL, 'DRAFT', 10, NULL, '2026-11-29 12:09:38'),
(128, 47, 'DRAFT', 'SUBMITTED', 10, NULL, '2026-11-30 03:12:50'),
(129, 48, NULL, 'DRAFT', 9, NULL, '2026-11-30 03:16:09'),
(130, 48, 'DRAFT', 'SUBMITTED', 9, NULL, '2026-11-30 03:16:09'),
(131, 49, NULL, 'DRAFT', 14, NULL, '2026-11-30 03:28:15'),
(132, 49, 'DRAFT', 'SUBMITTED', 14, NULL, '2026-11-30 03:28:15'),
(133, 50, NULL, 'DRAFT', 18, NULL, '2026-11-30 03:41:59'),
(134, 50, 'DRAFT', 'SUBMITTED', 18, NULL, '2026-11-30 03:42:00'),
(135, 51, NULL, 'DRAFT', 15, NULL, '2026-11-30 04:01:14'),
(136, 51, 'DRAFT', 'SUBMITTED', 15, NULL, '2026-11-30 04:01:14'),
(137, 52, NULL, 'DRAFT', 16, NULL, '2026-11-30 04:22:40'),
(138, 52, 'DRAFT', 'SUBMITTED', 16, NULL, '2026-11-30 04:22:40'),
(139, 53, NULL, 'DRAFT', 4, NULL, '2026-11-30 06:29:33'),
(140, 53, 'DRAFT', 'SUBMITTED', 4, NULL, '2026-11-30 06:29:33'),
(141, 54, NULL, 'DRAFT', 11, NULL, '2026-11-30 06:49:04'),
(142, 54, 'DRAFT', 'SUBMITTED', 11, NULL, '2026-11-30 06:49:04'),
(143, 55, NULL, 'DRAFT', 13, NULL, '2026-11-30 08:09:28'),
(144, 55, 'DRAFT', 'SUBMITTED', 13, NULL, '2026-11-30 08:09:28'),
(145, 52, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-12-03 02:37:50'),
(146, 55, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-12-03 03:50:34'),
(147, 36, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-12-07 03:46:39'),
(148, 56, NULL, 'DRAFT', 13, NULL, '2026-12-07 04:13:07'),
(149, 56, 'DRAFT', 'SUBMITTED', 13, NULL, '2026-12-07 04:13:07'),
(150, 57, NULL, 'DRAFT', 18, NULL, '2026-12-07 04:26:42'),
(151, 57, 'DRAFT', 'SUBMITTED', 18, NULL, '2026-12-07 04:26:42'),
(152, 58, NULL, 'DRAFT', 9, NULL, '2026-12-07 04:50:09'),
(153, 58, 'DRAFT', 'SUBMITTED', 9, NULL, '2026-12-07 04:50:09'),
(154, 59, NULL, 'DRAFT', 11, NULL, '2026-12-07 05:16:46'),
(155, 59, 'DRAFT', 'SUBMITTED', 11, NULL, '2026-12-07 05:16:46'),
(156, 60, NULL, 'DRAFT', 11, NULL, '2026-12-07 06:30:58'),
(157, 60, 'DRAFT', 'SUBMITTED', 11, NULL, '2026-12-07 06:30:58'),
(158, 61, NULL, 'DRAFT', 15, NULL, '2026-12-07 06:48:41'),
(159, 61, 'DRAFT', 'SUBMITTED', 15, NULL, '2026-12-07 06:48:41'),
(160, 62, NULL, 'DRAFT', 4, NULL, '2026-12-07 12:47:41'),
(161, 62, 'DRAFT', 'SUBMITTED', 4, NULL, '2026-12-07 12:47:41'),
(162, 63, NULL, 'DRAFT', 8, NULL, '2026-12-08 05:32:23'),
(163, 63, 'DRAFT', 'SUBMITTED', 8, NULL, '2026-12-08 05:32:23'),
(164, 60, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-12-10 04:09:49'),
(165, 64, NULL, 'DRAFT', 10, NULL, '2026-12-13 13:50:25'),
(166, 64, 'DRAFT', 'SUBMITTED', 10, NULL, '2026-12-14 01:29:22'),
(167, 65, NULL, 'DRAFT', 13, NULL, '2026-12-14 02:06:41'),
(168, 65, 'DRAFT', 'SUBMITTED', 13, NULL, '2026-12-14 02:06:41'),
(169, 66, NULL, 'DRAFT', 18, NULL, '2026-12-14 04:16:59'),
(170, 66, 'DRAFT', 'SUBMITTED', 18, NULL, '2026-12-14 04:16:59'),
(171, 67, NULL, 'DRAFT', 16, NULL, '2026-12-14 05:09:04'),
(172, 67, 'DRAFT', 'SUBMITTED', 16, NULL, '2026-12-14 05:09:04'),
(173, 68, NULL, 'DRAFT', 18, NULL, '2026-12-14 06:27:39'),
(174, 68, 'DRAFT', 'SUBMITTED', 18, NULL, '2026-12-14 06:27:39'),
(175, 69, NULL, 'DRAFT', 9, NULL, '2026-12-14 07:04:56'),
(176, 69, 'DRAFT', 'SUBMITTED', 9, NULL, '2026-12-14 07:43:24'),
(177, 70, NULL, 'DRAFT', 14, NULL, '2026-12-14 08:15:19'),
(178, 70, 'DRAFT', 'SUBMITTED', 14, NULL, '2026-12-14 08:15:19'),
(179, 64, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-12-18 08:50:58'),
(180, 65, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-12-18 08:51:59'),
(181, 63, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-12-18 08:59:02'),
(182, 66, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-12-18 09:09:18'),
(183, 68, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-12-18 09:09:43'),
(184, 67, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-12-18 09:11:02'),
(185, 69, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-12-18 09:13:19'),
(186, 70, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-12-18 09:14:21'),
(187, 71, NULL, 'DRAFT', 13, NULL, '2026-12-18 09:23:47'),
(188, 72, NULL, 'DRAFT', 11, NULL, '2026-12-18 10:10:56'),
(189, 72, 'DRAFT', 'SUBMITTED', 11, NULL, '2026-12-18 10:10:56'),
(190, 73, NULL, 'DRAFT', 6, NULL, '2026-12-19 09:32:14'),
(191, 71, 'DRAFT', 'SUBMITTED', 13, NULL, '2026-12-21 03:55:20'),
(192, 74, NULL, 'DRAFT', 9, NULL, '2026-12-21 04:02:51'),
(193, 74, 'DRAFT', 'SUBMITTED', 9, NULL, '2026-12-21 04:02:51'),
(194, 75, NULL, 'DRAFT', 10, NULL, '2026-12-21 04:23:19'),
(195, 75, 'DRAFT', 'SUBMITTED', 10, NULL, '2026-12-21 04:23:19'),
(196, 76, NULL, 'DRAFT', 13, NULL, '2026-12-21 04:25:03'),
(197, 76, 'DRAFT', 'SUBMITTED', 13, NULL, '2026-12-21 04:25:03'),
(198, 77, NULL, 'DRAFT', 15, NULL, '2026-12-21 05:18:17'),
(199, 77, 'DRAFT', 'SUBMITTED', 15, NULL, '2026-12-21 05:18:17'),
(200, 78, NULL, 'DRAFT', 4, NULL, '2026-12-21 05:31:45'),
(201, 79, NULL, 'DRAFT', 14, NULL, '2026-12-21 05:56:02'),
(202, 79, 'DRAFT', 'SUBMITTED', 14, NULL, '2026-12-21 05:56:02'),
(203, 80, NULL, 'DRAFT', 8, NULL, '2026-12-21 06:59:26'),
(204, 80, 'DRAFT', 'SUBMITTED', 8, NULL, '2026-12-21 06:59:26'),
(205, 81, NULL, 'DRAFT', 9, NULL, '2026-12-21 07:59:47'),
(206, 81, 'DRAFT', 'SUBMITTED', 9, NULL, '2026-12-21 07:59:47'),
(207, 73, 'DRAFT', 'SUBMITTED', 6, NULL, '2026-12-21 09:27:01'),
(208, 81, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-12-22 03:31:55'),
(209, 80, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-12-22 03:53:07'),
(210, 79, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-12-22 03:56:39'),
(211, 77, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-12-22 03:57:56'),
(212, 76, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-12-22 03:58:22'),
(213, 75, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-12-22 03:59:50'),
(214, 74, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-12-22 04:00:23'),
(215, 73, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-12-22 04:01:24'),
(216, 72, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-12-22 04:01:45'),
(217, 71, 'SUBMITTED', 'PROCESSED', 3, NULL, '2026-12-22 04:02:11');

-- --------------------------------------------------------

--
-- Table structure for table `receipts`
--

CREATE TABLE `receipts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `number` varchar(56) NOT NULL,
  `purchase_order_id` bigint(20) UNSIGNED NOT NULL,
  `store_id` bigint(20) UNSIGNED NOT NULL,
  `received_by` bigint(20) UNSIGNED NOT NULL,
  `received_at` timestamp NOT NULL,
  `notes` text DEFAULT NULL,
  `status` varchar(24) NOT NULL,
  `stock_applied_at` timestamp NULL DEFAULT NULL,
  `stock_applied_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `receipts`
--

INSERT INTO `receipts` (`id`, `number`, `purchase_order_id`, `store_id`, `received_by`, `received_at`, `notes`, `status`, `stock_applied_at`, `stock_applied_by`, `created_at`, `updated_at`) VALUES
(1, 'RCV/Kemang/2026/10/0001', 1, 3, 5, '2026-10-23 07:44:00', NULL, 'CONFIRMED', '2026-10-23 09:13:03', 5, '2026-10-23 09:13:03', '2026-10-23 09:13:03'),
(2, 'RCV/Kemang/2026/10/0002', 2, 3, 5, '2026-10-28 06:35:00', NULL, 'CONFIRMED', '2026-10-28 06:35:44', 5, '2026-10-28 06:35:44', '2026-10-28 06:35:44'),
(3, 'RCV/Kemang/2026/10/0003', 2, 3, 5, '2026-10-28 06:36:00', NULL, 'CONFIRMED', '2026-10-28 06:36:53', 5, '2026-10-28 06:36:53', '2026-10-28 06:36:53'),
(4, 'RCV/Kemang/2026/10/0004', 3, 3, 5, '2026-10-28 07:17:00', NULL, 'CONFIRMED', '2026-10-28 07:17:52', 5, '2026-10-28 07:17:52', '2026-10-28 07:17:52'),
(5, 'RCV/SC/2026/11/0001', 6, 4, 10, '2026-11-06 05:46:00', NULL, 'CONFIRMED', '2026-11-06 05:46:35', 10, '2026-11-06 05:46:35', '2026-11-06 05:46:35'),
(6, 'RCV/PS/2026/11/0001', 4, 6, 11, '2026-11-06 06:59:00', NULL, 'CONFIRMED', '2026-11-06 07:00:20', 11, '2026-11-06 07:00:20', '2026-11-06 07:00:20'),
(7, 'RCV/PP/2026/11/0001', 9, 2, 18, '2026-11-06 08:15:00', NULL, 'CONFIRMED', '2026-11-06 08:16:30', 18, '2026-11-06 08:16:30', '2026-11-06 08:16:30'),
(8, 'RCV/KOKAS/2026/11/0001', 7, 9, 13, '2026-11-06 08:10:00', NULL, 'CONFIRMED', '2026-11-06 08:18:03', 13, '2026-11-06 08:18:03', '2026-11-06 08:18:03'),
(9, 'RCV/PIM/2026/11/0001', 10, 5, 15, '2026-11-06 08:54:00', NULL, 'CONFIRMED', '2026-11-06 08:55:20', 15, '2026-11-06 08:55:20', '2026-11-06 08:55:20'),
(10, 'RCV/GI/2026/11/0001', 11, 13, 9, '2026-11-06 09:08:00', NULL, 'CONFIRMED', '2026-11-06 09:08:24', 9, '2026-11-06 09:08:24', '2026-11-06 09:08:24'),
(11, 'RCV/JPO/2026/11/0001', 5, 8, 16, '2026-11-06 11:03:00', NULL, 'CONFIRMED', '2026-11-06 12:16:19', 16, '2026-11-06 12:16:19', '2026-11-06 12:16:19'),
(12, 'RCV/PI/2026/11/0001', 8, 7, 14, '2026-11-12 07:11:00', NULL, 'CONFIRMED', '2026-11-12 07:11:24', 14, '2026-11-12 07:11:24', '2026-11-12 07:11:24'),
(13, 'RCV/PS/2026/11/0002', 15, 6, 11, '2026-11-14 03:28:00', NULL, 'CONFIRMED', '2026-11-14 03:29:03', 11, '2026-11-14 03:29:03', '2026-11-14 03:29:03'),
(14, 'RCV/PI/2026/11/0002', 12, 7, 14, '2026-11-14 04:28:00', NULL, 'CONFIRMED', '2026-11-14 04:30:52', 14, '2026-11-14 04:30:52', '2026-11-14 04:30:52'),
(15, 'RCV/PI/2026/11/0003', 12, 7, 14, '2026-11-14 04:30:00', NULL, 'CONFIRMED', '2026-11-14 04:33:56', 14, '2026-11-14 04:33:56', '2026-11-14 04:33:56'),
(16, 'RCV/KOKAS/2026/11/0002', 13, 9, 13, '2026-11-14 05:39:00', NULL, 'CONFIRMED', '2026-11-14 05:39:37', 13, '2026-11-14 05:39:37', '2026-11-14 05:39:37'),
(17, 'RCV/PIM/2026/11/0002', 16, 5, 15, '2026-11-14 06:47:00', NULL, 'CONFIRMED', '2026-11-14 06:49:47', 15, '2026-11-14 06:49:47', '2026-11-14 06:49:47'),
(18, 'RCV/PP/2026/11/0002', 14, 2, 18, '2026-11-14 07:59:00', NULL, 'CONFIRMED', '2026-11-14 08:03:15', 18, '2026-11-14 08:03:15', '2026-11-14 08:03:15'),
(19, 'RCV/PP/2026/11/0003', 23, 2, 18, '2026-11-14 08:07:00', NULL, 'CONFIRMED', '2026-11-14 08:08:10', 18, '2026-11-14 08:08:10', '2026-11-14 08:08:10'),
(20, 'RCV/SC/2026/11/0002', 22, 4, 10, '2026-11-15 04:50:00', NULL, 'CONFIRMED', '2026-11-15 04:50:45', 10, '2026-11-15 04:50:45', '2026-11-15 04:50:45'),
(21, 'RCV/SC/2026/11/0003', 17, 4, 10, '2026-11-13 04:51:00', NULL, 'CONFIRMED', '2026-11-15 04:51:39', 10, '2026-11-15 04:51:39', '2026-11-15 04:51:39'),
(22, 'RCV/PS/2026/11/0003', 27, 6, 11, '2026-11-20 08:35:00', NULL, 'CONFIRMED', '2026-11-20 08:35:35', 11, '2026-11-20 08:35:35', '2026-11-20 08:35:35'),
(23, 'RCV/PP/2026/11/0004', 29, 2, 18, '2026-11-20 08:35:00', NULL, 'CONFIRMED', '2026-11-20 08:36:30', 18, '2026-11-20 08:36:30', '2026-11-20 08:36:30'),
(24, 'RCV/KOKAS/2026/11/0003', 24, 9, 13, '2026-11-20 09:33:00', NULL, 'CONFIRMED', '2026-11-20 09:33:36', 13, '2026-11-20 09:33:36', '2026-11-20 09:33:36'),
(25, 'RCV/GI/2026/11/0002', 30, 13, 9, '2026-11-20 11:18:00', NULL, 'CONFIRMED', '2026-11-20 11:30:00', 9, '2026-11-20 11:30:00', '2026-11-20 11:30:00'),
(26, 'RCV/SC/2026/11/0004', 31, 4, 10, '2026-11-21 05:43:00', NULL, 'CONFIRMED', '2026-11-21 05:44:01', 10, '2026-11-21 05:44:01', '2026-11-21 05:44:01'),
(27, 'RCV/JPO/2026/11/0002', 21, 8, 16, '2026-11-21 08:19:00', NULL, 'CONFIRMED', '2026-11-21 08:19:32', 16, '2026-11-21 08:19:32', '2026-11-21 08:19:32'),
(28, 'RCV/JPO/2026/11/0003', 26, 8, 16, '2026-11-21 08:20:00', NULL, 'CONFIRMED', '2026-11-21 08:22:25', 16, '2026-11-21 08:22:25', '2026-11-21 08:22:25'),
(29, 'RCV/PIM/2026/11/0003', 28, 5, 15, '2026-11-21 09:23:00', NULL, 'CONFIRMED', '2026-11-21 09:25:24', 15, '2026-11-21 09:25:24', '2026-11-21 09:25:24'),
(30, 'RCV/MADE/2026/11/0001', 32, 10, 8, '2026-11-24 07:10:00', NULL, 'CONFIRMED', '2026-11-25 06:11:39', 8, '2026-11-25 06:11:39', '2026-11-25 06:11:39'),
(31, 'RCV/GI/2026/11/0003', 33, 13, 9, '2026-11-27 06:27:00', NULL, 'CONFIRMED', '2026-11-27 06:27:14', 9, '2026-11-27 06:27:14', '2026-11-27 06:27:14'),
(32, 'RCV/GI/2026/11/0004', 19, 13, 9, '2026-11-27 08:32:00', NULL, 'CONFIRMED', '2026-11-27 08:33:43', 9, '2026-11-27 08:33:43', '2026-11-27 08:33:43'),
(33, 'RCV/PI/2026/11/0004', 8, 7, 14, '2026-11-27 08:59:00', NULL, 'CONFIRMED', '2026-11-27 08:59:54', 14, '2026-11-27 08:59:54', '2026-11-27 08:59:54'),
(34, 'RCV/BIKU/2026/11/0001', 20, 12, 6, '2026-11-26 12:54:00', NULL, 'CONFIRMED', '2026-11-30 12:14:56', 6, '2026-11-30 12:14:56', '2026-11-30 12:14:56');

-- --------------------------------------------------------

--
-- Table structure for table `receipt_items`
--

CREATE TABLE `receipt_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `receipt_id` bigint(20) UNSIGNED NOT NULL,
  `purchase_order_item_id` bigint(20) UNSIGNED NOT NULL,
  `purchase_request_item_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ordered_quantity` bigint(20) UNSIGNED NOT NULL,
  `received_quantity` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `receipt_items`
--

INSERT INTO `receipt_items` (`id`, `receipt_id`, `purchase_order_item_id`, `purchase_request_item_id`, `ordered_quantity`, `received_quantity`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 1, 1, 1, '2026-10-23 09:13:03', '2026-10-23 09:13:03'),
(2, 1, 2, 2, 1, 1, '2026-10-23 09:13:03', '2026-10-23 09:13:03'),
(3, 1, 3, 3, 1, 1, '2026-10-23 09:13:03', '2026-10-23 09:13:03'),
(4, 2, 4, 4, 1, 1, '2026-10-28 06:35:44', '2026-10-28 06:35:44'),
(5, 2, 5, 5, 4, 3, '2026-10-28 06:35:44', '2026-10-28 06:35:44'),
(6, 3, 5, 5, 4, 1, '2026-10-28 06:36:53', '2026-10-28 06:36:53'),
(7, 4, 6, 6, 1, 1, '2026-10-28 07:17:52', '2026-10-28 07:17:52'),
(8, 5, 15, 61, 1, 1, '2026-11-06 05:46:35', '2026-11-06 05:46:35'),
(9, 5, 16, 62, 1, 1, '2026-11-06 05:46:35', '2026-11-06 05:46:35'),
(10, 6, 7, 27, 1, 1, '2026-11-06 07:00:20', '2026-11-06 07:00:20'),
(11, 6, 8, 28, 1, 1, '2026-11-06 07:00:20', '2026-11-06 07:00:20'),
(12, 6, 9, 29, 1, 1, '2026-11-06 07:00:20', '2026-11-06 07:00:20'),
(13, 6, 10, 30, 2, 2, '2026-11-06 07:00:20', '2026-11-06 07:00:20'),
(14, 6, 11, 31, 1, 1, '2026-11-06 07:00:20', '2026-11-06 07:00:20'),
(15, 7, 31, 72, 1, 1, '2026-11-06 08:16:30', '2026-11-06 08:16:30'),
(16, 7, 32, 73, 1, 1, '2026-11-06 08:16:30', '2026-11-06 08:16:30'),
(17, 7, 33, 75, 1, 1, '2026-11-06 08:16:30', '2026-11-06 08:16:30'),
(18, 7, 34, 76, 1, 1, '2026-11-06 08:16:30', '2026-11-06 08:16:30'),
(19, 8, 17, 44, 1, 1, '2026-11-06 08:18:03', '2026-11-06 08:18:03'),
(20, 8, 18, 45, 2, 2, '2026-11-06 08:18:03', '2026-11-06 08:18:03'),
(21, 8, 19, 47, 2, 2, '2026-11-06 08:18:03', '2026-11-06 08:18:03'),
(22, 8, 20, 48, 1, 1, '2026-11-06 08:18:03', '2026-11-06 08:18:03'),
(23, 8, 21, 49, 1, 1, '2026-11-06 08:18:03', '2026-11-06 08:18:03'),
(24, 8, 22, 50, 1, 1, '2026-11-06 08:18:03', '2026-11-06 08:18:03'),
(25, 8, 23, 51, 2, 2, '2026-11-06 08:18:03', '2026-11-06 08:18:03'),
(26, 8, 24, 52, 1, 1, '2026-11-06 08:18:03', '2026-11-06 08:18:03'),
(27, 9, 35, 79, 2, 2, '2026-11-06 08:55:20', '2026-11-06 08:55:20'),
(28, 9, 36, 81, 1, 1, '2026-11-06 08:55:20', '2026-11-06 08:55:20'),
(29, 9, 37, 82, 3, 3, '2026-11-06 08:55:20', '2026-11-06 08:55:20'),
(30, 9, 38, 83, 1, 1, '2026-11-06 08:55:20', '2026-11-06 08:55:20'),
(31, 9, 39, 84, 1, 1, '2026-11-06 08:55:20', '2026-11-06 08:55:20'),
(32, 9, 40, 85, 1, 1, '2026-11-06 08:55:20', '2026-11-06 08:55:20'),
(33, 9, 41, 87, 1, 1, '2026-11-06 08:55:20', '2026-11-06 08:55:20'),
(34, 10, 42, 89, 1, 1, '2026-11-06 09:08:24', '2026-11-06 09:08:24'),
(35, 10, 43, 91, 1, 1, '2026-11-06 09:08:24', '2026-11-06 09:08:24'),
(36, 10, 44, 93, 1, 1, '2026-11-06 09:08:24', '2026-11-06 09:08:24'),
(37, 10, 45, 95, 2, 2, '2026-11-06 09:08:24', '2026-11-06 09:08:24'),
(38, 10, 46, 96, 1, 1, '2026-11-06 09:08:24', '2026-11-06 09:08:24'),
(39, 11, 12, 55, 4, 4, '2026-11-06 12:16:19', '2026-11-06 12:16:19'),
(40, 11, 13, 56, 4, 4, '2026-11-06 12:16:19', '2026-11-06 12:16:19'),
(41, 11, 14, 57, 2, 1, '2026-11-06 12:16:19', '2026-11-06 12:16:19'),
(42, 12, 25, 65, 2, 1, '2026-11-12 07:11:24', '2026-11-12 07:11:24'),
(43, 12, 26, 66, 1, 1, '2026-11-12 07:11:24', '2026-11-12 07:11:24'),
(44, 12, 27, 68, 2, 2, '2026-11-12 07:11:24', '2026-11-12 07:11:24'),
(45, 12, 28, 69, 1, 1, '2026-11-12 07:11:24', '2026-11-12 07:11:24'),
(46, 12, 29, 70, 1, 1, '2026-11-12 07:11:24', '2026-11-12 07:11:24'),
(47, 12, 30, 71, 1, 1, '2026-11-12 07:11:24', '2026-11-12 07:11:24'),
(48, 13, 61, 123, 1, 1, '2026-11-14 03:29:03', '2026-11-14 03:29:03'),
(49, 13, 62, 124, 2, 2, '2026-11-14 03:29:03', '2026-11-14 03:29:03'),
(50, 14, 47, 111, 1, 1, '2026-11-14 04:30:52', '2026-11-14 04:30:52'),
(51, 15, 48, 112, 2, 2, '2026-11-14 04:33:56', '2026-11-14 04:33:56'),
(52, 15, 49, 114, 1, 1, '2026-11-14 04:33:56', '2026-11-14 04:33:56'),
(53, 15, 50, 115, 1, 1, '2026-11-14 04:33:56', '2026-11-14 04:33:56'),
(54, 15, 51, 109, 2, 2, '2026-11-14 04:33:56', '2026-11-14 04:33:56'),
(55, 15, 52, 110, 2, 2, '2026-11-14 04:33:56', '2026-11-14 04:33:56'),
(56, 16, 53, 138, 1, 1, '2026-11-14 05:39:37', '2026-11-14 05:39:37'),
(57, 16, 54, 135, 1, 1, '2026-11-14 05:39:37', '2026-11-14 05:39:37'),
(58, 16, 55, 136, 1, 1, '2026-11-14 05:39:37', '2026-11-14 05:39:37'),
(59, 16, 56, 137, 1, 1, '2026-11-14 05:39:37', '2026-11-14 05:39:37'),
(60, 17, 63, 125, 1, 1, '2026-11-14 06:49:47', '2026-11-14 06:49:47'),
(61, 17, 64, 126, 2, 2, '2026-11-14 06:49:47', '2026-11-14 06:49:47'),
(62, 17, 65, 127, 2, 2, '2026-11-14 06:49:47', '2026-11-14 06:49:47'),
(63, 17, 66, 128, 1, 1, '2026-11-14 06:49:47', '2026-11-14 06:49:47'),
(64, 17, 67, 129, 2, 2, '2026-11-14 06:49:47', '2026-11-14 06:49:47'),
(65, 17, 68, 130, 1, 1, '2026-11-14 06:49:47', '2026-11-14 06:49:47'),
(66, 18, 57, 121, 1, 1, '2026-11-14 08:03:15', '2026-11-14 08:03:15'),
(67, 18, 58, 122, 1, 1, '2026-11-14 08:03:15', '2026-11-14 08:03:15'),
(68, 18, 59, 119, 1, 1, '2026-11-14 08:03:15', '2026-11-14 08:03:15'),
(69, 18, 60, 120, 1, 1, '2026-11-14 08:03:15', '2026-11-14 08:03:15'),
(70, 19, 108, 77, 1, 1, '2026-11-14 08:08:10', '2026-11-14 08:08:10'),
(71, 20, 107, 63, 1, 1, '2026-11-15 04:50:45', '2026-11-15 04:50:45'),
(72, 21, 69, 134, 1, 1, '2026-11-15 04:51:39', '2026-11-15 04:51:39'),
(73, 21, 70, 131, 1, 1, '2026-11-15 04:51:39', '2026-11-15 04:51:39'),
(74, 21, 71, 132, 1, 1, '2026-11-15 04:51:39', '2026-11-15 04:51:39'),
(75, 21, 72, 133, 2, 2, '2026-11-15 04:51:39', '2026-11-15 04:51:39'),
(76, 22, 128, 215, 1, 1, '2026-11-20 08:35:35', '2026-11-20 08:35:35'),
(77, 22, 129, 216, 2, 2, '2026-11-20 08:35:35', '2026-11-20 08:35:35'),
(78, 22, 130, 217, 3, 3, '2026-11-20 08:35:35', '2026-11-20 08:35:35'),
(79, 22, 131, 218, 2, 2, '2026-11-20 08:35:35', '2026-11-20 08:35:35'),
(80, 22, 132, 219, 2, 2, '2026-11-20 08:35:35', '2026-11-20 08:35:35'),
(81, 22, 133, 220, 1, 1, '2026-11-20 08:35:35', '2026-11-20 08:35:35'),
(82, 23, 144, 236, 1, 1, '2026-11-20 08:36:30', '2026-11-20 08:36:30'),
(83, 23, 145, 237, 1, 1, '2026-11-20 08:36:30', '2026-11-20 08:36:30'),
(84, 23, 146, 238, 2, 2, '2026-11-20 08:36:30', '2026-11-20 08:36:30'),
(85, 23, 147, 232, 1, 1, '2026-11-20 08:36:30', '2026-11-20 08:36:30'),
(86, 23, 148, 233, 2, 2, '2026-11-20 08:36:30', '2026-11-20 08:36:30'),
(87, 23, 149, 234, 1, 1, '2026-11-20 08:36:30', '2026-11-20 08:36:30'),
(88, 23, 150, 235, 1, 1, '2026-11-20 08:36:30', '2026-11-20 08:36:30'),
(89, 24, 109, 211, 2, 2, '2026-11-20 09:33:36', '2026-11-20 09:33:36'),
(90, 24, 110, 212, 1, 1, '2026-11-20 09:33:36', '2026-11-20 09:33:36'),
(91, 24, 111, 213, 1, 1, '2026-11-20 09:33:36', '2026-11-20 09:33:36'),
(92, 24, 112, 214, 1, 1, '2026-11-20 09:33:36', '2026-11-20 09:33:36'),
(93, 25, 151, 239, 3, 1, '2026-11-20 11:30:00', '2026-11-20 11:30:00'),
(94, 25, 152, 240, 1, 1, '2026-11-20 11:30:00', '2026-11-20 11:30:00'),
(95, 25, 153, 241, 2, 2, '2026-11-20 11:30:00', '2026-11-20 11:30:00'),
(96, 25, 154, 242, 1, 1, '2026-11-20 11:30:00', '2026-11-20 11:30:00'),
(97, 25, 155, 243, 1, 1, '2026-11-20 11:30:00', '2026-11-20 11:30:00'),
(98, 25, 156, 244, 1, 1, '2026-11-20 11:30:00', '2026-11-20 11:30:00'),
(99, 25, 157, 245, 1, 1, '2026-11-20 11:30:00', '2026-11-20 11:30:00'),
(100, 25, 158, 247, 1, 1, '2026-11-20 11:30:00', '2026-11-20 11:30:00'),
(101, 26, 159, 253, 1, 1, '2026-11-21 05:44:01', '2026-11-21 05:44:01'),
(102, 26, 160, 254, 1, 1, '2026-11-21 05:44:01', '2026-11-21 05:44:01'),
(103, 26, 161, 255, 2, 2, '2026-11-21 05:44:01', '2026-11-21 05:44:01'),
(104, 26, 162, 250, 1, 1, '2026-11-21 05:44:01', '2026-11-21 05:44:01'),
(105, 26, 163, 251, 2, 2, '2026-11-21 05:44:01', '2026-11-21 05:44:01'),
(106, 26, 164, 252, 1, 1, '2026-11-21 05:44:01', '2026-11-21 05:44:01'),
(107, 27, 105, 58, 1, 1, '2026-11-21 08:19:32', '2026-11-21 08:19:32'),
(108, 27, 106, 59, 1, 1, '2026-11-21 08:19:32', '2026-11-21 08:19:32'),
(109, 28, 119, 207, 1, 1, '2026-11-21 08:22:25', '2026-11-21 08:22:25'),
(110, 28, 120, 209, 1, 1, '2026-11-21 08:22:25', '2026-11-21 08:22:25'),
(111, 28, 121, 210, 1, 1, '2026-11-21 08:22:25', '2026-11-21 08:22:25'),
(112, 28, 122, 201, 2, 1, '2026-11-21 08:22:25', '2026-11-21 08:22:25'),
(113, 28, 123, 202, 1, 1, '2026-11-21 08:22:25', '2026-11-21 08:22:25'),
(114, 28, 124, 203, 4, 4, '2026-11-21 08:22:25', '2026-11-21 08:22:25'),
(115, 28, 125, 204, 4, 1, '2026-11-21 08:22:25', '2026-11-21 08:22:25'),
(116, 28, 126, 205, 1, 1, '2026-11-21 08:22:25', '2026-11-21 08:22:25'),
(117, 28, 127, 206, 2, 2, '2026-11-21 08:22:25', '2026-11-21 08:22:25'),
(118, 29, 134, 221, 1, 1, '2026-11-21 09:25:24', '2026-11-21 09:25:24'),
(119, 29, 135, 222, 2, 1, '2026-11-21 09:25:24', '2026-11-21 09:25:24'),
(120, 29, 136, 223, 1, 1, '2026-11-21 09:25:24', '2026-11-21 09:25:24'),
(121, 29, 137, 224, 2, 2, '2026-11-21 09:25:24', '2026-11-21 09:25:24'),
(122, 29, 138, 225, 1, 1, '2026-11-21 09:25:24', '2026-11-21 09:25:24'),
(123, 29, 139, 226, 2, 2, '2026-11-21 09:25:24', '2026-11-21 09:25:24'),
(124, 29, 140, 227, 1, 1, '2026-11-21 09:25:24', '2026-11-21 09:25:24'),
(125, 29, 141, 228, 2, 2, '2026-11-21 09:25:24', '2026-11-21 09:25:24'),
(126, 29, 142, 229, 2, 2, '2026-11-21 09:25:24', '2026-11-21 09:25:24'),
(127, 29, 143, 230, 2, 2, '2026-11-21 09:25:24', '2026-11-21 09:25:24'),
(128, 30, 165, 266, 1, 1, '2026-11-25 06:11:39', '2026-11-25 06:11:39'),
(129, 30, 166, 267, 1, 1, '2026-11-25 06:11:39', '2026-11-25 06:11:39'),
(130, 30, 167, 256, 7, 7, '2026-11-25 06:11:39', '2026-11-25 06:11:39'),
(131, 30, 169, 258, 3, 3, '2026-11-25 06:11:39', '2026-11-25 06:11:39'),
(132, 30, 170, 259, 3, 3, '2026-11-25 06:11:39', '2026-11-25 06:11:39'),
(133, 30, 171, 260, 2, 2, '2026-11-25 06:11:39', '2026-11-25 06:11:39'),
(134, 30, 172, 261, 2, 1, '2026-11-25 06:11:39', '2026-11-25 06:11:39'),
(135, 31, 173, 388, 1, 1, '2026-11-27 06:27:14', '2026-11-27 06:27:14'),
(136, 32, 79, 148, 1, 1, '2026-11-27 08:33:43', '2026-11-27 08:33:43'),
(137, 32, 80, 149, 1, 1, '2026-11-27 08:33:43', '2026-11-27 08:33:43'),
(138, 32, 81, 150, 2, 2, '2026-11-27 08:33:43', '2026-11-27 08:33:43'),
(139, 32, 82, 151, 2, 2, '2026-11-27 08:33:43', '2026-11-27 08:33:43'),
(140, 32, 83, 152, 1, 1, '2026-11-27 08:33:43', '2026-11-27 08:33:43'),
(141, 32, 84, 153, 2, 2, '2026-11-27 08:33:43', '2026-11-27 08:33:43'),
(142, 32, 85, 154, 1, 1, '2026-11-27 08:33:43', '2026-11-27 08:33:43'),
(143, 32, 86, 155, 2, 2, '2026-11-27 08:33:43', '2026-11-27 08:33:43'),
(144, 32, 88, 157, 3, 3, '2026-11-27 08:33:43', '2026-11-27 08:33:43'),
(145, 32, 89, 158, 2, 2, '2026-11-27 08:33:43', '2026-11-27 08:33:43'),
(146, 32, 90, 159, 1, 1, '2026-11-27 08:33:43', '2026-11-27 08:33:43'),
(147, 32, 91, 160, 3, 3, '2026-11-27 08:33:43', '2026-11-27 08:33:43'),
(148, 32, 92, 161, 1, 1, '2026-11-27 08:33:43', '2026-11-27 08:33:43'),
(149, 33, 25, 65, 2, 1, '2026-11-27 08:59:54', '2026-11-27 08:59:54'),
(150, 34, 93, 189, 2, 2, '2026-11-30 12:14:56', '2026-11-30 12:14:56'),
(151, 34, 94, 176, 1, 1, '2026-11-30 12:14:56', '2026-11-30 12:14:56'),
(152, 34, 95, 177, 2, 2, '2026-11-30 12:14:56', '2026-11-30 12:14:56'),
(153, 34, 96, 178, 3, 3, '2026-11-30 12:14:56', '2026-11-30 12:14:56'),
(154, 34, 97, 179, 6, 6, '2026-11-30 12:14:56', '2026-11-30 12:14:56'),
(155, 34, 99, 181, 1, 1, '2026-11-30 12:14:56', '2026-11-30 12:14:56'),
(156, 34, 100, 182, 1, 1, '2026-11-30 12:14:56', '2026-11-30 12:14:56'),
(157, 34, 101, 183, 2, 2, '2026-11-30 12:14:56', '2026-11-30 12:14:56'),
(158, 34, 102, 184, 1, 1, '2026-11-30 12:14:56', '2026-11-30 12:14:56'),
(159, 34, 103, 185, 1, 1, '2026-11-30 12:14:56', '2026-11-30 12:14:56'),
(160, 34, 104, 186, 2, 2, '2026-11-30 12:14:56', '2026-11-30 12:14:56');

-- --------------------------------------------------------

--
-- Table structure for table `receipt_sequences`
--

CREATE TABLE `receipt_sequences` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `store_id` bigint(20) UNSIGNED NOT NULL,
  `period` varchar(7) NOT NULL,
  `last_number` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `receipt_sequences`
--

INSERT INTO `receipt_sequences` (`id`, `store_id`, `period`, `last_number`, `created_at`, `updated_at`) VALUES
(1, 3, '2026/10', 4, '2026-10-23 09:13:03', '2026-10-28 07:17:52'),
(5, 4, '2026/11', 4, '2026-11-06 05:46:35', '2026-11-21 05:44:01'),
(6, 6, '2026/11', 3, '2026-11-06 07:00:20', '2026-11-20 08:35:35'),
(7, 2, '2026/11', 4, '2026-11-06 08:16:30', '2026-11-20 08:36:30'),
(8, 9, '2026/11', 3, '2026-11-06 08:18:03', '2026-11-20 09:33:36'),
(9, 5, '2026/11', 3, '2026-11-06 08:55:20', '2026-11-21 09:25:24'),
(10, 13, '2026/11', 4, '2026-11-06 09:08:24', '2026-11-27 08:33:43'),
(11, 8, '2026/11', 3, '2026-11-06 12:16:19', '2026-11-21 08:22:25'),
(12, 7, '2026/11', 4, '2026-11-12 07:11:24', '2026-11-27 08:59:54'),
(30, 10, '2026/11', 1, '2026-11-25 06:11:39', '2026-11-25 06:11:39'),
(34, 12, '2026/11', 1, '2026-11-30 12:14:56', '2026-11-30 12:14:56');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('2juHkotLHCdCmSOBKYJw1NCGCRRxnR9GiThqFDna', NULL, '43.135.182.95', 'Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1', 'eyJfdG9rZW4iOiJZUTV3SFRxb2hUeWtGV3NMdERVd0Q1U3V3cFcybWpQMmtQSnphR0NtIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9wdXJjaGFzaW5nLXR1bG9sYS53ZWIuaWQiLCJyb3V0ZSI6ImhvbWUifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==', 1798038226),
('BZXwsGAsD1bXWPXY1iDfB8IShxy2p5bwq6nbNpzw', NULL, '103.165.141.249', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJKY1oyVk1kZkxsYm1VTDVodTlwZ0w3djBSQ21HRmpPUzFON2h4YUdDIiwidXJsIjp7ImludGVuZGVkIjoiaHR0cHM6XC9cL3B1cmNoYXNpbmctdHVsb2xhLndlYi5pZFwvY2VudHJhbFwvaW52ZW50b3J5In0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1798006457),
('d88ip7Dd7AeImTK7yv6ZxLE6ARLTid5Z6yLFNNWq', NULL, '170.106.180.153', 'Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1', 'eyJfdG9rZW4iOiJlU2dXdEZKNFZkd0JWWjVJaWM3VmNHd3FIb2IxOEJ3U3FJR0lZdUFBIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9wdXJjaGFzaW5nLXR1bG9sYS53ZWIuaWQiLCJyb3V0ZSI6ImhvbWUifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==', 1798013209),
('EuKsVGRdra0g3nI53kPwOzO9mBomECBFr9O3J8vE', 3, '103.52.69.21', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJqT3pFQ1FrTm1McXpXTGVQM3JBaHp1eVhpUWROMGEzRWcyeDNmbHFkIiwibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiOjMsIl9wcmV2aW91cyI6eyJ1cmwiOiJodHRwczpcL1wvcHVyY2hhc2luZy10dWxvbGEud2ViLmlkXC9jZW50cmFsXC91c2VycyIsInJvdXRlIjoiY2VudHJhbC51c2Vycy5pbmRleCJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1798040172),
('gGoOf5OBZmF1AQlNm5Xyk21f6MoDUOEsakQ31qY8', 3, '125.164.95.13', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJrRkF1S3RYTU9Rb0VDb083UWJtVk9xWHc5dml2bkdiUURmMVZhSXl0IiwidXJsIjpbXSwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9wdXJjaGFzaW5nLXR1bG9sYS53ZWIuaWRcL2NlbnRyYWxcL2JhbmstcmVxdWVzdHMiLCJyb3V0ZSI6ImNlbnRyYWwuYmFuay1yZXF1ZXN0cy5pbmRleCJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX0sImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjozLCJwYXNzd29yZF9oYXNoX3dlYiI6IjU0MDJlYjE2M2Y2YTNkZjdjNjMzNzY5MzkyNTRjNWUxOTI0NTA4ZTkzYjg3NDhlNWYxMjUzMzFjYjFlNjY2NjYifQ==', 1798018865),
('gnX1JRmNOZvtDaJ8HuvponaL8sh2SZ4WeCR9s0qT', 3, '103.165.141.249', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJHRTdNd2drZko1TExlVzNscGxHY1dkNGhaQVZTS2tjNEY4YU96eHVwIiwibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiOjMsIl9wcmV2aW91cyI6eyJ1cmwiOiJodHRwczpcL1wvcHVyY2hhc2luZy10dWxvbGEud2ViLmlkXC9jZW50cmFsXC91c2VycyIsInJvdXRlIjoiY2VudHJhbC51c2Vycy5pbmRleCJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1798031074),
('kbp7Ag48DRcXbFoZkl2Xhj3Ux6XhWYEjTkjhSaky', NULL, '43.154.140.188', 'Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1', 'eyJfdG9rZW4iOiJiVWE0cW05eVU2VGJXenU2ZENlQUJYdDhUNGl2TjZxdzhhejdnVmVXIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC93d3cucHVyY2hhc2luZy10dWxvbGEud2ViLmlkIiwicm91dGUiOiJob21lIn0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1798038920),
('P1DzdUJO6f9dOXFGXuGUZ0eIsM5GViQ72KnbAVLj', 4, '103.165.141.249', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJ5MTU3ZXZvTzE2c2xmVXI2V0FvczZBMVFmNlFvR3dJNmtGSUxzSFI5IiwidXJsIjpbXSwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9wdXJjaGFzaW5nLXR1bG9sYS53ZWIuaWRcL3N0b3JlXC9kYXNoYm9hcmQiLCJyb3V0ZSI6InN0b3JlLmRhc2hib2FyZCJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX0sImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjo0LCJwYXNzd29yZF9oYXNoX3dlYiI6IjU3MzIyYTYwYzU5ZmM1YWI0NDhmODVjODU2ZTc0Nzc4OWQzN2MwNmM2ZTZmODZhYTA4YTcxYTM3MGY1ZGE4NjEifQ==', 1798031024),
('Pf3QR9egJNSlkRFJAgbkmuTFwHpuNkRHyYDaazu3', NULL, '43.153.26.165', 'Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1', 'eyJfdG9rZW4iOiIxZEZXWXlJcEw0RFd5aTVUSFY1d2JDOEI2Q1llYlYzYmEyUG53Sm1PIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9wdXJjaGFzaW5nLXR1bG9sYS53ZWIuaWQiLCJyb3V0ZSI6ImhvbWUifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==', 1798002821),
('ulYaeKKiP4TBKF3l55YmnP4dXCLk3h7RsVKKKlaS', 3, '103.165.141.249', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJ6NmdUa2tJZHUxa1F0bGVOZXl2TmdVRVFkSU9GTk5EMVRSbHo5UGo2IiwidXJsIjpbXSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI6MywicGFzc3dvcmRfaGFzaF93ZWIiOiI1NDAyZWIxNjNmNmEzZGY3YzYzMzc2OTM5MjU0YzVlMTkyNDUwOGU5M2I4NzQ4ZTVmMTI1MzMxY2IxZTY2NjY2IiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9wdXJjaGFzaW5nLXR1bG9sYS53ZWIuaWRcL3JlcXVlc3QtaXRlbXNcLzU3OFwvc2FtcGxlLWltYWdlIiwicm91dGUiOiJyZXF1ZXN0LWl0ZW1zLnNhbXBsZS1pbWFnZSJ9fQ==', 1798006700),
('v0rVRXg6IcF9kdN0IeXKvnsEBh4AIW7Jt2NVjofJ', NULL, '43.157.67.70', 'Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1', 'eyJfdG9rZW4iOiJ6aWtxcFp6YTNxc0VVVU9UdzdMWEx2N0Y1NlV4MEV3bTFBRVNKd3hYIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC93d3cucHVyY2hhc2luZy10dWxvbGEud2ViLmlkIiwicm91dGUiOiJob21lIn0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1798013935),
('WUc0HscThZTU5rekHrqgoxN2Fknkkm603R0hMZbh', NULL, '43.131.26.226', 'Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1', 'eyJfdG9rZW4iOiJ1aWd2OGJxVXR3MXNTYmZJSkM3cGF4aGg4NDdCOHJ3T3FHNXNqZGtnIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9wdXJjaGFzaW5nLXR1bG9sYS53ZWIuaWQiLCJyb3V0ZSI6ImhvbWUifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==', 1798012642),
('xbL2UF4OkAvg7YmugYGA0jhtSNX6qezKqPGrD8SW', 13, '103.24.104.178', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJDNUZhOUZJTWFuZjI0dlhDQVpTb2lDOWx3eWNYWlk4NGVQZDI0Q2hEIiwibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiOjEzLCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cHM6XC9cL3B1cmNoYXNpbmctdHVsb2xhLndlYi5pZFwvc3RvcmVcL2Rhc2hib2FyZCIsInJvdXRlIjoic3RvcmUuZGFzaGJvYXJkIn0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1798018470),
('YEGOPs8hRZgOI1Kr27SHVJKN1scaW5Mz8skhybpJ', NULL, '103.253.115.193', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJLZElKaWd0VlVTOGc5SUNTVUpXSEtkaW1CNFVCd3U2aEJSSWYxQnp6IiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9wdXJjaGFzaW5nLXR1bG9sYS53ZWIuaWRcL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1798003507),
('YIfVHQXwtHAREemjojeDeLLmE3kmC66PXN3QOgIw', NULL, '103.165.141.249', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJiMUlySVp0dlJjWlpoZlQ5QkFSVGRYcUtSdDFxWkF3dnFEZlF0ekNrIiwidXJsIjp7ImludGVuZGVkIjoiaHR0cHM6XC9cL3B1cmNoYXNpbmctdHVsb2xhLndlYi5pZFwvY2VudHJhbFwvYmFuay1yZXF1ZXN0cyJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1798006457),
('YMYwNtTg9Y4stuI5IMiJn7qUjCfFXcC1RELE2FEQ', NULL, '161.120.175.173', 'Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1', 'eyJfdG9rZW4iOiJCOFMxSUMxOUpTYk9vaTNQaER5MnJ4WEc1cUYzeERHQzFZRG9uZVhmIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9wdXJjaGFzaW5nLXR1bG9sYS53ZWIuaWQiLCJyb3V0ZSI6ImhvbWUifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==', 1798020260);

-- --------------------------------------------------------

--
-- Table structure for table `stock_batches`
--

CREATE TABLE `stock_batches` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `batch_number` varchar(64) NOT NULL,
  `store_id` bigint(20) UNSIGNED NOT NULL,
  `movement_type` varchar(32) NOT NULL,
  `reason` varchar(255) NOT NULL,
  `notes` text DEFAULT NULL,
  `supplier_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `item_count` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `total_quantity` bigint(20) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `stock_batches`
--

INSERT INTO `stock_batches` (`id`, `batch_number`, `store_id`, `movement_type`, `reason`, `notes`, `supplier_id`, `created_by`, `item_count`, `total_quantity`, `created_at`, `updated_at`) VALUES
(1, 'STK-20261016-0001', 1, 'CORRECTION', 'Test', NULL, NULL, 1, 1, 1, '2026-10-16 07:26:36', '2026-10-16 07:26:36'),
(2, 'STK-20261019-0001', 1, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, NULL, 3, 24, 138, '2026-10-19 03:03:11', '2026-10-19 03:03:11'),
(3, 'STK-20261019-0002', 1, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, NULL, 3, 31, 146, '2026-10-19 04:08:03', '2026-10-19 04:08:04'),
(4, 'STK-20261019-0003', 1, 'MANUAL_UPDATE', 'Pembaharuan', NULL, NULL, 3, 1, 10, '2026-10-19 05:03:53', '2026-10-19 05:03:53'),
(5, 'STK-20261019-0004', 1, 'MANUAL_UPDATE', 'Pembaharuan', NULL, NULL, 3, 1, 10, '2026-10-19 05:03:53', '2026-10-19 05:03:53'),
(6, 'STK-20261019-0005', 1, 'OPENING_BALANCE', 'Stok awal', NULL, NULL, 3, 1, 36, '2026-10-19 05:06:59', '2026-10-19 05:06:59'),
(7, 'STK-20261019-0006', 1, 'OPENING_BALANCE', 'Stok awal', NULL, NULL, 3, 1, 36, '2026-10-19 05:07:01', '2026-10-19 05:07:01'),
(8, 'STK-20261019-0007', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 1, '2026-10-19 07:24:21', '2026-10-19 07:24:21'),
(9, 'STK-20261019-0008', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 12, '2026-10-19 07:43:13', '2026-10-19 07:43:13'),
(10, 'STK-20261019-0009', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 5, '2026-10-19 09:55:00', '2026-10-19 09:55:00'),
(11, 'STK-20261019-0010', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 5, '2026-10-19 10:00:24', '2026-10-19 10:00:24'),
(12, 'STK-20261019-0011', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 32, '2026-10-19 10:05:39', '2026-10-19 10:05:39'),
(13, 'STK-20261023-0001', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 0, '2026-10-23 02:51:10', '2026-10-23 02:51:10'),
(14, 'STK-20261023-0002', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 0, '2026-10-23 02:51:49', '2026-10-23 02:51:49'),
(15, 'STK-20261023-0003', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 8, '2026-10-23 02:52:10', '2026-10-23 02:52:10'),
(16, 'STK-20261023-0004', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 0, '2026-10-23 02:52:33', '2026-10-23 02:52:33'),
(17, 'STK-20261023-0005', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 0, '2026-10-23 02:53:27', '2026-10-23 02:53:27'),
(18, 'STK-20261023-0006', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 4, '2026-10-23 02:53:43', '2026-10-23 02:53:43'),
(19, 'STK-20261023-0007', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 1, '2026-10-23 02:54:01', '2026-10-23 02:54:01'),
(20, 'STK-20261023-0008', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 3, '2026-10-23 02:54:42', '2026-10-23 02:54:42'),
(21, 'STK-20261023-0009', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 4, '2026-10-23 02:54:54', '2026-10-23 02:54:54'),
(22, 'STK-20261023-0010', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 0, '2026-10-23 02:55:25', '2026-10-23 02:55:25'),
(23, 'STK-20261023-0011', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 3, '2026-10-23 02:56:00', '2026-10-23 02:56:00'),
(24, 'STK-20261023-0012', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 4, '2026-10-23 02:56:17', '2026-10-23 02:56:17'),
(25, 'STK-20261023-0013', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 0, '2026-10-23 02:56:30', '2026-10-23 02:56:30'),
(26, 'STK-20261023-0014', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 3, '2026-10-23 02:56:49', '2026-10-23 02:56:49'),
(27, 'STK-20261023-0015', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 2, '2026-10-23 02:57:01', '2026-10-23 02:57:01'),
(28, 'STK-20261023-0016', 1, 'OPENING_BALANCE', 'Stok awal', NULL, NULL, 3, 1, 19, '2026-10-23 03:07:37', '2026-10-23 03:07:37'),
(29, 'STK-20261023-0017', 1, 'OPENING_BALANCE', 'Stok awal', NULL, NULL, 3, 1, 50, '2026-10-23 03:09:23', '2026-10-23 03:09:23'),
(30, 'STK-20261023-0018', 1, 'OPENING_BALANCE', 'Stok awal', NULL, NULL, 3, 1, 25, '2026-10-23 03:14:57', '2026-10-23 03:14:57'),
(31, 'STK-20261023-0019', 1, 'OPENING_BALANCE', 'Stok awal', NULL, NULL, 3, 1, 4, '2026-10-23 03:16:31', '2026-10-23 03:16:31'),
(32, 'STK-20261023-0020', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 5, '2026-10-23 04:21:13', '2026-10-23 04:21:13'),
(33, 'STK-20261023-0021', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 2, '2026-10-23 04:21:33', '2026-10-23 04:21:33'),
(34, 'STK-20261023-0022', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 6, '2026-10-23 04:21:48', '2026-10-23 04:21:48'),
(35, 'STK-20261023-0023', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 5, '2026-10-23 04:22:32', '2026-10-23 04:22:32'),
(36, 'STK-20261023-0024', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 5, '2026-10-23 04:22:32', '2026-10-23 04:22:32'),
(37, 'STK-20261023-0025', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 1, '2026-10-23 04:22:56', '2026-10-23 04:22:56'),
(38, 'STK-20261023-0026', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 3, '2026-10-23 04:24:03', '2026-10-23 04:24:03'),
(39, 'STK-20261023-0027', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 1, '2026-10-23 04:24:29', '2026-10-23 04:24:29'),
(40, 'STK-20261023-0028', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 8, '2026-10-23 04:25:28', '2026-10-23 04:25:28'),
(41, 'STK-20261023-0029', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 0, '2026-10-23 04:25:50', '2026-10-23 04:25:50'),
(42, 'STK-20261023-0030', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 3, '2026-10-23 04:26:16', '2026-10-23 04:26:16'),
(43, 'STK-20261023-0031', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 3, '2026-10-23 04:26:17', '2026-10-23 04:26:17'),
(44, 'STK-20261023-0032', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 20, '2026-10-23 04:27:09', '2026-10-23 04:27:09'),
(45, 'STK-20261023-0033', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 9, '2026-10-23 04:27:32', '2026-10-23 04:27:32'),
(46, 'STK-20261023-0034', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 1, '2026-10-23 04:35:11', '2026-10-23 04:35:11'),
(47, 'STK-20261023-0035', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 3, '2026-10-23 06:35:51', '2026-10-23 06:35:51'),
(48, 'STK-20261026-0001', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 30, '2026-10-26 07:02:47', '2026-10-26 07:02:47'),
(49, 'STK-20261030-0001', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 1, '2026-10-30 06:28:32', '2026-10-30 06:28:32'),
(50, 'STK-20261030-0002', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 1, '2026-10-30 06:28:33', '2026-10-30 06:28:33'),
(51, 'STK-20261030-0003', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 4, '2026-10-30 06:42:19', '2026-10-30 06:42:19'),
(52, 'STK-20261030-0004', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 4, '2026-10-30 06:42:20', '2026-10-30 06:42:20'),
(53, 'STK-20261030-0005', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 0, '2026-10-30 06:42:49', '2026-10-30 06:42:49'),
(54, 'STK-20261030-0006', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 0, '2026-10-30 06:42:50', '2026-10-30 06:42:50'),
(55, 'STK-20261030-0007', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 0, '2026-10-30 06:42:51', '2026-10-30 06:42:51'),
(56, 'STK-20261030-0008', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 0, '2026-10-30 06:42:52', '2026-10-30 06:42:52'),
(57, 'STK-20261030-0009', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 18, '2026-10-30 06:43:17', '2026-10-30 06:43:17'),
(58, 'STK-20261030-0010', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 0, '2026-10-30 06:43:36', '2026-10-30 06:43:36'),
(59, 'STK-20261030-0011', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 0, '2026-10-30 06:43:37', '2026-10-30 06:43:37'),
(60, 'STK-20261030-0012', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 0, '2026-10-30 06:43:37', '2026-10-30 06:43:37'),
(61, 'STK-20261030-0013', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 0, '2026-10-30 06:43:39', '2026-10-30 06:43:39'),
(62, 'STK-20261030-0014', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 0, '2026-10-30 06:43:40', '2026-10-30 06:43:40'),
(63, 'STK-20261030-0015', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 0, '2026-10-30 06:43:41', '2026-10-30 06:43:41'),
(64, 'STK-20261030-0016', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 1, '2026-10-30 06:43:57', '2026-10-30 06:43:57'),
(65, 'STK-20261030-0017', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 1, '2026-10-30 06:43:58', '2026-10-30 06:43:58'),
(66, 'STK-20261030-0018', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 3, '2026-10-30 06:44:12', '2026-10-30 06:44:12'),
(67, 'STK-20261030-0019', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 1, '2026-10-30 06:44:42', '2026-10-30 06:44:42'),
(68, 'STK-20261030-0020', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 6, '2026-10-30 06:45:39', '2026-10-30 06:45:39'),
(69, 'STK-20261030-0021', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 15, '2026-10-30 06:46:50', '2026-10-30 06:46:50'),
(70, 'STK-20261030-0022', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 8, '2026-10-30 06:47:52', '2026-10-30 06:47:52'),
(71, 'STK-20261030-0023', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 1, '2026-10-30 06:53:07', '2026-10-30 06:53:07'),
(72, 'STK-20261030-0024', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 24, '2026-10-30 06:54:42', '2026-10-30 06:54:42'),
(73, 'STK-20261030-0025', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 0, '2026-10-30 08:03:25', '2026-10-30 08:03:25'),
(74, 'STK-20261030-0026', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 1, '2026-10-30 08:03:44', '2026-10-30 08:03:44'),
(75, 'STK-20261030-0027', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 1, '2026-10-30 08:03:45', '2026-10-30 08:03:45'),
(76, 'STK-20261030-0028', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 1, '2026-10-30 08:03:46', '2026-10-30 08:03:46'),
(77, 'STK-20261030-0029', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 1, '2026-10-30 08:03:47', '2026-10-30 08:03:47'),
(78, 'STK-20261030-0030', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 0, '2026-10-30 08:04:01', '2026-10-30 08:04:01'),
(79, 'STK-20261030-0031', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 0, '2026-10-30 08:04:22', '2026-10-30 08:04:22'),
(80, 'STK-20261030-0032', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 3, '2026-10-30 08:06:00', '2026-10-30 08:06:00'),
(81, 'STK-20261030-0033', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 1, '2026-10-30 08:06:49', '2026-10-30 08:06:49'),
(82, 'STK-20261030-0034', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 21, '2026-10-30 08:07:29', '2026-10-30 08:07:29'),
(83, 'STK-20261030-0035', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 34, '2026-10-30 08:07:51', '2026-10-30 08:07:51'),
(84, 'STK-20261030-0036', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 6, '2026-10-30 08:08:11', '2026-10-30 08:08:11'),
(85, 'STK-20261030-0037', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 6, '2026-10-30 08:08:40', '2026-10-30 08:08:40'),
(86, 'STK-20261030-0038', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 3, '2026-10-30 08:09:27', '2026-10-30 08:09:27'),
(87, 'STK-20261030-0039', 1, 'CORRECTION', 'Stok awal', NULL, NULL, 3, 1, 3, '2026-10-30 08:09:29', '2026-10-30 08:09:29'),
(88, 'STK-20261109-0001', 1, 'OTHER', 'Stok Nov 26', NULL, NULL, 3, 1, 22, '2026-11-09 03:52:38', '2026-11-09 03:52:38'),
(89, 'STK-20261109-0002', 1, 'CORRECTION', 'Stok Nov 26', NULL, NULL, 3, 1, 3, '2026-11-09 03:53:13', '2026-11-09 03:53:13'),
(90, 'STK-20261109-0003', 1, 'CORRECTION', 'Stok Nov 26', NULL, NULL, 3, 1, 3, '2026-11-09 03:55:51', '2026-11-09 03:55:51'),
(91, 'STK-20261109-0004', 1, 'CORRECTION', 'Stok Nov 26', NULL, NULL, 3, 1, 3, '2026-11-09 03:55:51', '2026-11-09 03:55:51'),
(92, 'STK-20261109-0005', 1, 'CORRECTION', 'Stok Nov 26', NULL, NULL, 3, 1, 2, '2026-11-09 03:56:07', '2026-11-09 03:56:07'),
(93, 'STK-20261109-0006', 1, 'CORRECTION', 'Stok Nov 26', NULL, NULL, 3, 1, 25, '2026-11-09 03:56:45', '2026-11-09 03:56:45'),
(94, 'STK-20261109-0007', 1, 'CORRECTION', 'Stok Nov 26', NULL, NULL, 3, 1, 22, '2026-11-09 03:57:21', '2026-11-09 03:57:21'),
(95, 'STK-20261109-0008', 1, 'MANUAL_UPDATE', 'Stok Nov 26', NULL, NULL, 3, 1, 60, '2026-11-09 04:02:37', '2026-11-09 04:02:37'),
(96, 'STK-20261109-0009', 1, 'CORRECTION', 'Stok Nov 26', NULL, NULL, 3, 1, 11, '2026-11-09 04:03:14', '2026-11-09 04:03:14'),
(97, 'STK-20261109-0010', 1, 'CORRECTION', 'Stok Nov 26', NULL, NULL, 3, 1, 9, '2026-11-09 04:03:56', '2026-11-09 04:03:56'),
(98, 'STK-20261109-0011', 1, 'CORRECTION', 'Stok Nov 26', NULL, NULL, 3, 1, 8, '2026-11-09 04:04:54', '2026-11-09 04:04:54'),
(99, 'STK-20261109-0012', 1, 'CORRECTION', 'Stok Nov 26', NULL, NULL, 3, 1, 8, '2026-11-09 04:04:55', '2026-11-09 04:04:55'),
(100, 'STK-20261109-0013', 1, 'CORRECTION', 'Stok Nov 26', NULL, NULL, 3, 1, 6, '2026-11-09 04:05:35', '2026-11-09 04:05:35'),
(101, 'STK-20261109-0014', 1, 'CORRECTION', 'Stok Nov 26', NULL, NULL, 3, 1, 5, '2026-11-09 04:06:03', '2026-11-09 04:06:03'),
(102, 'STK-20261109-0015', 1, 'CORRECTION', 'Stok Nov 26', NULL, NULL, 3, 1, 12, '2026-11-09 04:06:44', '2026-11-09 04:06:44'),
(103, 'STK-20261109-0016', 1, 'CORRECTION', 'Stok Nov 26', NULL, NULL, 3, 1, 12, '2026-11-09 04:07:17', '2026-11-09 04:07:17'),
(104, 'STK-20261109-0017', 1, 'CORRECTION', 'Stok Nov 26', NULL, NULL, 3, 1, 12, '2026-11-09 04:07:32', '2026-11-09 04:07:32'),
(105, 'STK-20261109-0018', 1, 'CORRECTION', 'Stok Nov 26', NULL, NULL, 3, 1, 12, '2026-11-09 04:07:43', '2026-11-09 04:07:43'),
(106, 'STK-20261109-0019', 1, 'CORRECTION', 'Stok Nov 26', NULL, NULL, 3, 1, 12, '2026-11-09 04:10:26', '2026-11-09 04:10:26'),
(107, 'STK-20261109-0020', 1, 'CORRECTION', 'Stok Nov 26', NULL, NULL, 3, 1, 9, '2026-11-09 04:10:47', '2026-11-09 04:10:47'),
(108, 'STK-20261109-0021', 1, 'CORRECTION', 'Stok Nov 26', NULL, NULL, 3, 1, 6, '2026-11-09 04:11:16', '2026-11-09 04:11:16'),
(109, 'STK-20261109-0022', 1, 'CORRECTION', 'Stok Nov 26', NULL, NULL, 3, 1, 12, '2026-11-09 04:11:43', '2026-11-09 04:11:43'),
(110, 'STK-20261109-0023', 1, 'CORRECTION', 'Stok Nov 26', NULL, NULL, 3, 1, 7, '2026-11-09 04:13:46', '2026-11-09 04:13:46'),
(111, 'STK-20261109-0024', 1, 'CORRECTION', 'Stok Nov 26', NULL, NULL, 3, 1, 4, '2026-11-09 04:14:17', '2026-11-09 04:14:17'),
(112, 'STK-20261109-0025', 1, 'CORRECTION', 'Stok Nov 26', NULL, NULL, 3, 1, 12, '2026-11-09 04:14:31', '2026-11-09 04:14:31'),
(113, 'STK-20261109-0026', 1, 'CORRECTION', 'Stok Nov 26', NULL, NULL, 3, 1, 12, '2026-11-09 04:14:49', '2026-11-09 04:14:49'),
(114, 'STK-20261109-0027', 1, 'CORRECTION', 'Stok Nov 26', NULL, NULL, 3, 1, 7, '2026-11-09 04:15:04', '2026-11-09 04:15:04'),
(115, 'STK-20261109-0028', 1, 'CORRECTION', 'Stok Nov 26', NULL, NULL, 3, 1, 12, '2026-11-09 04:15:18', '2026-11-09 04:15:18'),
(116, 'STK-20261109-0029', 1, 'CORRECTION', 'Stok Nov 26', NULL, NULL, 3, 1, 28, '2026-11-09 04:16:11', '2026-11-09 04:16:11'),
(117, 'STK-20261109-0030', 1, 'CORRECTION', 'Stok Nov 26', NULL, NULL, 3, 1, 2, '2026-11-09 04:16:31', '2026-11-09 04:16:31'),
(118, 'STK-20261109-0031', 1, 'CORRECTION', 'Stok Nov 26', NULL, NULL, 3, 1, 6, '2026-11-09 04:16:56', '2026-11-09 04:16:56'),
(119, 'STK-20261109-0032', 1, 'CORRECTION', 'Stok Nov 26', NULL, NULL, 3, 1, 6, '2026-11-09 04:16:56', '2026-11-09 04:16:56'),
(120, 'STK-20261109-0033', 1, 'CORRECTION', 'Stok Nov 26', NULL, NULL, 3, 1, 7, '2026-11-09 04:17:07', '2026-11-09 04:17:07'),
(121, 'STK-20261109-0034', 1, 'CORRECTION', 'Stok Nov 26', NULL, NULL, 3, 1, 7, '2026-11-09 04:18:02', '2026-11-09 04:18:02'),
(122, 'STK-20261109-0035', 1, 'CORRECTION', 'Stok Nov 26', NULL, NULL, 3, 1, 5, '2026-11-09 04:18:20', '2026-11-09 04:18:20'),
(123, 'STK-20261109-0036', 1, 'CORRECTION', 'Stok Nov 26', NULL, NULL, 3, 1, 12, '2026-11-09 04:18:32', '2026-11-09 04:18:32'),
(124, 'STK-20261115-0001', 1, 'CORRECTION', 'penyesuaian', NULL, NULL, 3, 1, 10, '2026-11-15 04:12:48', '2026-11-15 04:12:48'),
(125, 'STK-20261115-0002', 1, 'CORRECTION', 'penyesuaian', NULL, NULL, 3, 1, 10, '2026-11-15 04:12:49', '2026-11-15 04:12:49'),
(126, 'STK-20261123-0001', 1, 'CORRECTION', 'koreksi fisik', NULL, NULL, 3, 1, 3, '2026-11-23 06:12:37', '2026-11-23 06:12:37'),
(127, 'STK-20261123-0002', 1, 'CORRECTION', 'koreksi fisik', NULL, NULL, 3, 1, 18, '2026-11-23 06:13:04', '2026-11-23 06:13:04'),
(128, 'STK-20261123-0003', 1, 'CORRECTION', 'koreksi fisik', NULL, NULL, 3, 1, 1, '2026-11-23 06:13:35', '2026-11-23 06:13:35'),
(129, 'STK-20261207-0001', 1, 'OTHER', 'Tambah stok', 'Tambah stok', NULL, 3, 1, 10, '2026-12-07 04:09:18', '2026-12-07 04:09:18'),
(130, 'STK-20261207-0002', 1, 'OTHER', 'Tambah stok', NULL, NULL, 3, 1, 5, '2026-12-07 06:28:49', '2026-12-07 06:28:49'),
(131, 'STK-20261214-0001', 1, 'CORRECTION', 'Tambah stok', NULL, NULL, 3, 1, 20, '2026-12-14 10:47:54', '2026-12-14 10:47:54'),
(132, 'STK-20261218-0001', 1, 'CORRECTION', 'Tambah stok', NULL, NULL, 3, 1, 4, '2026-12-18 03:18:16', '2026-12-18 03:18:16'),
(133, 'STK-20261218-0002', 1, 'CORRECTION', 't', NULL, NULL, 3, 1, 5, '2026-12-18 03:19:16', '2026-12-18 03:19:16'),
(134, 'STK-20261218-0003', 1, 'CORRECTION', 'Tambah stok', NULL, NULL, 3, 1, 25, '2026-12-18 03:21:47', '2026-12-18 03:21:47'),
(135, 'STK-20261218-0004', 1, 'CORRECTION', 'Tambah stok', NULL, NULL, 3, 1, 32, '2026-12-18 03:22:19', '2026-12-18 03:22:19'),
(136, 'STK-20261218-0005', 1, 'CORRECTION', 'Tambah stok', NULL, NULL, 3, 1, 12, '2026-12-18 03:22:54', '2026-12-18 03:22:54'),
(137, 'STK-20261218-0006', 1, 'CORRECTION', 'Tambah stok', NULL, NULL, 3, 1, 10, '2026-12-18 03:23:17', '2026-12-18 03:23:17'),
(138, 'STK-20261218-0007', 1, 'CORRECTION', 'Tambah stok', NULL, NULL, 3, 1, 13, '2026-12-18 03:23:57', '2026-12-18 03:23:57'),
(139, 'STK-20261218-0008', 1, 'CORRECTION', 'Tambah stok', NULL, NULL, 3, 1, 12, '2026-12-18 03:24:12', '2026-12-18 03:24:12'),
(140, 'STK-20261218-0009', 1, 'CORRECTION', 'Tambah stok', NULL, NULL, 3, 1, 13, '2026-12-18 03:24:31', '2026-12-18 03:24:31'),
(141, 'STK-20261218-0010', 1, 'CORRECTION', 'Tambah stok', NULL, NULL, 3, 1, 13, '2026-12-18 03:24:54', '2026-12-18 03:24:54'),
(142, 'STK-20261218-0011', 1, 'CORRECTION', 'Tambah stok', NULL, NULL, 3, 1, 12, '2026-12-18 03:26:04', '2026-12-18 03:26:04'),
(143, 'STK-20261218-0012', 1, 'CORRECTION', 'Tambah stok', NULL, NULL, 3, 1, 12, '2026-12-18 08:09:19', '2026-12-18 08:09:19'),
(144, 'STK-20261218-0013', 1, 'CORRECTION', 'Tambah stok', NULL, NULL, 3, 1, 12, '2026-12-18 08:10:03', '2026-12-18 08:10:03'),
(145, 'STK-20261218-0014', 1, 'CORRECTION', 'Tambah stok', NULL, NULL, 3, 1, 7, '2026-12-18 08:10:59', '2026-12-18 08:10:59'),
(146, 'STK-20261218-0015', 1, 'CORRECTION', 'Tambah stok', NULL, NULL, 3, 1, 7, '2026-12-18 08:11:22', '2026-12-18 08:11:22'),
(147, 'STK-20261218-0016', 1, 'CORRECTION', 'Tambah stok', NULL, NULL, 3, 1, 12, '2026-12-18 08:11:48', '2026-12-18 08:11:48'),
(148, 'STK-20261218-0017', 1, 'CORRECTION', 'Tambah stok', NULL, NULL, 3, 1, 12, '2026-12-18 08:12:07', '2026-12-18 08:12:07'),
(149, 'STK-20261218-0018', 1, 'CORRECTION', 'Tambah stok', NULL, NULL, 3, 1, 12, '2026-12-18 08:12:24', '2026-12-18 08:12:24'),
(150, 'STK-20261218-0019', 1, 'CORRECTION', 'Tambah stok', NULL, NULL, 3, 1, 28, '2026-12-18 08:13:19', '2026-12-18 08:13:19'),
(151, 'STK-20261218-0020', 1, 'CORRECTION', 'Tambah stok', NULL, NULL, 3, 1, 12, '2026-12-18 08:14:03', '2026-12-18 08:14:03'),
(152, 'STK-20261218-0021', 1, 'CORRECTION', 'Tambah stok', NULL, NULL, 3, 1, 12, '2026-12-18 08:14:21', '2026-12-18 08:14:21'),
(153, 'STK-20261218-0022', 1, 'CORRECTION', 'Tambah stok', NULL, NULL, 3, 1, 12, '2026-12-18 08:14:37', '2026-12-18 08:14:37'),
(154, 'STK-20261218-0023', 1, 'CORRECTION', 'Tambah stok', NULL, NULL, 3, 1, 7, '2026-12-18 08:15:11', '2026-12-18 08:15:11'),
(155, 'STK-20261218-0024', 1, 'CORRECTION', 'Tambah stok', NULL, NULL, 3, 1, 7, '2026-12-18 08:15:12', '2026-12-18 08:15:12'),
(156, 'STK-20261218-0025', 1, 'CORRECTION', 'Tambah stok', NULL, NULL, 3, 1, 5, '2026-12-18 08:17:03', '2026-12-18 08:17:03'),
(157, 'STK-20261218-0026', 1, 'CORRECTION', 'Tambah stok', NULL, NULL, 3, 1, 8, '2026-12-18 08:17:47', '2026-12-18 08:17:47'),
(158, 'STK-20261218-0027', 1, 'CORRECTION', 'Tambah stok', NULL, NULL, 3, 1, 2, '2026-12-18 08:19:31', '2026-12-18 08:19:31'),
(159, 'STK-20261218-0028', 1, 'CORRECTION', 'Tambah stok', NULL, NULL, 3, 1, 4, '2026-12-18 08:20:07', '2026-12-18 08:20:07'),
(160, 'STK-20261218-0029', 1, 'CORRECTION', 'Tambah stok', NULL, NULL, 3, 1, 4, '2026-12-18 08:20:38', '2026-12-18 08:20:38'),
(161, 'STK-20261218-0030', 1, 'CORRECTION', 'Tambah stok', NULL, NULL, 3, 1, 50, '2026-12-18 08:21:31', '2026-12-18 08:21:31'),
(162, 'STK-20261218-0031', 1, 'CORRECTION', 'Tambah stok', NULL, NULL, 3, 1, 30, '2026-12-18 08:21:45', '2026-12-18 08:21:45'),
(163, 'STK-20261221-0001', 1, 'CORRECTION', 'berkala', NULL, NULL, 3, 1, 25, '2026-12-21 04:12:59', '2026-12-21 04:12:59'),
(164, 'STK-20261221-0002', 1, 'CORRECTION', 'berkala', NULL, NULL, 3, 1, 25, '2026-12-21 04:13:00', '2026-12-21 04:13:00'),
(165, 'STK-20261222-0001', 1, 'CORRECTION', 'Nol', NULL, NULL, 3, 1, 0, '2026-12-22 06:22:09', '2026-12-22 06:22:09'),
(166, 'STK-20261222-0002', 1, 'CORRECTION', 'Nol', NULL, NULL, 3, 1, 0, '2026-12-22 06:29:01', '2026-12-22 06:29:01'),
(167, 'STK-20261222-0003', 1, 'CORRECTION', 'Nol', NULL, NULL, 3, 1, 0, '2026-12-22 06:30:10', '2026-12-22 06:30:10'),
(168, 'STK-20261222-0004', 1, 'CORRECTION', 'Nol', NULL, NULL, 3, 1, 0, '2026-12-22 06:37:29', '2026-12-22 06:37:29'),
(169, 'STK-20261223-0001', 1, 'CORRECTION', 'Nol', NULL, NULL, 3, 1, 0, '2026-12-23 02:44:44', '2026-12-23 02:44:44'),
(170, 'STK-20261223-0002', 1, 'CORRECTION', 'Stok', NULL, NULL, 3, 1, 1, '2026-12-23 02:45:20', '2026-12-23 02:45:20'),
(171, 'STK-20261223-0003', 1, 'CORRECTION', 'Stok', NULL, NULL, 3, 1, 2, '2026-12-23 02:46:00', '2026-12-23 02:46:00'),
(172, 'STK-20261223-0004', 1, 'CORRECTION', 'Stok', NULL, NULL, 3, 1, 3, '2026-12-23 02:46:38', '2026-12-23 02:46:38'),
(173, 'STK-20261223-0005', 1, 'CORRECTION', 'Nol', NULL, NULL, 3, 1, 0, '2026-12-23 02:47:13', '2026-12-23 02:47:13'),
(174, 'STK-20261223-0006', 1, 'CORRECTION', 'Tambah stok', NULL, NULL, 3, 1, 3, '2026-12-23 02:47:28', '2026-12-23 02:47:28'),
(175, 'STK-20261223-0007', 1, 'CORRECTION', 'Stok', NULL, NULL, 3, 1, 1, '2026-12-23 02:48:18', '2026-12-23 02:48:18'),
(176, 'STK-20261223-0008', 1, 'CORRECTION', 'Stok', NULL, NULL, 3, 1, 1, '2026-12-23 02:48:35', '2026-12-23 02:48:35'),
(177, 'STK-20261223-0009', 1, 'CORRECTION', 'Nol', NULL, NULL, 3, 1, 0, '2026-12-23 02:49:51', '2026-12-23 02:49:51');

-- --------------------------------------------------------

--
-- Table structure for table `stock_movements`
--

CREATE TABLE `stock_movements` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `store_id` bigint(20) UNSIGNED NOT NULL,
  `item_id` bigint(20) UNSIGNED NOT NULL,
  `supplier_id` bigint(20) UNSIGNED DEFAULT NULL,
  `previous_quantity` bigint(20) UNSIGNED NOT NULL,
  `new_quantity` bigint(20) UNSIGNED NOT NULL,
  `quantity_difference` bigint(20) NOT NULL,
  `unit_cost` bigint(20) UNSIGNED DEFAULT NULL,
  `movement_value` bigint(20) DEFAULT NULL,
  `previous_value` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `new_value` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `movement_type` varchar(32) NOT NULL,
  `reason` varchar(255) NOT NULL,
  `notes` text DEFAULT NULL,
  `reference_type` varchar(255) DEFAULT NULL,
  `reference_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `stock_movements`
--

INSERT INTO `stock_movements` (`id`, `store_id`, `item_id`, `supplier_id`, `previous_quantity`, `new_quantity`, `quantity_difference`, `unit_cost`, `movement_value`, `previous_value`, `new_value`, `movement_type`, `reason`, `notes`, `reference_type`, `reference_id`, `created_by`, `created_at`) VALUES
(1, 1, 2, NULL, 0, 1, 1, NULL, 0, 0, 0, 'CORRECTION', 'Test', NULL, 'App\\Models\\StockBatch', 1, 1, '2026-10-16 07:26:36'),
(2, 1, 4, NULL, 0, 10, 10, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 2, 3, '2026-10-19 03:03:11'),
(3, 1, 20, NULL, 0, 1, 1, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 2, 3, '2026-10-19 03:03:11'),
(4, 1, 28, NULL, 0, 3, 3, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 2, 3, '2026-10-19 03:03:11'),
(5, 1, 3, NULL, 0, 1, 1, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 2, 3, '2026-10-19 03:03:11'),
(6, 1, 34, NULL, 0, 10, 10, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 2, 3, '2026-10-19 03:03:11'),
(7, 1, 22, NULL, 0, 12, 12, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 2, 3, '2026-10-19 03:03:11'),
(8, 1, 27, NULL, 0, 2, 2, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 2, 3, '2026-10-19 03:03:11'),
(9, 1, 18, NULL, 0, 1, 1, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 2, 3, '2026-10-19 03:03:11'),
(10, 1, 26, NULL, 0, 3, 3, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 2, 3, '2026-10-19 03:03:11'),
(11, 1, 19, NULL, 0, 9, 9, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 2, 3, '2026-10-19 03:03:11'),
(12, 1, 9, NULL, 0, 3, 3, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 2, 3, '2026-10-19 03:03:11'),
(13, 1, 17, NULL, 0, 1, 1, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 2, 3, '2026-10-19 03:03:11'),
(14, 1, 23, NULL, 0, 3, 3, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 2, 3, '2026-10-19 03:03:11'),
(15, 1, 7, NULL, 0, 4, 4, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 2, 3, '2026-10-19 03:03:11'),
(16, 1, 12, NULL, 0, 4, 4, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 2, 3, '2026-10-19 03:03:11'),
(17, 1, 35, NULL, 0, 2, 2, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 2, 3, '2026-10-19 03:03:11'),
(18, 1, 8, NULL, 0, 2, 2, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 2, 3, '2026-10-19 03:03:11'),
(19, 1, 24, NULL, 0, 10, 10, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 2, 3, '2026-10-19 03:03:11'),
(20, 1, 13, NULL, 0, 5, 5, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 2, 3, '2026-10-19 03:03:11'),
(21, 1, 11, NULL, 0, 4, 4, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 2, 3, '2026-10-19 03:03:11'),
(22, 1, 14, NULL, 0, 3, 3, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 2, 3, '2026-10-19 03:03:11'),
(23, 1, 21, NULL, 0, 30, 30, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 2, 3, '2026-10-19 03:03:11'),
(24, 1, 15, NULL, 0, 12, 12, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 2, 3, '2026-10-19 03:03:11'),
(25, 1, 16, NULL, 0, 3, 3, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 2, 3, '2026-10-19 03:03:11'),
(26, 1, 54, NULL, 0, 3, 3, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 3, 3, '2026-10-19 04:08:03'),
(27, 1, 63, NULL, 0, 1, 1, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 3, 3, '2026-10-19 04:08:04'),
(28, 1, 62, NULL, 0, 1, 1, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 3, 3, '2026-10-19 04:08:04'),
(29, 1, 46, NULL, 0, 6, 6, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 3, 3, '2026-10-19 04:08:04'),
(30, 1, 53, NULL, 0, 1, 1, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 3, 3, '2026-10-19 04:08:04'),
(31, 1, 49, NULL, 0, 2, 2, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 3, 3, '2026-10-19 04:08:04'),
(32, 1, 39, NULL, 0, 6, 6, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 3, 3, '2026-10-19 04:08:04'),
(33, 1, 48, NULL, 0, 4, 4, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 3, 3, '2026-10-19 04:08:04'),
(34, 1, 56, NULL, 0, 5, 5, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 3, 3, '2026-10-19 04:08:04'),
(35, 1, 58, NULL, 0, 19, 19, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 3, 3, '2026-10-19 04:08:04'),
(36, 1, 43, NULL, 0, 1, 1, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 3, 3, '2026-10-19 04:08:04'),
(37, 1, 36, NULL, 0, 8, 8, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 3, 3, '2026-10-19 04:08:04'),
(38, 1, 40, NULL, 0, 8, 8, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 3, 3, '2026-10-19 04:08:04'),
(39, 1, 37, NULL, 0, 2, 2, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 3, 3, '2026-10-19 04:08:04'),
(40, 1, 44, NULL, 0, 1, 1, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 3, 3, '2026-10-19 04:08:04'),
(41, 1, 42, NULL, 0, 1, 1, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 3, 3, '2026-10-19 04:08:04'),
(42, 1, 45, NULL, 0, 10, 10, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 3, 3, '2026-10-19 04:08:04'),
(43, 1, 55, NULL, 0, 2, 2, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 3, 3, '2026-10-19 04:08:04'),
(44, 1, 51, NULL, 0, 4, 4, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 3, 3, '2026-10-19 04:08:04'),
(45, 1, 38, NULL, 0, 6, 6, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 3, 3, '2026-10-19 04:08:04'),
(46, 1, 61, NULL, 0, 8, 8, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 3, 3, '2026-10-19 04:08:04'),
(47, 1, 60, NULL, 0, 12, 12, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 3, 3, '2026-10-19 04:08:04'),
(48, 1, 52, NULL, 0, 2, 2, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 3, 3, '2026-10-19 04:08:04'),
(49, 1, 66, NULL, 0, 1, 1, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 3, 3, '2026-10-19 04:08:04'),
(50, 1, 59, NULL, 0, 2, 2, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 3, 3, '2026-10-19 04:08:04'),
(51, 1, 57, NULL, 0, 2, 2, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 3, 3, '2026-10-19 04:08:04'),
(52, 1, 47, NULL, 0, 2, 2, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 3, 3, '2026-10-19 04:08:04'),
(53, 1, 50, NULL, 0, 20, 20, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 3, 3, '2026-10-19 04:08:04'),
(54, 1, 41, NULL, 0, 1, 1, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 3, 3, '2026-10-19 04:08:04'),
(55, 1, 64, NULL, 0, 4, 4, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 3, 3, '2026-10-19 04:08:04'),
(56, 1, 65, NULL, 0, 1, 1, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Penerimaan stok dari pusat / supplier', NULL, 'App\\Models\\StockBatch', 3, 3, '2026-10-19 04:08:04'),
(57, 1, 67, NULL, 0, 10, 10, NULL, 0, 0, 0, 'MANUAL_UPDATE', 'Pembaharuan', NULL, 'App\\Models\\StockBatch', 4, 3, '2026-10-19 05:03:53'),
(58, 1, 67, NULL, 10, 10, 0, NULL, 0, 0, 0, 'MANUAL_UPDATE', 'Pembaharuan', NULL, 'App\\Models\\StockBatch', 5, 3, '2026-10-19 05:03:53'),
(59, 1, 5, NULL, 0, 36, 36, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Stok awal', NULL, 'App\\Models\\StockBatch', 6, 3, '2026-10-19 05:06:59'),
(60, 1, 5, NULL, 36, 36, 0, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Stok awal', NULL, 'App\\Models\\StockBatch', 7, 3, '2026-10-19 05:07:01'),
(61, 1, 74, NULL, 0, 1, 1, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 8, 3, '2026-10-19 07:24:21'),
(62, 1, 1, NULL, 0, 12, 12, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 9, 3, '2026-10-19 07:43:13'),
(63, 1, 70, NULL, 0, 5, 5, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 10, 3, '2026-10-19 09:55:00'),
(64, 1, 78, NULL, 0, 5, 5, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 11, 3, '2026-10-19 10:00:24'),
(65, 1, 92, NULL, 0, 32, 32, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 12, 3, '2026-10-19 10:05:39'),
(66, 1, 63, NULL, 1, 0, -1, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 13, 3, '2026-10-23 02:51:10'),
(67, 1, 18, NULL, 1, 0, -1, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 14, 3, '2026-10-23 02:51:49'),
(68, 1, 19, NULL, 9, 8, -1, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 15, 3, '2026-10-23 02:52:10'),
(69, 1, 27, NULL, 2, 0, -2, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 16, 3, '2026-10-23 02:52:33'),
(70, 1, 17, NULL, 1, 0, -1, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 17, 3, '2026-10-23 02:53:27'),
(71, 1, 70, NULL, 5, 4, -1, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 18, 3, '2026-10-23 02:53:43'),
(72, 1, 8, NULL, 2, 1, -1, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 19, 3, '2026-10-23 02:54:01'),
(73, 1, 38, NULL, 6, 3, -3, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 20, 3, '2026-10-23 02:54:42'),
(74, 1, 13, NULL, 5, 4, -1, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 21, 3, '2026-10-23 02:54:54'),
(75, 1, 74, NULL, 1, 0, -1, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 22, 3, '2026-10-23 02:55:25'),
(76, 1, 11, NULL, 4, 3, -1, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 23, 3, '2026-10-23 02:56:00'),
(77, 1, 78, NULL, 5, 4, -1, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 24, 3, '2026-10-23 02:56:17'),
(78, 1, 14, NULL, 3, 0, -3, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 25, 3, '2026-10-23 02:56:30'),
(79, 1, 64, NULL, 4, 3, -1, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 26, 3, '2026-10-23 02:56:49'),
(80, 1, 16, NULL, 3, 2, -1, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 27, 3, '2026-10-23 02:57:01'),
(81, 1, 5, NULL, 36, 19, -17, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Stok awal', NULL, 'App\\Models\\StockBatch', 28, 3, '2026-10-23 03:07:37'),
(82, 1, 6, NULL, 0, 50, 50, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Stok awal', NULL, 'App\\Models\\StockBatch', 29, 3, '2026-10-23 03:09:23'),
(83, 1, 21, NULL, 30, 25, -5, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Stok awal', NULL, 'App\\Models\\StockBatch', 30, 3, '2026-10-23 03:14:57'),
(84, 1, 4, NULL, 10, 4, -6, NULL, 0, 0, 0, 'OPENING_BALANCE', 'Stok awal', NULL, 'App\\Models\\StockBatch', 31, 3, '2026-10-23 03:16:31'),
(85, 1, 4, NULL, 4, 5, 1, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 32, 3, '2026-10-23 04:21:13'),
(86, 1, 2, NULL, 1, 2, 1, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 33, 3, '2026-10-23 04:21:33'),
(87, 1, 1, NULL, 12, 6, -6, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 34, 3, '2026-10-23 04:21:48'),
(88, 1, 87, NULL, 0, 5, 5, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 35, 3, '2026-10-23 04:22:32'),
(89, 1, 87, NULL, 5, 5, 0, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 36, 3, '2026-10-23 04:22:32'),
(90, 1, 46, NULL, 6, 1, -5, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 37, 3, '2026-10-23 04:22:56'),
(91, 1, 12, NULL, 4, 3, -1, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 38, 3, '2026-10-23 04:24:03'),
(92, 1, 37, NULL, 2, 1, -1, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 39, 3, '2026-10-23 04:24:29'),
(93, 1, 45, NULL, 10, 8, -2, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 40, 3, '2026-10-23 04:25:28'),
(94, 1, 51, NULL, 4, 0, -4, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 41, 3, '2026-10-23 04:25:50'),
(95, 1, 22, NULL, 12, 3, -9, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 42, 3, '2026-10-23 04:26:16'),
(96, 1, 22, NULL, 3, 3, 0, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 43, 3, '2026-10-23 04:26:17'),
(97, 1, 41, NULL, 1, 20, 19, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 44, 3, '2026-10-23 04:27:09'),
(98, 1, 15, NULL, 12, 9, -3, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 45, 3, '2026-10-23 04:27:32'),
(99, 1, 93, NULL, 0, 1, 1, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 46, 3, '2026-10-23 04:35:11'),
(100, 1, 25, NULL, 0, 3, 3, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 47, 3, '2026-10-23 06:35:51'),
(101, 3, 1, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/Kemang/2026/10/0001', NULL, 'App\\Models\\Receipt', 1, 5, '2026-10-23 09:13:03'),
(102, 1, 1, NULL, 6, 5, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Store Kemang JKT (RCV/Kemang/2026/10/0001)', NULL, 'App\\Models\\Receipt', 1, 5, '2026-10-23 09:13:03'),
(103, 3, 4, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/Kemang/2026/10/0001', NULL, 'App\\Models\\Receipt', 1, 5, '2026-10-23 09:13:03'),
(104, 1, 4, NULL, 5, 4, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Store Kemang JKT (RCV/Kemang/2026/10/0001)', NULL, 'App\\Models\\Receipt', 1, 5, '2026-10-23 09:13:03'),
(105, 3, 49, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/Kemang/2026/10/0001', NULL, 'App\\Models\\Receipt', 1, 5, '2026-10-23 09:13:03'),
(106, 1, 49, NULL, 2, 1, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Store Kemang JKT (RCV/Kemang/2026/10/0001)', NULL, 'App\\Models\\Receipt', 1, 5, '2026-10-23 09:13:03'),
(107, 1, 6, NULL, 50, 30, -20, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 48, 3, '2026-10-26 07:02:47'),
(108, 3, 1, NULL, 1, 2, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/Kemang/2026/10/0002', NULL, 'App\\Models\\Receipt', 2, 5, '2026-10-28 06:35:44'),
(109, 1, 1, NULL, 5, 4, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Store Kemang JKT (RCV/Kemang/2026/10/0002)', NULL, 'App\\Models\\Receipt', 2, 5, '2026-10-28 06:35:44'),
(110, 3, 4, NULL, 1, 4, 3, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/Kemang/2026/10/0002', NULL, 'App\\Models\\Receipt', 2, 5, '2026-10-28 06:35:44'),
(111, 1, 4, NULL, 4, 1, -3, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Store Kemang JKT (RCV/Kemang/2026/10/0002)', NULL, 'App\\Models\\Receipt', 2, 5, '2026-10-28 06:35:44'),
(112, 3, 4, NULL, 4, 5, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/Kemang/2026/10/0003', NULL, 'App\\Models\\Receipt', 3, 5, '2026-10-28 06:36:53'),
(113, 1, 4, NULL, 1, 0, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Store Kemang JKT (RCV/Kemang/2026/10/0003)', NULL, 'App\\Models\\Receipt', 3, 5, '2026-10-28 06:36:53'),
(114, 1, 50, NULL, 20, 1, -19, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 49, 3, '2026-10-30 06:28:32'),
(115, 1, 50, NULL, 1, 1, 0, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 50, 3, '2026-10-30 06:28:33'),
(116, 1, 4, NULL, 0, 4, 4, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 51, 3, '2026-10-30 06:42:19'),
(117, 1, 4, NULL, 4, 4, 0, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 52, 3, '2026-10-30 06:42:20'),
(118, 1, 46, NULL, 1, 0, -1, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 53, 3, '2026-10-30 06:42:49'),
(119, 1, 46, NULL, 0, 0, 0, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 54, 3, '2026-10-30 06:42:50'),
(120, 1, 46, NULL, 0, 0, 0, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 55, 3, '2026-10-30 06:42:51'),
(121, 1, 46, NULL, 0, 0, 0, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 56, 3, '2026-10-30 06:42:52'),
(122, 1, 58, NULL, 19, 18, -1, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 57, 3, '2026-10-30 06:43:17'),
(123, 1, 37, NULL, 1, 0, -1, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 58, 3, '2026-10-30 06:43:36'),
(124, 1, 37, NULL, 0, 0, 0, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 59, 3, '2026-10-30 06:43:37'),
(125, 1, 37, NULL, 0, 0, 0, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 60, 3, '2026-10-30 06:43:37'),
(126, 1, 37, NULL, 0, 0, 0, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 61, 3, '2026-10-30 06:43:39'),
(127, 1, 37, NULL, 0, 0, 0, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 62, 3, '2026-10-30 06:43:40'),
(128, 1, 37, NULL, 0, 0, 0, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 63, 3, '2026-10-30 06:43:41'),
(129, 1, 35, NULL, 2, 1, -1, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 64, 3, '2026-10-30 06:43:57'),
(130, 1, 35, NULL, 1, 1, 0, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 65, 3, '2026-10-30 06:43:58'),
(131, 1, 7, NULL, 4, 3, -1, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 66, 3, '2026-10-30 06:44:12'),
(132, 1, 22, NULL, 3, 1, -2, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 67, 3, '2026-10-30 06:44:42'),
(133, 1, 5, NULL, 19, 6, -13, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 68, 3, '2026-10-30 06:45:39'),
(134, 1, 6, NULL, 30, 15, -15, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 69, 3, '2026-10-30 06:46:50'),
(135, 1, 15, NULL, 9, 8, -1, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 70, 3, '2026-10-30 06:47:52'),
(136, 1, 12, NULL, 3, 1, -2, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 71, 3, '2026-10-30 06:53:07'),
(137, 1, 21, NULL, 25, 24, -1, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 72, 3, '2026-10-30 06:54:42'),
(138, 1, 2, NULL, 2, 0, -2, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 73, 3, '2026-10-30 08:03:25'),
(139, 1, 2, NULL, 0, 1, 1, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 74, 3, '2026-10-30 08:03:44'),
(140, 1, 2, NULL, 1, 1, 0, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 75, 3, '2026-10-30 08:03:45'),
(141, 1, 2, NULL, 1, 1, 0, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 76, 3, '2026-10-30 08:03:46'),
(142, 1, 2, NULL, 1, 1, 0, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 77, 3, '2026-10-30 08:03:47'),
(143, 1, 1, NULL, 4, 0, -4, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 78, 3, '2026-10-30 08:04:01'),
(144, 1, 93, NULL, 1, 0, -1, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 79, 3, '2026-10-30 08:04:22'),
(145, 1, 51, NULL, 0, 3, 3, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 80, 3, '2026-10-30 08:06:00'),
(146, 1, 25, NULL, 3, 1, -2, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 81, 3, '2026-10-30 08:06:49'),
(147, 1, 21, NULL, 24, 21, -3, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 82, 3, '2026-10-30 08:07:29'),
(148, 1, 6, NULL, 15, 34, 19, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 83, 3, '2026-10-30 08:07:51'),
(149, 1, 5, NULL, 6, 6, 0, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 84, 3, '2026-10-30 08:08:11'),
(150, 1, 15, NULL, 8, 6, -2, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 85, 3, '2026-10-30 08:08:40'),
(151, 1, 4, NULL, 4, 3, -1, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 86, 3, '2026-10-30 08:09:27'),
(152, 1, 4, NULL, 3, 3, 0, NULL, 0, 0, 0, 'CORRECTION', 'Stok awal', NULL, 'App\\Models\\StockBatch', 87, 3, '2026-10-30 08:09:29'),
(153, 4, 67, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/SC/2026/11/0001', NULL, 'App\\Models\\Receipt', 5, 10, '2026-11-06 05:46:35'),
(154, 1, 67, NULL, 10, 9, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Senayan City (RCV/SC/2026/11/0001)', NULL, 'App\\Models\\Receipt', 5, 10, '2026-11-06 05:46:35'),
(155, 4, 21, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/SC/2026/11/0001', NULL, 'App\\Models\\Receipt', 5, 10, '2026-11-06 05:46:35'),
(156, 1, 21, NULL, 21, 20, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Senayan City (RCV/SC/2026/11/0001)', NULL, 'App\\Models\\Receipt', 5, 10, '2026-11-06 05:46:35'),
(157, 6, 2, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PS/2026/11/0001', NULL, 'App\\Models\\Receipt', 6, 11, '2026-11-06 07:00:20'),
(158, 1, 2, NULL, 1, 0, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Plaza Senayan (RCV/PS/2026/11/0001)', NULL, 'App\\Models\\Receipt', 6, 11, '2026-11-06 07:00:20'),
(159, 6, 67, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PS/2026/11/0001', NULL, 'App\\Models\\Receipt', 6, 11, '2026-11-06 07:00:20'),
(160, 1, 67, NULL, 9, 8, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Plaza Senayan (RCV/PS/2026/11/0001)', NULL, 'App\\Models\\Receipt', 6, 11, '2026-11-06 07:00:20'),
(161, 6, 24, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PS/2026/11/0001', NULL, 'App\\Models\\Receipt', 6, 11, '2026-11-06 07:00:20'),
(162, 1, 24, NULL, 10, 9, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Plaza Senayan (RCV/PS/2026/11/0001)', NULL, 'App\\Models\\Receipt', 6, 11, '2026-11-06 07:00:20'),
(163, 6, 5, NULL, 0, 2, 2, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PS/2026/11/0001', NULL, 'App\\Models\\Receipt', 6, 11, '2026-11-06 07:00:20'),
(164, 1, 5, NULL, 6, 4, -2, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Plaza Senayan (RCV/PS/2026/11/0001)', NULL, 'App\\Models\\Receipt', 6, 11, '2026-11-06 07:00:20'),
(165, 6, 3, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PS/2026/11/0001', NULL, 'App\\Models\\Receipt', 6, 11, '2026-11-06 07:00:20'),
(166, 1, 3, NULL, 1, 0, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Plaza Senayan (RCV/PS/2026/11/0001)', NULL, 'App\\Models\\Receipt', 6, 11, '2026-11-06 07:00:20'),
(167, 2, 40, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PP/2026/11/0001', NULL, 'App\\Models\\Receipt', 7, 18, '2026-11-06 08:16:30'),
(168, 1, 40, NULL, 8, 7, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Pacific Place (RCV/PP/2026/11/0001)', NULL, 'App\\Models\\Receipt', 7, 18, '2026-11-06 08:16:30'),
(169, 2, 16, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PP/2026/11/0001', NULL, 'App\\Models\\Receipt', 7, 18, '2026-11-06 08:16:30'),
(170, 1, 16, NULL, 2, 1, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Pacific Place (RCV/PP/2026/11/0001)', NULL, 'App\\Models\\Receipt', 7, 18, '2026-11-06 08:16:30'),
(171, 2, 6, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PP/2026/11/0001', NULL, 'App\\Models\\Receipt', 7, 18, '2026-11-06 08:16:30'),
(172, 1, 6, NULL, 34, 33, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Pacific Place (RCV/PP/2026/11/0001)', NULL, 'App\\Models\\Receipt', 7, 18, '2026-11-06 08:16:30'),
(173, 2, 67, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PP/2026/11/0001', NULL, 'App\\Models\\Receipt', 7, 18, '2026-11-06 08:16:30'),
(174, 1, 67, NULL, 8, 7, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Pacific Place (RCV/PP/2026/11/0001)', NULL, 'App\\Models\\Receipt', 7, 18, '2026-11-06 08:16:30'),
(175, 9, 67, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/KOKAS/2026/11/0001', NULL, 'App\\Models\\Receipt', 8, 13, '2026-11-06 08:18:03'),
(176, 1, 67, NULL, 7, 6, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Kota Kasablanka (RCV/KOKAS/2026/11/0001)', NULL, 'App\\Models\\Receipt', 8, 13, '2026-11-06 08:18:03'),
(177, 9, 6, NULL, 0, 2, 2, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/KOKAS/2026/11/0001', NULL, 'App\\Models\\Receipt', 8, 13, '2026-11-06 08:18:03'),
(178, 1, 6, NULL, 33, 31, -2, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Kota Kasablanka (RCV/KOKAS/2026/11/0001)', NULL, 'App\\Models\\Receipt', 8, 13, '2026-11-06 08:18:03'),
(179, 9, 36, NULL, 0, 2, 2, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/KOKAS/2026/11/0001', NULL, 'App\\Models\\Receipt', 8, 13, '2026-11-06 08:18:03'),
(180, 1, 36, NULL, 8, 6, -2, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Kota Kasablanka (RCV/KOKAS/2026/11/0001)', NULL, 'App\\Models\\Receipt', 8, 13, '2026-11-06 08:18:03'),
(181, 9, 34, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/KOKAS/2026/11/0001', NULL, 'App\\Models\\Receipt', 8, 13, '2026-11-06 08:18:03'),
(182, 1, 34, NULL, 10, 9, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Kota Kasablanka (RCV/KOKAS/2026/11/0001)', NULL, 'App\\Models\\Receipt', 8, 13, '2026-11-06 08:18:03'),
(183, 9, 16, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/KOKAS/2026/11/0001', NULL, 'App\\Models\\Receipt', 8, 13, '2026-11-06 08:18:03'),
(184, 1, 16, NULL, 1, 0, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Kota Kasablanka (RCV/KOKAS/2026/11/0001)', NULL, 'App\\Models\\Receipt', 8, 13, '2026-11-06 08:18:03'),
(185, 9, 87, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/KOKAS/2026/11/0001', NULL, 'App\\Models\\Receipt', 8, 13, '2026-11-06 08:18:03'),
(186, 1, 87, NULL, 5, 4, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Kota Kasablanka (RCV/KOKAS/2026/11/0001)', NULL, 'App\\Models\\Receipt', 8, 13, '2026-11-06 08:18:03'),
(187, 9, 60, NULL, 0, 2, 2, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/KOKAS/2026/11/0001', NULL, 'App\\Models\\Receipt', 8, 13, '2026-11-06 08:18:03'),
(188, 1, 60, NULL, 12, 10, -2, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Kota Kasablanka (RCV/KOKAS/2026/11/0001)', NULL, 'App\\Models\\Receipt', 8, 13, '2026-11-06 08:18:03'),
(189, 9, 7, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/KOKAS/2026/11/0001', NULL, 'App\\Models\\Receipt', 8, 13, '2026-11-06 08:18:03'),
(190, 1, 7, NULL, 3, 2, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Kota Kasablanka (RCV/KOKAS/2026/11/0001)', NULL, 'App\\Models\\Receipt', 8, 13, '2026-11-06 08:18:03'),
(191, 5, 6, NULL, 0, 2, 2, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PIM/2026/11/0001', NULL, 'App\\Models\\Receipt', 9, 15, '2026-11-06 08:55:20'),
(192, 1, 6, NULL, 31, 29, -2, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Pondok Indah Mall (RCV/PIM/2026/11/0001)', NULL, 'App\\Models\\Receipt', 9, 15, '2026-11-06 08:55:20'),
(193, 5, 67, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PIM/2026/11/0001', NULL, 'App\\Models\\Receipt', 9, 15, '2026-11-06 08:55:20'),
(194, 1, 67, NULL, 6, 5, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Pondok Indah Mall (RCV/PIM/2026/11/0001)', NULL, 'App\\Models\\Receipt', 9, 15, '2026-11-06 08:55:20'),
(195, 5, 21, NULL, 0, 3, 3, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PIM/2026/11/0001', NULL, 'App\\Models\\Receipt', 9, 15, '2026-11-06 08:55:20'),
(196, 1, 21, NULL, 20, 17, -3, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Pondok Indah Mall (RCV/PIM/2026/11/0001)', NULL, 'App\\Models\\Receipt', 9, 15, '2026-11-06 08:55:20'),
(197, 5, 25, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PIM/2026/11/0001', NULL, 'App\\Models\\Receipt', 9, 15, '2026-11-06 08:55:20'),
(198, 1, 25, NULL, 1, 0, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Pondok Indah Mall (RCV/PIM/2026/11/0001)', NULL, 'App\\Models\\Receipt', 9, 15, '2026-11-06 08:55:20'),
(199, 5, 22, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PIM/2026/11/0001', NULL, 'App\\Models\\Receipt', 9, 15, '2026-11-06 08:55:20'),
(200, 1, 22, NULL, 1, 0, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Pondok Indah Mall (RCV/PIM/2026/11/0001)', NULL, 'App\\Models\\Receipt', 9, 15, '2026-11-06 08:55:20'),
(201, 5, 7, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PIM/2026/11/0001', NULL, 'App\\Models\\Receipt', 9, 15, '2026-11-06 08:55:20'),
(202, 1, 7, NULL, 2, 1, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Pondok Indah Mall (RCV/PIM/2026/11/0001)', NULL, 'App\\Models\\Receipt', 9, 15, '2026-11-06 08:55:20'),
(203, 5, 15, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PIM/2026/11/0001', NULL, 'App\\Models\\Receipt', 9, 15, '2026-11-06 08:55:20'),
(204, 1, 15, NULL, 6, 5, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Pondok Indah Mall (RCV/PIM/2026/11/0001)', NULL, 'App\\Models\\Receipt', 9, 15, '2026-11-06 08:55:20'),
(205, 13, 67, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/GI/2026/11/0001', NULL, 'App\\Models\\Receipt', 10, 9, '2026-11-06 09:08:24'),
(206, 1, 67, NULL, 5, 4, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Grand Indonesia (RCV/GI/2026/11/0001)', NULL, 'App\\Models\\Receipt', 10, 9, '2026-11-06 09:08:24'),
(207, 13, 12, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/GI/2026/11/0001', NULL, 'App\\Models\\Receipt', 10, 9, '2026-11-06 09:08:24'),
(208, 1, 12, NULL, 1, 0, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Grand Indonesia (RCV/GI/2026/11/0001)', NULL, 'App\\Models\\Receipt', 10, 9, '2026-11-06 09:08:24'),
(209, 13, 44, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/GI/2026/11/0001', NULL, 'App\\Models\\Receipt', 10, 9, '2026-11-06 09:08:24'),
(210, 1, 44, NULL, 1, 0, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Grand Indonesia (RCV/GI/2026/11/0001)', NULL, 'App\\Models\\Receipt', 10, 9, '2026-11-06 09:08:24'),
(211, 13, 6, NULL, 0, 2, 2, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/GI/2026/11/0001', NULL, 'App\\Models\\Receipt', 10, 9, '2026-11-06 09:08:24'),
(212, 1, 6, NULL, 29, 27, -2, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Grand Indonesia (RCV/GI/2026/11/0001)', NULL, 'App\\Models\\Receipt', 10, 9, '2026-11-06 09:08:24'),
(213, 13, 15, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/GI/2026/11/0001', NULL, 'App\\Models\\Receipt', 10, 9, '2026-11-06 09:08:24'),
(214, 1, 15, NULL, 5, 4, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Grand Indonesia (RCV/GI/2026/11/0001)', NULL, 'App\\Models\\Receipt', 10, 9, '2026-11-06 09:08:24'),
(215, 8, 5, NULL, 0, 4, 4, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/JPO/2026/11/0001', NULL, 'App\\Models\\Receipt', 11, 16, '2026-11-06 12:16:19'),
(216, 1, 5, NULL, 4, 0, -4, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Jakarta Premium Outlet (RCV/JPO/2026/11/0001)', NULL, 'App\\Models\\Receipt', 11, 16, '2026-11-06 12:16:19'),
(217, 8, 6, NULL, 0, 4, 4, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/JPO/2026/11/0001', NULL, 'App\\Models\\Receipt', 11, 16, '2026-11-06 12:16:19'),
(218, 1, 6, NULL, 27, 23, -4, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Jakarta Premium Outlet (RCV/JPO/2026/11/0001)', NULL, 'App\\Models\\Receipt', 11, 16, '2026-11-06 12:16:19'),
(219, 8, 67, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/JPO/2026/11/0001', NULL, 'App\\Models\\Receipt', 11, 16, '2026-11-06 12:16:19'),
(220, 1, 67, NULL, 4, 3, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Jakarta Premium Outlet (RCV/JPO/2026/11/0001)', NULL, 'App\\Models\\Receipt', 11, 16, '2026-11-06 12:16:19'),
(221, 1, 2, NULL, 0, 22, 22, NULL, 0, 0, 0, 'OTHER', 'Stok Nov 26', NULL, 'App\\Models\\StockBatch', 88, 3, '2026-11-09 03:52:38'),
(222, 1, 1, NULL, 0, 3, 3, NULL, 0, 0, 0, 'CORRECTION', 'Stok Nov 26', NULL, 'App\\Models\\StockBatch', 89, 3, '2026-11-09 03:53:13'),
(223, 1, 3, NULL, 0, 3, 3, NULL, 0, 0, 0, 'CORRECTION', 'Stok Nov 26', NULL, 'App\\Models\\StockBatch', 90, 3, '2026-11-09 03:55:51'),
(224, 1, 3, NULL, 3, 3, 0, NULL, 0, 0, 0, 'CORRECTION', 'Stok Nov 26', NULL, 'App\\Models\\StockBatch', 91, 3, '2026-11-09 03:55:52'),
(225, 1, 3, NULL, 3, 2, -1, NULL, 0, 0, 0, 'CORRECTION', 'Stok Nov 26', NULL, 'App\\Models\\StockBatch', 92, 3, '2026-11-09 03:56:07'),
(226, 1, 4, NULL, 3, 25, 22, NULL, 0, 0, 0, 'CORRECTION', 'Stok Nov 26', NULL, 'App\\Models\\StockBatch', 93, 3, '2026-11-09 03:56:45'),
(227, 1, 5, NULL, 0, 22, 22, NULL, 0, 0, 0, 'CORRECTION', 'Stok Nov 26', NULL, 'App\\Models\\StockBatch', 94, 3, '2026-11-09 03:57:21'),
(228, 1, 6, NULL, 23, 60, 37, NULL, 0, 0, 0, 'MANUAL_UPDATE', 'Stok Nov 26', NULL, 'App\\Models\\StockBatch', 95, 3, '2026-11-09 04:02:37'),
(229, 1, 46, NULL, 0, 11, 11, NULL, 0, 0, 0, 'CORRECTION', 'Stok Nov 26', NULL, 'App\\Models\\StockBatch', 96, 3, '2026-11-09 04:03:14'),
(230, 1, 7, NULL, 1, 9, 8, NULL, 0, 0, 0, 'CORRECTION', 'Stok Nov 26', NULL, 'App\\Models\\StockBatch', 97, 3, '2026-11-09 04:03:56'),
(231, 1, 9, NULL, 3, 8, 5, NULL, 0, 0, 0, 'CORRECTION', 'Stok Nov 26', NULL, 'App\\Models\\StockBatch', 98, 3, '2026-11-09 04:04:54'),
(232, 1, 9, NULL, 8, 8, 0, NULL, 0, 0, 0, 'CORRECTION', 'Stok Nov 26', NULL, 'App\\Models\\StockBatch', 99, 3, '2026-11-09 04:04:55'),
(233, 1, 45, NULL, 8, 6, -2, NULL, 0, 0, 0, 'CORRECTION', 'Stok Nov 26', NULL, 'App\\Models\\StockBatch', 100, 3, '2026-11-09 04:05:35'),
(234, 1, 36, NULL, 6, 5, -1, NULL, 0, 0, 0, 'CORRECTION', 'Stok Nov 26', NULL, 'App\\Models\\StockBatch', 101, 3, '2026-11-09 04:06:03'),
(235, 1, 77, NULL, 0, 12, 12, NULL, 0, 0, 0, 'CORRECTION', 'Stok Nov 26', NULL, 'App\\Models\\StockBatch', 102, 3, '2026-11-09 04:06:44'),
(236, 1, 75, NULL, 0, 12, 12, NULL, 0, 0, 0, 'CORRECTION', 'Stok Nov 26', NULL, 'App\\Models\\StockBatch', 103, 3, '2026-11-09 04:07:17'),
(237, 1, 91, NULL, 0, 12, 12, NULL, 0, 0, 0, 'CORRECTION', 'Stok Nov 26', NULL, 'App\\Models\\StockBatch', 104, 3, '2026-11-09 04:07:32'),
(238, 1, 89, NULL, 0, 12, 12, NULL, 0, 0, 0, 'CORRECTION', 'Stok Nov 26', NULL, 'App\\Models\\StockBatch', 105, 3, '2026-11-09 04:07:43'),
(239, 1, 14, NULL, 0, 12, 12, NULL, 0, 0, 0, 'CORRECTION', 'Stok Nov 26', NULL, 'App\\Models\\StockBatch', 106, 3, '2026-11-09 04:10:26'),
(240, 1, 12, NULL, 0, 9, 9, NULL, 0, 0, 0, 'CORRECTION', 'Stok Nov 26', NULL, 'App\\Models\\StockBatch', 107, 3, '2026-11-09 04:10:47'),
(241, 1, 74, NULL, 0, 6, 6, NULL, 0, 0, 0, 'CORRECTION', 'Stok Nov 26', NULL, 'App\\Models\\StockBatch', 108, 3, '2026-11-09 04:11:16'),
(242, 1, 15, NULL, 4, 12, 8, NULL, 0, 0, 0, 'CORRECTION', 'Stok Nov 26', NULL, 'App\\Models\\StockBatch', 109, 3, '2026-11-09 04:11:43'),
(243, 1, 37, NULL, 0, 7, 7, NULL, 0, 0, 0, 'CORRECTION', 'Stok Nov 26', NULL, 'App\\Models\\StockBatch', 110, 3, '2026-11-09 04:13:46'),
(244, 1, 35, NULL, 1, 4, 3, NULL, 0, 0, 0, 'CORRECTION', 'Stok Nov 26', NULL, 'App\\Models\\StockBatch', 111, 3, '2026-11-09 04:14:17'),
(245, 1, 16, NULL, 0, 12, 12, NULL, 0, 0, 0, 'CORRECTION', 'Stok Nov 26', NULL, 'App\\Models\\StockBatch', 112, 3, '2026-11-09 04:14:31'),
(246, 1, 38, NULL, 3, 12, 9, NULL, 0, 0, 0, 'CORRECTION', 'Stok Nov 26', NULL, 'App\\Models\\StockBatch', 113, 3, '2026-11-09 04:14:49'),
(247, 1, 39, NULL, 6, 7, 1, NULL, 0, 0, 0, 'CORRECTION', 'Stok Nov 26', NULL, 'App\\Models\\StockBatch', 114, 3, '2026-11-09 04:15:04'),
(248, 1, 17, NULL, 0, 12, 12, NULL, 0, 0, 0, 'CORRECTION', 'Stok Nov 26', NULL, 'App\\Models\\StockBatch', 115, 3, '2026-11-09 04:15:18'),
(249, 1, 21, NULL, 17, 28, 11, NULL, 0, 0, 0, 'CORRECTION', 'Stok Nov 26', NULL, 'App\\Models\\StockBatch', 116, 3, '2026-11-09 04:16:11'),
(250, 1, 23, NULL, 3, 2, -1, NULL, 0, 0, 0, 'CORRECTION', 'Stok Nov 26', NULL, 'App\\Models\\StockBatch', 117, 3, '2026-11-09 04:16:31'),
(251, 1, 64, NULL, 3, 6, 3, NULL, 0, 0, 0, 'CORRECTION', 'Stok Nov 26', NULL, 'App\\Models\\StockBatch', 118, 3, '2026-11-09 04:16:56'),
(252, 1, 64, NULL, 6, 6, 0, NULL, 0, 0, 0, 'CORRECTION', 'Stok Nov 26', NULL, 'App\\Models\\StockBatch', 119, 3, '2026-11-09 04:16:56'),
(253, 1, 65, NULL, 1, 7, 6, NULL, 0, 0, 0, 'CORRECTION', 'Stok Nov 26', NULL, 'App\\Models\\StockBatch', 120, 3, '2026-11-09 04:17:07'),
(254, 1, 68, NULL, 0, 7, 7, NULL, 0, 0, 0, 'CORRECTION', 'Stok Nov 26', NULL, 'App\\Models\\StockBatch', 121, 3, '2026-11-09 04:18:02'),
(255, 1, 25, NULL, 0, 5, 5, NULL, 0, 0, 0, 'CORRECTION', 'Stok Nov 26', NULL, 'App\\Models\\StockBatch', 122, 3, '2026-11-09 04:18:20'),
(256, 1, 22, NULL, 0, 12, 12, NULL, 0, 0, 0, 'CORRECTION', 'Stok Nov 26', NULL, 'App\\Models\\StockBatch', 123, 3, '2026-11-09 04:18:32'),
(257, 7, 67, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PI/2026/11/0001', NULL, 'App\\Models\\Receipt', 12, 14, '2026-11-12 07:11:24'),
(258, 1, 67, NULL, 3, 2, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Plaza Indonesia (RCV/PI/2026/11/0001)', NULL, 'App\\Models\\Receipt', 12, 14, '2026-11-12 07:11:24'),
(259, 7, 7, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PI/2026/11/0001', NULL, 'App\\Models\\Receipt', 12, 14, '2026-11-12 07:11:24'),
(260, 1, 7, NULL, 9, 8, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Plaza Indonesia (RCV/PI/2026/11/0001)', NULL, 'App\\Models\\Receipt', 12, 14, '2026-11-12 07:11:24'),
(261, 7, 6, NULL, 0, 2, 2, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PI/2026/11/0001', NULL, 'App\\Models\\Receipt', 12, 14, '2026-11-12 07:11:24'),
(262, 1, 6, NULL, 60, 58, -2, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Plaza Indonesia (RCV/PI/2026/11/0001)', NULL, 'App\\Models\\Receipt', 12, 14, '2026-11-12 07:11:24'),
(263, 7, 40, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PI/2026/11/0001', NULL, 'App\\Models\\Receipt', 12, 14, '2026-11-12 07:11:24'),
(264, 1, 40, NULL, 7, 6, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Plaza Indonesia (RCV/PI/2026/11/0001)', NULL, 'App\\Models\\Receipt', 12, 14, '2026-11-12 07:11:24'),
(265, 7, 15, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PI/2026/11/0001', NULL, 'App\\Models\\Receipt', 12, 14, '2026-11-12 07:11:24'),
(266, 1, 15, NULL, 12, 11, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Plaza Indonesia (RCV/PI/2026/11/0001)', NULL, 'App\\Models\\Receipt', 12, 14, '2026-11-12 07:11:24'),
(267, 7, 25, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PI/2026/11/0001', NULL, 'App\\Models\\Receipt', 12, 14, '2026-11-12 07:11:24'),
(268, 1, 25, NULL, 5, 4, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Plaza Indonesia (RCV/PI/2026/11/0001)', NULL, 'App\\Models\\Receipt', 12, 14, '2026-11-12 07:11:24'),
(269, 6, 2, NULL, 1, 2, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PS/2026/11/0002', NULL, 'App\\Models\\Receipt', 13, 11, '2026-11-14 03:29:03'),
(270, 1, 2, NULL, 22, 21, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Plaza Senayan (RCV/PS/2026/11/0002)', NULL, 'App\\Models\\Receipt', 13, 11, '2026-11-14 03:29:03'),
(271, 6, 21, NULL, 0, 2, 2, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PS/2026/11/0002', NULL, 'App\\Models\\Receipt', 13, 11, '2026-11-14 03:29:03'),
(272, 1, 21, NULL, 28, 26, -2, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Plaza Senayan (RCV/PS/2026/11/0002)', NULL, 'App\\Models\\Receipt', 13, 11, '2026-11-14 03:29:03'),
(273, 7, 6, NULL, 2, 4, 2, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PI/2026/11/0003', NULL, 'App\\Models\\Receipt', 15, 14, '2026-11-14 04:33:56'),
(274, 1, 6, NULL, 58, 56, -2, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Plaza Indonesia (RCV/PI/2026/11/0003)', NULL, 'App\\Models\\Receipt', 15, 14, '2026-11-14 04:33:56'),
(275, 7, 21, NULL, 0, 2, 2, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PI/2026/11/0003', NULL, 'App\\Models\\Receipt', 15, 14, '2026-11-14 04:33:56'),
(276, 1, 21, NULL, 26, 24, -2, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Plaza Indonesia (RCV/PI/2026/11/0003)', NULL, 'App\\Models\\Receipt', 15, 14, '2026-11-14 04:33:56'),
(277, 9, 6, NULL, 2, 3, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/KOKAS/2026/11/0002', NULL, 'App\\Models\\Receipt', 16, 13, '2026-11-14 05:39:37'),
(278, 1, 6, NULL, 56, 55, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Kota Kasablanka (RCV/KOKAS/2026/11/0002)', NULL, 'App\\Models\\Receipt', 16, 13, '2026-11-14 05:39:37'),
(279, 9, 15, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/KOKAS/2026/11/0002', NULL, 'App\\Models\\Receipt', 16, 13, '2026-11-14 05:39:37'),
(280, 1, 15, NULL, 11, 10, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Kota Kasablanka (RCV/KOKAS/2026/11/0002)', NULL, 'App\\Models\\Receipt', 16, 13, '2026-11-14 05:39:37'),
(281, 9, 1, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/KOKAS/2026/11/0002', NULL, 'App\\Models\\Receipt', 16, 13, '2026-11-14 05:39:37'),
(282, 1, 1, NULL, 3, 2, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Kota Kasablanka (RCV/KOKAS/2026/11/0002)', NULL, 'App\\Models\\Receipt', 16, 13, '2026-11-14 05:39:37'),
(283, 5, 1, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PIM/2026/11/0002', NULL, 'App\\Models\\Receipt', 17, 15, '2026-11-14 06:49:47'),
(284, 1, 1, NULL, 2, 1, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Pondok Indah Mall (RCV/PIM/2026/11/0002)', NULL, 'App\\Models\\Receipt', 17, 15, '2026-11-14 06:49:47'),
(285, 5, 5, NULL, 0, 2, 2, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PIM/2026/11/0002', NULL, 'App\\Models\\Receipt', 17, 15, '2026-11-14 06:49:47'),
(286, 1, 5, NULL, 22, 20, -2, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Pondok Indah Mall (RCV/PIM/2026/11/0002)', NULL, 'App\\Models\\Receipt', 17, 15, '2026-11-14 06:49:47'),
(287, 5, 6, NULL, 2, 4, 2, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PIM/2026/11/0002', NULL, 'App\\Models\\Receipt', 17, 15, '2026-11-14 06:49:47'),
(288, 1, 6, NULL, 55, 53, -2, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Pondok Indah Mall (RCV/PIM/2026/11/0002)', NULL, 'App\\Models\\Receipt', 17, 15, '2026-11-14 06:49:47'),
(289, 5, 87, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PIM/2026/11/0002', NULL, 'App\\Models\\Receipt', 17, 15, '2026-11-14 06:49:47'),
(290, 1, 87, NULL, 4, 3, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Pondok Indah Mall (RCV/PIM/2026/11/0002)', NULL, 'App\\Models\\Receipt', 17, 15, '2026-11-14 06:49:47'),
(291, 5, 58, NULL, 0, 2, 2, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PIM/2026/11/0002', NULL, 'App\\Models\\Receipt', 17, 15, '2026-11-14 06:49:47'),
(292, 1, 58, NULL, 18, 16, -2, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Pondok Indah Mall (RCV/PIM/2026/11/0002)', NULL, 'App\\Models\\Receipt', 17, 15, '2026-11-14 06:49:47'),
(293, 5, 91, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PIM/2026/11/0002', NULL, 'App\\Models\\Receipt', 17, 15, '2026-11-14 06:49:47'),
(294, 1, 91, NULL, 12, 11, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Pondok Indah Mall (RCV/PIM/2026/11/0002)', NULL, 'App\\Models\\Receipt', 17, 15, '2026-11-14 06:49:47'),
(295, 2, 38, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PP/2026/11/0002', NULL, 'App\\Models\\Receipt', 18, 18, '2026-11-14 08:03:15'),
(296, 1, 38, NULL, 12, 11, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Pacific Place (RCV/PP/2026/11/0002)', NULL, 'App\\Models\\Receipt', 18, 18, '2026-11-14 08:03:15'),
(297, 2, 4, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PP/2026/11/0002', NULL, 'App\\Models\\Receipt', 18, 18, '2026-11-14 08:03:15'),
(298, 1, 4, NULL, 25, 24, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Pacific Place (RCV/PP/2026/11/0002)', NULL, 'App\\Models\\Receipt', 18, 18, '2026-11-14 08:03:15'),
(299, 1, 67, NULL, 2, 10, 8, NULL, 0, 0, 0, 'CORRECTION', 'penyesuaian', NULL, 'App\\Models\\StockBatch', 124, 3, '2026-11-15 04:12:48'),
(300, 1, 67, NULL, 10, 10, 0, NULL, 0, 0, 0, 'CORRECTION', 'penyesuaian', NULL, 'App\\Models\\StockBatch', 125, 3, '2026-11-15 04:12:49'),
(301, 4, 1, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/SC/2026/11/0003', NULL, 'App\\Models\\Receipt', 21, 10, '2026-11-15 04:51:39'),
(302, 1, 1, NULL, 1, 0, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Senayan City (RCV/SC/2026/11/0003)', NULL, 'App\\Models\\Receipt', 21, 10, '2026-11-15 04:51:39'),
(303, 4, 46, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/SC/2026/11/0003', NULL, 'App\\Models\\Receipt', 21, 10, '2026-11-15 04:51:39'),
(304, 1, 46, NULL, 11, 10, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Senayan City (RCV/SC/2026/11/0003)', NULL, 'App\\Models\\Receipt', 21, 10, '2026-11-15 04:51:39'),
(305, 4, 6, NULL, 0, 2, 2, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/SC/2026/11/0003', NULL, 'App\\Models\\Receipt', 21, 10, '2026-11-15 04:51:39'),
(306, 1, 6, NULL, 53, 51, -2, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Senayan City (RCV/SC/2026/11/0003)', NULL, 'App\\Models\\Receipt', 21, 10, '2026-11-15 04:51:39'),
(307, 6, 67, NULL, 1, 2, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PS/2026/11/0003', NULL, 'App\\Models\\Receipt', 22, 11, '2026-11-20 08:35:35'),
(308, 1, 67, NULL, 10, 9, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Plaza Senayan (RCV/PS/2026/11/0003)', NULL, 'App\\Models\\Receipt', 22, 11, '2026-11-20 08:35:35'),
(309, 6, 5, NULL, 2, 4, 2, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PS/2026/11/0003', NULL, 'App\\Models\\Receipt', 22, 11, '2026-11-20 08:35:35'),
(310, 1, 5, NULL, 20, 18, -2, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Plaza Senayan (RCV/PS/2026/11/0003)', NULL, 'App\\Models\\Receipt', 22, 11, '2026-11-20 08:35:35'),
(311, 6, 15, NULL, 0, 3, 3, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PS/2026/11/0003', NULL, 'App\\Models\\Receipt', 22, 11, '2026-11-20 08:35:35'),
(312, 1, 15, NULL, 10, 7, -3, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Plaza Senayan (RCV/PS/2026/11/0003)', NULL, 'App\\Models\\Receipt', 22, 11, '2026-11-20 08:35:35'),
(313, 6, 46, NULL, 0, 2, 2, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PS/2026/11/0003', NULL, 'App\\Models\\Receipt', 22, 11, '2026-11-20 08:35:35'),
(314, 1, 46, NULL, 10, 8, -2, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Plaza Senayan (RCV/PS/2026/11/0003)', NULL, 'App\\Models\\Receipt', 22, 11, '2026-11-20 08:35:35'),
(315, 6, 6, NULL, 0, 2, 2, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PS/2026/11/0003', NULL, 'App\\Models\\Receipt', 22, 11, '2026-11-20 08:35:35'),
(316, 1, 6, NULL, 51, 49, -2, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Plaza Senayan (RCV/PS/2026/11/0003)', NULL, 'App\\Models\\Receipt', 22, 11, '2026-11-20 08:35:35'),
(317, 6, 78, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PS/2026/11/0003', NULL, 'App\\Models\\Receipt', 22, 11, '2026-11-20 08:35:35'),
(318, 1, 78, NULL, 4, 3, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Plaza Senayan (RCV/PS/2026/11/0003)', NULL, 'App\\Models\\Receipt', 22, 11, '2026-11-20 08:35:35'),
(319, 2, 7, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PP/2026/11/0004', NULL, 'App\\Models\\Receipt', 23, 18, '2026-11-20 08:36:30'),
(320, 1, 7, NULL, 8, 7, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Pacific Place (RCV/PP/2026/11/0004)', NULL, 'App\\Models\\Receipt', 23, 18, '2026-11-20 08:36:30'),
(321, 2, 6, NULL, 1, 3, 2, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PP/2026/11/0004', NULL, 'App\\Models\\Receipt', 23, 18, '2026-11-20 08:36:30'),
(322, 1, 6, NULL, 49, 47, -2, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Pacific Place (RCV/PP/2026/11/0004)', NULL, 'App\\Models\\Receipt', 23, 18, '2026-11-20 08:36:30'),
(323, 2, 21, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PP/2026/11/0004', NULL, 'App\\Models\\Receipt', 23, 18, '2026-11-20 08:36:30');
INSERT INTO `stock_movements` (`id`, `store_id`, `item_id`, `supplier_id`, `previous_quantity`, `new_quantity`, `quantity_difference`, `unit_cost`, `movement_value`, `previous_value`, `new_value`, `movement_type`, `reason`, `notes`, `reference_type`, `reference_id`, `created_by`, `created_at`) VALUES
(324, 1, 21, NULL, 24, 23, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Pacific Place (RCV/PP/2026/11/0004)', NULL, 'App\\Models\\Receipt', 23, 18, '2026-11-20 08:36:30'),
(325, 2, 67, NULL, 1, 2, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PP/2026/11/0004', NULL, 'App\\Models\\Receipt', 23, 18, '2026-11-20 08:36:30'),
(326, 1, 67, NULL, 9, 8, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Pacific Place (RCV/PP/2026/11/0004)', NULL, 'App\\Models\\Receipt', 23, 18, '2026-11-20 08:36:30'),
(327, 9, 5, NULL, 0, 2, 2, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/KOKAS/2026/11/0003', NULL, 'App\\Models\\Receipt', 24, 13, '2026-11-20 09:33:36'),
(328, 1, 5, NULL, 18, 16, -2, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Kota Kasablanka (RCV/KOKAS/2026/11/0003)', NULL, 'App\\Models\\Receipt', 24, 13, '2026-11-20 09:33:36'),
(329, 9, 6, NULL, 3, 4, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/KOKAS/2026/11/0003', NULL, 'App\\Models\\Receipt', 24, 13, '2026-11-20 09:33:36'),
(330, 1, 6, NULL, 47, 46, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Kota Kasablanka (RCV/KOKAS/2026/11/0003)', NULL, 'App\\Models\\Receipt', 24, 13, '2026-11-20 09:33:36'),
(331, 9, 67, NULL, 1, 2, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/KOKAS/2026/11/0003', NULL, 'App\\Models\\Receipt', 24, 13, '2026-11-20 09:33:36'),
(332, 1, 67, NULL, 8, 7, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Kota Kasablanka (RCV/KOKAS/2026/11/0003)', NULL, 'App\\Models\\Receipt', 24, 13, '2026-11-20 09:33:36'),
(333, 9, 2, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/KOKAS/2026/11/0003', NULL, 'App\\Models\\Receipt', 24, 13, '2026-11-20 09:33:36'),
(334, 1, 2, NULL, 21, 20, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Kota Kasablanka (RCV/KOKAS/2026/11/0003)', NULL, 'App\\Models\\Receipt', 24, 13, '2026-11-20 09:33:36'),
(335, 13, 4, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/GI/2026/11/0002', NULL, 'App\\Models\\Receipt', 25, 9, '2026-11-20 11:30:00'),
(336, 1, 4, NULL, 24, 23, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Grand Indonesia (RCV/GI/2026/11/0002)', NULL, 'App\\Models\\Receipt', 25, 9, '2026-11-20 11:30:00'),
(337, 13, 2, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/GI/2026/11/0002', NULL, 'App\\Models\\Receipt', 25, 9, '2026-11-20 11:30:00'),
(338, 1, 2, NULL, 20, 19, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Grand Indonesia (RCV/GI/2026/11/0002)', NULL, 'App\\Models\\Receipt', 25, 9, '2026-11-20 11:30:00'),
(339, 13, 6, NULL, 2, 4, 2, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/GI/2026/11/0002', NULL, 'App\\Models\\Receipt', 25, 9, '2026-11-20 11:30:00'),
(340, 1, 6, NULL, 46, 44, -2, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Grand Indonesia (RCV/GI/2026/11/0002)', NULL, 'App\\Models\\Receipt', 25, 9, '2026-11-20 11:30:00'),
(341, 13, 67, NULL, 1, 2, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/GI/2026/11/0002', NULL, 'App\\Models\\Receipt', 25, 9, '2026-11-20 11:30:00'),
(342, 1, 67, NULL, 7, 6, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Grand Indonesia (RCV/GI/2026/11/0002)', NULL, 'App\\Models\\Receipt', 25, 9, '2026-11-20 11:30:00'),
(343, 13, 7, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/GI/2026/11/0002', NULL, 'App\\Models\\Receipt', 25, 9, '2026-11-20 11:30:00'),
(344, 1, 7, NULL, 7, 6, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Grand Indonesia (RCV/GI/2026/11/0002)', NULL, 'App\\Models\\Receipt', 25, 9, '2026-11-20 11:30:00'),
(345, 13, 15, NULL, 1, 2, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/GI/2026/11/0002', NULL, 'App\\Models\\Receipt', 25, 9, '2026-11-20 11:30:00'),
(346, 1, 15, NULL, 7, 6, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Grand Indonesia (RCV/GI/2026/11/0002)', NULL, 'App\\Models\\Receipt', 25, 9, '2026-11-20 11:30:00'),
(347, 13, 19, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/GI/2026/11/0002', NULL, 'App\\Models\\Receipt', 25, 9, '2026-11-20 11:30:00'),
(348, 1, 19, NULL, 8, 7, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Grand Indonesia (RCV/GI/2026/11/0002)', NULL, 'App\\Models\\Receipt', 25, 9, '2026-11-20 11:30:00'),
(349, 13, 75, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/GI/2026/11/0002', NULL, 'App\\Models\\Receipt', 25, 9, '2026-11-20 11:30:00'),
(350, 1, 75, NULL, 12, 11, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Grand Indonesia (RCV/GI/2026/11/0002)', NULL, 'App\\Models\\Receipt', 25, 9, '2026-11-20 11:30:00'),
(351, 4, 12, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/SC/2026/11/0004', NULL, 'App\\Models\\Receipt', 26, 10, '2026-11-21 05:44:01'),
(352, 1, 12, NULL, 9, 8, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Senayan City (RCV/SC/2026/11/0004)', NULL, 'App\\Models\\Receipt', 26, 10, '2026-11-21 05:44:01'),
(353, 4, 6, NULL, 2, 4, 2, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/SC/2026/11/0004', NULL, 'App\\Models\\Receipt', 26, 10, '2026-11-21 05:44:01'),
(354, 1, 6, NULL, 44, 42, -2, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Senayan City (RCV/SC/2026/11/0004)', NULL, 'App\\Models\\Receipt', 26, 10, '2026-11-21 05:44:01'),
(355, 4, 45, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/SC/2026/11/0004', NULL, 'App\\Models\\Receipt', 26, 10, '2026-11-21 05:44:01'),
(356, 1, 45, NULL, 6, 5, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Senayan City (RCV/SC/2026/11/0004)', NULL, 'App\\Models\\Receipt', 26, 10, '2026-11-21 05:44:01'),
(357, 8, 67, NULL, 1, 2, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/JPO/2026/11/0003', NULL, 'App\\Models\\Receipt', 28, 16, '2026-11-21 08:22:25'),
(358, 1, 67, NULL, 6, 5, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Jakarta Premium Outlet (RCV/JPO/2026/11/0003)', NULL, 'App\\Models\\Receipt', 28, 16, '2026-11-21 08:22:25'),
(359, 8, 7, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/JPO/2026/11/0003', NULL, 'App\\Models\\Receipt', 28, 16, '2026-11-21 08:22:25'),
(360, 1, 7, NULL, 6, 5, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Jakarta Premium Outlet (RCV/JPO/2026/11/0003)', NULL, 'App\\Models\\Receipt', 28, 16, '2026-11-21 08:22:25'),
(361, 8, 5, NULL, 4, 8, 4, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/JPO/2026/11/0003', NULL, 'App\\Models\\Receipt', 28, 16, '2026-11-21 08:22:25'),
(362, 1, 5, NULL, 16, 12, -4, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Jakarta Premium Outlet (RCV/JPO/2026/11/0003)', NULL, 'App\\Models\\Receipt', 28, 16, '2026-11-21 08:22:25'),
(363, 8, 6, NULL, 4, 5, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/JPO/2026/11/0003', NULL, 'App\\Models\\Receipt', 28, 16, '2026-11-21 08:22:25'),
(364, 1, 6, NULL, 42, 41, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Jakarta Premium Outlet (RCV/JPO/2026/11/0003)', NULL, 'App\\Models\\Receipt', 28, 16, '2026-11-21 08:22:25'),
(365, 8, 15, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/JPO/2026/11/0003', NULL, 'App\\Models\\Receipt', 28, 16, '2026-11-21 08:22:25'),
(366, 1, 15, NULL, 6, 5, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Jakarta Premium Outlet (RCV/JPO/2026/11/0003)', NULL, 'App\\Models\\Receipt', 28, 16, '2026-11-21 08:22:25'),
(367, 8, 22, NULL, 0, 2, 2, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/JPO/2026/11/0003', NULL, 'App\\Models\\Receipt', 28, 16, '2026-11-21 08:22:25'),
(368, 1, 22, NULL, 12, 10, -2, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Jakarta Premium Outlet (RCV/JPO/2026/11/0003)', NULL, 'App\\Models\\Receipt', 28, 16, '2026-11-21 08:22:25'),
(369, 5, 67, NULL, 1, 2, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PIM/2026/11/0003', NULL, 'App\\Models\\Receipt', 29, 15, '2026-11-21 09:25:24'),
(370, 1, 67, NULL, 5, 4, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Pondok Indah Mall (RCV/PIM/2026/11/0003)', NULL, 'App\\Models\\Receipt', 29, 15, '2026-11-21 09:25:24'),
(371, 5, 4, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PIM/2026/11/0003', NULL, 'App\\Models\\Receipt', 29, 15, '2026-11-21 09:25:24'),
(372, 1, 4, NULL, 23, 22, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Pondok Indah Mall (RCV/PIM/2026/11/0003)', NULL, 'App\\Models\\Receipt', 29, 15, '2026-11-21 09:25:24'),
(373, 5, 89, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PIM/2026/11/0003', NULL, 'App\\Models\\Receipt', 29, 15, '2026-11-21 09:25:24'),
(374, 1, 89, NULL, 12, 11, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Pondok Indah Mall (RCV/PIM/2026/11/0003)', NULL, 'App\\Models\\Receipt', 29, 15, '2026-11-21 09:25:24'),
(375, 5, 22, NULL, 1, 3, 2, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PIM/2026/11/0003', NULL, 'App\\Models\\Receipt', 29, 15, '2026-11-21 09:25:24'),
(376, 1, 22, NULL, 10, 8, -2, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Pondok Indah Mall (RCV/PIM/2026/11/0003)', NULL, 'App\\Models\\Receipt', 29, 15, '2026-11-21 09:25:24'),
(377, 5, 14, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PIM/2026/11/0003', NULL, 'App\\Models\\Receipt', 29, 15, '2026-11-21 09:25:24'),
(378, 1, 14, NULL, 12, 11, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Pondok Indah Mall (RCV/PIM/2026/11/0003)', NULL, 'App\\Models\\Receipt', 29, 15, '2026-11-21 09:25:24'),
(379, 5, 46, NULL, 0, 2, 2, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PIM/2026/11/0003', NULL, 'App\\Models\\Receipt', 29, 15, '2026-11-21 09:25:24'),
(380, 1, 46, NULL, 8, 6, -2, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Pondok Indah Mall (RCV/PIM/2026/11/0003)', NULL, 'App\\Models\\Receipt', 29, 15, '2026-11-21 09:25:24'),
(381, 5, 2, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PIM/2026/11/0003', NULL, 'App\\Models\\Receipt', 29, 15, '2026-11-21 09:25:24'),
(382, 1, 2, NULL, 19, 18, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Pondok Indah Mall (RCV/PIM/2026/11/0003)', NULL, 'App\\Models\\Receipt', 29, 15, '2026-11-21 09:25:24'),
(383, 5, 24, NULL, 0, 2, 2, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PIM/2026/11/0003', NULL, 'App\\Models\\Receipt', 29, 15, '2026-11-21 09:25:24'),
(384, 1, 24, NULL, 9, 7, -2, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Pondok Indah Mall (RCV/PIM/2026/11/0003)', NULL, 'App\\Models\\Receipt', 29, 15, '2026-11-21 09:25:24'),
(385, 5, 6, NULL, 4, 6, 2, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PIM/2026/11/0003', NULL, 'App\\Models\\Receipt', 29, 15, '2026-11-21 09:25:24'),
(386, 1, 6, NULL, 41, 39, -2, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Pondok Indah Mall (RCV/PIM/2026/11/0003)', NULL, 'App\\Models\\Receipt', 29, 15, '2026-11-21 09:25:24'),
(387, 5, 5, NULL, 2, 4, 2, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PIM/2026/11/0003', NULL, 'App\\Models\\Receipt', 29, 15, '2026-11-21 09:25:24'),
(388, 1, 5, NULL, 12, 10, -2, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Pondok Indah Mall (RCV/PIM/2026/11/0003)', NULL, 'App\\Models\\Receipt', 29, 15, '2026-11-21 09:25:24'),
(389, 1, 1, NULL, 0, 3, 3, NULL, 0, 0, 0, 'CORRECTION', 'koreksi fisik', NULL, 'App\\Models\\StockBatch', 126, 3, '2026-11-23 06:12:37'),
(390, 1, 1, NULL, 3, 18, 15, NULL, 0, 0, 0, 'CORRECTION', 'koreksi fisik', NULL, 'App\\Models\\StockBatch', 127, 3, '2026-11-23 06:13:04'),
(391, 1, 2, NULL, 18, 1, -17, NULL, 0, 0, 0, 'CORRECTION', 'koreksi fisik', NULL, 'App\\Models\\StockBatch', 128, 3, '2026-11-23 06:13:35'),
(392, 10, 6, NULL, 0, 7, 7, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/MADE/2026/11/0001', NULL, 'App\\Models\\Receipt', 30, 8, '2026-11-25 06:11:39'),
(393, 1, 6, NULL, 39, 32, -7, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Tulola Made (RCV/MADE/2026/11/0001)', NULL, 'App\\Models\\Receipt', 30, 8, '2026-11-25 06:11:39'),
(394, 10, 91, NULL, 0, 3, 3, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/MADE/2026/11/0001', NULL, 'App\\Models\\Receipt', 30, 8, '2026-11-25 06:11:39'),
(395, 1, 91, NULL, 11, 8, -3, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Tulola Made (RCV/MADE/2026/11/0001)', NULL, 'App\\Models\\Receipt', 30, 8, '2026-11-25 06:11:39'),
(396, 10, 21, NULL, 0, 3, 3, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/MADE/2026/11/0001', NULL, 'App\\Models\\Receipt', 30, 8, '2026-11-25 06:11:39'),
(397, 1, 21, NULL, 23, 20, -3, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Tulola Made (RCV/MADE/2026/11/0001)', NULL, 'App\\Models\\Receipt', 30, 8, '2026-11-25 06:11:39'),
(398, 10, 51, NULL, 0, 2, 2, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/MADE/2026/11/0001', NULL, 'App\\Models\\Receipt', 30, 8, '2026-11-25 06:11:39'),
(399, 1, 51, NULL, 3, 1, -2, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Tulola Made (RCV/MADE/2026/11/0001)', NULL, 'App\\Models\\Receipt', 30, 8, '2026-11-25 06:11:39'),
(400, 10, 24, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/MADE/2026/11/0001', NULL, 'App\\Models\\Receipt', 30, 8, '2026-11-25 06:11:39'),
(401, 1, 24, NULL, 7, 6, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Tulola Made (RCV/MADE/2026/11/0001)', NULL, 'App\\Models\\Receipt', 30, 8, '2026-11-25 06:11:39'),
(402, 13, 1, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/GI/2026/11/0003', NULL, 'App\\Models\\Receipt', 31, 9, '2026-11-27 06:27:14'),
(403, 1, 1, NULL, 18, 17, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Grand Indonesia (RCV/GI/2026/11/0003)', NULL, 'App\\Models\\Receipt', 31, 9, '2026-11-27 06:27:14'),
(404, 13, 7, NULL, 1, 2, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/GI/2026/11/0004', NULL, 'App\\Models\\Receipt', 32, 9, '2026-11-27 08:33:43'),
(405, 1, 7, NULL, 5, 4, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Grand Indonesia (RCV/GI/2026/11/0004)', NULL, 'App\\Models\\Receipt', 32, 9, '2026-11-27 08:33:43'),
(406, 13, 15, NULL, 2, 3, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/GI/2026/11/0004', NULL, 'App\\Models\\Receipt', 32, 9, '2026-11-27 08:33:43'),
(407, 1, 15, NULL, 5, 4, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Grand Indonesia (RCV/GI/2026/11/0004)', NULL, 'App\\Models\\Receipt', 32, 9, '2026-11-27 08:33:43'),
(408, 13, 5, NULL, 0, 2, 2, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/GI/2026/11/0004', NULL, 'App\\Models\\Receipt', 32, 9, '2026-11-27 08:33:43'),
(409, 1, 5, NULL, 10, 8, -2, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Grand Indonesia (RCV/GI/2026/11/0004)', NULL, 'App\\Models\\Receipt', 32, 9, '2026-11-27 08:33:43'),
(410, 13, 6, NULL, 4, 6, 2, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/GI/2026/11/0004', NULL, 'App\\Models\\Receipt', 32, 9, '2026-11-27 08:33:43'),
(411, 1, 6, NULL, 32, 30, -2, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Grand Indonesia (RCV/GI/2026/11/0004)', NULL, 'App\\Models\\Receipt', 32, 9, '2026-11-27 08:33:43'),
(412, 13, 17, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/GI/2026/11/0004', NULL, 'App\\Models\\Receipt', 32, 9, '2026-11-27 08:33:43'),
(413, 1, 17, NULL, 12, 11, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Grand Indonesia (RCV/GI/2026/11/0004)', NULL, 'App\\Models\\Receipt', 32, 9, '2026-11-27 08:33:43'),
(414, 13, 16, NULL, 0, 2, 2, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/GI/2026/11/0004', NULL, 'App\\Models\\Receipt', 32, 9, '2026-11-27 08:33:43'),
(415, 1, 16, NULL, 12, 10, -2, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Grand Indonesia (RCV/GI/2026/11/0004)', NULL, 'App\\Models\\Receipt', 32, 9, '2026-11-27 08:33:43'),
(416, 13, 35, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/GI/2026/11/0004', NULL, 'App\\Models\\Receipt', 32, 9, '2026-11-27 08:33:43'),
(417, 1, 35, NULL, 4, 3, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Grand Indonesia (RCV/GI/2026/11/0004)', NULL, 'App\\Models\\Receipt', 32, 9, '2026-11-27 08:33:43'),
(418, 13, 36, NULL, 0, 2, 2, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/GI/2026/11/0004', NULL, 'App\\Models\\Receipt', 32, 9, '2026-11-27 08:33:43'),
(419, 1, 36, NULL, 5, 3, -2, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Grand Indonesia (RCV/GI/2026/11/0004)', NULL, 'App\\Models\\Receipt', 32, 9, '2026-11-27 08:33:43'),
(420, 13, 22, NULL, 0, 3, 3, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/GI/2026/11/0004', NULL, 'App\\Models\\Receipt', 32, 9, '2026-11-27 08:33:43'),
(421, 1, 22, NULL, 8, 5, -3, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Grand Indonesia (RCV/GI/2026/11/0004)', NULL, 'App\\Models\\Receipt', 32, 9, '2026-11-27 08:33:43'),
(422, 13, 58, NULL, 0, 2, 2, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/GI/2026/11/0004', NULL, 'App\\Models\\Receipt', 32, 9, '2026-11-27 08:33:43'),
(423, 1, 58, NULL, 16, 14, -2, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Grand Indonesia (RCV/GI/2026/11/0004)', NULL, 'App\\Models\\Receipt', 32, 9, '2026-11-27 08:33:43'),
(424, 13, 68, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/GI/2026/11/0004', NULL, 'App\\Models\\Receipt', 32, 9, '2026-11-27 08:33:43'),
(425, 1, 68, NULL, 7, 6, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Grand Indonesia (RCV/GI/2026/11/0004)', NULL, 'App\\Models\\Receipt', 32, 9, '2026-11-27 08:33:43'),
(426, 13, 21, NULL, 0, 3, 3, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/GI/2026/11/0004', NULL, 'App\\Models\\Receipt', 32, 9, '2026-11-27 08:33:43'),
(427, 1, 21, NULL, 20, 17, -3, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Grand Indonesia (RCV/GI/2026/11/0004)', NULL, 'App\\Models\\Receipt', 32, 9, '2026-11-27 08:33:43'),
(428, 13, 24, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/GI/2026/11/0004', NULL, 'App\\Models\\Receipt', 32, 9, '2026-11-27 08:33:43'),
(429, 1, 24, NULL, 6, 5, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Grand Indonesia (RCV/GI/2026/11/0004)', NULL, 'App\\Models\\Receipt', 32, 9, '2026-11-27 08:33:43'),
(430, 7, 67, NULL, 1, 2, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/PI/2026/11/0004', NULL, 'App\\Models\\Receipt', 33, 14, '2026-11-27 08:59:54'),
(431, 1, 67, NULL, 4, 3, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Plaza Indonesia (RCV/PI/2026/11/0004)', NULL, 'App\\Models\\Receipt', 33, 14, '2026-11-27 08:59:54'),
(432, 12, 4, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/BIKU/2026/11/0001', NULL, 'App\\Models\\Receipt', 34, 6, '2026-11-30 12:14:56'),
(433, 1, 4, NULL, 22, 21, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Tulola Biku (RCV/BIKU/2026/11/0001)', NULL, 'App\\Models\\Receipt', 34, 6, '2026-11-30 12:14:56'),
(434, 12, 36, NULL, 0, 2, 2, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/BIKU/2026/11/0001', NULL, 'App\\Models\\Receipt', 34, 6, '2026-11-30 12:14:57'),
(435, 1, 36, NULL, 3, 1, -2, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Tulola Biku (RCV/BIKU/2026/11/0001)', NULL, 'App\\Models\\Receipt', 34, 6, '2026-11-30 12:14:57'),
(436, 12, 5, NULL, 0, 3, 3, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/BIKU/2026/11/0001', NULL, 'App\\Models\\Receipt', 34, 6, '2026-11-30 12:14:57'),
(437, 1, 5, NULL, 8, 5, -3, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Tulola Biku (RCV/BIKU/2026/11/0001)', NULL, 'App\\Models\\Receipt', 34, 6, '2026-11-30 12:14:57'),
(438, 12, 6, NULL, 0, 6, 6, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/BIKU/2026/11/0001', NULL, 'App\\Models\\Receipt', 34, 6, '2026-11-30 12:14:57'),
(439, 1, 6, NULL, 30, 24, -6, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Tulola Biku (RCV/BIKU/2026/11/0001)', NULL, 'App\\Models\\Receipt', 34, 6, '2026-11-30 12:14:57'),
(440, 12, 17, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/BIKU/2026/11/0001', NULL, 'App\\Models\\Receipt', 34, 6, '2026-11-30 12:14:57'),
(441, 1, 17, NULL, 11, 10, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Tulola Biku (RCV/BIKU/2026/11/0001)', NULL, 'App\\Models\\Receipt', 34, 6, '2026-11-30 12:14:57'),
(442, 12, 54, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/BIKU/2026/11/0001', NULL, 'App\\Models\\Receipt', 34, 6, '2026-11-30 12:14:57'),
(443, 1, 54, NULL, 3, 2, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Tulola Biku (RCV/BIKU/2026/11/0001)', NULL, 'App\\Models\\Receipt', 34, 6, '2026-11-30 12:14:57'),
(444, 12, 75, NULL, 0, 2, 2, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/BIKU/2026/11/0001', NULL, 'App\\Models\\Receipt', 34, 6, '2026-11-30 12:14:57'),
(445, 1, 75, NULL, 11, 9, -2, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Tulola Biku (RCV/BIKU/2026/11/0001)', NULL, 'App\\Models\\Receipt', 34, 6, '2026-11-30 12:14:57'),
(446, 12, 12, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/BIKU/2026/11/0001', NULL, 'App\\Models\\Receipt', 34, 6, '2026-11-30 12:14:57'),
(447, 1, 12, NULL, 8, 7, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Tulola Biku (RCV/BIKU/2026/11/0001)', NULL, 'App\\Models\\Receipt', 34, 6, '2026-11-30 12:14:57'),
(448, 12, 46, NULL, 0, 1, 1, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/BIKU/2026/11/0001', NULL, 'App\\Models\\Receipt', 34, 6, '2026-11-30 12:14:57'),
(449, 1, 46, NULL, 6, 5, -1, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Tulola Biku (RCV/BIKU/2026/11/0001)', NULL, 'App\\Models\\Receipt', 34, 6, '2026-11-30 12:14:57'),
(450, 12, 58, NULL, 0, 2, 2, NULL, 0, 0, 0, 'ORDER_RECEIVED', 'Penerimaan RCV/BIKU/2026/11/0001', NULL, 'App\\Models\\Receipt', 34, 6, '2026-11-30 12:14:57'),
(451, 1, 58, NULL, 14, 12, -2, NULL, 0, 0, 0, 'DISTRIBUTION_OUT', 'Distribusi ke Tulola Biku (RCV/BIKU/2026/11/0001)', NULL, 'App\\Models\\Receipt', 34, 6, '2026-11-30 12:14:57'),
(452, 1, 67, NULL, 3, 10, 7, NULL, 0, 0, 0, 'OTHER', 'Tambah stok', 'Tambah stok', 'App\\Models\\StockBatch', 129, 3, '2026-12-07 04:09:18'),
(453, 1, 27, NULL, 0, 5, 5, NULL, 0, 0, 0, 'OTHER', 'Tambah stok', NULL, 'App\\Models\\StockBatch', 130, 3, '2026-12-07 06:28:49'),
(454, 1, 6, NULL, 24, 20, -4, NULL, 0, 0, 0, 'CORRECTION', 'Tambah stok', NULL, 'App\\Models\\StockBatch', 131, 3, '2026-12-14 10:47:54'),
(455, 1, 2, NULL, 1, 4, 3, NULL, 0, 0, 0, 'CORRECTION', 'Tambah stok', NULL, 'App\\Models\\StockBatch', 132, 3, '2026-12-18 03:18:16'),
(456, 1, 93, NULL, 0, 5, 5, NULL, 0, 0, 0, 'CORRECTION', 't', NULL, 'App\\Models\\StockBatch', 133, 3, '2026-12-18 03:19:16'),
(457, 1, 4, NULL, 21, 25, 4, NULL, 0, 0, 0, 'CORRECTION', 'Tambah stok', NULL, 'App\\Models\\StockBatch', 134, 3, '2026-12-18 03:21:47'),
(458, 1, 5, NULL, 5, 32, 27, NULL, 0, 0, 0, 'CORRECTION', 'Tambah stok', NULL, 'App\\Models\\StockBatch', 135, 3, '2026-12-18 03:22:19'),
(459, 1, 46, NULL, 5, 12, 7, NULL, 0, 0, 0, 'CORRECTION', 'Tambah stok', NULL, 'App\\Models\\StockBatch', 136, 3, '2026-12-18 03:22:54'),
(460, 1, 7, NULL, 4, 10, 6, NULL, 0, 0, 0, 'CORRECTION', 'Tambah stok', NULL, 'App\\Models\\StockBatch', 137, 3, '2026-12-18 03:23:17'),
(461, 1, 77, NULL, 12, 13, 1, NULL, 0, 0, 0, 'CORRECTION', 'Tambah stok', NULL, 'App\\Models\\StockBatch', 138, 3, '2026-12-18 03:23:57'),
(462, 1, 89, NULL, 11, 12, 1, NULL, 0, 0, 0, 'CORRECTION', 'Tambah stok', NULL, 'App\\Models\\StockBatch', 139, 3, '2026-12-18 03:24:12'),
(463, 1, 91, NULL, 8, 13, 5, NULL, 0, 0, 0, 'CORRECTION', 'Tambah stok', NULL, 'App\\Models\\StockBatch', 140, 3, '2026-12-18 03:24:31'),
(464, 1, 14, NULL, 11, 13, 2, NULL, 0, 0, 0, 'CORRECTION', 'Tambah stok', NULL, 'App\\Models\\StockBatch', 141, 3, '2026-12-18 03:24:54'),
(465, 1, 12, NULL, 7, 12, 5, NULL, 0, 0, 0, 'CORRECTION', 'Tambah stok', NULL, 'App\\Models\\StockBatch', 142, 3, '2026-12-18 03:26:04'),
(466, 1, 14, NULL, 13, 12, -1, NULL, 0, 0, 0, 'CORRECTION', 'Tambah stok', NULL, 'App\\Models\\StockBatch', 143, 3, '2026-12-18 08:09:19'),
(467, 1, 15, NULL, 4, 12, 8, NULL, 0, 0, 0, 'CORRECTION', 'Tambah stok', NULL, 'App\\Models\\StockBatch', 144, 3, '2026-12-18 08:10:03'),
(468, 1, 35, NULL, 3, 7, 4, NULL, 0, 0, 0, 'CORRECTION', 'Tambah stok', NULL, 'App\\Models\\StockBatch', 145, 3, '2026-12-18 08:10:59'),
(469, 1, 40, NULL, 6, 7, 1, NULL, 0, 0, 0, 'CORRECTION', 'Tambah stok', NULL, 'App\\Models\\StockBatch', 146, 3, '2026-12-18 08:11:22'),
(470, 1, 16, NULL, 10, 12, 2, NULL, 0, 0, 0, 'CORRECTION', 'Tambah stok', NULL, 'App\\Models\\StockBatch', 147, 3, '2026-12-18 08:11:48'),
(471, 1, 38, NULL, 11, 12, 1, NULL, 0, 0, 0, 'CORRECTION', 'Tambah stok', NULL, 'App\\Models\\StockBatch', 148, 3, '2026-12-18 08:12:07'),
(472, 1, 17, NULL, 10, 12, 2, NULL, 0, 0, 0, 'CORRECTION', 'Tambah stok', NULL, 'App\\Models\\StockBatch', 149, 3, '2026-12-18 08:12:24'),
(473, 1, 21, NULL, 17, 28, 11, NULL, 0, 0, 0, 'CORRECTION', 'Tambah stok', NULL, 'App\\Models\\StockBatch', 150, 3, '2026-12-18 08:13:19'),
(474, 1, 61, NULL, 8, 12, 4, NULL, 0, 0, 0, 'CORRECTION', 'Tambah stok', NULL, 'App\\Models\\StockBatch', 151, 3, '2026-12-18 08:14:03'),
(475, 1, 22, NULL, 5, 12, 7, NULL, 0, 0, 0, 'CORRECTION', 'Tambah stok', NULL, 'App\\Models\\StockBatch', 152, 3, '2026-12-18 08:14:21'),
(476, 1, 60, NULL, 10, 12, 2, NULL, 0, 0, 0, 'CORRECTION', 'Tambah stok', NULL, 'App\\Models\\StockBatch', 153, 3, '2026-12-18 08:14:37'),
(477, 1, 68, NULL, 6, 7, 1, NULL, 0, 0, 0, 'CORRECTION', 'Tambah stok', NULL, 'App\\Models\\StockBatch', 154, 3, '2026-12-18 08:15:11'),
(478, 1, 68, NULL, 7, 7, 0, NULL, 0, 0, 0, 'CORRECTION', 'Tambah stok', NULL, 'App\\Models\\StockBatch', 155, 3, '2026-12-18 08:15:12'),
(479, 1, 71, NULL, 0, 5, 5, NULL, 0, 0, 0, 'CORRECTION', 'Tambah stok', NULL, 'App\\Models\\StockBatch', 156, 3, '2026-12-18 08:17:03'),
(480, 1, 36, NULL, 1, 8, 7, NULL, 0, 0, 0, 'CORRECTION', 'Tambah stok', NULL, 'App\\Models\\StockBatch', 157, 3, '2026-12-18 08:17:47'),
(481, 1, 81, NULL, 0, 2, 2, NULL, 0, 0, 0, 'CORRECTION', 'Tambah stok', NULL, 'App\\Models\\StockBatch', 158, 3, '2026-12-18 08:19:31'),
(482, 1, 90, NULL, 0, 4, 4, NULL, 0, 0, 0, 'CORRECTION', 'Tambah stok', NULL, 'App\\Models\\StockBatch', 159, 3, '2026-12-18 08:20:07'),
(483, 1, 71, NULL, 5, 4, -1, NULL, 0, 0, 0, 'CORRECTION', 'Tambah stok', NULL, 'App\\Models\\StockBatch', 160, 3, '2026-12-18 08:20:38'),
(484, 1, 6, NULL, 20, 50, 30, NULL, 0, 0, 0, 'CORRECTION', 'Tambah stok', NULL, 'App\\Models\\StockBatch', 161, 3, '2026-12-18 08:21:31'),
(485, 1, 6, NULL, 50, 30, -20, NULL, 0, 0, 0, 'CORRECTION', 'Tambah stok', NULL, 'App\\Models\\StockBatch', 162, 3, '2026-12-18 08:21:45'),
(486, 1, 4, NULL, 25, 25, 0, NULL, 0, 0, 0, 'CORRECTION', 'berkala', NULL, 'App\\Models\\StockBatch', 163, 3, '2026-12-21 04:12:59'),
(487, 1, 4, NULL, 25, 25, 0, NULL, 0, 0, 0, 'CORRECTION', 'berkala', NULL, 'App\\Models\\StockBatch', 164, 3, '2026-12-21 04:13:00'),
(488, 1, 47, NULL, 2, 0, -2, NULL, 0, 0, 0, 'CORRECTION', 'Nol', NULL, 'App\\Models\\StockBatch', 165, 3, '2026-12-22 06:22:09'),
(489, 1, 55, NULL, 2, 0, -2, NULL, 0, 0, 0, 'CORRECTION', 'Nol', NULL, 'App\\Models\\StockBatch', 166, 3, '2026-12-22 06:29:01'),
(490, 1, 27, NULL, 5, 0, -5, NULL, 0, 0, 0, 'CORRECTION', 'Nol', NULL, 'App\\Models\\StockBatch', 167, 3, '2026-12-22 06:30:10'),
(491, 1, 81, NULL, 2, 0, -2, NULL, 0, 0, 0, 'CORRECTION', 'Nol', NULL, 'App\\Models\\StockBatch', 168, 3, '2026-12-22 06:37:29'),
(492, 1, 62, NULL, 1, 0, -1, NULL, 0, 0, 0, 'CORRECTION', 'Nol', NULL, 'App\\Models\\StockBatch', 169, 3, '2026-12-23 02:44:44'),
(493, 1, 71, NULL, 4, 1, -3, NULL, 0, 0, 0, 'CORRECTION', 'Stok', NULL, 'App\\Models\\StockBatch', 170, 3, '2026-12-23 02:45:20'),
(494, 1, 19, NULL, 7, 2, -5, NULL, 0, 0, 0, 'CORRECTION', 'Stok', NULL, 'App\\Models\\StockBatch', 171, 3, '2026-12-23 02:46:00'),
(495, 1, 58, NULL, 12, 3, -9, NULL, 0, 0, 0, 'CORRECTION', 'Stok', NULL, 'App\\Models\\StockBatch', 172, 3, '2026-12-23 02:46:38'),
(496, 1, 23, NULL, 2, 0, -2, NULL, 0, 0, 0, 'CORRECTION', 'Nol', NULL, 'App\\Models\\StockBatch', 173, 3, '2026-12-23 02:47:13'),
(497, 1, 94, NULL, 0, 3, 3, NULL, 0, 0, 0, 'CORRECTION', 'Tambah stok', NULL, 'App\\Models\\StockBatch', 174, 3, '2026-12-23 02:47:28'),
(498, 1, 13, NULL, 4, 1, -3, NULL, 0, 0, 0, 'CORRECTION', 'Stok', NULL, 'App\\Models\\StockBatch', 175, 3, '2026-12-23 02:48:18'),
(499, 1, 11, NULL, 3, 1, -2, NULL, 0, 0, 0, 'CORRECTION', 'Stok', NULL, 'App\\Models\\StockBatch', 176, 3, '2026-12-23 02:48:35'),
(500, 1, 41, NULL, 20, 0, -20, NULL, 0, 0, 0, 'CORRECTION', 'Nol', NULL, 'App\\Models\\StockBatch', 177, 3, '2026-12-23 02:49:51');

-- --------------------------------------------------------

--
-- Table structure for table `stores`
--

CREATE TABLE `stores` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(24) NOT NULL,
  `name` varchar(255) NOT NULL,
  `address` text DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `stores`
--

INSERT INTO `stores` (`id`, `code`, `name`, `address`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'HO-JKT', 'Head Office Jakarta', 'Jakarta', 1, '2026-10-13 17:48:27', '2026-10-13 17:48:27'),
(2, 'PP', 'Pacific Place', 'Jakarta', 1, '2026-10-13 17:48:27', '2026-10-13 17:48:27'),
(3, 'Kemang', 'Store Kemang JKT', NULL, 1, '2026-10-23 06:48:58', '2026-10-23 06:48:58'),
(4, 'SC', 'Senayan City', 'Jalan Simprug Golf II 2 Gelora Special Capital Region of Jakarta', 1, '2026-10-23 09:22:24', '2026-10-23 09:22:24'),
(5, 'PIM', 'Pondok Indah Mall', 'Jalan Alam Elok 8 Ba23 Pondok Pinang Special Capital Region of Jakarta', 1, '2026-10-23 09:23:16', '2026-10-23 09:23:16'),
(6, 'PS', 'Plaza Senayan', 'Jalan Asia Afrika 2nd 10270 Gelora Special Capital Region of Jakarta', 1, '2026-10-23 09:24:06', '2026-10-23 09:24:06'),
(7, 'PI', 'Plaza Indonesia', 'Plaza Indonesia Lt. 3 10350 Jakarta Pusat Daerah Khusus Ibukota Jakarta', 1, '2026-10-23 09:24:45', '2026-10-23 09:24:45'),
(8, 'JPO', 'Jakarta Premium Outlet', 'Jl. Jalur Sutera Boulevard No.41, RT.003/RW.006, Panunggangan Timur, Kecamatan Pinang, Kota Tangerang, Banten 15143', 1, '2026-10-23 09:51:45', '2026-10-23 09:51:45'),
(9, 'KOKAS', 'Kota Kasablanka', 'Jl. Raya Casablanca No.Kav. 88, RT.14/RW.5, Menteng Dalam, Kecamatan Tebet, Kota Jakarta Selatan, Daerah Khusus Ibukota Jakarta 12870', 1, '2026-10-23 09:54:28', '2026-10-23 09:54:28'),
(10, 'MADE', 'Tulola Made', 'Made\'s Warung Jl. Raya Seminyak Badung, Kuta, Bali 80361. Indonesia.', 1, '2026-10-29 09:00:31', '2026-10-29 09:00:31'),
(11, 'ICON', 'Tulola Icon', 'Jl. Danau Tamblingan No.27, Sanur, Denpasar Selatan, Kota Denpasar, Bali 80228.', 1, '2026-10-29 09:01:05', '2026-10-29 09:01:05'),
(12, 'BIKU', 'Tulola Biku', 'Jl. Taman Ganesha Gg. Bina No.888, Kerobokan Kelod, Kec. Kuta Utara, Kabupaten Badung, Bali 80361.', 1, '2026-10-29 09:01:50', '2026-10-29 09:01:50'),
(13, 'GI', 'Grand Indonesia', 'Unit WM, West Mall Grand Indonesia, Lantai 1, Jl. M.H. Thamrin No.1 1-03A, RT.1/RW.5, Menteng, Kec. Menteng, Kota Jakarta Pusat, Daerah Khusus Ibukota Jakarta 10310', 1, '2026-10-29 09:03:40', '2026-10-29 09:03:40'),
(14, 'SARINAH', 'Sarinah', 'Jalan Asia Afrika.8 Plaza Senayan Mall, 2nd floor, Unit 118c, RT.1/RW.3, Gelora, Kecamatan Tanah Abang, Kota Jakarta Pusat, Daerah Khusus Ibukota Jakarta 12220', 1, '2026-10-29 09:07:31', '2026-11-02 08:20:01');

-- --------------------------------------------------------

--
-- Table structure for table `store_stocks`
--

CREATE TABLE `store_stocks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `store_id` bigint(20) UNSIGNED NOT NULL,
  `item_id` bigint(20) UNSIGNED NOT NULL,
  `quantity` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `average_unit_cost` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `total_value` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `store_stocks`
--

INSERT INTO `store_stocks` (`id`, `store_id`, `item_id`, `quantity`, `average_unit_cost`, `total_value`, `created_at`, `updated_at`) VALUES
(1, 1, 2, 4, 0, 0, '2026-10-16 07:26:36', '2026-12-18 03:18:16'),
(2, 1, 4, 25, 0, 0, '2026-10-19 03:03:11', '2026-12-18 03:21:47'),
(3, 1, 20, 1, 0, 0, '2026-10-19 03:03:11', '2026-10-19 03:03:11'),
(4, 1, 28, 3, 0, 0, '2026-10-19 03:03:11', '2026-10-19 03:03:11'),
(5, 1, 3, 2, 0, 0, '2026-10-19 03:03:11', '2026-11-09 03:56:07'),
(6, 1, 34, 9, 0, 0, '2026-10-19 03:03:11', '2026-11-06 08:18:03'),
(7, 1, 22, 12, 0, 0, '2026-10-19 03:03:11', '2026-12-18 08:14:21'),
(8, 1, 27, 0, 0, 0, '2026-10-19 03:03:11', '2026-12-22 06:30:10'),
(9, 1, 18, 0, 0, 0, '2026-10-19 03:03:11', '2026-10-23 02:51:49'),
(10, 1, 26, 3, 0, 0, '2026-10-19 03:03:11', '2026-10-19 03:03:11'),
(11, 1, 19, 2, 0, 0, '2026-10-19 03:03:11', '2026-12-23 02:46:00'),
(12, 1, 9, 8, 0, 0, '2026-10-19 03:03:11', '2026-11-09 04:04:54'),
(13, 1, 17, 12, 0, 0, '2026-10-19 03:03:11', '2026-12-18 08:12:24'),
(14, 1, 23, 0, 0, 0, '2026-10-19 03:03:11', '2026-12-23 02:47:13'),
(15, 1, 7, 10, 0, 0, '2026-10-19 03:03:11', '2026-12-18 03:23:17'),
(16, 1, 12, 12, 0, 0, '2026-10-19 03:03:11', '2026-12-18 03:26:04'),
(17, 1, 35, 7, 0, 0, '2026-10-19 03:03:11', '2026-12-18 08:10:59'),
(18, 1, 8, 1, 0, 0, '2026-10-19 03:03:11', '2026-10-23 02:54:01'),
(19, 1, 24, 5, 0, 0, '2026-10-19 03:03:11', '2026-11-27 08:33:43'),
(20, 1, 13, 1, 0, 0, '2026-10-19 03:03:11', '2026-12-23 02:48:18'),
(21, 1, 11, 1, 0, 0, '2026-10-19 03:03:11', '2026-12-23 02:48:35'),
(22, 1, 14, 12, 0, 0, '2026-10-19 03:03:11', '2026-12-18 08:09:19'),
(23, 1, 21, 28, 0, 0, '2026-10-19 03:03:11', '2026-12-18 08:13:19'),
(24, 1, 15, 12, 0, 0, '2026-10-19 03:03:11', '2026-12-18 08:10:03'),
(25, 1, 16, 12, 0, 0, '2026-10-19 03:03:11', '2026-12-18 08:11:48'),
(26, 1, 54, 2, 0, 0, '2026-10-19 04:08:03', '2026-11-30 12:14:57'),
(27, 1, 63, 0, 0, 0, '2026-10-19 04:08:03', '2026-10-23 02:51:10'),
(28, 1, 62, 0, 0, 0, '2026-10-19 04:08:04', '2026-12-23 02:44:44'),
(29, 1, 46, 12, 0, 0, '2026-10-19 04:08:04', '2026-12-18 03:22:54'),
(30, 1, 53, 1, 0, 0, '2026-10-19 04:08:04', '2026-10-19 04:08:04'),
(31, 1, 49, 1, 0, 0, '2026-10-19 04:08:04', '2026-10-23 09:13:03'),
(32, 1, 39, 7, 0, 0, '2026-10-19 04:08:04', '2026-11-09 04:15:04'),
(33, 1, 48, 4, 0, 0, '2026-10-19 04:08:04', '2026-10-19 04:08:04'),
(34, 1, 56, 5, 0, 0, '2026-10-19 04:08:04', '2026-10-19 04:08:04'),
(35, 1, 58, 3, 0, 0, '2026-10-19 04:08:04', '2026-12-23 02:46:38'),
(36, 1, 43, 1, 0, 0, '2026-10-19 04:08:04', '2026-10-19 04:08:04'),
(37, 1, 36, 8, 0, 0, '2026-10-19 04:08:04', '2026-12-18 08:17:47'),
(38, 1, 40, 7, 0, 0, '2026-10-19 04:08:04', '2026-12-18 08:11:22'),
(39, 1, 37, 7, 0, 0, '2026-10-19 04:08:04', '2026-11-09 04:13:46'),
(40, 1, 44, 0, 0, 0, '2026-10-19 04:08:04', '2026-11-06 09:08:24'),
(41, 1, 42, 1, 0, 0, '2026-10-19 04:08:04', '2026-10-19 04:08:04'),
(42, 1, 45, 5, 0, 0, '2026-10-19 04:08:04', '2026-11-21 05:44:01'),
(43, 1, 55, 0, 0, 0, '2026-10-19 04:08:04', '2026-12-22 06:29:01'),
(44, 1, 51, 1, 0, 0, '2026-10-19 04:08:04', '2026-11-25 06:11:39'),
(45, 1, 38, 12, 0, 0, '2026-10-19 04:08:04', '2026-12-18 08:12:07'),
(46, 1, 61, 12, 0, 0, '2026-10-19 04:08:04', '2026-12-18 08:14:03'),
(47, 1, 60, 12, 0, 0, '2026-10-19 04:08:04', '2026-12-18 08:14:37'),
(48, 1, 52, 2, 0, 0, '2026-10-19 04:08:04', '2026-10-19 04:08:04'),
(49, 1, 66, 1, 0, 0, '2026-10-19 04:08:04', '2026-10-19 04:08:04'),
(50, 1, 59, 2, 0, 0, '2026-10-19 04:08:04', '2026-10-19 04:08:04'),
(51, 1, 57, 2, 0, 0, '2026-10-19 04:08:04', '2026-10-19 04:08:04'),
(52, 1, 47, 0, 0, 0, '2026-10-19 04:08:04', '2026-12-22 06:22:09'),
(53, 1, 50, 1, 0, 0, '2026-10-19 04:08:04', '2026-10-30 06:28:32'),
(54, 1, 41, 0, 0, 0, '2026-10-19 04:08:04', '2026-12-23 02:49:51'),
(55, 1, 64, 6, 0, 0, '2026-10-19 04:08:04', '2026-11-09 04:16:56'),
(56, 1, 65, 7, 0, 0, '2026-10-19 04:08:04', '2026-11-09 04:17:07'),
(57, 1, 67, 10, 0, 0, '2026-10-19 05:03:53', '2026-12-07 04:09:18'),
(59, 1, 5, 32, 0, 0, '2026-10-19 05:06:59', '2026-12-18 03:22:19'),
(61, 1, 74, 6, 0, 0, '2026-10-19 07:24:21', '2026-11-09 04:11:16'),
(62, 1, 1, 17, 0, 0, '2026-10-19 07:43:13', '2026-11-27 06:27:14'),
(63, 1, 70, 4, 0, 0, '2026-10-19 09:55:00', '2026-10-23 02:53:43'),
(64, 1, 78, 3, 0, 0, '2026-10-19 10:00:24', '2026-11-20 08:35:35'),
(65, 1, 92, 32, 0, 0, '2026-10-19 10:05:39', '2026-10-19 10:05:39'),
(82, 1, 6, 30, 0, 0, '2026-10-23 03:09:23', '2026-12-18 08:21:45'),
(88, 1, 87, 3, 0, 0, '2026-10-23 04:22:32', '2026-11-14 06:49:47'),
(99, 1, 93, 5, 0, 0, '2026-10-23 04:35:11', '2026-12-18 03:19:16'),
(100, 1, 25, 4, 0, 0, '2026-10-23 06:35:51', '2026-11-12 07:11:24'),
(101, 3, 1, 2, 0, 0, '2026-10-23 09:13:03', '2026-10-28 06:35:44'),
(103, 3, 4, 5, 0, 0, '2026-10-23 09:13:03', '2026-10-28 06:36:53'),
(105, 3, 49, 1, 0, 0, '2026-10-23 09:13:03', '2026-10-23 09:13:03'),
(153, 4, 67, 1, 0, 0, '2026-11-06 05:46:35', '2026-11-06 05:46:35'),
(155, 4, 21, 1, 0, 0, '2026-11-06 05:46:35', '2026-11-06 05:46:35'),
(157, 6, 2, 2, 0, 0, '2026-11-06 07:00:20', '2026-11-14 03:29:03'),
(159, 6, 67, 2, 0, 0, '2026-11-06 07:00:20', '2026-11-20 08:35:35'),
(161, 6, 24, 1, 0, 0, '2026-11-06 07:00:20', '2026-11-06 07:00:20'),
(163, 6, 5, 4, 0, 0, '2026-11-06 07:00:20', '2026-11-20 08:35:35'),
(165, 6, 3, 1, 0, 0, '2026-11-06 07:00:20', '2026-11-06 07:00:20'),
(167, 2, 40, 1, 0, 0, '2026-11-06 08:16:30', '2026-11-06 08:16:30'),
(169, 2, 16, 1, 0, 0, '2026-11-06 08:16:30', '2026-11-06 08:16:30'),
(171, 2, 6, 3, 0, 0, '2026-11-06 08:16:30', '2026-11-20 08:36:30'),
(173, 2, 67, 2, 0, 0, '2026-11-06 08:16:30', '2026-11-20 08:36:30'),
(175, 9, 67, 2, 0, 0, '2026-11-06 08:18:03', '2026-11-20 09:33:36'),
(177, 9, 6, 4, 0, 0, '2026-11-06 08:18:03', '2026-11-20 09:33:36'),
(179, 9, 36, 2, 0, 0, '2026-11-06 08:18:03', '2026-11-06 08:18:03'),
(181, 9, 34, 1, 0, 0, '2026-11-06 08:18:03', '2026-11-06 08:18:03'),
(183, 9, 16, 1, 0, 0, '2026-11-06 08:18:03', '2026-11-06 08:18:03'),
(185, 9, 87, 1, 0, 0, '2026-11-06 08:18:03', '2026-11-06 08:18:03'),
(187, 9, 60, 2, 0, 0, '2026-11-06 08:18:03', '2026-11-06 08:18:03'),
(189, 9, 7, 1, 0, 0, '2026-11-06 08:18:03', '2026-11-06 08:18:03'),
(191, 5, 6, 6, 0, 0, '2026-11-06 08:55:20', '2026-11-21 09:25:24'),
(193, 5, 67, 2, 0, 0, '2026-11-06 08:55:20', '2026-11-21 09:25:24'),
(195, 5, 21, 3, 0, 0, '2026-11-06 08:55:20', '2026-11-06 08:55:20'),
(197, 5, 25, 1, 0, 0, '2026-11-06 08:55:20', '2026-11-06 08:55:20'),
(199, 5, 22, 3, 0, 0, '2026-11-06 08:55:20', '2026-11-21 09:25:24'),
(201, 5, 7, 1, 0, 0, '2026-11-06 08:55:20', '2026-11-06 08:55:20'),
(203, 5, 15, 1, 0, 0, '2026-11-06 08:55:20', '2026-11-06 08:55:20'),
(205, 13, 67, 2, 0, 0, '2026-11-06 09:08:24', '2026-11-20 11:30:00'),
(207, 13, 12, 1, 0, 0, '2026-11-06 09:08:24', '2026-11-06 09:08:24'),
(209, 13, 44, 1, 0, 0, '2026-11-06 09:08:24', '2026-11-06 09:08:24'),
(211, 13, 6, 6, 0, 0, '2026-11-06 09:08:24', '2026-11-27 08:33:43'),
(213, 13, 15, 3, 0, 0, '2026-11-06 09:08:24', '2026-11-27 08:33:43'),
(215, 8, 5, 8, 0, 0, '2026-11-06 12:16:19', '2026-11-21 08:22:25'),
(217, 8, 6, 5, 0, 0, '2026-11-06 12:16:19', '2026-11-21 08:22:25'),
(219, 8, 67, 2, 0, 0, '2026-11-06 12:16:19', '2026-11-21 08:22:25'),
(235, 1, 77, 13, 0, 0, '2026-11-09 04:06:44', '2026-12-18 03:23:57'),
(236, 1, 75, 9, 0, 0, '2026-11-09 04:07:17', '2026-11-30 12:14:57'),
(237, 1, 91, 13, 0, 0, '2026-11-09 04:07:32', '2026-12-18 03:24:31'),
(238, 1, 89, 12, 0, 0, '2026-11-09 04:07:43', '2026-12-18 03:24:12'),
(254, 1, 68, 7, 0, 0, '2026-11-09 04:18:02', '2026-12-18 08:15:11'),
(257, 7, 67, 2, 0, 0, '2026-11-12 07:11:24', '2026-11-27 08:59:54'),
(259, 7, 7, 1, 0, 0, '2026-11-12 07:11:24', '2026-11-12 07:11:24'),
(261, 7, 6, 4, 0, 0, '2026-11-12 07:11:24', '2026-11-14 04:33:56'),
(263, 7, 40, 1, 0, 0, '2026-11-12 07:11:24', '2026-11-12 07:11:24'),
(265, 7, 15, 1, 0, 0, '2026-11-12 07:11:24', '2026-11-12 07:11:24'),
(267, 7, 25, 1, 0, 0, '2026-11-12 07:11:24', '2026-11-12 07:11:24'),
(271, 6, 21, 2, 0, 0, '2026-11-14 03:29:03', '2026-11-14 03:29:03'),
(275, 7, 21, 2, 0, 0, '2026-11-14 04:33:56', '2026-11-14 04:33:56'),
(279, 9, 15, 1, 0, 0, '2026-11-14 05:39:37', '2026-11-14 05:39:37'),
(281, 9, 1, 1, 0, 0, '2026-11-14 05:39:37', '2026-11-14 05:39:37'),
(283, 5, 1, 1, 0, 0, '2026-11-14 06:49:47', '2026-11-14 06:49:47'),
(285, 5, 5, 4, 0, 0, '2026-11-14 06:49:47', '2026-11-21 09:25:24'),
(289, 5, 87, 1, 0, 0, '2026-11-14 06:49:47', '2026-11-14 06:49:47'),
(291, 5, 58, 2, 0, 0, '2026-11-14 06:49:47', '2026-11-14 06:49:47'),
(293, 5, 91, 1, 0, 0, '2026-11-14 06:49:47', '2026-11-14 06:49:47'),
(295, 2, 38, 1, 0, 0, '2026-11-14 08:03:15', '2026-11-14 08:03:15'),
(297, 2, 4, 1, 0, 0, '2026-11-14 08:03:15', '2026-11-14 08:03:15'),
(301, 4, 1, 1, 0, 0, '2026-11-15 04:51:39', '2026-11-15 04:51:39'),
(303, 4, 46, 1, 0, 0, '2026-11-15 04:51:39', '2026-11-15 04:51:39'),
(305, 4, 6, 4, 0, 0, '2026-11-15 04:51:39', '2026-11-21 05:44:01'),
(311, 6, 15, 3, 0, 0, '2026-11-20 08:35:35', '2026-11-20 08:35:35'),
(313, 6, 46, 2, 0, 0, '2026-11-20 08:35:35', '2026-11-20 08:35:35'),
(315, 6, 6, 2, 0, 0, '2026-11-20 08:35:35', '2026-11-20 08:35:35'),
(317, 6, 78, 1, 0, 0, '2026-11-20 08:35:35', '2026-11-20 08:35:35'),
(319, 2, 7, 1, 0, 0, '2026-11-20 08:36:30', '2026-11-20 08:36:30'),
(323, 2, 21, 1, 0, 0, '2026-11-20 08:36:30', '2026-11-20 08:36:30'),
(327, 9, 5, 2, 0, 0, '2026-11-20 09:33:36', '2026-11-20 09:33:36'),
(333, 9, 2, 1, 0, 0, '2026-11-20 09:33:36', '2026-11-20 09:33:36'),
(335, 13, 4, 1, 0, 0, '2026-11-20 11:30:00', '2026-11-20 11:30:00'),
(337, 13, 2, 1, 0, 0, '2026-11-20 11:30:00', '2026-11-20 11:30:00'),
(343, 13, 7, 2, 0, 0, '2026-11-20 11:30:00', '2026-11-27 08:33:43'),
(347, 13, 19, 1, 0, 0, '2026-11-20 11:30:00', '2026-11-20 11:30:00'),
(349, 13, 75, 1, 0, 0, '2026-11-20 11:30:00', '2026-11-20 11:30:00'),
(351, 4, 12, 1, 0, 0, '2026-11-21 05:44:01', '2026-11-21 05:44:01'),
(355, 4, 45, 1, 0, 0, '2026-11-21 05:44:01', '2026-11-21 05:44:01'),
(359, 8, 7, 1, 0, 0, '2026-11-21 08:22:25', '2026-11-21 08:22:25'),
(365, 8, 15, 1, 0, 0, '2026-11-21 08:22:25', '2026-11-21 08:22:25'),
(367, 8, 22, 2, 0, 0, '2026-11-21 08:22:25', '2026-11-21 08:22:25'),
(371, 5, 4, 1, 0, 0, '2026-11-21 09:25:24', '2026-11-21 09:25:24'),
(373, 5, 89, 1, 0, 0, '2026-11-21 09:25:24', '2026-11-21 09:25:24'),
(377, 5, 14, 1, 0, 0, '2026-11-21 09:25:24', '2026-11-21 09:25:24'),
(379, 5, 46, 2, 0, 0, '2026-11-21 09:25:24', '2026-11-21 09:25:24'),
(381, 5, 2, 1, 0, 0, '2026-11-21 09:25:24', '2026-11-21 09:25:24'),
(383, 5, 24, 2, 0, 0, '2026-11-21 09:25:24', '2026-11-21 09:25:24'),
(392, 10, 6, 7, 0, 0, '2026-11-25 06:11:39', '2026-11-25 06:11:39'),
(394, 10, 91, 3, 0, 0, '2026-11-25 06:11:39', '2026-11-25 06:11:39'),
(396, 10, 21, 3, 0, 0, '2026-11-25 06:11:39', '2026-11-25 06:11:39'),
(398, 10, 51, 2, 0, 0, '2026-11-25 06:11:39', '2026-11-25 06:11:39'),
(400, 10, 24, 1, 0, 0, '2026-11-25 06:11:39', '2026-11-25 06:11:39'),
(402, 13, 1, 1, 0, 0, '2026-11-27 06:27:14', '2026-11-27 06:27:14'),
(408, 13, 5, 2, 0, 0, '2026-11-27 08:33:43', '2026-11-27 08:33:43'),
(412, 13, 17, 1, 0, 0, '2026-11-27 08:33:43', '2026-11-27 08:33:43'),
(414, 13, 16, 2, 0, 0, '2026-11-27 08:33:43', '2026-11-27 08:33:43'),
(416, 13, 35, 1, 0, 0, '2026-11-27 08:33:43', '2026-11-27 08:33:43'),
(418, 13, 36, 2, 0, 0, '2026-11-27 08:33:43', '2026-11-27 08:33:43'),
(420, 13, 22, 3, 0, 0, '2026-11-27 08:33:43', '2026-11-27 08:33:43'),
(422, 13, 58, 2, 0, 0, '2026-11-27 08:33:43', '2026-11-27 08:33:43'),
(424, 13, 68, 1, 0, 0, '2026-11-27 08:33:43', '2026-11-27 08:33:43'),
(426, 13, 21, 3, 0, 0, '2026-11-27 08:33:43', '2026-11-27 08:33:43'),
(428, 13, 24, 1, 0, 0, '2026-11-27 08:33:43', '2026-11-27 08:33:43'),
(432, 12, 4, 1, 0, 0, '2026-11-30 12:14:56', '2026-11-30 12:14:56'),
(434, 12, 36, 2, 0, 0, '2026-11-30 12:14:57', '2026-11-30 12:14:57'),
(436, 12, 5, 3, 0, 0, '2026-11-30 12:14:57', '2026-11-30 12:14:57'),
(438, 12, 6, 6, 0, 0, '2026-11-30 12:14:57', '2026-11-30 12:14:57'),
(440, 12, 17, 1, 0, 0, '2026-11-30 12:14:57', '2026-11-30 12:14:57'),
(442, 12, 54, 1, 0, 0, '2026-11-30 12:14:57', '2026-11-30 12:14:57'),
(444, 12, 75, 2, 0, 0, '2026-11-30 12:14:57', '2026-11-30 12:14:57'),
(446, 12, 12, 1, 0, 0, '2026-11-30 12:14:57', '2026-11-30 12:14:57'),
(448, 12, 46, 1, 0, 0, '2026-11-30 12:14:57', '2026-11-30 12:14:57'),
(450, 12, 58, 2, 0, 0, '2026-11-30 12:14:57', '2026-11-30 12:14:57'),
(479, 1, 71, 1, 0, 0, '2026-12-18 08:17:03', '2026-12-23 02:45:20'),
(481, 1, 81, 0, 0, 0, '2026-12-18 08:19:31', '2026-12-22 06:37:29'),
(482, 1, 90, 4, 0, 0, '2026-12-18 08:20:07', '2026-12-18 08:20:07'),
(497, 1, 94, 3, 0, 0, '2026-12-23 02:47:28', '2026-12-23 02:47:28');

-- --------------------------------------------------------

--
-- Table structure for table `store_stock_standards`
--

CREATE TABLE `store_stock_standards` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `store_id` bigint(20) UNSIGNED NOT NULL,
  `item_id` bigint(20) UNSIGNED NOT NULL,
  `standard_quantity` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `min_quantity` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `store_stock_standards`
--

INSERT INTO `store_stock_standards` (`id`, `store_id`, `item_id`, `standard_quantity`, `min_quantity`, `created_at`, `updated_at`) VALUES
(1, 1, 22, 12, 5, '2026-10-30 06:44:59', '2026-10-30 06:44:59'),
(2, 1, 5, 32, 5, '2026-10-30 06:46:10', '2026-11-09 03:57:36'),
(3, 1, 6, 30, 15, '2026-10-30 06:47:10', '2026-11-09 04:02:55'),
(4, 1, 15, 5, 3, '2026-10-30 06:48:18', '2026-11-09 04:11:59'),
(5, 1, 3, 2, 1, '2026-10-30 06:51:54', '2026-10-30 06:51:54'),
(6, 1, 16, 12, 3, '2026-10-30 06:55:42', '2026-10-30 06:55:42'),
(7, 1, 2, 0, 4, '2026-11-09 03:52:47', '2026-12-18 08:48:20'),
(8, 1, 4, 5, 1, '2026-11-09 03:53:21', '2026-11-09 04:03:26'),
(9, 1, 7, 5, 2, '2026-11-09 04:04:30', '2026-11-09 04:04:36'),
(10, 1, 9, 5, 2, '2026-11-09 04:05:03', '2026-11-09 04:05:03');

-- --------------------------------------------------------

--
-- Table structure for table `store_user`
--

CREATE TABLE `store_user` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `store_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `is_pic` tinyint(1) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `store_user`
--

INSERT INTO `store_user` (`id`, `store_id`, `user_id`, `is_pic`, `is_active`, `created_at`, `updated_at`) VALUES
(2, 3, 5, 1, 1, '2026-10-23 06:48:58', '2026-10-23 06:48:58'),
(3, 4, 10, 1, 1, '2026-10-29 08:51:44', '2026-10-29 08:51:44'),
(4, 6, 11, 1, 1, '2026-10-29 08:52:53', '2026-10-29 08:52:53'),
(6, 9, 13, 1, 1, '2026-10-29 08:54:55', '2026-10-29 08:54:55'),
(7, 7, 14, 1, 1, '2026-10-29 08:55:46', '2026-10-29 08:55:46'),
(8, 5, 15, 1, 1, '2026-10-29 08:56:38', '2026-10-29 08:56:38'),
(9, 8, 16, 1, 1, '2026-10-29 08:57:37', '2026-10-29 08:57:37'),
(10, 10, 8, 1, 1, '2026-10-29 09:00:31', '2026-10-29 09:00:31'),
(11, 11, 7, 1, 1, '2026-10-29 09:01:05', '2026-10-29 09:01:05'),
(12, 12, 6, 1, 1, '2026-10-29 09:01:50', '2026-10-29 09:01:50'),
(13, 13, 9, 1, 1, '2026-10-29 09:03:40', '2026-10-29 09:03:40'),
(15, 14, 4, 1, 1, '2026-11-02 08:20:14', '2026-11-02 08:20:14'),
(16, 2, 18, 1, 1, '2026-11-02 09:03:32', '2026-11-02 09:03:32');

-- --------------------------------------------------------

--
-- Table structure for table `suppliers`
--

CREATE TABLE `suppliers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(32) NOT NULL,
  `name` varchar(255) NOT NULL,
  `contact_person` varchar(255) DEFAULT NULL,
  `phone` varchar(32) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `units`
--

CREATE TABLE `units` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `symbol` varchar(24) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `units`
--

INSERT INTO `units` (`id`, `name`, `symbol`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Pcs', 'pcs', 1, '2026-10-13 17:48:27', '2026-10-13 17:48:27'),
(2, 'Box', 'box', 1, '2026-10-13 17:48:27', '2026-10-13 17:48:27'),
(3, 'Pack', 'pack', 1, '2026-10-13 17:48:27', '2026-10-13 17:48:27'),
(4, 'Roll', 'roll', 1, '2026-10-13 17:48:27', '2026-10-13 17:48:27'),
(5, 'Bottle', 'bottle', 1, '2026-10-13 17:48:27', '2026-10-13 17:48:27'),
(6, 'Carton', 'carton', 1, '2026-10-13 17:48:27', '2026-10-13 17:48:27'),
(7, 'Set', 'set', 1, '2026-10-13 17:48:27', '2026-10-13 17:48:27'),
(8, 'Unit', 'unit', 1, '2026-10-13 17:48:27', '2026-10-13 17:48:27');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(32) NOT NULL DEFAULT 'STORE_PIC',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `two_factor_secret` text DEFAULT NULL,
  `two_factor_recovery_codes` text DEFAULT NULL,
  `two_factor_confirmed_at` timestamp NULL DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `invitation_token` varchar(64) DEFAULT NULL,
  `invitation_sent_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `is_active`, `two_factor_secret`, `two_factor_recovery_codes`, `two_factor_confirmed_at`, `remember_token`, `invitation_token`, `invitation_sent_at`, `created_at`, `updated_at`) VALUES
(1, 'Development Super Admin', 'admin@tulola.test', '2026-10-13 17:48:27', '$2y$12$FHGa./WfDZiD5CoE42q2uux26yyYMeofGMw/wWfUROYUHJV0gmgsy', 'SUPER_ADMIN', 1, NULL, NULL, NULL, NULL, NULL, NULL, '2026-10-13 17:48:28', '2026-10-13 17:48:28'),
(3, 'HRGA-Purchasing', 'hr@shoptulola.com', '2026-10-16 07:32:30', '$2y$12$rWlu2yDceMddLfxnfLrzju9mv/jffvN2A.XqgHv/9D4ftVq/Tzgie', 'SUPER_ADMIN', 1, NULL, NULL, NULL, 'EIWx5s2SNjLSYRP7E2D1K5T7DnxouqggcJ9Go3UNgPRochYu3brWk3Igb57n', NULL, '2026-10-16 07:30:24', '2026-10-16 07:30:24', '2026-10-16 07:32:30'),
(4, 'Tulola Sarinah', 'firdausalfani@shoptulola.com', '2026-10-23 06:44:55', '$2y$12$nD7tDMRAkFxTl6z3lfmeAeW5Oq99purOoED9qPyHjjKFAg8wag/Wi', 'STORE_PIC', 1, NULL, NULL, NULL, 'pa55zwQr3eQqCIXIPYrfiMiQ505emFxGUpmXCwqNVF7KhfKXrcDkFMnUQCkb', NULL, '2026-10-23 06:43:19', '2026-10-23 06:43:19', '2026-11-02 08:18:52'),
(5, 'Alfan', 'najiyullohfirdausalfani@gmail.com', '2026-10-23 06:47:23', '$2y$12$5/SnOKOUx5dHHp6aGNBHlOryBAEPJe4wX0KrL3xmpY1D9oBChxmL.', 'STORE_PIC', 1, NULL, NULL, NULL, 'Fch82kL5Dlpl1MkTEXj2vFLc6tvKBDGcyJdtuSpnfr7XgAIZ1YbsHNgrUorp', NULL, '2026-10-23 06:46:20', '2026-10-23 06:46:20', '2026-10-23 06:47:23'),
(6, 'Tulola Biku', 'store.biku@shoptulola.com', '2026-10-29 08:53:51', '$2y$12$jRcSW.JYxUL61Bm0CMYWVeV2vBBGDdsC65.Arq4czktZAmWj5d2Oi', 'STORE_PIC', 1, NULL, NULL, NULL, NULL, NULL, '2026-10-29 08:47:19', '2026-10-29 08:47:20', '2026-10-29 09:02:07'),
(7, 'Tulola Icon', 'store.icon@shoptulola.com', '2026-10-29 08:53:38', '$2y$12$fPgNhukKeFEbrPEBkzLvAeOknA5kY8cULAD63ifFWKjOZCwPhayvG', 'STORE_PIC', 1, NULL, NULL, NULL, NULL, NULL, '2026-10-29 08:47:53', '2026-10-29 08:47:53', '2026-10-29 08:58:47'),
(8, 'Tulola Made', 'store.bali@shoptulola.com', '2026-10-29 08:51:57', '$2y$12$G.fZDUbvPkykso03jTPT3OPwrdIa/RS7rm2TSqIUOJutAO.wWfUbS', 'STORE_PIC', 1, NULL, NULL, NULL, NULL, NULL, '2026-10-29 08:48:53', '2026-10-29 08:48:53', '2026-10-29 08:59:23'),
(9, 'Tulola Grand Indonesia', 'tulola.grandindo@shoptulola.com', '2026-10-29 09:01:04', '$2y$12$Hc0iamoDeuILzvjSltTJz.atwPggBjQEFwzTp2ASA9z6trN99MJSW', 'STORE_PIC', 1, NULL, NULL, NULL, 'ggdltEa8gELdMDMISOqkpIdDEBCGYonZjUZKMXFa0kY6GJtLMILHGs5crfah', NULL, '2026-10-29 08:50:31', '2026-10-29 08:50:31', '2026-10-29 09:01:04'),
(10, 'Tulola Senayan City', 'store.sc@shoptulola.com', '2026-10-29 09:53:58', '$2y$12$Y9IGLSJSqhcL//1cFmuFfeNErvIjYkM1c9rjKDWQj0UPNpyY3B6pi', 'STORE_PIC', 1, NULL, NULL, NULL, 'OGnN5qm1PBBsdeYw2RUwxtByNBRPe47sld3fsdYRhPtdOxxW1EkdJ2DPuWUN', NULL, '2026-10-29 08:51:44', '2026-10-29 08:51:44', '2026-10-29 09:53:58'),
(11, 'Tulola Plaza Senayan', 'store.senayan@shoptulola.com', '2026-10-29 10:08:00', '$2y$12$fpEIIMQgaXwxsyZDSUVFku61Ov4t05JfYClV96n2upYu1YKngpl7m', 'STORE_PIC', 1, NULL, NULL, NULL, NULL, NULL, '2026-10-29 08:52:52', '2026-10-29 08:52:53', '2026-10-29 10:08:00'),
(13, 'Tulola Kota Kasablanka', 'store.kokas@shoptulola.com', '2026-10-29 10:23:26', '$2y$12$riNskruSDHwCbdTP/5RtaueKLkSQWpE50bZFQ.5jouIqbQMYMwA/i', 'STORE_PIC', 1, NULL, NULL, NULL, 'PelY2uz0BxlkCyZFcRLUGOHrlbxhWKf0ycceexP6Avyjlkeb70eMaFS5v30A', NULL, '2026-10-29 08:54:55', '2026-10-29 08:54:55', '2026-10-29 10:23:26'),
(14, 'Tulola Plaza Indonesia', 'store.pi@shoptulola.com', '2026-10-29 11:10:41', '$2y$12$IzkNfCyJeuLxSNp5ZyPQ5ujN9KDNnU5t25da7CU6csO.oqARPtcbu', 'STORE_PIC', 1, NULL, NULL, NULL, '5NffRzsiWv4P3MnJLckCZJLuQsJztrG7UPliGAD3MjBLsCgmd4RAbQtsrrcS', NULL, '2026-10-29 08:55:46', '2026-10-29 08:55:46', '2026-10-29 11:10:41'),
(15, 'Tulola PIM 2', 'store.pim2@shoptulola.com', '2026-10-29 09:25:22', '$2y$12$R.8jii80wKLHVYjviN9xWOdvEgeYdIIhT0Qn24Yyx0sKbFzw9r7.e', 'STORE_PIC', 1, NULL, NULL, NULL, '9dlRih81jV7rnwgNCWyL8YHsDemDJsjJl2CV8HJUlZB55IVG4KpBsC1g9q1O', NULL, '2026-10-29 08:56:38', '2026-10-29 08:56:38', '2026-10-29 09:25:22'),
(16, 'Tulola Jakarta Premium Outlet', 'store.jpo@shoptulola.com', '2026-10-29 09:26:32', '$2y$12$vlxa4b1XyMiFou8MyXvMvesFJl8j/FR5ytg..f7UxNiiBwWrmqmrm', 'STORE_PIC', 1, NULL, NULL, NULL, NULL, NULL, '2026-10-29 08:57:37', '2026-10-29 08:57:37', '2026-10-29 09:26:32'),
(18, 'Tulola Pacific Place', 'store.pp@shoptulola.com', '2026-11-02 09:03:31', '$2y$12$/MfjaQF.sS/NhC4pKJIMp.ONaAp1hPUAtJQCnLzB5.LGVoRTWTCc.', 'STORE_PIC', 1, NULL, NULL, NULL, NULL, NULL, NULL, '2026-11-02 09:03:32', '2026-11-02 09:03:32');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `activity_logs_actor_id_foreign` (`actor_id`),
  ADD KEY `activity_logs_entity_type_entity_id_index` (`entity_type`,`entity_id`),
  ADD KEY `activity_logs_action_index` (`action`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  ADD KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`);

--
-- Indexes for table `items`
--
ALTER TABLE `items`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `items_sku_unique` (`sku`),
  ADD KEY `items_item_category_id_is_active_index` (`item_category_id`,`is_active`),
  ADD KEY `items_unit_id_is_active_index` (`unit_id`,`is_active`),
  ADD KEY `items_is_active_index` (`is_active`);

--
-- Indexes for table `item_categories`
--
ALTER TABLE `item_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `item_categories_name_unique` (`name`),
  ADD UNIQUE KEY `item_categories_code_unique` (`code`),
  ADD KEY `item_categories_is_active_index` (`is_active`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `passkeys`
--
ALTER TABLE `passkeys`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `passkeys_credential_id_unique` (`credential_id`),
  ADD KEY `passkeys_user_id_index` (`user_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `purchase_orders`
--
ALTER TABLE `purchase_orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `purchase_orders_number_unique` (`number`),
  ADD KEY `purchase_orders_created_by_created_at_index` (`created_by`,`created_at`),
  ADD KEY `purchase_orders_status_index` (`status`),
  ADD KEY `purchase_orders_purchase_request_id_foreign` (`purchase_request_id`);

--
-- Indexes for table `purchase_order_items`
--
ALTER TABLE `purchase_order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `purchase_order_items_purchase_order_id_foreign` (`purchase_order_id`),
  ADD KEY `purchase_order_items_unit_id_foreign` (`unit_id`),
  ADD KEY `purchase_order_items_item_id_created_at_index` (`item_id`,`created_at`),
  ADD KEY `purchase_order_items_item_type_index` (`item_type`);

--
-- Indexes for table `purchase_order_request_items`
--
ALTER TABLE `purchase_order_request_items`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `po_request_item_unique` (`purchase_order_item_id`,`purchase_request_item_id`),
  ADD KEY `request_item_allocation_index` (`purchase_request_item_id`,`created_at`);

--
-- Indexes for table `purchase_order_sequences`
--
ALTER TABLE `purchase_order_sequences`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `purchase_order_sequences_period_unique` (`period`);

--
-- Indexes for table `purchase_requests`
--
ALTER TABLE `purchase_requests`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `purchase_requests_number_unique` (`number`),
  ADD KEY `purchase_requests_store_id_status_created_at_index` (`store_id`,`status`,`created_at`),
  ADD KEY `purchase_requests_requested_by_created_at_index` (`requested_by`,`created_at`),
  ADD KEY `purchase_requests_status_index` (`status`);

--
-- Indexes for table `purchase_request_items`
--
ALTER TABLE `purchase_request_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `purchase_request_items_unit_id_foreign` (`unit_id`),
  ADD KEY `purchase_request_items_purchase_request_id_type_index` (`purchase_request_id`,`type`),
  ADD KEY `purchase_request_items_item_id_created_at_index` (`item_id`,`created_at`),
  ADD KEY `purchase_request_items_type_index` (`type`);

--
-- Indexes for table `purchase_request_sequences`
--
ALTER TABLE `purchase_request_sequences`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `purchase_request_sequences_store_id_period_unique` (`store_id`,`period`);

--
-- Indexes for table `purchase_request_status_histories`
--
ALTER TABLE `purchase_request_status_histories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `purchase_request_status_histories_changed_by_foreign` (`changed_by`),
  ADD KEY `pr_status_hist_pr_id_created_idx` (`purchase_request_id`,`created_at`);

--
-- Indexes for table `receipts`
--
ALTER TABLE `receipts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `receipts_number_unique` (`number`),
  ADD KEY `receipts_received_by_foreign` (`received_by`),
  ADD KEY `receipts_store_id_status_received_at_index` (`store_id`,`status`,`received_at`),
  ADD KEY `receipt_order_store_date_index` (`purchase_order_id`,`store_id`,`received_at`),
  ADD KEY `receipts_status_index` (`status`),
  ADD KEY `receipts_stock_applied_by_foreign` (`stock_applied_by`),
  ADD KEY `receipts_stock_applied_at_index` (`stock_applied_at`);

--
-- Indexes for table `receipt_items`
--
ALTER TABLE `receipt_items`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `receipt_allocation_unique` (`receipt_id`,`purchase_order_item_id`,`purchase_request_item_id`),
  ADD KEY `receipt_items_purchase_request_item_id_foreign` (`purchase_request_item_id`),
  ADD KEY `receipt_item_allocation_index` (`purchase_order_item_id`,`purchase_request_item_id`);

--
-- Indexes for table `receipt_sequences`
--
ALTER TABLE `receipt_sequences`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `receipt_sequences_store_id_period_unique` (`store_id`,`period`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `stock_batches`
--
ALTER TABLE `stock_batches`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `stock_batches_batch_number_unique` (`batch_number`),
  ADD KEY `stock_batches_store_id_foreign` (`store_id`),
  ADD KEY `stock_batches_supplier_id_foreign` (`supplier_id`),
  ADD KEY `stock_batches_created_by_foreign` (`created_by`),
  ADD KEY `stock_batches_movement_type_index` (`movement_type`);

--
-- Indexes for table `stock_movements`
--
ALTER TABLE `stock_movements`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `stock_movement_reference_store_item_unique` (`reference_type`,`reference_id`,`store_id`,`item_id`),
  ADD KEY `stock_movements_item_id_foreign` (`item_id`),
  ADD KEY `stock_movements_created_by_foreign` (`created_by`),
  ADD KEY `stock_movements_store_id_item_id_created_at_index` (`store_id`,`item_id`,`created_at`),
  ADD KEY `stock_movements_reference_type_reference_id_index` (`reference_type`,`reference_id`),
  ADD KEY `stock_movements_movement_type_index` (`movement_type`),
  ADD KEY `stock_movements_supplier_id_foreign` (`supplier_id`);

--
-- Indexes for table `stores`
--
ALTER TABLE `stores`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `stores_code_unique` (`code`),
  ADD KEY `stores_is_active_index` (`is_active`);

--
-- Indexes for table `store_stocks`
--
ALTER TABLE `store_stocks`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `store_stocks_store_id_item_id_unique` (`store_id`,`item_id`),
  ADD KEY `store_stocks_item_id_foreign` (`item_id`),
  ADD KEY `store_stocks_store_id_quantity_index` (`store_id`,`quantity`);

--
-- Indexes for table `store_stock_standards`
--
ALTER TABLE `store_stock_standards`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `store_stock_standards_store_id_item_id_unique` (`store_id`,`item_id`),
  ADD KEY `store_stock_standards_item_id_foreign` (`item_id`);

--
-- Indexes for table `store_user`
--
ALTER TABLE `store_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `store_user_store_id_user_id_unique` (`store_id`,`user_id`),
  ADD KEY `store_user_user_id_is_active_index` (`user_id`,`is_active`);

--
-- Indexes for table `suppliers`
--
ALTER TABLE `suppliers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `suppliers_code_unique` (`code`),
  ADD KEY `suppliers_name_index` (`name`),
  ADD KEY `suppliers_is_active_index` (`is_active`);

--
-- Indexes for table `units`
--
ALTER TABLE `units`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `units_name_unique` (`name`),
  ADD UNIQUE KEY `units_symbol_unique` (`symbol`),
  ADD KEY `units_is_active_index` (`is_active`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `users_invitation_token_unique` (`invitation_token`),
  ADD KEY `users_role_index` (`role`),
  ADD KEY `users_is_active_index` (`is_active`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=553;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `items`
--
ALTER TABLE `items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=95;

--
-- AUTO_INCREMENT for table `item_categories`
--
ALTER TABLE `item_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `passkeys`
--
ALTER TABLE `passkeys`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `purchase_orders`
--
ALTER TABLE `purchase_orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=60;

--
-- AUTO_INCREMENT for table `purchase_order_items`
--
ALTER TABLE `purchase_order_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=318;

--
-- AUTO_INCREMENT for table `purchase_order_request_items`
--
ALTER TABLE `purchase_order_request_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=318;

--
-- AUTO_INCREMENT for table `purchase_order_sequences`
--
ALTER TABLE `purchase_order_sequences`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=60;

--
-- AUTO_INCREMENT for table `purchase_requests`
--
ALTER TABLE `purchase_requests`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=82;

--
-- AUTO_INCREMENT for table `purchase_request_items`
--
ALTER TABLE `purchase_request_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=625;

--
-- AUTO_INCREMENT for table `purchase_request_sequences`
--
ALTER TABLE `purchase_request_sequences`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=82;

--
-- AUTO_INCREMENT for table `purchase_request_status_histories`
--
ALTER TABLE `purchase_request_status_histories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=218;

--
-- AUTO_INCREMENT for table `receipts`
--
ALTER TABLE `receipts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `receipt_items`
--
ALTER TABLE `receipt_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=161;

--
-- AUTO_INCREMENT for table `receipt_sequences`
--
ALTER TABLE `receipt_sequences`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `stock_batches`
--
ALTER TABLE `stock_batches`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=178;

--
-- AUTO_INCREMENT for table `stock_movements`
--
ALTER TABLE `stock_movements`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=501;

--
-- AUTO_INCREMENT for table `stores`
--
ALTER TABLE `stores`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `store_stocks`
--
ALTER TABLE `store_stocks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=501;

--
-- AUTO_INCREMENT for table `store_stock_standards`
--
ALTER TABLE `store_stock_standards`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `store_user`
--
ALTER TABLE `store_user`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `units`
--
ALTER TABLE `units`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD CONSTRAINT `activity_logs_actor_id_foreign` FOREIGN KEY (`actor_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `items`
--
ALTER TABLE `items`
  ADD CONSTRAINT `items_item_category_id_foreign` FOREIGN KEY (`item_category_id`) REFERENCES `item_categories` (`id`),
  ADD CONSTRAINT `items_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `units` (`id`);

--
-- Constraints for table `passkeys`
--
ALTER TABLE `passkeys`
  ADD CONSTRAINT `passkeys_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `purchase_orders`
--
ALTER TABLE `purchase_orders`
  ADD CONSTRAINT `purchase_orders_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `purchase_orders_purchase_request_id_foreign` FOREIGN KEY (`purchase_request_id`) REFERENCES `purchase_requests` (`id`);

--
-- Constraints for table `purchase_order_items`
--
ALTER TABLE `purchase_order_items`
  ADD CONSTRAINT `purchase_order_items_item_id_foreign` FOREIGN KEY (`item_id`) REFERENCES `items` (`id`),
  ADD CONSTRAINT `purchase_order_items_purchase_order_id_foreign` FOREIGN KEY (`purchase_order_id`) REFERENCES `purchase_orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchase_order_items_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `units` (`id`);

--
-- Constraints for table `purchase_order_request_items`
--
ALTER TABLE `purchase_order_request_items`
  ADD CONSTRAINT `purchase_order_request_items_purchase_order_item_id_foreign` FOREIGN KEY (`purchase_order_item_id`) REFERENCES `purchase_order_items` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchase_order_request_items_purchase_request_item_id_foreign` FOREIGN KEY (`purchase_request_item_id`) REFERENCES `purchase_request_items` (`id`);

--
-- Constraints for table `purchase_requests`
--
ALTER TABLE `purchase_requests`
  ADD CONSTRAINT `purchase_requests_requested_by_foreign` FOREIGN KEY (`requested_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `purchase_requests_store_id_foreign` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`);

--
-- Constraints for table `purchase_request_items`
--
ALTER TABLE `purchase_request_items`
  ADD CONSTRAINT `purchase_request_items_item_id_foreign` FOREIGN KEY (`item_id`) REFERENCES `items` (`id`),
  ADD CONSTRAINT `purchase_request_items_purchase_request_id_foreign` FOREIGN KEY (`purchase_request_id`) REFERENCES `purchase_requests` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchase_request_items_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `units` (`id`);

--
-- Constraints for table `purchase_request_sequences`
--
ALTER TABLE `purchase_request_sequences`
  ADD CONSTRAINT `purchase_request_sequences_store_id_foreign` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`);

--
-- Constraints for table `purchase_request_status_histories`
--
ALTER TABLE `purchase_request_status_histories`
  ADD CONSTRAINT `purchase_request_status_histories_changed_by_foreign` FOREIGN KEY (`changed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `purchase_request_status_histories_purchase_request_id_foreign` FOREIGN KEY (`purchase_request_id`) REFERENCES `purchase_requests` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `receipts`
--
ALTER TABLE `receipts`
  ADD CONSTRAINT `receipts_purchase_order_id_foreign` FOREIGN KEY (`purchase_order_id`) REFERENCES `purchase_orders` (`id`),
  ADD CONSTRAINT `receipts_received_by_foreign` FOREIGN KEY (`received_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `receipts_stock_applied_by_foreign` FOREIGN KEY (`stock_applied_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `receipts_store_id_foreign` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`);

--
-- Constraints for table `receipt_items`
--
ALTER TABLE `receipt_items`
  ADD CONSTRAINT `receipt_items_purchase_order_item_id_foreign` FOREIGN KEY (`purchase_order_item_id`) REFERENCES `purchase_order_items` (`id`),
  ADD CONSTRAINT `receipt_items_purchase_request_item_id_foreign` FOREIGN KEY (`purchase_request_item_id`) REFERENCES `purchase_request_items` (`id`),
  ADD CONSTRAINT `receipt_items_receipt_id_foreign` FOREIGN KEY (`receipt_id`) REFERENCES `receipts` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `receipt_sequences`
--
ALTER TABLE `receipt_sequences`
  ADD CONSTRAINT `receipt_sequences_store_id_foreign` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`);

--
-- Constraints for table `stock_batches`
--
ALTER TABLE `stock_batches`
  ADD CONSTRAINT `stock_batches_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `stock_batches_store_id_foreign` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `stock_batches_supplier_id_foreign` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `stock_movements`
--
ALTER TABLE `stock_movements`
  ADD CONSTRAINT `stock_movements_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `stock_movements_item_id_foreign` FOREIGN KEY (`item_id`) REFERENCES `items` (`id`),
  ADD CONSTRAINT `stock_movements_store_id_foreign` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`),
  ADD CONSTRAINT `stock_movements_supplier_id_foreign` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `store_stocks`
--
ALTER TABLE `store_stocks`
  ADD CONSTRAINT `store_stocks_item_id_foreign` FOREIGN KEY (`item_id`) REFERENCES `items` (`id`),
  ADD CONSTRAINT `store_stocks_store_id_foreign` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`);

--
-- Constraints for table `store_stock_standards`
--
ALTER TABLE `store_stock_standards`
  ADD CONSTRAINT `store_stock_standards_item_id_foreign` FOREIGN KEY (`item_id`) REFERENCES `items` (`id`),
  ADD CONSTRAINT `store_stock_standards_store_id_foreign` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`);

--
-- Constraints for table `store_user`
--
ALTER TABLE `store_user`
  ADD CONSTRAINT `store_user_store_id_foreign` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `store_user_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
