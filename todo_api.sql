-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 11, 2025 at 12:51 PM
-- Server version: 10.4.24-MariaDB
-- PHP Version: 8.1.6

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `todo_api`
--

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
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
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
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2025_08_10_181138_create_todo_lists_table', 2),
(6, '2025_08_10_204042_create_tasks_table', 3);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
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
  `abilities` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 1, 'auth_token', '450955965c2102f5a84ef74daeaa1e0807cf97e11d4b825074c4807ea48e6718', '[\"*\"]', NULL, NULL, '2025-08-10 10:50:53', '2025-08-10 10:50:53'),
(2, 'App\\Models\\User', 1, 'auth_token', '31de376ef922593960abf99caeab4d3c2b544480608399f7b98df39a49fed3c4', '[\"*\"]', NULL, NULL, '2025-08-10 10:52:55', '2025-08-10 10:52:55'),
(3, 'App\\Models\\User', 2, 'auth_token', 'ab83cea7d654fe58273abd3b184f7588533133b4e05883c3be03a8c69d79a506', '[\"*\"]', NULL, NULL, '2025-08-10 10:55:19', '2025-08-10 10:55:19'),
(4, 'App\\Models\\User', 2, 'auth_token', '1a7178634cd785552590ff136d02d2ed6c7580a3c81a2b9ffbfb6f8a5e775298', '[\"*\"]', NULL, NULL, '2025-08-10 10:55:44', '2025-08-10 10:55:44'),
(5, 'App\\Models\\User', 1, 'auth_token', '11fc8a2b46307086d4d1810aa57e8095f71e461fca809a55521cf2c37d0a3e90', '[\"*\"]', NULL, NULL, '2025-08-10 11:01:24', '2025-08-10 11:01:24'),
(6, 'App\\Models\\User', 2, 'auth_token', '6793eab3638c0ee4d1dbf08874838e5fe36dd86a3a33a74eb65d610472661d77', '[\"*\"]', NULL, NULL, '2025-08-10 11:05:25', '2025-08-10 11:05:25'),
(7, 'App\\Models\\User', 1, 'auth_token', '47117a81084f83085cd035c888c506f12f134d37cb70a4fa4e42effd0698886d', '[\"*\"]', NULL, NULL, '2025-08-10 11:06:42', '2025-08-10 11:06:42'),
(8, 'App\\Models\\User', 1, 'auth_token', '03c2ba70374110951aa12055884632cfd0c988b6ac7adab5b43d7dfe7c651889', '[\"*\"]', NULL, NULL, '2025-08-10 11:10:31', '2025-08-10 11:10:31'),
(9, 'App\\Models\\User', 1, 'auth_token', '248c7221af0a8c6b84999a1209d38e359b031449bbe2b518272021ba061ff2b0', '[\"*\"]', NULL, NULL, '2025-08-10 11:19:36', '2025-08-10 11:19:36'),
(10, 'App\\Models\\User', 1, 'auth_token', 'fbde918a4fa3a8e7e8f05dbccb39f7160b62b77a469498fdfabef95c5e0a9ecd', '[\"*\"]', NULL, NULL, '2025-08-10 11:25:52', '2025-08-10 11:25:52'),
(11, 'App\\Models\\User', 1, 'auth_token', '0f74bff898b79a52742588012801bfad86974f212fc68d297fe15dc8cebc18a4', '[\"*\"]', NULL, NULL, '2025-08-10 11:30:15', '2025-08-10 11:30:15'),
(12, 'App\\Models\\User', 2, 'auth_token', 'a20fad04bed3699fe7798e043b110886a6a47a6c09f1f566b770d671642b8a0b', '[\"*\"]', NULL, NULL, '2025-08-10 11:30:34', '2025-08-10 11:30:34'),
(13, 'App\\Models\\User', 1, 'auth_token', 'ea03316d062718bf80a9b3e8df5f49121d357f0690161ff209d20208df76d841', '[\"*\"]', NULL, NULL, '2025-08-10 14:08:48', '2025-08-10 14:08:48'),
(14, 'App\\Models\\User', 2, 'auth_token', '7e132c285ca3085765d5fb149f86abaf8d048cdb9f3dd6043fb4c09c3698f8f2', '[\"*\"]', NULL, NULL, '2025-08-10 14:23:14', '2025-08-10 14:23:14'),
(15, 'App\\Models\\User', 1, 'auth_token', 'fd82759e01d495dfa2ea2a57d8535083891cecfe475ff221058edf44ec8788d3', '[\"*\"]', NULL, NULL, '2025-08-10 14:39:16', '2025-08-10 14:39:16'),
(16, 'App\\Models\\User', 1, 'auth_token', '4fb6cd6c567af1d81d73f790b8e4bb3d76291efb831b67fcdc66ddf6d7db64dd', '[\"*\"]', NULL, NULL, '2025-08-10 14:49:14', '2025-08-10 14:49:14'),
(17, 'App\\Models\\User', 1, 'auth_token', 'e65a30f936184c33251e93576faa8e0a58114a7f9a60a26bf067c08468c0c8e2', '[\"*\"]', NULL, NULL, '2025-08-10 15:26:14', '2025-08-10 15:26:14'),
(18, 'App\\Models\\User', 1, 'auth_token', 'a6692d9c54064243a5a71c2e4da1b052732528f64ac9366af8edf98a0c559d99', '[\"*\"]', NULL, NULL, '2025-08-10 15:52:39', '2025-08-10 15:52:39'),
(19, 'App\\Models\\User', 1, 'auth_token', '187ec79ad37ed0636b7e24dc222f61698165425cb66a5a2cbc46b93de5827508', '[\"*\"]', NULL, NULL, '2025-08-10 15:55:58', '2025-08-10 15:55:58'),
(20, 'App\\Models\\User', 1, 'auth_token', '64e7591e05a66eca57fb9a0c5f580ad14389da834cbe40e60d4458956eef8903', '[\"*\"]', NULL, NULL, '2025-08-10 15:56:05', '2025-08-10 15:56:05'),
(21, 'App\\Models\\User', 1, 'auth_token', '1ec880fb08f0e55645a45f5277929a5a47e7d65186f0e15903776924dda413be', '[\"*\"]', NULL, NULL, '2025-08-10 15:59:23', '2025-08-10 15:59:23'),
(22, 'App\\Models\\User', 1, 'auth_token', '5306db2911a15b73737c84199a87b4c3a9caa944810294b3b5bcd9787a499006', '[\"*\"]', NULL, NULL, '2025-08-10 15:59:39', '2025-08-10 15:59:39'),
(23, 'App\\Models\\User', 1, 'auth_token', 'f3ae83188a6b3a45ffbd46df420a5b02111663a55ce88b0b604f7da58407e683', '[\"*\"]', NULL, NULL, '2025-08-10 16:02:31', '2025-08-10 16:02:31'),
(24, 'App\\Models\\User', 1, 'auth_token', '67cad4b3734c7d285bf6eceefc54aa8913132386a1db9e0c1943adb2f1a4141f', '[\"*\"]', NULL, NULL, '2025-08-10 16:02:58', '2025-08-10 16:02:58'),
(25, 'App\\Models\\User', 1, 'auth_token', 'c97521a081c54cbe972b6eb6b56fd116b2867f166fe3ac082123f70c89217381', '[\"*\"]', NULL, NULL, '2025-08-10 16:12:53', '2025-08-10 16:12:53'),
(26, 'App\\Models\\User', 1, 'auth_token', '07ff8b8df3a8033695e751d16da303483a45fc4f86092dd8901988f6b4e3de18', '[\"*\"]', NULL, NULL, '2025-08-10 16:14:33', '2025-08-10 16:14:33'),
(27, 'App\\Models\\User', 1, 'auth_token', '320f78f7657911407fb547b2f7752a1c1f9157390b3bf971d29317cb395f5a14', '[\"*\"]', NULL, NULL, '2025-08-10 16:14:44', '2025-08-10 16:14:44'),
(28, 'App\\Models\\User', 1, 'auth_token', '0844fb79d108ef81f9695a886b2f833f36b1886bfdbcab23cfde2fd5e84ec414', '[\"*\"]', NULL, NULL, '2025-08-10 16:15:42', '2025-08-10 16:15:42'),
(29, 'App\\Models\\User', 1, 'auth_token', '1ab645e72d8cdb5bb8d77b60685d7e55fd48b912f8562b7fce666d30b165aa7e', '[\"*\"]', NULL, NULL, '2025-08-10 16:20:37', '2025-08-10 16:20:37'),
(30, 'App\\Models\\User', 1, 'auth_token', '1721e4a7f3a00e80594a673a7b92a564f262391f3557c20aa8ea24a8c8a73810', '[\"*\"]', '2025-08-10 16:30:46', NULL, '2025-08-10 16:30:45', '2025-08-10 16:30:46'),
(31, 'App\\Models\\User', 1, 'auth_token', '4bbaa3d340499f3b8dfae2c9338658e1d13ed3cce2220fda98743368a4dcec0a', '[\"*\"]', '2025-08-10 16:42:36', NULL, '2025-08-10 16:42:35', '2025-08-10 16:42:36'),
(32, 'App\\Models\\User', 1, 'auth_token', '454e09a9e32a2813985c9e68c0cab6b5b4fb527781ad9a79a1c7e31d04539ead', '[\"*\"]', '2025-08-11 03:45:15', NULL, '2025-08-11 03:45:14', '2025-08-11 03:45:15'),
(33, 'App\\Models\\User', 1, 'auth_token', '148b0f8cdc741bd4913eddaa08d02cfe238cd1ddf2fd8d195f350acdb89a35bd', '[\"*\"]', '2025-08-11 04:04:27', NULL, '2025-08-11 04:01:03', '2025-08-11 04:04:27'),
(34, 'App\\Models\\User', 1, 'auth_token', '32fcd7e805a56ab4e4c1f072c5b6d0955126df059622c306b07833557acca490', '[\"*\"]', '2025-08-11 04:04:54', NULL, '2025-08-11 04:04:54', '2025-08-11 04:04:54'),
(35, 'App\\Models\\User', 1, 'auth_token', '36839e8c8c78629a0982cbed12111fa481e6c493a0407836e5e1f5076f4ccfcd', '[\"*\"]', '2025-08-11 04:05:19', NULL, '2025-08-11 04:05:19', '2025-08-11 04:05:19'),
(36, 'App\\Models\\User', 2, 'auth_token', '3affd746b34b8f3cfa78dfb3c32e80fd98b4f396f060c99b503e8c19b3beddfb', '[\"*\"]', '2025-08-11 04:05:36', NULL, '2025-08-11 04:05:35', '2025-08-11 04:05:36'),
(37, 'App\\Models\\User', 1, 'auth_token', 'bc3cb08d9afaf686fdf98b587ff099c024b6cec7eb7522a6cc18c1bf6e7d1167', '[\"*\"]', '2025-08-11 05:41:21', NULL, '2025-08-11 04:05:46', '2025-08-11 05:41:21'),
(38, 'App\\Models\\User', 2, 'auth_token', '2e3a34844c5a458c6a240a2f44df6376f3cedd2fffda49140a5dd0d810d0539d', '[\"*\"]', '2025-08-11 05:52:54', NULL, '2025-08-11 05:52:35', '2025-08-11 05:52:54'),
(39, 'App\\Models\\User', 1, 'auth_token', '29f93cc6ebb92648ee76faa0ff8536614dfd1aea4996e577af27a2f79f7cb1b6', '[\"*\"]', '2025-08-11 05:55:20', NULL, '2025-08-11 05:53:58', '2025-08-11 05:55:20'),
(40, 'App\\Models\\User', 3, 'auth_token', '34caba651a6b8f37bbef2b35e633aed243be4bf5bf703b068bd36f4edda5e54b', '[\"*\"]', NULL, NULL, '2025-08-11 05:55:06', '2025-08-11 05:55:06'),
(41, 'App\\Models\\User', 3, 'auth_token', 'fc839ca9cb75a4bd2053223baeeea69baf3d081e6f79032c99eafee275f60f51', '[\"*\"]', '2025-08-11 05:56:38', NULL, '2025-08-11 05:56:38', '2025-08-11 05:56:38'),
(42, 'App\\Models\\User', 4, 'auth_token', 'ba2d7605122c9275182390e7e9c7625a61df97b95a01e7b7c14bb2f8359eea5b', '[\"*\"]', NULL, NULL, '2025-08-11 05:57:05', '2025-08-11 05:57:05'),
(43, 'App\\Models\\User', 4, 'auth_token', '8aa70f6032af23ffc41fd4be99c579436b54fb92c4fd2f498fb51421234bb116', '[\"*\"]', '2025-08-11 05:57:43', NULL, '2025-08-11 05:57:42', '2025-08-11 05:57:43'),
(44, 'App\\Models\\User', 5, 'auth_token', 'ca243a43c56ac1a8f0f8f5ecc8a4ce384cefc3f2c6c8a6ab3263d4806e7be901', '[\"*\"]', NULL, NULL, '2025-08-11 05:58:05', '2025-08-11 05:58:05'),
(45, 'App\\Models\\User', 6, 'auth_token', '64d6b4e0d0c0cb7f4c3994a36145f30c42f28f9acc10d8adba776270bea889b1', '[\"*\"]', NULL, NULL, '2025-08-11 05:59:33', '2025-08-11 05:59:33'),
(46, 'App\\Models\\User', 7, 'auth_token', '67e64345c00627193a12392c8d0faf5cc5b0cd8adba30520921fd058f9dcb3a3', '[\"*\"]', NULL, NULL, '2025-08-11 06:05:48', '2025-08-11 06:05:48'),
(47, 'App\\Models\\User', 7, 'auth_token', '233819e0511fa8f7b6b7b35bad2ae5f5f169ff428356cf81a174c0bb1c638d94', '[\"*\"]', '2025-08-11 06:06:10', NULL, '2025-08-11 06:06:02', '2025-08-11 06:06:10'),
(48, 'App\\Models\\User', 1, 'auth_token', '52166593832f08b455689b36d81637cd88cfab825d7e2a708c55ccd719a10296', '[\"*\"]', '2025-08-11 06:25:53', NULL, '2025-08-11 06:25:51', '2025-08-11 06:25:53'),
(49, 'App\\Models\\User', 8, 'auth_token', '66f7d52b2709148e159295f37739fe554f11a090ddaab9753a2d7bd1f5ad9d48', '[\"*\"]', NULL, NULL, '2025-08-11 06:33:04', '2025-08-11 06:33:04'),
(50, 'App\\Models\\User', 8, 'auth_token', '0a994c117617ba8f50c16b56adf546217afeab89cf3688ac33687661debb74b0', '[\"*\"]', '2025-08-11 06:37:55', NULL, '2025-08-11 06:33:09', '2025-08-11 06:37:55'),
(51, 'App\\Models\\User', 9, 'auth_token', 'ca311646be4e7b386b6aa9ea050fc10712b3fe271dadfbc61dfcdd3ab7fa3528', '[\"*\"]', NULL, NULL, '2025-08-11 06:38:25', '2025-08-11 06:38:25'),
(52, 'App\\Models\\User', 9, 'auth_token', 'a69ecbabeeb9d7c85409c99389d060fa8afce5dd8e7fdb706be00721b09dc13b', '[\"*\"]', '2025-08-11 06:39:15', NULL, '2025-08-11 06:38:34', '2025-08-11 06:39:15'),
(53, 'App\\Models\\User', 8, 'auth_token', '38a136e893560456220119b1e3c4f4d64f543ddb9fe8a52cdaf34e1995079bdd', '[\"*\"]', '2025-08-11 06:40:14', NULL, '2025-08-11 06:39:33', '2025-08-11 06:40:14');

