-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 06, 2025 at 03:33 PM
-- Server version: 10.4.27-MariaDB
-- PHP Version: 8.1.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `mapis`
--

-- --------------------------------------------------------

--
-- Table structure for table `addresses`
--

CREATE TABLE `addresses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `full_nama` varchar(225) NOT NULL,
  `no_hp` varchar(15) NOT NULL,
  `provinsi` varchar(100) NOT NULL,
  `kabupaten` varchar(100) NOT NULL,
  `kecamatan` varchar(100) NOT NULL,
  `kelurahan` varchar(100) NOT NULL,
  `detail_alamat` varchar(225) NOT NULL,
  `kode_pos` int(10) NOT NULL,
  `jenis_alamat` enum('Rumah','Kantor') NOT NULL,
  `is_default` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `addresses`
--

INSERT INTO `addresses` (`id`, `user_id`, `full_nama`, `no_hp`, `provinsi`, `kabupaten`, `kecamatan`, `kelurahan`, `detail_alamat`, `kode_pos`, `jenis_alamat`, `is_default`, `created_at`, `updated_at`) VALUES
(1, 2, 'Kevin Gilbert Le', '+628427894326', 'DKI JAKARTA', 'KOTA ADM. JAKARTA TIMUR', 'Kramatjati', 'Kramatjati', 'Jalan Sudirman No.9', 34229, 'Rumah', 0, '2024-11-12 03:12:29', '2025-07-21 03:00:01'),
(2, 2, 'Jemia Sirlya', '+62874234123', 'JAWA TENGAH', 'KAB. PURBALINGGA', 'Kejobong', 'Sokanegara', 'Jalan Anggrek No.12', 78331, 'Kantor', 0, '2024-11-12 06:40:38', '2025-07-21 03:00:01'),
(3, 41, 'Sirly Lilyana', '6282344775421', 'JAWA TIMUR', 'KAB. PONOROGO', 'Sambit', 'Maguwan', 'Jalan Anggrek Gang 9 No.13', 45121, 'Rumah', 0, '2024-11-19 04:42:25', '2024-12-26 13:33:28'),
(5, 41, 'kaula dira', '623455643455', 'BANTEN', 'KAB. TANGERANG', 'Jayanti', 'Pasir Muncang', 'RT.3 RW.1 Jalan Buaya', 32221, 'Rumah', 0, '2024-11-23 12:29:01', '2024-12-26 13:33:28'),
(7, 41, 'kertajaya alam', '62843447229', 'JAWA TENGAH', 'KAB. MAGELANG', 'Dukun', 'Ngadipuro', 'Jalan keratoan No 54', 44231, 'Rumah', 1, '2024-11-23 12:42:00', '2024-12-26 13:33:28'),
(8, 2, 'Karyo Utomo', '623456454322', 'JAWA TIMUR', 'KAB. MADIUN', 'Dagangan', 'Ngranget', 'Jalan Ambarawa No.5 RT.3 RW.1', 63421, 'Rumah', 1, '2024-11-24 12:15:29', '2025-07-21 03:00:01'),
(9, 43, 'Sanja Winjaya Putra', '628458493856', 'JAWA TIMUR', 'KAB. KEDIRI', 'Ngadiluwih', 'Seketi', 'RT.2 RW.1 Jalan Kayu Jati No.34', 53421, 'Rumah', 1, '2024-11-26 08:39:30', '2024-11-26 08:39:30'),
(10, 42, 'Sahrul Darwin', '08743121892', 'JAWA TIMUR', 'KAB. MALANG', 'Sumbermanjing Wetan', 'Ringinkembar', 'Jalan Adi Sucipto RT 02, RW 01', 21213, 'Rumah', 1, '2024-12-11 16:38:16', '2024-12-11 16:38:16');

-- --------------------------------------------------------

--
-- Table structure for table `banners`
--

CREATE TABLE `banners` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(191) NOT NULL,
  `slug` varchar(191) NOT NULL,
  `photo` varchar(191) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'inactive',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `banners`
--

INSERT INTO `banners` (`id`, `title`, `slug`, `photo`, `description`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Pakan Ternak Berkualitas', 'lorem-ipsum-is', 'images/coklat.png', 'Temukan produk unggulan dengan harga terjangkau.', 'active', '2020-08-14 01:47:38', '2024-12-26 10:45:14'),
(2, 'Belanja hemat setiap hari', 'lorem-ipsum', 'images/baner2.png', 'Dapatkan diskon spesial untuk produk favorit Anda.', 'active', '2020-08-14 01:50:23', '2024-10-09 07:20:44'),
(4, 'Diskon Online Spesial', 'banner', 'images/judul1.png', 'Nikmati berbagai harga menarik', 'active', '2020-08-17 20:46:59', '2024-12-26 10:54:58');

-- --------------------------------------------------------

--
-- Table structure for table `cancellations`
--

CREATE TABLE `cancellations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status_pembatalan` enum('pending','ditolak','disetujui') NOT NULL DEFAULT 'pending',
  `tgl_diajukan` timestamp NULL DEFAULT NULL,
  `tgl_diproses` timestamp NULL DEFAULT NULL,
  `alasan` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cancellations`
--

INSERT INTO `cancellations` (`id`, `order_id`, `user_id`, `status_pembatalan`, `tgl_diajukan`, `tgl_diproses`, `alasan`, `created_at`, `updated_at`) VALUES
(1, 15, 2, 'disetujui', '2024-11-21 09:06:13', '2024-12-06 13:35:25', NULL, '2024-11-21 09:06:13', '2024-12-06 13:35:25'),
(4, 20, 2, 'disetujui', '2024-11-26 14:41:35', '2024-11-27 14:41:35', NULL, '2024-11-26 14:41:35', '2024-11-26 15:11:11'),
(5, 28, 2, 'disetujui', '2024-11-28 02:39:00', '2024-11-29 02:39:00', NULL, '2024-11-28 02:39:00', '2024-11-28 02:40:16'),
(8, 26, 2, 'disetujui', '2024-12-03 13:26:32', '2025-09-04 13:33:23', NULL, '2024-12-03 13:26:32', '2025-09-04 13:33:23'),
(9, 27, 2, 'ditolak', '2024-12-03 13:29:12', '2024-12-05 15:11:14', 'sudah dikirim', '2024-12-03 13:29:12', '2024-12-05 15:11:14'),
(13, 41, 2, 'pending', '2025-09-04 13:37:49', NULL, NULL, '2025-09-04 13:37:49', '2025-09-04 13:37:49');

-- --------------------------------------------------------

--
-- Table structure for table `carts`
--

CREATE TABLE `carts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `quantity` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `carts`
--

INSERT INTO `carts` (`id`, `product_id`, `order_id`, `user_id`, `quantity`, `created_at`, `updated_at`) VALUES
(14, 29, 12, 2, 1, '2024-10-25 01:26:14', '2024-11-14 06:07:45'),
(16, 31, 13, 2, 1, '2024-11-14 21:40:25', '2024-11-14 21:40:59'),
(18, 30, 15, 2, 1, '2024-11-16 19:44:47', '2024-11-19 01:41:32'),
(22, 31, 17, 2, 1, '2024-11-21 13:24:59', '2024-11-22 16:23:06'),
(28, 29, 18, 2, 1, '2024-11-23 06:03:15', '2024-11-24 12:16:43'),
(29, 31, 19, 2, 1, '2024-11-24 13:06:27', '2024-11-24 13:07:03'),
(31, 29, 21, 2, 1, '2024-11-24 13:20:57', '2024-11-24 13:21:31'),
(33, 31, 23, 43, 1, '2024-11-26 08:36:42', '2024-11-26 08:39:30'),
(34, 29, 24, 43, 2, '2024-11-26 11:40:22', '2024-11-26 11:41:30'),
(35, 30, 25, 2, 1, '2024-11-26 11:47:17', '2024-11-26 11:50:26'),
(36, 29, 26, 2, 1, '2024-11-26 11:53:16', '2024-11-26 11:53:49'),
(37, 32, 27, 2, 1, '2024-11-26 11:55:13', '2024-11-26 11:55:42'),
(38, 30, 28, 2, 1, '2024-11-28 02:19:33', '2024-11-28 02:21:28'),
(44, 31, 30, 42, 1, '2024-12-11 16:21:34', '2024-12-11 16:38:17'),
(45, 29, 31, 2, 1, '2024-12-12 11:46:26', '2024-12-12 11:47:31'),
(51, 32, 34, 2, 3, '2024-12-26 08:03:00', '2025-03-17 14:42:55'),
(52, 34, 34, 2, 1, '2024-12-26 13:31:07', '2025-03-17 14:42:55'),
(53, 34, 33, 41, 1, '2024-12-26 13:32:24', '2024-12-26 13:33:40'),
(54, 32, 35, 2, 1, '2025-05-24 14:57:18', '2025-05-24 14:57:46'),
(57, 31, 36, 2, 1, '2025-07-04 14:46:50', '2025-07-06 13:23:01'),
(58, 42, 37, 2, 1, '2025-07-08 07:11:16', '2025-07-08 07:11:53'),
(59, 32, 38, 2, 1, '2025-07-09 04:04:23', '2025-07-09 04:04:55'),
(60, 29, 39, 2, 1, '2025-07-09 06:23:36', '2025-07-09 06:28:57'),
(63, 31, 40, 2, 1, '2025-07-14 15:37:51', '2025-07-21 02:38:25'),
(64, 42, 40, 2, 1, '2025-07-21 02:35:28', '2025-07-21 02:38:25'),
(65, 29, 41, 2, 1, '2025-07-21 02:56:53', '2025-09-04 13:12:59'),
(66, 45, 42, 2, 1, '2025-09-04 13:18:12', '2025-09-04 13:18:34');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(191) NOT NULL,
  `slug` varchar(191) NOT NULL,
  `photo` varchar(191) DEFAULT NULL,
  `is_parent` tinyint(1) NOT NULL DEFAULT 1,
  `parent_id` bigint(20) UNSIGNED DEFAULT NULL,
  `added_by` bigint(20) UNSIGNED DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'inactive',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `title`, `slug`, `photo`, `is_parent`, `parent_id`, `added_by`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Pakan Ternak', 'pakan-ternak', 'images/category/2.png', 1, NULL, NULL, 'active', '2020-08-14 04:26:15', '2024-10-09 06:34:41'),
(2, 'Bahan Pakan', 'bahan-pakan', 'images/category/3.png', 1, NULL, NULL, 'active', '2020-08-14 04:26:40', '2024-10-09 07:15:23'),
(4, 'Pakan Domba', 'pakan-domba', NULL, 0, 1, NULL, 'active', '2020-08-14 04:32:14', '2020-08-14 04:32:14'),
(5, 'Pakan Kambing', 'pakan-kambing', NULL, 0, 1, NULL, 'active', '2020-08-14 04:32:49', '2020-08-14 04:32:49'),
(6, 'Pakan Sapi', 'pakan-sapi', NULL, 0, 1, NULL, 'active', '2020-08-14 04:33:37', '2020-08-14 04:33:37'),
(9, 'Tumpi', 'tumpi', NULL, 0, 2, NULL, 'active', '2023-11-26 15:04:36', '2023-11-26 15:04:36'),
(10, 'Bungkil Sawit', 'bungkil-sawit', NULL, 0, 2, NULL, 'active', '2023-11-26 15:04:52', '2023-11-26 15:04:52'),
(11, 'Kulit Kopi', 'kulit-kopi', NULL, 0, 2, NULL, 'active', '2023-11-26 15:05:14', '2023-11-26 15:05:14'),
(14, 'Kangkung kering', 'kangkung-kering', NULL, 0, 2, NULL, 'active', '2024-11-15 00:49:38', '2024-11-18 02:55:15'),
(15, 'Bungkil Jagung', 'bungkil-jagung', NULL, 0, 2, 1, 'active', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(191) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_resets_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(5, '2020_07_10_025334_create_banners_table', 1),
(6, '2020_07_10_112147_create_categories_table', 1),
(7, '2020_07_11_063857_create_products_table', 1),
(10, '2020_07_12_083638_create_posts_table', 1),
(11, '2020_07_13_151329_create_messages_table', 1),
(12, '2020_07_14_023748_create_shippings_table', 1),
(13, '2020_07_15_054356_create_orders_table', 1),
(14, '2020_07_15_102626_create_carts_table', 1),
(15, '2020_07_16_041623_create_notifications_table', 1),
(18, '2020_07_24_074930_create_product_reviews_table', 1),
(19, '2020_07_24_131727_create_post_comments_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` char(36) NOT NULL,
  `type` varchar(191) NOT NULL,
  `notifiable_type` varchar(191) NOT NULL,
  `notifiable_id` bigint(20) UNSIGNED NOT NULL,
  `data` text NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `type`, `notifiable_type`, `notifiable_id`, `data`, `read_at`, `created_at`, `updated_at`) VALUES
