-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 18 Jan 2026 pada 20.33
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `aplikasi_crud_buku`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `bukus`
--

CREATE TABLE `bukus` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `judul` varchar(255) NOT NULL,
  `pengarang` varchar(100) NOT NULL,
  `cover` varchar(255) DEFAULT NULL,
  `tahun_terbit` year(4) NOT NULL,
  `kategori_id` bigint(20) UNSIGNED NOT NULL,
  `penerbit_id` bigint(20) UNSIGNED NOT NULL,
  `stok` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `bukus`
--

INSERT INTO `bukus` (`id`, `judul`, `pengarang`, `cover`, `tahun_terbit`, `kategori_id`, `penerbit_id`, `stok`, `created_at`, `updated_at`) VALUES
(7, 'Itaque laudantium error quibusdam qui', 'Myah Strosina', '', '1993', 3, 5, 0, '2026-01-04 11:51:10', '2026-01-05 07:04:06'),
(8, 'Natus quas aut eius dolores.', 'Kathryn Bauch', '', '1988', 5, 2, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(9, 'Ipsam quod eos totam et autem.', 'Dr. Flo Dooley', '', '2019', 4, 5, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(10, 'Architecto optio id et in possimus.', 'Mr. Lucas Schmitt', '', '1998', 2, 4, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(11, 'Aliquid sed mollitia facere.', 'Mrs. Audrey Schowalter', '', '1992', 4, 3, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(12, 'Fugiat deserunt consequatur necessitatibus.', 'Jermey Frami', '', '1994', 2, 4, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(13, 'Velit tempore veritatis nesciunt.', 'Hyman Schinner', '', '2021', 6, 3, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(14, 'Fuga aspernatur quo.', 'Dr. Earnest Douglas DDS', '', '1998', 2, 1, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(15, 'Voluptatem dignissimos quidem in est.', 'Jasen Hauck', '', '2022', 6, 1, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(16, 'Tempore qui dolores.', 'Rozella Dach', '', '1979', 2, 1, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(17, 'Eaque et omnis ea harum.', 'Shayne Bartell', '', '2019', 3, 5, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(18, 'Dolorem similique similique error sed et.', 'Miss Angie Purdy Sr.', '', '1984', 1, 5, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(19, 'Laudantium velit illum sint.', 'Dr. Justina Schuppe', '', '2020', 5, 2, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(20, 'Quo quasi illo vel voluptas neque.', 'Bernie Friesen', '', '1979', 6, 2, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(21, 'Illum ad cumque quis consectetur id.', 'Ryley Greenfelder', '', '2017', 4, 3, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(22, 'Id a labore et mollitia.', 'Ms. Agnes Wilkinson II', '', '2000', 2, 1, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(23, 'Porro qui reprehenderit.', 'Shanon Kohler', '', '1986', 4, 6, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(24, 'Ipsa non corporis facere consequatur.', 'Major Gleichner III', '', '1989', 4, 5, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(25, 'Dolores repellendus modi dignissimos voluptates facilis.', 'Zoie Schimmel MD', '', '2020', 1, 5, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(26, 'Odio quisquam repellat iure officiis magni.', 'Mustafa Ratke DDS', '', '2025', 4, 1, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(27, 'Aut explicabo corrupti suscipit qui.', 'Davion Crooks', '', '1981', 3, 5, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(28, 'Quidem quo consequuntur animi iusto.', 'Shyann Marks I', '', '1990', 6, 6, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(29, 'In perspiciatis error nulla quidem nam.', 'Ms. Elfrieda Runolfsdottir III', '', '1974', 3, 1, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(30, 'Et sapiente nihil iste unde.', 'Breanna Bruen', '', '1978', 2, 2, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(31, 'Accusantium quidem rem aut.', 'Hattie Nikolaus II', '', '1993', 3, 1, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(32, 'Laborum et quia et et.', 'Prof. Toy Borer II', '', '1993', 4, 3, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(33, 'Ut consequatur culpa libero reprehenderit.', 'Prof. Emil Herzog', '', '1980', 6, 5, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(34, 'Temporibus rerum provident reprehenderit.', 'Felicity Robel', '', '2004', 1, 4, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(35, 'Repellendus voluptates voluptas quia repellendus eligendi.', 'Evie Wilderman', '', '2000', 3, 2, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(36, 'Autem quasi quam.', 'Dr. Isaac Swaniawski II', '', '1985', 2, 5, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(37, 'Earum saepe eveniet aliquid qui.', 'Dr. Jabari Cummings', '', '2022', 4, 6, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(38, 'Quis enim expedita nihil.', 'Daphnee Armstrong', '', '2004', 6, 5, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(39, 'Ex suscipit aut omnis placeat.', 'Rashad Johnson III', '', '2007', 6, 2, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(40, 'Vel repellat totam iste nisi.', 'Mr. Afton Heidenreich DDS', '', '1970', 3, 5, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(41, 'Veniam omnis autem.', 'Prof. Leatha Ziemann III', '', '1991', 5, 5, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(42, 'Cupiditate consequuntur at.', 'Franz Senger', '', '2006', 2, 3, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(43, 'Hic minus voluptas.', 'Shyanne Walker', '', '2017', 4, 6, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(44, 'Aperiam nihil ea ut voluptas.', 'Finn Kreiger', '', '2018', 3, 3, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(45, 'Sed rerum explicabo impedit animi.', 'Viviane Morar', '', '2005', 4, 3, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(46, 'Quam omnis et.', 'Miss Beulah Sanford V', '', '2018', 6, 3, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(47, 'Eos ab optio dicta.', 'Javier Schaden', '', '1979', 3, 4, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(48, 'Aut velit rerum sequi vel.', 'Drake Walter', '', '2019', 1, 1, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(49, 'Ut et explicabo aliquid perferendis quis.', 'Mr. Weston Emard', '', '2006', 1, 2, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(50, 'Id dicta quia reiciendis.', 'Miss Donna Mertz Sr.', '', '2014', 6, 3, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(51, 'Totam voluptas corrupti quasi odio.', 'Mrs. Catherine Swaniawski Jr.', '', '2024', 1, 4, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(52, 'Repudiandae omnis accusamus non fuga.', 'Dr. Cletus Koss', '', '1982', 5, 3, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(53, 'Et repudiandae aperiam odio sapiente.', 'Laila King', '', '2025', 2, 1, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(54, 'Maxime amet dolorem ea et.', 'Otho Auer', '', '2023', 2, 3, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(55, 'Ipsam voluptate iste quo corporis ut.', 'Prof. Wallace Johnston', '', '2012', 5, 6, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10'),
(56, 'Nisi et non facere debitis.', 'Alize Kovacek', '', '2021', 5, 3, 0, '2026-01-04 11:51:10', '2026-01-04 11:51:10');

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `failed_jobs`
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
-- Struktur dari tabel `jobs`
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
-- Struktur dari tabel `job_batches`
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
-- Struktur dari tabel `kategoris`
--

CREATE TABLE `kategoris` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_kategori` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `kategoris`
--

INSERT INTO `kategoris` (`id`, `nama_kategori`, `created_at`, `updated_at`) VALUES
(1, 'komputer', '2026-01-04 10:02:38', '2026-01-04 10:02:38'),
(2, 'laptop', '2026-01-04 10:02:44', '2026-01-04 10:02:44'),
(3, 'lampu', '2026-01-04 10:02:54', '2026-01-04 10:02:54'),
(4, 'mouse', '2026-01-04 10:03:08', '2026-01-04 10:03:08'),
(5, 'internet', '2026-01-04 10:03:20', '2026-01-04 10:03:20'),
(6, 'wifii', '2026-01-04 10:04:13', '2026-01-05 07:08:29');

-- --------------------------------------------------------

--
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_01_04_162846_create_kategoris_table', 2),
(5, '2026_01_04_162910_create_penerbits_table', 2),
(6, '2026_01_04_162918_create_bukus_table', 2),
(7, '2026_01_04_173932_add_column_cover_to_bukus_table', 3),
(8, '2026_01_18_154705_add_stok_to_bukus_table', 4);

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `penerbits`
--

CREATE TABLE `penerbits` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_penerbit` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `penerbits`
--

INSERT INTO `penerbits` (`id`, `nama_penerbit`, `created_at`, `updated_at`) VALUES
(1, 'mulyono', '2026-01-04 10:00:45', '2026-01-04 10:00:45'),
(2, 'mulyani', '2026-01-04 10:01:05', '2026-01-04 10:01:05'),
(3, 'mulyadi', '2026-01-04 10:01:11', '2026-01-04 10:01:11'),
(4, 'mariadi', '2026-01-04 10:01:18', '2026-01-04 10:01:18'),
(5, 'mumun', '2026-01-04 10:01:30', '2026-01-04 10:01:30'),
(6, 'muntilan', '2026-01-04 10:04:35', '2026-01-04 10:04:35');

-- --------------------------------------------------------

--
-- Struktur dari tabel `sessions`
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
-- Dumping data untuk tabel `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('aUOHdsPhWqgAJkGYZyHzchw3jFK4caUGY5OvwOfn', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiTnFsclpRSGFqMUFjNFphb1lRa2ZNcVoweW5ORHVtamw2a1BVeTJjVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9idWt1IjtzOjU6InJvdXRlIjtzOjEwOiJidWt1LmluZGV4Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTtzOjU6ImFsZXJ0IjthOjA6e319', 1768764772),
('Mbv6onls7L68LB0bA5WyNKT0vh2NY7LcPGXptiHN', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiYkk0MG9Rb1M0UDF2SnUweEl2M251Z0VxVjd2NEtIcllnTEkyNGFLeiI7czo1OiJhbGVydCI7YTowOnt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJuZXciO2E6MDp7fXM6Mzoib2xkIjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9idWt1IjtzOjU6InJvdXRlIjtzOjEwOiJidWt1LmluZGV4Ijt9czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTt9', 1767626026);

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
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
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Ika Farikha', 'fika1717@gmail.com', '2026-01-04 10:21:27', '$2y$12$XsmepSg9LHGQmHZdHPYCcu7490WKAfblmZR5u2hIAKi/UnT0sVNQK', '390NLb8o6LruKOfFQqN3S6A4PoHSTJbbPHufSdjNZkbMW5F6wyBDJLVkJ57S', '2026-01-04 10:21:27', '2026-01-04 10:21:27');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `bukus`
--
ALTER TABLE `bukus`
  ADD PRIMARY KEY (`id`),
  ADD KEY `bukus_kategori_id_foreign` (`kategori_id`),
  ADD KEY `bukus_penerbit_id_foreign` (`penerbit_id`);

--
-- Indeks untuk tabel `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indeks untuk tabel `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indeks untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indeks untuk tabel `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indeks untuk tabel `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `kategoris`
--
ALTER TABLE `kategoris`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indeks untuk tabel `penerbits`
--
ALTER TABLE `penerbits`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `bukus`
--
ALTER TABLE `bukus`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=58;

--
-- AUTO_INCREMENT untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `kategoris`
--
ALTER TABLE `kategoris`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT untuk tabel `penerbits`
--
ALTER TABLE `penerbits`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `bukus`
--
ALTER TABLE `bukus`
  ADD CONSTRAINT `bukus_kategori_id_foreign` FOREIGN KEY (`kategori_id`) REFERENCES `kategoris` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `bukus_penerbit_id_foreign` FOREIGN KEY (`penerbit_id`) REFERENCES `penerbits` (`id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
