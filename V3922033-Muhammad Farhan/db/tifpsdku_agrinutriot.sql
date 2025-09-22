-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Sep 22, 2025 at 04:39 PM
-- Server version: 10.6.22-MariaDB-cll-lve
-- PHP Version: 8.4.11

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `tifpsdku_agrinutriot`
--

-- --------------------------------------------------------

--
-- Table structure for table `businesses`
--

CREATE TABLE `businesses` (
  `id` int(11) NOT NULL,
  `storeName` varchar(255) DEFAULT NULL,
  `placeId` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `category` varchar(255) DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `googleUrl` text DEFAULT NULL,
  `bizWebsite` text DEFAULT NULL,
  `ratingText` varchar(255) DEFAULT NULL,
  `stars` float DEFAULT NULL,
  `numberOfReviews` int(11) DEFAULT NULL,
  `latitude` float DEFAULT NULL,
  `longitude` float DEFAULT NULL,
  `scraped_at` timestamp NULL DEFAULT current_timestamp(),
  `coverPhoto` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `businesses`
--

INSERT INTO `businesses` (`id`, `storeName`, `placeId`, `address`, `category`, `phone`, `googleUrl`, `bizWebsite`, `ratingText`, `stars`, `numberOfReviews`, `latitude`, `longitude`, `scraped_at`, `coverPhoto`, `created_at`, `updated_at`) VALUES
(181, 'Toko Pertanian Harapan Tani Indonesia', 'ChIJEUefom_IeS4R5W2iByaPiis', 'FM7J+H45, Jl. Supriyadi, RT.16/RW.04', 'Toko Pertanian', '0812-3302-3666', 'https://www.google.com/maps/place/Toko+Pertanian+Harapan+Tani+Indonesia/data=!4m7!3m6!1s0x2e79c86fa29f4711:0x2b8a8f2607a26de5!8m2!3d-7.5361083!4d111.6803713!16s%2Fg%2F11g02287ls!19sChIJEUefom_IeS4R5W2iByaPiis?authuser=0&hl=id&rclk=1', NULL, '4,4 bintang 49 Ulasan', 4.4, 49, -7.53611, 111.68, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nqfWgcSC8ta4hI64XRVGuNTBCz3uHT_XAHjSRxhjCVTMNueqwxJFWfOiQIDulwg4p2pvvYD6PxxnErETniXNbhgG3IEY7kiCBk8BZVtqUC4oFnxFbLR-y0ngVm4SSf130BimSea=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(182, 'TOKO PERTANIAN RYO 88', 'ChIJpa166iC3eS4Re-R1SMYJ_ts', 'Jl. Caruban-Gemarang', 'Toko Pertanian', '0819-3917-9893', 'https://www.google.com/maps/place/TOKO+PERTANIAN+RYO+88/data=!4m7!3m6!1s0x2e79b720ea7aada5:0xdbfe09c64875e47b!8m2!3d-7.5730073!4d111.6725141!16s%2Fg%2F11k5rtgccw!19sChIJpa166iC3eS4Re-R1SMYJ_ts?authuser=0&hl=id&rclk=1', NULL, '4,5 bintang 6 Ulasan', 4.5, 6, -7.57301, 111.673, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nq9TFOylnGodr9MrjdiAvBdUl3Cl-G6ucVtKrJ9dOxIZQZt0D4zhM7LRAzEFBsEr1Gcgc06MUQuewf69sKsUhNodgXG0O_XRQ-w4RMbbQ2RvnTqDiiyriqwyhzBuPZJI83xw9qOug=w80-h106-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(183, 'Toko Karya Tani', 'ChIJl22woNvHeS4R6NF3Is52xXg', '', 'Toko Pertanian', '0812-1762-9170', 'https://www.google.com/maps/place/Toko+Karya+Tani/data=!4m7!3m6!1s0x2e79c7dba0b06d97:0x78c576ce2277d1e8!8m2!3d-7.5395535!4d111.6571205!16s%2Fg%2F11bzrpw3nr!19sChIJl22woNvHeS4R6NF3Is52xXg?authuser=0&hl=id&rclk=1', NULL, '4,6 bintang 7 Ulasan', 4.6, 7, -7.53955, 111.657, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nqYg4VM8ArEI5NwdPW9T8qB-MtyxQdEA7VoAOLhUrtyOW-Ozm1jnAuLLReipAlNajVz9p-ykV10GRtqWCkld2TCdXeMdwzpIten9GoG5MLThkkc_xIiPt22h2VNigojssThXTQu=w80-h106-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(184, 'Toko Pertanian Sakura 23', 'ChIJDfASWbK5eS4RiAjm1b59Kz0', 'Jl. Raya Ngadirejo', 'Pemasok Pupuk', '0823-4037-3779', 'https://www.google.com/maps/place/Toko+Pertanian+Sakura+23/data=!4m7!3m6!1s0x2e79b9b25912f00d:0x3d2b7dbed5e60888!8m2!3d-7.5937816!4d111.6000999!16s%2Fg%2F11ssh6n_pr!19sChIJDfASWbK5eS4RiAjm1b59Kz0?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 2 Ulasan', 5, 2, -7.59378, 111.6, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/p/AF1QipOeef_MCf1_dRkFD8-SFc1Z4NYbwVnBUGDRVhZM=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(185, 'Toko Usaha Tani', 'ChIJFwxAjmO-eS4ROU1o5uRFqh4', '', 'Grosir produk pertanian', '0812-5946-8501', 'https://www.google.com/maps/place/Toko+Usaha+Tani/data=!4m7!3m6!1s0x2e79be638e400c17:0x1eaa45e4e6684d39!8m2!3d-7.6437191!4d111.5180993!16s%2Fg%2F1hm33p2rt!19sChIJFwxAjmO-eS4ROU1o5uRFqh4?authuser=0&hl=id&rclk=1', NULL, '4,1 bintang 49 Ulasan', 4.1, 49, -7.64372, 111.518, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nrBXfnyidrVj7MjPk_0FPTeeva9_Al8ymTbaORpc1hqggcq5p7cut1viQPVO2myhU-rsTbHI10C9olmbvbnzC98-OEmbVBhD0oCE4v-3nMsApmdfOh8lRwbvGYYGMl77qbC_H8=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(186, 'Toko Pertanian Kembar Jaya', 'ChIJ7Ykp2dq8eS4Re75hmVJ-aKE', '', 'Toko Pertanian', '0822-4405-3934', 'https://www.google.com/maps/place/Toko+Pertanian+Kembar+Jaya/data=!4m7!3m6!1s0x2e79bcdad92989ed:0xa1687e529961be7b!8m2!3d-7.7235264!4d111.5337775!16s%2Fg%2F11c58wylng!19sChIJ7Ykp2dq8eS4Re75hmVJ-aKE?authuser=0&hl=id&rclk=1', NULL, '4,4 bintang 45 Ulasan', 4.4, 45, -7.72353, 111.534, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nqigTFIsr4cfuc_9JFuNI07DGZuFfBAMV6308zyGjVPGWZimFKwjGujrINTdLY3xQkd27CuVEIWTCB8KZ083AtAjzArmi9njaOWVmdGJA5AQr8QGfMRyuTyBnQCP3fqBqxpj4ju=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(187, 'Toko Pertanian Sumber Tani Makmur', 'ChIJw_STaE_HeS4R-VdRLXekDAQ', 'Jl. Raya Wonoasri, RT.04/RW.01', 'Toko Pertanian', '0812-1606-1199', 'https://www.google.com/maps/place/Toko+Pertanian+Sumber+Tani+Makmur/data=!4m7!3m6!1s0x2e79c74f6893f4c3:0x40ca4772d5157f9!8m2!3d-7.5663258!4d111.6254899!16s%2Fg%2F11f76xqjw4!19sChIJw_STaE_HeS4R-VdRLXekDAQ?authuser=0&hl=id&rclk=1', NULL, '4,7 bintang 6 Ulasan', 4.7, 6, -7.56633, 111.625, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/p/AF1QipNoIz4fY4RZKgvCPG7Tq30BJtO0f93pvLoSWY8=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(188, 'Toko Pertanian', 'ChIJ8SGN39rHeS4RY-iU1QMNb2c', 'Jl. Ahmad Yani No.62', 'Toko', '', 'https://www.google.com/maps/place/Toko+Pertanian/data=!4m7!3m6!1s0x2e79c7dadf8d21f1:0x676f0d03d594e863!8m2!3d-7.5379928!4d111.6547088!16s%2Fg%2F1hm27qyhm!19sChIJ8SGN39rHeS4RY-iU1QMNb2c?authuser=0&hl=id&rclk=1', NULL, '', NULL, NULL, -7.53799, 111.655, '2025-05-22 22:49:38', 'https://streetviewpixels-pa.googleapis.com/v1/thumbnail?panoid=P06qO8zXDwzDGkAtXPgeDA&cb_client=search.gws-prod.gps&w=80&h=92&yaw=25.373404&pitch=0&thumbfov=100', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(189, 'Toko Pertanian Tani Tani', 'ChIJy_By4W7HeS4Rz6aXTOeSgEk', 'Jl. Agus Salim No.59', 'Toko', '0812-5922-5458', 'https://www.google.com/maps/place/Toko+Pertanian+Tani+Tani/data=!4m7!3m6!1s0x2e79c76ee172f0cb:0x498092e74c97a6cf!8m2!3d-7.5467147!4d111.6613044!16s%2Fg%2F11p4vwzmlj!19sChIJy_By4W7HeS4Rz6aXTOeSgEk?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 1 Ulasan', 5, 1, -7.54671, 111.661, '2025-05-22 22:49:38', 'https://streetviewpixels-pa.googleapis.com/v1/thumbnail?panoid=CAEo2L8piJ57lH4nW2DA5A&cb_client=search.gws-prod.gps&w=80&h=92&yaw=265.00284&pitch=0&thumbfov=100', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(190, 'Toko Maju Tani', 'ChIJ1WKhfF65eS4R01fl7tsL0CY', 'Jl. Ds. Tanjungrejo RT.4/RW.2', 'Toko Pertanian', '', 'https://www.google.com/maps/place/Toko+Maju+Tani/data=!4m7!3m6!1s0x2e79b95e7ca162d5:0x26d00bdbeee557d3!8m2!3d-7.5761295!4d111.5718163!16s%2Fg%2F11gmfjrwt6!19sChIJ1WKhfF65eS4R01fl7tsL0CY?authuser=0&hl=id&rclk=1', NULL, '4,7 bintang 6 Ulasan', 4.7, 6, -7.57613, 111.572, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/p/AF1QipN9nbIWu61WZn-_pLstqpK6g8NjPn18NLlbHwTp=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(191, 'Toko Pertanian Bagus Jaya Tani', 'ChIJMZw9eE-5eS4RhYSIPsDvsdE', 'Jl. Basuki Rahmat, RT.01/RW.03', 'Toko', '0856-0613-0001', 'https://www.google.com/maps/place/Toko+Pertanian+Bagus+Jaya+Tani/data=!4m7!3m6!1s0x2e79b94f783d9c31:0xd1b1efc03e888485!8m2!3d-7.5764188!4d111.6214289!16s%2Fg%2F11n86f6y42!19sChIJMZw9eE-5eS4RhYSIPsDvsdE?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 2 Ulasan', 5, 2, -7.57642, 111.621, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/p/AF1QipPYpsChm-ejyHEeDcB6DnN0lByzLFGqehCJr9Nq=w80-h106-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(192, 'Toko Pe-i Mulya Tani Caruban', 'ChIJSXLEGkzJeS4RnSIBsd7qFEU', 'Jl. Singolodro No.35', 'Toko Pertanian', '0851-7335-9960', 'https://www.google.com/maps/place/Toko+Pe-i+Mulya+Tani+Caruban/data=!4m7!3m6!1s0x2e79c94c1ac47249:0x4514eadeb101229d!8m2!3d-7.5437047!4d111.6712959!16s%2Fg%2F11v3v9d93w!19sChIJSXLEGkzJeS4RnSIBsd7qFEU?authuser=0&hl=id&rclk=1', NULL, '', NULL, NULL, -7.5437, 111.671, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nqP0yPqjhMrbB7_2f4_DRsFlhKcjKhbrL8nBUtoFo6MrwTlSd0hEwTYUko9Ft7ZuB2VYrtohm2k14ZQxUl3GmBkQTSiRuYCycauo6c4hToF6QTeVYmGNVr1U0qDSJQfOFOfP1A5jA=w80-h106-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(193, 'Satria Tani', 'ChIJRS1V4AHHeS4R9ZqfvAwBD8c', '', 'Toko Pertanian', '0813-5911-0648', 'https://www.google.com/maps/place/Satria+Tani/data=!4m7!3m6!1s0x2e79c701e0552d45:0xc70f010cbc9f9af5!8m2!3d-7.558424!4d111.6003931!16s%2Fg%2F11gltjsnx_!19sChIJRS1V4AHHeS4R9ZqfvAwBD8c?authuser=0&hl=id&rclk=1', NULL, '4,8 bintang 12 Ulasan', 4.8, 12, -7.55842, 111.6, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4npTflhtlmmxq8CzYehG-SKkrJSBgXVTmK66eWCd87Csc55RYgNPPbpPKX5T2Cdz905yHkNYH8ArUkb_fIigpNq9TqnLPl5cSd9GcfIU76C8Q6mQwNAwjeO1amcOjUUuE3a4xPc=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(194, 'KIOS PUPUK LENGKAP TOKO SUMBER JAYA', 'ChIJST42qfHJeS4RLIzuDSVYUf4', 'FMJW+92M, Jl. Raya Desa Sumbersari, RT.12/RW.02', 'Pemasok Pupuk', '0813-5935-3248', 'https://www.google.com/maps/place/KIOS+PUPUK+LENGKAP+TOKO+SUMBER+JAYA/data=!4m7!3m6!1s0x2e79c9f1a9363e49:0xfe5158250dee8c2c!8m2!3d-7.5190332!4d111.6950454!16s%2Fg%2F11g4czzb6f!19sChIJST42qfHJeS4RLIzuDSVYUf4?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 1 Ulasan', 5, 1, -7.51903, 111.695, '2025-05-22 22:49:38', 'https://streetviewpixels-pa.googleapis.com/v1/thumbnail?panoid=gSoBbByv1F4NNosJdUx6tA&cb_client=search.gws-prod.gps&w=80&h=92&yaw=102.43595&pitch=0&thumbfov=100', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(195, 'Toko Pertanian Aneka Usaha', 'ChIJ26aaJ8eVeS4RXtSbaxWkHoE', 'Jl. Lawu Ds, RT.68/RW.12', 'Toko Pertanian', '0851-0302-3588', 'https://www.google.com/maps/place/Toko+Pertanian+Aneka+Usaha/data=!4m7!3m6!1s0x2e7995c7279aa6db:0x811ea4156b9bd45e!8m2!3d-7.6224513!4d111.4746399!16s%2Fg%2F11h3ldhms3!19sChIJ26aaJ8eVeS4RXtSbaxWkHoE?authuser=0&hl=id&rclk=1', NULL, '4,8 bintang 10 Ulasan', 4.8, 10, -7.62245, 111.475, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/p/AF1QipO7NMG92nEmVww19hM056PyIxa8Ia505zvUHMFn=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(196, 'UD. AMIRA TANI', 'ChIJBUe25DO8eS4RWiWGGaNfkcg', '', 'Toko Pertanian', '0812-7106-9371', 'https://www.google.com/maps/place/UD.+AMIRA+TANI/data=!4m7!3m6!1s0x2e79bc33e4b64705:0xc8915fa31986255a!8m2!3d-7.6693252!4d111.5284008!16s%2Fg%2F11cjkvnnm2!19sChIJBUe25DO8eS4RWiWGGaNfkcg?authuser=0&hl=id&rclk=1', NULL, '4,7 bintang 81 Ulasan', 4.7, 81, -7.66933, 111.528, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nphe9XOMCYJJEZZF-3bIhFaT7F7501cZSoCPAg7EKsASra4vwdqDmS9uXhasdXDxD6R8Xn2V0ikpAvCsfxV-wlHjWnhPD3snDOC1a0XjunlpK0j1fukAHl1LXB_UuZvIOtZ2v4asQ=w80-h106-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(197, 'Kios Pupuk Maju Sejahtera (MASE)', 'ChIJhwdoHiS5eS4RUM2gjQ3ONcY', 'RT.15/RW.02', 'Toko Pertanian', '0813-7818-5964', 'https://www.google.com/maps/place/Kios+Pupuk+Maju+Sejahtera+%28MASE%29/data=!4m7!3m6!1s0x2e79b9241e680787:0xc635ce0d8da0cd50!8m2!3d-7.5948727!4d111.5983429!16s%2Fg%2F11vzr58rwf!19sChIJhwdoHiS5eS4RUM2gjQ3ONcY?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 1 Ulasan', 5, 1, -7.59487, 111.598, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/p/AF1QipOZbafLdR3AsH4vA3-vpd2BAxkSenBL-RrFt8Tw=w80-h177-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(198, 'WAHYU TANI', 'ChIJZ3bsB0XHeS4R7Z0ZIJlpYwU', '', 'Toko Pertanian', '0853-3122-4433', 'https://www.google.com/maps/place/WAHYU+TANI/data=!4m7!3m6!1s0x2e79c74507ec7667:0x563699920199ded!8m2!3d-7.5223833!4d111.6520494!16s%2Fg%2F11glt51y8r!19sChIJZ3bsB0XHeS4R7Z0ZIJlpYwU?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 2 Ulasan', 5, 2, -7.52238, 111.652, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/p/AF1QipMhQ4u54ulQLSKX3WA9PEPDurPVTsDswZKQ6Y0h=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(199, 'Barokah Tani', 'ChIJuT1wJbu4eS4RrdHa7AhOp5w', 'CH9P+HF6, Jalan', 'Toko Pertanian', 'CH9P+HF6, Jalan', 'https://www.google.com/maps/place/Barokah+Tani/data=!4m7!3m6!1s0x2e79b8bb25703db9:0x9ca74e08ecdad1ad!8m2!3d-7.5810863!4d111.586137!16s%2Fg%2F11pv2649x3!19sChIJuT1wJbu4eS4RrdHa7AhOp5w?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 2 Ulasan', 5, 2, -7.58109, 111.586, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nqqGjuspJsm37lM7BWgJmbO2TaorpnUUi8R2MThbZEYUFWOOOfKjXZ33DAa7D8Z7OzoKC9Jdi_ZAxVKnsl1GR61dbRRUlYv2fV1CsQtCaQdcxyfy7vi3m6Km38yYOcMDTZThTEhYgEHIgrg=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(200, 'Toko Pertanian As One Tani', 'ChIJ94MzYfrJeS4RPooDnZvk0RU', 'Pranti, RT.26/RW.04', 'Toko Pertanian', '0853-2254-6245', 'https://www.google.com/maps/place/Toko+Pertanian+As+One+Tani/data=!4m7!3m6!1s0x2e79c9fa613383f7:0x15d1e49b9d038a3e!8m2!3d-7.5224306!4d111.7090178!16s%2Fg%2F11fl7q34mc!19sChIJ94MzYfrJeS4RPooDnZvk0RU?authuser=0&hl=id&rclk=1', NULL, '4,9 bintang 9 Ulasan', 4.9, 9, -7.52243, 111.709, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/p/AF1QipOGRq0gaxy7OY0y8ONvwffgd96P__yi2hVQ83uH=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(201, 'Bara Tani', 'ChIJmyfx4OnIeS4ROI5NgL6YLbs', 'Jl. Tulung No.RT.RW. 11, RT.RW. 11/RW.01', 'Toko Pertanian', '0813-9412-7099', 'https://www.google.com/maps/place/Bara+Tani/data=!4m7!3m6!1s0x2e79c8e9e0f1279b:0xbb2d98be804d8e38!8m2!3d-7.503593!4d111.6974035!16s%2Fg%2F11f3jtj_xz!19sChIJmyfx4OnIeS4ROI5NgL6YLbs?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 3 Ulasan', 5, 3, -7.50359, 111.697, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nqkAMvvNRq_P8-FIkDfqwbP54c5O-ichBWa-YihWQYXsMrH51JsR_ZXE5f52tw81-LZjP-t3h2MBr4_zseoB2fU9JG1phuCaFhafyWgRP0KCsVk8djWLbp6YHLA4Zoq9aw7jnbG=w80-h168-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(202, 'Toko Pertanian \"Ullyl Tani\" / Sukatno', 'ChIJC7Caq5i_eS4RSL9xI3lVcEU', '', 'Pemasok Peralatan Pertanian', '0851-0063-3727', 'https://www.google.com/maps/place/Toko+Pertanian+%22Ullyl+Tani%22+%2F+Sukatno/data=!4m7!3m6!1s0x2e79bf98ab9ab00b:0x457055792371bf48!8m2!3d-7.5941007!4d111.5165047!16s%2Fg%2F11b90n84sg!19sChIJC7Caq5i_eS4RSL9xI3lVcEU?authuser=0&hl=id&rclk=1', NULL, '3,6 bintang 19 Ulasan', 3.6, 19, -7.5941, 111.517, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/p/AF1QipNCZK0OJXDGw4gyYXmVvIEBLvHtA4eZTLrZwlbY=w80-h106-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(203, 'Toko ANA PERTANIAN', 'ChIJ4eqTpVu5eS4Rl5rAl1QY8I0', '', 'Toko', '', 'https://www.google.com/maps/place/Toko+ANA+PERTANIAN/data=!4m7!3m6!1s0x2e79b95ba593eae1:0x8df0185497c09a97!8m2!3d-7.637745!4d111.5761033!16s%2Fg%2F11n5msvkc8!19sChIJ4eqTpVu5eS4Rl5rAl1QY8I0?authuser=0&hl=id&rclk=1', NULL, '4,9 bintang 9 Ulasan', 4.9, 9, -7.63774, 111.576, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nonO5ry6dv0N8Q9jKQBOVtEwtmRoCjLtrxZTE_HbCDUMu2gGWrgbrVdISBMDGi1FLGEkTLEfEDmk-Cv_crar8YjrKzUSnM2-rDiTMsbXNSVjN3nNfNdzNLgfp3NouK_iArYq_s=w198-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(204, 'Toko pertanian', 'ChIJy1xWHADHeS4R2cEJpvidrv4', 'CJX8+M6H, Jl. Merapi', 'Toko', 'CJX8+M6H, Jl. Merapi', 'https://www.google.com/maps/place/Toko+pertanian/data=!4m7!3m6!1s0x2e79c7001c565ccb:0xfeae9df8a609c1d9!8m2!3d-7.5508204!4d111.6156247!16s%2Fg%2F11x0jg_ygq!19sChIJy1xWHADHeS4R2cEJpvidrv4?authuser=0&hl=id&rclk=1', NULL, '', NULL, NULL, -7.55082, 111.616, '2025-05-22 22:49:38', 'https://streetviewpixels-pa.googleapis.com/v1/thumbnail?panoid=MivGt0GgmHLL4LA-Fe0XHw&cb_client=search.gws-prod.gps&w=80&h=92&yaw=70.66659&pitch=0&thumbfov=100', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(205, 'PT. ASA (Alam Tani)', 'ChIJpzkWSenHeS4RPVeY7u0guuU', '', 'Toko Pertanian', '', 'https://www.google.com/maps/place/PT.+ASA+%28Alam+Tani%29/data=!4m7!3m6!1s0x2e79c7e9491639a7:0xe5ba20edee98573d!8m2!3d-7.4987906!4d111.615769!16s%2Fg%2F11gxt2ffy8!19sChIJpzkWSenHeS4RPVeY7u0guuU?authuser=0&hl=id&rclk=1', NULL, '4,6 bintang 54 Ulasan', 4.6, 54, -7.49879, 111.616, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nqkAFuNxnDSFAgWvY2xuepv_wUoU2RbLAHbPgKFAUhQtSuodryHihht9LoLLLHmXcZI5mLIbyRKvQ9cE_17B1BAVIHWl2e3NFRg2lOLcxuRUI4M64VbM6bdGf6LqNtS94pRiw1f=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(206, 'GKM TANI (Pupuk Pertanian Tutut)', 'ChIJI2htLQDJeS4RJt5HxA1c2ck', 'CPW4+V73, RT.19/RW.06', 'Toko umum', 'CPW4+V73, RT.19/RW.06', 'https://www.google.com/maps/place/GKM+TANI+%28Pupuk+Pertanian+Tutut%29/data=!4m7!3m6!1s0x2e79c9002d6d6823:0xc9d95c0dc447de26!8m2!3d-7.552864!4d111.7056796!16s%2Fg%2F11lmb3dlfl!19sChIJI2htLQDJeS4RJt5HxA1c2ck?authuser=0&hl=id&rclk=1', NULL, '', NULL, NULL, -7.55286, 111.706, '2025-05-22 22:49:38', 'https://streetviewpixels-pa.googleapis.com/v1/thumbnail?panoid=rIvGiRtJGvr18f7EglECAQ&cb_client=search.gws-prod.gps&w=80&h=92&yaw=171.6076&pitch=0&thumbfov=100', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(207, 'Pupuk Pertanian Pak JURI', 'ChIJqZqIFdO_eS4R9QVuFOFMtzY', 'CH75+VW3, Jl. Gn. Semeru', 'Toko', 'CH75+VW3, Jl. Gn. Semeru', 'https://www.google.com/maps/place/Pupuk+Pertanian+Pak+JURI/data=!4m7!3m6!1s0x2e79bfd315889aa9:0x36b74ce1146e05f5!8m2!3d-7.5853617!4d111.5598057!16s%2Fg%2F11pg_dtp16!19sChIJqZqIFdO_eS4R9QVuFOFMtzY?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 2 Ulasan', 5, 2, -7.58536, 111.56, '2025-05-22 22:49:38', 'https://streetviewpixels-pa.googleapis.com/v1/thumbnail?panoid=8u-yx2myqxKU5BpgTYZABA&cb_client=search.gws-prod.gps&w=80&h=92&yaw=278.509&pitch=0&thumbfov=100', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(208, 'Tako Pupuk', 'ChIJLXjTx023eS4RGdGTawi45nw', 'CM3H+PX4', 'Toko Pertanian', '0812-3217-6311', 'https://www.google.com/maps/place/Tako+Pupuk/data=!4m7!3m6!1s0x2e79b74dc7d3782d:0x7ce6b8086b93d119!8m2!3d-7.5957489!4d111.6799593!16s%2Fg%2F11h2m6_2hp!19sChIJLXjTx023eS4RGdGTawi45nw?authuser=0&hl=id&rclk=1', NULL, '', NULL, NULL, -7.59575, 111.68, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nq0FMD5znK6GRqEc4TtoWcEBRzP5xcdcEXoCPmc0RGVQQwzpmkcihwPEbnbEPhZdYeBWphCkpUVKJjDaPp_eSbWpj0AcZ0XMwXe_8PNnsJsV_xj3TBRNS2JQ0a7QGLXor6sYAQg=w118-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(209, 'Toko Pertanian \"SUBUR\"', 'ChIJkXB1yD-_eS4RLJuGpLNpb1w', 'CG36+3XW, Jl. W Purbose Jati', 'Toko Pertanian', '0822-2655-8563', 'https://www.google.com/maps/place/Toko+Pertanian+%22SUBUR%22/data=!4m7!3m6!1s0x2e79bf3fc8757091:0x5c6f69b3a4869b2c!8m2!3d-7.59727!4d111.5124588!16s%2Fg%2F11fp4_n3y8!19sChIJkXB1yD-_eS4RLJuGpLNpb1w?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 6 Ulasan', 5, 6, -7.59727, 111.512, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nrEmpMjw1EfNQ_3jlBNQwVErLicT_FwsEV0Ml2D0J4pcOjaNt-4eAkTU2WGAuYfYAsd0kK9ml59kI6VESg5ZEYomTETo6yFVknNyELqLgvJfdt9iEyY0YKMPWJII2IlH9-FpO0TTA=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(210, 'UD. Tegal Ijo Pertanian / P. Agus', 'ChIJ115cOJq_eS4RetQ4MZqWSzE', '', 'Toko Pertanian', '0812-1707-4077', 'https://www.google.com/maps/place/UD.+Tegal+Ijo+Pertanian+%2F+P.+Agus/data=!4m7!3m6!1s0x2e79bf9a385c5ed7:0x314b969a3138d47a!8m2!3d-7.5881674!4d111.5130994!16s%2Fg%2F11b7wnf669!19sChIJ115cOJq_eS4RetQ4MZqWSzE?authuser=0&hl=id&rclk=1', NULL, '4,5 bintang 8 Ulasan', 4.5, 8, -7.58817, 111.513, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nphJfPAwTRhzgfVPtMALmY0IK6I33Cx4ubLkR0zf9A5EDR85l_s7UdnEe1aEtwCKeX-Gkhl476Ha5RBzATmRddLNYxhX6pGu8PqvY7qxnEEC2G_K9_rotTc6XZvp4FpMpGwi-Osfw=w204-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(211, 'Nirwasita', 'ChIJwxBLyXrHeS4RX-yTPKPfsmE', 'CHVG+255', 'Toko Pertanian', '0856-4370-9091', 'https://www.google.com/maps/place/Nirwasita/data=!4m7!3m6!1s0x2e79c77ac94b10c3:0x61b2dfa33c93ec5f!8m2!3d-7.557489!4d111.5754784!16s%2Fg%2F11n0kz8cn7!19sChIJwxBLyXrHeS4RX-yTPKPfsmE?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 11 Ulasan', 5, 11, -7.55749, 111.575, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4npZlzEf-3ug-fBqmgNcEijl76gIMKAwa56bvL8u7y2OpC29yDZZfqU40FddT_Mv4D0QlsyW2s5TrCZ9BcmNAof8lQv-iGjw5rZVltBkEhz3tMHsB3ifgquaBBlzz58t1ndVet04Tg=w80-h106-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(212, 'Toko Sahabat Tani', 'ChIJV2pNirq9eS4RiD_uYvFemq0', '7GQ6+V5X, Jl. Tanjung Sari, RT.8/RW.2', 'Toko Pertanian', '0812-3481-8757', 'https://www.google.com/maps/place/Toko+Sahabat+Tani/data=!4m7!3m6!1s0x2e79bdba8a4d6a57:0xad9a5ef162ee3f88!8m2!3d-7.7102511!4d111.5104905!16s%2Fg%2F11fd4j8drr!19sChIJV2pNirq9eS4RiD_uYvFemq0?authuser=0&hl=id&rclk=1', NULL, '4,4 bintang 11 Ulasan', 4.4, 11, -7.71025, 111.51, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nqNEh0SruXPBrdg6Ti52_q8CTgYMBlGnw1l4wA9TjU8tnaAjV0QKVU2M2WRuCOnd4WC6mQc0tDrGXP5Q91kkJPt3r17fKng3S0sUIJxSvlButhyPR7zEjKj553Iyw29gj7drmc=w80-h106-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(213, 'Toko Pertanian UD. Candra', 'ChIJg7VKcO2_eS4Rx00fkKATZlA', 'Jl. Bumi Jaya No.4', 'Toko Pertanian', '', 'https://www.google.com/maps/place/Toko+Pertanian+UD.+Candra/data=!4m7!3m6!1s0x2e79bfed704ab583:0x506613a0901f4dc7!8m2!3d-7.616783!4d111.5433233!16s%2Fg%2F11fhrgwyj1!19sChIJg7VKcO2_eS4Rx00fkKATZlA?authuser=0&hl=id&rclk=1', NULL, '4,6 bintang 7 Ulasan', 4.6, 7, -7.61678, 111.543, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nrm8ylbSF12797V0jGLlzt8kPuEA8S5LJMr3SugsX1bXQ-sgsbGsunu6O7phJCAxckNSBnXHgWA6Vvc6gzfq_NB6l4sF__UdHtyuwdYq24TUt8_x9JnJN29GAJdJzx9Qu9vjQ_T=w80-h142-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(214, 'Gemolong Suci', 'ChIJuRlV5GzIeS4Rkp50z6GJn6o', '', 'Pemasok Pupuk', '', 'https://www.google.com/maps/place/Gemolong+Suci/data=!4m7!3m6!1s0x2e79c86ce45519b9:0xaa9f89a1cf749e92!8m2!3d-7.5436624!4d111.6818012!16s%2Fg%2F11clys_5rr!19sChIJuRlV5GzIeS4Rkp50z6GJn6o?authuser=0&hl=id&rclk=1', NULL, '4,5 bintang 10 Ulasan', 4.5, 10, -7.54366, 111.682, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/p/AF1QipOrR0R_gSJMMKz725AmQY2dPgn65mgaW6NmZz_E=w80-h106-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(215, 'Toko Tani Santoso', 'ChIJ7drSczS8eS4R1sTgpBUrGj4', '', 'Toko Pertanian', '', 'https://www.google.com/maps/place/Toko+Tani+Santoso/data=!4m7!3m6!1s0x2e79bc3473d2daed:0x3e1a2b15a4e0c4d6!8m2!3d-7.6729441!4d111.5238499!16s%2Fg%2F11gbk1j6gs!19sChIJ7drSczS8eS4R1sTgpBUrGj4?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 2 Ulasan', 5, 2, -7.67294, 111.524, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/p/AF1QipMhdA_vUS3xjYg_ntl7kMTQYvIrLQGjhA3KUbu4=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(216, 'Distributor pupuk cair TS', 'ChIJEehKLkG5eS4R6-ajjEFBMQE', '9HWV+XMM', 'Toko umum', '9HWV+XMM', 'https://www.google.com/maps/place/Distributor+pupuk+cair+TS/data=!4m7!3m6!1s0x2e79b9412e4ae811:0x13141418ca3e6eb!8m2!3d-7.6028832!4d111.5937513!16s%2Fg%2F11k3py2vqp!19sChIJEehKLkG5eS4R6-ajjEFBMQE?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 2 Ulasan', 5, 2, -7.60288, 111.594, '2025-05-22 22:49:38', 'https://streetviewpixels-pa.googleapis.com/v1/thumbnail?panoid=ralZW3Mx9IyAO4UEmUamyA&cb_client=search.gws-prod.gps&w=80&h=92&yaw=61.677357&pitch=0&thumbfov=100', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(217, 'Toko Tani Makmur', 'ChIJDx9hBhi9eS4Rq4uBqlgiwA4', '', 'Toko Pertanian', '0857-3550-3810', 'https://www.google.com/maps/place/Toko+Tani+Makmur/data=!4m7!3m6!1s0x2e79bd1806611f0f:0xec02258aa818bab!8m2!3d-7.7271842!4d111.5029444!16s%2Fg%2F11gnsdp9w7!19sChIJDx9hBhi9eS4Rq4uBqlgiwA4?authuser=0&hl=id&rclk=1', NULL, '4,8 bintang 15 Ulasan', 4.8, 15, -7.72718, 111.503, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nq4Sn_7N4NYAWHO3LD0EOLMsbJ7JXERXEVdQnm6Pwu9WLxdUXANkI-pN7BqEHk4zJV_QoHBriGoklD9qw88fhIu4N89HKqQn1cwsDPM0Q_uCuebsGWvNMMgZ5ZN3EJJ2N8NFsZu=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(218, 'Gudang Kajang Tani', 'ChIJgYOOtD6_eS4RlUvGHqNnBkQ', 'Jl. Pilang, Djiwa Komplek Pertokoan No.13', 'Toko Pertanian', '0813-3578-6409', 'https://www.google.com/maps/place/Gudang+Kajang+Tani/data=!4m7!3m6!1s0x2e79bf3eb48e8381:0x440667a31ec64b95!8m2!3d-7.6056713!4d111.5569988!16s%2Fg%2F11gmc0dnhb!19sChIJgYOOtD6_eS4RlUvGHqNnBkQ?authuser=0&hl=id&rclk=1', NULL, '3,2 bintang 6 Ulasan', 3.2, 6, -7.60567, 111.557, '2025-05-22 22:49:38', 'https://streetviewpixels-pa.googleapis.com/v1/thumbnail?panoid=RcWrdCmWidk0Mvi2k486nw&cb_client=search.gws-prod.gps&w=80&h=92&yaw=167.84239&pitch=0&thumbfov=100', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(219, 'Toko Pertanian Usaha Tani', 'ChIJnU5Qesy8eS4RoAgpDq9Xyh0', '7G8R+M97, Jl. Raya Sareng', 'Toko Obat Organik', '0822-3380-9683', 'https://www.google.com/maps/place/Toko+Pertanian+Usaha+Tani/data=!4m7!3m6!1s0x2e79bccc7a504e9d:0x1dca57af0e2908a0!8m2!3d-7.7333297!4d111.5409145!16s%2Fg%2F11g8_qq0tw!19sChIJnU5Qesy8eS4RoAgpDq9Xyh0?authuser=0&hl=id&rclk=1', NULL, '', NULL, NULL, -7.73333, 111.541, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nrnvqYaU4kqSCcpRJGsyY3FhAJYzfaUU9w1UPXZRQ50iR_9SDjzcsk7miT9tzfMo5qtKjNkaRkYVY38FI1YbhsdVbTFCr4-NlBhLAN5khX03owSnXSk4zMprWU0sVIlJvN9qKzkRA=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(220, 'UD USAHA TANI', 'ChIJ9b4q2CbHeS4RAXdVwmiPZ98', 'GJ2R+HMX, Jl. Angudiboga', 'Pemasok Pupuk', '0857-3670-6451', 'https://www.google.com/maps/place/UD+USAHA+TANI/data=!4m7!3m6!1s0x2e79c726d82abef5:0xdf678f68c2557701!8m2!3d-7.4985193!4d111.6417436!16s%2Fg%2F11h_z7nk1q!19sChIJ9b4q2CbHeS4RAXdVwmiPZ98?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 2 Ulasan', 5, 2, -7.49852, 111.642, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nqJAYL9HwK8S5gqQyViUO9LgeE4wifb23htNPx4i_d_4c7o-QEIdd775VzSKIZHxobNjM8qNVSEhBh5uqVG3u_E2-G5jHxMGvXS-cDs-C9tca4xYVb-V8LD0gavcspK7UFe_tAvgA=w80-h177-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(221, 'Toko Pertanian Risa Tani', 'ChIJq3P0h1K_eS4RymRYrJ4bpNY', 'RT.9/RW.3', 'Toko Pertanian', '0857-3385-2315', 'https://www.google.com/maps/place/Toko+Pertanian+Risa+Tani/data=!4m7!3m6!1s0x2e79bf5287f473ab:0xd6a41b9eac5864ca!8m2!3d-7.6396482!4d111.5550077!16s%2Fg%2F11pphhwqkh!19sChIJq3P0h1K_eS4RymRYrJ4bpNY?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 7 Ulasan', 5, 7, -7.63965, 111.555, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/p/AF1QipNBePrZcbMaZjGNTAf-OnbWPnMTb8WgfcguAkxW=w80-h106-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(222, 'UD SUMBER REJEKI/SALAM PUPUK', 'ChIJ_TjxRlnBeS4R1jSPPRVSOWA', 'CGP3+3MV, Jalan Dsn Titang, RT.16/RW.03', 'Toko Pertanian', '0813-3516-0661', 'https://www.google.com/maps/place/UD+SUMBER+REJEKI%2FSALAM+PUPUK/data=!4m7!3m6!1s0x2e79c15946f138fd:0x603952153d8f34d6!8m2!3d-7.5647683!4d111.504162!16s%2Fg%2F11gmch_n5n!19sChIJ_TjxRlnBeS4R1jSPPRVSOWA?authuser=0&hl=id&rclk=1', NULL, '4,8 bintang 10 Ulasan', 4.8, 10, -7.56477, 111.504, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nrz4NBZyElhp9-a-ejnM5BLZXO4v6eGXb51H-wTil9rlHEy8yC4G62KY_My-HViP4slMXXEFZ3s_CRtPg_HzhdVKuvS8cVvIP4d0b0gxMDfvw-hCt5kofOggifMG-tkZemT4gINxg=w80-h104-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(223, 'TOKO GROSIR OBAT PERTANIAN SARANA TANI', 'ChIJAWKuFCzHeS4RU1QT8MbVRrc', 'Jl. Tirto Laras', 'Pertanian', '0822-5757-8077', 'https://www.google.com/maps/place/TOKO+GROSIR+OBAT+PERTANIAN+SARANA+TANI/data=!4m7!3m6!1s0x2e79c72c14ae6201:0xb746d5c6f0135453!8m2!3d-7.5116817!4d111.6349141!16s%2Fg%2F11y7t57pyp!19sChIJAWKuFCzHeS4RU1QT8MbVRrc?authuser=0&hl=id&rclk=1', NULL, '', NULL, NULL, -7.51168, 111.635, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/p/AF1QipN0eIm74pgOWzHrRmFXPzNdytFI61XoR9dra-hc=w204-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(224, 'Berkat Tani Madiun', 'ChIJfx0VtJK_eS4ReY_krdAtjcE', 'Jl. H. Agus Salim No.155', 'Toko Pertanian', '0882-1797-6920', 'https://www.google.com/maps/place/Berkat+Tani+Madiun/data=!4m7!3m6!1s0x2e79bf92b4151d7f:0xc18d2dd0ade48f79!8m2!3d-7.6383089!4d111.5176338!16s%2Fg%2F11q96lxgz8!19sChIJfx0VtJK_eS4ReY_krdAtjcE?authuser=0&hl=id&rclk=1', NULL, '4,4 bintang 13 Ulasan', 4.4, 13, -7.63831, 111.518, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nqOKc_4PMusMLgLnlvR2x9L63J4z4uJd9-SrEOmALlBX-QrDOrlKUtOI08IRrL7WBEaBa-A2ITGi-2xYJqNyMF8vlmwB8sdXFmTFW7f_aajNpM-mbxm9axcAxIHauBvpV2ntMei=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(225, 'Toko Tani', 'ChIJWTryZ1--eS4Rb_kgG80Jw78', '9G9C+HVP, Jl. Panglima Sudirman', 'Toko', '', 'https://www.google.com/maps/place/Toko+Tani/data=!4m7!3m6!1s0x2e79be5f67f23a59:0xbfc309cd1b20f96f!8m2!3d-7.6310468!4d111.5222138!16s%2Fg%2F1hm5fbwzd!19sChIJWTryZ1--eS4Rb_kgG80Jw78?authuser=0&hl=id&rclk=1', NULL, '3,7 bintang 3 Ulasan', 3.7, 3, -7.63105, 111.522, '2025-05-22 22:49:38', 'https://streetviewpixels-pa.googleapis.com/v1/thumbnail?panoid=XfNga6F_AFONAr5MUBBJMQ&cb_client=search.gws-prod.gps&w=80&h=92&yaw=184.2726&pitch=0&thumbfov=100', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(226, 'Toko Pertanian Sbr Rejeki (Pengecer blue gaz)', 'ChIJhaVD7pnAeS4RtdQYtzoLWIY', '', 'Toko', '', 'https://www.google.com/maps/place/Toko+Pertanian+Sbr+Rejeki+%28Pengecer+blue+gaz%29/data=!4m7!3m6!1s0x2e79c099ee43a585:0x86580b3ab718d4b5!8m2!3d-7.5631333!4d111.5417675!16s%2Fg%2F11b7q30vz4!19sChIJhaVD7pnAeS4RtdQYtzoLWIY?authuser=0&hl=id&rclk=1', NULL, '3,7 bintang 11 Ulasan', 3.7, 11, -7.56313, 111.542, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nqGfqxmlgE_dAQ-vRsJMykyT7PEQ9SKM0_s2eIiJuDVt4btsYyAIk8gD71uB7rUF3slmcjiXFrIppXyLswg1Ku95ShlNJBhhTjG7fEmX2xv7o-jFQW489wJ_6i61i9ruDJlk2wzHIxpSkM=w204-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(227, 'pupuk', 'ChIJNQRMIQC_eS4R26abtR_h5HA', 'CH6P+8Q7, Jl. Sri Rejeki', 'Toko Pertanian', 'CH6P+8Q7, Jl. Sri Rejeki', 'https://www.google.com/maps/place/pupuk/data=!4m7!3m6!1s0x2e79bf00214c0435:0x70e4e11fb59ba6db!8m2!3d-7.5815943!4d111.5401533!16s%2Fg%2F11y453ckrf!19sChIJNQRMIQC_eS4R26abtR_h5HA?authuser=0&hl=id&rclk=1', NULL, '', NULL, NULL, -7.58159, 111.54, '2025-05-22 22:49:38', 'https://streetviewpixels-pa.googleapis.com/v1/thumbnail?panoid=nWmg78z1cX94O4B-8w5QQw&cb_client=search.gws-prod.gps&w=80&h=92&yaw=325.1751&pitch=0&thumbfov=100', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(228, 'Toko Sarana Pertanian BUDI KARYA TANI', 'ChIJ34a_tSGjeS4RlIratUi2XRg', '', 'Toko Pertanian', '0813-7421-1591', 'https://www.google.com/maps/place/Toko+Sarana+Pertanian+BUDI+KARYA+TANI/data=!4m7!3m6!1s0x2e79a321b5bf86df:0x185db648b5da8a94!8m2!3d-7.7556173!4d111.5261258!16s%2Fg%2F11fylj8f28!19sChIJ34a_tSGjeS4RlIratUi2XRg?authuser=0&hl=id&rclk=1', NULL, '4,7 bintang 35 Ulasan', 4.7, 35, -7.75562, 111.526, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/p/AF1QipOPtyhIElaXbfN5CHmx_ChqIe2D6ijaw3_1W3Qe=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(229, 'Toko Pertanian Yuni Indah', 'ChIJ2bciQ2y_eS4RMDoC9x2na9I', 'Jl. Raya Tiron No.57', 'Toko Pertanian', '', 'https://www.google.com/maps/place/Toko+Pertanian+Yuni+Indah/data=!4m7!3m6!1s0x2e79bf6c4322b7d9:0xd26ba71df7023a30!8m2!3d-7.5898283!4d111.5391632!16s%2Fg%2F11hc_k74qk!19sChIJ2bciQ2y_eS4RMDoC9x2na9I?authuser=0&hl=id&rclk=1', NULL, '', NULL, NULL, -7.58983, 111.539, '2025-05-22 22:49:38', 'https://streetviewpixels-pa.googleapis.com/v1/thumbnail?panoid=kPdxOnS_GCXYOcmE104baQ&cb_client=search.gws-prod.gps&w=80&h=92&yaw=121.855194&pitch=0&thumbfov=100', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(230, 'UD.Tani Jaya', 'ChIJw6u4xt6_eS4RCjYhdYto5ZQ', 'Jl. Dandang Gendis, RT.25/RW.6', 'Toko Pertanian', '0857-3720-0074', 'https://www.google.com/maps/place/UD.Tani+Jaya/data=!4m7!3m6!1s0x2e79bfdec6b8abc3:0x94e5688b7521360a!8m2!3d-7.6004039!4d111.4795387!16s%2Fg%2F11c534hmqw!19sChIJw6u4xt6_eS4RCjYhdYto5ZQ?authuser=0&hl=id&rclk=1', NULL, '4,4 bintang 5 Ulasan', 4.4, 5, -7.6004, 111.48, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nrZfYF8_Y5COf6nV3S5Wldo7-WJXtN-gV2AE4YF4lr_6jW5OvQsdeDLw-Qx4E2oUzQaoomW8XZgf6qp-ZKlBjgKODAOeUARLctsZ4GvB0K3BVShTZIFeTW6PsrF0hduyFLRzwXs=w80-h106-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(231, 'DiVin Tani', 'ChIJ8bTvFpO_eS4RodCk64xgxhQ', '', 'Toko Pertanian', '0878-7312-3367', 'https://www.google.com/maps/place/DiVin+Tani/data=!4m7!3m6!1s0x2e79bf9316efb4f1:0x14c6608ceba4d0a1!8m2!3d-7.6301106!4d111.508225!16s%2Fg%2F11fqffd_g7!19sChIJ8bTvFpO_eS4RodCk64xgxhQ?authuser=0&hl=id&rclk=1', NULL, '4,5 bintang 2 Ulasan', 4.5, 2, -7.63011, 111.508, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4npnA8jPUvzNojXI7RGeDFDXNnmawLhGhA2CJTkrWvWU0zpCY7TO-I3_TwQlUfXiFK2R42RoFcLuvrC0mkD1xsjX7IZXNorUK2-KLXbHxH2zQIl0dLYxaOvjd3JccYEdiVZ5tSs_xQ=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(232, 'Kios Pupuk Tani Makmur', 'ChIJYdinAmyjeS4RcUTTWtMhXfY', '6GW2+74V', 'Toko', '0813-3511-6015', 'https://www.google.com/maps/place/Kios+Pupuk+Tani+Makmur/data=!4m7!3m6!1s0x2e79a36c02a7d861:0xf65d21d35ad34471!8m2!3d-7.7542639!4d111.5002864!16s%2Fg%2F11h4cnkv6c!19sChIJYdinAmyjeS4RcUTTWtMhXfY?authuser=0&hl=id&rclk=1', NULL, '4,5 bintang 4 Ulasan', 4.5, 4, -7.75426, 111.5, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4no9VwdnwYjPWws9G1dvGzp0P6zYyCQ-O8JZXiEqdTj4u8zXlJIsek9wuHWnSqKfSqGpM9RVJPBVhIe5f8mrh1g6x5QG9l39X4R4jJ_GG2a_9d-zFdr_emMO9NR19QeDYgvbo1lM5A=w80-h142-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(233, 'Toko Pertanian Kajang Tani', 'ChIJSUNlY1_BeS4Rxsc9sxeQZAs', 'Pasar Kajang Kios No. 8, Jl. Raya Kajang', 'Toko Pertanian', '0813-3578-6409', 'https://www.google.com/maps/place/Toko+Pertanian+Kajang+Tani/data=!4m7!3m6!1s0x2e79c15f63654349:0xb649017b33dc7c6!8m2!3d-7.5465788!4d111.5426054!16s%2Fg%2F11g4d1qzbb!19sChIJSUNlY1_BeS4Rxsc9sxeQZAs?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 1 Ulasan', 5, 1, -7.54658, 111.543, '2025-05-22 22:49:38', 'https://streetviewpixels-pa.googleapis.com/v1/thumbnail?panoid=umSnH8gV3dYTSvBjJAauAA&cb_client=search.gws-prod.gps&w=80&h=92&yaw=206.6358&pitch=0&thumbfov=100', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(234, 'Distributor pupuk', 'ChIJf0_nV5vHeS4RrgklTgDhmbc', 'GJ46+4H7, Jl. Raya Ngawi - Caruban', 'Pemasok Pupuk', 'GJ46+4H7, Jl. Raya Ngawi - Caruban', 'https://www.google.com/maps/place/Distributor+pupuk/data=!4m7!3m6!1s0x2e79c79b57e74f7f:0xb799e1004e2509ae!8m2!3d-7.4947023!4d111.6114187!16s%2Fg%2F11j7vtgrn_!19sChIJf0_nV5vHeS4RrgklTgDhmbc?authuser=0&hl=id&rclk=1', NULL, '2,7 bintang 3 Ulasan', 2.7, 3, -7.4947, 111.611, '2025-05-22 22:49:38', 'https://streetviewpixels-pa.googleapis.com/v1/thumbnail?panoid=GuLpZU-a2XrvpeNByuniVQ&cb_client=search.gws-prod.gps&w=80&h=92&yaw=23.547426&pitch=0&thumbfov=100', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(235, 'PUPUK NUTRISOIL', 'ChIJXd0rxPzHeS4RZM3g2JsrEcs', '', 'Toko', '0856-0709-4292', 'https://www.google.com/maps/place/PUPUK+NUTRISOIL/data=!4m7!3m6!1s0x2e79c7fcc42bdd5d:0xcb112b9bd8e0cd64!8m2!3d-7.5451844!4d111.6009212!16s%2Fg%2F11vlgcc0td!19sChIJXd0rxPzHeS4RZM3g2JsrEcs?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 3 Ulasan', 5, 3, -7.54518, 111.601, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4noUFM99zg9RH8WuXEt8S-aXGK-yMZ7z_P9d1-zUWQ-AijGZTYkBtJLBzmFbNwnAv2rZJTOqecvYhTTQHR_GQhk8AL7GPmzFcC2_lBYQ-Zor1lvkdyES_i40ALo_Po7rTpERdzCbqw=w80-h106-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(236, 'Toko Pertanian Semulur', 'ChIJ19gPEc25eS4RRua_Crz2AuQ', '9HHC+GV3, Jl. Tj., RT.3/RW.1', 'Toko Pertanian', '0822-3178-5874', 'https://www.google.com/maps/place/Toko+Pertanian+Semulur/data=!4m7!3m6!1s0x2e79b9cd110fd8d7:0xe402f6bc0abfe646!8m2!3d-7.6212475!4d111.5721812!16s%2Fg%2F11fd4j46l_!19sChIJ19gPEc25eS4RRua_Crz2AuQ?authuser=0&hl=id&rclk=1', NULL, '', NULL, NULL, -7.62125, 111.572, '2025-05-22 22:49:38', 'https://streetviewpixels-pa.googleapis.com/v1/thumbnail?panoid=toB_PL5GPRgfmWkm2zlFiw&cb_client=search.gws-prod.gps&w=80&h=92&yaw=300.38965&pitch=0&thumbfov=100', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(237, 'BIOTANI INDONESIA', 'ChIJFx6hZFe7eS4RkmdHWx-w2qo', 'Jl. Raya Dungus No.21', 'Toko Pertanian', '', 'https://www.google.com/maps/place/BIOTANI+INDONESIA/data=!4m7!3m6!1s0x2e79bb5764a11e17:0xaadab01f5b476792!8m2!3d-7.6796559!4d111.6001648!16s%2Fg%2F11vcn0_lvg!19sChIJFx6hZFe7eS4RkmdHWx-w2qo?authuser=0&hl=id&rclk=1', NULL, '4,7 bintang 3 Ulasan', 4.7, 3, -7.67966, 111.6, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nr3p195oiXr6_mni3mKFonAZbgmUoyksmMy2xQjRbFlxBPgIcOUwZCFKT4K2WXl82R8xJMlUEoGtdFRZ-jXYlAO_R7DZREipyxEBGX6yuZSnRu0fzaBz4W2c-Zg3MH8FxUzr1TC=w80-h142-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(238, 'Toko Diesel Sahabat Tani', 'ChIJeQPL70S-eS4R8p22OA70CxM', 'Jl. Urip Sumoharjo No.52', 'Toko Alat Berkebun', '0812-1717-2544', 'https://www.google.com/maps/place/Toko+Diesel+Sahabat+Tani/data=!4m7!3m6!1s0x2e79be44efcb0379:0x130bf40e38b69df2!8m2!3d-7.6280338!4d111.5090769!16s%2Fg%2F1hm3typh8!19sChIJeQPL70S-eS4R8p22OA70CxM?authuser=0&hl=id&rclk=1', NULL, '4,5 bintang 74 Ulasan', 4.5, 74, -7.62803, 111.509, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nraFhpxGHHxiYETvUNy-LItu4NaE2L05bH3Xrn17McJiv7AqrKNkNK06bruSHL5qr_83fST5rb4e6bkGcM-gQwwB2Afi9sIIWSaSe6VGwl3TeASFhdbdzbJq6ResNZCxDVfK7ixFA=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(239, 'Toko Pe-i CV Multi Barokah Konstruksi', 'ChIJNeHhUD3HeS4RLJogHAVOvYo', 'CJXJ+56Q, Jl. Basuki Rahmat', 'Pemasok Pupuk', '', 'https://www.google.com/maps/place/Toko+Pe-i+CV+Multi+Barokah+Konstruksi/data=!4m7!3m6!1s0x2e79c73d50e1e135:0x8abd4e051c209a2c!8m2!3d-7.5520376!4d111.6306156!16s%2Fg%2F11stgd7695!19sChIJNeHhUD3HeS4RLJogHAVOvYo?authuser=0&hl=id&rclk=1', NULL, '1,0 bintang 1 Ulasan', 1, 1, -7.55204, 111.631, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nqX6P2Js-BgkmgFRIFnwTHrSh2wvg2IT01Ao18D6S1INsQzrj__Dkkv564OCPWvbWW-uop9K3P976hTgocl5tn7sVYxUqPlJsJ1WCk5Bwtk3cj3-BPoFSU6264MIzPdcqkllMB-=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(240, 'UD SUMBER LANCAR', 'ChIJ__Xre-e9eS4RD3jelM0WsCE', '8G28+FGG', 'Toko Pertanian', '0813-5912-0882', 'https://www.google.com/maps/place/UD+SUMBER+LANCAR/data=!4m7!3m6!1s0x2e79bde77bebf5ff:0x21b016cd94de780f!8m2!3d-7.6982167!4d111.5165148!16s%2Fg%2F11l5vbfkyy!19sChIJ__Xre-e9eS4RD3jelM0WsCE?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 3 Ulasan', 5, 3, -7.69822, 111.517, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nqOR0QoXrnReDu0uZaLQIgGfwrkHeiWoUOzUSMCZrGsQdKGN1liU6qezymj9Dr6QHyNs1u1hA1Yp5Jb-5ueJzmRLpBhKjsr4QsPCMaNNpml_uaJ0W3vUgxqwpLw2N2Y_PstKnaAlg=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(241, 'Eka Tani', 'ChIJRRAFrkW-eS4Riiey0b1l90Q', 'Jl. Urip Sumoharjo No.38', 'Toko Pertanian', '(0351) 463194', 'https://www.google.com/maps/place/Eka+Tani/data=!4m7!3m6!1s0x2e79be45ae051045:0x44f765bdd1b2278a!8m2!3d-7.6283594!4d111.5095205!16s%2Fg%2F1td8ftnm!19sChIJRRAFrkW-eS4Riiey0b1l90Q?authuser=0&hl=id&rclk=1', NULL, '4,1 bintang 42 Ulasan', 4.1, 42, -7.62836, 111.51, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nr0MQn3dbqpPna2R039IixgQwZrRvIrNORRPWEjU-br9Oc0g-kIwzdLDGaoh2g9CIgHABX8duie8vT2UN4BbSiwufmDCPEdOWCdpL3WDgzcwEj1Mw15LWdceYTrv1RvZeJL64My=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(242, 'TOKO PEDULI TANI', 'ChIJWWkyXPa_eS4RqyU4vhJ8G74', '9FQQ+R9X', 'Toko Pertanian', '', 'https://www.google.com/maps/place/TOKO+PEDULI+TANI/data=!4m7!3m6!1s0x2e79bff65c326959:0xbe1b7c12be3825ab!8m2!3d-7.6103753!4d111.4884757!16s%2Fg%2F11qg64vxy9!19sChIJWWkyXPa_eS4RqyU4vhJ8G74?authuser=0&hl=id&rclk=1', NULL, '', NULL, NULL, -7.61038, 111.488, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4npKnaqmaCmF9cmCPPfDWHuvoZ0XcRT_nR6eNoCE0iQhKxsn4usfmKeErvRCiuwoxQh2SepjSM5njHJ89J1XNTipMZMdh5E02JzBQrLLtDhgJFj4XJD-MdcNUi7zICN-r-T2oSx3eQ=w142-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(243, 'Dunia Tani Madiun', 'ChIJtatO4nG9eS4Rhu9ERgWpaa0', '7FJG+4G6, Jl. Raya Rejosari, RT.32/RW.07', 'Toko Pertanian', '0813-5722-9295', 'https://www.google.com/maps/place/Dunia+Tani+Madiun/data=!4m7!3m6!1s0x2e79bd71e24eabb5:0xad69a9054644ef86!8m2!3d-7.719715!4d111.4762798!16s%2Fg%2F11gn1vg6d3!19sChIJtatO4nG9eS4Rhu9ERgWpaa0?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 2 Ulasan', 5, 2, -7.71972, 111.476, '2025-05-22 22:49:38', 'https://streetviewpixels-pa.googleapis.com/v1/thumbnail?panoid=e6nyVBYMkOIFSdKxDIA_gg&cb_client=search.gws-prod.gps&w=80&h=92&yaw=297.26303&pitch=0&thumbfov=100', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(244, 'Toko Gabah & Pupuk P.Nur', 'ChIJFWz9TCOjeS4R6n1ydO5Y874', '7F6Q+777, RT.27/RW.04', 'Toko Pertanian', '7F6Q+777, RT.27/RW.04', 'https://www.google.com/maps/place/Toko+Gabah+%26+Pupuk+P.Nur/data=!4m7!3m6!1s0x2e79a3234cfd6c15:0xbef358ee74727dea!8m2!3d-7.7393455!4d111.4881784!16s%2Fg%2F11k8491np0!19sChIJFWz9TCOjeS4R6n1ydO5Y874?authuser=0&hl=id&rclk=1', NULL, '', NULL, NULL, -7.73935, 111.488, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4no9Lb3m5DD7gneMCKIx6c5P2buJ7phLyBkzD6Q1EE1giVXEntileNgjBJeYYOpdv1MOjR-_iZyh8YwZoFi1bqPWT1nT0vr-Quk9EPR1iag_2NqlqOv2SHz5VOD-fZdXSu6_kyY=w80-h142-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(245, 'Toko Pertanian Petani Gading Utama', 'ChIJZ48BAbO9eS4RA09twNgjJFA', '7GWJ+JV7, Jl. Diponegoro, RT.16/RW.6', 'Toko Pertanian', '0821-1514-2220', 'https://www.google.com/maps/place/Toko+Pertanian+Petani+Gading+Utama/data=!4m7!3m6!1s0x2e79bdb301018f67:0x502423d8c06d4f03!8m2!3d-7.7034533!4d111.5321573!16s%2Fg%2F11grc0x28h!19sChIJZ48BAbO9eS4RA09twNgjJFA?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 1 Ulasan', 5, 1, -7.70345, 111.532, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nphGjG-oIOPvL9Bfuc0fwIy8oca6jVpMghgbT1RzmxfjC9tjkSTNGSo00_vK58kspULXLPSR8ScqyITCHNiIXMGDEwnFQ6MIQ4Bjw4dRF3QHkkIgx0B9-KDXVJlb3EIZm1rlP8=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(246, 'Jaualan Pupuk Organik', 'ChIJwfcA6zC_eS4RI6QptyBA6jc', 'Jl. Biduri', 'Toko Barang Musiman', '', 'https://www.google.com/maps/place/Jaualan+Pupuk+Organik/data=!4m7!3m6!1s0x2e79bf30eb00f7c1:0x37ea4020b729a423!8m2!3d-7.6293172!4d111.5292224!16s%2Fg%2F11sfqld2b2!19sChIJwfcA6zC_eS4RI6QptyBA6jc?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 1 Ulasan', 5, 1, -7.62932, 111.529, '2025-05-22 22:49:38', 'https://streetviewpixels-pa.googleapis.com/v1/thumbnail?panoid=c1Ixbwj3rb63YqjRFHh9rA&cb_client=search.gws-prod.gps&w=80&h=92&yaw=100.23512&pitch=0&thumbfov=100', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(247, 'Toko Pratama Tani', 'ChIJo262Jr2_eS4RSCqM8cb5L-s', '9FRJ+C52, Jalan Dsn dua, RT.01/RW.01', 'Toko Pertanian', '0812-3497-7293', 'https://www.google.com/maps/place/Toko+Pratama+Tani/data=!4m7!3m6!1s0x2e79bfbd26b66ea3:0xeb2ff9c6f18c2a48!8m2!3d-7.608998!4d111.4803875!16s%2Fg%2F11fb0k3hb8!19sChIJo262Jr2_eS4RSCqM8cb5L-s?authuser=0&hl=id&rclk=1', NULL, '3,0 bintang 2 Ulasan', 3, 2, -7.609, 111.48, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4npNgA6QRI-f0gejKjBbUxWjJztg4HYLgXI5cfjDV6PVQ99cVxUqFVeSx-w6GeaYYkAYPLECkaRrWhMwEjAaoWmhNg81F2A3D8sBTCduq6ReTc8E-qk0Iz9TyRHnlq1tSnP37ep7-w=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(248, 'Daun Mint Madiun \"Ichi hydroponic Store\"', 'ChIJ84scMrm_eS4RKlg8qOMfbY0', 'Jl. Sarimulya No.12 blok B', 'Grosir Sayur dan Buah', '0852-1198-0005', 'https://www.google.com/maps/place/Daun+Mint+Madiun+%22Ichi+hydroponic+Store%22/data=!4m7!3m6!1s0x2e79bfb9321c8bf3:0x8d6d1fe3a83c582a!8m2!3d-7.6109035!4d111.5477807!16s%2Fg%2F11fhrh7590!19sChIJ84scMrm_eS4RKlg8qOMfbY0?authuser=0&hl=id&rclk=1', NULL, '4,9 bintang 107 Ulasan', 4.9, 107, -7.6109, 111.548, '2025-05-22 22:49:38', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4np8mAXOp0Xf9Rsa4ZrCJBBg7GfRXQ4pcPVkF4TWDt6Dmgb1qEyzoyIaGjZz-O3lhOrSBtSoV5XFzux5iCk0n8G8KdARCccvIs9qwkcIOgF0gxpqW4G8LRX-Er2CS-3OJWCj8JDo=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(249, 'Toko Petani Maju Ponorogo', 'ChIJmbIQg4mfeS4Rk_4A63EMKPY', '', 'Toko Pertanian', '0813-3572-0177', 'https://www.google.com/maps/place/Toko+Petani+Maju+Ponorogo/data=!4m7!3m6!1s0x2e799f898310b299:0xf6280c71eb00fe93!8m2!3d-7.8771267!4d111.4725583!16s%2Fg%2F11g9m69p3b!19sChIJmbIQg4mfeS4Rk_4A63EMKPY?authuser=0&hl=id&rclk=1', NULL, '4,5 bintang 67 Ulasan', 4.5, 67, -7.87713, 111.473, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4no1Ttp1lqN8DHz5Y6Wo4c7G24NfoOiO6vwH-apnVDIUEPj7jAWT0pnGm8XndsoPJ9qjHHDqZ8hmRMDfsw24th4RgXLP_QIdSUOKF2jndDA3wYjOexR5dp4YD4J8yWRe8PTn36oI=w80-h106-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(250, 'Toko Pupuk SETYA TANI', 'ChIJkU7nhEYKeS4RYzm-fxy5AT4', '', 'Toko Pertanian', '0813-5732-2770', 'https://www.google.com/maps/place/Toko+Pupuk+SETYA+TANI/data=!4m7!3m6!1s0x2e790a4684e74e91:0x3e01b91c7fbe3963!8m2!3d-7.9269519!4d111.5414565!16s%2Fg%2F11hbr7v3_0!19sChIJkU7nhEYKeS4RYzm-fxy5AT4?authuser=0&hl=id&rclk=1', NULL, '4,5 bintang 17 Ulasan', 4.5, 17, -7.92695, 111.541, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4npUu7wcfmi3c4tezDLIAZDjWyjL8vG5VZId99kAyE-VdHvX0myloP3u6_4IB_KgpPdM3G2RKAYr_hYkrlRBfeW_bj27k2f-FcW1oxJvTTRIDptPkD2cm9_SzNgkT7u2zu9oy_rgqQ=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(251, 'Toko Istana Tani', 'ChIJ0X_GXsh0eS4R5g3lV_erYaE', '', 'Toko Pertanian', '0812-5999-0779', 'https://www.google.com/maps/place/Toko+Istana+Tani/data=!4m7!3m6!1s0x2e7974c85ec67fd1:0xa161abf757e50de6!8m2!3d-7.9644024!4d111.4649197!16s%2Fg%2F1hm1s9s6r!19sChIJ0X_GXsh0eS4R5g3lV_erYaE?authuser=0&hl=id&rclk=1', NULL, '4,2 bintang 129 Ulasan', 4.2, 129, -7.9644, 111.465, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nqmgIIUHcfvLHBlDVtFPIsthEAzDBXFzkYhbGvsGlxfRoe4AtQUYZCW1r5AglZHT9s_WudKD3UVWod6ayQF3-N6c5eKbqFOxrbXn3W-RqzJGUXjWMbtvxIDQLKHjgruAGYttzEXJA=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(252, 'Toko Pertanian Tani Mulia', 'ChIJwcGEznQLeS4Rsm33t3dkQ40', '', 'Toko Pertanian', '0852-3614-2230', 'https://www.google.com/maps/place/Toko+Pertanian+Tani+Mulia/data=!4m7!3m6!1s0x2e790b74ce84c1c1:0x8d436477b7f76db2!8m2!3d-7.9623721!4d111.5188172!16s%2Fg%2F11f3s2rn_0!19sChIJwcGEznQLeS4Rsm33t3dkQ40?authuser=0&hl=id&rclk=1', NULL, '4,8 bintang 14 Ulasan', 4.8, 14, -7.96237, 111.519, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/p/AF1QipNBcuHNgO9aIEG01EukFfh7CPU7UIKEvaaObFJl=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(253, 'Media Tani Toko Sarana Pertanian', 'ChIJY79-vAQLeS4RnfFrnWxFDUU', '', 'Toko Pertanian', '(0352) 312846', 'https://www.google.com/maps/place/Media+Tani+Toko+Sarana+Pertanian/data=!4m7!3m6!1s0x2e790b04bc7ebf63:0x450d456c9d6bf19d!8m2!3d-7.947866!4d111.512153!16s%2Fg%2F11c0qmch83!19sChIJY79-vAQLeS4RnfFrnWxFDUU?authuser=0&hl=id&rclk=1', NULL, '4,1 bintang 21 Ulasan', 4.1, 21, -7.94787, 111.512, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nq-gUw9T8cbVMfiCaaacSzzJF5MOd0QnrZU3q0JDFb2CpPWNEiRD_uyxkKpIlIa1c4MXjic-oxd63O65W6Cdu8GAkShJ51CeyKX13qZfJzeEq6_Idxch-BL8LI7LH1iVHxbLutg=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(254, 'UD Nuansa Tani', 'ChIJ95oJCyufeS4RvqLHInW3HiM', '', 'Toko Pertanian', '0852-3575-7578', 'https://www.google.com/maps/place/UD+Nuansa+Tani/data=!4m7!3m6!1s0x2e799f2b0b099af7:0x231eb77522c7a2be!8m2!3d-7.825691!4d111.4318832!16s%2Fg%2F11f1nlzdk4!19sChIJ95oJCyufeS4RvqLHInW3HiM?authuser=0&hl=id&rclk=1', NULL, '4,7 bintang 47 Ulasan', 4.7, 47, -7.82569, 111.432, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/p/AF1QipMP88_gEHrU7B48NVcXx4TTB_arQwdmM4ab5_y7=w80-h106-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(255, 'Citra Tani', 'ChIJu-UlBlqfeS4R3lQ7G54o0R0', 'Jl. Letjend Suprapto Sukowati No.112', 'Toko Pertanian', '0813-3572-1831', 'https://www.google.com/maps/place/Citra+Tani/data=!4m7!3m6!1s0x2e799f5a0625e5bb:0x1dd1289e1b3b54de!8m2!3d-7.8319835!4d111.4684264!16s%2Fg%2F11gfgpktq6!19sChIJu-UlBlqfeS4R3lQ7G54o0R0?authuser=0&hl=id&rclk=1', NULL, '4,2 bintang 31 Ulasan', 4.2, 31, -7.83198, 111.468, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4no0dfHbicueROesS35279mXe6O9wER3zE4fW5f3Q9ljw8p8LVHWfs7J3GhABdX_TD0DW0wceeGp6FvrcwiBu1kxpsHdUHX52JIBKULb8Q3nSQhPrga2jkAJVoDz-XJI9p8h6Nfm=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(256, 'Toko Pertanian Jago Tani', 'ChIJHXtyixQLeS4RhvFNf4JdetM', 'Jl. Raya Trenggalek - Ponorogo, RT.02/RW.04', 'Toko Pertanian', '0823-3135-7106', 'https://www.google.com/maps/place/Toko+Pertanian+Jago+Tani/data=!4m7!3m6!1s0x2e790b148b727b1d:0xd37a5d827f4df186!8m2!3d-7.9606073!4d111.5036962!16s%2Fg%2F11gfh64n9x!19sChIJHXtyixQLeS4RhvFNf4JdetM?authuser=0&hl=id&rclk=1', NULL, '4,7 bintang 32 Ulasan', 4.7, 32, -7.96061, 111.504, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4npXB-ErLTb1iYuA8KMhVd9e2A_WNxIIpQGcouzFAU8uYWanuOjmP-45_0NeqIvIlRj4A3GfA1iTOLAqZDoyncYJC5frrhOk1wE83CysvYkBSrDw5eAjUxrehSMox18w6kTXvOdmcw=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(257, 'Toko Pupuk N Selepan', 'ChIJk5UZgfmmeS4R8Z86qKEXTYY', '5J37+832', 'Toko Pertanian', '', 'https://www.google.com/maps/place/Toko+Pupuk+N+Selepan/data=!4m7!3m6!1s0x2e79a6f981199593:0x864d17a1a83a9ff1!8m2!3d-7.8467461!4d111.6126394!16s%2Fg%2F11fzz031_l!19sChIJk5UZgfmmeS4R8Z86qKEXTYY?authuser=0&hl=id&rclk=1', NULL, '4,0 bintang 3 Ulasan', 4, 3, -7.84675, 111.613, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4no8WepumQAH9s9iTXJk7tLghbiYpbqs3UoHonD1lHcqi5JoI8gds0le6r1G80ziU4B7Y53qYKEJCYnQuJbmIhJhE5cyniYu0vWKY7X8ouN05Mhf5_kJLIq-lP1cypbdLzsw_t18pA=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(258, 'UD TANI MAKMUR', 'ChIJmy-Xv0yjeS4Ra_ldFNpikpE', '', 'Toko Pertanian', '', 'https://www.google.com/maps/place/UD+TANI+MAKMUR/data=!4m7!3m6!1s0x2e79a34cbf972f9b:0x919262da145df96b!8m2!3d-7.8037133!4d111.5063363!16s%2Fg%2F11jp17gy65!19sChIJmy-Xv0yjeS4Ra_ldFNpikpE?authuser=0&hl=id&rclk=1', NULL, '4,8 bintang 5 Ulasan', 4.8, 5, -7.80371, 111.506, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4noycEtPegrKkzcIo-hauSMJttqnniVIDNFeuxMQCe0oTkmoZNwaaepsYN_ALRU90Bz35FKuiddIY9mepT--3SLCLDGvAy-n-8pEP96aXUFfn3mu_eNOLu0CoeH65QVIxGr7hngibQ=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22');
INSERT INTO `businesses` (`id`, `storeName`, `placeId`, `address`, `category`, `phone`, `googleUrl`, `bizWebsite`, `ratingText`, `stars`, `numberOfReviews`, `latitude`, `longitude`, `scraped_at`, `coverPhoto`, `created_at`, `updated_at`) VALUES
(259, 'Toko Pertanian \"TANI JIWO\"', 'ChIJc1CMxfifeS4R5e5JGrqw6rg', 'Jl. Mangga Jl. Sumberjo', 'Toko Pertanian', '0895-4243-60030', 'https://www.google.com/maps/place/Toko+Pertanian+%22TANI+JIWO%22/data=!4m7!3m6!1s0x2e799ff8c58c5073:0xb8eab0ba1a49eee5!8m2!3d-7.8359199!4d111.4265132!16s%2Fg%2F11l2256czj!19sChIJc1CMxfifeS4R5e5JGrqw6rg?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 1 Ulasan', 5, 1, -7.83592, 111.427, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/p/AF1QipP7zISk9nFIsQ3ssRrW0MJAOCgHBxsHd-AHLn2G=w204-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(260, 'Toko Berkah Tani', 'ChIJyYdmOICZeS4RIRs1Eg0IAFY', '5FH4+HP9, Jl. Terate', 'Toko Pertanian', '', 'https://www.google.com/maps/place/Toko+Berkah+Tani/data=!4m7!3m6!1s0x2e799980386687c9:0x5600080d12351b21!8m2!3d-7.8210874!4d111.4568741!16s%2Fg%2F11f9xks9ff!19sChIJyYdmOICZeS4RIRs1Eg0IAFY?authuser=0&hl=id&rclk=1', NULL, '4,7 bintang 6 Ulasan', 4.7, 6, -7.82109, 111.457, '2025-05-23 00:03:32', 'https://streetviewpixels-pa.googleapis.com/v1/thumbnail?panoid=kzp76jsw2Z6YBQuJyjdTIg&cb_client=search.gws-prod.gps&w=80&h=92&yaw=11.803609&pitch=0&thumbfov=100', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(261, 'Toko Pertanian Andafa Agro Java', 'ChIJJYWssNIKeS4RuFKyXbYJuwQ', '', 'Toko Pertanian', '0813-3354-3226', 'https://www.google.com/maps/place/Toko+Pertanian+Andafa+Agro+Java/data=!4m7!3m6!1s0x2e790ad2b0ac8525:0x4bb09b65db252b8!8m2!3d-7.9346653!4d111.4759097!16s%2Fg%2F11c2p_v3vt!19sChIJJYWssNIKeS4RuFKyXbYJuwQ?authuser=0&hl=id&rclk=1', NULL, '4,0 bintang 7 Ulasan', 4, 7, -7.93467, 111.476, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4noB6WrlzpnkwodTXJ2S_HokouQU5tmol8yRW6dRdjOQzBWyo3RlZMx-NwWRaYbAMmSL_Sn29RP5i-MLXmkY4TjR8ylffcU80q1QVHYVe91z6mvc1Si5C047ePHXesspDdMkdUA5Aw=w80-h106-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(262, 'TOKO PERTANIAN dan HIDROPONIK UD. Agrotek Indonesia', 'ChIJ1erwLMqfeS4Rx74qnYR2dfI', 'Jalan. Yos Sudarso Gang 3B', 'Pemasok peralatan hidrolik', '0822-3286-1055', 'https://www.google.com/maps/place/TOKO+PERTANIAN+dan+HIDROPONIK+UD.+Agrotek+Indonesia/data=!4m7!3m6!1s0x2e799fca2cf0ead5:0xf27576849d2abec7!8m2!3d-7.8844844!4d111.4607982!16s%2Fg%2F11ft5bz0_6!19sChIJ1erwLMqfeS4Rx74qnYR2dfI?authuser=0&hl=id&rclk=1', NULL, '4,8 bintang 20 Ulasan', 4.8, 20, -7.88448, 111.461, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/p/AF1QipO4cXCC-FXuhjqf-itNCHvNYujZonIzXS13QWYE=w80-h106-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(263, 'Toko Pe-i Samudra Tani', 'ChIJC6P8Had0eS4Rf8hQpVbzVfI', '2F85+MPV, Jl. Beringin, RT.04/RW.02', 'Toko Pertanian', '0812-4262-7870', 'https://www.google.com/maps/place/Toko+Pe-i+Samudra+Tani/data=!4m7!3m6!1s0x2e7974a71dfca30b:0xf255f356a550c87f!8m2!3d-7.9832633!4d111.4592841!16s%2Fg%2F11cn0s6slc!19sChIJC6P8Had0eS4Rf8hQpVbzVfI?authuser=0&hl=id&rclk=1', NULL, '4,2 bintang 12 Ulasan', 4.2, 12, -7.98326, 111.459, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4npgWw3TWzWaaQXEP5_nT5cCB8bD03k6fhYAPcPzByNzfLT4NJugkKitfEQtOTK8KnCuRl2fXnHUXifTs4x3unEhbuyOPLIW5SvcSNrnR_PNI8BIO2YcD4OkA5AWeaWJB862xrBWoQ=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(264, 'CV. Sabar Subur', 'ChIJafVH-VOfeS4R-tWx7R6Jj0A', '', 'Toko Pertanian', '(0352) 487589', 'https://www.google.com/maps/place/CV.+Sabar+Subur/data=!4m7!3m6!1s0x2e799f53f947f569:0x408f891eedb1d5fa!8m2!3d-7.8259774!4d111.4690214!16s%2Fg%2F1hm41dysc!19sChIJafVH-VOfeS4R-tWx7R6Jj0A?authuser=0&hl=id&rclk=1', NULL, '4,6 bintang 73 Ulasan', 4.6, 73, -7.82598, 111.469, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nrXKwAlzUM75eKdCLzHpfcf-gcbqECu-3BFZZRw-LGQ5y9OqnPXgC4wYjehugX8LUWXbr40Bgj7com_e6wZEfHawYP5DzHk9xuuVKS7I1xyVH2OIVitKRo9foBn6OaWrHfOEAGM=w80-h106-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(265, 'Kios Pertanian Pondok Tani', 'ChIJO0H0Gs2heS4RCgi9bFbv0NE', '4GW3+5HM', 'Toko Pertanian', '0853-3503-5449', 'https://www.google.com/maps/place/Kios+Pertanian+Pondok+Tani/data=!4m7!3m6!1s0x2e79a1cd1af4413b:0xd1d0ef566cbd080a!8m2!3d-7.8545439!4d111.50391!16s%2Fg%2F11srtxds96!19sChIJO0H0Gs2heS4RCgi9bFbv0NE?authuser=0&hl=id&rclk=1', NULL, '4,6 bintang 13 Ulasan', 4.6, 13, -7.85454, 111.504, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nqz7LUdUGuU6zWRn7tmk-5Cb2fo2OedMaNlNqv9s-SM1l5VieixS0BhGXGumHA8wonYYyAUkWGFQLNn-YU3xZ5uvazuH_la3V9mr_nJJHuTkGif7eusapdJaykChP4xBo01wtvv=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(266, 'TP. Pojok Tani', 'ChIJW181NbwJeS4Ro51xvQrzX9E', 'Jalan Nasional III RT. 1 RW. 2 Kacangan', 'Toko Pertanian', '0812-3089-7645', 'https://www.google.com/maps/place/TP.+Pojok+Tani/data=!4m7!3m6!1s0x2e7909bc35355f5b:0xd15ff30abd719da3!8m2!3d-7.977025!4d111.5752738!16s%2Fg%2F11gl3jp28b!19sChIJW181NbwJeS4Ro51xvQrzX9E?authuser=0&hl=id&rclk=1', NULL, '4,3 bintang 15 Ulasan', 4.3, 15, -7.97703, 111.575, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4np18PQDXE3FeTFQipmUaj73wZs1Z9kKvEuYZJnmJ880hT0M69kWgtO9CHoK0YqPvl5kKVmMy0UVX300T7NbU5fchI4-Ii6bUV9Q_HWtjRA7MkNj3tmtXBW6ebVy3c41y4wpHNfv=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(267, 'Toko Pertanian Jiwa Tani', 'ChIJt4oytiCjeS4RLGICxgRNLYM', '6F8G+4GR, Jl. Karanggayam, RT.04/RW.05', 'Toko Pertanian', '0812-1711-4884', 'https://www.google.com/maps/place/Toko+Pertanian+Jiwa+Tani/data=!4m7!3m6!1s0x2e79a320b6328ab7:0x832d4d04c602622c!8m2!3d-7.7846447!4d111.476263!16s%2Fg%2F11gmfx_mnh!19sChIJt4oytiCjeS4RLGICxgRNLYM?authuser=0&hl=id&rclk=1', NULL, '4,5 bintang 2 Ulasan', 4.5, 2, -7.78464, 111.476, '2025-05-23 00:03:32', 'https://streetviewpixels-pa.googleapis.com/v1/thumbnail?panoid=d7up-0zcL-3YDBtBfedSsw&cb_client=search.gws-prod.gps&w=80&h=92&yaw=199.3256&pitch=0&thumbfov=100', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(268, 'Toko Pertanian Sekar Tani', 'ChIJ447OmvWfeS4RcmqfweSlWtY', '5C29+MWH, Jalan Gajah Mada, Krajan, RT.03/RW.01', 'Toko Pertanian', '0852-2948-2385', 'https://www.google.com/maps/place/Toko+Pertanian+Sekar+Tani/data=!4m7!3m6!1s0x2e799ff59ace8ee3:0xd65aa5e4c19f6a72!8m2!3d-7.8483163!4d111.4198637!16s%2Fg%2F11gmcj1_pf!19sChIJ447OmvWfeS4RcmqfweSlWtY?authuser=0&hl=id&rclk=1', NULL, '4,0 bintang 2 Ulasan', 4, 2, -7.84832, 111.42, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nqbb4ooQCXkCklcZDliiuQ-JZI3hEqTVGkcCKqiuPbgCkZtVWmEzAPBreu-FxWSl0B5l8qa9CseXmJrzKE3RHusjDBZCAYCFr6GhGkBG689csUxpWPZ6su4Q7XWjcOnmNs3nbJWmg=w80-h106-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(269, 'SAN TANI JAYA Toko Pertanian', 'ChIJL5u19HYJeS4R6ge2iNGD3bI', 'Jl. Raya Sooko, RT.04/RW.02', 'Toko', '0852-3546-8655', 'https://www.google.com/maps/place/SAN+TANI+JAYA+Toko+Pertanian/data=!4m7!3m6!1s0x2e790976f4b59b2f:0xb2dd83d188b607ea!8m2!3d-7.9106164!4d111.6469082!16s%2Fg%2F11j0bf7bfx!19sChIJL5u19HYJeS4R6ge2iNGD3bI?authuser=0&hl=id&rclk=1', NULL, '4,8 bintang 11 Ulasan', 4.8, 11, -7.91062, 111.647, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/p/AF1QipNIKWO8awc19jmItep2dl1ImI6dSh5V6l9iJzqC=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(270, 'Toko Pertanian UD AJM', 'ChIJf0niurSheS4RTIOU59WMoNE', 'Jl. Letjend Suprapto No.85a', 'Mal outlet', '0812-3423-5272', 'https://www.google.com/maps/place/Toko+Pertanian+UD+AJM/data=!4m7!3m6!1s0x2e79a1b4bae2497f:0xd1a08cd5e794834c!8m2!3d-7.8590614!4d111.4929993!16s%2Fg%2F11h_66wj5q!19sChIJf0niurSheS4RTIOU59WMoNE?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 1 Ulasan', 5, 1, -7.85906, 111.493, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/p/AF1QipND8lmnVhK3CA81t1XuIdb75B6G0GCWLc3LW0qI=w80-h106-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(271, 'Toko pupuk Subari makmur', 'ChIJF2NLsk2jeS4RiO1pfSiXG5c', 'Jalan Citarum No.RT31 RW 04', 'Pemasok Pupuk', '', 'https://www.google.com/maps/place/Toko+pupuk+Subari+makmur/data=!4m7!3m6!1s0x2e79a34db24b6317:0x971b97287d69ed88!8m2!3d-7.8016097!4d111.4909121!16s%2Fg%2F11stxm36zg!19sChIJF2NLsk2jeS4RiO1pfSiXG5c?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 3 Ulasan', 5, 3, -7.80161, 111.491, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/p/AF1QipM7cXYfCyT76DbO_bnLM67NK-n9IN6IqprQhE02=w80-h106-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(272, 'Toko Pertanian Makmur Abadi', 'ChIJAXdBdXmeeS4RSIid3o85Gn4', 'Jl. Ki Ageng Punuk No.5', 'Toko Pertanian', '0852-3043-3876', 'https://www.google.com/maps/place/Toko+Pertanian+Makmur+Abadi/data=!4m7!3m6!1s0x2e799e7975417701:0x7e1a398fde9d8848!8m2!3d-7.8744572!4d111.3846217!16s%2Fg%2F11d_2m9wnf!19sChIJAXdBdXmeeS4RSIid3o85Gn4?authuser=0&hl=id&rclk=1', NULL, '3,7 bintang 15 Ulasan', 3.7, 15, -7.87446, 111.385, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4noiIG71pGFWBso6jGAHOZuqSAprt9gJWBctjTu2O2a5bQHLrU_GCq0d6ByOdQ0qFyTLDEPOsN7q2ODxGjXtpStmH9wlsx0OOmgKnLWvJ1aFiK5-DdM5_5bOH1u37WxCcyn64pH_=w80-h106-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(273, 'UD. HANDYESA', 'ChIJ6XR6C4aneS4RYPPtZ83dBno', '4J87+R2G, Jalan Raya', 'Toko Pertanian', '0896-1512-6139', 'https://www.google.com/maps/place/UD.+HANDYESA/data=!4m7!3m6!1s0x2e79a7860b7a74e9:0x7a06ddcd67edf360!8m2!3d-7.8829484!4d111.6125805!16s%2Fg%2F11h02k_ynp!19sChIJ6XR6C4aneS4RYPPtZ83dBno?authuser=0&hl=id&rclk=1', NULL, '4,3 bintang 13 Ulasan', 4.3, 13, -7.88295, 111.613, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nrQ8eYg2EwUCIiiEBhJlWiPmH4Sa7wwmuebOJFTQzuAcmSEJslo7xT-Z1lcesvyhOW2I68-iWI4ZZg0x7V-oiWADoBtObl0cMFO2olbd2WQ_BhameLAqqoLBqmXAMXWlR_hFnI=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(274, 'TOKO PERTANIAN KANG TANI', 'ChIJ05wvHeijeS4Rkhd0BDDhiZk', 'Jl. Randualas Jl. Banjarejo 1 No.02, RT.06', 'Toko Pertanian', '0852-3693-0821', 'https://www.google.com/maps/place/TOKO+PERTANIAN+KANG+TANI/data=!4m7!3m6!1s0x2e79a3e81d2f9cd3:0x9989e13004741792!8m2!3d-7.791277!4d111.4943211!16s%2Fg%2F11wp_pzxq1!19sChIJ05wvHeijeS4Rkhd0BDDhiZk?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 1 Ulasan', 5, 1, -7.79128, 111.494, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/p/AF1QipM7HdEmbNWM9z23A7DoiJaTih54YwWJ_-pMtT-S=w80-h106-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(275, 'Toko Pertanian FAST Sambit', 'ChIJ3WSlHIEJeS4RQwIW6A_lFHQ', 'Jl. Raya Trenggalek - Ponorogo', 'Toko Pertanian', '', 'https://www.google.com/maps/place/Toko+Pertanian+FAST+Sambit/data=!4m7!3m6!1s0x2e7909811ca564dd:0x7414e50fe8160243!8m2!3d-7.9615463!4d111.5109051!16s%2Fg%2F11spnj_4hs!19sChIJ3WSlHIEJeS4RQwIW6A_lFHQ?authuser=0&hl=id&rclk=1', NULL, '4,2 bintang 5 Ulasan', 4.2, 5, -7.96155, 111.511, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nr6F8QmJ86WELsdg5J6vZjYyukfRr5pJ7FoM2BND7-j6r3zKtmOhgi4StfD2D2tP5Lz6eck2IdFWpMzQsz3F4VvZe5N5szsJOlAw0cGOILt-p6k0yo5THV0kSBDR96iZoNPwMGH=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(276, 'Toko Sahabat Tani', 'ChIJf909SaifeS4RJ5s0-AvBdWo', 'Jl. Ponorogo - Wonogiri, RT.03/RW.01', 'Toko Pertanian', '', 'https://www.google.com/maps/place/Toko+Sahabat+Tani/data=!4m7!3m6!1s0x2e799fa8493ddd7f:0x6a75c10bf8349b27!8m2!3d-7.8656217!4d111.4370281!16s%2Fg%2F11b7t6zj_v!19sChIJf909SaifeS4RJ5s0-AvBdWo?authuser=0&hl=id&rclk=1', NULL, '4,4 bintang 26 Ulasan', 4.4, 26, -7.86562, 111.437, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4no3kktcKmSveyy7ZNQP4mQpB3T5_A4V3b5YLF_vDGIDBEgXOLZvGfK9WIRLvtOZvbU72KeevGDaJ2_V12uWzapokrIvpTHUr0Lbg4rM64vDKS7wSMB1GeJ6jRpiQSQ2ybKYTnbvRg=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(277, 'Toko Pertanian Tani Makmur', 'ChIJI-NaizabeS4RETY20RqqWPc', '59X7+MP8, Jl. Raya Sampung, RT.05/RW.01', 'Toko Pertanian', '0813-3564-1792', 'https://www.google.com/maps/place/Toko+Pertanian+Tani+Makmur/data=!4m7!3m6!1s0x2e799b368b5ae323:0xf758aa1ad1363611!8m2!3d-7.8008352!4d111.3643225!16s%2Fg%2F11f90d_tcw!19sChIJI-NaizabeS4RETY20RqqWPc?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 1 Ulasan', 5, 1, -7.80084, 111.364, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nrqYgyKdin9w6Fgy2ohPhXfwYmhy3sMq8GgG8ufNwY9HYCeyONN7DG53aYav9JIeASffmTHwsq0ZF8qFf57avt3NVOzIhgXAihnFqb9uXceURlRx5Sv3QhX0ZLYhicArWM1bvmr9w=w80-h106-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(278, 'MULYO JAYA TANI', 'ChIJK_t3aJafeS4RGriSmjgdHE4', '', 'Toko Pertanian', '0838-4575-1220', 'https://www.google.com/maps/place/MULYO+JAYA+TANI/data=!4m7!3m6!1s0x2e799f966877fb2b:0x4e1c1d389a92b81a!8m2!3d-7.8879715!4d111.4102788!16s%2Fg%2F11k3lknx74!19sChIJK_t3aJafeS4RGriSmjgdHE4?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 4 Ulasan', 5, 4, -7.88797, 111.41, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4np-KZyuYTsSMi1G0yjMwZS1xVbv2Sd3JFgzwMXKk9fS0AlQvb3Xp_vlYryDnU5V1qDkLGZ4GrZS8Jd3FhDPb3YTJnH3nZCWb4rsXeC7pHgK3Z7s5Ml5b8ySXwd54GvcQ6gqENfzCaLMHkUM=w80-h106-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(279, 'TOKO PERTANIAN SUMPEL', 'ChIJN3nMwl-deS4R_1O15_8SF3k', '', 'Pusat Perbelanjaan', '0822-8674-5812', 'https://www.google.com/maps/place/TOKO+PERTANIAN+SUMPEL/data=!4m7!3m6!1s0x2e799d5fc2cc7937:0x791712ffe7b553ff!8m2!3d-7.8974231!4d111.36895!16s%2Fg%2F11m8x3x3j1!19sChIJN3nMwl-deS4R_1O15_8SF3k?authuser=0&hl=id&rclk=1', NULL, '4,5 bintang 2 Ulasan', 4.5, 2, -7.89742, 111.369, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/p/AF1QipPN-wkyFkU2a8MlaHJ6opwVO8ovLPmRoMKIba1M=w80-h155-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(280, 'METRO TANI', 'ChIJWW7A76ULeS4RNBQo373zLW4', 'Jl. Desa, RT.3/RW.3', 'Toko Pertanian', '0852-5801-6934', 'https://www.google.com/maps/place/METRO+TANI/data=!4m7!3m6!1s0x2e790ba5efc06e59:0x6e2df3bddf281434!8m2!3d-7.9714392!4d111.5363953!16s%2Fg%2F11g1n0kxqh!19sChIJWW7A76ULeS4RNBQo373zLW4?authuser=0&hl=id&rclk=1', NULL, '4,9 bintang 10 Ulasan', 4.9, 10, -7.97144, 111.536, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4npjYaVUZzDZbiZjtp8CUvj3JrTveLGg0ABjKkubIM38dnpnPofp8YX15cea7SPi8VXO-Gw7hQpiAs7PDuolOHpAh9lhZt6Vxlcwa0msY2YhJr14_kEsZ3nVHd4fDJbUlwfgRJAyDw=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(281, 'Toko Pertanian SIDO SUBUR', 'ChIJM2RyWz-heS4RUCidSI58fQQ', '', 'Toko Pertanian', '0878-3108-9565', 'https://www.google.com/maps/place/Toko+Pertanian+SIDO+SUBUR/data=!4m7!3m6!1s0x2e79a13f5b726433:0x47d7c8e489d2850!8m2!3d-7.8774841!4d111.5085889!16s%2Fg%2F11f9__8fvg!19sChIJM2RyWz-heS4RUCidSI58fQQ?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 3 Ulasan', 5, 3, -7.87748, 111.509, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4notVBn0uuNuchy62cQd04ZtbotGsSL24AjY0BwgQ2gCIaM_k2DW5X0hWqhmDljuHxFArJKUCLS0VHOcZipm9IyUnvGyfDvoTTWiZoHxqNEdAXV4eZOczunBiLqSUc9qKCkmjzn_iQ=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(282, 'Kios Pertanian Sahabat Tani', 'ChIJPRBRdQCdeS4RAtAe_2AqSSE', 'Jl. Pringgondani, RT.1/RW.3', 'Toko Pertanian', '0812-3425-566', 'https://www.google.com/maps/place/Kios+Pertanian+Sahabat+Tani/data=!4m7!3m6!1s0x2e799d007551103d:0x21492a60ff1ed002!8m2!3d-7.8709168!4d111.3320772!16s%2Fg%2F11f4khkxv1!19sChIJPRBRdQCdeS4RAtAe_2AqSSE?authuser=0&hl=id&rclk=1', NULL, '4,8 bintang 4 Ulasan', 4.8, 4, -7.87092, 111.332, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/p/AF1QipM9gj_ekw1N-u9ddSgBpzQ6gZwrVJWdkuGQWECV=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(283, 'Toko Pertanian Sekar Tani', 'ChIJpxzNFC6neS4RcFpqk3A2Qjk', '5J22+CVM', 'Pertanian', '0852-3859-9575', 'https://www.google.com/maps/place/Toko+Pertanian+Sekar+Tani/data=!4m7!3m6!1s0x2e79a72e14cd1ca7:0x39423670936a5a70!8m2!3d-7.8489016!4d111.6021708!16s%2Fg%2F11qyjpk_rf!19sChIJpxzNFC6neS4RcFpqk3A2Qjk?authuser=0&hl=id&rclk=1', NULL, '4,5 bintang 2 Ulasan', 4.5, 2, -7.8489, 111.602, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nosBXs64ljcMgVg-Oto0vqZlvojTS3_d-Q3HFFdu_ZWEWUYnWp_8bzvGVI0AlnKHqAo65tY2_tn-L-jgzhoOX942qsvravXiU4xz_lGeFgYHxnGjqVBGHX3IWqB7EdJzaHeSnhe=w80-h142-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(284, 'TANI MAJU', 'ChIJcTBC4QN1eS4RjBIck6TPdT4', '3F78+47', 'Toko Pertanian', '', 'https://www.google.com/maps/place/TANI+MAJU/data=!4m7!3m6!1s0x2e797503e1423071:0x3e75cfa4931c128c!8m2!3d-7.937195!4d111.4656909!16s%2Fg%2F11pklg4nvm!19sChIJcTBC4QN1eS4RjBIck6TPdT4?authuser=0&hl=id&rclk=1', NULL, '4,8 bintang 4 Ulasan', 4.8, 4, -7.93719, 111.466, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nqJQMWaErfLAvgGitpqPQ9vFViqjYnJM7-M05-oMJH-Jdlcx5beT8PPEbHPp3J9YderHCjw6mlUy9_caEqpIK6JD5RWiHTfxz87ifIXAPJtsj4T4JPGpPj1vVeg1jnAmZfakGXCfg=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(285, 'Toko pertanian OKADATANI', 'ChIJm032DvqfeS4RdqdCi13ek5U', '', 'Toko', '0895-2415-8081', 'https://www.google.com/maps/place/Toko+pertanian+OKADATANI/data=!4m7!3m6!1s0x2e799ffa0ef64d9b:0x9593de5d8b42a776!8m2!3d-7.8482596!4d111.4124579!16s%2Fg%2F11s_xs71xh!19sChIJm032DvqfeS4RdqdCi13ek5U?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 8 Ulasan', 5, 8, -7.84826, 111.412, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/p/AF1QipN6_bcI_SO95PMcCGuiSOVh0kzNn4yJIV5JUAQ2=w80-h106-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(286, 'Toko lancar agro', 'ChIJBw13kCOheS4RcC3mOlCdYq4', 'Jl. Raya Jenangan No.98', 'Toko Pertanian', '0812-4181-8561', 'https://www.google.com/maps/place/Toko+lancar+agro/data=!4m7!3m6!1s0x2e79a12390770d07:0xae629d503ae62d70!8m2!3d-7.8347205!4d111.511264!16s%2Fg%2F11sf19fzcd!19sChIJBw13kCOheS4RcC3mOlCdYq4?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 6 Ulasan', 5, 6, -7.83472, 111.511, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nqF5_x9CrGzeusCjh8plDCmBzqxfXX6FEw7nEttNu9xi58xYau2HKD-D_JyogAaKDgxprbsFrc3u-JJ3Dg52NmsQ_9FXhPUIN1vkMPG0UB2j14D63WEJnoOpdpLBs6H-M8APSUjJQ=w83-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(287, 'UD. Yoga Tani', 'ChIJAeqIYJOYeS4Rz3QaJOwD4Uo', '', 'Toko Pertanian', '0813-3530-1399', 'https://www.google.com/maps/place/UD.+Yoga+Tani/data=!4m7!3m6!1s0x2e7998936088ea01:0x4ae103ec241a74cf!8m2!3d-7.7965302!4d111.4530729!16s%2Fg%2F11f1rcq7k9!19sChIJAeqIYJOYeS4Rz3QaJOwD4Uo?authuser=0&hl=id&rclk=1', NULL, '4,5 bintang 48 Ulasan', 4.5, 48, -7.79653, 111.453, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nqlRUbVlghqL2XcqYxnDjX2fp04o9ab3ZSBa-0QRSAjkssGKaBI7-xpL5dqNQEwVGzk8087znXrw9Z6_yP4ggRk9wHPW75Dy3joC0UNUZ6LhqtnqB4ZqJRLFRw5mrb14jeFeeeJ=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(288, 'Toko Pertanian FAST Madusari Ponorogo', 'ChIJA6u4LgCfeS4RcgwvV1nNLLA', 'Jl. Laksamana Yos Sudarso No.2, RT.1/RW.RW', 'Pertanian', '0823-3029-7199', 'https://www.google.com/maps/place/Toko+Pertanian+FAST+Madusari+Ponorogo/data=!4m7!3m6!1s0x2e799f002eb8ab03:0xb02ccd59572f0c72!8m2!3d-7.8962026!4d111.4620274!16s%2Fg%2F11y91wh9pc!19sChIJA6u4LgCfeS4RcgwvV1nNLLA?authuser=0&hl=id&rclk=1', NULL, '4,7 bintang 3 Ulasan', 4.7, 3, -7.8962, 111.462, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4npGJI75tAyWRo7dF55mj9yYyv6xfMxGO80UrpWJh8wozVvd_MMCjcdFRG3EkVin8XrL09y9M4F4OHH2yuTyfyJ60sfTUZGfFX85_w1mFgs8GrIw-MVX9bfoR_1Iwh3k1ppij4nJ=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(289, 'Toko Pertanian Berkah Tani', 'ChIJPxHxNa8KeS4RVU2qpjH77G8', '3FRP+V6X, Jl. Ki Ageng Kutu, RT.01/RW.01', 'Toko Pertanian', '0823-3714-1499', 'https://www.google.com/maps/place/Toko+Pertanian+Berkah+Tani/data=!4m7!3m6!1s0x2e790aaf35f1113f:0x6fecfb31a6aa4d55!8m2!3d-7.9077722!4d111.4856181!16s%2Fg%2F11hbsxjqdx!19sChIJPxHxNa8KeS4RVU2qpjH77G8?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 3 Ulasan', 5, 3, -7.90777, 111.486, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4npI5GsylNLnXHJ1P3L6SUsx22mR6W1b4Dnwr61FIeO_YcYEFnp9E8BRhYrjaPefOnzvyScVDWJhOOf-EWF_Jgv4NCVT_hDmOm4qC09SVRf4FJy4N3BKUdaHlm6nJzQRfzV0HVHW=w80-h106-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(290, 'Toko Pertanian Lancar Jaya Tani', 'ChIJMRhlytOdeS4RndoQ9gGIkO8', 'Desa Kapuran Kec. Badegan', 'Toko Pertanian', '0823-3517-5172', 'https://www.google.com/maps/place/Toko+Pertanian+Lancar+Jaya+Tani/data=!4m7!3m6!1s0x2e799dd3ca651831:0xef908801f610da9d!8m2!3d-7.8845648!4d111.364454!16s%2Fg%2F11pybxm8cb!19sChIJMRhlytOdeS4RndoQ9gGIkO8?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 1 Ulasan', 5, 1, -7.88456, 111.364, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/p/AF1QipP4_kRymz4wl1jDa0UPT1yvJDqDyV0xuI056jA7=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(291, 'Toko Park Hero', 'ChIJdXr7VuqeeS4RIIqM2IHmyJ0', '5C34+4RC, Jl. Hayam Wuruk, RT.5/RW.2', 'Toko Pertanian', '0852-5981-0840', 'https://www.google.com/maps/place/Toko+Park+Hero/data=!4m7!3m6!1s0x2e799eea56fb7a75:0x9dc8e681d88c8a20!8m2!3d-7.8471982!4d111.4070279!16s%2Fg%2F11g6nk2jr2!19sChIJdXr7VuqeeS4RIIqM2IHmyJ0?authuser=0&hl=id&rclk=1', NULL, '4,5 bintang 57 Ulasan', 4.5, 57, -7.8472, 111.407, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nrFbCB9p5L1YFXOPvA1LJA7KcdNCSwCEi8snHLq5x_a_LbquTIgD0Uy5bg863V4-mvLRr3ezmR_Gqurm65Wmd-sTfMw18Dm4owQvhh95RgNfVl6oWXFf0BDiKq8D-zXPqT_r9Au=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(292, 'Toko Pupuk Pertanian (Pupuk Pembenah Tanah) Rojo Koyo Manunggal', 'ChIJsRGgpgKheS4RDSUcuURrdpc', 'Jl. Tj. No.9B', 'Pemasok Pupuk', '', 'https://www.google.com/maps/place/Toko+Pupuk+Pertanian+%28Pupuk+Pembenah+Tanah%29+Rojo+Koyo+Manunggal/data=!4m7!3m6!1s0x2e79a102a6a011b1:0x97766b44b91c250d!8m2!3d-7.8777904!4d111.4994033!16s%2Fg%2F11t3z_gg_6!19sChIJsRGgpgKheS4RDSUcuURrdpc?authuser=0&hl=id&rclk=1', NULL, '', NULL, NULL, -7.87779, 111.499, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/p/AF1QipODcowCTEtPPzMfAV39DELY7bk-5EnseIHOBrLT=w185-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(293, 'Mulya Tani (Mulyadi)', 'ChIJpVS8eNyZeS4RjMl4JWQ-ipI', '', 'Toko Pertanian', '0812-5977-7018', 'https://www.google.com/maps/place/Mulya+Tani+%28Mulyadi%29/data=!4m7!3m6!1s0x2e7999dc78bc54a5:0x928a3e642578c98c!8m2!3d-7.8231137!4d111.3994744!16s%2Fg%2F11fnbcjvwf!19sChIJpVS8eNyZeS4RjMl4JWQ-ipI?authuser=0&hl=id&rclk=1', NULL, '4,5 bintang 15 Ulasan', 4.5, 15, -7.82311, 111.399, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/p/AF1QipPDSROjQWiQsPOB5MxaWb5pBNEz_AkF7Hg_k4_3=w189-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(294, 'Toko Gogot Tani', 'ChIJNWLRUKineS4RBi3hw8Q5BA0', '', 'Toko Pertanian', '', 'https://www.google.com/maps/place/Toko+Gogot+Tani/data=!4m7!3m6!1s0x2e79a7a850d16235:0xd0439c4c3e12d06!8m2!3d-7.8623739!4d111.6209435!16s%2Fg%2F11f15m1q09!19sChIJNWLRUKineS4RBi3hw8Q5BA0?authuser=0&hl=id&rclk=1', NULL, '4,4 bintang 9 Ulasan', 4.4, 9, -7.86237, 111.621, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nqPMPEuAcjT6AAA5wfr4anEK4n-e7WEw1lSHh10dI-xl2Lbg3gxdLjBNUYHpDimqzl_DY1F9V_qQ2C27ZanRDV2hO6Gxz2BCUb_rkh4HjfVJkawPdPP5uYoxiVqTXK4rnDvkREM_A=w80-h106-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(295, 'Toko Subur Lestari', 'ChIJZ1-KmgGfeS4Ry8Rq6FMLTZI', '4F58+374, Jl. Werkudoro, RT.5/RW.1', 'Toko Pertanian', '', 'https://www.google.com/maps/place/Toko+Subur+Lestari/data=!4m7!3m6!1s0x2e799f019a8a5f67:0x924d0b53e86ac4cb!8m2!3d-7.8923698!4d111.4657106!16s%2Fg%2F11gmfj6rxl!19sChIJZ1-KmgGfeS4Ry8Rq6FMLTZI?authuser=0&hl=id&rclk=1', NULL, '4,0 bintang 3 Ulasan', 4, 3, -7.89237, 111.466, '2025-05-23 00:03:32', 'https://streetviewpixels-pa.googleapis.com/v1/thumbnail?panoid=D8C44gcR0uIPtnPdCjr4kg&cb_client=search.gws-prod.gps&w=80&h=92&yaw=176.67384&pitch=0&thumbfov=100', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(296, 'PUPUK ORGANIK NASA PONOROGO', 'ChIJQ-zruo-jeS4RPD0ZdRQNGuM', 'Dsn.Tenggang RT.03, RT.03/RW.02', 'Toko Pertanian', '0895-6308-00396', 'https://www.google.com/maps/place/PUPUK+ORGANIK+NASA+PONOROGO/data=!4m7!3m6!1s0x2e79a38fbaebec43:0xe31a0d1475193d3c!8m2!3d-7.8061338!4d111.5120803!16s%2Fg%2F11sfjvhdky!19sChIJQ-zruo-jeS4RPD0ZdRQNGuM?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 1 Ulasan', 5, 1, -7.80613, 111.512, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/p/AF1QipPMuebDIBbq6nz9jkDWFoxOYYTJjMwvqLMh_X1y=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(297, 'Toko Berkah Tani', 'ChIJFXJteQqjeS4R24eKwC6NH08', '', 'Toko Pertanian', '0813-1006-3807', 'https://www.google.com/maps/place/Toko+Berkah+Tani/data=!4m7!3m6!1s0x2e79a30a796d7215:0x4f1f8d2ec08a87db!8m2!3d-7.7978467!4d111.5133489!16s%2Fg%2F11gmzbg90p!19sChIJFXJteQqjeS4R24eKwC6NH08?authuser=0&hl=id&rclk=1', NULL, '4,6 bintang 11 Ulasan', 4.6, 11, -7.79785, 111.513, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4noOthc9LAEYp2tUTPrdVatTtFcF34ajMG1o7z1ypPdhxQ2adUB-VO-fxSwXGf6R_GPVO-7Jog2dh5kqO_tp62BLpRia2PeR2t4HVYmJM6gGCIb5yYog_YSUdPNs95-HKNvlMWo=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(298, 'Toko pertanian manthuk.', 'ChIJH_gO1saheS4ROv12AI9CqBM', '5G7W+WM', 'Toko Pertanian', '', 'https://www.google.com/maps/place/Toko+pertanian+manthuk./data=!4m7!3m6!1s0x2e79a1c6d60ef81f:0x13a8428f0076fd3a!8m2!3d-7.8351819!4d111.5466658!16s%2Fg%2F11j_7rj63w!19sChIJH_gO1saheS4ROv12AI9CqBM?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 1 Ulasan', 5, 1, -7.83518, 111.547, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nqvzI1AOTkStLLarjLjCOdhEev8LyHC8TXHbD0aq0jhAgXcTL9Ndi6wTrwfxzy8ak-96niJ37eoAtj7tAi9Zpw_cFI2eU9YE2Q0_J13khceDItTwpUH3chBfln8AtQWQTVCrof0ng=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(299, 'Toko Pertanian SITISA AGRO', 'ChIJ9_EXBwCdeS4RcPUsw_Fsq94', 'Jl. Raya Jambon wetan, RT.04/RW.04', 'Toko Pertanian', '0813-3159-7646', 'https://www.google.com/maps/place/Toko+Pertanian+SITISA+AGRO/data=!4m7!3m6!1s0x2e799d000717f1f7:0xdeab6cf1c32cf570!8m2!3d-7.8912826!4d111.3756057!16s%2Fg%2F11x27kdbb1!19sChIJ9_EXBwCdeS4RcPUsw_Fsq94?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 16 Ulasan', 5, 16, -7.89128, 111.376, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nqUsRi1A2RAonHTwtaylZvon_fIc4ejTg0N8pbaWBLhxV1W_IHu9lTGMEmH3uHQb7BX5uadWq7lJ-EcdS7vPe4J7aZkLX8ZoPGeJuiFz-bbosZZQg8_lWSkS3scD0QS4c2KQVth4w=w80-h106-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(300, 'Toko Pertanian Lancar Tani', 'ChIJZxa0VBygeS4RXs66luGEC3A', '4F6H+468, Jl. Kendal Isodo', 'Toko Pertanian', '0852-3303-8308', 'https://www.google.com/maps/place/Toko+Pertanian+Lancar+Tani/data=!4m7!3m6!1s0x2e79a01c54b41667:0x700b84e196bace5e!8m2!3d-7.8897079!4d111.4780802!16s%2Fg%2F11fr3x_f25!19sChIJZxa0VBygeS4RXs66luGEC3A?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 5 Ulasan', 5, 5, -7.88971, 111.478, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nrQubNTmDGcCMhrQbwjWRRxGrBmZyEWy73xYmwrhZ9A-K3d0Zm2LiOMnEHa2XqoQ-i7zGHupz65hBl1QxYU-v3d9kqg47-OswvRA-Y7Ve_dPkz0e2D-Fhb6RUHNZQzymEfxfCKe=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(301, 'UD.REJO MAKMUR', 'ChIJo7YUZvkLeS4RThYIPkibK70', 'Jl. Menak Agung No.38', 'Toko Pertanian', '0852-3353-0705', 'https://www.google.com/maps/place/UD.REJO+MAKMUR/data=!4m7!3m6!1s0x2e790bf96614b6a3:0xbd2b9b483e08164e!8m2!3d-7.9516637!4d111.515477!16s%2Fg%2F11p10j6_hh!19sChIJo7YUZvkLeS4RThYIPkibK70?authuser=0&hl=id&rclk=1', NULL, '4,8 bintang 6 Ulasan', 4.8, 6, -7.95166, 111.515, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4npM1DJ0hJ6gIkuPEPVzlGWfwRCwkxbsTjBIBjFDXYV6Vm3VstIuiPxLEzDpfUjjfeQF7L9Z7jCawgouCjr0hJ0wd4RS-SOoFw-sow7Ggd9zNA7orJOIt29SVbAjgoVzOrjWuXUK5A=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(302, 'Toko Pelita', 'ChIJY21QFFyeeS4R3IlP5Jk3sfQ', '', 'Toko Pertanian', '0812-3428-2882', 'https://www.google.com/maps/place/Toko+Pelita/data=!4m7!3m6!1s0x2e799e5c14506d63:0xf4b13799e44f89dc!8m2!3d-7.871777!4d111.4083655!16s%2Fg%2F11g7yydxv4!19sChIJY21QFFyeeS4R3IlP5Jk3sfQ?authuser=0&hl=id&rclk=1', NULL, '4,6 bintang 57 Ulasan', 4.6, 57, -7.87178, 111.408, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nr9Wd1ExoQVGZUQp-PZRwT1BXebBubQZvBY1_l5YTsXav0jfp0gDY6YJ87RC3v824N3bNodv08TdAXPxHdsgStAyjpRS3E2jQ_MgCjMjiKKbQE_r_LbeLdtu-imZjz4ZrYCCw4U=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(303, 'DTani Mart', 'ChIJG8WwwpqheS4RU5WW7edy_f4', 'Jl. Syuhada No.37', 'Toko Pertanian', '0812-3392-005', 'https://www.google.com/maps/place/DTani+Mart/data=!4m7!3m6!1s0x2e79a19ac2b0c51b:0xfefd72e7ed969553!8m2!3d-7.8303224!4d111.4656566!16s%2Fg%2F11w3ckzy_w!19sChIJG8WwwpqheS4RU5WW7edy_f4?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 5 Ulasan', 5, 5, -7.83032, 111.466, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nqdMWHkiTyVOEY9c4IvxIyZ3GLx0X5Vvsf8UdtP6n46WuPbeE0T5Ys1M31WuTzkcGHbT1im_ATPxSATqQ1Xk8X8t_Gg7k22gJngSakKEZiZiNs7eY3epM85C0lli9mKEkNBDg=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(304, 'Toko Obat Agro Mandiri', 'ChIJyxoCOC51eS4RYBfjow9vrck', '2CHJ+3FM', 'Toko Pertanian', '(0352) 371406', 'https://www.google.com/maps/place/Toko+Obat+Agro+Mandiri/data=!4m7!3m6!1s0x2e79752e38021acb:0xc9ad6f0fa3e31760!8m2!3d-7.9722805!4d111.4311732!16s%2Fg%2F11g0lld_6h!19sChIJyxoCOC51eS4RYBfjow9vrck?authuser=0&hl=id&rclk=1', NULL, '4,0 bintang 10 Ulasan', 4, 10, -7.97228, 111.431, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4noeZxsfuzYG48x64XO3bpNo1F8V7LPjTvsLLgj81jfV4a9KtcXw2GjtUjL8u8glcN2D9c9_l4G5xdbgM733-K8mJ_t6bQ2mHnqBVGTbmbcgUP3kd8W4QhwTCFqltRmYzc91Ne0L=w162-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(305, 'Toko Pertanian Tani Mulia', 'ChIJp3F3KcSjeS4RbgfJaWP4fn4', 'Jl. Raya Ngebel', 'Toko Pertanian', '', 'https://www.google.com/maps/place/Toko+Pertanian+Tani+Mulia/data=!4m7!3m6!1s0x2e79a3c4297771a7:0x7e7ef86369c9076e!8m2!3d-7.8085857!4d111.5557526!16s%2Fg%2F11h41s6tc7!19sChIJp3F3KcSjeS4RbgfJaWP4fn4?authuser=0&hl=id&rclk=1', NULL, '', NULL, NULL, -7.80859, 111.556, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/p/AF1QipOOZTL-T5VEmU2fTLVXUFCXI8R3FJvY_XfDkv1o=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(306, 'Toko Pertanian \"BERKAH MANDIRI\"', 'ChIJ1zNFRLGfeS4R2Guk2HBj6go', '4C39+27W', 'Toko Pertanian', '0819-4555-7750', 'https://www.google.com/maps/place/Toko+Pertanian+%22BERKAH+MANDIRI%22/data=!4m7!3m6!1s0x2e799fb1444533d7:0xaea6370d8a46bd8!8m2!3d-7.8973805!4d111.4181902!16s%2Fg%2F11kj14x9xg!19sChIJ1zNFRLGfeS4R2Guk2HBj6go?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 1 Ulasan', 5, 1, -7.89738, 111.418, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4noaA9LB9rOXn88cfYkpB-h2Fo7tCDws-wAyJ5Ebm_kqIvknxYuKduap5q_QTRUnLdV3D5YtGa-z9Bt8ASTXkB7nzrZI6AH-wtEJd770ydZZaWtAshzUR48Aiq_DMchIJM7AHB0=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(307, 'TOKO PERTANIAN SRI MUNCUL', 'ChIJ-_x8KfRzeS4Ru1ASTSQJZ5Q', 'XCQ9+57J', 'Toko', '0813-3515-7888', 'https://www.google.com/maps/place/TOKO+PERTANIAN+SRI+MUNCUL/data=!4m7!3m6!1s0x2e7973f4297cfcfb:0x946709244d1250bb!8m2!3d-8.0120342!4d111.4181491!16s%2Fg%2F11sghz7jk5!19sChIJ-_x8KfRzeS4Ru1ASTSQJZ5Q?authuser=0&hl=id&rclk=1', NULL, '4,6 bintang 8 Ulasan', 4.6, 8, -8.01203, 111.418, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4noZA2s0w9h-s8A9vMdpnxPdzmrhPt4OWhDRkGFlwsglLAAIFhnBIRV5Fo6K8RW8MqrXjZT4MgZu9W20JLGqiqfe1whNwIstdODZVhWmUDyrPsNxxL_ceTwkthe-TcAKCX1fC7K9=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(308, 'Toko Pertanian Mekar Jaya', 'ChIJ5R6aAPybeS4RhwKh1WmthO8', '6822+PC7, Jl. Raya Jenangan, RT.3/RW.1', 'Toko', '0813-3564-1441', 'https://www.google.com/maps/place/Toko+Pertanian+Mekar+Jaya/data=!4m7!3m6!1s0x2e799bfc009a1ee5:0xef84ad69d5a10287!8m2!3d-7.7982113!4d111.3010465!16s%2Fg%2F11gl3mwckr!19sChIJ5R6aAPybeS4RhwKh1WmthO8?authuser=0&hl=id&rclk=1', NULL, '4,6 bintang 18 Ulasan', 4.6, 18, -7.79821, 111.301, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4noIaRb8o619MrCL0Bi1LAcq1UzMia4dfUUcgMp5aFj6r_8Odw2cOBSiG545GFGvzWc1MeY6bPTESr3maxwZy5wG8wrhZrWxZyy-j2KktVkzsxHJJK5BrsMGtSrLXNewGd9lWzvCVg=w80-h106-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(309, 'Toko Edi Sucipto \"Cipta Tani\"', 'ChIJBUya1LyZeS4Rj6Mt-OFxqwo', 'Jalan Mlancar RT. 1 RW. 1 Desa Sidorejo', 'Toko Pertanian', '0852-3551-4285', 'https://www.google.com/maps/place/Toko+Edi+Sucipto+%22Cipta+Tani%22/data=!4m7!3m6!1s0x2e7999bcd49a4c05:0xaab71e1f82da38f!8m2!3d-7.8177057!4d111.4060505!16s%2Fg%2F11f3f20c1g!19sChIJBUya1LyZeS4Rj6Mt-OFxqwo?authuser=0&hl=id&rclk=1', NULL, '4,3 bintang 9 Ulasan', 4.3, 9, -7.81771, 111.406, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nqgnhllNFYe2TmWT3t6BhYkBlq8mn38CxVQT-5V6wgv2OSprrlWeQNjM5uLQ3wkqjNSI1bVBq8PzUXH8IZ9tQMFFE-sfFxocLiYlYcnwgUhMIxKx3c9YTivIFmVZFQqaVFEEnwB=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(310, 'TANI MAJU (Pak Yadi)', 'ChIJ0Uq2sU4JeS4RsxsRW4ev95E', 'Unnamed Road', 'Toko Pertanian', '0852-5761-0427', 'https://www.google.com/maps/place/TANI+MAJU+%28Pak+Yadi%29/data=!4m7!3m6!1s0x2e79094eb1b64ad1:0x91f7af875b111bb3!8m2!3d-7.96142!4d111.6214817!16s%2Fg%2F11ghft7n96!19sChIJ0Uq2sU4JeS4RsxsRW4ev95E?authuser=0&hl=id&rclk=1', NULL, '4,3 bintang 6 Ulasan', 4.3, 6, -7.96142, 111.621, '2025-05-23 00:03:32', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nqMajDl8nLhX00PyUrma12ViipUlzfYS0bx1gRTXve5Fj6b1Jixzb31PWFPAOK8fppet00uSnCZ6Y7-__Guqz_cIv2ZqWbkIJJ6-yn3f_XeWAcyqEZLic9y5IGx-AW52UoqVzeeWg=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(311, 'UD. SRI TANI Toko Alat Pertanian dan Pertukangan', 'ChIJfTN_TYKfeS4RuJ6BHMgP9vM', '', 'Toko', '0821-4175-5758', 'https://www.google.com/maps/place/UD.+SRI+TANI+Toko+Alat+Pertanian+dan+Pertukangan/data=!4m7!3m6!1s0x2e799f824d7f337d:0xf3f60fc81c819eb8!8m2!3d-7.8645865!4d111.4679032!16s%2Fg%2F1pzryyk44!19sChIJfTN_TYKfeS4RuJ6BHMgP9vM?authuser=0&hl=id&rclk=1', NULL, '4,5 bintang 10 Ulasan', 4.5, 10, -7.86459, 111.468, '2025-05-23 00:03:33', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4no2J-EScyswDbGhhmwwvW7jFUN9kckfGgoIHSSYP1WZOT2dOlQMKsosyUDIKOFNUfAyuf0xGyF0HKp51pILVw5drB0bmf5q5dB4QCzJ66wDDcKMkMPGkWQxMWhIlOiBS7QF8zk8=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(312, 'TOKO PERTANIAN PARK EKO', 'ChIJk-SE8FF1eS4ROCcPjGdWlMs', 'DEPAN LAPANGAN', 'Toko Pertanian', '0812-2221-847', 'https://www.google.com/maps/place/TOKO+PERTANIAN+PARK+EKO/data=!4m7!3m6!1s0x2e797551f084e493:0xcb9456678c0f2738!8m2!3d-7.9453245!4d111.4312852!16s%2Fg%2F11nftggyvj!19sChIJk-SE8FF1eS4ROCcPjGdWlMs?authuser=0&hl=id&rclk=1', NULL, '4,8 bintang 6 Ulasan', 4.8, 6, -7.94532, 111.431, '2025-05-23 00:03:33', 'https://lh3.googleusercontent.com/p/AF1QipMdTdtQu242odjRlPKuwyVl9uFxt36d3jpMjiTx=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(313, 'Toko pertanian harapan tani', 'ChIJeca5XwCfeS4RKGv0nkHS0fg', '4FM5+X8Q, Jl. Trunojoyo', 'Toko', '', 'https://www.google.com/maps/place/Toko+pertanian+harapan+tani/data=!4m7!3m6!1s0x2e799f005fb9c679:0xf8d1d2419ef46b28!8m2!3d-7.8650494!4d111.4583608!16s%2Fg%2F11vrzx2n3n!19sChIJeca5XwCfeS4RKGv0nkHS0fg?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 1 Ulasan', 5, 1, -7.86505, 111.458, '2025-05-23 00:03:33', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nolQg9_T_Xbio7KoLvagGL3f1yVYhRt5CqBFum-zo4BURHyQQdV7V8Zgj86jU6j6Nd4xO_xmICHcvpy_WmTSIiP9Gl_8337S8Z9KcRBeXvw3unrl4uynn8_YS2tsGkaN8aHZLY6=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(314, 'Toko Pertanian Panggih Tani 2', 'ChIJ9YCvcLWheS4REYdtCdqSatw', 'Dukuh Krajan 1, RT.02/RW.03', 'Toko Pertanian', '', 'https://www.google.com/maps/place/Toko+Pertanian+Panggih+Tani+2/data=!4m7!3m6!1s0x2e79a1b570af80f5:0xdc6a92da096d8711!8m2!3d-7.84111!4d111.5152654!16s%2Fg%2F11n0mrxfz3!19sChIJ9YCvcLWheS4REYdtCdqSatw?authuser=0&hl=id&rclk=1', NULL, '4,5 bintang 2 Ulasan', 4.5, 2, -7.84111, 111.515, '2025-05-23 00:03:33', 'https://lh3.googleusercontent.com/p/AF1QipOvsqsvPWV9xcD-cXO0fZYHHxaDbH2YLDsB3fB1=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(315, 'Trijaya Tani', 'ChIJ54ebC4CheS4Rk1TzlBnoFcE', 'Dkh : DESAN Rt/Rw : 01/05 PINTU, JENANGAN', 'Toko Pertanian', '0812-3357-8009', 'https://www.google.com/maps/place/Trijaya+Tani/data=!4m7!3m6!1s0x2e79a1800b9b87e7:0xc115e81994f35493!8m2!3d-7.8192577!4d111.5215118!16s%2Fg%2F11c2j1jzhj!19sChIJ54ebC4CheS4Rk1TzlBnoFcE?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 9 Ulasan', 5, 9, -7.81926, 111.522, '2025-05-23 00:03:33', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4npoXebJGcwDNLgxhdAUKp8jICHpxsKtfur1KjDf0JKp4yL-ooGk6cFjWA7lV7_-tuC1xiTmRkNb5PcUlhAJcfGeVtJ4ADrrM5WpBxYLhVi2wrRNLDdV0wdwkvKr1CZMJ-QAbSse7Q=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(316, 'Prima Tani', 'ChIJh1A0K52feS4RnVFiOPjX-Dk', '', 'Toko Pertanian', '(0352) 481303', 'https://www.google.com/maps/place/Prima+Tani/data=!4m7!3m6!1s0x2e799f9d2b345087:0x39f8d7f83862519d!8m2!3d-7.8651843!4d111.4630541!16s%2Fg%2F11bc7r75kx!19sChIJh1A0K52feS4RnVFiOPjX-Dk?authuser=0&hl=id&rclk=1', NULL, '3,9 bintang 19 Ulasan', 3.9, 19, -7.86518, 111.463, '2025-05-23 00:03:33', '//lh6.googleusercontent.com/4NfuRTkBX8NRsN7eOhMZmK4OZIQIVepJG8Oq8NWle3o0Uz62OtdJlt6AOVSjW64=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(317, '\"Toko Pertanian\"', 'ChIJdwZLtjCieS4RWk3FgX4eWgI', 'Jl. Puspita Jaya', 'Pasar', '', 'https://www.google.com/maps/place/%22Toko+Pertanian%22/data=!4m7!3m6!1s0x2e79a230b64b0677:0x25a1e7e81c54d5a!8m2!3d-7.8042072!4d111.5124408!16s%2Fg%2F11g9q1fskj!19sChIJdwZLtjCieS4RWk3FgX4eWgI?authuser=0&hl=id&rclk=1', NULL, '3,0 bintang 1 Ulasan', 3, 1, -7.80421, 111.512, '2025-05-23 00:03:33', 'https://lh3.googleusercontent.com/p/AF1QipO-EU-QivJz4ltRmocxHcmb3ALpcNIaFiaiCSOh=w80-h106-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(318, 'Toko Pe-i UD. Mitra Tani 2', 'ChIJd02zDJ2heS4RhbGJRT75Zfc', 'Jalan Raya', 'Pemasok Peralatan Pertanian', '', 'https://www.google.com/maps/place/Toko+Pe-i+UD.+Mitra+Tani+2/data=!4m7!3m6!1s0x2e79a19d0cb34d77:0xf765f93e4589b185!8m2!3d-7.8310054!4d111.5214905!16s%2Fg%2F11dyrc7cg7!19sChIJd02zDJ2heS4RhbGJRT75Zfc?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 1 Ulasan', 5, 1, -7.83101, 111.521, '2025-05-23 00:03:33', 'https://lh3.googleusercontent.com/p/AF1QipPf_ZVYIs_zSUcX4SC1YAQh-uP_jgTgj9ldWRh-=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(319, 'Toko Pertanian Boyadi Bogo', 'ChIJmc9zV6KdeS4RtPSwBdpyEyY', '486R+W9V', 'Toko Pertanian', '', 'https://www.google.com/maps/place/Toko+Pertanian+Boyadi+Bogo/data=!4m7!3m6!1s0x2e799da25773cf99:0x261372da05b0f4b4!8m2!3d-7.8876374!4d111.3409216!16s%2Fg%2F11gd1vzvzt!19sChIJmc9zV6KdeS4RtPSwBdpyEyY?authuser=0&hl=id&rclk=1', NULL, '4,4 bintang 7 Ulasan', 4.4, 7, -7.88764, 111.341, '2025-05-23 00:03:33', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4npcndkLuwUilVoM9MCOzgRgXFCY3V0ekTYZkdP6M4Z7h99Jbljl6mIa5bsiDxzb-8i86-xmLKfkkxRJqWKFHySrOAh1pmAkwJ6v1M3k8Uaa89c9Kra_2WUt9RYewU1FGCPNe9c=w92-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(320, 'Toko Garda Tani', 'ChIJc9vPsRGfeS4RGtPEraZp6Xs', 'Jl. Dusun, Jalan Ringin Putih, RT.1/RW.1', 'Toko Pertanian', '0812-5972-5501', 'https://www.google.com/maps/place/Toko+Garda+Tani/data=!4m7!3m6!1s0x2e799f11b1cfdb73:0x7be969a6adc4d31a!8m2!3d-7.8532128!4d111.3865002!16s%2Fg%2F11g3hrz8w3!19sChIJc9vPsRGfeS4RGtPEraZp6Xs?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 3 Ulasan', 5, 3, -7.85321, 111.386, '2025-05-23 00:03:33', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nopfTlmbWSq1ymjkl9MYJisrZPkksUs0stPW5c-9ZrglNbpn3xurPTONYQWPtxSpxEVs6bzZg5B3fb74umuowZmEMMKVeyUDWmCWSPHPJNVHClZLorQr13W53voRsq9TCl0UjaZ=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(321, 'Toko Pertanian Ud Mitra Tani Makmur', 'ChIJ2xGnTD1zeS4RD72Xr7N_jtw', '', 'Toko Pertanian', '', 'https://www.google.com/maps/place/Toko+Pertanian+Ud+Mitra+Tani+Makmur/data=!4m7!3m6!1s0x2e79733d4ca711db:0xdc8e7fb3af97bd0f!8m2!3d-8.0169009!4d111.452547!16s%2Fg%2F11ddwv_4g9!19sChIJ2xGnTD1zeS4RD72Xr7N_jtw?authuser=0&hl=id&rclk=1', NULL, '4,5 bintang 4 Ulasan', 4.5, 4, -8.0169, 111.453, '2025-05-23 00:03:33', 'https://streetviewpixels-pa.googleapis.com/v1/thumbnail?panoid=G-AebXMcnfJD5wKYrUwh4A&cb_client=search.gws-prod.gps&w=80&h=92&yaw=282.94614&pitch=0&thumbfov=100', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(322, 'Sahabat Tani', 'ChIJAwEnApxzeS4Rl-2Ks9e9dM8', 'Jl. Laksamana Yos Sudarso No.1, RT.2/RW.RW', 'Toko Pertanian', '0812-5962-8603', 'https://www.google.com/maps/place/Sahabat+Tani/data=!4m7!3m6!1s0x2e79739c02270103:0xcf74bdd7b38aed97!8m2!3d-8.0030646!4d111.4220192!16s%2Fg%2F11c4y8065k!19sChIJAwEnApxzeS4Rl-2Ks9e9dM8?authuser=0&hl=id&rclk=1', NULL, '4,0 bintang 5 Ulasan', 4, 5, -8.00306, 111.422, '2025-05-23 00:03:33', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4np6kgFH1UksmHNOpq3S_tnGCmN8LddO6bq_ck-X-mq79F7Y52KrNnASocWZviwQV3e-05_GHApuRm-ZZ_wb1l10v6JyfS_tTu2KdwyyNU24jLzBVakWbrePGTy5jinAMyBSQpc=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(323, 'Toko pertanian Tani Ku', 'ChIJy1YsYEGdeS4RnV5NkLrfcH4', '', 'Pertanian', '', 'https://www.google.com/maps/place/Toko+pertanian+Tani+Ku/data=!4m7!3m6!1s0x2e799d41602c56cb:0x7e70dfba904d5e9d!8m2!3d-7.8530124!4d111.3611652!16s%2Fg%2F11qstf695n!19sChIJy1YsYEGdeS4RnV5NkLrfcH4?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 1 Ulasan', 5, 1, -7.85301, 111.361, '2025-05-23 00:03:33', 'https://lh3.googleusercontent.com/p/AF1QipMUoctLNtFqOed2ZK2PQdLuVPOQfmd3OMqV-Wkp=w80-h108-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(324, '87', 'ChIJMRIXHGqheS4R_JO09ASr-0c', '', 'Toko', '', 'https://www.google.com/maps/place/87/data=!4m7!3m6!1s0x2e79a16a1c171231:0x47fbab04f4b493fc!8m2!3d-7.820149!4d111.5422472!16s%2Fg%2F11lrf2zw1c!19sChIJMRIXHGqheS4R_JO09ASr-0c?authuser=0&hl=id&rclk=1', NULL, '4,8 bintang 21 Ulasan', 4.8, 21, -7.82015, 111.542, '2025-05-23 00:03:33', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4np7OVM0HzInnRaJu1nfv2UFgG9cRxf4xOG0olFZAYHe6U2n0CvPVPkKWf7mZRpsT_WQPweRhTAehdxO7Pt6YpghS3ROTWBAo6KmJ5oc6T-W0PHWphIv7ARCcHbclFqKI3SE2EfBPQ=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(325, 'Gana Makmur TK, Ponorogo', 'ChIJPy5PJsCfeS4R7loZXGzcyd0', '5C8Q+7RV, Jl. Diponegoro', 'Toko Pertanian', '5C8Q+7RV, Jl. Diponegoro', 'https://www.google.com/maps/place/Gana+Makmur+TK,+Ponorogo/data=!4m7!3m6!1s0x2e799fc0264f2e3f:0xddc9dc6c5c195aee!8m2!3d-7.8342561!4d111.4395615!16s%2Fg%2F11nn31m38z!19sChIJPy5PJsCfeS4R7loZXGzcyd0?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 8 Ulasan', 5, 8, -7.83426, 111.44, '2025-05-23 00:03:33', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nrxurra3ZQ4O_ilefxVMt1STrGovllcn6i4ZesAtD3mOdhkCj6f4tLKZcUIpgJH58soS-hV46XQ2yQSqZH18u8Gk1tvMKL-wIRv8xtJg_ZyezQgYxGeZIum3p5oUv77rRZ7ZMA=w80-h142-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(326, 'Ortani', 'ChIJ6-0jVO6feS4RjFwn1EF1vkw', 'Jl. M. Thamrin No.61', 'Pertanian', '0813-5950-5757', 'https://www.google.com/maps/place/Ortani/data=!4m7!3m6!1s0x2e799fee5423edeb:0x4cbe7541d4275c8c!8m2!3d-7.8658583!4d111.472536!16s%2Fg%2F11fwjrlkfg!19sChIJ6-0jVO6feS4RjFwn1EF1vkw?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 22 Ulasan', 5, 22, -7.86586, 111.473, '2025-05-23 00:03:33', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4noWYUCX7iwKZVQRZpC8-Xt9LI4y3blcdASd0xbcmr6MO8896Sxf71Vza8oqwk36ntQvSVoLuL56JKaDXw-O2Ib2NcNuf9uuwvXXb4s76Gpd8-3QXb9PU10vy6DJFpjABBC5tyo=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(327, 'Agro kemuning', 'ChIJr8ALGQALeS4Rx_MZS8A2iA4', '3G4H+PMG', 'Toko Pertanian', '', 'https://www.google.com/maps/place/Agro+kemuning/data=!4m7!3m6!1s0x2e790b00190bc0af:0xe8836c04b19f3c7!8m2!3d-7.9431963!4d111.5291885!16s%2Fg%2F11lcsh478w!19sChIJr8ALGQALeS4Rx_MZS8A2iA4?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 4 Ulasan', 5, 4, -7.9432, 111.529, '2025-05-23 00:03:33', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nr5UMsyzuirTDtoHv0FbNZspgfeanQKN39Nvkjs7HuMHNh3ypJY1alzb7BwgmfHcFh-GEnUHK4RH744c7iKYbWRC64Z1jihkuIFlRE6OBonCE3SVph8HLgpMOPJB_CKdFav5PsI=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(328, 'UD. Hikmah Tani', 'ChIJqdzYeZ-heS4RfnOyTg9-f9o', '4FHR+HXQ, Jl. Ir. H Juanda, RT.03/RW.02', 'Toko Pertanian', '0877-5871-9111', 'https://www.google.com/maps/place/UD.+Hikmah+Tani/data=!4m7!3m6!1s0x2e79a19f79d8dca9:0xda7f7e0f4eb2737e!8m2!3d-7.8710398!4d111.492494!16s%2Fg%2F11gy1k5v4j!19sChIJqdzYeZ-heS4RfnOyTg9-f9o?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 2 Ulasan', 5, 2, -7.87104, 111.492, '2025-05-23 00:03:33', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nqIiKECRxeewNDBubxu7aeIlndrkzQtteh1z3q4p6zkb90_KW26CBR0HimW8SA3eA8DiQR-AsrOthaAW02M8P7lDAIQT5r7qBWqf4ormzsyDU5LbCBL-Boosj5zHvjirQmOw5gm=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(329, 'Toko pupuk dan pestisida', 'ChIJo_QwDVmheS4RBLiGPtYQbs0', '4G82+8F8', 'Toko', '', 'https://www.google.com/maps/place/Toko+pupuk+dan+pestisida/data=!4m7!3m6!1s0x2e79a1590d30f4a3:0xcd6e10d63e86b804!8m2!3d-7.8842197!4d111.5012185!16s%2Fg%2F11vj9w3p7j!19sChIJo_QwDVmheS4RBLiGPtYQbs0?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 1 Ulasan', 5, 1, -7.88422, 111.501, '2025-05-23 00:03:33', 'https://streetviewpixels-pa.googleapis.com/v1/thumbnail?panoid=eBhM-VKYXd7OP_KzRguSYg&cb_client=search.gws-prod.gps&w=80&h=92&yaw=191.18213&pitch=0&thumbfov=100', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(330, 'UD. SIDO MAKMUR toko obat pertanian', 'ChIJqToxSgALeS4RNZGG7QCjkDM', '2GX5+RC2', 'Toko', '0813-3566-6548', 'https://www.google.com/maps/place/UD.+SIDO+MAKMUR+toko+obat+pertanian/data=!4m7!3m6!1s0x2e790b004a313aa9:0x3390a300ed869135!8m2!3d-7.950479!4d111.5085265!16s%2Fg%2F11y2m179y_!19sChIJqToxSgALeS4RNZGG7QCjkDM?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 1 Ulasan', 5, 1, -7.95048, 111.509, '2025-05-23 00:03:33', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nq3hf0x79_oDD2a_1LJiHIc9XWd71pZ0PmDILhXudgNDRJE4Th_a5Sh5jkce7iHTS5MZT59UPB4GEsLUB1P6Si6idbW4Xqc4puiRDpshs2f0K0RufnqTr-rF_o9mChZp1hZkWE=w80-h142-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(331, 'HANA TANI', 'ChIJTSItuE-ceS4R5O-tJgIUrJw', '', 'Toko', '0821-3676-6696', 'https://www.google.com/maps/place/HANA+TANI/data=!4m7!3m6!1s0x2e799c4fb82d224d:0x9cac140226adefe4!8m2!3d-7.8604738!4d111.3457966!16s%2Fg%2F11hcj09104!19sChIJTSItuE-ceS4R5O-tJgIUrJw?authuser=0&hl=id&rclk=1', NULL, '4,8 bintang 9 Ulasan', 4.8, 9, -7.86047, 111.346, '2025-05-23 00:03:33', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nqu3UfbEjWM07ZcsFZ3ao0akz8ZU5tRAyax_vIapir258jOKz0sKcm10JGI3MymL9B2xdW08oRItoegB7r7oEYPcCO0jeYWvUQQqKkVO9kyanNAw_IVlYjGFmoQOHMH9KhABzIt=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(332, 'SARI TANI', 'ChIJT__oXLqheS4RboeoZJGgLBI', 'Jl. Margomulyo No.10', 'Toko Pertanian', '0895-3529-32323', 'https://www.google.com/maps/place/SARI+TANI/data=!4m7!3m6!1s0x2e79a1ba5ce8ff4f:0x122ca09164a8876e!8m2!3d-7.8484735!4d111.5131087!16s%2Fg%2F11jz_n73nn!19sChIJT__oXLqheS4RboeoZJGgLBI?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 2 Ulasan', 5, 2, -7.84847, 111.513, '2025-05-23 00:03:33', 'https://lh3.googleusercontent.com/p/AF1QipNm6-LlZsiadW_f9HV1zYpXoTPUPJYUAZKS8XTd=w194-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(333, 'Toko pertanian berkah makmur', 'ChIJ52fTRPqheS4R_a0VxJ0oeAQ', '4FHX+RHQ, Jl. Halim Perdana Kusuma', 'Toko', '', 'https://www.google.com/maps/place/Toko+pertanian+berkah+makmur/data=!4m7!3m6!1s0x2e79a1fa44d367e7:0x478289dc415adfd!8m2!3d-7.8704113!4d111.4989743!16s%2Fg%2F11sq5lnv2c!19sChIJ52fTRPqheS4R_a0VxJ0oeAQ?authuser=0&hl=id&rclk=1', NULL, '', NULL, NULL, -7.87041, 111.499, '2025-05-23 00:03:33', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nrS_0T27qoADlx0A9Tgzl30Xne0re6t8Ksf-ngRDano-wPyjDlixXs140eEFCWGDSMSvEpSbcO5EoJV4_4rnGWcYKXP_BI2C2Jj3G43aayXGkfx2FpgcxDstyeIWvyVGUnIAEY7Kw=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(334, 'Toko Pertanian \'\' POKER \'\'', 'ChIJGRa-ibKdeS4RlmjQi9tkvrw', 'Jl. Joko Tingkir No.16', 'Toko Pertanian', '0857-3681-6031', 'https://www.google.com/maps/place/Toko+Pertanian+%27%27+POKER+%27%27/data=!4m7!3m6!1s0x2e799db289be1619:0xbcbe64db8bd06896!8m2!3d-7.9047661!4d111.371233!16s%2Fg%2F11ht60sd0q!19sChIJGRa-ibKdeS4RlmjQi9tkvrw?authuser=0&hl=id&rclk=1', NULL, '', NULL, NULL, -7.90477, 111.371, '2025-05-23 00:03:33', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4norYS3vDTjsyaOvQrfQBB4lv7UMo4VOF1HELUVHw4ryD7C7ExKzP0wsgRhK9yYte_z3JXVt8WPqWIspk_ghDeHUWXgyqAJzNN6eSUnHSTdEDsPnfhUAYWcTYxyUZsDOceAgm9yI=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(335, 'Toko pertanian,Sido mulyo', 'ChIJV73VnbmheS4RmIav7gUm4R4', 'Dukuh pramben, RT.01/RW.02', 'Toko Obat', '0823-2535-0030', 'https://www.google.com/maps/place/Toko+pertanian,Sido+mulyo/data=!4m7!3m6!1s0x2e79a1b99dd5bd57:0x1ee12605eeaf8698!8m2!3d-7.8791504!4d111.5132481!16s%2Fg%2F11tk6xp307!19sChIJV73VnbmheS4RmIav7gUm4R4?authuser=0&hl=id&rclk=1', NULL, '', NULL, NULL, -7.87915, 111.513, '2025-05-23 00:03:33', 'https://lh3.googleusercontent.com/p/AF1QipOXkTAvSMyxQUv_yg4OZjLmKz-69teInKpgsI6X=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(336, 'Toko Pertanian & Distibutor Pupuk Jago Subur', 'ChIJjdEPqGxLeC4RbxeG0P_Yszw', '', 'Toko Pertanian', '0857-0607-2963', 'https://www.google.com/maps/place/Toko+Pertanian+%26+Distibutor+Pupuk+Jago+Subur/data=!4m7!3m6!1s0x2e784b6ca80fd18d:0x3cb3d8ffd086176f!8m2!3d-7.6160094!4d111.8867983!16s%2Fg%2F1hm2jx652!19sChIJjdEPqGxLeC4RbxeG0P_Yszw?authuser=0&hl=id&rclk=1', NULL, '4,3 bintang 42 Ulasan', 4.3, 42, -7.61601, 111.887, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4npK9v5jCpOU38Tbv4uIY3AR5OHQybeFxTfcXZNqtNTsjyKX_bjmoYXga69Al3Qb0x3TwhoGYa3LtPOdcIH250hjvJ0Aws9bVQ_wCkVrwGYWI4oVp1n_rIJQtTEV0DOAU2PZ5g4=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22');
INSERT INTO `businesses` (`id`, `storeName`, `placeId`, `address`, `category`, `phone`, `googleUrl`, `bizWebsite`, `ratingText`, `stars`, `numberOfReviews`, `latitude`, `longitude`, `scraped_at`, `coverPhoto`, `created_at`, `updated_at`) VALUES
(337, 'Toko Sumber Rejeki', 'ChIJxUKCQm1LeC4Rx7rx-eubRPU', 'Jl. Letjen Suprapto No.106', 'Toko Pertanian', '0822-4448-8337', 'https://www.google.com/maps/place/Toko+Sumber+Rejeki/data=!4m7!3m6!1s0x2e784b6d428242c5:0xf5449bebf9f1bac7!8m2!3d-7.6165605!4d111.8917205!16s%2Fg%2F11gcdq11zx!19sChIJxUKCQm1LeC4Rx7rx-eubRPU?authuser=0&hl=id&rclk=1', NULL, '4,9 bintang 94 Ulasan', 4.9, 94, -7.61656, 111.892, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/p/AF1QipOqECz68ggETDkhb_2Wi9REVVqY1-vWpSVr1Xrm=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(338, 'Istana Tani Nganjuk', 'ChIJVVVVVchLeC4R8DHhHLRhC4U', 'Jl. Panglima Sudirman No.48', 'Toko Pertanian', '0813-5746-3072', 'https://www.google.com/maps/place/Istana+Tani+Nganjuk/data=!4m7!3m6!1s0x2e784bc855555555:0x850b61b41ce131f0!8m2!3d-7.6014923!4d111.9293574!16s%2Fg%2F11ckqnbd67!19sChIJVVVVVchLeC4R8DHhHLRhC4U?authuser=0&hl=id&rclk=1', NULL, '4,4 bintang 49 Ulasan', 4.4, 49, -7.60149, 111.929, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4noKVrJjp4S-sGCd4o3-75xh-p45bbjl5Pze3oajEB0dtqcSw6SLvrbHUmF0KmVzmwKVrqHMMYhG5IcS0-XDo7xC-8dPgKToVWDazvzRcDYvBNLYBcwgeRKgXK69DpLogO7VHz4lNQ=w184-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(339, 'TOKO PERTANIAN \"NYOTO MANDHI\"', 'ChIJeykZ7Uy1eS4RuXQ4-qjztYI', 'CVH3+XW4, Jalan Mayor Purwadi, RT.07/RW.02', 'Toko Pertanian', '0823-3485-5815', 'https://www.google.com/maps/place/TOKO+PERTANIAN+%22NYOTO+MANDHI%22/data=!4m7!3m6!1s0x2e79b54ced19297b:0x82b5f3a8fa3874b9!8m2!3d-7.5701112!4d111.854838!16s%2Fg%2F11g02xfxcx!19sChIJeykZ7Uy1eS4RuXQ4-qjztYI?authuser=0&hl=id&rclk=1', NULL, '4,4 bintang 25 Ulasan', 4.4, 25, -7.57011, 111.855, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nqCcSIN4x5nugOsrbNRJi4qwt5nJi0quFCwKtfzlrcpqBt08EQ1wUehdwJXTmRtX3PiPfQsGWUJCORBr3bf-wbopazPlfbRalGSKy4bB-t9Ptfui5YrxtXOD6B7Jv2CytZbEOuCig=w80-h106-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(340, 'Toko Pertanian Sahabat Tani', 'ChIJE-PI7FVPeC4RLdzVfnAqUJg', '', 'Toko Pertanian', '0822-1329-3200', 'https://www.google.com/maps/place/Toko+Pertanian+Sahabat+Tani/data=!4m7!3m6!1s0x2e784f55ecc8e313:0x98502a707ed5dc2d!8m2!3d-7.6585489!4d112.012353!16s%2Fg%2F11f661wh1q!19sChIJE-PI7FVPeC4RLdzVfnAqUJg?authuser=0&hl=id&rclk=1', NULL, '4,7 bintang 36 Ulasan', 4.7, 36, -7.65855, 112.012, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/p/AF1QipPBikgRtKMCjI_n0A6HA_ZUgJrEzWnBDO6kJ60A=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(341, 'Toko Pertanian Sumber Tani', 'ChIJVZm-XDpPeC4RXNwlVcOchdU', 'Jl. Prambon-Tanom No.16', 'Toko Pertanian', '0813-7421-1591', 'https://www.google.com/maps/place/Toko+Pertanian+Sumber+Tani/data=!4m7!3m6!1s0x2e784f3a5cbe9955:0xd5859cc35525dc5c!8m2!3d-7.6408919!4d112.0154992!16s%2Fg%2F11g5_4wh0f!19sChIJVZm-XDpPeC4RXNwlVcOchdU?authuser=0&hl=id&rclk=1', NULL, '4,5 bintang 50 Ulasan', 4.5, 50, -7.64089, 112.016, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4npSdu3GiCO0lfNZfANia4M8reQ5Nu9QBqWiBcslZ4xYsN2y9yu5NYZYaWXyZH7XjA9CmvUEgrTYEkGiWDZaOgvLnhn7RUCOxhCog7s8TP8nVGWWF6jtfC8X68JaftX7i7Q80Ik=w80-h106-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(342, 'Toko Pupuk & Obat Pertanian \"SUMBER REJEKI\"', 'ChIJgSC5NXQ1eC4ReanB2FB9Gdc', 'FW72+2GQ, Jl>Wilis', 'Toko Pertanian', '', 'https://www.google.com/maps/place/Toko+Pupuk+%26+Obat+Pertanian+%22SUMBER+REJEKI%22/data=!4m7!3m6!1s0x2e78357435b92081:0xd7197d50d8c1a979!8m2!3d-7.5374214!4d111.9013662!16s%2Fg%2F11hcysyz_w!19sChIJgSC5NXQ1eC4ReanB2FB9Gdc?authuser=0&hl=id&rclk=1', NULL, '4,0 bintang 2 Ulasan', 4, 2, -7.53742, 111.901, '2025-05-23 00:03:58', 'https://streetviewpixels-pa.googleapis.com/v1/thumbnail?panoid=yrInzF2ifcSc-5bLkeaytw&cb_client=search.gws-prod.gps&w=80&h=92&yaw=293.81876&pitch=0&thumbfov=100', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(343, 'Toko Pertanian \" Kadang Tani \"', 'ChIJo2sVFCBLeC4Rdu3Od7Z8gJ0', 'Jl. Ciliwung I', 'Toko Pertanian', '0896-8596-1797', 'https://www.google.com/maps/place/Toko+Pertanian+%22+Kadang+Tani+%22/data=!4m7!3m6!1s0x2e784b2014156ba3:0x9d807cb677ceed76!8m2!3d-7.5999705!4d111.9232528!16s%2Fg%2F11fpjwdsb9!19sChIJo2sVFCBLeC4Rdu3Od7Z8gJ0?authuser=0&hl=id&rclk=1', NULL, '4,4 bintang 7 Ulasan', 4.4, 7, -7.59997, 111.923, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4npJQtaOTM9ViS7gpOdEfY9znAFZbLaOVshuILfPZ-cBDJ46y8_cVjVSRfV8A2gY1OvmAlec-xc3EByJEdboAGqE0GzvYy18r_D46MuJET2ZX-avK9f4o7IMx6SL4y1pK3mc23f9=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(344, 'Toko Pertanian UD\" Sedulur Tani\"', 'ChIJQQo8il01eC4RENVbrb9soro', '', 'Toko Pertanian', '0813-3562-4300', 'https://www.google.com/maps/place/Toko+Pertanian+UD%22+Sedulur+Tani%22/data=!4m7!3m6!1s0x2e78355d8a3c0a41:0xbaa26cbfad5bd510!8m2!3d-7.5483161!4d111.8804958!16s%2Fg%2F11gg_wvf9c!19sChIJQQo8il01eC4RENVbrb9soro?authuser=0&hl=id&rclk=1', NULL, '4,6 bintang 45 Ulasan', 4.6, 45, -7.54832, 111.88, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4noarGNUiXtvC9MamJYVoTs9zdllVeQeLtBXG3GCIeKEaSeJnMSl1623PTr7MxbJIBcYnovli9n8HKPZJzII1ZNpYO-jtbuJkJ-4eGiOCKESLNPFXku73FHGGT6SEPZdm0BQqAXM=w80-h106-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(345, 'Toko Pertanian PARTY PERTANI', 'ChIJpxQHMSe1eS4Ri5E7Ql0Xxgc', 'Jalan Dusun Gawok RT. 04 RW. 01', 'Toko Pertanian', '0813-3610-5550', 'https://www.google.com/maps/place/Toko+Pertanian+PARTY+PERTANI/data=!4m7!3m6!1s0x2e79b527310714a7:0x7c6175d423b918b!8m2!3d-7.6084347!4d111.8443095!16s%2Fg%2F11g2302799!19sChIJpxQHMSe1eS4Ri5E7Ql0Xxgc?authuser=0&hl=id&rclk=1', NULL, '4,7 bintang 25 Ulasan', 4.7, 25, -7.60843, 111.844, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4npA9NihzqPP0n9NXRzBjS-9uGp31d2WjEHI-6OwFd0TLoDm6MFfppHL2cPVu5YnIQEfkzl0KU8j6Z5iYiXFxv-DliXVmS0as46IPp7kdGJnr7eDlbr8CMKqdMI7jGy9w83uW06g=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(346, 'Toko Pertanian Trubus Jaya', 'ChIJcR8FvrFLeC4Rz4y_ly-wIeU', 'CVJR+2VM, Jl. Dusun Gempol, Desa', 'Toko Pertanian', '(0358) 324149', 'https://www.google.com/maps/place/Toko+Pertanian+Trubus+Jaya/data=!4m7!3m6!1s0x2e784bb1be051f71:0xe521b02f97bf8ccf!8m2!3d-7.5699079!4d111.892187!16s%2Fg%2F11f7km4lw0!19sChIJcR8FvrFLeC4Rz4y_ly-wIeU?authuser=0&hl=id&rclk=1', NULL, '4,4 bintang 7 Ulasan', 4.4, 7, -7.56991, 111.892, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4noqxquIhEKhHDlmdE2Lz_XR2HikmDPS2rtWrFZhK8TeRSx9L0tMgdx0gFAnKOEFJ7wcnYy1Fazgx9ZqG9EBMDqgsKVwONrBmLFMELtFf66z2Jg3_JnyKKcJsIJqCoIedOW-i1T7=w80-h142-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(347, 'Toko Pertanian Tani Makmur', 'ChIJWTDmO4tKeC4Rn18Pcox3vMw', '', 'Toko Pertanian', '0821-4135-1457', 'https://www.google.com/maps/place/Toko+Pertanian+Tani+Makmur/data=!4m7!3m6!1s0x2e784a8b3be63059:0xccbc778c720f5f9f!8m2!3d-7.5732985!4d111.9004246!16s%2Fg%2F11f_dnbkq_!19sChIJWTDmO4tKeC4Rn18Pcox3vMw?authuser=0&hl=id&rclk=1', NULL, '4,0 bintang 15 Ulasan', 4, 15, -7.5733, 111.9, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nqaTkM7vIPsZGMAgQw56ZWVTB6Mes9DSl6lBIQuHOA3h5_Ye_c-mGvAhXOC12buIvhjcnFu6gCdZgwdEorFCrU2_ClKMZv5yZm9areTM6VztcaNMEUraO5z-sWfw-qSRSKOtCSw=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(348, 'Toko Rejeki Tani/Rikas galuh', 'ChIJk64B7dRReC4RXML0AKoldso', 'Jl. Bolawi, RT.04/RW.02', 'Toko Pertanian', '0813-3319-0014', 'https://www.google.com/maps/place/Toko+Rejeki+Tani%2FRikas+galuh/data=!4m7!3m6!1s0x2e7851d4ed01ae93:0xca7625aa00f4c25c!8m2!3d-7.7057091!4d111.9994463!16s%2Fg%2F11hdb1c77d!19sChIJk64B7dRReC4RXML0AKoldso?authuser=0&hl=id&rclk=1', NULL, '4,3 bintang 27 Ulasan', 4.3, 27, -7.70571, 111.999, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nq1Da7XRP0cmwp5KzLcLwaRFs8KwtSbEQV4tykoaZGA0km7g3O83giKtbuZiirOr3acZ-6oX-HeNAVHhCFl76tWHSvtqdQ6eAeU-_w7K0gbD5s3D9jzqIqgAcBwgBIXjpGEsdu_=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(349, 'Toko Pertanian Ortani Nganjuk', 'ChIJl2fEdgZLeC4R1B0Tx4li41o', 'Jl. Tamanan', 'Pertanian', '0811-3785-735', 'https://www.google.com/maps/place/Toko+Pertanian+Ortani+Nganjuk/data=!4m7!3m6!1s0x2e784b0676c46797:0x5ae36289c7131dd4!8m2!3d-7.5651934!4d111.8803314!16s%2Fg%2F11vzqb0r47!19sChIJl2fEdgZLeC4R1B0Tx4li41o?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 1 Ulasan', 5, 1, -7.56519, 111.88, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nr1ogkX3mbWP8BAxwOJt4L8tntaD30x5KqoVR08RqJJ2Cic-HtRjObj3nItZtUvdlgfj4m9K10pOWAuhkEjBmqlXpg3teaGo8VgR0P5VYwz1oTnKPI1lzlhXy1OKFQfAPs81Sy9RA=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(350, 'Toko Pertanian Unggul', 'ChIJHRMqPG1LeC4RWFrswgK_qR0', '9VMR+C75, Jl. Letnan Jenderal Suprapto', 'Pasar Petani', '', 'https://www.google.com/maps/place/Toko+Pertanian+Unggul/data=!4m7!3m6!1s0x2e784b6d3c2a131d:0x1da9bf02c2ec5a58!8m2!3d-7.6164951!4d111.8907235!16s%2Fg%2F11bzsgrq9_!19sChIJHRMqPG1LeC4RWFrswgK_qR0?authuser=0&hl=id&rclk=1', NULL, '3,9 bintang 16 Ulasan', 3.9, 16, -7.6165, 111.891, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4noph0rqp-0IZC6Wau2wXVv1JzCRCD1tKDstkChkvQclLS5w7AFzpWFEgivS-66LDMLi67Y01f5jOfGjecTBzxDVZKX-WL-LDoltJvdIZq06_yAYmGfVLtKz_cROGDJNCo64RyCt=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(351, 'Toko Pertanian Kawan Tani', 'ChIJgwthlOI1eC4R9rNRDHXo-fY', 'Jalan Dusun, RT.02/RW.02', 'Toko Pertanian', '0812-9000-4900', 'https://www.google.com/maps/place/Toko+Pertanian+Kawan+Tani/data=!4m7!3m6!1s0x2e7835e294610b83:0xf6f9e8750c51b3f6!8m2!3d-7.5474795!4d111.8779459!16s%2Fg%2F11gjxchwvp!19sChIJgwthlOI1eC4R9rNRDHXo-fY?authuser=0&hl=id&rclk=1', NULL, '4,5 bintang 12 Ulasan', 4.5, 12, -7.54748, 111.878, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/p/AF1QipOYF_P5uj6NQEy_ds7nc0FqNEUh--PhLWh2nESf=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(352, 'Toko Pertanian FAST Sukomoro | Gapura Tani', 'ChIJxSr9RMhLeC4RFzes4Iz-e44', '', 'Toko Pertanian', '(0358) 329700', 'https://www.google.com/maps/place/Toko+Pertanian+FAST+Sukomoro+%7C+Gapura+Tani/data=!4m7!3m6!1s0x2e784bc844fd2ac5:0x8e7bfe8ce0ac3717!8m2!3d-7.601507!4d111.9306173!16s%2Fg%2F11cjp762bp!19sChIJxSr9RMhLeC4RFzes4Iz-e44?authuser=0&hl=id&rclk=1', NULL, '4,2 bintang 141 Ulasan', 4.2, 141, -7.60151, 111.931, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4npKYZkLoYQTNG-RvTP2R-KQwuozNC2V1u3b01xRmKmaTL2yn7htin_0QpkfabTq-IM_2Fk7-dZR6pGHVLeoa42329cQi3p--0rCsx-DOplUE8KS5pkGese8o2jUmBHWZZOwc6i7=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(353, 'Toko Pertanian Puspita Makmur', 'ChIJo8KqxmI1eC4Rr8xRvx1PqY4', '', 'Toko Pertanian', '0821-4008-0538', 'https://www.google.com/maps/place/Toko+Pertanian+Puspita+Makmur/data=!4m7!3m6!1s0x2e783562c6aac2a3:0x8ea94f1dbf51ccaf!8m2!3d-7.5239885!4d111.9064604!16s%2Fg%2F11f7dtb434!19sChIJo8KqxmI1eC4Rr8xRvx1PqY4?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 5 Ulasan', 5, 5, -7.52399, 111.906, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/p/AF1QipPbGNA6NfWnEAYwVAkDAIH64d9LjGPPm7ta0ekV=w80-h142-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(354, 'Toko Abiyyu Tani', 'ChIJuXzLJtc1eC4RmM2l2tKE8XM', 'Dsn. Kedungbulu Rt1/Rw7', 'Toko Pertanian', '0857-3122-3333', 'https://www.google.com/maps/place/Toko+Abiyyu+Tani/data=!4m7!3m6!1s0x2e7835d726cb7cb9:0x73f184d2daa5cd98!8m2!3d-7.533268!4d111.884758!16s%2Fg%2F11gk8vp656!19sChIJuXzLJtc1eC4RmM2l2tKE8XM?authuser=0&hl=id&rclk=1', NULL, '4,8 bintang 13 Ulasan', 4.8, 13, -7.53327, 111.885, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/p/AF1QipNvPqvNi0pbTiXFBq5i2cZcDpttJsrTKnPx1Oyj=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(355, 'TOKO PUPUK HANDAYANI', 'ChIJlxBrxUNQeC4Rq4pYuPwYmqk', '727C+82V, Jl. Warujayeng - Kediri, RT.15/RW.7', 'Toko Pertanian', '(0358) 791063', 'https://www.google.com/maps/place/TOKO+PUPUK+HANDAYANI/data=!4m7!3m6!1s0x2e785043c56b1097:0xa99a18fcb8588aab!8m2!3d-7.7366323!4d112.0200576!16s%2Fg%2F11c5_w_smm!19sChIJlxBrxUNQeC4Rq4pYuPwYmqk?authuser=0&hl=id&rclk=1', NULL, '4,0 bintang 22 Ulasan', 4, 22, -7.73663, 112.02, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4npKS_-CcNIm_nz6x1V7Kq7wU1MrtSZ8-w1kDnj4QVrra4Wt1v_iuhj2HtRRnaxSAFXvnYEKhgI9jxnkpttm1F5GlPC4avyl0irfKx2hzf-4gwhuztB09XPxDTTdR5JfdOMwcnTG=w80-h106-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(356, 'Toko Pertanian Sumber Rejo', 'ChIJH-hlEfhJeC4RyU53tzfbymc', 'CXQ3+V87, Jl. Gondang-Sukomoro', 'Toko Pertanian', '0813-3137-7007', 'https://www.google.com/maps/place/Toko+Pertanian+Sumber+Rejo/data=!4m7!3m6!1s0x2e7849f81165e81f:0x67cadb37b7774ec9!8m2!3d-7.5603269!4d111.9532934!16s%2Fg%2F11f_j3jchr!19sChIJH-hlEfhJeC4RyU53tzfbymc?authuser=0&hl=id&rclk=1', NULL, '4,5 bintang 12 Ulasan', 4.5, 12, -7.56033, 111.953, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nrJ0E1_XkB0XY0j1dExqEPyC0K3JIJ19SnAw8H0r2OZGNS4XiyirR_fHHgPbiOgxcBjypPvBXw0kMsidedToE9K1mSgETVuvT_GyU1gHwc71ohGyUBN_L-aq0kpYyQYaNJqOTiH=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(357, 'Toko Pertanian Azka Jaya Tani', 'ChIJIxZ-RltLeC4RU5glitTUMBk', 'CVGX+VX4', 'Toko Pertanian', '', 'https://www.google.com/maps/place/Toko+Pertanian+Azka+Jaya+Tani/data=!4m7!3m6!1s0x2e784b5b467e1623:0x1930d4d48a259853!8m2!3d-7.5728659!4d111.899954!16s%2Fg%2F11pclshs3q!19sChIJIxZ-RltLeC4RU5glitTUMBk?authuser=0&hl=id&rclk=1', NULL, '4,5 bintang 2 Ulasan', 4.5, 2, -7.57287, 111.9, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4noQn53815wAf70Q6WSRo3M3mMDK_wjRKhwCpUS_14YVozFt3KAvlfVTNIhj0UkIS1Ak3pThnyv7z1-ABfbSh9fipF9Cwwytrf61ma3cv2p2KgGs7ss7W7ZpKV2sADCIOO7K_vNr=w80-h106-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(358, 'Toko Mitra Tani', 'ChIJDzQcPG1LeC4RKiApYT_KhoQ', '', 'Pertanian', '(0358) 324622', 'https://www.google.com/maps/place/Toko+Mitra+Tani/data=!4m7!3m6!1s0x2e784b6d3c1c340f:0x8486ca3f6129202a!8m2!3d-7.6164317!4d111.8907543!16s%2Fg%2F11c4bck0lh!19sChIJDzQcPG1LeC4RKiApYT_KhoQ?authuser=0&hl=id&rclk=1', NULL, '4,5 bintang 17 Ulasan', 4.5, 17, -7.61643, 111.891, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nqBX7MEIgSgBoQT1qORBt64U7L1cembGoSFjFvabxQDlUW6QZZgN8YkCdJadBgLrRxqRWBea0p6dNAg7v0cI8KdPI5jmoV5VjIygOzCvxwKtc2AO1SXdQYOdLlwkp9jVcjZPWF2=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(359, 'Toko Pertanian MAHA TANI', 'ChIJMfGmQxQ1eC4Rlq44hiHonEg', 'FVCP+22G, Jl. Tamanan, RT.1/RW.3', 'Toko Pertanian', '0822-1544-9202', 'https://www.google.com/maps/place/Toko+Pertanian+MAHA+TANI/data=!4m7!3m6!1s0x2e78351443a6f131:0x489ce8218638ae96!8m2!3d-7.5299362!4d111.8850913!16s%2Fg%2F11dfxx9qgk!19sChIJMfGmQxQ1eC4Rlq44hiHonEg?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 1 Ulasan', 5, 1, -7.52994, 111.885, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nox5wIGgmNRCKRI8z9LLjDH8fgnC1-HryjbgriXsB5PGyNUzj0q_ch5m7Xt6VVjYPtOHxjmYybED1wD-C0gIRw_UTdu1MlSlPhFK8txVpwlDUBALinWyMP5VvwI7_wRnx-zuxOaYA=w80-h120-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(360, 'Toko pertanian UD. Dunia Tani', 'ChIJJSfjQf_LeS4R8z5FUiIUtx4', '', 'Toko Pertanian', '0895-4236-95559', 'https://www.google.com/maps/place/Toko+pertanian+UD.+Dunia+Tani/data=!4m7!3m6!1s0x2e79cbff41e32725:0x1eb7142252453ef3!8m2!3d-7.5419055!4d111.8404411!16s%2Fg%2F11t6yzzf2v!19sChIJJSfjQf_LeS4R8z5FUiIUtx4?authuser=0&hl=id&rclk=1', NULL, '3,7 bintang 3 Ulasan', 3.7, 3, -7.54191, 111.84, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nrIqNYaE4ypDLkokTKA16LUrtWBELYJ0DgklkiC4n5z_LTtcholsa8ji7fXpsjPxag6S4uaI4Ml3Tldjqj7SzRQ2jL8dlLdRksmT13F5OTnZ2eQFJIb2MOL-i5THlESIvKAvG8Q3Q=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(361, 'Kios Pertanian Rika Tani', 'ChIJHYvPN1U1eC4RGiEi0RgJZVE', '', 'Toko Pertanian', '0821-4640-059', 'https://www.google.com/maps/place/Kios+Pertanian+Rika+Tani/data=!4m7!3m6!1s0x2e78355537cf8b1d:0x51650918d122211a!8m2!3d-7.5546912!4d111.8574549!16s%2Fg%2F11hbnr1cyx!19sChIJHYvPN1U1eC4RGiEi0RgJZVE?authuser=0&hl=id&rclk=1', NULL, '4,6 bintang 27 Ulasan', 4.6, 27, -7.55469, 111.857, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nojLWGYNCu7SjAYqhGHA74ebviR2NWriLJpvJ8AWiVlWtnypeHcTA_ELWDJszLADV3jf208kR6HY_gxeS2F-CHUv5pH9YPb7j8bzqgYFqzJhrAbBiAAD9t_gzKtkjBIHFhUGb0tlQ=w92-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(362, 'Toko Pupuk Dan Obat Pertanian Barokah Pak Sumarno', 'ChIJaXRSIzZMeC4Rt7IM7FxeyJI', '8WJH+VJ9', 'Pusat Perbelanjaan', '', 'https://www.google.com/maps/place/Toko+Pupuk+Dan+Obat+Pertanian+Barokah+Pak+Sumarno/data=!4m7!3m6!1s0x2e784c3623527469:0x92c85e5cec0cb2b7!8m2!3d-7.6678317!4d111.9291234!16s%2Fg%2F11hck9nw75!19sChIJaXRSIzZMeC4Rt7IM7FxeyJI?authuser=0&hl=id&rclk=1', NULL, '4,3 bintang 3 Ulasan', 4.3, 3, -7.66783, 111.929, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nq6f4Hew_yDAy2X8SwKh6ZB3DSq35oijyV8RcJgklDvQ9mgsD6QGog4HwKjbQMsO_4mUH2vU42EZwD9uUpVO78BWirbnB9aIqPDu7TXZryZNO-Snn2akrhBZtMg8YZdhThmgS-p2w=w80-h116-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(363, 'Toko pertanian Rizky Makmur', 'ChIJXW2jPTc1eC4RpeY9v9ektVM', 'FV25+2FG, Jl. Merdeka', 'Toko Pertanian', '', 'https://www.google.com/maps/place/Toko+pertanian+Rizky+Makmur/data=!4m7!3m6!1s0x2e7835373da36d5d:0x53b5a4d7bf3de6a5!8m2!3d-7.5499406!4d111.858713!16s%2Fg%2F11lfbgkwqz!19sChIJXW2jPTc1eC4RpeY9v9ektVM?authuser=0&hl=id&rclk=1', NULL, '4,2 bintang 17 Ulasan', 4.2, 17, -7.54994, 111.859, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4noEwkuScrW94a38eidAUXp0UE7uBM_jaT2lTaCs4sDjo_lbxiTrmRlBoqgtC71pTlJzAv2VV3_Tu610b18e01Bq7RqV6czCmyOTEF11rFtAQY3X6V5WXq08cWt799HFfJkmJc8z=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(364, 'TOKO PUPUK DAN OBAT PERTANIAN', 'ChIJj7vxqD9PeC4RsgT6lsrSLV0', '825R+F86', 'Pusat Perbelanjaan', '0831-3623-0008', 'https://www.google.com/maps/place/TOKO+PUPUK+DAN+OBAT+PERTANIAN/data=!4m7!3m6!1s0x2e784f3fa8f1bb8f:0x5d2dd2ca96fa04b2!8m2!3d-7.6913304!4d112.0407758!16s%2Fg%2F11ncfxv8sh!19sChIJj7vxqD9PeC4RsgT6lsrSLV0?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 1 Ulasan', 5, 1, -7.69133, 112.041, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nqLkjWunMAr9bVbQksVFM8azbc6O6TTYgsbsbqQZRj69MXwxAEuO62H-Y4R_txmDW7JyhyHndtonqqoe5GneMhNDJaFrvXHBWuApQ7PgkiFtFEMaE5NsC3auRjiaITQxjjQDQsm=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(365, 'Toko Pertanian MEKAR JAYA', 'ChIJ8SKhZlVNeC4R2NvNsxddr7k', 'Jl. Wr. Supratman No.18', 'Toko Pertanian', '0853-3855-2234', 'https://www.google.com/maps/place/Toko+Pertanian+MEKAR+JAYA/data=!4m7!3m6!1s0x2e784d5566a122f1:0xb9af5d17b3cddbd8!8m2!3d-7.6389909!4d111.9051877!16s%2Fg%2F11s5yn_55n!19sChIJ8SKhZlVNeC4R2NvNsxddr7k?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 4 Ulasan', 5, 4, -7.63899, 111.905, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/p/AF1QipO4cN13AKhBRL1EDDvqxPPV7LlDbMPDvw3GfzOS=w80-h142-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(366, 'Toko pertanian \"TANI MAJU\"', 'ChIJJ-Fmqd1HeC4RHVbDH0d2v4U', 'Jl. Kertosono - Lengkong', 'Toko', '0813-5742-4501', 'https://www.google.com/maps/place/Toko+pertanian+%22TANI+MAJU%22/data=!4m7!3m6!1s0x2e7847dda966e127:0x85bf76471fc3561d!8m2!3d-7.5827626!4d112.0764688!16s%2Fg%2F11sbpsyz95!19sChIJJ-Fmqd1HeC4RHVbDH0d2v4U?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 8 Ulasan', 5, 8, -7.58276, 112.076, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nrTABNJJUIwz7DSP6WmblZweC0Fo57WG1mCrM-Dbm8vKADHYZdRQC8jcBBcwOzMPogLLr-tagWLwHGP7-Qpw_xGTqU1q3LWp0ER6NW6ZClt1DxTLc6lFu3yPswaLBkykHLRpre9Jg=w80-h142-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(367, 'Pupuk Kandang/Kompos Pak Wito', 'ChIJsYooUwBLeC4Ra8vMhXtvC7s', '9WQ6+RRW, Jl. Wilis', 'Toko Pertanian', '0823-3599-6173', 'https://www.google.com/maps/place/Pupuk+Kandang%2FKompos+Pak+Wito/data=!4m7!3m6!1s0x2e784b0053288ab1:0xbb0b6f7b85cccb6b!8m2!3d-7.61044!4d111.9118506!16s%2Fg%2F11ldm0zt70!19sChIJsYooUwBLeC4Ra8vMhXtvC7s?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 1 Ulasan', 5, 1, -7.61044, 111.912, '2025-05-23 00:03:58', 'https://streetviewpixels-pa.googleapis.com/v1/thumbnail?panoid=9X9CFhSpB-O2TtTkTGX_Kg&cb_client=search.gws-prod.gps&w=80&h=92&yaw=204.34636&pitch=0&thumbfov=100', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(368, 'Andika Tani', 'ChIJqczJs5nKeS4RaDfNJnZjurM', 'FR2H+8VX', 'Toko Pertanian', '', 'https://www.google.com/maps/place/Andika+Tani/data=!4m7!3m6!1s0x2e79ca99b3c9cca9:0xb3ba637626cd3768!8m2!3d-7.5491477!4d111.8297458!16s%2Fg%2F11f1pkfb5s!19sChIJqczJs5nKeS4RaDfNJnZjurM?authuser=0&hl=id&rclk=1', NULL, '4,8 bintang 10 Ulasan', 4.8, 10, -7.54915, 111.83, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nqIti29lKJEW6R4Xm6EFdMaCdizDCu31RZ72nlrS-M4itPJtLiTsX-9NApYT7hk7wduauAE1ia9ClWAbncKnrVDdJjqYNcs7PuCvbl2hl8YD77aaYs_Rrmjhvd-GdkvdgWfRIJ_=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(369, 'Putra Mitra Tani nganjuk', 'ChIJRWDsDL1LeC4R4AZzfihsEnk', 'Jl. Wilis No.81', 'Toko Pertanian', '0812-5202-2864', 'https://www.google.com/maps/place/Putra+Mitra+Tani+nganjuk/data=!4m7!3m6!1s0x2e784bbd0cec6045:0x79126c287e7306e0!8m2!3d-7.612739!4d111.9191125!16s%2Fg%2F1hm5g3925!19sChIJRWDsDL1LeC4R4AZzfihsEnk?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 3 Ulasan', 5, 3, -7.61274, 111.919, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nrgszegOBFEoLcBb60ZwIXjGahEyk2Fu_lm2x9EWuBj-_8lmVh91zcFd-0EywJfQFlLri32u2Ltj1ot1N1azdnjh3H103C1vqJgjbwd5hM76NoUNfVQ3JzLIZOYfgqba2PmJ1Ukfg=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(370, 'Toko Pertanian MITRA TANI', 'ChIJsRUQTu9MeC4RgDJ517AyqOQ', '8VMP+MRJ, Jl. Dusun', 'Toko Pertanian', '0813-3527-8822', 'https://www.google.com/maps/place/Toko+Pertanian+MITRA+TANI/data=!4m7!3m6!1s0x2e784cef4e1015b1:0xe4a832b0d7793280!8m2!3d-7.6657919!4d111.887019!16s%2Fg%2F11d_7x5hy1!19sChIJsRUQTu9MeC4RgDJ517AyqOQ?authuser=0&hl=id&rclk=1', NULL, '4,8 bintang 6 Ulasan', 4.8, 6, -7.66579, 111.887, '2025-05-23 00:03:58', 'https://streetviewpixels-pa.googleapis.com/v1/thumbnail?panoid=FIC3RAJmJ66-Bs1J0D8NgA&cb_client=search.gws-prod.gps&w=80&h=92&yaw=27.187319&pitch=0&thumbfov=100', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(371, 'UD. MITRO TANI', 'ChIJv_gqz0-1eS4RUBHzH-MvPLY', '', 'Toko Pertanian', '0813-3570-3473', 'https://www.google.com/maps/place/UD.+MITRO+TANI/data=!4m7!3m6!1s0x2e79b54fcf2af8bf:0xb63c2fe31ff31150!8m2!3d-7.56775!4d111.8473703!16s%2Fg%2F11dy_hs0nh!19sChIJv_gqz0-1eS4RUBHzH-MvPLY?authuser=0&hl=id&rclk=1', NULL, '4,8 bintang 16 Ulasan', 4.8, 16, -7.56775, 111.847, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nqvUqCb4eW1NM7lgFIWjA8ZmFQ2deTEp3RiASWJcdK3XtMBJ-dw5h3zSXqJUi4u-d0NUUfqI6yZCe0Hwv1VFnVFVEwMoQJT-RMqHMCy5lXk9rZFVvtVZtkjw4UXAszr2oFu6PU=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(372, 'Tani Maju', 'ChIJlb5UpFQ0eC4RZOZi9EpxX4Y', 'FWQ5+6X9', 'Toko Pertanian', '', 'https://www.google.com/maps/place/Tani+Maju/data=!4m7!3m6!1s0x2e783454a454be95:0x865f714af462e664!8m2!3d-7.5119632!4d111.9099757!16s%2Fg%2F11f1pk9n07!19sChIJlb5UpFQ0eC4RZOZi9EpxX4Y?authuser=0&hl=id&rclk=1', NULL, '4,5 bintang 10 Ulasan', 4.5, 10, -7.51196, 111.91, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nquRpusdk8ULUnUvGlFF79ZTXeENfMsuPmCWp_GJjTuRqeLntTvlzxbb5Kv21nvT6ke7y6B3w_uzLrrwgnSZBE440QioXKHtmFnnPTmWRUBVMH3fDvITZ5uKhIZg6QrvlKmsndx=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(373, 'TOKO PERTANIAN \" SUMBER REJEKI 2\"', 'ChIJISWTRKM5eC4Ry7dCLbNEgcQ', 'F3FF+9JQ, Jl. Rimba Mulya, RT.03/RW.02', 'Toko Pertanian', 'F3FF+9JQ, Jl. Rimba Mulya, RT.03/RW.02', 'https://www.google.com/maps/place/TOKO+PERTANIAN+%22+SUMBER+REJEKI+2%22/data=!4m7!3m6!1s0x2e7839a344932521:0xc48144b32d42b7cb!8m2!3d-7.5265422!4d112.0741078!16s%2Fg%2F11q1v_6nzt!19sChIJISWTRKM5eC4Ry7dCLbNEgcQ?authuser=0&hl=id&rclk=1', NULL, '4,6 bintang 17 Ulasan', 4.6, 17, -7.52654, 112.074, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4npMOUXundsc4spFPQNm_YH3ycNfeYTzAFH6qWPQ5BXfWg5Y7hTyH7LQaXo8eh3kA8UvPjv5cDAtHVJv_8IuTIhFosbhyYpDOrj90MZj7ryxDQcHHjr_754rNyx0q_XosWQRkBXE2Q=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(374, 'Kios Pupuk Mekar Jaya', 'ChIJqQ-C5q1NeC4RaTN-UqZSoLs', 'Jalan Raya Kediri - Nganjuk RT. 1 RW. 8', 'Toko Pertanian', '(0358) 20331095', 'https://www.google.com/maps/place/Kios+Pupuk+Mekar+Jaya/data=!4m7!3m6!1s0x2e784dade6820fa9:0xbba052a6527e3369!8m2!3d-7.6856277!4d111.9270092!16s%2Fg%2F11g0wlsf1q!19sChIJqQ-C5q1NeC4RaTN-UqZSoLs?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 1 Ulasan', 5, 1, -7.68563, 111.927, '2025-05-23 00:03:58', 'https://streetviewpixels-pa.googleapis.com/v1/thumbnail?panoid=vFKfgogIhJGQvODj1aPI5Q&cb_client=search.gws-prod.gps&w=80&h=92&yaw=260.23343&pitch=0&thumbfov=100', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(375, 'Toko Pertanian Harapan Tani', 'ChIJnyfdZtFLeC4R_rRnayod0Lk', 'Jl. Sukomoro-Gondang, RT.03/RW.07', 'Toko Pertanian', '0822-3316-7518', 'https://www.google.com/maps/place/Toko+Pertanian+Harapan+Tani/data=!4m7!3m6!1s0x2e784bd166dd279f:0xb9d01d2a6b67b4fe!8m2!3d-7.5976499!4d111.9446264!16s%2Fg%2F11gfj631rh!19sChIJnyfdZtFLeC4R_rRnayod0Lk?authuser=0&hl=id&rclk=1', NULL, '4,0 bintang 5 Ulasan', 4, 5, -7.59765, 111.945, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4npYx-3wnzGPfYBFpEY_I_FzwYFe5LrQ8-N0O1COQoU_LnhwThyK7ArE8fSug7hcFOT4cAUMKwnIcVam2HBpRZ9fQBpA_W8jJ-KPBkH-v7rwvz33jMhfzJiu2EgfNkN4PQ2mN5Y-=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(376, 'Kios Pertanian Sumber Sri Rejeki', 'ChIJK93qGqVNeC4RTUQN7uoFrtY', '', 'Pemasok Peralatan Pertanian', '0858-4321-1799', 'https://www.google.com/maps/place/Kios+Pertanian+Sumber+Sri+Rejeki/data=!4m7!3m6!1s0x2e784da51aeadd2b:0xd6ae05eaee0d444d!8m2!3d-7.6731397!4d111.9278184!16s%2Fg%2F11ry9bclzf!19sChIJK93qGqVNeC4RTUQN7uoFrtY?authuser=0&hl=id&rclk=1', NULL, '4,8 bintang 5 Ulasan', 4.8, 5, -7.67314, 111.928, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nrIZf9EEu8NQGangZpeJoWB1duZMRT07iBPug2xcaI9FpeGaZzXAGXtVyNIvdgf0kykpq9OJ3lX5rZCIOpqI9G_mnf7YirA6HG2Y-ZK-mlTbTQ-ns21OM8BGnzLMJIz2SaeMt4h=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(377, 'Toko Pertanian UD. Barokah', 'ChIJfSU8uqlKeC4R_5XgGzbdsXo', 'CVV7+3V3, Jl. Diponegoro, RT.3/RW.1', 'Toko Pertanian', '0853-3527-0666', 'https://www.google.com/maps/place/Toko+Pertanian+UD.+Barokah/data=!4m7!3m6!1s0x2e784aa9ba3c257d:0x7ab1dd361be095ff!8m2!3d-7.5573668!4d111.8646672!16s%2Fg%2F11fy_g5134!19sChIJfSU8uqlKeC4R_5XgGzbdsXo?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 2 Ulasan', 5, 2, -7.55737, 111.865, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nooUNQoFghWsEbK579BfQiaauf1lwDTeOdwFUE99sCmbhRWOjSVeOboAAEsPvmKZzTScJr2ESd2nmuPJKYc339H_4Qduuh3_-d8IzvLqiX5Kl1q5V3_uLpZsqYHZCOekOb0aAza=w80-h141-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(378, 'Toko Pertanian \"Duta Tani\"', 'ChIJk0gkmc5ReC4RupBoBAnHAso', '', 'Toko Pertanian', '', 'https://www.google.com/maps/place/Toko+Pertanian+%22Duta+Tani%22/data=!4m7!3m6!1s0x2e7851ce99244893:0xca02c709046890ba!8m2!3d-7.7255504!4d111.9935483!16s%2Fg%2F11c0rr6qwl!19sChIJk0gkmc5ReC4RupBoBAnHAso?authuser=0&hl=id&rclk=1', NULL, '4,8 bintang 12 Ulasan', 4.8, 12, -7.72555, 111.994, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4noeAnzdLl-oM1xr8gzE0iMKoNdYyaqm-bd53jm3m5_RN2N9R6d3G9B-kI8ozAQMWodJaobBV6h0sJ7L_uOzr0AU8_s2QYndJnc9IZbEkHl1yyYVXZyVdePGxzUD2z7Ihi2z3A5hFA=w80-h106-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(379, 'Toko Pertanian Ella Jaya Tani', 'ChIJR-uJ8oJLeC4RdMIGA216izE', 'CWWF+VVV, Jalan Dusun Sugihan, RT.02/RW.1', 'Toko Pertanian', '0821-4293-0709', 'https://www.google.com/maps/place/Toko+Pertanian+Ella+Jaya+Tani/data=!4m7!3m6!1s0x2e784b82f289eb47:0x318b7a6d0306c274!8m2!3d-7.5527542!4d111.9246735!16s%2Fg%2F11f7bj8hbz!19sChIJR-uJ8oJLeC4RdMIGA216izE?authuser=0&hl=id&rclk=1', NULL, '4,5 bintang 16 Ulasan', 4.5, 16, -7.55275, 111.925, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nqrn-7hssk2QP1XgaAtgRIsKh_jBBqnilpXxMmBbEAytHnsFbXhRt9PRpgjXTHhA_b9xCKyfAhOaasE3sZfCHmk4kIdvfEy7GMvOsE7WDZYxGXHGGXqBdNTVCbmlkOuLAdONP44WQ=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(380, 'Toko Pertanian Bintang Tani', 'ChIJ31LLn1pNeC4RZLp54o7IA1o', '8VQ8+J2X, Jl. Dermojoyo', 'Toko Pertanian', '0821-3536-5525', 'https://www.google.com/maps/place/Toko+Pertanian+Bintang+Tani/data=!4m7!3m6!1s0x2e784d5a9fcb52df:0x5a03c88ee279ba64!8m2!3d-7.6608986!4d111.8651156!16s%2Fg%2F11gjnh6_17!19sChIJ31LLn1pNeC4RZLp54o7IA1o?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 2 Ulasan', 5, 2, -7.6609, 111.865, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nrA0RON95jSow1d11ZSV992KPFo-IPZrHOSKIObgBxLraZT50LnlVPI645s6b9MBMG09nguKOmJOZtidEorCsSYxdmhmNsn3qtTsTAX4QbcaG10-__kwfvJHMauNqWbeAlVnqGG=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(381, 'Toko pertanian ghama jaya', 'ChIJPUbn3961eS4RNkEdwWXuFsE', 'CV62+FP5, Unnamed Road', 'Pusat Perbelanjaan', '0812-1604-9323', 'https://www.google.com/maps/place/Toko+pertanian+ghama+jaya/data=!4m7!3m6!1s0x2e79b5dedfe7463d:0xc116ee65c11d4136!8m2!3d-7.5888586!4d111.8518659!16s%2Fg%2F11h8bb1jj4!19sChIJPUbn3961eS4RNkEdwWXuFsE?authuser=0&hl=id&rclk=1', NULL, '3,5 bintang 2 Ulasan', 3.5, 2, -7.58886, 111.852, '2025-05-23 00:03:58', 'https://streetviewpixels-pa.googleapis.com/v1/thumbnail?panoid=O5r-zSsAmxHv5KaUjoyQGw&cb_client=search.gws-prod.gps&w=80&h=92&yaw=190.09108&pitch=0&thumbfov=100', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(382, 'Wijaya Tani', 'ChIJBz2FPDo1eC4REDqbZuDMbiU', '', 'Toko Pertanian', '', 'https://www.google.com/maps/place/Wijaya+Tani/data=!4m7!3m6!1s0x2e78353a3c853d07:0x256ecce0669b3a10!8m2!3d-7.5269558!4d111.9007154!16s%2Fg%2F11g1pps3j4!19sChIJBz2FPDo1eC4REDqbZuDMbiU?authuser=0&hl=id&rclk=1', NULL, '4,5 bintang 8 Ulasan', 4.5, 8, -7.52696, 111.901, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4noo6RR6dv1tmrXX37GKshr27rMIpcnb8eQno5_zCRayUqesO9-f8AJheoPAtZeDLBVtCLmSMu-fTEkj60AaNCRSDPc8xj-Voc0UIcmCr3OBSNY5eiYxdCDpF4pcDV5ME_Y-FXhP=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(383, 'Kios Pupuk Toko Barokah 2', 'ChIJL6dBIRJPeC4Rk-LcIhGeGL4', 'Jl. Dusun Ngadirejo, RT.01/RW.02', 'Toko Pertanian', '0856-4901-8990', 'https://www.google.com/maps/place/Kios+Pupuk+Toko+Barokah+2/data=!4m7!3m6!1s0x2e784f122141a72f:0xbe189e1122dce293!8m2!3d-7.6311641!4d111.9795676!16s%2Fg%2F11g0tp6fc3!19sChIJL6dBIRJPeC4Rk-LcIhGeGL4?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 4 Ulasan', 5, 4, -7.63116, 111.98, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/p/AF1QipPhQkpVfoYnjKtlbrr6sflFn3Qb5Bj5LObiqFcq=w80-h106-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(384, 'Barokah Toko', 'ChIJ3bATWQtLeC4RpLFB3qYrjlU', 'Jl. Ahmad Yani No.295', 'Toko Pertanian', '0813-3144-0010', 'https://www.google.com/maps/place/Barokah+Toko/data=!4m7!3m6!1s0x2e784b0b5913b0dd:0x558e2ba6de41b1a4!8m2!3d-7.613484!4d111.8990413!16s%2Fg%2F11gbk21wrc!19sChIJ3bATWQtLeC4RpLFB3qYrjlU?authuser=0&hl=id&rclk=1', NULL, '4,0 bintang 2 Ulasan', 4, 2, -7.61348, 111.899, '2025-05-23 00:03:58', '//lh3.googleusercontent.com/CmIFIWCnE1rvnn-WOpqzvik5xrX805zgtLNpfsaTOLChyo_FwgCucAns4K1y-ZZG=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(385, 'Kios Pertanian MAKMUR JAYA TANI', 'ChIJCV4DWkI1eC4RV4kAV9cePt0', '', 'Toko Pertanian', '', 'https://www.google.com/maps/place/Kios+Pertanian+MAKMUR+JAYA+TANI/data=!4m7!3m6!1s0x2e7835425a035e09:0xdd3e1ed757008957!8m2!3d-7.5336659!4d111.9019301!16s%2Fg%2F11h4czj_dv!19sChIJCV4DWkI1eC4RV4kAV9cePt0?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 5 Ulasan', 5, 5, -7.53367, 111.902, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4noFLENvdUDtjnNjZNuTGNN3WCa-d0fG4N9nOkgIfk2T8LzZBAnwDM9WsXpLzeqsBL6WxM6c6RuoxJAnV2_4J1y5kvSTcQbpToj401_7Z0xjRRVkbFlaMsTy9Tqf-euq5IuP-sw=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(386, 'Toko Pertanian Rukun Tani', 'ChIJHfTaixVMeC4RdZpeGL3P8SU', 'Jalan Peltu Mujiono RT. 09 RW. 03', 'Toko Pertanian', '0858-5529-8928', 'https://www.google.com/maps/place/Toko+Pertanian+Rukun+Tani/data=!4m7!3m6!1s0x2e784c158bdaf41d:0x25f1cfbd185e9a75!8m2!3d-7.6537029!4d111.9325398!16s%2Fg%2F11c5zlhzgy!19sChIJHfTaixVMeC4RdZpeGL3P8SU?authuser=0&hl=id&rclk=1', NULL, '', NULL, NULL, -7.6537, 111.933, '2025-05-23 00:03:58', 'https://streetviewpixels-pa.googleapis.com/v1/thumbnail?panoid=A1WZqcsqXYU8pNOrmM0bIg&cb_client=search.gws-prod.gps&w=80&h=92&yaw=72.47202&pitch=0&thumbfov=100', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(387, 'TOKO SUMBERTANI', 'ChIJ7fmzd9hLeC4RxPC5rT5FP9I', '9VG7+WWW, Jl. Wilis, RT.1/RW.4', 'Toko Pertanian', '0852-3393-3515', 'https://www.google.com/maps/place/TOKO+SUMBERTANI/data=!4m7!3m6!1s0x2e784bd877b3f9ed:0xd23f453eadb9f0c4!8m2!3d-7.6226334!4d111.8648195!16s%2Fg%2F11gk8plyjk!19sChIJ7fmzd9hLeC4RxPC5rT5FP9I?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 2 Ulasan', 5, 2, -7.62263, 111.865, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nq4QTn9e23rcUv4b1pIO55EF7NqM89DgFzGg0enYboawa9s2KbIr-Ndx9H7o_FFj9EoCgFi8z1UVbvnNNMwFNcBrGGDYZpJdLT1XYKnv6QvevRWqure2R9V1W7pGX9e58sHbIY=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(388, 'Toko Panen', 'ChIJ-bcwKE05eC4RURNjm5iqWjc', 'Pasar Lengkong Stan No. 9, Jl. Merdeka Tim.', 'Toko Pertanian', '0813-3043-9134', 'https://www.google.com/maps/place/Toko+Panen/data=!4m7!3m6!1s0x2e78394d2830b7f9:0x375aaa989b631351!8m2!3d-7.5340967!4d112.0753591!16s%2Fg%2F11g1dr1ng2!19sChIJ-bcwKE05eC4RURNjm5iqWjc?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 1 Ulasan', 5, 1, -7.5341, 112.075, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4npSEEZHIn3I48pwy8YIX0G6NvMzlksmFL7wHv-UM4qaGBl0lX-F8f_mIuNBlqSDZWgJ29AmJQ2Y_8kzrdB83p55FnGa4o_e1MTPg8vJt1Saw9YMHVUcoePEP_Dn2B-hFldP_9A=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(389, 'Kios Pupuk Bersubsidi Pak Kardi', 'ChIJr9uCrKfLeS4RJP5lB82Tr4g', 'FR5V+676, Jl. Dsn. Plosorejo, RT.19/RW.09', 'Toko Pertanian', '0813-5979-3333', 'https://www.google.com/maps/place/Kios+Pupuk+Bersubsidi+Pak+Kardi/data=!4m7!3m6!1s0x2e79cba7ac82dbaf:0x88af93cd0765fe24!8m2!3d-7.5419581!4d111.8431369!16s%2Fg%2F11gk3hr1h3!19sChIJr9uCrKfLeS4RJP5lB82Tr4g?authuser=0&hl=id&rclk=1', NULL, '4,5 bintang 6 Ulasan', 4.5, 6, -7.54196, 111.843, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4npY2uagk1mb17etROpr4M3xBGO2az0okcNyeL1dp-ZFAaLvHGMZ4kYe91e26HjV0POp0Y6K8ZxyUbjDLZxZoE0mlKrM9h0Kxy4o-ftHQDGWxaBd-wh2kHCxDR49ILUkdpI6VdzyQQ=w80-h101-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(390, 'Toko Pertanian Podho Joyo Tani', 'ChIJYUovkmtLeC4RNZSbJ1IubM4', '', 'Toko Pertanian', '0813-5909-3412', 'https://www.google.com/maps/place/Toko+Pertanian+Podho+Joyo+Tani/data=!4m7!3m6!1s0x2e784b6b922f4a61:0xce6c2e52279b9435!8m2!3d-7.5849764!4d111.9513527!16s%2Fg%2F11fhwwlk1h!19sChIJYUovkmtLeC4RNZSbJ1IubM4?authuser=0&hl=id&rclk=1', NULL, '', NULL, NULL, -7.58498, 111.951, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nqiR2-RccXHxFDZX-uwBSbyzVNr6_MUwYn3cAIiTU4hBrmIcmPZFznhaI9eo0w7GvhNTl-zcFueCOsAaAfNiak0UNpaf0Y7UVLDh6tRlBCCmZ-PMTzFIXwWhq5hmbtQZO7MA7T8Rg=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(391, 'toko tani maju mapan', 'ChIJV90o54FPeC4RLkMVIS7Nt3Y', '8XX4+XRJ', 'Toko Pertanian', '', 'https://www.google.com/maps/place/toko+tani+maju+mapan/data=!4m7!3m6!1s0x2e784f81e728dd57:0x76b7cd2e2115432e!8m2!3d-7.650045!4d111.9570175!16s%2Fg%2F11h38k29_9!19sChIJV90o54FPeC4RLkMVIS7Nt3Y?authuser=0&hl=id&rclk=1', NULL, '4,9 bintang 8 Ulasan', 4.9, 8, -7.65004, 111.957, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nod4RGnzt49NbIaxQ_gh5QDU4rC-JVs_UyO_AZOxUe7W6vchmPMXz3u460si1IaJhMqUZ0LVF4zqEtHcU9oHMr0Bjp41TKn6c-p3q7M-0kWO0r2H5lsVdIYDY-UQ-zQORBPJtvNdQ=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(392, 'Kios Pupuk UD Wahyu Jaya', 'ChIJj-cia4JHeC4RPQubpeclLAY', 'C3MM+GGR, Jl. Desa, RT.03/RW.03', 'Toko Pertanian', '', 'https://www.google.com/maps/place/Kios+Pupuk+UD+Wahyu+Jaya/data=!4m7!3m6!1s0x2e7847826b22e78f:0x62c25e7a59b0b3d!8m2!3d-7.5661297!4d112.0837613!16s%2Fg%2F11f7r57w2z!19sChIJj-cia4JHeC4RPQubpeclLAY?authuser=0&hl=id&rclk=1', NULL, '4,7 bintang 6 Ulasan', 4.7, 6, -7.56613, 112.084, '2025-05-23 00:03:58', 'https://streetviewpixels-pa.googleapis.com/v1/thumbnail?panoid=oVfMw9EjcZO0dCc-ix1xmA&cb_client=search.gws-prod.gps&w=80&h=92&yaw=30.492773&pitch=0&thumbfov=100', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(393, 'Toko Pertanian Widji Lestari', 'ChIJR2XQ88hLeC4RsrRSJ6944qE', 'Jl. Raya Surabaya, RT.01/RW.01', 'Toko Pertanian', '0812-5295-7935', 'https://www.google.com/maps/place/Toko+Pertanian+Widji+Lestari/data=!4m7!3m6!1s0x2e784bc8f3d06547:0xa1e278af2752b4b2!8m2!3d-7.6014312!4d111.9317242!16s%2Fg%2F11c3153gfc!19sChIJR2XQ88hLeC4RsrRSJ6944qE?authuser=0&hl=id&rclk=1', NULL, '4,3 bintang 6 Ulasan', 4.3, 6, -7.60143, 111.932, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/p/AF1QipNFlr5lLXfafDhN26BndYYi44dzh7mzejIxKOFX=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(394, 'Toko Pertanian Khaira Agro', 'ChIJ0cRKEMFOeC4RAJhh2qbf7hs', '-7.648120, 111.980005', 'Toko', '(0358) 772836', 'https://www.google.com/maps/place/Toko+Pertanian+Khaira+Agro/data=!4m7!3m6!1s0x2e784ec1104ac4d1:0x1beedfa6da619800!8m2!3d-7.6481896!4d111.9800063!16s%2Fg%2F11bwgwbt0k!19sChIJ0cRKEMFOeC4RAJhh2qbf7hs?authuser=0&hl=id&rclk=1', NULL, '3,9 bintang 34 Ulasan', 3.9, 34, -7.64819, 111.98, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/p/AF1QipO8xNYb-3l5lwbwiJyl3w-VJ3yzeaSs0E5sxpUz=w162-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(395, 'Toko Pertanian UD. Kalyana Agri Makmur', 'ChIJo8PvHdhOeC4R1IZ6nVTAKzk', '9X5X+VHF, Jl. Panglima Sudirman, RT.03/RW.02', 'Toko Pertanian', '0812-8599-6305', 'https://www.google.com/maps/place/Toko+Pertanian+UD.+Kalyana+Agri+Makmur/data=!4m7!3m6!1s0x2e784ed81defc3a3:0x392bc0549d7a86d4!8m2!3d-7.6403043!4d111.9989198!16s%2Fg%2F11f_0tb2_p!19sChIJo8PvHdhOeC4R1IZ6nVTAKzk?authuser=0&hl=id&rclk=1', NULL, '4,7 bintang 40 Ulasan', 4.7, 40, -7.6403, 111.999, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4nqixMMu9DpH0kvMHEGQ460-WCMf2YhoBBi8Pks2wZE0NKKTjQuEuKFFdp7gSeIaJSEPnQhpBTh9fjRa4EC3oRI_Ed7bgWXlHtdY0TfkwVmN_eCKG3e4mVkT6EYIzNZXCTPJhYcG=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(396, 'Toko Pertanian Kawan Tani', 'ChIJKZmSWopLeC4RO-rD9viHZDM', 'Unnamed Road', 'Toko Pertanian', '0812-9000-4900', 'https://www.google.com/maps/place/Toko+Pertanian+Kawan+Tani/data=!4m7!3m6!1s0x2e784b8a5a929929:0x336487f8f6c3ea3b!8m2!3d-7.5693622!4d111.8615659!16s%2Fg%2F11pwwc889p!19sChIJKZmSWopLeC4RO-rD9viHZDM?authuser=0&hl=id&rclk=1', NULL, '', NULL, NULL, -7.56936, 111.862, '2025-05-23 00:03:58', 'https://streetviewpixels-pa.googleapis.com/v1/thumbnail?panoid=RYPZD8HxMJGyNLvDDieJ3Q&cb_client=search.gws-prod.gps&w=80&h=92&yaw=344.18564&pitch=0&thumbfov=100', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(397, 'UD. Tani makmur', 'ChIJrULbh7iyeS4RIPUNMpjUyCc', '7RWR+6FJ, Jl. Raya Ngetos', 'Toko Pertanian', '', 'https://www.google.com/maps/place/UD.+Tani+makmur/data=!4m7!3m6!1s0x2e79b2b887db42ad:0x27c8d498320df520!8m2!3d-7.7044246!4d111.8411415!16s%2Fg%2F11f4ql7z77!19sChIJrULbh7iyeS4RIPUNMpjUyCc?authuser=0&hl=id&rclk=1', NULL, '3,0 bintang 2 Ulasan', 3, 2, -7.70442, 111.841, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4noE71dp7YS2ohQTiRl518VHqshOXOembZ7dZ3sj7HUxMAqk-R2B9L8rr6BIXTxL_zlFxvBpj375iPhjFb_jCT2clwzOOtic5MsMRR7ndtwz-x--zBJI8N2slLCoPNIMe3w7PYHc=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(398, 'UD. RATNA JAYA', 'ChIJtSw56iBMeC4RJwoTYOw08YM', 'Jalan Warung - Nganjuk, RT.02/RW.05', 'Toko Pertanian', '0822-4470-0389', 'https://www.google.com/maps/place/UD.+RATNA+JAYA/data=!4m7!3m6!1s0x2e784c20ea392cb5:0x83f134ec60130a27!8m2!3d-7.6566515!4d111.9505138!16s%2Fg%2F11c2pt0vb6!19sChIJtSw56iBMeC4RJwoTYOw08YM?authuser=0&hl=id&rclk=1', NULL, '4,8 bintang 11 Ulasan', 4.8, 11, -7.65665, 111.951, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/p/AF1QipN3gBkWpfWqj-jssaXs1xmOSLc209-nyvXRIOFf=w80-h106-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(399, 'Toko Anugrah Tani Sejahtera (ATS)', 'ChIJU00_r6fKeS4RB3a0edbnKog', '', 'Toko Pertanian', '0822-3265-9868', 'https://www.google.com/maps/place/Toko+Anugrah+Tani+Sejahtera+%28ATS%29/data=!4m7!3m6!1s0x2e79caa7af3f4d53:0x882ae7d679b47607!8m2!3d-7.5549615!4d111.842392!16s%2Fg%2F11f2v9_pfj!19sChIJU00_r6fKeS4RB3a0edbnKog?authuser=0&hl=id&rclk=1', NULL, '4,2 bintang 6 Ulasan', 4.2, 6, -7.55496, 111.842, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4no0ZKaq69XflW63WbpqZKsfsEnVNrq84tDMkQMNI5jafuf9Fwn1KJuI7wGA-3JCz33o3nConAZJDfA3JEZvffytg46nJ7OuRiZSNyvGJCxgS6P_h05JgbcHgHGqEfBAvc6FsBdH=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(400, 'Tani Jaya', 'ChIJ52dhcgdLeC4R3bVDP1KpLXI', 'Jl. Kartini No.26', 'Toko Pertanian', '(0358) 329580', 'https://www.google.com/maps/place/Tani+Jaya/data=!4m7!3m6!1s0x2e784b07726167e7:0x722da9523f43b5dd!8m2!3d-7.6014727!4d111.9032671!16s%2Fg%2F11g027mtq1!19sChIJ52dhcgdLeC4R3bVDP1KpLXI?authuser=0&hl=id&rclk=1', NULL, '4,7 bintang 3 Ulasan', 4.7, 3, -7.60147, 111.903, '2025-05-23 00:03:58', 'https://streetviewpixels-pa.googleapis.com/v1/thumbnail?panoid=gWLL6PrLgbzkrIISnROH8g&cb_client=search.gws-prod.gps&w=80&h=92&yaw=177.22122&pitch=0&thumbfov=100', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(401, 'UD Tani Astari PI Mart', 'ChIJAS-RQRRJeC4Ry02h3UrZz1k', '', 'Toko Pertanian', '0852-5779-7633', 'https://www.google.com/maps/place/UD+Tani+Astari+PI+Mart/data=!4m7!3m6!1s0x2e78491441912f01:0x59cfd94adda14dcb!8m2!3d-7.5739658!4d111.9955294!16s%2Fg%2F11g21s3q4j!19sChIJAS-RQRRJeC4Ry02h3UrZz1k?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 6 Ulasan', 5, 6, -7.57397, 111.996, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/p/AF1QipMfu2gIpZxmjxUzihe7x6FoDVs8mYIuurKVNXfP=w122-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(402, 'Mitra Tani', 'ChIJa4oh4btHeC4RWZ_xBx1eomw', 'Jl. Punto Dewo', 'Toko Pertanian', '0858-5506-2015', 'https://www.google.com/maps/place/Mitra+Tani/data=!4m7!3m6!1s0x2e7847bbe1218a6b:0x6ca25e1d07f19f59!8m2!3d-7.6180392!4d112.0603007!16s%2Fg%2F11j8sj5vjn!19sChIJa4oh4btHeC4RWZ_xBx1eomw?authuser=0&hl=id&rclk=1', NULL, '4,7 bintang 7 Ulasan', 4.7, 7, -7.61804, 112.06, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4notdv2UmQTSp-L3Owz4w8z1EYkBtlO5LhbNEq_ONT0XHhqarDSlP90TtoFTfLpcNzksVHb7wW97j5HCV1yzHO6lvDaKaY1-TQAudH0qzk6F3XwUt8SX_mXb_XtMobIqNEkbJUlp=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22'),
(403, 'Toko Pertanian dan Sparepart Motor Adinata Makmur', 'ChIJjYemf1-teS4R3BAcmOnyTcc', 'Dsn Depok', 'Toko Pertanian', '0852-3062-1731', 'https://www.google.com/maps/place/Toko+Pertanian+dan+Sparepart+Motor+Adinata+Makmur/data=!4m7!3m6!1s0x2e79ad5f7fa6878d:0xc74df2e9981c10dc!8m2!3d-7.7458682!4d111.8310269!16s%2Fg%2F11sczsyhf6!19sChIJjYemf1-teS4R3BAcmOnyTcc?authuser=0&hl=id&rclk=1', NULL, '5,0 bintang 11 Ulasan', 5, 11, -7.74587, 111.831, '2025-05-23 00:03:58', 'https://lh3.googleusercontent.com/p/AF1QipOE-R_M8SKnUBEHvV365VeNrhR6W4aYNylYHmFw=w163-h92-k-no', '2025-07-08 15:13:22', '2025-07-08 15:13:22');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `data_alat`
--

CREATE TABLE `data_alat` (
  `id_alat` bigint(20) UNSIGNED NOT NULL,
  `nama_alat` varchar(255) DEFAULT NULL,
  `link_thinger` varchar(255) NOT NULL,
  `token_thinger` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `status` enum('active','inactive') DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `data_alat`
--

INSERT INTO `data_alat` (`id_alat`, `nama_alat`, `link_thinger`, `token_thinger`, `created_at`, `updated_at`, `status`) VALUES
(1, 'AG-01', 'https://backend.thinger.io/v3/users/Justify24/devices/Serial_ThingerIoT_AgrinutriIoT_1/resources/Dataku', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJkZXYiOiJTZXJpYWxfVGhpbmdlcklvVF9BZ3JpbnV0cmlJb1RfMSIsImlhdCI6MTczMjczNDAzMiwianRpIjoiNjc0NzZjNTBiNDNiODMxNGFlMGRkZWQ4Iiwic3ZyIjoiYXAtc291dGhlYXN0LmF3cy50aGluZ2VyLmlvIiwidXNyIjoiSnVzdGlmeTI0In0.fDjX47FiyVixITMDsGHxl5u1t8giKluWODEFpfLpR28', '2024-11-27 12:18:28', '2025-06-15 06:38:04', 'active');

-- --------------------------------------------------------

--
-- Table structure for table `data_lahan`
--

CREATE TABLE `data_lahan` (
  `id_lahan` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `nama_lahan` varchar(255) NOT NULL,
  `luas_lahan` double NOT NULL,
  `tanggal_tanam` date NOT NULL,
  `koordinat` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `data_lahan`
--

INSERT INTO `data_lahan` (`id_lahan`, `user_id`, `nama_lahan`, `luas_lahan`, `tanggal_tanam`, `koordinat`, `created_at`, `updated_at`) VALUES
(1, 13, 'halo bang', 13, '2025-04-16', '0.13, 2.32', '2025-04-28 07:59:13', '2025-06-14 16:47:17'),
(3, 13, 'lahan bang', 10, '2025-04-16', '-7.5512447, 111.6593535', '2025-04-28 08:18:36', '2025-04-28 08:27:06'),
(4, 13, 'regunas', 10, '2025-04-09', '-1.4875087508128855, 102.45402574495554', '2025-04-28 09:09:07', '2025-04-28 09:09:07'),
(5, 13, 'halo24', 13, '2025-05-05', '-0.9767230871967097, 100.42652275169597', '2025-05-18 11:20:04', '2025-05-18 11:20:04'),
(6, 13, 'lahan sawah', 7, '2025-05-01', '-7.5188365441658895, 111.74904662204831', '2025-05-18 11:36:39', '2025-05-18 11:36:39'),
(7, 13, 'lahan sawah bang jarwo', 5, '2025-05-10', '-7.5535507, 111.6593535', '2025-05-18 11:48:52', '2025-05-18 11:48:52'),
(8, 13, 'lahan sawah uns psdku madiun', 10, '2025-05-07', '-7.556079292212881, 111.65917915428122', '2025-05-26 00:04:00', '2025-06-14 16:47:09'),
(9, 21, 'sds', 3434, '2025-05-21', '-7.551840748485759, 111.65418045497856', '2025-05-26 01:03:52', '2025-05-26 01:03:52'),
(11, 23, 'audwuda', 25, '2025-06-06', '-7.238870924388696, 112.79755782976282', '2025-06-15 00:42:52', '2025-06-15 00:42:52'),
(13, 24, 'sdawd', 232, '2025-06-02', '-7.747134681429392, 112.52733793521041', '2025-06-16 15:38:10', '2025-06-16 15:38:10'),
(15, 13, 'zuha', 5000, '2025-06-11', '-7.362239359405858, 111.42713304355003', '2025-06-16 19:30:26', '2025-06-16 19:30:26'),
(16, 13, 'lahan sawah UNS', 100, '2025-05-16', '-7.556198855865502, 111.65888714796894', '2025-07-20 14:27:26', '2025-07-20 14:41:52'),
(17, 26, 'lahan sawah uns 01', 1, '2025-07-17', '-7.5559995, 111.6589528', '2025-07-20 21:57:32', '2025-07-20 21:57:32');

-- --------------------------------------------------------

--
-- Table structure for table `data_sensor`
--

CREATE TABLE `data_sensor` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `id_lahan` bigint(20) UNSIGNED DEFAULT NULL,
  `ph` double NOT NULL,
  `fosfor` int(11) NOT NULL,
  `kalium` int(11) NOT NULL,
  `moisture` double NOT NULL,
  `suhu` double NOT NULL,
  `natrium` double NOT NULL,
  `ec` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `data_sensor`
--

INSERT INTO `data_sensor` (`id`, `id_lahan`, `ph`, `fosfor`, `kalium`, `moisture`, `suhu`, `natrium`, `ec`, `created_at`, `updated_at`) VALUES
(1, 4, 7.5, 10, 12, 25.4, 22.5, 5, 0, '2024-11-27 13:38:46', '2024-11-27 13:38:46'),
(2, 4, 7.5, 10, 12, 25.4, 22.5, 5, 0, '2024-11-27 13:46:21', '2024-11-27 13:46:21'),
(3, 4, 7.5, 10, 12, 25.4, 22.5, 5, 0, '2024-11-27 13:55:28', '2024-11-27 13:55:28'),
(4, 4, 7.5, 10, 12, 25.4, 22.5, 5, 0, '2024-11-27 13:56:33', '2024-11-27 13:56:33'),
(5, 4, 10, 10, 12, 25.4, 22.5, 5, 0, '2024-11-27 13:57:07', '2024-11-27 13:57:07'),
(6, 4, 4, 0, 0, 0, 30, 0, 0, '2024-11-27 14:02:10', '2024-11-27 14:02:10'),
(7, 4, 3, 0, 0, 0, 25.200000762939, 0, 0, '2024-11-27 18:53:03', '2024-11-27 18:53:03'),
(8, 4, 3, 0, 0, 0, 25.200000762939, 0, 0, '2024-11-27 19:47:12', '2024-11-27 19:47:12'),
(9, 4, 7.4000000953674, 86, 79, 2.7000000476837, 22.60000038147, 17, 0, '2024-11-27 19:57:27', '2024-11-27 19:57:27'),
(10, 4, 7.5, 10, 12, 25.4, 22.5, 5, 1, '2024-12-28 08:35:28', '2024-12-28 08:35:28'),
(11, 4, 6.8, 45, 200, 75, 28.5, 150, 1.2, '2024-12-28 08:38:13', '2024-12-28 08:38:13'),
(12, 4, 6.8, 45, 200, 75, 28.5, 150, 1.2, '2024-12-28 08:48:35', '2024-12-28 08:48:35'),
(13, 4, 6.8, 45, 200, 75, 28.5, 150, 1.2, '2024-12-28 08:51:14', '2024-12-28 08:51:14'),
(14, 4, 6.8, 45, 200, 75, 28.5, 150, 1.2, '2024-12-28 09:03:53', '2024-12-28 09:03:53'),
(15, 4, 6.8, 45, 200, 75, 28.5, 150, 1.2, '2024-12-28 09:11:14', '2024-12-28 09:11:14'),
(16, 4, 6.8, 45, 200, 75, 28.5, 150, 1.2, '2024-12-28 21:21:13', '2024-12-28 21:21:13'),
(21, 4, 5.4000000953674, 0, 0, 0, 28.60000038147, 0, 0, '2024-12-29 17:41:03', '2024-12-29 17:41:03'),
(24, 4, 6.8000001907349, 85, 77, 20.10000038147, 30.799999237061, 18, 275, '2025-03-20 23:02:55', '2025-03-20 23:02:55'),
(26, 4, 4.4000000953674, 0, 0, 0, 26.200000762939, 0, 0, '2025-04-23 21:53:59', '2025-04-23 21:53:59'),
(27, 4, 6.4000000953674, 0, 0, 0, 27.200000762939, 0, 0, '2025-04-27 19:56:47', '2025-04-27 19:56:47'),
(28, 3, 6.5999999046326, 0, 0, 3.9000000953674, 29.10000038147, 0, 0, '2025-04-28 18:38:59', '2025-04-28 18:38:59'),
(29, 3, 8.3999996185303, 89, 82, 8.1000003814697, 29.39999961853, 18, 274, '2025-04-28 18:39:42', '2025-04-28 18:39:42'),
(30, 1, 6.4, 401, 396, 3.4000000953674, 28.60000038147, 153, 921, '2025-05-04 19:28:58', '2025-05-04 19:28:58'),
(31, 3, 6.3000001907349, 0, 0, 2.5999999046326, 26.700000762939, 0, 0, '2025-05-13 20:13:11', '2025-05-13 20:13:11'),
(32, 4, 5.5, 0, 0, 2.0999999046326, 28.700000762939, 0, 0, '2025-05-13 20:18:15', '2025-05-13 20:18:15'),
(33, 4, 8.6000003814697, 0, 0, 3.2999999523163, 28.299999237061, 0, 0, '2025-05-16 18:59:32', '2025-05-16 18:59:32'),
(34, 4, 9, 0, 0, 2.5, 28.200000762939, 0, 0, '2025-05-18 11:35:42', '2025-05-18 11:35:42'),
(35, 6, 9, 0, 0, 2.2999999523163, 28.200000762939, 0, 0, '2025-05-18 11:40:08', '2025-05-18 11:40:08'),
(36, 3, 9, 0, 0, 2.0999999046326, 28.299999237061, 0, 0, '2025-05-18 11:42:34', '2025-05-18 11:42:34'),
(37, 4, 9, 0, 0, 2.4000000953674, 28.299999237061, 0, 0, '2025-05-18 11:43:06', '2025-05-18 11:43:06'),
(38, 4, 9, 0, 0, 2.0999999046326, 28.299999237061, 0, 0, '2025-05-18 11:44:47', '2025-05-18 11:44:47'),
(39, 5, 9, 0, 0, 2, 28.299999237061, 0, 0, '2025-05-18 11:46:02', '2025-05-18 11:46:02'),
(40, 5, 9, 0, 0, 2, 28.39999961853, 0, 0, '2025-05-18 11:48:00', '2025-05-18 11:48:00'),
(41, 4, 6.0999999046326, 0, 0, 3.5999999046326, 25.39999961853, 0, 0, '2025-05-22 18:32:41', '2025-05-22 18:32:41'),
(42, 7, 6, 0, 0, 0, 25.39999961853, 0, 0, '2025-05-22 18:35:00', '2025-05-22 18:35:00'),
(43, 6, 6.6999998092651, 0, 0, 0, 29.5, 0, 0, '2025-05-26 00:02:47', '2025-05-26 00:02:47'),
(44, 8, 7.4000000953674, 0, 0, 2.5999999046326, 26, 0, 0, '2025-05-26 19:32:11', '2025-05-26 19:32:11'),
(45, 4, 8.1999998092651, 0, 0, 3.2999999523163, 29.39999961853, 0, 0, '2025-05-28 19:42:20', '2025-05-28 19:42:20'),
(46, 5, 7.5999999046326, 0, 0, 2.5999999046326, 31, 0, 0, '2025-06-15 20:31:07', '2025-06-15 20:31:07'),
(47, 1, 6.3000001907349, 0, 0, 0, 27.299999237061, 0, 0, '2025-06-16 18:45:37', '2025-06-16 18:45:37'),
(48, 15, 5.0999999046326, 0, 0, 2.0999999046326, 25.39999961853, 0, 0, '2025-06-16 19:30:52', '2025-06-16 19:30:52'),
(53, 16, 4.3, 408, 403, 40, 30.6, 156, 935, '2025-07-20 21:40:00', '2025-07-20 21:40:00'),
(54, 16, 4.7, 367, 362, 38.3, 30, 138, 850, '2025-07-20 21:40:00', '2025-07-20 21:40:00'),
(55, 16, 4.5, 327, 322, 31.1, 30.4, 121, 768, '2025-07-20 21:40:00', '2025-07-20 21:40:00'),
(56, 16, 6.4, 401, 396, 46.1, 31.4, 153, 921, '2025-07-20 21:40:00', '2025-07-20 21:40:00'),
(57, 3, 7.9000000953674, 0, 0, 2.7000000476837, 24.39999961853, 0, 0, '2025-07-20 20:25:03', '2025-07-20 20:25:03'),
(58, 17, 0, 0, 0, 0, 0, 0, 0, '2025-07-20 21:58:34', '2025-07-20 21:58:34'),
(59, 5, 6.6999998092651, 0, 0, 2, 25.5, 0, 0, '2025-07-28 23:05:30', '2025-07-28 23:05:30'),
(60, 7, 7.0999999046326, 0, 0, 2.2999999523163, 25.5, 0, 0, '2025-07-28 23:06:11', '2025-07-28 23:06:11'),
(61, 5, 8.1000003814697, 89, 82, 9.8999996185303, 30.200000762939, 18, 274, '2025-07-28 23:11:54', '2025-07-28 23:11:54'),
(62, 17, 8.6999998092651, 0, 0, 0, 24.10000038147, 0, 0, '2025-07-30 19:41:04', '2025-07-30 19:41:04'),
(63, 16, 5.6999998092651, 222, 216, 22.89999961853, 23.89999961853, 76, 551, '2025-07-30 19:48:25', '2025-07-30 19:48:25'),
(64, 16, 4.1999998092651, 223, 217, 23.700000762939, 23.799999237061, 76, 553, '2025-07-30 19:56:41', '2025-07-30 19:56:41'),
(65, 16, 6, 227, 221, 22.89999961853, 25.10000038147, 78, 560, '2025-07-30 23:34:41', '2025-07-30 23:34:41');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `hasil_analisis`
--

CREATE TABLE `hasil_analisis` (
  `id_hasil_analisis` bigint(20) UNSIGNED NOT NULL,
  `id_monitoring_sensor` bigint(20) UNSIGNED NOT NULL,
  `pupuk_1` varchar(50) DEFAULT NULL,
  `pupuk_2` varchar(50) DEFAULT NULL,
  `pupuk_3` varchar(50) DEFAULT NULL,
  `jenis_tanah` varchar(100) NOT NULL,
  `jumlah_pupuk_1` double DEFAULT NULL,
  `total_harga_pupuk1` int(11) DEFAULT NULL,
  `jumlah_pupuk_2` double DEFAULT NULL,
  `total_harga_pupuk2` int(11) DEFAULT NULL,
  `jumlah_pupuk_3` double DEFAULT NULL,
  `total_harga_pupuk3` int(11) DEFAULT NULL,
  `total_harga` int(11) DEFAULT NULL,
  `pupuk_tambahan` varchar(50) DEFAULT NULL,
  `jumlah_pupuk_tambahan` double DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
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
-- Table structure for table `lokasi`
--

CREATE TABLE `lokasi` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `provinsi` varchar(100) NOT NULL,
  `kabupaten` varchar(100) NOT NULL,
  `status_p` varchar(1) NOT NULL,
  `status_k` varchar(1) NOT NULL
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
(4, '2024_11_25_095138_user', 1),
(5, '2024_11_25_095412_pupuk', 1),
(6, '2024_11_25_095641_lokasi', 1),
(7, '2024_11_25_100352_data_sensor', 1),
(8, '2024_11_25_100607_monitoring_sensor', 1),
(9, '2024_11_25_100701_data_alat', 1),
(10, '2024_11_25_100740_hasil_analisis', 1),
(11, '2024_11_27_070455_create_personal_access_tokens_table', 2),
(12, '2024_11_27_074416_make_nama_pengguna_nullable', 3),
(13, '2024_11_27_075707_change_nama_pengguna_nullable_in_users_table', 3),
(14, '2024_11_27_080626_add_name_to_users_table', 4),
(15, '2024_03_19_add_columns_to_data_sensor_table', 5),
(16, '2024_11_28_000001_create_data_lahan_table', 6),
(17, '2024_11_28_000002_add_id_lahan_to_data_sensor_table', 6),
(18, '2024_11_28_000003_update_data_sensor_table_remove_lahan_columns', 7),
(19, '2024_03_20_add_user_id_to_data_lahan_table', 8),
(20, '2025_05_26_211717_remove_user_id_from_data_alat_table', 9),
(21, '2025_05_26_211813_add_id_alat_to_users_table', 9),
(22, '2024_06_15_000000_create_news_table', 10),
(23, '2025_06_15_072213_add_nama_alat_and_status_to_data_alat_table', 11);

-- --------------------------------------------------------

--
-- Table structure for table `monitoring_sensor`
--

CREATE TABLE `monitoring_sensor` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `id_lokasi` bigint(20) UNSIGNED NOT NULL,
  `id_data_sensor` bigint(20) UNSIGNED NOT NULL,
  `nama_lahan` varchar(100) NOT NULL COMMENT 'Nama lahan',
  `luas_lahan` double NOT NULL COMMENT 'Luas lahan dalam hektar',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `news`
--

CREATE TABLE `news` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `author` varchar(255) NOT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `published_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `news`
--

INSERT INTO `news` (`id`, `title`, `content`, `author`, `image_url`, `published_at`, `created_at`, `updated_at`) VALUES
(2, 'Teknologi IoT Membantu Petani Meningkatkan Hasil Panen', 'Teknologi Internet of Things (IoT) kini semakin banyak digunakan di sektor pertanian Indonesia. Dengan alat sensor tanah dan cuaca yang terhubung ke internet, petani dapat memantau kondisi lahan secara real-time melalui smartphone.\nHal ini membantu petani dalam mengambil keputusan yang lebih tepat, seperti waktu penyiraman, pemupukan, dan penanaman.\nMenurut Budi Santoso, seorang petani di Jawa Tengah, hasil panennya meningkat hingga 30% setelah menggunakan teknologi IoT.\nPemerintah pun mendorong adopsi teknologi ini agar pertanian Indonesia semakin maju dan modern.\n\nTeknologi Internet of Things (IoT) kini semakin banyak digunakan di sektor pertanian Indonesia. Dengan alat sensor tanah dan cuaca yang terhubung ke internet, petani dapat memantau kondisi lahan secara real-time melalui smartphone.\nHal ini membantu petani dalam mengambil keputusan yang lebih tepat, seperti waktu penyiraman, pemupukan, dan penanaman.\nMenurut Budi Santoso, seorang petani di Jawa Tengah, hasil panennya meningkat hingga 30% setelah menggunakan teknologi IoT.\nPemerintah pun mendorong adopsi teknologi ini agar pertanian Indonesia semakin maju dan modern.\n\nTeknologi Internet of Things (IoT) kini semakin banyak digunakan di sektor pertanian Indonesia. Dengan alat sensor tanah dan cuaca yang terhubung ke internet, petani dapat memantau kondisi lahan secara real-time melalui smartphone.\nHal ini membantu petani dalam mengambil keputusan yang lebih tepat, seperti waktu penyiraman, pemupukan, dan penanaman.\nMenurut Budi Santoso, seorang petani di Jawa Tengah, hasil panennya meningkat hingga 30% setelah menggunakan teknologi IoT.\nPemerintah pun mendorong adopsi teknologi ini agar pertanian Indonesia semakin maju dan modern.\n\nTeknologi Internet of Things (IoT) kini semakin banyak digunakan di sektor pertanian Indonesia. Dengan alat sensor tanah dan cuaca yang terhubung ke internet, petani dapat memantau kondisi lahan secara real-time melalui smartphone.\nHal ini membantu petani dalam mengambil keputusan yang lebih tepat, seperti waktu penyiraman, pemupukan, dan penanaman.\nMenurut Budi Santoso, seorang petani di Jawa Tengah, hasil panennya meningkat hingga 30% setelah menggunakan teknologi IoT.\nPemerintah pun mendorong adopsi teknologi ini agar pertanian Indonesia semakin maju dan modern.', 'Budi Santoso', 'https://png.pngtree.com/thumb_back/fh260/background/20210906/pngtree-natural-green-farmland-green-simple-banner-image_805740.jpg', '2025-06-12 17:00:00', '2025-06-15 06:31:23', '2025-06-15 21:11:56'),
(3, 'Teknologi IoT Membantu Petani Meningkatkan Hasil Panen', 'Teknologi Internet of Things (IoT) kini semakin banyak digunakan di sektor pertanian Indonesia. Dengan alat sensor tanah dan cuaca yang terhubung ke internet, petani dapat memantau kondisi lahan secara real-time melalui smartphone.\r\nHal ini membantu petani dalam mengambil keputusan yang lebih tepat, seperti waktu penyiraman, pemupukan, dan penanaman.\r\nMenurut Budi Santoso, seorang petani di Jawa Tengah, hasil panennya meningkat hingga 30% setelah menggunakan teknologi IoT.\r\nPemerintah pun mendorong adopsi teknologi ini agar pertanian Indonesia semakin maju dan modern.\r\n\r\nTeknologi Internet of Things (IoT) kini semakin banyak digunakan di sektor pertanian Indonesia. Dengan alat sensor tanah dan cuaca yang terhubung ke internet, petani dapat memantau kondisi lahan secara real-time melalui smartphone.\r\nHal ini membantu petani dalam mengambil keputusan yang lebih tepat, seperti waktu penyiraman, pemupukan, dan penanaman.\r\nMenurut Budi Santoso, seorang petani di Jawa Tengah, hasil panennya meningkat hingga 30% setelah menggunakan teknologi IoT.\r\nPemerintah pun mendorong adopsi teknologi ini agar pertanian Indonesia semakin maju dan modern.\r\n\r\nTeknologi Internet of Things (IoT) kini semakin banyak digunakan di sektor pertanian Indonesia. Dengan alat sensor tanah dan cuaca yang terhubung ke internet, petani dapat memantau kondisi lahan secara real-time melalui smartphone.\r\nHal ini membantu petani dalam mengambil keputusan yang lebih tepat, seperti waktu penyiraman, pemupukan, dan penanaman.\r\nMenurut Budi Santoso, seorang petani di Jawa Tengah, hasil panennya meningkat hingga 30% setelah menggunakan teknologi IoT.\r\nPemerintah pun mendorong adopsi teknologi ini agar pertanian Indonesia semakin maju dan modern.\r\n\r\nTeknologi Internet of Things (IoT) kini semakin banyak digunakan di sektor pertanian Indonesia. Dengan alat sensor tanah dan cuaca yang terhubung ke internet, petani dapat memantau kondisi lahan secara real-time melalui smartphone.\r\nHal ini membantu petani dalam mengambil keputusan yang lebih tepat, seperti waktu penyiraman, pemupukan, dan penanaman.\r\nMenurut Budi Santoso, seorang petani di Jawa Tengah, hasil panennya meningkat hingga 30% setelah menggunakan teknologi IoT.\r\nPemerintah pun mendorong adopsi teknologi ini agar pertanian Indonesia semakin maju dan modern.', 'Budi Santoso', 'https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=600&q=80', '2025-06-12 17:00:00', '2025-06-15 06:31:23', '2025-06-15 06:48:17'),
(4, 'Teknologi IoT Membantu Petani Meningkatkan Hasil Panen', 'Teknologi Internet of Things (IoT) kini semakin banyak digunakan di sektor pertanian Indonesia. Dengan alat sensor tanah dan cuaca yang terhubung ke internet, petani dapat memantau kondisi lahan secara real-time melalui smartphone.\r\nHal ini membantu petani dalam mengambil keputusan yang lebih tepat, seperti waktu penyiraman, pemupukan, dan penanaman.\r\nMenurut Budi Santoso, seorang petani di Jawa Tengah, hasil panennya meningkat hingga 30% setelah menggunakan teknologi IoT.\r\nPemerintah pun mendorong adopsi teknologi ini agar pertanian Indonesia semakin maju dan modern.\r\n\r\nTeknologi Internet of Things (IoT) kini semakin banyak digunakan di sektor pertanian Indonesia. Dengan alat sensor tanah dan cuaca yang terhubung ke internet, petani dapat memantau kondisi lahan secara real-time melalui smartphone.\r\nHal ini membantu petani dalam mengambil keputusan yang lebih tepat, seperti waktu penyiraman, pemupukan, dan penanaman.\r\nMenurut Budi Santoso, seorang petani di Jawa Tengah, hasil panennya meningkat hingga 30% setelah menggunakan teknologi IoT.\r\nPemerintah pun mendorong adopsi teknologi ini agar pertanian Indonesia semakin maju dan modern.\r\n\r\nTeknologi Internet of Things (IoT) kini semakin banyak digunakan di sektor pertanian Indonesia. Dengan alat sensor tanah dan cuaca yang terhubung ke internet, petani dapat memantau kondisi lahan secara real-time melalui smartphone.\r\nHal ini membantu petani dalam mengambil keputusan yang lebih tepat, seperti waktu penyiraman, pemupukan, dan penanaman.\r\nMenurut Budi Santoso, seorang petani di Jawa Tengah, hasil panennya meningkat hingga 30% setelah menggunakan teknologi IoT.\r\nPemerintah pun mendorong adopsi teknologi ini agar pertanian Indonesia semakin maju dan modern.\r\n\r\nTeknologi Internet of Things (IoT) kini semakin banyak digunakan di sektor pertanian Indonesia. Dengan alat sensor tanah dan cuaca yang terhubung ke internet, petani dapat memantau kondisi lahan secara real-time melalui smartphone.\r\nHal ini membantu petani dalam mengambil keputusan yang lebih tepat, seperti waktu penyiraman, pemupukan, dan penanaman.\r\nMenurut Budi Santoso, seorang petani di Jawa Tengah, hasil panennya meningkat hingga 30% setelah menggunakan teknologi IoT.\r\nPemerintah pun mendorong adopsi teknologi ini agar pertanian Indonesia semakin maju dan modern.', 'Budi Santoso', 'https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=600&q=80', '2025-06-12 17:00:00', '2025-06-15 06:31:23', '2025-06-15 06:48:17');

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
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(11, 'App\\Models\\User', 10, 'auth_token', 'd698d6b7374590ed6619b1c6c6f24a56abdf726b5d68d8999476654e628357f8', '[\"*\"]', NULL, NULL, '2024-11-27 03:30:00', '2024-11-27 03:30:00'),
(12, 'App\\Models\\User', 1, 'auth_token', 'fcd7dc8fff9f94f1cf2075f35c1639f73765445a9ee16e96fad35a8c05a28ea7', '[\"*\"]', NULL, NULL, '2024-11-27 03:55:41', '2024-11-27 03:55:41'),
(13, 'App\\Models\\User', 10, 'auth_token', '27dfbaa2a5abde231e36032d7d8b27764c9a8acb505da488495fb94aca9d3ea0', '[\"*\"]', NULL, NULL, '2024-11-27 03:58:33', '2024-11-27 03:58:33'),
(14, 'App\\Models\\User', 10, 'auth_token', 'a2c5a825489fdcd761dc7bb1eb2603c95d720cc200332e35a8ee8b8695d99742', '[\"*\"]', NULL, NULL, '2024-11-27 03:58:52', '2024-11-27 03:58:52'),
(15, 'App\\Models\\User', 10, 'auth_token', '0b2336b7b27a1def3befb3a3b2027b11407776bdc562bc2622fd8013bb313a3b', '[\"*\"]', NULL, NULL, '2024-11-27 04:00:29', '2024-11-27 04:00:29'),
(16, 'App\\Models\\User', 1, 'auth_token', 'a9014aabe33a8f01dd3d92f3e1c564e79774ffc8f33bd76526844f336289add2', '[\"*\"]', '2024-11-27 04:18:12', NULL, '2024-11-27 04:06:38', '2024-11-27 04:18:12'),
(17, 'App\\Models\\User', 10, 'auth_token', '28abb75544f5834ffb53bb764223c24f8b39681c952f0443a09f2ac80f12313d', '[\"*\"]', NULL, NULL, '2024-11-27 04:08:55', '2024-11-27 04:08:55'),
(18, 'App\\Models\\User', 10, 'auth_token', '0637f99a685ac355c0b2651bf967fc020a895bf1fe369f2572f4514c1b23f9ac', '[\"*\"]', '2024-11-27 04:13:51', NULL, '2024-11-27 04:11:20', '2024-11-27 04:13:51'),
(19, 'App\\Models\\User', 10, 'auth_token', '523d6c62e5f7c9a05b8b128512aefad29eb4da8ebf5ed50c264ac5b69d747fde', '[\"*\"]', '2024-11-27 04:20:52', NULL, '2024-11-27 04:14:04', '2024-11-27 04:20:52'),
(20, 'App\\Models\\User', 10, 'auth_token', '95958cbd3e3ed552bb5a3c0f9ea958207aa8c7f130f85471a979715696976947', '[\"*\"]', NULL, NULL, '2024-11-27 04:25:21', '2024-11-27 04:25:21'),
(21, 'App\\Models\\User', 10, 'auth_token', '8c91e10e4d6604c875c75dd74054860194f46c0e9472f809cc60945d72431806', '[\"*\"]', NULL, NULL, '2024-11-27 04:30:57', '2024-11-27 04:30:57'),
(22, 'App\\Models\\User', 1, 'auth_token', '9096cb0fcf6fdc2e0c3481a9282124ca50900ac4ed5a32b0036498fd5557289b', '[\"*\"]', NULL, NULL, '2024-11-27 04:40:19', '2024-11-27 04:40:19'),
(23, 'App\\Models\\User', 10, 'auth_token', '9b554512d8184f7689e0a76aa4a4ed2244ba7525b2314ea12dd18dd2b8628cca', '[\"*\"]', NULL, NULL, '2024-11-27 04:40:30', '2024-11-27 04:40:30'),
(42, 'App\\Models\\User', 12, 'auth_token', '0ed9f74e5f9cee0f902096849d41e839569177a681d634fc23665a0979f4ca17', '[\"*\"]', NULL, NULL, '2024-12-10 18:20:36', '2024-12-10 18:20:36'),
(43, 'App\\Models\\User', 12, 'auth_token', 'bb7aa9061b45de0f73ed2610cdb5ac948cc8c879fdc33b2f407c7fdcdefd51e4', '[\"*\"]', NULL, NULL, '2024-12-11 21:33:44', '2024-12-11 21:33:44'),
(47, 'App\\Models\\User', 12, 'auth_token', 'a39c3b365a2970b20f3cf6bb84e18648dbb93beef4b2cbfa41c7695eb70ddcf6', '[\"*\"]', NULL, NULL, '2024-12-22 22:14:48', '2024-12-22 22:14:48'),
(145, 'App\\Models\\User', 13, 'auth_token', '15d1b6debdbdc14983f5b790387808d9935aa71c806d4582459f32f80e45e55f', '[\"*\"]', '2025-07-28 01:35:06', NULL, '2025-07-27 22:01:33', '2025-07-28 01:35:06'),
(146, 'App\\Models\\User', 13, 'auth_token', '1daaecd74ca117e2ca4da4a8b9f86fc1e942321d95ab25c0ec51643f79b824c1', '[\"*\"]', '2025-07-27 22:04:09', NULL, '2025-07-27 22:04:07', '2025-07-27 22:04:09'),
(147, 'App\\Models\\User', 13, 'auth_token', 'd540e5bf2588db847c65ee925eaacc6f2f708da9a8fbf3c46e2d6f915f0ac2d1', '[\"*\"]', '2025-07-28 23:18:08', NULL, '2025-07-27 22:05:14', '2025-07-28 23:18:08'),
(148, 'App\\Models\\User', 13, 'auth_token', '7d774b82c318bb55a40405911b1e90ac62da28f535d00790124d92633a747250', '[\"*\"]', '2025-09-21 21:08:18', NULL, '2025-07-27 22:13:30', '2025-09-21 21:08:18'),
(149, 'App\\Models\\User', 13, 'auth_token', '8154ce58cce529e59252c1a989de43767e8e3c29ed8b438d291a61efadfcb068', '[\"*\"]', '2025-07-29 10:42:58', NULL, '2025-07-28 01:35:28', '2025-07-29 10:42:58'),
(150, 'App\\Models\\User', 13, 'auth_token', 'c2fa08932a33476fa98df8ce3a9a8b45e22786be8add8bd688a7dd091dc31431', '[\"*\"]', NULL, NULL, '2025-07-28 04:31:08', '2025-07-28 04:31:08'),
(151, 'App\\Models\\User', 22, 'auth_token', '5d08ebe1d27123ac553337cec5d364095c5407057f4addc06ed6eb18e267506b', '[\"*\"]', NULL, NULL, '2025-07-30 19:42:34', '2025-07-30 19:42:34'),
(152, 'App\\Models\\User', 13, 'auth_token', 'f75a1e38981e8db2fe532c4b0d473115e6192b8baaad839bff8e5b8f5afc3d69', '[\"*\"]', NULL, NULL, '2025-07-30 19:50:53', '2025-07-30 19:50:53');

-- --------------------------------------------------------

--
-- Table structure for table `pupuk`
--

CREATE TABLE `pupuk` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_pupuk` varchar(20) NOT NULL,
  `jenis` varchar(30) NOT NULL,
  `takaran_pupuk` double NOT NULL,
  `harga` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
('1QcOCXz8Z1NYghrAkOGXK9LiePpFxO8DLujHOz5i', 10, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOXhiaVlyZlJDREhKWDJidGlLaVZLb2twSjZuMVcxWHZFYWtCbnFEUSI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTA7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1732707393),
('3H6KtAFfYexirvkRLUJSVUmlM8JbpyJRgrFFRWXR', 10, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaVlsQWlvb01rSVY0NTgyZ2JFS0hTRThPN09GWVlxVjdRajdsMGVseiI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTA7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1732705113),
('5mvEerPwUy1ELk0DDaLe36PJ9MVzOjYzMWzDTGi9', 1, '127.0.0.1', 'curl/8.9.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibmlESk45M2xDekllcU9peTVDelY0S3NkZk1GT1ByWmFoTDJBb1p4YyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvdXNlciI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1732706293),
('68E6ZhAny76ZiysKNqz9b4gx2Cu5XiHs6EfcJfKi', NULL, '127.0.0.1', 'Mozilla/5.0 (iPhone; CPU iPhone OS 16_6 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/16.6 Mobile/15E148 Safari/604.1 Edg/131.0.0.0', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiOUVqQTNPdW9hajhSTnFldHhQM2pxRHVTQVJOWEY5QmZPNWlVS2g5WCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1732700347),
('6uw3Pk0NYhOhAlJjJkaGsVXs8LxZINrZ95eir43G', 10, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMWJNdXpFRG42UnZOZG1BelNVbG4wYTBuWDBLT21pcDJJcGZiWGw4ayI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTA7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1732701778),
('7g6PC3SJBVILwFQWJdEtIwkeQBc6RwFZjMWOCiVn', 10, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoienJmdWRyUFdMMllWYW0yTHZjNm92b1RER3VwQXVMU3hGbHVpRk1FRCI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTA7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1732707057),
('9JhLlYOdamqx4tLujTDXdNMPRucoui9XoqBuN6WV', NULL, '127.0.0.1', 'Mozilla/5.0 (iPhone; CPU iPhone OS 16_6 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/16.6 Mobile/15E148 Safari/604.1 Edg/131.0.0.0', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoibU9NVFVhQ2oxN2QzeVVzMzFqMGM1VURDaEIycENQUGRCRHQwdjllQSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1732700040),
('ACchnWXizwxqGzuw2hFr1J2gQM9c6BNNjMg3GHib', NULL, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWFNWc01CSHJvTk9GRlM5bjN0eVFLb0JwdmR0YUsxSTFVWVpHOGJIViI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC91c2VyIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1732702590),
('b9MHRofs63uAj2D0C8rvDVr1hUmnyB34NN4ORSxH', 10, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVWFkTGxIYTQ0NktUY0kzS0s5dVAya29CTkQzUzJudXBPRlJJOFlCTyI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTA7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1732705735),
('bYipcpu6S9nTwCmYj3I0XZIwsSkYcyhZGhXK7cO8', 10, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU1pzWmlZS3JndHhZeFoxd3ZQTDRyN1p4NUtOU3ZSWkdGbzBCR2lteCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvdXNlciI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1732706045),
('cPt30MRC47Si8CMioU84tGlhUf6hFbPRCC92Jrl1', 10, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicTZaQ0tNU2UxZGY0ZDZnUEM3WUlVbG9YWjdQV2xjOVRCUXF5bmJLNyI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTA7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1732706044),
('ctVc1vvj89D0yKAxjXiQkri2nHOtcYXVpObGdfMh', 10, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMHIwSVlEV2J4dUlYYk1QVFA1RFc0cWhjTVU4Slg1b2x0SEhnWG95MSI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTA7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1732702132),
('DV9EqknQax5N6cSQIXBVTd4oWvw46KdjvR367oTn', 10, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZng4RG9VMWRoTUJ6aVoyTDNUYkltTERUSVFXeWNORHdEQkJFOGV2UyI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTA7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1732703229),
('EFebthaR81hyNRGlPYOp7e9nuOWWqWs5oSsA7o6z', NULL, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZnhKUk9sdWJTYmRuYWVyM1BIUVFtT1RscGlEOU13TlNVVXFCVnFtUyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC91c2VyIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1732702334),
('FlBcmOJcX5HlTidAC7WkavvKmdRm3PVoIb2ppwnb', 10, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMVJWUFBRY1dzanNiUHBiZlhPYlRZSEVMSllvYTZwazUwZG9TT00zdCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvdXNlciI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1732706172),
('fY4SSBAEsv2Px66MPSX3yrQnPYHNiHWIyOy43dZV', NULL, '127.0.0.1', 'Mozilla/5.0 (iPhone; CPU iPhone OS 16_6 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/16.6 Mobile/15E148 Safari/604.1 Edg/131.0.0.0', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiS1V1TXpyVnFtZE9xQzlYcnM0UkF0dlFhM0l2aHFIRWxJT1pDZUM0TCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1732700526),
('HDkEk1IKwDIXlTjisDKZ7nnzKMpZlguRwAvAL9p4', 10, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNkMwWWRvUksxbTFLNzlWNmx0ejhqYkdGdHozMG5hUk0yemtpN3cxOSI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTA7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1732701291),
('heyBcHRW3Jg1IJ98JCSMEjbu49yfMHk1Dnzf0ZA3', 10, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidmR2WjRxbUFKZU9ibzVjNU02b2ZTYldTU2tpcjZ5WDFFdmtsUWhsbyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvdXNlciI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1732706028),
('hQAw8PnLkvrCoHo4Z7ngnonwbmnYmXLicbk7tZIa', NULL, '127.0.0.1', 'Mozilla/5.0 (iPhone; CPU iPhone OS 16_6 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/16.6 Mobile/15E148 Safari/604.1 Edg/131.0.0.0', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoid1dWdHM1eVl2MDFHQTJEajJzRXZNbEowVTRRd0dNdEZSYmpxWm41WiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1732700305),
('i9iZ5PExJRZz1998j1pYiBZFfXwAnq0dXgfjIJJn', NULL, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiNTBXaWdKSDl2em50Sk5odjdoZGc5TTAzb2lybjM1Y290RjdaQlF0QiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1732701761),
('JBgwuAtR8JPr9G2EQjdclofWRa1Gu0aHIgWPn4DV', 10, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWkpJQ2lZNXA3TkhKNU9yOERCMzE0R2lJTVpuUUlTT3B3WWJmTWs5MiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvdXNlciI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1732706032),
('JrllrtI4016wNwesrHpZkRcwk2o4HfR1q4oRbiOF', NULL, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ1JJZXhJeXBleEVrcEFtdlVXS051Qm1RbGc2eGlHNEk2SUpGelBxRyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC91c2VyIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1732702323),
('KzUj0I861PvmFxpmKQ8SRHtQevtGPJYwDRSaNhzJ', 10, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUVpBRDBJVUdaeVI5aG5KM2JMRFFOcUM2RzI5QmhUbWwzUlFvajFNQiI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTA7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1732705132),
('lAsfwXc6XaMfOtCXMiNHUdo9CV2a6Fibg4m3vsmb', 10, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaWRHQUVkWWZocnh6R09idlM1cE5MWkZ6aG9rc0ZzdFlCQXU0bXY4NCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvdXNlciI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1732706022),
('lB9ovzsX9VTb9ZGbELPDoRV3q8bIHbTQoh1iuIlU', 10, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRVFwR1Nla1J1QjYxQk94TGFoS2JNRVpHcWh1YnBCQk5tc05uVjc4OCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvdXNlciI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1732706451),
('LL9rdzyioSPV3Mcj3FcbZLL5FSSEIR38RtdhFEPt', NULL, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiamIzenhSVHJEbDNlWFh2VnhoQ2l2ZFRKSVg5MDRnVnBJaDRxMUxjRSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC91c2VyIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1732702590),
('Loy9u5tbaVr6KiDlc2MatzsisLNMUO5MR2q76Rvr', NULL, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY2V4VGhidzN0ejlQdlpjVEZYNmNmT2JPdkVOM0NOdm95aENFUXRNcCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC91c2VyIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1732702307),
('lXfKyly71fGOQTlhYGTbr8djJCdR3ZCNOWnPOKx4', 1, '127.0.0.1', 'PostmanRuntime/7.42.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiSUczbVRyU2Q0VWpmS3Q1dkwxNFlsOXNsNTJ6NUlkdzNhbmE3SEphSSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjE7fQ==', 1732707619),
('mjQAMvxwlva756E6nO3gvk1JoUc2CWxZQOrsUAdY', 10, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNmNMeE9jNjBPdFc4a05tUzNSSkhIWlVyUjVTSWRpUlA4WWN2VzJyQyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvdXNlciI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1732705918),
('mrCcfXkVxcLArHqpBDJmLNuZt4JsKIgQsJKysfCA', 10, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNlBmOEdJM2dKTkE2RURmYVF1aEdnVzBid25UQkkzZkkwUnhYYURYRSI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTA7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1732701098),
('PG0HnI8d6ZuLVhgPynn9CtasBVOFH9ngzbZ3G2jO', 10, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT3NjekVldmh2VFBNY0JSak52ajJCeGN3aXA1VHpHMHRxSm9tMmRMNSI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTA7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1732702694),
('PVI7HO8CLy2b2SSYoSlff3tiYCvL2NkfFgXnO1Sv', 10, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZXowMzE4M1R5aHBvcWN4bWxIZ01HYUNscU9NVllWNVNZb2JMYmlYVSI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTA7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1732703374),
('QHswqbLww7gTqziOh31iuJ1VISqLngcySiQpGK1i', NULL, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ2RCRkdPODVlTHppSXROcnZPT0doS2d6VGdtU2NsYWh3V3BtaXUwWiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC91c2VyIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1732702323),
('qHzgdpNmAk5ZXewuEcGlrHsqHTOHs285sJvbVc9E', 10, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUHJ6V0ptc21mVHZLeUFxMXBFMGJmbG84ZVNwMDA1YnVtakVGVzhLNCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvdXNlciI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1732706045),
('qSpA3x1KnWGLrxGTdHYdf050StTXxCWuJeDmRqvs', 10, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTHk4eWdIU2xCdG1QMktmOE80TU9DbUQ1OVR6Wm5WT0Q0elQ0RkVLOCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvdXNlciI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1732706029),
('rAxnuTwHG81oR3RwedexwL61Tg3OMgl7Q4Yy0xOo', 10, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR2hmTVhFUlpuMlNZdWFtclgzTWdLNFhyc2MyQlZaVGw3TWZtRmhwbyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvdXNlciI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1732706168),
('RccwtjN7XTRZUqJhN81BEdf3AbYAvDPNLPAyAURd', NULL, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN3F5SzN3VUZ2dTJJaGhPS1luM2ozNTgxRzI3UlA0NTR0WE9TbG9BcyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC91c2VyIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1732702305),
('rGj6uvK6NP5Zl4stpccWbTEPCcmoC7i6eLFhtTaF', 10, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTW9KenJRNUlibXRUdzV4d3VJdWlnMWFaNVFoRW9XUlA4NTlRZWJ1VyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvdXNlciI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1732706172),
('S7lCk7srQsG5oTl6QQ4S3sNVbMEK6GxeYFUw2kyE', 10, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNXFnd2ljN25vME5MV1AxTDdPZVgxR1ZYRjVnSGVNSHpUZ084dWVWeiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvdXNlciI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1732705918),
('SvCImbOqUqmhjvL7iykRUITEe9RYphQzcILRkWop', 10, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUzhLV242ZTFzZERvaUhpVU9FcU9LNDdvejFIYmFRT2Qwc1NoUU9oOCI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTA7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1732703400),
('tAgYNcS39JGK5tORZisVImynn2ADiTLSzen2uph7', 10, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMXZYWTZ2Nm1nSFRoZW1IRE91MERNUGYzcHRoMlN3VmFYcTF4Njc1MiI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTA7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1732706721),
('tls88y0sUtpl955xBuqeWkyCwuh2MrFgoCdKsyJE', 10, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidmJRazFsUUdIYnZrMlBYcXBzc0VsMTBldUlJb2pob0FxUlkzWUdjVyI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTA7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1732707385),
('tRdwAVXhMJm5OXnOzFDcQ0SLEPVKN8qHBT5yPvXx', 10, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaE9GMEU1QmpYdG01bmNRdTMxN2ptbDB3d1NYNkxoaE56ZXpBQXZvdCI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTA7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1732705229),
('VPpwn2LtdLIxXSl5yh3Avsb1qItWkssenGRNLHep', 10, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibWxpV2E2ZXlOZ0ZtZ1RHcDhNeTZTaGZZRXZrV01RRmh6eklrR2RyTyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvdXNlciI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1732706031),
('Wi0ByitOVL1jFV6mldA3Iv3yODX6BFBzGY6PNbK4', NULL, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiOWJWVTlPN2E5amR6bEVwWjM0VjRVN0pyZ0s4WXZDQkd3WDB0UnpSNiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1732701113),
('wimBPqL41tHuEKNsPgpa8ERQwc2NYYV5z8u9S46g', 10, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYmdmM0ducTlaRGlldEdpSXdURU1PdzVmeWdZYWxoYUNtZHdIT1lUMSI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTA7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1732705880),
('wns1xkNisjx9WhuwBPCJ2hWqEXetFxgywwQO18Cf', 10, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidDJndVdrZlJkeDhQZHdjc3FnVm5PMHduSWluRTNJVVpFTVF4eTlPNCI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTA7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1732702333),
('Wv9sERJCTjXWOmrar4t1M6uREOGybOzOSnxTVQdE', 10, '127.0.0.1', 'curl/8.9.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieE0xWUk1N3RKMTB5N3plc0tqd0dKWGp2Q05nZTVQd21HMVQ1c0dxbyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvdXNlciI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1732706271),
('YD6n7B0j40LEFdRPL4g0EWYxakZC7uP6yKtaVJ3k', 10, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic0hFWmxYSVRPZGRWd3ozbTY5bkJMUnBGZXVyUWVZRTRaY2cxNkFEVCI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTA7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1732707630),
('yezTxmWft1Kmd9CDBA8stOS2ksH7A0Wa40b8XrBM', NULL, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRWcxMjJUZXJmc3BXOHZQMlQwNmdob0xna1piVHhBMDFFbjNWU3FZRCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC91c2VyIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1732702306),
('YfkoWv79EkZ5tEvin4z1Ih4SV6eVS3DedkNNVwpr', NULL, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZWxkWWZvY3pZYXVTTG9EOEFtcmU0dEFtSkRpT0NIcG1lUHF4c2ZYSSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC91c2VyIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1732702334),
('ywrBJ1h3sjUqAD3M5a8XlZy2SEMubNDTNyhJPaFn', 10, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0; Nexus 5 Build/MRA58N) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36 Edg/131.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS2FSQ2tCQWNwS0pXbGJHSlM1RGVKcFZXRlV2SUtpcUt5WDh5UlRUcSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hcGkvdXNlciI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1732706452);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `id_alat` bigint(20) UNSIGNED DEFAULT NULL,
  `email` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(20) NOT NULL,
  `nama_pengguna` varchar(100) DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `id_alat`, `email`, `password`, `role`, `nama_pengguna`, `remember_token`, `created_at`, `updated_at`) VALUES
(13, 1, 'idnhalolearn@gmail.com', '$2y$12$LmerJg5MmvC9sw0R3EyIYOwKB208.6mpo6wshCCQiq1.hH8BjxQbu', 'user', 'Muhammad Farhan', NULL, '2024-11-27 08:17:31', '2025-07-20 20:15:35'),
(14, 1, 'idnhalotugas24@gmail.com', '$2y$12$jrnpLKTakNuTedKrsoeGQuVxhLkMf7QtNw.3dZgybLuH6n4UY0.LC', 'user', 'Justify24', NULL, '2025-05-18 11:18:21', '2025-05-18 11:18:21'),
(15, 1, 'halo24@gmail.com', '$2y$12$8eHoEB7v5KJIvKEOZOm5q.uAKrVu4zdY04F3iTQlBkzzLI0k9moJu', 'user', 'halo24', NULL, '2025-05-18 11:35:19', '2025-05-18 11:35:19'),
(16, 1, 'test1@gmail.com', '$2y$12$jqsNUJivzcVOQmxc7BKNmOcLp34DW5ec.Go1V7n3nHwNO1yUAEmuW', 'user', 'test1', NULL, '2025-05-18 11:39:39', '2025-05-18 11:39:39'),
(17, NULL, 'test2@gmail.com', '$2y$12$S/XGd/XHNJpcelM0QiOtF.NnZ2/5PzoRKODKktLcS7nI8/5PciHJa', 'user', 'test21', NULL, '2025-05-18 11:41:53', '2025-06-15 00:53:52'),
(20, 1, 'halo34@gmail.com', '$2y$12$apwZiRiTKJiL6.w1gEN8Muh9i8uYb1bFZ2buWdd9DkMXCOhLMwKCK', 'user', 'halo34', NULL, '2025-05-25 23:55:48', '2025-05-25 23:55:48'),
(21, NULL, 'halo35@gmail.com', '$2y$12$R/NepDaBuwJDLJbXd216yeK1vXwKlnJclsj4t13wiDG5rJB3qRoNS', 'user', 'halo35', NULL, '2025-05-26 00:02:10', '2025-05-26 14:58:47'),
(22, NULL, 'idnhaloadmin@gmail.com', '$2y$12$LmerJg5MmvC9sw0R3EyIYOwKB208.6mpo6wshCCQiq1.hH8BjxQbu', 'admin', 'Muhammad Farhan', NULL, '2024-11-27 08:17:31', '2025-05-26 14:47:34'),
(23, 1, 'halo90@gmail.com', '$2y$12$daJCFpiW56zY1ATQGfPkNeNO/8K2TFsXMXVA0MBvsYkVBfLca507e', 'user', 'asdawddw', NULL, '2025-06-15 00:32:00', '2025-06-15 00:43:46'),
(24, 1, 'beliau2@gmail.com', '$2y$12$R6rqarZnnLXyqP415U6qmuFxZxOw/z48pSgVvJUFFYotJMaT2bENa', 'user', 'kangujangaslimadiun', NULL, '2025-06-16 15:32:08', '2025-06-16 15:34:44'),
(25, NULL, 'halo1@gmail.com', '$2y$12$Q2PurWIrfydBtrPD1qzcrOr41eKptH/06WAvrcMThwQyULvlVamIG', 'admin', 'kangujang', NULL, '2025-06-16 15:45:23', '2025-06-16 15:45:41'),
(26, 1, 'farhan01@gmail.com', '$2y$12$aQkgf1l9zRoXLJmZA0gHP.AkkUcKqEaCZrWX7NNKGIaXawFKBIgrS', 'user', 'farhan01', NULL, '2025-07-20 21:56:31', '2025-07-20 21:57:56');

-- --------------------------------------------------------

--
-- Table structure for table `usersss`
--

CREATE TABLE `usersss` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `businesses`
--
ALTER TABLE `businesses`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `placeId` (`placeId`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `data_alat`
--
ALTER TABLE `data_alat`
  ADD PRIMARY KEY (`id_alat`);

--
-- Indexes for table `data_lahan`
--
ALTER TABLE `data_lahan`
  ADD PRIMARY KEY (`id_lahan`),
  ADD KEY `data_lahan_user_id_foreign` (`user_id`);

--
-- Indexes for table `data_sensor`
--
ALTER TABLE `data_sensor`
  ADD PRIMARY KEY (`id`),
  ADD KEY `data_sensor_id_lahan_foreign` (`id_lahan`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `hasil_analisis`
--
ALTER TABLE `hasil_analisis`
  ADD PRIMARY KEY (`id_hasil_analisis`),
  ADD KEY `hasil_analisis_id_monitoring_sensor_foreign` (`id_monitoring_sensor`);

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
-- Indexes for table `lokasi`
--
ALTER TABLE `lokasi`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `monitoring_sensor`
--
ALTER TABLE `monitoring_sensor`
  ADD PRIMARY KEY (`id`),
  ADD KEY `monitoring_sensor_id_lokasi_foreign` (`id_lokasi`),
  ADD KEY `monitoring_sensor_id_data_sensor_foreign` (`id_data_sensor`);

--
-- Indexes for table `news`
--
ALTER TABLE `news`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `pupuk`
--
ALTER TABLE `pupuk`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD KEY `users_id_alat_foreign` (`id_alat`);

--
-- Indexes for table `usersss`
--
ALTER TABLE `usersss`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `businesses`
--
ALTER TABLE `businesses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=404;

--
-- AUTO_INCREMENT for table `data_alat`
--
ALTER TABLE `data_alat`
  MODIFY `id_alat` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `data_lahan`
--
ALTER TABLE `data_lahan`
  MODIFY `id_lahan` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `data_sensor`
--
ALTER TABLE `data_sensor`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=66;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `hasil_analisis`
--
ALTER TABLE `hasil_analisis`
  MODIFY `id_hasil_analisis` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `lokasi`
--
ALTER TABLE `lokasi`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `monitoring_sensor`
--
ALTER TABLE `monitoring_sensor`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `news`
--
ALTER TABLE `news`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=153;

--
-- AUTO_INCREMENT for table `pupuk`
--
ALTER TABLE `pupuk`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `usersss`
--
ALTER TABLE `usersss`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `data_lahan`
--
ALTER TABLE `data_lahan`
  ADD CONSTRAINT `data_lahan_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `data_sensor`
--
ALTER TABLE `data_sensor`
  ADD CONSTRAINT `data_sensor_id_lahan_foreign` FOREIGN KEY (`id_lahan`) REFERENCES `data_lahan` (`id_lahan`) ON DELETE SET NULL;

--
-- Constraints for table `hasil_analisis`
--
ALTER TABLE `hasil_analisis`
  ADD CONSTRAINT `hasil_analisis_id_monitoring_sensor_foreign` FOREIGN KEY (`id_monitoring_sensor`) REFERENCES `monitoring_sensor` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `monitoring_sensor`
--
ALTER TABLE `monitoring_sensor`
  ADD CONSTRAINT `monitoring_sensor_id_data_sensor_foreign` FOREIGN KEY (`id_data_sensor`) REFERENCES `data_sensor` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `monitoring_sensor_id_lokasi_foreign` FOREIGN KEY (`id_lokasi`) REFERENCES `lokasi` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_id_alat_foreign` FOREIGN KEY (`id_alat`) REFERENCES `data_alat` (`id_alat`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