('024a38be-0198-4ce0-bdf4-a1aedd1e1a88', 'App\\Notifications\\StatusNotification', 'App\\User', 1, '{\"title\":\"New Order Received\",\"actionURL\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/order\\/18\",\"fas\":\"fa-file-alt\"}', NULL, '2024-11-24 12:16:43', '2024-11-24 12:16:43'),
('0474b51f-4eb1-4f10-afae-fed60c591161', 'App\\Notifications\\StatusNotification', 'App\\User', 1, '{\"title\":\"New Order Received\",\"actionURL\":\"https:\\/\\/7983-103-163-80-27.ngrok-free.app\\/admin\\/order\\/36\",\"fas\":\"fa-file-alt\"}', NULL, '2025-07-06 13:23:01', '2025-07-06 13:23:01'),
('1689faff-75a1-43a8-9786-88bdf97bc59a', 'App\\Notifications\\StatusNotification', 'App\\User', 1, '{\"title\":\"New Order Received\",\"actionURL\":\"https:\\/\\/cbf64ca6369b.ngrok-free.app\\/admin\\/order\\/40\",\"fas\":\"fa-file-alt\"}', NULL, '2025-07-21 02:38:25', '2025-07-21 02:38:25'),
('1f5b67a8-1ed2-4379-b602-40b27eb86b5f', 'App\\Notifications\\StatusNotification', 'App\\User', 1, '{\"title\":\"New Order Received\",\"actionURL\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/order\\/31\",\"fas\":\"fa-file-alt\"}', '2024-12-24 14:32:20', '2024-12-12 11:47:31', '2024-12-24 14:32:20'),
('20ca2121-01a8-421a-90b7-aa2fec35c746', 'App\\Notifications\\StatusNotification', 'App\\User', 1, '{\"title\":\"New Order Received\",\"actionURL\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/order\\/24\",\"fas\":\"fa-file-alt\"}', NULL, '2024-11-26 11:41:30', '2024-11-26 11:41:30'),
('22e05e45-37c3-4e5d-91f8-0c9fc7af390d', 'App\\Notifications\\StatusNotification', 'App\\User', 1, '{\"title\":\"New Order Received\",\"actionURL\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/order\\/33\",\"fas\":\"fa-file-alt\"}', NULL, '2024-12-26 13:33:40', '2024-12-26 13:33:40'),
('2dd2a0ab-4462-49ef-a3d0-1596c6661108', 'App\\Notifications\\StatusNotification', 'App\\User', 1, '{\"title\":\"New Order Received\",\"actionURL\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/order\\/26\",\"fas\":\"fa-file-alt\"}', '2024-12-24 14:42:28', '2024-11-26 11:53:49', '2024-12-24 14:42:28'),
('36338543-0f17-4062-a617-c90e3f8611d4', 'App\\Notifications\\StatusNotification', 'App\\User', 1, '{\"title\":\"New Order Received\",\"actionURL\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/order\\/35\",\"fas\":\"fa-file-alt\"}', NULL, '2025-05-24 14:57:46', '2025-05-24 14:57:46'),
('37b837ee-370d-4756-9a0b-995303602107', 'App\\Notifications\\StatusNotification', 'App\\User', 1, '{\"title\":\"New Order Received\",\"actionURL\":\"https:\\/\\/2c75-36-73-214-227.ngrok-free.app\\/admin\\/order\\/28\",\"fas\":\"fa-file-alt\"}', NULL, '2024-11-28 02:21:28', '2024-11-28 02:21:28'),
('3d86f492-a118-4174-b47e-4dbf3dd746bf', 'App\\Notifications\\StatusNotification', 'App\\User', 1, '{\"title\":\"New Order Received\",\"actionURL\":\"https:\\/\\/5af67202fde5.ngrok-free.app\\/admin\\/order\\/42\",\"fas\":\"fa-file-alt\"}', NULL, '2025-09-04 13:18:34', '2025-09-04 13:18:34'),
('52c0dc16-4114-4879-a49d-ef2f2e8904f7', 'App\\Notifications\\StatusNotification', 'App\\User', 1, '{\"title\":\"New Order Received\",\"actionURL\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/order\\/27\",\"fas\":\"fa-file-alt\"}', NULL, '2024-11-26 11:55:42', '2024-11-26 11:55:42'),
('7492423b-c3b1-4b17-8de3-dc352a8ea1a3', 'App\\Notifications\\StatusNotification', 'App\\User', 1, '{\"title\":\"New Order Received\",\"actionURL\":\"https:\\/\\/848cdd86a3b5.ngrok-free.app\\/admin\\/order\\/37\",\"fas\":\"fa-file-alt\"}', NULL, '2025-07-08 07:11:53', '2025-07-08 07:11:53'),
('9438f998-38f7-4e07-b63b-9e92a798eaf1', 'App\\Notifications\\StatusNotification', 'App\\User', 1, '{\"title\":\"New Order Received\",\"actionURL\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/order\\/19\",\"fas\":\"fa-file-alt\"}', NULL, '2024-11-24 13:07:03', '2024-11-24 13:07:03'),
('95d0694b-9e14-42b9-a3a9-5592a6738e50', 'App\\Notifications\\StatusNotification', 'App\\User', 1, '{\"title\":\"New Order Received\",\"actionURL\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/order\\/21\",\"fas\":\"fa-file-alt\"}', NULL, '2024-11-24 13:21:31', '2024-11-24 13:21:31'),
('9cd31998-0aac-4c8e-a7b6-770b3e3b6205', 'App\\Notifications\\StatusNotification', 'App\\User', 1, '{\"title\":\"New Order Received\",\"actionURL\":\"https:\\/\\/ca74594c4292.ngrok-free.app\\/admin\\/order\\/38\",\"fas\":\"fa-file-alt\"}', NULL, '2025-07-09 04:04:54', '2025-07-09 04:04:54'),
('a606b7ad-2347-4735-bebc-8925ccf710ab', 'App\\Notifications\\StatusNotification', 'App\\User', 1, '{\"title\":\"New Order Received\",\"actionURL\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/order\\/32\",\"fas\":\"fa-file-alt\"}', NULL, '2024-12-26 08:50:57', '2024-12-26 08:50:57'),
('ba71dd28-5863-4a95-9c4a-8bcbd6a85217', 'App\\Notifications\\StatusNotification', 'App\\User', 1, '{\"title\":\"New Order Received\",\"actionURL\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/order\\/34\",\"fas\":\"fa-file-alt\"}', NULL, '2025-03-17 14:42:55', '2025-03-17 14:42:55'),
('c2b3a6f6-d0b3-49ed-8458-0e984c2a79bc', 'App\\Notifications\\StatusNotification', 'App\\User', 1, '{\"title\":\"New Order Received\",\"actionURL\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/order\\/30\",\"fas\":\"fa-file-alt\"}', NULL, '2024-12-11 16:38:17', '2024-12-11 16:38:17'),
('c32bb5cb-51bf-431b-8348-802d8cf9b7bc', 'App\\Notifications\\StatusNotification', 'App\\User', 1, '{\"title\":\"New Order Received\",\"actionURL\":\"https:\\/\\/2c75-36-73-214-227.ngrok-free.app\\/admin\\/order\\/29\",\"fas\":\"fa-file-alt\"}', NULL, '2024-11-28 02:29:22', '2024-11-28 02:29:22'),
('cf00d43e-ee3b-4297-ba8b-de699f120e8a', 'App\\Notifications\\StatusNotification', 'App\\User', 1, '{\"title\":\"New Order Received\",\"actionURL\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/order\\/22\",\"fas\":\"fa-file-alt\"}', NULL, '2024-11-24 13:24:33', '2024-11-24 13:24:33'),
('d6ab38e2-eb02-472d-b400-f782218105d2', 'App\\Notifications\\StatusNotification', 'App\\User', 1, '{\"title\":\"New Order Received\",\"actionURL\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/order\\/20\",\"fas\":\"fa-file-alt\"}', NULL, '2024-11-24 13:08:56', '2024-11-24 13:08:56'),
('d6b3be11-a385-4278-928b-85cf40f77842', 'App\\Notifications\\StatusNotification', 'App\\User', 1, '{\"title\":\"New Order Received\",\"actionURL\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/order\\/25\",\"fas\":\"fa-file-alt\"}', NULL, '2024-11-26 11:50:26', '2024-11-26 11:50:26'),
('efb0df08-0fe5-49e0-9902-fe654797186f', 'App\\Notifications\\StatusNotification', 'App\\User', 1, '{\"title\":\"New Order Received\",\"actionURL\":\"https:\\/\\/ca74594c4292.ngrok-free.app\\/admin\\/order\\/39\",\"fas\":\"fa-file-alt\"}', NULL, '2025-07-09 06:28:57', '2025-07-09 06:28:57'),
('f8612c90-6677-4a21-81ab-422f167ba820', 'App\\Notifications\\StatusNotification', 'App\\User', 1, '{\"title\":\"New Order Received\",\"actionURL\":\"https:\\/\\/5af67202fde5.ngrok-free.app\\/admin\\/order\\/41\",\"fas\":\"fa-file-alt\"}', NULL, '2025-09-04 13:12:59', '2025-09-04 13:12:59'),
('ffae86e5-048f-4128-a1ff-b30de8c76115', 'App\\Notifications\\StatusNotification', 'App\\User', 1, '{\"title\":\"New Order Received\",\"actionURL\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/order\\/23\",\"fas\":\"fa-file-alt\"}', NULL, '2024-11-26 08:39:30', '2024-11-26 08:39:30');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_number` varchar(191) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `address_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ongkir` double(8,2) DEFAULT NULL,
  `shipping_id` bigint(20) UNSIGNED DEFAULT NULL,
  `date_order` timestamp NULL DEFAULT NULL,
  `date_shipped` timestamp NULL DEFAULT NULL,
  `date_received` timestamp NULL DEFAULT NULL,
  `date_cancel` timestamp NULL DEFAULT NULL,
  `alasan` varchar(191) DEFAULT NULL,
  `total_amount` double(8,2) NOT NULL,
  `status` enum('new','to pay','to ship','to receive','completed','cancel','rejected') NOT NULL DEFAULT 'new',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `order_number`, `user_id`, `address_id`, `ongkir`, `shipping_id`, `date_order`, `date_shipped`, `date_received`, `date_cancel`, `alasan`, `total_amount`, `status`, `created_at`, `updated_at`) VALUES
(1, 'ORD-1234', 2, 1, 200000.00, 1, '2024-11-14 06:07:44', '2024-11-28 02:36:54', '2024-12-07 15:08:21', NULL, NULL, 290000.00, 'completed', '2023-11-28 14:51:26', '2024-12-07 15:08:21'),
(12, 'ORD-BQNLZDGVUU', 2, 1, 300000.00, 1, '2024-11-14 06:07:44', '2024-11-23 11:25:25', '2024-11-26 11:25:25', NULL, NULL, 300246.00, 'completed', '2024-11-14 06:07:44', '2024-11-22 16:06:39'),
(13, 'ORD-2JAGOKTWXB', 2, 1, 12.00, 1, '2024-11-11 17:00:00', NULL, '2024-11-21 12:40:21', NULL, NULL, 1512.00, 'completed', '2024-11-14 21:40:59', '2024-11-21 12:40:21'),
(15, 'ORD-ZY5ITN0ZZK', 2, 1, NULL, 1, '2024-11-19 01:41:32', NULL, NULL, '2024-12-06 13:35:25', 'gjhhbhhu', 171.00, 'cancel', '2024-11-19 01:41:32', '2024-12-06 13:35:25'),
(16, 'ORD-PRQ5HHC0QC', 41, 3, NULL, 5, '2024-11-19 04:42:25', NULL, NULL, '2024-11-20 04:42:25', 'sjdfrihskald', 2063.00, 'rejected', '2024-11-19 04:42:25', '2024-11-22 10:34:43'),
(17, 'ORD-84INDLPJWK', 2, 1, NULL, 1, '2024-11-22 16:23:05', NULL, NULL, '2024-12-06 15:17:47', 'Ganti Produk', 1563.00, 'cancel', '2024-11-22 16:23:05', '2024-12-06 15:17:47'),
(18, 'ORD-PAKDHZVSAK', 2, 8, NULL, 4, '2024-11-24 12:16:42', '2024-11-25 12:16:42', '2025-09-04 13:33:04', NULL, NULL, 171.00, 'completed', '2024-11-24 12:16:42', '2025-09-04 13:33:04'),
(19, 'ORD-JOEZOCNIOD', 2, 8, NULL, 4, '2024-11-24 13:07:02', '2024-11-25 13:07:02', NULL, NULL, NULL, 1500.00, 'to receive', '2024-11-24 13:07:02', '2024-11-24 13:07:02'),
(20, 'ORD-ZSPJO1K9CP', 2, 8, NULL, 4, '2024-11-24 13:08:56', NULL, NULL, '2024-11-26 15:11:11', 'Ingin ubah produk', 63.00, 'cancel', '2024-11-24 13:08:56', '2024-11-26 15:11:11'),
(21, 'ORD-CBK3B3BSOW', 2, 2, NULL, 1, '2024-11-24 13:21:31', NULL, NULL, '2025-05-24 14:42:48', 'ganti produk', 171.00, 'cancel', '2024-11-24 13:21:31', '2025-05-24 14:42:48'),
(22, 'ORD-C0I2SK6CQD', 2, 2, 1000.00, 1, '2024-11-24 13:24:32', '2024-11-25 15:08:56', '2024-12-12 09:01:58', NULL, NULL, 1063.00, 'completed', '2024-11-24 13:24:32', '2024-12-12 09:01:58'),
(23, 'ORD-6XY3GTUG4A', 43, 9, 1000.00, 1, '2024-11-26 08:39:30', '2024-11-27 08:39:30', '2024-12-26 14:10:51', NULL, NULL, 2500.00, 'completed', '2024-11-26 08:39:30', '2024-12-26 14:10:51'),
(24, 'ORD-0EI8WRCZ4K', 43, 9, 10000.00, 1, '2024-11-26 11:41:30', NULL, NULL, '2024-12-13 13:59:36', 'Pembayaran telah kedaluwarsa', 10342.00, 'cancel', '2024-11-26 11:41:30', '2024-12-13 13:59:36'),
(25, 'ORD-OJIHV5LYBA', 2, 8, NULL, 4, '2024-11-26 11:50:26', '2024-11-28 11:50:26', '2024-12-11 16:53:34', NULL, NULL, 171.00, 'completed', '2024-11-26 11:50:26', '2024-12-11 16:53:34'),
(26, 'ORD-EF0OSSXYFP', 2, 8, NULL, 4, '2024-11-26 11:53:49', NULL, NULL, '2025-09-04 13:33:23', 'kesalahan produk', 171.00, 'cancel', '2024-11-26 11:53:49', '2025-09-04 13:33:23'),
(27, 'ORD-HAIMODUAW7', 2, 8, NULL, 4, '2024-11-26 11:55:42', '2024-11-27 11:55:42', '2024-12-26 09:11:21', NULL, 'produk salah', 80000.00, 'completed', '2024-11-26 11:55:42', '2024-12-26 09:11:21'),
(28, 'ORD-NUNT4CW9CT', 2, 8, NULL, 4, '2024-11-28 02:21:27', NULL, NULL, '2024-11-28 02:40:16', 'jshddj', 171.00, 'cancel', '2024-11-28 02:21:27', '2024-12-05 12:55:53'),
(29, 'ORD-TU1Z9C4QEZ', 2, 2, NULL, 1, '2024-11-28 02:29:22', NULL, NULL, '2025-09-04 13:38:17', 'ganti produk', 63.00, 'cancel', '2024-11-28 02:29:22', '2025-09-04 13:38:17'),
(30, 'ORD-H8I8MXMBVZ', 42, 10, NULL, 1, '2024-12-11 16:38:17', NULL, NULL, NULL, NULL, 1500.00, 'rejected', '2024-12-11 16:38:17', '2024-12-11 16:38:17'),
(31, 'ORD-W7QULFJ9R4', 2, 8, NULL, 4, '2024-12-12 11:47:30', '2024-12-13 11:47:30', '2024-12-16 06:00:00', NULL, NULL, 171.00, 'completed', '2024-12-12 11:47:30', '2024-12-13 11:49:08'),
(33, 'ORD-BUTUGNJH7D', 41, 7, 34000.00, 1, '2024-12-26 13:33:39', '2024-12-26 14:09:26', '2024-12-26 14:11:24', NULL, 'ganti lain', 39500.00, 'completed', '2024-12-26 13:33:39', '2024-12-26 14:11:24'),
(34, 'ORD-RBBN4W2E2K', 2, 8, NULL, 4, '2025-03-17 14:42:55', '2025-03-17 14:46:43', NULL, NULL, NULL, 12400.00, 'to receive', '2025-03-17 14:42:55', '2025-03-17 14:46:43'),
(35, 'ORD-LQZYE2KSF0', 2, 8, NULL, 4, '2025-05-24 14:57:46', '2025-09-04 13:32:41', NULL, NULL, NULL, 2300.00, 'to receive', '2025-05-24 14:57:46', '2025-09-04 13:32:41'),
(36, 'ORD-MWQOFBPT62', 2, 8, NULL, 4, '2025-07-06 13:23:01', NULL, NULL, NULL, NULL, 150000.00, 'to ship', '2025-07-06 13:23:01', '2025-07-06 13:23:55'),
(37, 'ORD-TRMZBLVPKI', 2, 8, NULL, 4, '2025-07-08 07:11:52', NULL, NULL, NULL, NULL, 135000.00, 'to ship', '2025-07-08 07:11:52', '2025-07-08 07:11:52'),
(38, 'ORD-01PUW0M4XV', 2, 8, NULL, 4, '2025-07-09 04:04:54', NULL, NULL, NULL, NULL, 2300.00, 'to ship', '2025-07-09 04:04:54', '2025-07-09 04:05:24'),
(39, 'ORD-VPY1JIUVHL', 2, 1, 25000.00, 1, '2025-07-09 06:28:57', NULL, NULL, NULL, NULL, 170000.00, 'to ship', '2025-07-09 06:28:57', '2025-07-21 02:39:12'),
(40, 'ORD-N8UJZGIAS5', 2, 1, NULL, 1, '2025-07-21 02:38:25', NULL, NULL, '2025-09-04 13:23:15', 'produk habis', 285000.00, 'rejected', '2025-07-21 02:38:25', '2025-09-04 13:23:15'),
(41, 'ORD-V8LX40ASGW', 2, 8, NULL, 4, '2025-09-04 13:12:58', NULL, NULL, NULL, 'ganti produk', 145000.00, 'to ship', '2025-09-04 13:12:58', '2025-09-04 13:37:49'),
(42, 'ORD-CMNIWTYVF0', 2, 8, NULL, 4, '2025-09-04 13:18:34', NULL, NULL, NULL, NULL, 5500.00, 'to pay', '2025-09-04 13:18:34', '2025-09-04 13:18:34');

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(191) NOT NULL,
  `token` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `password_resets`
--

INSERT INTO `password_resets` (`email`, `token`, `created_at`) VALUES
('jejenizarina@gmail.com', '$2y$10$wJgiXNFak.XUYjDoOl/rs.B0cWCAa4xSEtBJnS9eOx49kui0Ym5k.', '2024-12-13 15:30:32');

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `method_payment` enum('cod','online payment') NOT NULL,
  `total_bayar` double(8,2) DEFAULT NULL,
  `date_payment` timestamp NULL DEFAULT NULL,
  `status` enum('unpaid','pending','failed','paid') NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `order_id`, `user_id`, `method_payment`, `total_bayar`, `date_payment`, `status`, `created_at`, `updated_at`) VALUES
(1, 12, 2, 'online payment', 300246.00, '2024-11-22 11:25:25', 'paid', '2024-11-14 06:07:45', '2024-11-22 11:25:25'),
(2, 1, 2, 'online payment', 290000.00, '2024-11-28 02:35:05', 'paid', NULL, '2024-11-28 02:35:05'),
(3, 13, 2, 'online payment', 1512.00, '2024-11-15 04:42:29', 'paid', '2024-11-14 21:40:59', '2024-11-14 21:42:50'),
(5, 15, 2, 'online payment', NULL, NULL, 'unpaid', '2024-11-19 01:41:32', '2024-11-19 01:41:32'),
(6, 16, 41, 'online payment', NULL, NULL, 'unpaid', '2024-11-19 04:42:25', '2024-11-19 04:42:25'),
(7, 17, 2, 'online payment', NULL, NULL, 'unpaid', '2024-11-22 16:23:06', '2024-11-22 16:23:06'),
(8, 18, 2, 'cod', NULL, '2025-09-04 13:33:04', 'paid', '2024-11-24 12:16:43', '2025-09-04 13:33:04'),
(9, 19, 2, 'cod', NULL, NULL, 'unpaid', '2024-11-24 13:07:03', '2024-11-24 13:07:03'),
(10, 20, 2, 'online payment', 63.00, '2024-11-25 07:51:15', 'paid', '2024-11-24 13:08:57', '2024-11-25 07:51:15'),
(11, 21, 2, 'online payment', NULL, NULL, 'unpaid', '2024-11-24 13:21:31', '2024-11-24 13:21:31'),
(12, 22, 2, 'cod', NULL, '2024-12-12 09:01:58', 'paid', '2024-11-24 13:24:33', '2024-12-12 09:01:58'),
(13, 23, 43, 'cod', NULL, '2024-12-26 14:10:51', 'paid', '2024-11-26 08:39:30', '2024-12-26 14:10:51'),
(14, 24, 43, 'online payment', NULL, NULL, 'failed', '2024-11-26 11:41:30', '2024-12-13 13:59:36'),
(15, 25, 2, 'cod', NULL, '2024-12-11 16:53:34', 'paid', '2024-11-26 11:50:26', '2024-12-11 16:53:34'),
(16, 26, 2, 'online payment', 171.00, '2024-11-27 16:26:31', 'paid', '2024-11-26 11:53:49', '2024-11-27 16:27:06'),
(17, 27, 2, 'cod', NULL, '2024-12-26 09:11:21', 'paid', '2024-11-26 11:55:42', '2024-12-26 09:11:21'),
(18, 28, 2, 'online payment', 171.00, '2024-11-28 02:22:29', 'paid', '2024-11-28 02:21:28', '2024-11-28 02:24:49'),
(19, 29, 2, 'cod', NULL, NULL, 'unpaid', '2024-11-28 02:29:23', '2024-11-28 02:29:23'),
(20, 30, 42, 'cod', NULL, NULL, 'unpaid', '2024-12-11 16:38:17', '2024-12-11 16:38:17'),
(21, 31, 2, 'online payment', 171.00, '2024-12-13 11:48:38', 'paid', '2024-12-12 11:47:31', '2024-12-13 11:49:08'),
(23, 33, 41, 'cod', NULL, '2024-12-26 14:11:24', 'paid', '2024-12-26 13:33:40', '2024-12-26 14:11:24'),
(24, 34, 2, 'cod', NULL, NULL, 'unpaid', '2025-03-17 14:42:55', '2025-03-17 14:42:55'),
(25, 35, 2, 'cod', NULL, NULL, 'unpaid', '2025-05-24 14:57:46', '2025-05-24 14:57:46'),
(26, 36, 2, 'online payment', 150000.00, '2025-07-06 13:23:33', 'paid', '2025-07-06 13:23:01', '2025-07-06 13:23:55'),
(27, 37, 2, 'online payment', NULL, NULL, 'unpaid', '2025-07-08 07:11:53', '2025-07-08 07:11:53'),
(28, 38, 2, 'online payment', 2300.00, '2025-07-09 04:05:09', 'paid', '2025-07-09 04:04:55', '2025-07-09 04:05:24'),
(29, 39, 2, 'online payment', 170000.00, '2025-07-21 02:38:53', 'paid', '2025-07-09 06:28:57', '2025-07-21 02:39:12'),
(30, 40, 2, 'online payment', NULL, NULL, 'unpaid', '2025-07-21 02:38:25', '2025-07-21 02:38:25'),
(31, 41, 2, 'online payment', 145000.00, '2025-09-04 13:16:22', 'paid', '2025-09-04 13:12:59', '2025-09-04 13:17:24'),
(32, 42, 2, 'online payment', NULL, NULL, 'unpaid', '2025-09-04 13:18:34', '2025-09-04 13:18:34');

-- --------------------------------------------------------

--
-- Table structure for table `posts`
--

CREATE TABLE `posts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(191) NOT NULL,
  `slug` varchar(191) NOT NULL,
  `summary` text DEFAULT NULL,
  `description` longtext NOT NULL,
  `quote` text DEFAULT NULL,
  `photo` varchar(191) DEFAULT NULL,
  `added_by` bigint(20) UNSIGNED DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `posts`
