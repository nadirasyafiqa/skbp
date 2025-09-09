-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 14, 2025 at 05:12 PM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `skbpsite`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(255) NOT NULL DEFAULT 'educator',
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Rodina Saldan', 'skbprodina@gmail.com', NULL, '$2y$12$tZWZoOht6tIzbe.pJXSduefgpOEezytPUVVSa6hWSg8QrEMHDWgTy', 'gb', NULL, '2025-03-21 05:41:39', '2025-03-21 05:41:39'),
(2, 'MUSTAFA KAMAL', 'skbpmustafa@gmail.com', NULL, '$2y$12$ExiB5I.rSrJUlScNKbFsUuDANgpIh.ArZm23MdFEtFBmYULEwj46y', 'educator', NULL, '2025-03-21 06:07:40', '2025-03-21 06:07:40'),
(3, 'Nadirasacdan', 'gb1234@gmail.com', NULL, '$2y$12$sejjAobM1OWMHsy1xjRAwuRc/7TYUMOIceJtcwfCLwQrh/dqLEhwi', 'gb', NULL, '2025-04-24 08:06:49', '2025-04-24 08:06:49');

-- --------------------------------------------------------

--
-- Table structure for table `announcements`
--

CREATE TABLE `announcements` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `content` text NOT NULL,
  `attachment` varchar(255) DEFAULT NULL,
  `status` enum('draft','published') NOT NULL DEFAULT 'draft',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `announcements`
--

INSERT INTO `announcements` (`id`, `user_id`, `content`, `attachment`, `status`, `created_at`, `updated_at`) VALUES
(2, 1, 'salam saya stress tapi hidup perlu diteruskan demi kelangsungan hidup', NULL, 'published', '2025-05-08 10:48:21', '2025-05-08 10:48:21'),
(4, 13, 'try lagi', NULL, 'published', '2025-05-08 11:02:20', '2025-06-05 06:24:12'),
(5, 1, 'test satu', NULL, 'published', '2025-05-08 11:02:46', '2025-05-08 11:02:46'),
(6, 13, 'test', NULL, 'published', '2025-05-08 11:02:58', '2025-05-08 11:02:58'),
(7, 1, 'haaaaa', NULL, 'draft', '2025-05-08 11:12:04', '2025-05-08 11:12:04'),
(8, 13, 'serabutnya benda ni haiya', NULL, 'published', '2025-05-10 09:44:15', '2025-05-10 09:44:15'),
(9, 1, 'penatlahhhhhhh', NULL, 'published', '2025-05-11 10:39:56', '2025-05-11 10:39:56'),
(11, 1, 'hello bitcheeessss', NULL, 'published', '2025-05-25 03:30:55', '2025-05-25 03:30:55'),
(12, 14, 'stressnyaaaaa', NULL, 'published', '2025-05-27 09:06:15', '2025-05-27 09:06:15'),
(13, 14, 'hellooo', NULL, 'published', '2025-05-28 08:23:23', '2025-05-28 08:29:25'),
(14, 14, 'Semua guru panitia bahasa melayu diminta hadir di bilik seminar pada jam 1.30 pm / 2/6/2025', NULL, 'published', '2025-06-06 03:24:23', '2025-06-06 03:24:23');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('rosmamalmi@gmail.com|127.0.0.1', 'i:2;', 1746898576),
('rosmamalmi@gmail.com|127.0.0.1:timer', 'i:1746898576;', 1746898576),
('skbpmustafa@gmail.com|127.0.0.1', 'i:1;', 1746898542),
('skbpmustafa@gmail.com|127.0.0.1:timer', 'i:1746898542;', 1746898542);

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
-- Table structure for table `kelabpersatuan`
--