-- --------------------------------------------------------

--
-- Table structure for table `tasks`
--

CREATE TABLE `tasks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `todo_list_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `completed` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tasks`
--

INSERT INTO `tasks` (`id`, `todo_list_id`, `title`, `completed`, `created_at`, `updated_at`) VALUES
(4, 9, 'Task 1', 1, '2025-08-11 06:33:36', '2025-08-11 06:33:45'),
(6, 10, 'orxan task 1', 1, '2025-08-11 06:39:03', '2025-08-11 06:39:13'),
(7, 10, 'orxan task 2', 0, '2025-08-11 06:39:11', '2025-08-11 06:39:11'),
(8, 9, 'task 2', 0, '2025-08-11 06:40:00', '2025-08-11 06:40:00');

-- --------------------------------------------------------

--
-- Table structure for table `todo_lists`
--

CREATE TABLE `todo_lists` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `todo_lists`
--

INSERT INTO `todo_lists` (`id`, `title`, `user_id`, `created_at`, `updated_at`) VALUES
(8, 'List 1', 8, '2025-08-11 06:33:21', '2025-08-11 06:33:21'),
(9, 'List 2', 8, '2025-08-11 06:33:28', '2025-08-11 06:33:28'),
(10, 'List orxan', 9, '2025-08-11 06:38:54', '2025-08-11 06:38:54');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(8, 'seymur', 'seymurss2002@gmail.com', NULL, '$2y$12$wl.k3Mm8sw0BkjQDcvCARuhVFni0N3rAJf5yo54ao3wIf3B.EcvdO', NULL, '2025-08-11 06:33:04', '2025-08-11 06:33:04'),
(9, 'orxan', 'orxan2002@gmail.com', NULL, '$2y$12$HjCLkUszorOgmEAl7bt0g.rQQ8c1Xdt.eTNkyraK9CmLSHh5VYE8u', NULL, '2025-08-11 06:38:25', '2025-08-11 06:38:25');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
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
-- Indexes for table `tasks`
--
ALTER TABLE `tasks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tasks_todo_list_id_foreign` (`todo_list_id`);

--
-- Indexes for table `todo_lists`
--
ALTER TABLE `todo_lists`
  ADD PRIMARY KEY (`id`),
  ADD KEY `todo_lists_user_id_foreign` (`user_id`);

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
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=54;

--
-- AUTO_INCREMENT for table `tasks`
--
ALTER TABLE `tasks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `todo_lists`
--
ALTER TABLE `todo_lists`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `tasks`
--
ALTER TABLE `tasks`
  ADD CONSTRAINT `tasks_todo_list_id_foreign` FOREIGN KEY (`todo_list_id`) REFERENCES `todo_lists` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `todo_lists`
--
ALTER TABLE `todo_lists`
  ADD CONSTRAINT `todo_lists_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