--

INSERT INTO `posts` (`id`, `title`, `slug`, `summary`, `description`, `quote`, `photo`, `added_by`, `status`, `created_at`, `updated_at`) VALUES
(3, 'Manajemen Pembibitan Domba', 'the-standard-lorem-ipsum-passage-used-since-the-1500s', '<p><span style=\"font-family: &quot;Open Sans&quot;, Arial, sans-serif; font-size: 14px; text-align: justify;\">Pemilihan domba yang sesuai dengan standar induk lokal merupakan asprek penting untuk memastikan kualitas ternak yang akan dihasilkan</span><br></p>', '<h3 style=\"margin: 15px 0px; padding: 0px; font-size: 14px; font-family: &quot;Open Sans&quot;, Arial, sans-serif;\"><p data-pm-slice=\"0 0 []\" style=\"\"><b>PEMILIHAN DOMBA</b><br>Pemilihan domba untuk pembibitan memerlukan perhatian terhadap beberapa aspek penting untuk memastikan kualitas dan kesehatan ternak. Standar induk lokal yang baik harus memenuhi beberapa kriteria, seperti umur minimal 9 bulan dan bobot minimal 20 kg. Selain itu, Body Condition Score (BCS) harus mencapai skor 3, yang menunjukkan kondisi tubuh yang ideal, serta bebas dari penyakit. Pemilihan domba dengan standar ini akan memastikan bahwa hewan tersebut memiliki potensi reproduksi yang baik dan dapat mendukung kelangsungan usaha peternakan.</p><p style=\"\"></p><p style=\"\"><b>KANDANG</b><br>Standar kandang juga sangat penting dalam menjaga kesehatan domba. Kandang harus bersih dan kering untuk menghindari risiko penyakit. Setiap domba dewasa memerlukan ruang minimal 1 m², yang memungkinkan mereka bergerak dengan bebas. Selain itu, kandang harus dilengkapi dengan sanitasi udara yang baik dan memiliki kekuatan konstruksi yang memadai untuk menghindari kerusakan atau kecelakaan.</p><p style=\"\"></p><p style=\"\"><b>SISTEM PERKAWINAN KOLONI DOMBA</b><br>Untuk sistem perkawinan koloni, perbandingan antara jantan dan betina sebaiknya berkisar antara 1 jantan untuk 10-20 betina, dengan siklus birahi betina berlangsung antara 17 hingga 21 hari. Pemantauan kebuntingan juga sangat penting untuk memastikan keberhasilan reproduksi. Pemeriksaan rutin menggunakan USG setiap bulan akan membantu memastikan domba yang sedang hamil. Selain itu, pencatatan yang teliti mengenai domba yang masuk koloni, usia, tanggal kawin, dan keturunan genetik sangat diperlukan untuk memantau kualitas dan perkembangan peternakan secara keseluruhan. Semua aspek ini saling mendukung untuk menciptakan koloni domba yang sehat dan produktif.</p></h3>', '<p>Fokus utama yaitu pemilihan induk, persiapa kandang, pembarian pakan, serta pengendaliam kelahiran</p>', 'images/blog/1735214093_1 (1).jpg', 1, 'active', '2024-10-14 02:59:33', '2024-12-26 11:54:53'),
(5, 'Manajemen Penggemukan Domba', 'the-standard-lorem-ipsum-passage', '<p><span style=\"font-family: &quot;Open Sans&quot;, Arial, sans-serif; font-size: 14px; text-align: justify;\">Hal yang perlu di perhatikan dalam program penggemukan domba</span><br></p>', '<p style=\"margin: 15px 0px; padding: 0px;\"><font face=\"Open Sans, Arial, sans-serif\"><span style=\"font-size: 14px;\"><b>PEMILIHAN DOMBA&nbsp;<br></b></span></font>Pemilihan domba yang tepat sangat penting untuk memastikan kualitas dan kesehatan ternak. Domba yang dipilih harus memiliki umur minimal 6 hingga 8 bulan dengan bobot lebih dari 15 kg. Selain itu, Body Condition Score (BCS) harus mencapai skor 3, menandakan bahwa domba dalam kondisi tubuh yang sehat dan ideal. Pemilihan domba juga harus memastikan bahwa ternak bebas dari penyakit, guna mencegah penyebaran infeksi di dalam kandang<b style=\"font-size: 14px; font-family: &quot;Open Sans&quot;, Arial, sans-serif;\"><br><br></b><b style=\"font-size: 14px; font-family: &quot;Open Sans&quot;, Arial, sans-serif;\">KANDANG<br></b>Kandang untuk domba juga harus memenuhi standar tertentu untuk mendukung pertumbuhan dan kenyamanan ternak. Kandang yang digunakan harus bersih dan kering, dengan ukuran yang memadai, yaitu 1 m² per domba dewasa. Sanitasi udara dan kekuatan konstruksi kandang harus diperhatikan untuk menghindari potensi penyakit atau kerusakan pada struktur kandang.</p><p style=\"margin: 15px 0px; padding: 0px;\"><font face=\"Open Sans, Arial, sans-serif\"><span style=\"font-size: 14px;\"><b>PAKAN<br></b></span></font>Pemberian pakan yang tepat juga menjadi faktor penentu dalam pertumbuhan domba. Pakan konsentrat dengan kandungan protein kasar antara 14-16% dan energi TDN 65-70% sangat diperlukan untuk mendukung pertumbuhan. Serat kasar maksimal 12% juga penting agar pencernaan domba tetap sehat. Pemberian pakan konsentrat sebaiknya mencapai 4% dari bobot badan domba, untuk memastikan domba mendapatkan asupan yang cukup untuk tumbuh dengan baik.</p><p style=\"margin: 15px 0px; padding: 0px;\"><font face=\"Open Sans, Arial, sans-serif\"><span style=\"font-size: 14px;\"><b>MONITORING<br></b></span></font></p><p>Monitoring pertumbuhan bobot badan juga harus dilakukan secara rutin. Penimbangan sampling mingguan terhadap 10% populasi domba sangat dianjurkan untuk memantau perkembangan ternak. Proses penggemukan sebaiknya dilakukan selama 3 hingga 4 bulan dengan standar pertambahan berat badan (PBB) sekitar 100 gram per hari. Domba yang tidak menunjukkan performa yang baik harus dipisahkan dari kelompok utama untuk memaksimalkan hasil yang diperoleh.</p><p>Dengan mengikuti standar pemilihan domba, kandang, pakan, dan monitoring yang tepat, peternak dapat memastikan ternak tumbuh dengan sehat dan optimal.</p>', '<p>Pemilihan domba, kesiapan kandang, pemberian pakan terbaik, dan monitoring berat badan sangat penting diperhatikan dalam program penggemukan domba</p>', 'images/blog/1735212993_1.jpg', 1, 'active', '2024-11-15 06:58:45', '2024-12-26 11:44:52'),
(6, 'Peran Pakan Ternak dalam Meningkatkan Kualitas Daging dan Susu', 'lorem-ipsum-is-simply', '<p>Pemilihan pakan ternak yang tepat merupakan kunci dari keberhasilan perternakan, kenali pakan ternak yang tepat untuk hewan ternak</p>', '<h2 style=\"margin-right: 0px; margin-bottom: 10px; margin-left: 0px; padding: 0px; font-family: DauphinPlain; font-size: 24px; line-height: 24px;\"><p style=\"margin-right: 0px; margin-bottom: 0px; margin-left: 0px; padding: 0px 0px 1em; border: 0px; outline: 0px; font-size: 16px; text-size-adjust: 100%; vertical-align: baseline; background-image: initial; background-position: initial; background-size: initial; background-repeat: initial; background-attachment: initial; background-origin: initial; background-clip: initial; color: rgb(85, 85, 85); font-family: &quot;Open Sans&quot;, Arial, sans-serif;\">Pemilihan pakan ternak tidak boleh dianggap remeh. Bagai kunci keberhasilan dalam dunia peternakan, pakan yang tepat adalah nutrisi vital yang menentukan kualitas produk akhir, apakah itu daging yang empuk, telur yang bergizi, atau susu yang kaya akan lemak.</p><p style=\"margin-right: 0px; margin-bottom: 0px; margin-left: 0px; padding: 0px 0px 1em; border: 0px; outline: 0px; font-size: 16px; text-size-adjust: 100%; vertical-align: baseline; background-image: initial; background-position: initial; background-size: initial; background-repeat: initial; background-attachment: initial; background-origin: initial; background-clip: initial; color: rgb(85, 85, 85); font-family: &quot;Open Sans&quot;, Arial, sans-serif;\">Sebagai sesama warga Desa Cikoneng, mari kita telusuri bersama pentingnya pemilihan pakan ternak yang tepat. Dengan memahami kebutuhan gizi ternak kita, kita dapat meningkatkan produktivitas peternakan dan memperoleh hasil yang menguntungkan.</p></h2><h2 style=\"margin-right: 0px; margin-bottom: 0px; margin-left: 0px; padding: 0px 0px 10px; border: 0px; outline: 0px; font-size: 26px; text-size-adjust: 100%; vertical-align: baseline; background-image: initial; background-position: initial; background-size: initial; background-repeat: initial; background-attachment: initial; background-origin: initial; background-clip: initial; color: rgb(51, 51, 51); line-height: 1.3em; font-weight: bold; letter-spacing: 1px; font-family: Raleway, Helvetica, Arial, Lucida, sans-serif;\">Jenis Pakan Ternak</h2><h2 style=\"margin-right: 0px; margin-bottom: 10px; margin-left: 0px; padding: 0px; font-family: DauphinPlain; font-size: 24px; line-height: 24px;\"><p style=\"margin-right: 0px; margin-bottom: 0px; margin-left: 0px; padding: 0px 0px 1em; border: 0px; outline: 0px; font-size: 16px; text-size-adjust: 100%; vertical-align: baseline; background-image: initial; background-position: initial; background-size: initial; background-repeat: initial; background-attachment: initial; background-origin: initial; background-clip: initial; color: rgb(85, 85, 85); font-family: &quot;Open Sans&quot;, Arial, sans-serif;\">Seperti kita manusia yang memiliki pola makan beragam, ternak pun membutuhkan nutrisi yang bervariasi. Terdapat dua jenis pakan ternak utama:</p><ul style=\"margin-right: 0px; margin-bottom: 0px; margin-left: 0px; padding: 0px 0px 23px 1em; border: 0px; outline: 0px; font-size: 16px; text-size-adjust: 100%; vertical-align: baseline; background-image: initial; background-position: initial; background-size: initial; background-repeat: initial; background-attachment: initial; background-origin: initial; background-clip: initial; list-style-position: initial; list-style-image: initial; line-height: 26px; color: rgb(85, 85, 85); font-family: &quot;Open Sans&quot;, Arial, sans-serif;\"><li style=\"margin: 0px; padding: 0px; border: 0px; outline: 0px; text-size-adjust: 100%; vertical-align: baseline; background: transparent;\"><span style=\"margin: 0px; padding: 0px; border: 0px; outline: 0px; text-size-adjust: 100%; vertical-align: baseline; background: transparent; font-weight: 700;\">Pakan Kasar:</span>&nbsp;Tinggi serat dan umumnya berasal dari tanaman, seperti rumput, jerami, dan silase.</li><li style=\"margin: 0px; padding: 0px; border: 0px; outline: 0px; text-size-adjust: 100%; vertical-align: baseline; background: transparent;\"><span style=\"margin: 0px; padding: 0px; border: 0px; outline: 0px; text-size-adjust: 100%; vertical-align: baseline; background: transparent; font-weight: 700;\">Pakan Konsentrat:</span>&nbsp;Tinggi energi dan protein, umumnya berasal dari sumber hewani atau nabati, seperti biji-bijian, bungkil kedelai, dan ampas tahu.</li></ul></h2><h2 style=\"margin-right: 0px; margin-bottom: 0px; margin-left: 0px; padding: 0px 0px 10px; border: 0px; outline: 0px; font-size: 26px; text-size-adjust: 100%; vertical-align: baseline; background-image: initial; background-position: initial; background-size: initial; background-repeat: initial; background-attachment: initial; background-origin: initial; background-clip: initial; color: rgb(51, 51, 51); line-height: 1.3em; font-weight: bold; letter-spacing: 1px; font-family: Raleway, Helvetica, Arial, Lucida, sans-serif;\">Komposisi Pakan yang Seimbang</h2><h2 style=\"margin-right: 0px; margin-bottom: 10px; margin-left: 0px; padding: 0px; font-family: DauphinPlain; font-size: 24px; line-height: 24px;\"><p style=\"margin-right: 0px; margin-bottom: 0px; margin-left: 0px; padding: 0px 0px 1em; border: 0px; outline: 0px; font-size: 16px; text-size-adjust: 100%; vertical-align: baseline; background-image: initial; background-position: initial; background-size: initial; background-repeat: initial; background-attachment: initial; background-origin: initial; background-clip: initial; color: rgb(85, 85, 85); font-family: &quot;Open Sans&quot;, Arial, sans-serif;\">Rahasia pakan yang tepat terletak pada keseimbangan komposisi nutrisi. Ternak membutuhkan protein, karbohidrat, lemak, vitamin, dan mineral dalam jumlah yang cukup. Kekurangan nutrisi dapat berdampak negatif pada kesehatan, pertumbuhan, dan produksi ternak.<br></p><p style=\"margin-right: 0px; margin-bottom: 0px; margin-left: 0px; padding: 0px 0px 1em; border: 0px; outline: 0px; font-size: 16px; text-size-adjust: 100%; vertical-align: baseline; background-image: initial; background-position: initial; background-size: initial; background-repeat: initial; background-attachment: initial; background-origin: initial; background-clip: initial; color: rgb(85, 85, 85); font-family: &quot;Open Sans&quot;, Arial, sans-serif;\">Layaknya mesin mobil yang membutuhkan bahan bakar berkualitas, ternak kita pun membutuhkan pakan yang memenuhi standar mutu. Bahan pakan yang terkontaminasi atau rusak dapat menyebabkan masalah kesehatan dan penurunan kualitas produk.</p></h2><h2 style=\"margin-right: 0px; margin-bottom: 0px; margin-left: 0px; padding: 0px 0px 10px; border: 0px; outline: 0px; font-size: 26px; text-size-adjust: 100%; vertical-align: baseline; background-image: initial; background-position: initial; background-size: initial; background-repeat: initial; background-attachment: initial; background-origin: initial; background-clip: initial; color: rgb(51, 51, 51); line-height: 1.3em; font-weight: bold; letter-spacing: 1px; font-family: Raleway, Helvetica, Arial, Lucida, sans-serif;\">Faktor yang Mempengaruhi Pemilihan Pakan</h2><h2 style=\"margin-right: 0px; margin-bottom: 10px; margin-left: 0px; padding: 0px; font-family: DauphinPlain; font-size: 24px; line-height: 24px;\"><p style=\"margin-right: 0px; margin-bottom: 0px; margin-left: 0px; padding: 0px 0px 1em; border: 0px; outline: 0px; font-size: 16px; text-size-adjust: 100%; vertical-align: baseline; background-image: initial; background-position: initial; background-size: initial; background-repeat: initial; background-attachment: initial; background-origin: initial; background-clip: initial; color: rgb(85, 85, 85); font-family: &quot;Open Sans&quot;, Arial, sans-serif;\">Dalam memilih pakan ternak, beberapa faktor yang perlu dipertimbangkan antara lain:</p><ul style=\"margin-right: 0px; margin-bottom: 0px; margin-left: 0px; padding: 0px 0px 23px 1em; border: 0px; outline: 0px; font-size: 16px; text-size-adjust: 100%; vertical-align: baseline; background-image: initial; background-position: initial; background-size: initial; background-repeat: initial; background-attachment: initial; background-origin: initial; background-clip: initial; list-style-position: initial; list-style-image: initial; line-height: 26px; color: rgb(85, 85, 85); font-family: &quot;Open Sans&quot;, Arial, sans-serif;\"><li style=\"margin: 0px; padding: 0px; border: 0px; outline: 0px; text-size-adjust: 100%; vertical-align: baseline; background: transparent;\"><span style=\"margin: 0px; padding: 0px; border: 0px; outline: 0px; text-size-adjust: 100%; vertical-align: baseline; background: transparent; font-weight: 700;\">Jenis Ternak:</span>&nbsp;Sapi, kambing, ayam, dan babi memiliki kebutuhan gizi yang berbeda-beda.</li><li style=\"margin: 0px; padding: 0px; border: 0px; outline: 0px; text-size-adjust: 100%; vertical-align: baseline; background: transparent;\"><span style=\"margin: 0px; padding: 0px; border: 0px; outline: 0px; text-size-adjust: 100%; vertical-align: baseline; background: transparent; font-weight: 700;\">Tahap Produksi:</span>&nbsp;Kebutuhan gizi ternak berubah seiring dengan usianya, apakah sedang dalam masa pertumbuhan, produksi, atau reproduksi.</li><li style=\"margin: 0px; padding: 0px; border: 0px; outline: 0px; text-size-adjust: 100%; vertical-align: baseline; background: transparent;\"><span style=\"margin: 0px; padding: 0px; border: 0px; outline: 0px; text-size-adjust: 100%; vertical-align: baseline; background: transparent; font-weight: 700;\">Kondisi Lingkungan:</span>&nbsp;Iklim, musim, dan ketersediaan pakan lokal memengaruhi ketersediaan dan komposisi pakan.</li></ul></h2><h2 style=\"margin-right: 0px; margin-bottom: 0px; margin-left: 0px; padding: 0px 0px 10px; border: 0px; outline: 0px; font-size: 26px; text-size-adjust: 100%; vertical-align: baseline; background-image: initial; background-position: initial; background-size: initial; background-repeat: initial; background-attachment: initial; background-origin: initial; background-clip: initial; color: rgb(51, 51, 51); line-height: 1.3em; font-weight: bold; letter-spacing: 1px; font-family: Raleway, Helvetica, Arial, Lucida, sans-serif;\">Dampak Pemilihan Pakan yang Tepat</h2><h2 style=\"margin-right: 0px; margin-bottom: 10px; margin-left: 0px; padding: 0px; font-family: DauphinPlain; font-size: 24px; line-height: 24px;\"><p style=\"margin-right: 0px; margin-bottom: 0px; margin-left: 0px; padding: 0px 0px 1em; border: 0px; outline: 0px; font-size: 16px; text-size-adjust: 100%; vertical-align: baseline; background-image: initial; background-position: initial; background-size: initial; background-repeat: initial; background-attachment: initial; background-origin: initial; background-clip: initial; color: rgb(85, 85, 85); font-family: &quot;Open Sans&quot;, Arial, sans-serif;\">Dengan memilih pakan yang tepat, kita dapat menuai banyak manfaat, di antaranya:</p><ul style=\"margin-right: 0px; margin-bottom: 0px; margin-left: 0px; padding: 0px 0px 23px 1em; border: 0px; outline: 0px; font-size: 16px; text-size-adjust: 100%; vertical-align: baseline; background-image: initial; background-position: initial; background-size: initial; background-repeat: initial; background-attachment: initial; background-origin: initial; background-clip: initial; list-style-position: initial; list-style-image: initial; line-height: 26px; color: rgb(85, 85, 85); font-family: &quot;Open Sans&quot;, Arial, sans-serif;\"><li style=\"margin: 0px; padding: 0px; border: 0px; outline: 0px; text-size-adjust: 100%; vertical-align: baseline; background: transparent;\"><span style=\"margin: 0px; padding: 0px; border: 0px; outline: 0px; text-size-adjust: 100%; vertical-align: baseline; background: transparent; font-weight: 700;\">Produktivitas Meningkat:</span>&nbsp;Ternak yang cukup gizi akan menghasilkan daging, telur, atau susu dalam jumlah yang lebih banyak dan berkualitas.</li><li style=\"margin: 0px; padding: 0px; border: 0px; outline: 0px; text-size-adjust: 100%; vertical-align: baseline; background: transparent;\"><span style=\"margin: 0px; padding: 0px; border: 0px; outline: 0px; text-size-adjust: 100%; vertical-align: baseline; background: transparent; font-weight: 700;\">Kesehatan Terjaga:</span>&nbsp;Pakan yang seimbang membantu menjaga kesehatan ternak, mengurangi penyakit dan kematian.</li><li style=\"margin: 0px; padding: 0px; border: 0px; outline: 0px; text-size-adjust: 100%; vertical-align: baseline; background: transparent;\"><span style=\"margin: 0px; padding: 0px; border: 0px; outline: 0px; text-size-adjust: 100%; vertical-align: baseline; background: transparent; font-weight: 700;\">Penghematan Biaya:</span>&nbsp;Pakan yang tepat dapat mengoptimalkan pemanfaatan pakan, sehingga mengurangi biaya produksi.</li><li style=\"margin: 0px; padding: 0px; border: 0px; outline: 0px; text-size-adjust: 100%; vertical-align: baseline; background: transparent;\"><span style=\"margin: 0px; padding: 0px; border: 0px; outline: 0px; text-size-adjust: 100%; vertical-align: baseline; background: transparent; font-weight: 700;\">Produk Unggulan:</span>&nbsp;Kualitas produk peternakan yang baik akan meningkatkan citra dan nilai jual.</li></ul></h2><h2 style=\"margin-right: 0px; margin-bottom: 0px; margin-left: 0px; padding: 0px 0px 10px; border: 0px; outline: 0px; font-size: 26px; text-size-adjust: 100%; vertical-align: baseline; background-image: initial; background-position: initial; background-size: initial; background-repeat: initial; background-attachment: initial; background-origin: initial; background-clip: initial; color: rgb(51, 51, 51); line-height: 1.3em; font-weight: bold; letter-spacing: 1px; font-family: Raleway, Helvetica, Arial, Lucida, sans-serif;\">Kesimpulan</h2><h2 style=\"margin-right: 0px; margin-bottom: 10px; margin-left: 0px; padding: 0px; font-family: DauphinPlain; font-size: 24px; line-height: 24px;\"><p style=\"margin-right: 0px; margin-bottom: 0px; margin-left: 0px; padding: 0px 0px 1em; border: 0px; outline: 0px; font-size: 16px; text-size-adjust: 100%; vertical-align: baseline; background-image: initial; background-position: initial; background-size: initial; background-repeat: initial; background-attachment: initial; background-origin: initial; background-clip: initial; color: rgb(85, 85, 85); font-family: &quot;Open Sans&quot;, Arial, sans-serif;\">Pemilihan pakan ternak yang tepat adalah kunci kesuksesan dalam peternakan. Dengan memahami kebutuhan gizi ternak dan mempertimbangkan berbagai faktor yang memengaruhi, kita dapat memberikan pakan terbaik untuk meningkatkan kualitas produk peternakan.</p></h2>', '<p>Tingkatkan kualitas hewan ternak dengan memberikan pakan ternak terbaik</p>', 'images/blog/pakan(1).jpg', 1, 'active', '2024-11-17 20:54:19', '2024-12-26 11:59:48'),
(8, 'Pakan Ruminansia dalam Mengoptimalkan Produktivitas dan Keseimbangan Pencernaan', 'pakan-ruminansia-dalam-mengoptimalkan-produktivitas-dan-keseimbangan-pencernaan', '<p>Pengelolaan pakan yang tepat dapat membantu menekan biaya pemeliharaan dan meningkatkan kualitas hasil peternakan, seperti daging dan susu.</p>', '<p style=\"border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-variant-alternates: inherit; font-variant-position: inherit; font-stretch: inherit; line-height: 24px; font-family: Lato, sans-serif; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; margin-right: 0px; margin-bottom: 15px; margin-left: 0px; outline: 0px; padding: 0px; vertical-align: baseline; color: rgb(102, 102, 102);\">Ternak ruminansia memiliki peranan yang penting dalam penyediaan susu dan daging sebagai sumber protein hewani bagi manusia. Peningkatan produktivitas terus dilakukan untuk mencukupi permintaan masyarakat dalam memenuhi kebutuhan zat gizi tersebut. Salah satu upaya yang dapat dilakukan yaitu dengan meningkatkan kualitas pakan. Secara umum kondisi pakan terutama hijauan di Indonesia belum sepenuhnya memenuhi kebutuhan ternak, sehingga perlu ditambahkan bahan pakan lainnya antara lain konsentrat, suplemen dan aditif.</p><p style=\"border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-variant-alternates: inherit; font-variant-position: inherit; font-stretch: inherit; line-height: 24px; font-family: Lato, sans-serif; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; margin-right: 0px; margin-bottom: 15px; margin-left: 0px; outline: 0px; padding: 0px; vertical-align: baseline; color: rgb(102, 102, 102);\"><strong style=\"border: 0px; font-variant: inherit; font-stretch: inherit; line-height: inherit; font-family: inherit; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; font-style: inherit; font-weight: bold; margin: 0px; outline: 0px; padding: 0px; vertical-align: baseline;\">Sumber Bahan Pakan Ruminansia</strong></p><p style=\"border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-variant-alternates: inherit; font-variant-position: inherit; font-stretch: inherit; line-height: 24px; font-family: Lato, sans-serif; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; margin-right: 0px; margin-bottom: 15px; margin-left: 0px; outline: 0px; padding: 0px; vertical-align: baseline; color: rgb(102, 102, 102);\">1. Hijauan</p><p style=\"border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-variant-alternates: inherit; font-variant-position: inherit; font-stretch: inherit; line-height: 24px; font-family: Lato, sans-serif; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; margin-right: 0px; margin-bottom: 15px; margin-left: 0px; outline: 0px; padding: 0px; vertical-align: baseline; color: rgb(102, 102, 102);\">Hijauan merupakan bahan pakan utama ternak ruminansia yang mengandung serat kasar lebih dari 18%. Hijauan yang berkualitas mengandung protein kasar dan total digestible nutrient (TDN) yang tinggi. Jenis-jenis hijauan yang digunakan dalam menyusun ransum ruminansia antara lain :</p><p style=\"border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-variant-alternates: inherit; font-variant-position: inherit; font-stretch: inherit; line-height: 24px; font-family: Lato, sans-serif; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; margin-right: 0px; margin-bottom: 15px; margin-left: 0px; outline: 0px; padding: 0px; vertical-align: baseline; color: rgb(102, 102, 102);\">a. Rumput-rumputan</p><p style=\"border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-variant-alternates: inherit; font-variant-position: inherit; font-stretch: inherit; line-height: 24px; font-family: Lato, sans-serif; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; margin-right: 0px; margin-bottom: 15px; margin-left: 0px; outline: 0px; padding: 0px; vertical-align: baseline; color: rgb(102, 102, 102);\">Rumput merupakan pakan utama ternak ruminansia yang tinggi kandungan energi dan serat kasar. Beberapa jenis rumput yang dapat diberikan untuk ternak ruminansia antara lain rumput gajah (Pennisetum purpureum), rumput raja (Pennisetum purpuphoides), rumput setaria (Setaria sphacelata), rumput bede atau signal (Brachiaria decumbens), rumput benggala (Panicum maximum), rumput odot atau gajah mini (Pennisetum purpureum cv. mott), rumput lapang atau alam (Native grass).</p><p style=\"border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-variant-alternates: inherit; font-variant-position: inherit; font-stretch: inherit; line-height: 24px; font-family: Lato, sans-serif; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; margin-right: 0px; margin-bottom: 15px; margin-left: 0px; outline: 0px; padding: 0px; vertical-align: baseline; color: rgb(102, 102, 102);\">b. Leguminosa</p><p style=\"border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-variant-alternates: inherit; font-variant-position: inherit; font-stretch: inherit; line-height: 24px; font-family: Lato, sans-serif; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; margin-right: 0px; margin-bottom: 15px; margin-left: 0px; outline: 0px; padding: 0px; vertical-align: baseline; color: rgb(102, 102, 102);\">Leguminosa merupakan hijauan yang memiliki kandungan protein yang tinggi dibandingkan dengan rumput, sehingga leguminosa berpotensi untuk dijadikan sumber protein yang tinggi untuk pakan ternak ruminansia.</p><p style=\"border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-variant-alternates: inherit; font-variant-position: inherit; font-stretch: inherit; line-height: 24px; font-family: Lato, sans-serif; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; margin-right: 0px; margin-bottom: 15px; margin-left: 0px; outline: 0px; padding: 0px; vertical-align: baseline; color: rgb(102, 102, 102);\">Beberapa jenis leguminosa yang dapat diberikan untuk ternak ruminansia antara lain lamtoro (Leucaena leucocephala L), Indigofera zollingeriana, gamal (Gliricidia sepium), kaliandra (Calliandra calothyrsus), turi (Sesbania grandiflora) dan lainnya.<br><br></p><p style=\"border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-variant-alternates: inherit; font-variant-position: inherit; font-stretch: inherit; line-height: 24px; font-family: Lato, sans-serif; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; margin-right: 0px; margin-bottom: 15px; margin-left: 0px; outline: 0px; padding: 0px; vertical-align: baseline; color: rgb(102, 102, 102);\">c. Hasil samping limbah pertanian</p><p style=\"border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-variant-alternates: inherit; font-variant-position: inherit; font-stretch: inherit; line-height: 24px; font-family: Lato, sans-serif; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; margin-right: 0px; margin-bottom: 15px; margin-left: 0px; outline: 0px; padding: 0px; vertical-align: baseline; color: rgb(102, 102, 102);\">Limbah pertanian adalah hasil samping tanaman pertanian yang tersisa setelah panen atau setelah diambil hasil utamanya. Limbah pertanian pada umumnya memiliki kualitas yang rendah sehingga penambahan konsentrat dalam pakan merupakan salah satu cara untuk menanggulanginya.</p><p style=\"border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-variant-alternates: inherit; font-variant-position: inherit; font-stretch: inherit; line-height: 24px; font-family: Lato, sans-serif; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; margin-right: 0px; margin-bottom: 15px; margin-left: 0px; outline: 0px; padding: 0px; vertical-align: baseline; color: rgb(102, 102, 102);\">Selain itu, bisa dilakukan pengolahan pakan seperti fermentasi, amoniasi dan lain sebagainya. Beberapa limbah pertanian yang diberikan untuk ternak ruminansia antara lain jerami padi, daun singkong, daun ubi jalar, kulit kopi, kulit kakao, dan lainnya.<br><br></p><p style=\"border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-variant-alternates: inherit; font-variant-position: inherit; font-stretch: inherit; line-height: 24px; font-family: Lato, sans-serif; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; margin-right: 0px; margin-bottom: 15px; margin-left: 0px; outline: 0px; padding: 0px; vertical-align: baseline; color: rgb(102, 102, 102);\">2. Konsentrat</p><p style=\"border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-variant-alternates: inherit; font-variant-position: inherit; font-stretch: inherit; line-height: 24px; font-family: Lato, sans-serif; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; margin-right: 0px; margin-bottom: 15px; margin-left: 0px; outline: 0px; padding: 0px; vertical-align: baseline; color: rgb(102, 102, 102);\">Konsentrat merupakan pakan tambahan yang memiliki kandungan protein atau energi tinggi serta kandungan serat kasar yang rendah. Konsentrat dibedakan menjadi dua kelompok yaitu konsentrat sumber protein dan konsentrat sumber energi.</p><p style=\"border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-variant-alternates: inherit; font-variant-position: inherit; font-stretch: inherit; line-height: 24px; font-family: Lato, sans-serif; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; margin-right: 0px; margin-bottom: 15px; margin-left: 0px; outline: 0px; padding: 0px; vertical-align: baseline; color: rgb(102, 102, 102);\">Konsentrat sumber protein yaitu konsentrat yang kandungan proteinnya lebih dari 20%, sedangkan konsentrat sumber energi yaitu konsentrat yang kandungan TDN lebih dari 68%. Penambahan konsentrat pada pakan penting untuk melengkapi kebutuhan nutrisi dari hijauan. Konsentrat terutama dibutuhkan dalam kondisi fisiologis tertentu antara lain untuk penggemukan, bunting, laktasi, dll.</p><p style=\"border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-variant-alternates: inherit; font-variant-position: inherit; font-stretch: inherit; line-height: 24px; font-family: Lato, sans-serif; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; margin-right: 0px; margin-bottom: 15px; margin-left: 0px; outline: 0px; padding: 0px; vertical-align: baseline; color: rgb(102, 102, 102);\">a. Konsentrat sumber protein</p><p style=\"border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-variant-alternates: inherit; font-variant-position: inherit; font-stretch: inherit; line-height: 24px; font-family: Lato, sans-serif; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; margin-right: 0px; margin-bottom: 15px; margin-left: 0px; outline: 0px; padding: 0px; vertical-align: baseline; color: rgb(102, 102, 102);\">Ternak ruminansia dalam memenuhi kebutuhan protein atau asam amino, diperlukan bahan pakan sumber protein dalam penyusunan formulasi pakan. Beberapa bahan pakan yang diberikan sebagai konsentrat sumber protein diantaranya ampas tahu, bungkil kedelai, bungkil inti sawit, bungkil kelapa, tepung ikan, dll.<br><br></p><p style=\"border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-variant-alternates: inherit; font-variant-position: inherit; font-stretch: inherit; line-height: 24px; font-family: Lato, sans-serif; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; margin-right: 0px; margin-bottom: 15px; margin-left: 0px; outline: 0px; padding: 0px; vertical-align: baseline; color: rgb(102, 102, 102);\">b. Konsentrat sumber energi</p><p style=\"border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-variant-alternates: inherit; font-variant-position: inherit; font-stretch: inherit; line-height: 24px; font-family: Lato, sans-serif; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; margin-right: 0px; margin-bottom: 15px; margin-left: 0px; outline: 0px; padding: 0px; vertical-align: baseline; color: rgb(102, 102, 102);\">Pemenuhan energi untuk ternak ruminansia tidak hanya berasal dari hijauan saja. Hal ini berkaitan adanya fluktuasi kualitas dan kuantitas hijauan, sehingga diperlukan penambahan bahan pakan sumber energi dalam penyusunan pakan. Bahan pakan yang ditambahkan sebagai konsentrat sumber energi diantaranya dedak padi, onggok, pollard, jagung, gaplek, singkong, CPO (Crude Palm Oil), dan molases.</p><p style=\"border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-variant-alternates: inherit; font-variant-position: inherit; font-stretch: inherit; line-height: 24px; font-family: Lato, sans-serif; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; margin-right: 0px; margin-bottom: 15px; margin-left: 0px; outline: 0px; padding: 0px; vertical-align: baseline; color: rgb(102, 102, 102);\">3. Suplemen</p><p style=\"border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-variant-alternates: inherit; font-variant-position: inherit; font-stretch: inherit; line-height: 24px; font-family: Lato, sans-serif; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; margin-right: 0px; margin-bottom: 15px; margin-left: 0px; outline: 0px; padding: 0px; vertical-align: baseline; color: rgb(102, 102, 102);\">Suplemen merupakan sumber mikro nutrien (mineral, vitamin, dan asam amino). Suplemen diberikan dalam jumlah yang sedikit, untuk melengkapi kebutuhan nutrisi mikro ternak. Suplemen biasanya diberikan dalam bentuk premix. Contoh suplemen yang dapat diberikan ternak ruminansia yaitu&nbsp;<strong style=\"border: 0px; font-variant: inherit; font-stretch: inherit; line-height: inherit; font-family: inherit; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; font-style: inherit; font-weight: bold; margin: 0px; outline: 0px; padding: 0px; vertical-align: baseline;\"><a href=\"https://www.medionfarma.co.id/product/mineral-feed-sup-sapi/\" style=\"border: 0px; font-variant: inherit; font-stretch: inherit; line-height: inherit; font-family: inherit; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; font-style: inherit; font-weight: inherit; margin: 0px; outline: 0px; padding: 0px; vertical-align: baseline; color: rgb(221, 51, 51); transition: 0.31s;\">Mineral Feed Suplement S</a></strong>&nbsp;yang lengkap mengandung mineral makro dan mikro untuk ternak ruminansia.</p><p style=\"border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-variant-alternates: inherit; font-variant-position: inherit; font-stretch: inherit; line-height: 24px; font-family: Lato, sans-serif; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; margin-right: 0px; margin-bottom: 15px; margin-left: 0px; outline: 0px; padding: 0px; vertical-align: baseline; color: rgb(102, 102, 102);\">4. Aditif</p><p style=\"border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-variant-alternates: inherit; font-variant-position: inherit; font-stretch: inherit; line-height: 24px; font-family: Lato, sans-serif; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; margin-right: 0px; margin-bottom: 15px; margin-left: 0px; outline: 0px; padding: 0px; vertical-align: baseline; color: rgb(102, 102, 102);\">Aditif merupakan tambahan pakan bukan nutrisi, namun bisa meningkatkan kualitas pakan secara tidak langsung, yang diberikan dalam jumlah sedikit untuk tujuan tertentu. Pemberian aditif pada ternak ruminansia bertujuan untuk meningkatkan kecernaan pakan, produktivitas dan kesehatan ternak. Aditif yang biasa diberikan untuk ternak ruminansia diantaranya enzim, probiotik, prebiotik, sinbiotik dan herbal.</p><p style=\"border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-variant-alternates: inherit; font-variant-position: inherit; font-stretch: inherit; line-height: 24px; font-family: Lato, sans-serif; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; margin-right: 0px; margin-bottom: 15px; margin-left: 0px; outline: 0px; padding: 0px; vertical-align: baseline; color: rgb(102, 102, 102);\"><strong style=\"border: 0px; font-variant: inherit; font-stretch: inherit; line-height: inherit; font-family: inherit; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; font-style: inherit; font-weight: bold; margin: 0px; outline: 0px; padding: 0px; vertical-align: baseline;\">Tatalaksana Pemberian Pakan Ruminansia</strong></p><p style=\"border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-variant-alternates: inherit; font-variant-position: inherit; font-stretch: inherit; line-height: 24px; font-family: Lato, sans-serif; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; margin-right: 0px; margin-bottom: 15px; margin-left: 0px; outline: 0px; padding: 0px; vertical-align: baseline; color: rgb(102, 102, 102);\">Ternak ruminansia secara fisiologis membutuhkan pakan sumber serat yang tinggi seperti hijauan. Hal ini berhubungan dengan keistimewaan ternak ruminansia yang memiliki sistem pencernaan empat lambung (rumen, retikulum, omasum dan abomasum), serta aktivitas mikroba dalam mencerna pakan. Pemberian pakan yang berkualitas mampu menjaga perkembangan dan keseimbangan mikroba dalam pencernaan. Selain itu, sebaiknya memperhatikan hal-hal sebagai berikut :</p><p style=\"border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-variant-alternates: inherit; font-variant-position: inherit; font-stretch: inherit; line-height: 24px; font-family: Lato, sans-serif; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; margin-right: 0px; margin-bottom: 15px; margin-left: 0px; outline: 0px; padding: 0px; vertical-align: baseline; color: rgb(102, 102, 102);\"><strong style=\"border: 0px; font-variant: inherit; font-stretch: inherit; line-height: inherit; font-family: inherit; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; font-style: inherit; font-weight: bold; margin: 0px; outline: 0px; padding: 0px; vertical-align: baseline;\">1. Imbangan hijauan dan konsentrat</strong></p><p style=\"border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-variant-alternates: inherit; font-variant-position: inherit; font-stretch: inherit; line-height: 24px; font-family: Lato, sans-serif; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; margin-right: 0px; margin-bottom: 15px; margin-left: 0px; outline: 0px; padding: 0px; vertical-align: baseline; color: rgb(102, 102, 102);\">Pemberian imbangan hijauan dan konsentrat berdasarkan tujuan pemeliharaan, yaitu untuk digemukkan (potong) atau penghasil susu (perah). Contoh pada sapi penggemukan pemberian hijauan lebih sedikit (30-40%) dibandingkan konsentrat (60-80%). Konsentrat yang tinggi bertujuan untuk menghasilkan average daily gain (ADG) yang tinggi juga. Selain itu, penambahan premix seperti&nbsp;<strong style=\"border: 0px; font-variant: inherit; font-stretch: inherit; line-height: inherit; font-family: inherit; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; font-style: inherit; font-weight: bold; margin: 0px; outline: 0px; padding: 0px; vertical-align: baseline;\">Mix Plus Cattle Pro</strong>&nbsp;dalam komponen konsentrat menjadi strategi penting dalam mencapai ADG yang lebih optimal.<br><br></p><p style=\"border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-variant-alternates: inherit; font-variant-position: inherit; font-stretch: inherit; line-height: 24px; font-family: Lato, sans-serif; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; margin-right: 0px; margin-bottom: 15px; margin-left: 0px; outline: 0px; padding: 0px; vertical-align: baseline; color: rgb(102, 102, 102);\">Sedangkan pada sapi perah pemberian hijauan lebih banyak (50-60%) dibandingkan konsentrat (50-40%). Hijauan yang tinggi diperlukan untuk menghasilkan produksi dan kualitas susu yang optimal. Imbangan tersebut disesuaikan juga berdasarkan kualitas bahan pakan dan target produksi.</p><p style=\"border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-variant-alternates: inherit; font-variant-position: inherit; font-stretch: inherit; line-height: 24px; font-family: Lato, sans-serif; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; margin-right: 0px; margin-bottom: 15px; margin-left: 0px; outline: 0px; padding: 0px; vertical-align: baseline; color: rgb(102, 102, 102);\"><strong style=\"border: 0px; font-variant: inherit; font-stretch: inherit; line-height: inherit; font-family: inherit; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; font-style: inherit; font-weight: bold; margin: 0px; outline: 0px; padding: 0px; vertical-align: baseline;\">2. Frekuensi pemberian pakan</strong></p><p style=\"border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-variant-alternates: inherit; font-variant-position: inherit; font-stretch: inherit; line-height: 24px; font-family: Lato, sans-serif; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; margin-right: 0px; margin-bottom: 15px; margin-left: 0px; outline: 0px; padding: 0px; vertical-align: baseline; color: rgb(102, 102, 102);\">Frekuensi pemberian pakan dapat dilakukan sesuai manajemen yang diterapkan mulai dari 2-6 kali perhari. Frekuensi pemberian pakan dapat berbeda-beda tergantung penyediaan pakan, seperti hijauan konsentrat secara terpisah atau dalam bentuk total mixed ration (TMR). Tabel 1. contoh frekuensi dan waktu pemberian pakan pada sapi potong penggemukan.<br><br></p><p style=\"border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-variant-alternates: inherit; font-variant-position: inherit; font-stretch: inherit; line-height: 24px; font-family: Lato, sans-serif; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; margin-right: 0px; margin-bottom: 15px; margin-left: 0px; outline: 0px; padding: 0px; vertical-align: baseline; color: rgb(102, 102, 102);\"><strong style=\"border: 0px; font-variant: inherit; font-stretch: inherit; line-height: inherit; font-family: inherit; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; font-style: inherit; font-weight: bold; margin: 0px; outline: 0px; padding: 0px; vertical-align: baseline;\">3. Jumlah pemberian pakan</strong></p><p style=\"border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-variant-alternates: inherit; font-variant-position: inherit; font-stretch: inherit; line-height: 24px; font-family: Lato, sans-serif; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; margin-right: 0px; margin-bottom: 15px; margin-left: 0px; outline: 0px; padding: 0px; vertical-align: baseline; color: rgb(102, 102, 102);\">Pada umumnya jumlah pemberian pakan ruminansia berdasarkan % bahan kering (BK) bobot badannya. Pada umumnya bisa mencapai 2-3% BK bobot badannya. Misal diketahui sapi penggemukan dengan bobot 350 kg, kebutuhan bahan keringnya 3% bobot badan, sehingga perhitungan kebutuhan pakan adalah (3 ÷ 100) x 350 = 10,5 kg BK.</p><p style=\"border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-variant-alternates: inherit; font-variant-position: inherit; font-stretch: inherit; line-height: 24px; font-family: Lato, sans-serif; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; margin-right: 0px; margin-bottom: 15px; margin-left: 0px; outline: 0px; padding: 0px; vertical-align: baseline; color: rgb(102, 102, 102);\">Proporsi konsentrat : hijauan dalam ransum (70 : 30). Sehingga 10,5 kg x 30% = 3,15 kg, Kandungan BK rumput gajah 22,2%. Sedangkan jumlah pemberiannya harus dikonversi dahulu (% bahan kering menjadi as fed). Jadi perhitungan untuk pemberiannya (100 ÷ 22,2) x 3,15 = 14 kg rumput segar. Jadi kebutuhan pemberian rumput perhari per ekornya sebanyak 14 kg.</p><p style=\"border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-variant-alternates: inherit; font-variant-position: inherit; font-stretch: inherit; line-height: 24px; font-family: Lato, sans-serif; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; margin-right: 0px; margin-bottom: 15px; margin-left: 0px; outline: 0px; padding: 0px; vertical-align: baseline; color: rgb(102, 102, 102);\">Selain itu, perhatikan juga cara pemberian pakan mulai dari hijauan sebaiknya sudah di-chopper (3-5 cm), hijauan dilayukan, pemberian konsentrat jangan sekaligus banyak karena bisa menyebabkan terjadinya asidosis, serta sediakan air minum secara ad libitum.</p><p style=\"border: 0px; font-variant-numeric: inherit; font-variant-east-asian: inherit; font-variant-alternates: inherit; font-variant-position: inherit; font-stretch: inherit; line-height: 24px; font-family: Lato, sans-serif; font-optical-sizing: inherit; font-size-adjust: inherit; font-kerning: inherit; font-feature-settings: inherit; font-variation-settings: inherit; margin-right: 0px; margin-bottom: 15px; margin-left: 0px; outline: 0px; padding: 0px; vertical-align: baseline; color: rgb(102, 102, 102);\">Nutrisi yang lengkap (hijauan, konsentrat, suplemen dan aditif), seimbang dan mendukung aktivitas mikroba dalam rumen serta diiringi tatalaksana pemberian pakan yang baik, sebagai kunci dalam mengoptimalkan produktivitas ternak. Semoga bermanfaat.</p>', '<p>Pakan berkualitas tinggi dengan kandungan protein, karbohidrat, vitamin, dan mineral yang seimbang dapat meningkatkan produktivitas ternak secara signifikan.</p>', 'images/blog/sapiku.jpg', 1, 'active', '2024-11-22 03:55:56', '2024-12-26 12:04:01');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(191) NOT NULL,
  `slug` varchar(191) NOT NULL,
  `summary` text NOT NULL,
  `description` longtext DEFAULT NULL,
  `stock` int(11) NOT NULL DEFAULT 1,
  `condition` enum('default','new','best seller') NOT NULL DEFAULT 'default',
  `status` enum('active','inactive') NOT NULL DEFAULT 'inactive',
  `price` double(8,2) NOT NULL,
  `weight` double(8,2) NOT NULL,
  `discount` double(8,2) DEFAULT NULL,
  `model_path` varchar(191) DEFAULT NULL,
  `ukuran` varchar(191) DEFAULT NULL,
  `komposisi` varchar(191) DEFAULT NULL,
  `nutrisi` varchar(500) DEFAULT NULL,
  `animasi_path` varchar(191) DEFAULT NULL,
  `audio_path` varchar(225) DEFAULT NULL,
  `cat_id` bigint(20) UNSIGNED DEFAULT NULL,
  `child_cat_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `title`, `slug`, `summary`, `description`, `stock`, `condition`, `status`, `price`, `weight`, `discount`, `model_path`, `ukuran`, `komposisi`, `nutrisi`, `animasi_path`, `audio_path`, `cat_id`, `child_cat_id`, `created_at`, `updated_at`) VALUES
(29, 'Optima Feed Super', 'optima-feed-super', '<p>Pakan Konsentrat Kambing Domba</p>', '<p data-pm-slice=\"0 0 []\">Pakan Komplit Optima Feed mengandung komposisi lengkap yang disesuaikan dengan kebutuhan nutrisi ternak.\r\n</p><p>Komposisi bahan konsentrat Super:\r\n</p><p>Pollard, tumpi, bekatul, kulit kopi, BGF, mineral, bahan herbal dll.\r\n</p><p>Cara penggunaan\r\n</p><p>• Pemberian pakan standar 3-5% bobot badan kambing/domba</p><p>1,2 Kg\r\nPemberian pakan 2-3 x sehari\r\n\r\n• Simpan ditempat yang kering\r\n\r\n•</p><p>Dapat ditambahkan bahan pakan dan hijauan lain</p><p>📦Informasi Pengiriman:</p><p><span style=\"font-size: 1rem;\">•&nbsp;</span><span style=\"font-size: 1rem;\">Pengiriman ke wilayah Karisedenan Madiun: Gratis</span></p><p><span style=\"font-size: 1rem;\">•&nbsp;</span><span style=\"font-size: 1rem;\">Pengiriman ke luar wilayah Karisedenan Madiun: Biaya pengiriman belum diketahui – akan dihitung dan dikonfirmasi oleh admin setelah pesanan masuk.</span></p><p><span style=\"font-size: 1rem;\">•&nbsp;</span><span style=\"font-size: 1rem;\">Estimasi ongkir luar Karisidenan Madiun: tergantung jumlah pesanan dan jarak lokasi pengiriman. Mohon tunggu konfirmasi dari admin setelah checkout</span></p>', 10, 'best seller', 'active', 145000.00, 40000.00, NULL, 'model/PakanSuper-v1 (1).glb', 'Panjang:65cm, Lebar:25cm, Tinggi:105cm', 'Pollard, Bekatul, tumpi, kulit kopi, BGF, Mineral, Bahan Herbal', 'Protein Kasar (PK): min. 12–14%,\r\nLemak Kasar (LK): maks. 7%,\r\nSerat Kasar (SK): min. 17%,\r\nKadar Air: maks. 10%,\r\nKadar Abu: maks. 8%,\r\nKarbohidrat (CHO): min. 17%,\r\nKalsium (Ca): min. 0.3–0.8%,\r\nAflatoksin: maks. 200 µg/kg,\r\nTotal Digestible Nutrients (TDN): min. 60%', 'model/ASuper-v1.glb', 'model/Super...mp3', 1, 4, '2024-10-18 07:17:09', '2025-09-04 13:33:04'),
(30, 'Optima Feed Premium', 'optima-feed-premium', '<p>Pakan Konsentrat Kambing Domba</p>', '<p data-pm-slice=\"0 0 []\">Pakan Komplit Optima Feed mengandung komposisi lengkap yang disesuaikan dengan kebutuhan nutrisi ternak.\r\n</p><p>Komposisi bahan konsentrat Super:\r\n</p><p>Pollard, tumpi, bekatul, kulit kopi, BGF, mineral, bahan herbal dll.\r\n</p><p>Cara penggunaan\r\n</p><p>• Pemberian pakan standar 3-5% bobot badan kambing/domba</p><p>1,2 Kg\r\nPemberian pakan 2-3 x sehari\r\n\r\n• Simpan ditempat yang kering\r\n\r\n•</p><p>Dapat ditambahkan bahan pakan dan hijauan lain</p><p><span style=\"text-align: justify; text-indent: 36pt; font-size: 1rem; font-family: &quot;Segoe UI Emoji&quot;, sans-serif;\">📦</span><span style=\"text-align: justify; text-indent: 36pt; font-size: 1rem;\">Informasi Pengiriman:</span><span style=\"font-size: 1rem; text-indent: 36pt; text-align: justify;\">&nbsp;</span></p><p>•&nbsp; Pengiriman ke wilayah Karisedenan Madiun Gratis.</p><p>• Pengiriman ke luar wilayah Karisedenan Madiun biaya pengiriman belum diketahui dan akan dihitung dan dikonfirmasi oleh admin setelah pesanan masuk.</p><p>• Estimasi ongkir luar Karisidenan Madiun tergantung jumlah pesanan dan jarak lokasi pengiriman. Mohon tunggu konfirmasi dari admin setelah checkout</p>', 9, 'best seller', 'active', 160000.00, 40000.00, NULL, 'model/PakanPremium3-v1.glb', 'Panjang:65cm, Lebar:25cm, Tinggi:105cm', 'Pollard, Bekatul, Tumpi, Bungkil Sawit, Bungkil Kopra, CGF, BGF, Mineral, Bahan Herbal', 'Protein Kasar: Min 14-16\r\nLemak Kasar: Max 7\r\nSerat Kasar: Min 17\r\nKadar Air: Max 12%\r\nKadar Abu: Max 8%\r\nKarbo: Min 15\r\nKalsium: Min 0.3 - 0.8\r\nAlfatoksin: Max 200 µg/kg\r\nTDN: Min 60', 'model/1751112703_animasi_APremium-v1 (2).glb', 'model/1751112703_audio_Premium.mp3', 1, 4, '2024-10-18 07:17:09', '2025-07-31 00:06:13'),
(31, 'Optima Feed Plus', 'optima-feed-plus', '<p>Pakan Konsentrat Sapi</p>', '<p>Pakan Komplit Optima Feed mengandung komposisi lengkap yang disesuaikan dengan kebutuhan nutrisi ternak.</p><p>Komposisi bahan konsentrat Super:</p><p>Pollard, tumpi, bekatul, kulit kopi, BGF, mineral, bahan herbal dll.</p><p>Cara penggunaan</p><p>• Pemberian pakan standar 3-5% bobot badan kambing/domba1,2 Kg</p><p><span style=\"font-size: 1rem;\">Pemberian pakan 2-3 x sehari</span></p><p>• Simpan ditempat yang kering</p><p>•Dapat ditambahkan bahan pakan dan hijauan lain</p><p><span style=\"text-align: justify; text-indent: 36pt; font-size: 1rem; font-family: &quot;Segoe UI Emoji&quot;, sans-serif;\">📦</span><span style=\"text-align: justify; text-indent: 36pt; font-size: 1rem;\">Informasi Pengiriman:</span><span style=\"font-size: 1rem; text-indent: 36pt; text-align: justify;\">&nbsp;</span></p><p>•&nbsp; Pengiriman ke wilayah Karisedenan Madiun Gratis.</p><p>• Pengiriman ke luar wilayah Karisedenan Madiun biaya pengiriman belum diketahui dan akan dihitung dan dikonfirmasi oleh admin setelah pesanan masuk.</p><p>• Estimasi ongkir luar Karisidenan Madiun tergantung jumlah pesanan dan jarak lokasi pengiriman. Mohon tunggu konfirmasi dari admin setelah checkout</p>', 20, 'new', 'active', 150000.00, 40000.00, NULL, 'model/PakanPlus-v1.glb', 'Panjang:65cm, Lebar:25cm, Tinggi:105cm', 'Polard, Tumpi, Bekatul, Kulit Kopi. BGF, Mineral, Bahan Herbal', 'Protein Kasar: Min 14%\r\nLemak Kasar: Max 7%\r\nSerat Kasar: Min 17%\r\nKadar Air: Max 10%\r\nKadar Abu: Max 8%\r\nKalsium: Min 0.3 - 0.8\r\nAlfatoksin: Max 200 µg/kg\r\nTDN: Min 60%', 'model/1751112223_animasi_APlus-v1.glb', 'model/1751112223_audio_Pluss.mp3', 1, 6, '2024-11-13 06:45:33', '2025-07-31 00:10:55'),
(32, 'Kulit Kopi', 'pakan-domba', '<p>Bahan pakan tenak kulit kopi kemasan 1 kg</p>', '<p data-pm-slice=\"0 0 []\" style=\"box-sizing: inherit; padding: 0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; color: rgb(117, 117, 117); line-height: 24px; font-family: &quot;M PLUS Rounded 1c&quot;, sans-serif; font-size: 14px;\">Harga yang tertera untuk 1 kg<br>Dibuat dari kulit kopi yang dikeringkan dengan teknik yang menjaga kandungan nutrisinya.<span style=\"color: rgb(85, 85, 85);\">&nbsp;Dengan proses pengeringan yang optimal, kulit kopi dapat disimpan lebih lama dibanding kulit kopi segar.&nbsp;</span><span style=\"color: rgb(85, 85, 85);\">Cocok untuk berbagai jenis ternak, seperti sapi, kambing, domba, kelinci, atau unggas.&nbsp;</span><span style=\"color: rgb(85, 85, 85);\">Bebas bahan pengawet dan 100% alami.</span></p><p style=\"box-sizing: inherit; padding: 0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; color: rgb(117, 117, 117); line-height: 24px; font-family: &quot;M PLUS Rounded 1c&quot;, sans-serif; font-size: 14px;\">Cara Penggunaan:</p><p style=\"box-sizing: inherit; padding: 0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; color: rgb(117, 117, 117); line-height: 24px; font-family: &quot;M PLUS Rounded 1c&quot;, sans-serif; font-size: 14px;\"><span style=\"font-size: 1rem; color: rgb(85, 85, 85);\">Cukup campurkan Kangkung Kering ini ke dalam pakan utama ternak atau rendam terlebih dahulu dalam air untuk mengembalikan teksturnya yang lembut.</span></p><p style=\"box-sizing: inherit; padding: 0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; color: rgb(117, 117, 117); line-height: 24px; font-family: &quot;M PLUS Rounded 1c&quot;, sans-serif; font-size: 14px;\"></p><p style=\"box-sizing: inherit; padding: 0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; color: rgb(117, 117, 117); line-height: 24px; font-family: &quot;M PLUS Rounded 1c&quot;, sans-serif; font-size: 14px;\">Penyimpanan:</p><p style=\"box-sizing: inherit; padding: 0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; color: rgb(117, 117, 117); line-height: 24px; font-family: &quot;M PLUS Rounded 1c&quot;, sans-serif; font-size: 14px;\">Simpan di tempat yang sejuk dan kering untuk menjaga kualitas</p><p><span style=\"text-align: justify; text-indent: 36pt; font-size: 1rem; font-family: &quot;Segoe UI Emoji&quot;, sans-serif;\">📦</span><span style=\"text-align: justify; text-indent: 36pt; font-size: 1rem;\">Informasi Pengiriman:</span><span style=\"font-size: 1rem; text-indent: 36pt; text-align: justify;\">&nbsp;</span></p><p>•&nbsp; Pengiriman ke wilayah Karisedenan Madiun Gratis.</p><p>• Pengiriman ke luar wilayah Karisedenan Madiun biaya pengiriman belum diketahui dan akan dihitung dan dikonfirmasi oleh admin setelah pesanan masuk.</p><p>• Estimasi ongkir luar Karisidenan Madiun tergantung jumlah pesanan dan jarak lokasi pengiriman. Mohon tunggu konfirmasi dari admin setelah checkout</p>', 11, 'new', 'active', 2300.00, 1000.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2, 11, '2024-11-15 00:46:06', '2025-07-31 00:10:35'),
(34, 'Kangkung kering Premium', 'kangkung-kering', '<p><span style=\"color: rgb(33, 33, 33); font-family: &quot;Open Sauce One&quot;, sans-serif; font-size: 14px;\">Kangkung Kering 500 gram</span></p>', '<p data-pm-slice=\"0 0 []\">Dibuat dari daun kangkung segar yang dipanen langsung dari ladang, kemudian dikeringkan dengan teknik yang menjaga kandungan nutrisinya\r\n</p><p>\r\n</p><p>Keunggulan Kangkung Kering:</p><ul><li><span style=\"font-size: 1rem;\">Nutrisi Tinggi: Kaya akan serat, vitamin, dan mineral yang baik untuk kesehatan ternak.</span></li><li>Tahan Lama: Dengan proses pengeringan yang optimal, kangkung kering dapat disimpan lebih lama dibanding kangkung segar.</li><li>Efisien: Mudah disajikan tanpa perlu pengolahan tambahan. Cocok untuk berbagai jenis ternak, seperti sapi, kambing, domba, kelinci, atau unggas.</li><li>Berkualitas: Bebas bahan pengawet dan 100% alami.</li></ul><p>Cara Penggunaan:</p><ul><li><span style=\"font-size: 1rem;\">Cukup campurkan Kangkung Kering ini ke dalam pakan utama ternak atau rendam terlebih dahulu dalam air untuk mengembalikan teksturnya yang lembut.</span></li></ul><p>\r\n</p><p>&nbsp;Penyimpanan:</p><p>Simpan di tempat yang sejuk dan kering untuk menjaga kualitas.</p><p><span style=\"text-align: justify; text-indent: 36pt; font-size: 1rem; font-family: &quot;Segoe UI Emoji&quot;, sans-serif;\">📦</span><span style=\"text-align: justify; text-indent: 36pt; font-size: 1rem;\">Informasi Pengiriman:</span><span style=\"font-size: 1rem; text-indent: 36pt; text-align: justify;\">&nbsp;</span></p><p>•&nbsp; Pengiriman ke wilayah Karisedenan Madiun Gratis.</p><p>• Pengiriman ke luar wilayah Karisedenan Madiun biaya pengiriman belum diketahui dan akan dihitung dan dikonfirmasi oleh admin setelah pesanan masuk.</p><p>• Estimasi ongkir luar Karisidenan Madiun tergantung jumlah pesanan dan jarak lokasi pengiriman. Mohon tunggu konfirmasi dari admin setelah checkout</p>', 2, 'default', 'active', 5500.00, 500.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2, 14, '2024-11-22 05:39:18', '2025-07-31 00:10:16'),
(41, 'Bungkil Sawit', 'bungkil-sawit', '<p>Bahan Pakan Bungkil Sawit kemasan 1kg</p>', '<p>Bungkil sawit memiliki kandungan&nbsp;</p><p><span style=\"color: rgb(33, 33, 33); font-family: &quot;Open Sauce One&quot;, sans-serif; font-size: 14px;\">- 16-17% protein</span></p><p><span style=\"color: rgb(33, 33, 33); font-family: &quot;Open Sauce One&quot;, sans-serif; font-size: 14px;\">- Serat kasar 12-18%</span></p><p><span style=\"color: rgb(33, 33, 33); font-family: &quot;Open Sauce One&quot;, sans-serif; font-size: 14px;\">- lemak 10,5%.</span></p><p><span style=\"color: rgb(33, 33, 33); font-family: &quot;Open Sauce One&quot;, sans-serif; font-size: 14px;\">Oleh karena itu, bungkil sawit sangat baik dimanfaatkan untuk pakan ternak.<br>Cocok untuk segala jenis ternak seperti sapi, domba, kambing, dan ayam</span></p><p><span style=\"text-align: justify; text-indent: 36pt; font-size: 1rem; font-family: &quot;Segoe UI Emoji&quot;, sans-serif;\">📦</span><span style=\"text-align: justify; text-indent: 36pt; font-size: 1rem;\">Informasi Pengiriman:</span><span style=\"font-size: 1rem; text-indent: 36pt; text-align: justify;\">&nbsp;</span></p><p>•&nbsp; Pengiriman ke wilayah Karisedenan Madiun Gratis.</p><p>• Pengiriman ke luar wilayah Karisedenan Madiun biaya pengiriman belum diketahui dan akan dihitung dan dikonfirmasi oleh admin setelah pesanan masuk.</p><p>• Estimasi ongkir luar Karisidenan Madiun tergantung jumlah pesanan dan jarak lokasi pengiriman. Mohon tunggu konfirmasi dari admin setelah checkout</p>', 20, 'default', 'active', 3300.00, 1000.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2, 10, '2024-12-26 11:17:47', '2025-07-31 00:09:58'),
(42, 'Optima Feed Standar', 'optima-feed-standar-c', '<p>Digunakan sebagai campuran baha pakan lain</p>', '<p>Pakan Komplit Optima Feed mengandung komposisi lengkap yang disesuaikan dengan kebutuhan nutrisi ternak.</p><p>Komposisi bahan konsentrat Standar:</p><p>Pollard, tumpi, bekatul, kulit kopi, ampas jagung fiber corn, CFA, BGF, mineral, bahan herbal dll.</p><p>Cara penggunaan</p><p>• Pemberian pakan standar 3-5% bobot badan kambing/domba1,2 Kg</p><p><span style=\"font-size: 1rem;\">Pemberian pakan 2-3 x sehari</span></p><p>• Simpan ditempat yang kering</p><p>•Dapat ditambahkan bahan pakan dan hijauan lain</p><p><span style=\"text-align: justify; text-indent: 36pt; font-size: 1rem; font-family: &quot;Segoe UI Emoji&quot;, sans-serif;\">📦</span><span style=\"text-align: justify; text-indent: 36pt; font-size: 1rem;\">Informasi Pengiriman:</span><span style=\"font-size: 1rem; text-indent: 36pt; text-align: justify;\">&nbsp;</span></p><p>•&nbsp; Pengiriman ke wilayah Karisedenan Madiun Gratis.</p><p>• Pengiriman ke luar wilayah Karisedenan Madiun biaya pengiriman belum diketahui dan akan dihitung dan dikonfirmasi oleh admin setelah pesanan masuk.</p><p>• Estimasi ongkir luar Karisidenan Madiun tergantung jumlah pesanan dan jarak lokasi pengiriman. Mohon tunggu konfirmasi dari admin setelah checkout</p>', 20, 'new', 'active', 135000.00, 40000.00, NULL, 'model/PakanStandar3-v1.glb', 'Panjang:65cm, Lebar:25cm, Tinggi:105cm', 'CFA, Fiber Corn, Ampas jagung, tumpi, kulit kopi, mineral, bahan herbal', 'Protein Kasar (PK): minimum 10–12%\r\nLemak Kasar (LK): maksimum 7%\r\nSerat Kasar (SK): minimum 17%\r\nKadar Air: maksimum 10%\r\nKadar Abu: maksimum 8%\r\nKarbohidrat (CHO): minimum 17%\r\nKalsium (Ca): minimum 0,3–0,8%\r\nAflatoksin: maksimum 200 µg/kg\r\nTotal Digestible Nutrients (TDN): minimum 60%', 'model/1751111700_animasi_AStandar-v2.glb', 'model/1751111701_audio_Standar.mp3', 1, 5, '2024-12-26 11:22:18', '2025-07-31 00:09:20'),
(43, 'Pakan Domba', 'pakan-domba-2506262825-814', '<p>Pakan domba kuring</p>', '<p>Pakan sehat bergisi enak sekali</p>', 3, 'new', 'active', 60000.00, 3000.00, NULL, 'model/1750948105_model_PakanStandar1.glb', 'Panjang 50', 'pilar rezweky', 'air 50\r\n550', 'model/1750948105_animasi_Apsuper-v1.glb', 'model/1750948106_audio_ElevenLabs_Text_to_Speech_audio.mp3', 2, 15, '2025-06-26 14:28:26', '2025-07-31 00:08:58'),
(44, 'Tumpi', 'tumpi', '<p>Bahan Pakan Tumpi kemasan 1 kg</p>', '<p style=\"box-sizing: inherit; padding: 0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; color: rgb(117, 117, 117); line-height: 24px; font-family: &quot;M PLUS Rounded 1c&quot;, sans-serif; font-size: 14px;\">Tumpi memilki kandungan</p><ul><li style=\"box-sizing: inherit; padding: 0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; color: rgb(117, 117, 117); line-height: 24px; font-family: &quot;M PLUS Rounded 1c&quot;, sans-serif; font-size: 14px;\">Protein kasar (PK): 8-9%</li><li style=\"box-sizing: inherit; padding: 0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; color: rgb(117, 117, 117); line-height: 24px; font-family: &quot;M PLUS Rounded 1c&quot;, sans-serif; font-size: 14px;\">Serat Kasar (SK): 21-25%</li><li style=\"box-sizing: inherit; padding: 0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; color: rgb(117, 117, 117); line-height: 24px; font-family: &quot;M PLUS Rounded 1c&quot;, sans-serif; font-size: 14px;\">Lemak kasar : 0.5%</li></ul><p style=\"box-sizing: inherit; padding: 0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; color: rgb(117, 117, 117); line-height: 24px; font-family: &quot;M PLUS Rounded 1c&quot;, sans-serif; font-size: 14px;\">Tumpi sangat baik untuk dimanfaatkan untuk pakan ternak, atau campuran pakan. </p><p style=\"box-sizing: inherit; padding: 0px; margin-right: 0px; margin-bottom: 0px; margin-left: 0px; color: rgb(117, 117, 117); line-height: 24px; font-family: &quot;M PLUS Rounded 1c&quot;, sans-serif; font-size: 14px;\">Serta cocok untuk segala jenis ternak terperti sapi, domba, kambing, dan ayam</p><p><span style=\"text-align: justify; text-indent: 36pt; font-size: 1rem; font-family: &quot;Segoe UI Emoji&quot;, sans-serif;\">📦</span><span style=\"text-align: justify; text-indent: 36pt; font-size: 1rem;\">Informasi Pengiriman:</span><span style=\"font-size: 1rem; text-indent: 36pt; text-align: justify;\">&nbsp;</span></p><p>•&nbsp; Pengiriman ke wilayah Karisedenan Madiun Gratis.</p><p>• Pengiriman ke luar wilayah Karisedenan Madiun biaya pengiriman belum diketahui dan akan dihitung dan dikonfirmasi oleh admin setelah pesanan masuk.</p><p>• Estimasi ongkir luar Karisidenan Madiun tergantung jumlah pesanan dan jarak lokasi pengiriman. Mohon tunggu konfirmasi dari admin setelah checkout</p>', 20, 'new', 'active', 4500.00, 1000.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2, 9, '2025-07-14 14:04:58', '2025-07-31 00:08:05'),
(45, 'Bungkil Jagung', 'bungkil-jagung', '<p>Bungkil jagung kemasan 1kg</p>', '<p>Bungkil jagung mengandung serat kasar dan protein nabati yang tinggi, cocok dijadikan bahan campuran pakan ternak, terutama untuk unggas, sapi, kambing, dan ikan.</p><p>Bungkil jagung mengandung</p><ul><li>Protein: ±20%</li><li>Serat kasar: ±10%</li><li>Lemak: ±4%</li></ul><p><span style=\"text-align: justify; text-indent: 36pt; font-size: 1rem; font-family: &quot;Segoe UI Emoji&quot;, sans-serif;\">📦</span><span style=\"text-align: justify; text-indent: 36pt; font-size: 1rem;\">Informasi Pengiriman:</span><span style=\"font-size: 1rem; text-indent: 36pt; text-align: justify;\">&nbsp;</span></p><p>•&nbsp; Pengiriman ke wilayah Karisedenan Madiun Gratis.</p><p>• Pengiriman ke luar wilayah Karisedenan Madiun biaya pengiriman belum diketahui dan akan dihitung dan dikonfirmasi oleh admin setelah pesanan masuk.</p><p>• Estimasi ongkir luar Karisidenan Madiun tergantung jumlah pesanan dan jarak lokasi pengiriman. Mohon tunggu konfirmasi dari admin setelah checkout</p>', 15, 'new', 'active', 5500.00, 1000.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2, 15, '2025-07-14 14:12:09', '2025-07-31 00:07:06');

-- --------------------------------------------------------

--
-- Table structure for table `product_imgs`
--

CREATE TABLE `product_imgs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `gambar` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product_imgs`
--

INSERT INTO `product_imgs` (`id`, `product_id`, `gambar`, `created_at`, `updated_at`) VALUES
(11, 29, 'images/Super.png', '2024-10-18 07:17:09', '2024-10-18 07:17:09'),
(12, 29, 'images/dsuper.jpeg', '2024-10-18 07:17:09', '2024-10-18 07:17:09'),
(15, 31, 'images/Plus.png', '2024-11-13 06:45:34', '2024-11-13 06:45:34'),
(18, 30, 'images/Premium.png', '2024-11-16 00:46:06', '2024-11-16 00:46:06'),
(20, 34, 'images/1732253958_kangkung.jpg', '2024-11-22 05:39:18', '2024-11-22 05:39:18'),
(26, 32, 'images/1735209084_kulit kopi.jpg', '2024-12-26 10:31:24', '2024-12-26 10:31:24'),
(27, 41, 'images/1735211867_bungkil saw.png', '2024-12-26 11:17:47', '2024-12-26 11:17:47'),
(28, 42, 'images/1735212138_Standar.png', '2024-12-26 11:22:18', '2024-12-26 11:22:18'),
(29, 43, 'images/1750948106_Wheat-Brand-Pollard.jpg', '2025-06-26 14:28:26', '2025-06-26 14:28:26'),
(30, 44, 'images/1752501898_tumpi.jpg', '2025-07-14 14:04:58', '2025-07-14 14:04:58'),
(31, 45, 'images/1752502329_483102258_3561375120832125_9090036177555345787_n.jpg', '2025-07-14 14:12:09', '2025-07-14 14:12:09');

-- --------------------------------------------------------

--
-- Table structure for table `refunds`
--

CREATE TABLE `refunds` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `cancellation_id` bigint(20) UNSIGNED NOT NULL,
  `total_refund` double(8,2) DEFAULT NULL,
  `bank_name` varchar(191) DEFAULT NULL,
  `bank_account` varchar(191) DEFAULT NULL,
  `bank_holder` varchar(191) DEFAULT NULL,
  `bukti_transfer` varchar(191) DEFAULT NULL,
  `date_transfer` timestamp NULL DEFAULT NULL,
  `status` enum('pending','approved','rejected','completed') NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `refunds`
--

INSERT INTO `refunds` (`id`, `order_id`, `cancellation_id`, `total_refund`, `bank_name`, `bank_account`, `bank_holder`, `bukti_transfer`, `date_transfer`, `status`, `created_at`, `updated_at`) VALUES
(1, 26, 8, NULL, 'BRI', '232939489299449293', 'Kalyana', NULL, NULL, 'approved', '2024-12-03 13:26:32', '2024-12-05 14:52:35'),
(2, 15, 1, NULL, 'BRI', '2984293749204728', 'Sintya', NULL, NULL, 'approved', NULL, '2024-12-06 13:30:01'),
(3, 20, 4, 63.00, 'BRI', '48848293048392', 'Janaj', 'images/1733994967_68eddcea02ceb29abde1b1c752fa29eb.jpg', '2024-12-11 09:15:00', 'completed', NULL, '2024-12-12 09:16:07'),
(4, 28, 5, 171.00, 'BNI', '3849220948439202', 'Huasna', 'images/1733403353_68eddcea02ceb29abde1b1c752fa29eb.jpg', '2024-12-05 02:55:00', 'completed', NULL, '2024-12-05 12:55:53'),
(6, 41, 13, NULL, 'BRI', '9875754568621', 'Januar Tri Setya', NULL, NULL, 'pending', '2025-09-04 13:37:49', '2025-09-04 13:37:49');

-- --------------------------------------------------------

--
-- Table structure for table `shippings`
--

CREATE TABLE `shippings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `type` varchar(191) NOT NULL,
  `price` decimal(8,2) DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `status_biaya` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `shippings`