CREATE TABLE `kelabpersatuan` (
  `id` int(11) NOT NULL,
  `nama_kejohanan` varchar(255) NOT NULL,
  `masa_kejohanan` time NOT NULL,
  `masa_tamat` time NOT NULL,
  `tarikh_kejohanan` date NOT NULL,
  `tempoh_hari` int(11) NOT NULL,
  `tempat_kejohanan` varchar(255) NOT NULL,
  `nama_jurulatih` varchar(255) DEFAULT NULL,
  `peringkat` enum('zon','daerah','negeri','kebangsaan') DEFAULT NULL,
  `pencapaian` text DEFAULT NULL,
  `pic_1` varchar(255) DEFAULT NULL,
  `pic1_description` varchar(255) DEFAULT NULL,
  `pic_2` varchar(255) DEFAULT NULL,
  `pic2_description` varchar(255) DEFAULT NULL,
  `pic_3` varchar(255) DEFAULT NULL,
  `pic3_description` varchar(255) DEFAULT NULL,
  `pic_4` varchar(255) DEFAULT NULL,
  `pic4_description` varchar(255) DEFAULT NULL,
  `disediakan` varchar(255) DEFAULT NULL,
  `disahkan` varchar(255) DEFAULT NULL,
  `status` enum('Pending','Approved','Rejected') NOT NULL DEFAULT 'Pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `kelab` enum('bahasa melayu','bahasa inggeris','stem','rukun negara','pendidikan islam','kebudayaan') NOT NULL,
  `comments` varchar(255) DEFAULT NULL,
  `dayCount` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kelabpersatuan`
--

INSERT INTO `kelabpersatuan` (`id`, `nama_kejohanan`, `masa_kejohanan`, `masa_tamat`, `tarikh_kejohanan`, `tempoh_hari`, `tempat_kejohanan`, `nama_jurulatih`, `peringkat`, `pencapaian`, `pic_1`, `pic1_description`, `pic_2`, `pic2_description`, `pic_3`, `pic3_description`, `pic_4`, `pic4_description`, `disediakan`, `disahkan`, `status`, `created_at`, `updated_at`, `kelab`, `comments`, `dayCount`) VALUES
(1, 'PERKHEMAHAM PANDU PUTERI', '00:00:08', '00:00:02', '2025-03-01', 5, 'PADANG SEKOLAH', 'sdsd', 'negeri', 'Penyertaan', 'uploads/1ANHsBkzAXajfdx87LKvGLMrjQfBzmG0JdHFBuWR.jpg', NULL, 'uploads/K9kpLOJ9z8YHNkqayW5wXE8XyjomsuuEUc9nTFLz.jpg', NULL, 'uploads/Bmz3M5bNk1nQwOptQXiUDCint94LxumFJFNypgvy.jpg', NULL, 'uploads/zhYBb8i7jdsARBc3XOtfqzFdKeeEeUfvYLqlS63T.jpg', NULL, 'nadira', 'RODINA BINTI SALDAN', 'Approved', '2025-03-12 08:12:45', '2025-06-05 15:46:56', 'bahasa melayu', NULL, 11),
(2, 'kejohanan bola sepak', '00:00:08', '00:00:09', '2025-03-10', 1, 'UTHM', 'sdsd', 'daerah', 'Tempat Ketiga', 'uploads/iZq22Nv8k94ngsl3RDqdnSIDYL4gDL1olelHkv8z.png', NULL, 'uploads/LxEJSrRecBPSL2Xw0LRCGU8WDM2LTIrGHM7Ww27W.png', NULL, 'uploads/k0zDSkIo3Ptu4DPfFnIwPOQuFUCSCER9RAgqu3HK.png', NULL, 'uploads/lCWNdsMNDgfoWKaXQNX2dIPZYFHPPbFQkUNHEeDW.png', NULL, 'nadira', 'RODINA BINTI SALDAN', 'Approved', '2025-03-19 09:20:52', '2025-06-05 15:46:59', 'kebudayaan', NULL, 9),
(3, 'BERCERITA', '00:00:10', '00:00:08', '2025-05-15', 6, 'UTHM', 'vdfvd', 'kebangsaan', 'Tempat Ketiga', 'uploads/trZuVzyt00VKuB6nyrmlEFEUNXfX1CHTRN9p0sZ6.png', NULL, 'uploads/6WeEWVi0Bvji3A2BwFzrTXsglWAdtfY0XCmBReAK.png', NULL, 'uploads/enDWcezZf2sJ5ULaKGzWIB0iQaDFKYgDSoRn0inY.png', NULL, 'uploads/2pi3CacW8KZbjuha42FHMAmOHs2sDe39RSeEZFnA.png', NULL, 'syafiqa here', 'RODINA BINTI SALDAN', 'Approved', '2025-05-22 08:40:20', '2025-06-05 15:49:57', 'bahasa melayu', NULL, 7),
(4, 'Pertandingan Puisi', '00:00:10', '00:00:12', '2025-05-07', 1, 'SK LKTP J11', 'MOHD SAMAD', 'daerah', 'Tempat Pertama', 'uploads/sUpEFovWEsnmqJowPMGT1m3fE52CgjVSH8uTaoaN.png', '1', 'uploads/yNBTGHbbZmjHS2SS2IdUCw92MJETJvLZhsSgTuRq.png', '2', 'uploads/0fXR3Hj1E0MNs3rGVCEd3L3nIRfDnFRIq5xwZucP.png', '3', 'uploads/B75PFydA0SSMQB1zz9FgDmgV41bBPqjMHQEiCW87.png', '4', 'AINA SAFIYYAH', 'RODINA BINTI SALDAN', 'Approved', '2025-06-03 10:14:57', '2025-06-05 15:50:00', 'bahasa melayu', NULL, NULL),
(6, 'gfddhfd', '00:00:08', '00:00:01', '2025-05-08', 1, 'SK LKTP J11', 'MOHD SAMAD', 'daerah', 'Tempat Ketiga', 'uploads/kcjXdKlzhIWF65H3ZuYYakvFWVxPicHzMnP59GWz.png', '1', 'uploads/YUKsTr5NuWgSDmzkbgo2EkQZ0KWhd2QQ5heQWRID.png', '2', 'uploads/E9e2u6wctiT2pMSB99sbjxXDZk5dgE1gtnUh1dIm.png', '3', 'uploads/IjZppFanGma9ptFwQzEphODEbtIk4HRHanjk2ukT.png', '4', 'AINA SAFIYYAH', 'RODINA BINTI SALDAN', 'Approved', '2025-06-03 10:16:41', '2025-06-05 15:50:03', 'bahasa melayu', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `kokoreport`
--

CREATE TABLE `kokoreport` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `nama_kejohanan` varchar(255) DEFAULT NULL,
  `masa_kejohanan` varchar(255) DEFAULT NULL,
  `masa_tamat` varchar(20) DEFAULT NULL,
  `tarikh_kejohanan` date DEFAULT NULL,
  `tempoh_hari` int(11) DEFAULT NULL,
  `tempat_kejohanan` varchar(255) DEFAULT NULL,
  `pencapaian` text DEFAULT NULL,
  `pic_1` varchar(255) DEFAULT NULL,
  `pic_2` varchar(255) DEFAULT NULL,
  `pic_3` varchar(255) DEFAULT NULL,
  `pic_4` varchar(255) DEFAULT NULL,
  `disediakan` varchar(255) DEFAULT NULL,
  `disahkan` varchar(255) DEFAULT NULL,
  `status` enum('pending','approved','rejected') DEFAULT 'pending',
  `comments` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kokoreport`
--

INSERT INTO `kokoreport` (`id`, `created_at`, `updated_at`, `nama_kejohanan`, `masa_kejohanan`, `masa_tamat`, `tarikh_kejohanan`, `tempoh_hari`, `tempat_kejohanan`, `pencapaian`, `pic_1`, `pic_2`, `pic_3`, `pic_4`, `disediakan`, `disahkan`, `status`, `comments`) VALUES
(6, '2024-12-23 05:39:39', '2025-01-13 13:26:09', 'perkhemahan', '8.00', '9.00', '2024-12-01', 2, 'smkjp', 'saguhati', 'uploads/Rev0hlIIFgYBPm7lEkBQolZSeo6rDzoKVuXYzitz.jpg', 'uploads/iO1P6ub0T1pcDip5Y1HmCE7Yez0RACnTQnbf7uL1.jpg', 'uploads/3YHfYCLgzysRw5r8VmjJkuZwCDQppuse5g99WUtY.jpg', 'uploads/OMVD1rboNV6OT3Yc6rASx4HDKtOgmeHYJOvrhyaX.jpg', 'nadira', 'syafiqa', 'pending', ''),
(7, '2025-01-08 08:04:41', '2025-01-13 13:22:11', 'perkhemahan', '8.00', '9.00', '2025-01-07', 3, 'smkjp', '4', 'uploads/i4bXUoPhDsoqQhZoSEsFaKhi7g1RgK5L8zagYdOG.png', 'uploads/NzUTKH83wbflcxrAct6VC8FBTkKj50aa540HOEo7.png', 'uploads/uqD1u1tvFTHUUwdkxB6zgSBEa3TkBeSab8VxgqD6.png', 'uploads/1MMdcU62qm080BasfM49M505qYL5bZolBu3xEqJo.png', 'saya', 'dia', 'pending', 'wrong date'),
(8, '2025-01-09 09:39:53', '2025-01-09 11:02:28', 'kejohanan bola sepak', '8.00', '9.00', '2025-01-17', 4, 'UTHM', 'Emas', 'uploads/WxQjz1YYIBx0E6ozQiM92NKtKntTMA9NpqlW5G23.png', 'uploads/AOqc4rHd8xC1eICH69qW3a630YMItiivgkTfkQ0N.png', 'uploads/84Ovy52CAiATQWTqkN3YLpw6UexXrq5JpdTszUpv.png', 'uploads/Qy1W4YtkbRi1jvBiYtjkuKvceVFmXh3sIctaIwJ8.png', 'nadira', 'diaa', 'approved', NULL),
(9, '2025-01-11 02:57:44', '2025-01-11 02:58:31', 'kejohanan balapan', '8.00', '9.00', '2025-01-02', 1, 'sk bp', 'Gangsa', 'uploads/muNrGwtD6g1e5sP0tmp9PAP9PnGel2R71k91cvsY.png', 'uploads/kwbr6G7I5YqqWX8N34liyzhNUS1Qo9s86L9MS28v.png', 'uploads/yMjr4bxc8JhVac490M5H6SStVCMI681G9Jp7XUHi.png', 'uploads/6TlLw6bgaWHUTYcvqFsIdAPDab3RMqn2iOsTuSr9.png', 'nadira', 'jehehe', 'approved', NULL),
(10, '2025-01-11 16:04:50', '2025-01-12 05:03:37', 'kejohanan bola keranjang', '8.00', '9.00', '2025-01-03', 2, 'skmkjp', 'Gangsa', 'uploads/iiejbYmaZdgW46A9bDRS9XDHaytZU1xR0176FqKE.png', 'uploads/UHLyL2m84PETNkQj3cVD9L9xOLi9S3MwDiG7cCpr.png', 'uploads/y7xzTVaBiIOIlUdNXXY1h9qd4aggAhWca68zTbFO.png', 'uploads/ehwqrdSOT3itF6OOuYGU4OfiADe2fhdOKftLwqHR.png', 'nadira', 'hehehh', 'approved', NULL),
(11, '2025-01-12 13:40:06', '2025-01-13 10:53:30', 'kejohanan balapan', '8.00', '9.00', '2025-01-06', 3, 'smkjp', 'Perak', 'uploads/w1DF4CSXbInDy6V93VMfWg7APnhQ6dWoITcTzNmm.png', 'uploads/NsWuSlKV2rE0hq3ilDUmS5VxthSoLEY6qxifr3m2.png', 'uploads/1tJge3FuMegtH0Joc1KjyVea2bSurhAfbYNKHkxg.png', 'uploads/9TogVtEjETrRjlDv5WNkkTugH5ksR8hqhFlG78kg.png', 'nadira', 'dd', 'approved', NULL),
(12, '2025-01-12 22:59:06', '2025-01-12 23:06:08', 'PROGRAM SAHSIAH DIRI', '8.00', '9.00', '2025-01-09', 2, 'UTHM', 'Tempat Pertama', 'uploads/LLHHo3nuMRL3MyYQB8SDouGSt7VkTPafyQW91W1s.png', 'uploads/vSJuttSnnmEpyQ5oXzU17PDzUMPJ7X95w7ApWCLE.png', 'uploads/b18p2VvX8IluLBOFD0YWTUDxO7k7wLGwgqqtsiSg.png', 'uploads/fncyVyo85vBNBHQdjaaNsJc36l3iRRzr4M6Xbo3T.png', 'nadira', 'ADMIN', 'approved', NULL),
(13, '2025-01-13 10:07:15', '2025-01-13 10:36:03', 'kejohanan bola sepak', '8.00', '9.00', '2025-01-16', 2, 'UTHM', 'Emas', 'uploads/W1jnVJU5KVo76hxzx0LC73oqNe3GI9TkvZfmURkA.png', 'uploads/Ts3neN5EjseU7Cq3hqRo1fnWc23W0GmqDnmsVc6H.png', 'uploads/TpbVm7avzbN3OIGzVwCjR3r0jXHIGrIhun2286HC.png', 'uploads/Cl4fPg5lXZIYdTdOqflqDO9vywSv2wt7mQmGaPOh.png', 'NADIRA SYAFIQA BINTI SACDAN', 'admin', 'rejected', 'Muat Naik Gambar'),
(14, '2025-01-13 13:08:49', '2025-01-13 18:49:01', 'kejohanan bola sepak', '8.00', '9.00', '2025-01-02', 1, 'smkjp', 'Perak', 'uploads/YtXaXGZkUFSTF0nRR7sjQ4ROH7pbB2GNNgUdiOt7.jpg', 'uploads/A42ArGGePp3zGhMpN7rnFymnWBwW1bow0ivIMx4R.jpg', 'uploads/EKHx5fy1K10HCTkEWUhcx5gLjGNmCWQuv5tgRSDY.jpg', 'uploads/sLnlHtdC6rNlChLEb7XlCTzpnVVwYbOXycmM7Ep1.jpg', 'nadira', 'admin', 'approved', NULL),
(15, '2025-01-13 13:23:03', '2025-01-13 13:30:50', 'Kejohanan Bola Tampar', '8.00', '9.00', '2025-01-03', 2, 'UTHM', 'Emas', 'uploads/BnviDcxnRfIaFwgyX0zmcqQX39TMAnckUlVPkSga.jpg', 'uploads/zOnFrhtHO7VqKVCh1ANdIVGlQF6lEasSxcnM9d0m.jpg', 'uploads/VsAlGR6W1mTpfEhLyxAr0A59YkiHOHnD3MAKZyGz.jpg', 'uploads/RseZeEBFuf9uZJtNPxE1KRUwpqLab8AOMijD86mf.jpg', 'nadira', 'admin', 'rejected', 'Betulkan Tarikh Kejohanan'),
(16, '2025-01-13 14:40:17', '2025-01-13 15:35:22', 'KEJOHANAN MERENTAS DESA', '8.00', '12.00', '2025-01-11', 1, 'SK J18', 'Emas', 'uploads/6kbTgko1ZfVbW7kFWg50Iq5dxBpaXb7iehZ01h3g.jpg', 'uploads/pGQw3jpmuncWO5mXz9wTOp9TWuMcejFUcKMa4fZQ.jpg', 'uploads/XpRy5OEYwdLNzZ2h7Ur8o9oUgxpSfMK1nnGlABQo.jpg', 'uploads/DJdcf5jOuPX33aGXDFtLL50uFCR6yamwvznZF5hG.jpg', 'nadira', 'RODINA BINTI SALDAN', 'approved', NULL),
(17, '2025-01-13 15:37:20', '2025-01-13 15:49:37', 'KEJOHANAN TARIK TALI', '8.00', NULL, '2025-01-03', 1, 'SK JALAN DATO ONN', 'Emas', 'uploads/WNrwlG86YgJ6wXATYs1nk8v0jrI935fylARovULF.jpg', 'uploads/XXdNi9vl3cfBFC71cK6ZmiYrxRYN9OoEYRyPuqoP.jpg', 'uploads/sbz1lEzjESYO0JPIFGLaPevRq2FxnIVEZGaZiSnf.jpg', 'uploads/F9NKMCz81VxrfqVh9lYcPHk53nPZSao7yH4GCsXT.jpg', 'nadira', 'RODINA BINTI SALDAN', 'approved', 'Betulkan Nama Kejohanan'),
(18, '2025-01-13 17:54:17', '2025-01-13 17:57:26', 'KEJOHANAN BOLA SEPAK', '8.00', NULL, '2025-01-10', 1, 'UTHM', 'Emas', 'uploads/6tNLSZcXmZKxyz70qZOoeeOoiVfVGVgOB40hv6t7.jpg', 'uploads/TR8bwmDUUmlvxLpZRfHkvWPWxXuFVoJ4sI7SoTUK.jpg', 'uploads/bSDMCSx0fqoIos8KROUJprY7lupbcRrmwuj6VgLB.jpg', 'uploads/FX06KMfQY50vSJDEbU9k09wAqpbb3X8R8aYLKXjd.jpg', 'DR ROSMA', 'RODINA BINTI SALDAN', 'approved', NULL),
(19, '2025-03-09 06:40:34', '2025-03-09 06:40:34', 'KEJOHANAN BOLA SEPAK', '8.00', NULL, '2025-03-01', 1, 'SK BANDAR PUSAT', 'Emas', 'uploads/GaoHMVE6KifvqmUwTK1b1aHHGVSmWply130HMnb8.png', 'uploads/MNHnHcmvVozWExMn0zEnjmckY46QZuJ2n9OOZ9iJ.png', 'uploads/ObbJqd2D9Unw7zratuJrovFz0RziYHOlItH7Egz4.png', 'uploads/8S7i5Bv3m0oUK7cuchocq5VTxv19U3hiWp09T5oy.png', 'nadira', 'RODINA BINTI SALDAN', 'pending', NULL),
(20, '2025-03-10 04:57:35', '2025-03-20 21:16:23', 'KEJOHANAN BOLA SEPAK', '8.00', NULL, '2025-03-12', 1, 'UTHM', 'Emas', 'uploads/5Jdkg59GDcHZ5IhZpFHFxwpJ7KyYGnUOTewmIdup.png', 'uploads/jOGDU2BUpkia5yT9FIpVbyNJvWPDXHB61KflyTZO.png', 'uploads/RZpKeYeSA8iVWlBYwqtQVrfJ3JK2hdxhCuqGFccq.png', 'uploads/LcoFRAK145QFl0oFPhdklXVY47ZVxTxz1JFgAFTF.png', 'nadira', 'RODINA BINTI SALDAN', 'approved', NULL);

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
(4, '2024_12_20_172430_create_kokoreport_table', 2),
(5, '2024_12_22_174955_create_kokoreports_table', 3),
(6, '2024_12_22_180425_create_koko_reports_table', 4),
(7, '2024_12_22_184426_create_kokoreport_table', 5),
(8, '2025_01_07_183939_create_permission_tables', 6);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `link` varchar(255) DEFAULT NULL,
  `is_read` tinyint(1) DEFAULT 0,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `title`, `message`, `link`, `is_read`, `read_at`, `created_at`, `updated_at`) VALUES
(59, 16, 'Report Approved', 'Your Unit Uniform report has been approved.', 'http://127.0.0.1:8000/unitberuniform-report', 0, NULL, '2025-05-29 21:40:21', '2025-05-29 21:40:21'),
(67, 1, 'Report Approved', 'Your Unit Uniform report has been approved.', 'http://127.0.0.1:8000/unitberuniform-report', 0, NULL, '2025-06-03 00:08:56', '2025-06-03 00:08:56'),
(72, 13, 'New Report Submitted', 'AINA SAFIYYAH has resubmitted a Program Sekolah report.', 'http://127.0.0.1:8000/programsekolah-report', 0, NULL, '2025-06-06 12:22:39', '2025-06-06 12:22:39'),
(73, 13, 'New Report Submitted', 'AINA SAFIYYAH has submitted a Program Sekolah report.', 'http://127.0.0.1:8000/programsekolah-report', 0, NULL, '2025-06-11 18:17:01', '2025-06-11 18:17:01'),
(74, 14, 'Report Approved', 'Your Unit Uniform report has been approved.', 'http://127.0.0.1:8000/programsekolah-report', 0, NULL, '2025-06-11 18:18:30', '2025-06-11 18:18:30');

-- --------------------------------------------------------

--
-- Table structure for table `panitia`
--

CREATE TABLE `panitia` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_program` varchar(255) NOT NULL,
  `tarikh_program` date NOT NULL,
  `masa_program` varchar(255) NOT NULL,
  `masa_tamat` varchar(255) NOT NULL,
  `tempoh_hari` varchar(255) NOT NULL,
  `tempat_kejohanan` varchar(255) NOT NULL,
  `badanberuniform` varchar(255) DEFAULT NULL,
  `pencapaian` varchar(255) DEFAULT NULL,
  `pic_1` varchar(255) DEFAULT NULL,
  `pic_2` varchar(255) DEFAULT NULL,
  `pic_3` varchar(255) DEFAULT NULL,
  `pic_4` varchar(255) DEFAULT NULL,
  `pic1_description` text DEFAULT NULL,
  `pic2_description` text DEFAULT NULL,
  `pic3_description` text DEFAULT NULL,
  `pic4_description` text DEFAULT NULL,
  `anjuran` varchar(255) DEFAULT NULL,
  `objectif` text DEFAULT NULL,
  `kekuatan_program` text DEFAULT NULL,
  `kelemahan_program` text DEFAULT NULL,
  `penambahbaikan` text DEFAULT NULL,
  `disediakan` varchar(255) DEFAULT NULL,
  `disahkan` varchar(255) DEFAULT NULL,
  `status` varchar(20) DEFAULT 'Pending',
  `rejection_reason` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `dayCount` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `panitia`
--

INSERT INTO `panitia` (`id`, `nama_program`, `tarikh_program`, `masa_program`, `masa_tamat`, `tempoh_hari`, `tempat_kejohanan`, `badanberuniform`, `pencapaian`, `pic_1`, `pic_2`, `pic_3`, `pic_4`, `pic1_description`, `pic2_description`, `pic3_description`, `pic4_description`, `anjuran`, `objectif`, `kekuatan_program`, `kelemahan_program`, `penambahbaikan`, `disediakan`, `disahkan`, `status`, `rejection_reason`, `created_at`, `updated_at`, `dayCount`) VALUES
(5, 'TEROKA DUNIA SAINS', '2025-05-14', '8.00', '12.00', '1', 'DEWAN TERBUKA DSI', 'Sains', 'Cemerlang', 'uploads/gEM4d6wcgpNm0TkZB9cirTGDHQdrmNsRoYqQrsfs.png', 'uploads/9BJZAX7U0zVqNCvlf6aGdZaWIckvPOkB5yyPwjMT.png', 'uploads/uMrhn71VugKEzlNncIniBUdhXyd1AFHQ5AAL4zI5.png', 'uploads/pK0RpRhr6QGmY13y86uSSlr76RNk408vCg6T5pIT.png', 'Pelajar hadir', 'ceramah utama', 'aktivit kelas', 'bersurai', 'RHB BANK', '1. menam bah minat dunia sains kepada pelajar\r\n2. sifat jati diri\r\nsayangi dunia kita', '1. pelajar semangat\r\n2. pelajar duduk diam', '1. tempat kurang sesuai', NULL, 'AINA SAFIYYAH', 'RODINA BINTI SALDAN', 'approved', NULL, '2025-05-27 04:13:45', '2025-05-27 07:23:22', 13);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `password_reset_tokens`
--

INSERT INTO `password_reset_tokens` (`email`, `token`, `created_at`) VALUES
('nadirasacdan10@gmail.com', '$2y$12$8XH3j3et/xwi45/bUeQ9l.baDbZ0pngl3olHfM6R2g7kIGcgR2Vfu', '2025-04-17 20:53:15');

-- --------------------------------------------------------

--
-- Table structure for table `perhimpunan_reports`
--

CREATE TABLE `perhimpunan_reports` (
  `report_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `masa_perhimpunan` varchar(10) NOT NULL,
  `tarikh_perhimpunan` date NOT NULL,
  `hari_perhimpunan` varchar(10) NOT NULL,
  `tempat_perhimpunan` varchar(255) NOT NULL,
  `agenda` varchar(500) NOT NULL,
  `gurubertugas_1` varchar(255) NOT NULL,
  `gurubertugas_2` varchar(255) NOT NULL,
  `gurubertugas_3` varchar(255) NOT NULL,
  `gurubertugas_4` varchar(255) NOT NULL,
  `gurubertugas_5` varchar(255) NOT NULL,
  `disediakan` varchar(50) NOT NULL,
  `disahkan` varchar(50) NOT NULL,
  `approve_status` enum('approved','rejected','pending') NOT NULL DEFAULT 'pending',
  `comments` text DEFAULT NULL,
  `dayCount` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `perhimpunan_reports`