--

INSERT INTO `shippings` (`id`, `type`, `price`, `status`, `status_biaya`, `created_at`, `updated_at`) VALUES
(1, 'Menunggu Konfirmasi Admin', NULL, 'active', 0, '2020-08-14 04:22:17', '2024-11-18 02:47:19'),
(2, 'Ngawi', '0.00', 'active', 1, '2020-08-14 04:22:41', '2024-11-18 00:45:26'),
(3, 'Magetan', '0.00', 'active', 1, '2020-08-15 06:54:04', '2024-11-18 00:45:11'),
(4, 'Madiun', '0.00', 'active', 1, '2020-08-17 20:50:48', '2024-11-18 00:44:04'),
(5, 'Ponorogo', '0.00', 'active', 1, '2024-11-18 00:29:46', '2024-11-18 00:29:46');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `email` varchar(191) DEFAULT NULL,
  `password` varchar(191) DEFAULT NULL,
  `photo` varchar(191) DEFAULT NULL,
  `role` enum('admin','user') NOT NULL DEFAULT 'user',
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `no_hp` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `photo`, `role`, `status`, `no_hp`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'admin@mail.com', '$2y$10$qksY47Piqbs29Sq2TRCEsOdba6pbyFAU/iBPm7Kws1uea7HJ2HjTK', 'images/1736917867_Picture3.png', 'admin', 'active', '6287840883531', NULL, '2025-09-06 13:15:01'),
(2, 'Customer A', 'customer@mail.com', '$2y$10$rju8upqun0/g9IXfE3r0lebXz1QZtdJI3UwpN4nQ2dKQC2t7JcXXy', NULL, 'user', 'active', '6287840883531', NULL, '2024-12-26 09:49:51'),
(41, 'User Aa', 'usera@mail.com', '$2y$10$dFT88X4o/3rjF0W1RcOOOe/0HFdIFyfWQoyzkWlu90z2yoov07P8u', NULL, 'user', 'active', '6287840883531', '2024-10-11 08:09:44', '2024-10-11 08:09:44'),
(42, 'Putra Sanjaya', 'sanja@mail.com', '$2y$10$VIH8s0BrE0ilskI5nPyl/OKVxPeBNoVtCPOUKmRza4/fC5xvN.E5i', NULL, 'user', 'active', '6287840883531', '2024-11-22 16:35:49', '2024-11-22 16:35:49'),
(43, 'Sanja Winjaya Putra', 'sansan@mail.com', '$2y$10$CAPVH2VwyPEU2W5b4UhJ5ej8aBtzW2pxQBoCnSb.UgvHvf1E3rhwu', NULL, 'user', 'active', '6287840883531', '2024-11-25 11:29:12', '2024-11-25 12:37:13'),
(45, 'Jargo Tyo', 'jejenizarina@gmail.com', '$2y$10$T6JU57MASFApCvWplx07wO69jm/wh5V3EKIPxi1.xmh5NsmrS0he.', NULL, 'admin', 'active', '6282343556789', '2024-12-13 14:53:18', '2024-12-13 14:53:18');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `addresses`
--
ALTER TABLE `addresses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_address` (`user_id`);

--
-- Indexes for table `banners`
--
ALTER TABLE `banners`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `banners_slug_unique` (`slug`);

--
-- Indexes for table `cancellations`
--
ALTER TABLE `cancellations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cancel_order_id_foreign` (`order_id`) USING BTREE,
  ADD KEY `cancel_user_id_foreign` (`user_id`) USING BTREE;

--
-- Indexes for table `carts`
--
ALTER TABLE `carts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `carts_product_id_foreign` (`product_id`),
  ADD KEY `carts_user_id_foreign` (`user_id`),
  ADD KEY `carts_order_id_foreign` (`order_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_slug_unique` (`slug`),
  ADD KEY `categories_parent_id_foreign` (`parent_id`),
  ADD KEY `categories_added_by_foreign` (`added_by`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_notifiable_type_notifiable_id_index` (`notifiable_type`,`notifiable_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `orders_order_number_unique` (`order_number`),
  ADD KEY `orders_user_id_foreign` (`user_id`),
  ADD KEY `orders_shipping_id_foreign` (`shipping_id`),
  ADD KEY `orders_address_id_foreign` (`address_id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `payment_order_id_foreign` (`order_id`),
  ADD KEY `payment_user_id_foreign` (`user_id`);

--
-- Indexes for table `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `posts_slug_unique` (`slug`),
  ADD KEY `posts_added_by_foreign` (`added_by`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `products_slug_unique` (`slug`),
  ADD KEY `products_cat_id_foreign` (`cat_id`),
  ADD KEY `products_child_cat_id_foreign` (`child_cat_id`);

--
-- Indexes for table `product_imgs`
--
ALTER TABLE `product_imgs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_img` (`product_id`) USING BTREE;

--
-- Indexes for table `refunds`
--
ALTER TABLE `refunds`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `refund_cancellation_id_foreign` (`cancellation_id`),
  ADD UNIQUE KEY `refund_order_id_foreign` (`order_id`) USING BTREE;

--
-- Indexes for table `shippings`
--
ALTER TABLE `shippings`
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
-- AUTO_INCREMENT for table `addresses`
--
ALTER TABLE `addresses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `banners`
--
ALTER TABLE `banners`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `cancellations`
--
ALTER TABLE `cancellations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `carts`
--
ALTER TABLE `carts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=67;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `posts`
--
ALTER TABLE `posts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=46;

--
-- AUTO_INCREMENT for table `product_imgs`
--
ALTER TABLE `product_imgs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `refunds`
--
ALTER TABLE `refunds`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `shippings`
--
ALTER TABLE `shippings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `addresses`
--
ALTER TABLE `addresses`
  ADD CONSTRAINT `user_address` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `cancellations`
--
ALTER TABLE `cancellations`
  ADD CONSTRAINT `cancel_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cancel_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `carts`
--
ALTER TABLE `carts`
  ADD CONSTRAINT `carts_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `carts_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `carts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `categories`
--
ALTER TABLE `categories`
  ADD CONSTRAINT `categories_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `categories_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_address_id_foreign` FOREIGN KEY (`address_id`) REFERENCES `addresses` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `orders_shipping_id_foreign` FOREIGN KEY (`shipping_id`) REFERENCES `shippings` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payment_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `payment_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `posts`
--
ALTER TABLE `posts`
  ADD CONSTRAINT `posts_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_cat_id_foreign` FOREIGN KEY (`cat_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `products_child_cat_id_foreign` FOREIGN KEY (`child_cat_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `product_imgs`
--
ALTER TABLE `product_imgs`
  ADD CONSTRAINT `product_img` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `refunds`
--
ALTER TABLE `refunds`
  ADD CONSTRAINT `refund_cancellation_id_foreign` FOREIGN KEY (`cancellation_id`) REFERENCES `cancellations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `refund_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