--

INSERT INTO `perhimpunan_reports` (`report_id`, `created_at`, `updated_at`, `masa_perhimpunan`, `tarikh_perhimpunan`, `hari_perhimpunan`, `tempat_perhimpunan`, `agenda`, `gurubertugas_1`, `gurubertugas_2`, `gurubertugas_3`, `gurubertugas_4`, `gurubertugas_5`, `disediakan`, `disahkan`, `approve_status`, `comments`, `dayCount`) VALUES
(1, '2025-01-11 16:12:01', '2025-05-08 05:48:19', '8.00', '2024-12-29', 'ISNIN', 'DATARAN', 'tiada', 'saya', 'saya', 'saya', 'saya', 'saya', 'nadira', 'RODINA BINTI SALDAN', 'pending', NULL, 14),
(2, '2025-01-12 13:40:40', '2025-01-12 13:40:40', '8', '2025-01-08', 'isnin', 'DATARAN', 'tiada', 'saya', 'saya', 'saya', 'saya', 'saya', 'nadira', 'dd', 'pending', NULL, 4),
(3, '2025-01-12 13:41:36', '2025-01-12 13:41:36', '3', '2025-01-01', 'isnin', 'sekolah', 'eee', 's', 'd', 'f', 'g', 'f', 'nadira', 'x', 'approved', NULL, 11);

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `programsekolah`
--

CREATE TABLE `programsekolah` (
  `id` int(11) NOT NULL,
  `nama_program` varchar(255) NOT NULL,
  `tarikh_program` date NOT NULL,
  `tempat_program` varchar(255) NOT NULL,
  `cikgu_penyelaras` varchar(255) NOT NULL,
  `masa_program` time NOT NULL,
  `masa_tamat` time NOT NULL,
  `qty_peserta` int(11) NOT NULL,
  `murid_terlibat` text DEFAULT NULL,
  `anjuran` varchar(255) NOT NULL,
  `objectif` text NOT NULL,
  `kekuatan_program` text NOT NULL,
  `kelemahan_program` text NOT NULL,
  `penambahbaikan` text NOT NULL,
  `disediakan` varchar(255) NOT NULL,
  `disahkan` varchar(255) NOT NULL,
  `status` enum('pending','approved','rejected') DEFAULT 'pending',
  `comments` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `dayCount` int(11) DEFAULT NULL,
  `pic_1` varchar(255) DEFAULT NULL,
  `pic1_description` varchar(255) DEFAULT NULL,
  `pic_2` varchar(255) DEFAULT NULL,
  `pic2_description` varchar(255) DEFAULT NULL,
  `pic_3` varchar(255) DEFAULT NULL,
  `pic3_description` varchar(255) DEFAULT NULL,
  `pic_4` varchar(255) DEFAULT NULL,
  `pic4_description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `programsekolah`
--

INSERT INTO `programsekolah` (`id`, `nama_program`, `tarikh_program`, `tempat_program`, `cikgu_penyelaras`, `masa_program`, `masa_tamat`, `qty_peserta`, `murid_terlibat`, `anjuran`, `objectif`, `kekuatan_program`, `kelemahan_program`, `penambahbaikan`, `disediakan`, `disahkan`, `status`, `comments`, `created_at`, `updated_at`, `dayCount`, `pic_1`, `pic1_description`, `pic_2`, `pic2_description`, `pic_3`, `pic3_description`, `pic_4`, `pic4_description`) VALUES
(1, 'Program Motivasi Pelajar', '2025-03-20', 'Dewan Sekolah', 'Cikgu Rahman', '08:00:00', '12:00:00', 120, 'TAHUN 1,TAHUN 2,TAHUN 3,TAHUN 4,TAHUN 5,TAHUN 6', 'Unit Bimbingan dan Kaunseling', 'Meningkatkan motivasi pelajar', 'Kehadiran penuh dan pelajar aktif', 'Peralatan pembentangan kurang mencukupi', 'Menambah bilangan alat bantu mengajar', 'Puan Siti Aishah', 'En. Ahmad Tarmizi', 'approved', 'Program berjalan dengan lancar dan mendapat sambutan baik', '2025-03-19 17:31:03', '2025-05-31 04:13:51', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(3, 'SAMBUTAN HARI RAYA', '2025-04-08', 'DEWAN TERBUKA', 'Cikgu Di', '09:20:00', '13:24:00', 567, 'TAHUN 3,TAHUN 4,TAHUN 5', 'SEKOLAH', 'ddsd', 'sdscc', 'sdsd', 'xczds', 'nadira', 'RODINA BINTI SALDAN', 'approved', NULL, '2025-04-27 17:26:17', '2025-05-31 04:13:47', 20, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(4, 'asasa', '2025-04-23', 'DEWAN ST1', 'AHMAD', '16:51:00', '21:55:00', 12, 'TAHUN 4,TAHUN 5,TAHUN 6', 'da', 'da', 'ada', 'ada', 'dad', 'SYAFIQA', 'RODINA BINTI SALDAN', 'approved', NULL, '2025-04-28 00:52:22', '2025-05-31 04:13:40', 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(5, 'jjijj', '2025-04-24', 'DEWAN TERBUKA', 'Cikgu Di', '07:53:00', '11:59:00', 32, 'TAHUN 2,TAHUN 3,TAHUN 4', 'KELAB AL QURAN', 'sddsds', 'sdsda', 'adadad', 'addad', 'AMALIN', 'MUSTAFA BIN AHMAD', 'approved', NULL, '2025-04-28 00:53:47', '2025-05-31 04:13:37', 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(6, 'dsfsfdad', '2025-04-24', 'DEWAN ST1', 'AHMAD', '17:25:00', '10:30:00', 23, 'TAHUN 3,TAHUN 4,TAHUN 5', 'KELAB AL QURAN', 'q2eqe', 'sdsda', 'adadad', 'dadada', 'AMALIN', 'RODINA BINTI SALDAN', 'approved', NULL, '2025-04-28 01:25:31', '2025-05-31 04:13:23', 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(9, 'KHATAM ALQURAN', '2025-05-01', 'DEWAN ST1', 'AHMAD', '23:56:00', '23:56:00', 2, 'TAHUN 2', 'fsf', 'sfa', 'fafa', 'af', 'fafaf', 'nadira', 'RODINA BINTI SALDAN', 'pending', NULL, '2025-05-07 05:11:01', '2025-05-31 04:13:17', 6, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(10, 'KHATAM ALQURAN', '2025-05-02', 'DEWAN ST1', 'AHMAD', '23:34:00', '23:34:00', 7, 'TAHUN 1,TAHUN 2', 'SEKOLAH', 'sefsfsf', 'sfsfsf', 'sdsdfsf', 'sdfsdfsf', 'nadira', 'RODINA BINTI SALDAN', 'pending', NULL, '2025-05-07 07:34:58', '2025-05-31 04:13:11', 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(11, 'asasa', '2025-05-09', 'DEWAN ST1', 'AHMAD', '00:10:00', '00:10:00', 32, 'TAHUN 2, TAHUN 5', 'fsf', 'adsada', 'adada', 'dasdada', 'assdadad', 'nadira', 'RODINA BINTI SALDAN', 'pending', NULL, '2025-05-07 08:10:18', '2025-05-31 04:12:56', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(12, 'PROGRAM SUKAN NEKA', '2025-05-16', 'DEWANSK BP', 'PN HASNIZA', '08:00:00', '11:03:00', 30, 'TAHUN 1', 'PPKI', 'NO', 'NO', 'NO', 'NO', 'syafiqa here', 'RODINA BINTI SALDAN', 'pending', NULL, '2025-05-22 09:04:15', '2025-05-31 04:12:45', 6, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(14, 'Sambutan Hari Raya 2025', '2025-04-11', 'SK BP', 'CIKGU DINA', '08:00:00', '12:00:00', 800, 'TAHUN 1, TAHUN 2, TAHUN 3, TAHUN 4, TAHUN 5, TAHUN 6', 'SK BP', 'Menyambut sambutan hari raya', 'semangat hri raya', 'delay', 'non', 'AINA SAFIYYAH', 'RODINA BINTI SALDAN', 'pending', NULL, '2025-06-03 10:04:44', '2025-06-03 10:04:44', -54, 'C:\\xampp\\tmp\\php5534.tmp', '1', 'C:\\xampp\\tmp\\php5535.tmp', '2', 'C:\\xampp\\tmp\\php5536.tmp', '3', 'C:\\xampp\\tmp\\php5546.tmp', '4'),
(15, 'SEKOLAH', '2025-06-02', 'fdsfsdf', 'sfsfs', '02:21:00', '14:21:00', 2332424, 'TAHUN 1, TAHUN 4', 'BANK NEGARA', 'fscv', 'sdsdf', 'ssdsdf', 'fsfs', 'AINA SAFIYYAH', 'RODINA BINTI SALDAN', 'pending', NULL, '2025-06-03 10:22:33', '2025-06-06 12:22:39', -2, 'C:\\xampp\\tmp\\phpCF8A.tmp', '1', 'C:\\xampp\\tmp\\phpCF9B.tmp', '2', 'C:\\xampp\\tmp\\phpCF9C.tmp', '3', 'C:\\xampp\\tmp\\phpCF9D.tmp', '4'),
(16, 'Sambutan Hari Raya 2025', '2025-06-06', 'DEWAN', 'CIKGU DINA', '08:06:00', '15:22:00', 400, 'TAHUN 1, TAHUN 4', 'SEKOLAH', 'menmgeratkan silaturrahi', 'menmgeratkan silaturrahi', 'menmgeratkan silaturrahi', 'menmgeratkan silaturrahi', 'AINA SAFIYYAH', 'RODINA BINTI SALDAN', 'approved', NULL, '2025-06-11 18:17:01', '2025-06-11 18:18:30', -6, NULL, 'menmgeratkan silaturrahi', 'C:\\xampp\\tmp\\phpE58E.tmp', 'menmgeratkan silaturrahi', 'C:\\xampp\\tmp\\phpE59F.tmp', 'menmgeratkan silaturrahi', 'C:\\xampp\\tmp\\phpE5A0.tmp', 'menmgeratkan silaturrahi');

-- --------------------------------------------------------

--
-- Table structure for table `report_plc`
--

CREATE TABLE `report_plc` (
  `report_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `name_program` varchar(50) NOT NULL,
  `masa_program` varchar(10) NOT NULL,
  `tarikh_program` date NOT NULL,
  `tempoh_program` int(11) NOT NULL,
  `tempat_program` varchar(255) NOT NULL,
  `butiran` varchar(500) DEFAULT NULL,
  `pic_1` varchar(255) DEFAULT NULL,
  `pic1_description` varchar(255) DEFAULT NULL,
  `pic_2` varchar(255) DEFAULT NULL,
  `pic2_description` varchar(255) DEFAULT NULL,
  `pic_3` varchar(255) DEFAULT NULL,
  `pic3_description` varchar(255) DEFAULT NULL,
  `pic_4` varchar(255) DEFAULT NULL,
  `pic4_description` varchar(255) DEFAULT NULL,
  `strategi_plc` varchar(255) DEFAULT NULL,
  `disediakan` varchar(50) DEFAULT NULL,
  `disahkan` varchar(50) DEFAULT NULL,
  `approval_status` enum('pending','approved','rejected') DEFAULT 'pending',
  `comments` varchar(255) DEFAULT NULL,
  `ketua_pasukan` varchar(50) NOT NULL,
  `masa_program_end` varchar(255) DEFAULT NULL,
  `hari_program` varchar(20) DEFAULT NULL,
  `dayCount` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `report_plc`
--

INSERT INTO `report_plc` (`report_id`, `created_at`, `updated_at`, `name_program`, `masa_program`, `tarikh_program`, `tempoh_program`, `tempat_program`, `butiran`, `pic_1`, `pic1_description`, `pic_2`, `pic2_description`, `pic_3`, `pic3_description`, `pic_4`, `pic4_description`, `strategi_plc`, `disediakan`, `disahkan`, `approval_status`, `comments`, `ketua_pasukan`, `masa_program_end`, `hari_program`, `dayCount`) VALUES
(1, '2025-01-12 20:40:30', '2025-05-31 04:07:18', 'Pro', '08:00', '2025-01-15', 2, 'Dewan Sekolah', 'Perbincangan mengenai strategi pengajaran.', 'uploads/pic1.jpg', NULL, 'uploads/pic2.jpg', NULL, 'uploads/pic3.jpg', NULL, 'uploads/pic4.jpg', NULL, 'Sesi perkongsian guru', 'John Doe', 'RODINA BINTI SALDAN', 'pending', 'Menunggu ulasan.', 'Ali Bin Ahmad', '10:00', 'ISNIN', 0),
(2, '2025-01-12 20:40:30', '2025-05-31 04:07:46', 'Program Analisis Prestasi', '09:00', '2025-01-16', 1, 'Bilik Mesyuarat', 'Dialog prestasi tahunan.', 'uploads/pic5.jpg', NULL, 'uploads/pic6.jpg', NULL, 'uploads/pic7.jpg', NULL, 'uploads/pic8.jpg', NULL, 'Analisis data / Dialog Prestasi', 'Ahmad Zaki', 'Norain Azmi', 'approved', 'Diluluskan.', 'Mariam Binti Salleh', '11:00', 'SELASA', 0),
(4, '2025-05-06 10:35:54', '2025-05-31 04:08:22', 'Ht', '06:34', '2025-05-09', 3, 'DEWAN TERBUKA', 'DSDFFDFDSDFSF', 'uploads/v52dlIeOmEgnTO3lb5aldyYuiA9UEEFJU5GZf5nG.png', NULL, 'uploads/I4utHAf6hSsrC1u1AfaMkvN1nIGnRTIn3WOmkh8d.png', NULL, 'uploads/WGVAIYcCptStKb5GvhPDbSpRt4npr0FGTJAdVXL7.png', NULL, 'uploads/tHOHPRhXIuSQdtQDsXuAs7oX5VETJNYRATBHTJ86.png', NULL, 'APAPAPAPAPA', 'nadira', 'RODINA BINTI SALDAN', 'pending', NULL, 'HAHAHAHA', '09:40', '12', 0),
(5, '2025-05-08 05:49:50', '2025-05-31 04:08:16', 'sda', '21:49', '2025-05-01', 1, 'DEWAN ST1', 'rfsfs', 'uploads/z83yVKjQyfblZKIh1a4XKKp8Ir0pe4w59AAf9wZR.jpg', NULL, 'uploads/nWJYkHTxbf1en0fFGWKBBH0ZxrOimeJTEq9jseG5.jpg', NULL, 'uploads/05D8aShbpUIoGgkzp0y72TdpqWA56qkfzao9P6Vu.jpg', NULL, 'uploads/trm7gZ0aNEgvjDxwg9K0Sj7bySMooexq2AuArmZR.jpg', NULL, 'APAPAPAPAPA', 'nadira', 'RODINA BINTI SALDAN', 'pending', NULL, 'HAHAHAHA', '21:49', '12', 7);

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL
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
('ccMmy16gnn2NjGbuds2IJ76fye80Fb8tqghEPDGy', 13, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoieUM1aG1MQWFOUUtLcEZEeTdRUEo4aTJSZWN2djBUYktyY3ZsbE5DZSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mzc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbi9kYXNoYm9hcmQiO31zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxMzt9', 1749694870);

-- --------------------------------------------------------

--
-- Table structure for table `sukanpermainan`
--

CREATE TABLE `sukanpermainan` (
  `id` int(11) NOT NULL,
  `nama_kejohanan` varchar(255) NOT NULL,
  `masa_kejohanan` time NOT NULL,
  `masa_tamat` time NOT NULL,
  `tarikh_kejohanan` date NOT NULL,
  `tempoh_hari` int(11) NOT NULL,
  `tempat_kejohanan` varchar(255) NOT NULL,
  `nama_jurulatih` varchar(255) DEFAULT NULL,
  `peringkat` enum('zon','daerah','negeri','kebangsaan') DEFAULT NULL,
  `pencapaian` text DEFAULT NULL,
  `pic_1` varchar(255) DEFAULT NULL,
  `pic1_description` varchar(255) DEFAULT NULL,
  `pic_2` varchar(255) DEFAULT NULL,
  `pic2_description` varchar(255) DEFAULT NULL,
  `pic_3` varchar(255) DEFAULT NULL,
  `pic3_description` varchar(255) DEFAULT NULL,
  `pic_4` varchar(255) DEFAULT NULL,
  `pic4_description` varchar(255) DEFAULT NULL,
  `disediakan` varchar(255) DEFAULT NULL,
  `disahkan` varchar(255) DEFAULT NULL,
  `status` enum('Pending','Approved','Rejected') NOT NULL DEFAULT 'Pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `rejection_reason` text DEFAULT NULL,
  `unitsukan` enum('olahraga','bola sepak','futsal','bola jaring','bola tampar','bola baling','badminton','hoki','catur','ping pong') NOT NULL,
  `dayCount` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sukanpermainan`
--

INSERT INTO `sukanpermainan` (`id`, `nama_kejohanan`, `masa_kejohanan`, `masa_tamat`, `tarikh_kejohanan`, `tempoh_hari`, `tempat_kejohanan`, `nama_jurulatih`, `peringkat`, `pencapaian`, `pic_1`, `pic1_description`, `pic_2`, `pic2_description`, `pic_3`, `pic3_description`, `pic_4`, `pic4_description`, `disediakan`, `disahkan`, `status`, `created_at`, `updated_at`, `rejection_reason`, `unitsukan`, `dayCount`) VALUES
(1, 'KEJOHANAN BOLA SEPAK', '00:00:08', '00:00:11', '2025-03-01', 1, 'UTHM', 'nee', 'negeri', 'Emas', 'uploads/sKt4xceEh9Nn5ib1nHCgWlpJDl3V8bpg7S0WHrut.png', NULL, 'uploads/fXQOb6DAtn4vvMBM3R2jObw5KfgcRoR6CN2t4hLC.png', NULL, 'uploads/jmAWT2DQgVpdiFJHYjNZq3j5pzSXsszD8doWpjCK.png', NULL, 'uploads/TIYAuLrwtNA0nVvaWs9RzREr8JXSK1OhAyuuvYzj.png', NULL, 'nadira', 'RODINA BINTI SALDAN', 'Approved', '2025-03-10 05:36:00', '2025-06-05 15:46:09', NULL, 'bola sepak', 9),
(2, 'kejohanan lompat', '00:00:08', '00:00:11', '2025-03-01', 1, 'skmkjp', 'eee', 'zon', 'disabled selected', 'uploads/z4LYSGZ0JsAxsBdeqyGdsh5BJwvrUZTLppQbxuRO.jpg', NULL, 'uploads/ZbaNTjznrYpe8VkR3ellOEKwZjzt8XF8HXrw4uBH.jpg', NULL, 'uploads/OJyoBRpBaH8t8qlTYHOq5DBoX1PnMS5XhOpEAbSI.jpg', NULL, 'uploads/UoZQgvhW36RQw91QaxXzhuLv4tDnMKLaEN1srnBL.jpg', NULL, 'nadira', 'RODINA BINTI SALDAN', 'Approved', '2025-03-12 06:12:55', '2025-06-05 15:46:22', NULL, 'bola jaring', 11),
(3, 'BATU SEREMBAN', '00:00:08', '00:00:09', '2025-05-08', 4, 'UTHM', 'eeed', 'kebangsaan', 'Gangsa', 'uploads/rI0MskiWXCsQSW5iYzlQwiKaJdhK0rcMnjRHqIHD.png', NULL, 'uploads/Qnf1q6siCS5hi49noR67c5m1BLHAZ3jI9eIKElF7.png', NULL, 'uploads/W4pLer5aCQj1etP4UAYJELpLo93z188VvMF7pqkd.png', NULL, 'uploads/0kbAEKOrXQM0bp1JcJBoS4aLpqY1Qh39dO4vcfph.png', NULL, 'syafiqa here', 'RODINA BINTI SALDAN', 'Approved', '2025-05-22 20:30:20', '2025-06-05 15:46:28', NULL, 'olahraga', 15);

-- --------------------------------------------------------

--
-- Table structure for table `unitberuniform`
--

CREATE TABLE `unitberuniform` (
  `id` int(11) NOT NULL,
  `nama_kejohanan` varchar(255) NOT NULL,
  `masa_kejohanan` time NOT NULL,
  `masa_tamat` time NOT NULL,
  `tarikh_kejohanan` date NOT NULL,
  `tempoh_hari` int(11) NOT NULL,
  `tempat_kejohanan` varchar(255) NOT NULL,
  `nama_jurulatih` varchar(255) DEFAULT NULL,
  `peringkat` enum('zon','daerah','negeri','kebangsaan') DEFAULT NULL,
  `pencapaian` text DEFAULT NULL,
  `pic_1` varchar(255) DEFAULT NULL,
  `pic_2` varchar(255) DEFAULT NULL,
  `pic_3` varchar(255) DEFAULT NULL,
  `pic_4` varchar(255) DEFAULT NULL,
  `disediakan` varchar(255) DEFAULT NULL,
  `disahkan` varchar(255) DEFAULT NULL,
  `status` enum('Pending','Approved','Rejected') NOT NULL DEFAULT 'Pending',
  `dayCount` int(11) DEFAULT NULL,
  `rejection_reason` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `badanberuniform` enum('Pengakap','TKRS','pandu puteri','puteri islam') NOT NULL,
  `pic1_description` varchar(255) DEFAULT NULL,
  `pic2_description` varchar(255) DEFAULT NULL,
  `pic3_description` varchar(255) DEFAULT NULL,
  `pic4_description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `unitberuniform`
--

INSERT INTO `unitberuniform` (`id`, `nama_kejohanan`, `masa_kejohanan`, `masa_tamat`, `tarikh_kejohanan`, `tempoh_hari`, `tempat_kejohanan`, `nama_jurulatih`, `peringkat`, `pencapaian`, `pic_1`, `pic_2`, `pic_3`, `pic_4`, `disediakan`, `disahkan`, `status`, `dayCount`, `rejection_reason`, `created_at`, `updated_at`, `badanberuniform`, `pic1_description`, `pic2_description`, `pic3_description`, `pic4_description`) VALUES
(1, 'kejohanan bola sepak', '00:00:08', '00:00:01', '2025-03-01', 3, 'UTHM', 'nelly', 'daerah', 'Emas', 'uploads/yWeVLHkS1bnh3M7TqNFHEp0ZA1kHggHR73IXBfWJ.jpg', 'uploads/IyYVjjodLmnFEhARDKL9VnWHQ6fyLh06O1hWWvST.jpg', 'uploads/VaRfnpLb49RvlTPDRNueDshd43mO2msK342696jv.jpg', 'uploads/RnDlhs5RDvSvTntKh5Vvl0UuNYU70vLf8SKGqkpI.jpg', 'nadira', 'KASMAH BINTI ABU DAYAT', 'Approved', 12, NULL, '2025-03-13 06:36:11', '2025-06-05 14:35:35', 'TKRS', NULL, NULL, NULL, NULL),
(2, 'Olahraga MSSD', '00:00:08', '00:00:09', '2025-03-12', 1, 'Stadium Jengka', 'nad', 'daerah', 'Emas', 'uploads/Sucpoxtnj0BmnConU1taYBA6TWtC46Pm8jfxKoWS.png', 'uploads/VlyQvbiVhuPmqDNPAsZpDKBtc3wK6QVw9GQ80TqV.png', 'uploads/3eumKHTzAKa4d5PcFD9o3jCYrWSoaGPmZk9nIYNQ.png', 'uploads/l8X6kK5PIEQ40gITi907NyA9EhuEGVCFgw0fxwpx.png', 'ROZANA', 'RODINA BINTI SALDAN', 'Approved', 15, NULL, '2025-03-27 11:20:54', '2025-06-05 14:35:40', 'Pengakap', 'SEBELUM', 'SELEPAS', 'SEMASA', 'SEKARANG'),
(3, 'Bola Jaring', '00:00:08', '00:00:10', '2025-03-14', 1, 'Padang SMK J2', 'nad', 'negeri', 'Emas', 'uploads/FMdjuIF18GrnvNW35fsJ6W4rujMQmpmbW5Qvfk4E.png', 'uploads/V4r5XCo2vj6XjaMi3gudRTusC9vqYdWaGfbdq4Fn.png', 'uploads/Q0ShfJkDG7uND6QnqDmK1RO2XWjscEXzp6VV2riL.png', 'uploads/JP8bZ2Z6ctx2Zt8Wp0d8F8c2rtZoGvjWJEo6pZnm.png', 'nadira', 'MUSTAFA BIN AHMAD', 'Rejected', 13, 'Betulkan Tempoh Kejohanan', '2025-03-27 11:59:04', '2025-06-05 14:35:44', 'puteri islam', NULL, NULL, NULL, NULL),
(4, 'Lompat Galah', '00:00:08', '00:00:11', '2025-03-08', 1, 'Padang Besar', 'nad', 'negeri', 'Gangsa', 'uploads/Aite71e6nfzuEHs8CAG0YfJQQfrdsuv4CZIwTBK6.png', 'uploads/yUPIFTTxXg2oFSW7DrYLckJfAsbw8WEvjTarw95b.png', 'uploads/4XQv43zD5tG0N9km6id5oaiaHWHLl3Bkm7JTxDzz.png', 'uploads/qw38lTcEl8eF9mSEHxMM7KKPEOn0lXtL7jA9GNKQ.png', 'nadira', 'MUSTAFA BIN AHMAD', 'Approved', 19, NULL, '2025-03-27 12:58:21', '2025-06-05 14:35:48', 'pandu puteri', NULL, NULL, NULL, NULL),
(5, 'kejohanan bola sepak', '00:00:08', '00:00:01', '2025-05-10', 2, 'UTHM', 'nad', 'kebangsaan', 'Tempat Ketiga', 'uploads/ob7RM8VjtXTgdMJF7rIiZjBv7gQRkiKx7Kv3FY4W.png', 'uploads/XZVeSjmai5fPYS6CKPgioMbiLaeu6uvaTrQ25v8F.png', 'uploads/ft0MZO7fmmVrzn0DVE6hHV4liHeI2Z81rkLRc4OD.png', 'uploads/LaNsvZF2d4c5sTjQYPcMxcJWuMwEJ8pAkXbGLSbX.png', 'nadira', 'RODINA BINTI SALDAN', 'Approved', 0, NULL, '2025-05-10 07:48:46', '2025-06-05 14:35:52', 'Pengakap', NULL, NULL, NULL, NULL),
(6, 'kejohanan bola sepak', '00:00:08', '00:00:12', '2025-05-01', 1, 'UTHM', 'nad', 'negeri', 'Penyertaan', 'uploads/qJEVLvB726z4crOhgT2Jj74csOPEDhln2sAf3K70.png', 'uploads/yVPOHk5739puPWks7H7weTLz9GWfEdYyOYbdm0Qz.png', 'uploads/tv3Gbq5zbBNtGv5pfsIEf84xNL13uwowE1V06xf1.png', 'uploads/GcmvP8myjUcF78yqQnmTvYfhhjvVA2Xf8AVUAK2u.png', 'nadira', 'RODINA BINTI SALDAN', 'Rejected', 9, 'Sila betulkan tarikh program dijalankan', '2025-05-10 09:00:00', '2025-06-05 14:35:59', 'Pengakap', NULL, NULL, NULL, NULL),
(7, 'kejohanan lompat', '00:00:08', '00:00:11', '2025-05-02', 1, 'UTHM', 'nad', 'negeri', 'Gangsa', 'uploads/X4PtNK2aMc5Q64mmmryaqPhAqAOZTN5R9zU1xaEL.png', 'uploads/qVWtsCRFXskPkCFU8QIrMvKMQXxA7FXnFUOYNvmE.png', 'uploads/MJ4OnXsJRgUhyTxSyKnXLULsrcDJUTLVV5U7qSJL.png', 'uploads/B8E416Yu4KrW1ObH2NSIyimX5oJ8EGiXDesKCLGS.png', 'nadira', 'RODINA BINTI SALDAN', 'Approved', 8, NULL, '2025-05-10 09:12:12', '2025-06-05 14:36:03', 'Pengakap', NULL, NULL, NULL, NULL),
(8, 'hhdahdak', '00:00:08', '00:00:11', '2025-05-02', 3, 'smkjp', 'nad', 'negeri', 'Tempat Ketiga', 'uploads/Vsm2rC7EOQvCUes3ZqgsRxfLNRGIu4XVXlvlBnb8.png', 'uploads/ooPV0iTubYsJPwV04wEjrcwuvPv8cUZrziSMWNLB.png', 'uploads/jYBu8Srap3HzfZvwTXfFo9tte8Nc3MqLCLbMKO3m.png', 'uploads/ehQHB6nQfSzqPZv1NTVnECNhr2BHrsruIUBx8kAb.png', 'nadira', 'RODINA BINTI SALDAN', 'Approved', 8, NULL, '2025-05-10 09:17:57', '2025-06-05 14:36:06', 'Pengakap', NULL, NULL, NULL, NULL),
(9, 'dsda', '00:00:08', '00:00:12', '2025-05-08', 1, 'ada', 'nad', 'daerah', 'Tempat Kedua', 'uploads/zeGyDT8VLD9TjOqfvzq9VpXYqTJNN3xMiTL4bPw6.png', 'uploads/IA78y5eTaJbdiZHfGuFjpOKs13qThskCYdnWmrdy.png', 'uploads/tvuPjZRk84Y9wdipQbMzVW86ogVK0CYUSLIxqc4O.png', 'uploads/XezEvvZe7nU6j2J4qEjxWQAyMw8GbFeqKe9NvjQw.png', 'nadira', 'MUSTAFA BIN AHMAD', 'Rejected', 2, 'Sila betulkan masa program dijalankan', '2025-05-10 09:31:00', '2025-06-05 14:36:09', 'Pengakap', NULL, NULL, NULL, NULL),
(10, 'perkhemahan', '00:00:08', '00:00:12', '2025-05-07', 2, 'sdd', 'nad', 'negeri', 'Tempat Kedua', 'uploads/agTRpdWvuwksiWbBI2JaRllXlK49qflZEYZEMWLE.png', 'uploads/4uPruZfkxOgY99HCgcDc7qR5CPzqwGsXgAQf1iPE.png', 'uploads/BtsieGq7lwKtAsjpqM6h7qrrCO0a5eX6C7l3bs3r.png', 'uploads/awVRUwSbmc0g1FWeUziWGqxnNWehEOAZn8IqOJFr.png', 'syafiqa here', 'RODINA BINTI SALDAN', 'Approved', 3, NULL, '2025-05-10 09:50:40', '2025-06-05 14:36:12', 'Pengakap', NULL, NULL, NULL, NULL),
(11, 'kejohanan bola sepak', '00:00:08', '00:00:09', '2025-05-09', 2, 'smkjp', 'nad', 'kebangsaan', 'Perak', 'uploads/akmKnqby8Dmyw2iiUnuBI8yRlH8Ej6pxvIsad6dA.png', 'uploads/4t7N58TAxHYcMmIz0qF7xePToFpkt7cSlMYccHAv.png', 'uploads/zh6oD45lTeplp8tomRUMQXOH9AH4x5tDbDrpsJgJ.png', 'uploads/JKKUXwwWGd2kDDX7RkksvA6eddt4Owm6UycrZiNK.png', 'syafiqa here', 'MUSTAFA BIN AHMAD', 'Approved', 1, NULL, '2025-05-10 10:11:33', '2025-06-05 14:36:16', 'Pengakap', NULL, NULL, NULL, NULL),
(12, 'KEJOHANAN BOLA SEPAK', '00:00:08', '00:00:10', '2025-05-08', 3, 'UTHM', 'nad', 'kebangsaan', 'Perak', 'uploads/myT7crh4CghABdMyzOnPzP31AfdYbtyj7dyvGaKX.png', 'uploads/zzUnG5zY49Bls1ijtyORqDhr5iUXZwHg3itrStNq.png', 'uploads/AcqhJrXgKjPtjsWahhzAPMLYxXlUxatsVntAFjNI.png', 'uploads/Ys85NfpCWK6sbeaYCSY5OKaMN7EzybrWvkDgUfZU.png', 'syafiqa here', 'RODINA BINTI SALDAN', 'Approved', 2, NULL, '2025-05-10 10:18:12', '2025-06-05 14:36:20', 'Pengakap', NULL, NULL, NULL, NULL),
(15, 'kejohanan bola sepak', '00:00:08', '00:00:10', '2025-05-10', 2, 'skmkjp', 'nad', 'negeri', 'Emas', 'uploads/4tkc89ZKSqq3N76K5XiJUYhf4aoYI3cCNyM4lKRQ.png', 'uploads/vwzEBLN3zBuHZgdKEG45etnOnSvZcGXEQMwBB1qU.png', 'uploads/8LOGqwzQFac8QHbQQvmNvgxEBUlo7YtLeCW9gtwT.png', 'uploads/PE5SfEcxMXEkfbeZptYPmlMX6lR5XUHVsNkfHlkk.png', 'syafiqa here', 'RODINA BINTI SALDAN', 'Approved', 0, NULL, '2025-05-10 12:14:03', '2025-06-05 14:36:24', 'Pengakap', NULL, NULL, NULL, NULL),
(16, 'kejohanan balapan', '00:00:10', '00:00:12', '2025-05-09', 2, 'UTHM', 'nad', 'daerah', 'Gangsa', 'uploads/gv6SAqlbia1KOqokc8bZry8WvQFu8b1bSDOtyDYh.png', 'uploads/LUWp8djTwpM3vLquTNihDojA6RFSFpQekYKRZkrf.png', 'uploads/B8HjnqB7fBKAmsgFAmoMiMPY4TckDZ3dG8IgMypR.png', 'uploads/FT8MNwPseJflitHRjOj7XuyEJrss2r481PhLI8T8.png', 'syafiqa here', 'RODINA BINTI SALDAN', 'Approved', 2, NULL, '2025-05-11 10:41:40', '2025-06-05 14:36:29', 'Pengakap', 'sfsfsfsf', 'fssfsf', 'fsfsfs', 'fsfsfs'),
(17, 'PERKHEMAHAN BERSEPADU UNIT BERUNIFORM JUBLI EMAS', '00:00:08', '00:00:12', '2025-05-07', 3, 'TAPAK PERKHEMAHAN APM DAERAH MARAN', 'nad', 'zon', 'Tempat Pertama', 'uploads/NaVnd3drLuPojBEXMIdRTb6TIIBpI2rzaElzunnQ.png', 'uploads/jkVZojlBCUVvjAHUcf4d2OeKE2zo0zyaznRrDFgT.png', 'uploads/X5xejmJshfeugRqSJsRH7WIoFH5frINNG1kLAN7Q.png', 'uploads/22T3AOapsvTNloOKEEmGTyIy8OEavsfv1nK1AgtW.png', 'syafiqa here', 'RODINA BINTI SALDAN', 'Approved', 15, NULL, '2025-05-22 00:22:56', '2025-06-05 14:36:32', 'Pengakap', NULL, NULL, NULL, NULL),
(18, 'PERKHEMAHAN BERSEPADU UNIT BERUNIFORM JUBLI EMAS', '00:00:08', '00:00:12', '2025-05-01', 3, 'TAPAK PERKHEMAHAN APM DAERAH MARAN', 'nad', 'daerah', 'Gangsa', 'uploads/5JrAZznQ9Rb9BE1FZCgOLa3ujUiWKclBN7mOn8w9.png', 'uploads/rr2Zy21Ut1HYzqa0NLno9CRyb4s7gpRacvM6GO7t.png', 'uploads/ySmcBcLZHeKP0Qs6vBxw1Dcfrho2LbLO0Ow57Dlt.png', 'uploads/R4oQNvklPtJTPEO1bscbXUXVHzALMCbypAxFffRY.png', 'syafiqa here', 'RODINA BINTI SALDAN', 'Approved', 21, NULL, '2025-05-22 00:32:48', '2025-06-05 14:36:35', 'Pengakap', 'tolotng kawan', 'peljar', 'test', 'trying'),
(19, 'PERKEHMAHAN', '00:00:09', '00:00:11', '2025-05-08', 3, 'TAPAK PERKEHEMAHAN SULTAN IDRIS', 'nad', 'negeri', 'Tempat Kedua', 'uploads/e3G2sUBvOSLEVRi8x3WEfK4b83vwPfrqZewbWOpa.png', 'uploads/HduTz0xXjPNXm7suxqCPhR1reXnHlyV3H3qEh2Ug.png', 'uploads/RIkK2ObeXeMdIv86oCkShQMIVEm34dgKanrZ9dCc.png', 'uploads/MLudwZF8MxhIUamihoOBwSH57TaK0cwxqp0BbcKt.png', 'syafiqa here', 'RODINA BINTI SALDAN', 'Approved', 14, NULL, '2025-05-22 00:54:45', '2025-06-05 14:36:37', 'Pengakap', 'sdsds', 'ssdsd', 'sdsdsd', 'sdsdsd'),
(20, 'BALAPAN PADANG', '00:00:08', '00:00:01', '2025-05-07', 2, 'UTHM', 'nad', 'daerah', 'Tempat Pertama', 'uploads/Gomlb3NyAtusssZHSVip7iTiS5RjIezq9gyNTI2o.png', 'uploads/iPHL7C5yo1epOirMWzPGZQCBHwIN4mrdIW2UlKeG.png', 'uploads/azVB7EseRfPftSF7lcjwVSJx0GlglXI5y4MRAzYK.png', 'uploads/S8sNQd0qcicaOyjWY6vN8zVD2MWx9tHlS7tHK1RQ.png', 'syafiqa here', 'RODINA BINTI SALDAN', 'Approved', 18, NULL, '2025-05-25 03:35:56', '2025-06-05 14:36:40', 'Pengakap', 'Pleajar berkumpul', 'lari', 'duduk', 'bersurssi'),
(21, 'PERKHEMAHAN ANTARABANGSA', '00:00:09', '00:00:12', '2025-01-01', 2, 'TAPAK PERKHEMAHAN', 'nad', 'daerah', 'Emas', 'uploads/WwSvzAZMpNFo7JsXrNSul8ZJ5E8GwQGesCFTlwqG.png', 'uploads/kibCCXXDNUYpOMrW8Lh5pqPZNHaDoV7DNb9T3BbT.png', 'uploads/UQfTZmPn7G22cZGTX4KT8jvQbioB9aci4JurvW7X.png', 'uploads/jvY7ATAduZ8Ne1wa7w3KzzBF8HFPL8H6F93bQlz3.png', 'AINA SAFIYYAH', 'RODINA BINTI SALDAN', 'Approved', 149, NULL, '2025-05-30 02:27:47', '2025-06-05 14:36:43', 'Pengakap', 'BEFORE', 'CURRENT', 'NOW', 'CLOSING'),
(22, 'HARI PENGAKAP', '00:00:08', '00:00:11', '2025-01-03', 1, 'DEWAN', 'nad', 'daerah', 'Gangsa', 'uploads/XvRacApBTu9nOeWfaU3mnJTu9pZwAE79ZfCuydzz.png', 'uploads/ML5PjN8Pud68Qjxhlu1zw3aVaoruqT6o2DL4z198.png', 'uploads/Uo7JETLqpxszPUJ0RDFn181okRmZ1zt8hfHewFmV.png', 'uploads/x882OMsEEi7GeUH3shNqe8a90TJMAwWxDMESAgnT.png', 'AINA SAFIYYAH', 'RODINA BINTI SALDAN', 'Approved', 147, NULL, '2025-05-30 11:14:07', '2025-06-10 05:21:39', 'Pengakap', '1', '2', '3', '4'),
(23, 'PERKHEMAHAN BERSEPADU', '00:00:08', '00:00:10', '2025-01-10', 1, 'KAKA', 'nad', 'daerah', 'Perak', 'uploads/vyFiuscJxMjKw9M5eVclVLsgEnQFTmIT8iBspEvS.png', 'uploads/xB2cTdZN6qOkgfO3h7Rmgffj3HHLsbWNtp2FIgK4.png', 'uploads/0fCLQ4OZGXdYzf8zUYfC1JtnaUkMNVgOF6kB5tjU.png', 'uploads/Ka8QsSlpkCvxvKnYd4PFqNKhtt4640WnfMnjoKQF.png', 'AINA SAFIYYAH', 'MUSTAFA BIN AHMAD', 'Approved', 141, NULL, '2025-05-30 11:44:56', '2025-06-10 05:21:28', 'Pengakap', 'KAKA', 'SASA', 'ASA', 'ASAS'),
(24, 'KAWAD KAKI', '00:00:08', '00:00:10', '2025-01-01', 1, 'UTHM', 'nad', 'kebangsaan', 'Tempat Pertama', 'uploads/UuoHgtH8apZv6wkOwMWHtYaSM6DrA4W8yC9DNKr5.png', 'uploads/74ynyWiHvXUHFYwS1hlDri8QikXEFemMtUfMY87S.png', 'uploads/bdaJbJ7WdQD5Jy0Kxa2ct7T0IL5JI3vRVueRi1tu.png', 'uploads/1TDHGyITj7IcpBhrYIlAQohBhw3mntEiydZAz9eJ.png', 'syafiqa here', 'RODINA BINTI SALDAN', 'Approved', 153, NULL, '2025-06-03 00:08:40', '2025-06-10 05:21:13', 'Pengakap', '1', '2', '3', '4');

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
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `role` varchar(50) NOT NULL DEFAULT 'educator'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `role`) VALUES
(1, 'syafiqa here', 'nadirasacdan10@gmail.com', NULL, '$2y$12$9Cl5A9WYebbCGXE5MouiDuP18tNVCsfZpcrGf9qY6hrWQZB8iP0Fa', NULL, '2024-12-20 08:24:27', '2025-05-10 09:35:48', 'educator'),
(3, 'SITI', 'sitiaminah@gmail.com', NULL, '$2y$12$obBs7bFaO2o8rqMosgOAYe7H24DHxyfoAFGrCsGGO.LkIjyaODxXS', NULL, '2024-12-23 05:31:52', '2024-12-23 05:31:52', 'educator'),
(9, 'SYAFIQA SACDAN', 'ai220104@student.uthm.edu.my', NULL, '$2y$12$vJkjFvSb6.unhfU1YZdLsudeFQOSS4BsI5kjRINQbX6PZd4ChMR/W', NULL, '2025-01-13 17:21:49', '2025-01-13 17:21:49', 'educator'),
(10, 'DR ROSMA', 'rosmamalmi@gmail.com', NULL, '$2y$12$rEkolltAzm.jtmXMRfz7j.JqA17m.fhUZMuaUgz1oSrNCXugV.eFC', NULL, '2025-01-13 17:52:14', '2025-01-13 17:52:14', 'educator'),
(11, 'SYAFIQA', 'ai220104@siswa.uthm.edu.my', NULL, '$2y$12$YMHAVeXIZNP4gJtyNzuoFuo2bniRSlwDPvLxBn3WKfzARBeUyk7MG', NULL, '2025-04-28 00:51:19', '2025-04-28 00:51:19', 'educator'),
(12, 'AMALIN', 'amalinasiyah@gmail.com', NULL, '$2y$12$.DgLJ/g1cTlRMoCLwwTjj.L.fCxVE20fIThvfKGQawg9n0lsncqxm', NULL, '2025-04-28 00:52:56', '2025-04-28 00:52:56', 'educator'),
(13, 'Rodina Saldan', 'admin@gmail.com', NULL, '$2y$12$GrIcfMpOFZWRdRZdZXvrnupdNPn04nhX..sg9DW4vr37VrJg.16UG', NULL, '2025-05-05 04:25:16', '2025-05-05 04:25:16', 'admin'),
(14, 'AINA SAFIYYAH', 'aina@gmail.com', NULL, '$2y$12$ziRw7IQzknoHeUrdDswqD.TjZIxSfhXX/GFNlgBRcY3feF2qt1NWq', NULL, '2025-05-26 23:16:53', '2025-05-26 23:16:53', 'educator'),
(15, 'gurubesar', 'gurubesar@gmail.com', NULL, '$2y$12$pYdLng.dxrpL37V9OHJG3ejJClXKCXsGKZ5K0Vq3jD.vQy2DpINWi', NULL, '2025-05-28 10:06:47', '2025-05-28 10:06:47', 'gurubesar'),
(16, 'ROZANA', 'rozana@gmail.com', NULL, '$2y$12$T9P2zlj2FXnNr59fVHyAHOETfQrBgMBJv2sg0Uqdb/04.pLMYWS5q', NULL, '2025-05-29 21:24:51', '2025-05-29 21:24:51', 'educator');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `announcements`
--
ALTER TABLE `announcements`
  ADD PRIMARY KEY (`id`),
  ADD KEY `announcements_user_id_foreign` (`user_id`);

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
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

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
-- Indexes for table `kelabpersatuan`
--
ALTER TABLE `kelabpersatuan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `kokoreport`
--
ALTER TABLE `kokoreport`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `panitia`
--
ALTER TABLE `panitia`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `perhimpunan_reports`
--
ALTER TABLE `perhimpunan_reports`
  ADD PRIMARY KEY (`report_id`),
  ADD UNIQUE KEY `tarikh_perhimpunan` (`tarikh_perhimpunan`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `programsekolah`
--
ALTER TABLE `programsekolah`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `report_plc`
--
ALTER TABLE `report_plc`
  ADD PRIMARY KEY (`report_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `sukanpermainan`
--
ALTER TABLE `sukanpermainan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `unitberuniform`
--
ALTER TABLE `unitberuniform`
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
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `announcements`
--
ALTER TABLE `announcements`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `kelabpersatuan`
--
ALTER TABLE `kelabpersatuan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `kokoreport`
--
ALTER TABLE `kokoreport`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=75;

--
-- AUTO_INCREMENT for table `panitia`
--
ALTER TABLE `panitia`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `perhimpunan_reports`
--
ALTER TABLE `perhimpunan_reports`
  MODIFY `report_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `programsekolah`
--
ALTER TABLE `programsekolah`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `report_plc`
--
ALTER TABLE `report_plc`
  MODIFY `report_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sukanpermainan`
--
ALTER TABLE `sukanpermainan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `unitberuniform`
--
ALTER TABLE `unitberuniform`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `announcements`
--
ALTER TABLE `announcements`
  ADD CONSTRAINT `announcements_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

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
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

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
