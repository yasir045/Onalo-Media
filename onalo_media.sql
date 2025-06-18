-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 05, 2025 at 08:51 AM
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
-- Database: `bookvillaa`
--
CREATE DATABASE IF NOT EXISTS `bookvillaa` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `bookvillaa`;

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `id` int(100) NOT NULL,
  `user_id` int(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `price` int(100) NOT NULL,
  `quantity` int(100) NOT NULL,
  `image` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `message`
--

CREATE TABLE `message` (
  `id` int(100) NOT NULL,
  `user_id` int(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `number` varchar(12) NOT NULL,
  `message` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(100) NOT NULL,
  `user_id` int(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `number` varchar(12) NOT NULL,
  `email` varchar(100) NOT NULL,
  `method` varchar(50) NOT NULL,
  `address` varchar(500) NOT NULL,
  `total_products` varchar(1000) NOT NULL,
  `total_price` int(100) NOT NULL,
  `placed_on` varchar(50) NOT NULL,
  `payment_status` varchar(20) NOT NULL DEFAULT 'pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `price` int(100) NOT NULL,
  `image` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL,
  `user_type` varchar(20) NOT NULL DEFAULT 'user'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `user_type`) VALUES
(0, 'yasir', 'realfacts045@gmail.com', '$2y$10$0F/reUVyp3d3XHmNeEDVDOduHoDFsIVtTntmLtonN0fuwA1ivFg4m', 'Admin'),
(0, 'Yasir', '1234@gmail.com', '$2y$10$/f9JwC7b4WDVUow5cOuEqO47Q60GmPWPmaxnizr5vkfDiQwIBI0/y', 'User');
--
-- Database: `buyngrab_website`
--
CREATE DATABASE IF NOT EXISTS `buyngrab_website` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `buyngrab_website`;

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
-- Table structure for table `cities`
--

CREATE TABLE `cities` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `city_name` varchar(255) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `state_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cities`
--

INSERT INTO `cities` (`id`, `city_name`, `status`, `state_id`, `created_at`, `updated_at`) VALUES
(1, 'Andijon', 'Active', 1, '2024-10-23 06:47:09', '2025-01-06 23:10:21'),
(2, 'Asaka', 'Active', 1, '2024-10-23 06:47:34', '2025-01-06 23:11:03'),
(3, 'Ohunboboyev', 'Active', 1, '2024-10-23 06:47:55', '2025-01-06 23:11:36'),
(4, 'Qorgontepa', 'Active', 1, '2024-10-23 06:48:25', '2024-10-23 06:48:25'),
(5, 'Pahtaobod', 'Active', 1, '2024-10-23 06:48:49', '2024-10-23 06:48:49'),
(6, 'Poytug', 'Active', 1, '2024-10-23 06:49:57', '2024-12-30 13:12:04'),
(8, 'Honobod', 'Active', 1, '2024-10-23 06:50:53', '2024-10-23 06:50:53'),
(9, 'Hojaobod', 'Active', 1, '2024-10-23 06:51:08', '2024-10-23 06:51:08'),
(10, 'Shahrihon', 'Active', 1, '2024-10-23 06:51:27', '2024-10-23 06:51:27'),
(11, 'Kuyganyor', 'Active', 1, '2024-10-23 06:51:48', '2024-10-23 06:51:48'),
(12, 'Oltinkol', 'Active', 1, '2024-10-23 06:52:08', '2024-10-23 06:52:08'),
(13, 'Baliqchi', 'Active', 1, '2024-10-23 06:52:36', '2024-10-23 06:52:36'),
(15, 'Buloqboshi', 'Active', 1, '2024-10-23 06:54:03', '2024-10-23 06:54:03'),
(16, 'Boz', 'Active', 1, '2024-10-23 06:54:19', '2024-10-23 06:54:19'),
(17, 'Qorasuv', 'Active', 1, '2024-10-23 06:54:39', '2024-10-23 06:54:39'),
(18, 'Marhamat', 'Active', 1, '2024-10-23 06:55:00', '2024-10-23 06:55:00'),
(19, 'Oqoltin', 'Active', 1, '2024-10-23 06:55:19', '2024-10-23 06:55:19'),
(21, 'Olot', 'Active', 2, '2024-10-23 06:56:08', '2024-10-23 06:56:08'),
(22, 'Vobkent', 'Active', 2, '2024-10-23 06:56:28', '2024-10-23 06:56:28'),
(23, 'Gazli', 'Active', 2, '2024-10-23 06:56:46', '2024-10-23 06:56:46'),
(24, 'Galaosiyo', 'Active', 2, '2024-10-23 06:57:09', '2024-10-23 06:57:09'),
(25, 'Gijduvon', 'Active', 2, '2024-10-23 06:57:28', '2024-10-23 06:57:28'),
(26, 'Kogon', 'Active', 2, '2024-10-23 06:57:41', '2024-10-23 06:57:41'),
(27, 'Qorakol', 'Active', 2, '2024-10-23 06:58:02', '2024-10-23 06:58:02'),
(28, 'Romitan', 'Active', 2, '2024-10-23 06:58:20', '2024-10-23 06:58:20'),
(29, 'Shofirkon', 'Active', 2, '2024-10-23 06:58:37', '2024-10-23 06:58:37'),
(30, 'Jondor', 'Active', 2, '2024-10-23 06:58:56', '2024-10-23 06:58:56'),
(31, 'Qorovulbozor', 'Active', 2, '2024-10-23 06:59:19', '2024-10-23 06:59:19'),
(32, 'Aydarkol', 'Active', 3, '2024-10-23 06:59:41', '2024-10-23 06:59:41'),
(33, 'Balandchaqir', 'Active', 3, '2024-10-23 07:00:06', '2024-10-23 07:00:06'),
(34, 'Gagarin', 'Active', 3, '2024-10-23 07:00:32', '2024-10-23 07:00:32'),
(35, 'Gallaorol', 'Active', 3, '2024-10-23 07:00:53', '2024-10-23 07:00:53'),
(36, 'Goliblar', 'Active', 3, '2024-10-23 07:01:15', '2024-10-23 07:01:15'),
(37, 'Dashtobod', 'Active', 3, '2024-10-23 07:01:35', '2024-12-30 13:13:06'),
(38, 'Jizzah', 'Active', 3, '2024-10-23 07:01:53', '2024-10-23 07:01:53'),
(39, 'Dostlik', 'Active', 3, '2024-10-23 07:02:12', '2024-10-23 07:02:12'),
(40, 'Zomin', 'Active', 3, '2024-10-23 07:02:35', '2024-10-23 07:02:35'),
(41, 'Zarbdor', 'Active', 3, '2024-10-23 07:03:07', '2024-10-23 07:03:07'),
(42, 'Zafarobod', 'Active', 3, '2024-10-23 07:03:29', '2024-10-23 07:03:29'),
(43, 'Marjonbuloq', 'Active', 3, '2024-10-23 07:03:57', '2024-10-23 07:03:57'),
(44, 'Pahtakor', 'Active', 3, '2024-10-23 07:04:13', '2024-10-23 07:04:13'),
(45, 'Osmat', 'Active', 3, '2024-10-23 07:04:29', '2024-10-23 07:04:29'),
(46, 'Uchtepa', 'Active', 3, '2024-10-23 07:04:54', '2024-10-23 07:04:54'),
(47, 'Yangiqishloq', 'Active', 3, '2024-10-23 07:05:17', '2024-10-23 07:05:17'),
(48, 'Oqmangit', 'Active', 4, '2024-10-23 07:07:30', '2024-10-23 07:07:30'),
(50, 'Beruniy', 'Active', 4, '2024-10-23 07:07:57', '2024-10-23 07:07:57'),
(51, 'Boston', 'Active', 4, '2024-10-23 07:08:24', '2024-10-23 07:08:24'),
(52, 'Qanlikol', 'Active', 4, '2024-10-23 07:08:49', '2024-10-23 07:08:49'),
(53, 'Qoraozak', 'Active', 4, '2024-10-23 07:09:15', '2024-10-23 07:09:15'),
(54, 'Kegeyli', 'Active', 4, '2024-10-23 07:09:37', '2024-10-23 07:09:37'),
(55, 'Qongirot', 'Active', 4, '2024-10-23 07:10:00', '2024-10-23 07:10:00'),
(56, 'Mangit', 'Active', 4, '2024-10-23 07:10:26', '2024-10-23 07:10:26'),
(57, 'Moynoq', 'Active', 4, '2024-10-23 07:10:47', '2024-10-23 07:10:47'),
(58, 'Nukus', 'Active', 4, '2024-10-23 07:11:11', '2024-10-23 07:11:11'),
(59, 'Tahiatosh', 'Active', 4, '2024-10-23 07:11:33', '2024-10-23 07:11:33'),
(60, 'Tahtakopir', 'Active', 4, '2024-10-23 07:12:29', '2024-10-23 07:12:29'),
(61, 'Tortkol', 'Active', 4, '2024-10-23 07:12:53', '2024-10-23 07:12:53'),
(62, 'Tortkol', 'Active', 4, '2024-10-23 07:12:58', '2024-10-23 07:12:58'),
(63, 'Hojayli', 'Active', 4, '2024-10-23 07:13:23', '2024-10-23 07:13:23'),
(64, 'Chimboy', 'Active', 4, '2024-10-23 07:13:42', '2024-10-23 07:13:42'),
(65, 'Shumanay', 'Active', 4, '2024-10-23 07:14:02', '2024-10-23 07:14:02'),
(66, 'Beshkent', 'Active', 5, '2024-10-23 07:15:06', '2024-10-23 07:15:06'),
(67, 'Guzor', 'Active', 5, '2024-10-23 07:15:44', '2024-10-23 07:15:44'),
(68, 'Dehqonobod', 'Active', 5, '2024-10-23 07:16:04', '2024-10-23 07:16:04'),
(69, 'Qamashi', 'Active', 5, '2024-10-23 07:16:23', '2024-10-23 07:16:23'),
(70, 'Karashina', 'Active', 5, '2024-10-23 07:16:43', '2024-10-23 07:16:43'),
(71, 'Qarshi', 'Active', 5, '2024-10-23 07:17:02', '2024-10-23 07:17:02'),
(72, 'Koson', 'Active', 5, '2024-10-23 07:17:24', '2024-10-23 07:17:24'),
(73, 'Kasbi', 'Active', 5, '2024-10-23 07:17:58', '2024-10-23 07:17:58'),
(74, 'Kitob', 'Active', 5, '2024-10-23 07:18:20', '2024-10-23 07:18:20'),
(75, 'Muborak', 'Active', 5, '2024-10-23 07:18:47', '2024-10-23 07:18:47'),
(76, 'Muglon', 'Active', 5, '2024-10-23 07:19:06', '2024-10-23 07:19:06'),
(77, 'Talimarjon', 'Active', 5, '2024-10-23 07:19:26', '2024-10-23 07:19:26'),
(79, 'Chiroqchi', 'Active', 5, '2024-10-23 07:20:05', '2024-10-23 07:20:05'),
(80, 'Shahrisabz', 'Active', 5, '2024-10-23 07:20:23', '2024-10-23 07:20:23'),
(81, 'Yakkabog', 'Active', 5, '2024-10-23 07:20:43', '2024-10-23 07:20:43'),
(82, 'Mirishkor', 'Active', 5, '2024-10-23 07:21:06', '2024-10-23 07:21:06'),
(83, 'Nishon', 'Active', 5, '2024-10-23 07:21:23', '2024-10-23 07:21:23'),
(84, 'Beshrobot', 'Active', 6, '2024-10-23 07:28:07', '2024-10-23 07:28:07'),
(85, 'Zarafshon', 'Active', 6, '2024-10-23 07:28:28', '2024-10-23 07:28:28'),
(86, 'Konimeh', 'Active', 6, '2024-10-23 07:28:49', '2024-10-23 07:28:49'),
(87, 'Karmana', 'Active', 6, '2024-10-23 07:29:09', '2024-10-23 07:29:09'),
(88, 'Qiziltepa', 'Active', 6, '2024-10-23 07:29:29', '2024-10-23 07:29:29'),
(89, 'Navoiy', 'Active', 6, '2024-10-23 07:29:49', '2024-10-23 07:29:49'),
(90, 'Nurota', 'Active', 6, '2024-10-23 07:30:11', '2024-10-23 07:30:11'),
(91, 'Tomdibuloq', 'Active', 6, '2024-10-23 07:30:35', '2024-10-23 07:30:35'),
(93, 'Uchquduq', 'Active', 6, '2024-10-23 07:38:04', '2024-10-23 07:38:04'),
(94, 'Yangirobot', 'Active', 6, '2024-10-23 07:38:25', '2024-10-23 07:38:25'),
(95, 'Jomashoy', 'Active', 7, '2024-10-23 07:39:02', '2024-10-23 07:39:02'),
(96, 'Kosonsoy', 'Active', 7, '2024-10-23 07:39:20', '2024-10-23 07:39:20'),
(97, 'Namangan', 'Active', 7, '2024-10-23 07:39:43', '2024-10-23 07:39:43'),
(98, 'Norin', 'Active', 7, '2024-10-23 07:40:02', '2024-10-23 07:40:02'),
(99, 'Mingbuloq', 'Active', 7, '2024-10-23 07:40:22', '2024-10-23 07:40:22'),
(100, 'Pop', 'Active', 7, '2024-10-23 07:40:39', '2024-10-23 07:40:39'),
(101, 'Toshbuloq', 'Active', 7, '2024-10-23 07:41:03', '2024-10-23 07:41:03'),
(102, 'Toraqorgon', 'Active', 7, '2024-10-23 07:42:40', '2024-10-23 07:42:40'),
(103, 'Uchqorgon', 'Active', 7, '2024-10-23 07:43:01', '2024-10-23 07:43:01'),
(104, 'Uychi', 'Active', 7, '2024-10-23 07:43:19', '2024-10-23 07:43:19'),
(105, 'Haqqulobod', 'Active', 7, '2024-10-23 07:43:41', '2024-10-23 07:43:41'),
(106, 'Yangiqorgon', 'Active', 7, '2024-10-23 07:43:59', '2024-10-23 07:43:59'),
(107, 'Chortoq', 'Active', 7, '2024-10-23 07:44:17', '2024-10-23 07:44:17'),
(108, 'Chust', 'Active', 7, '2024-10-23 07:44:36', '2024-10-23 07:44:36'),
(109, 'Oqtosh', 'Active', 8, '2024-10-23 07:45:06', '2024-10-23 07:45:06'),
(110, 'Bulungur', 'Active', 8, '2024-10-23 07:45:28', '2024-10-23 07:45:28'),
(111, 'Gozalkent', 'Active', 8, '2024-10-23 07:45:48', '2024-10-23 07:45:48'),
(112, 'Gulobod', 'Active', 8, '2024-10-23 07:46:06', '2024-10-23 07:46:06'),
(113, 'Darband', 'Active', 8, '2024-10-23 07:46:26', '2024-10-23 07:46:26'),
(114, 'Jomboy', 'Active', 8, '2024-10-23 07:46:43', '2024-10-23 07:46:43'),
(115, 'Juma', 'Active', 8, '2024-10-23 07:47:03', '2024-10-23 07:47:03'),
(116, 'Ziadin', 'Active', 8, '2024-10-23 07:47:21', '2024-10-23 07:47:21'),
(117, 'Ishtihon', 'Active', 8, '2024-10-23 07:47:44', '2024-10-23 07:47:44'),
(118, 'Kattaqorgon', 'Active', 8, '2024-10-23 07:48:04', '2024-10-23 07:48:04'),
(119, 'Qoshrobod', 'Active', 8, '2024-10-23 07:48:24', '2024-10-23 07:48:24'),
(120, 'Loish', 'Active', 8, '2024-10-23 07:48:41', '2024-10-23 07:48:41'),
(121, 'Nurobod', 'Active', 8, '2024-10-23 07:48:58', '2024-10-23 07:48:58'),
(122, 'Payariq', 'Active', 8, '2024-10-23 07:49:16', '2024-10-23 07:49:16'),
(123, 'Payshanba', 'Active', 8, '2024-10-23 07:49:34', '2024-10-23 07:49:34'),
(124, 'Samarqand', 'Active', 8, '2024-10-23 07:49:52', '2024-10-23 07:49:52'),
(125, 'Tayloq', 'Active', 8, '2024-10-23 07:50:14', '2024-10-23 07:50:14'),
(126, 'Urgut', 'Active', 8, '2024-10-23 07:50:36', '2024-10-23 07:50:36'),
(127, 'Chelak', 'Active', 8, '2024-10-23 07:50:54', '2024-10-23 07:50:54'),
(128, 'Angor', 'Active', 9, '2024-10-23 18:22:30', '2024-10-23 18:22:30'),
(129, 'Boysun', 'Active', 9, '2024-10-23 18:22:58', '2024-10-23 18:22:58'),
(130, 'Bandihon', 'Active', 9, '2024-10-23 18:23:19', '2024-10-23 18:23:19'),
(131, 'Denov', 'Active', 9, '2024-10-23 18:23:41', '2024-10-23 18:23:41'),
(132, 'Jarqorgon', 'Active', 9, '2024-10-23 18:24:00', '2024-10-23 18:24:00'),
(133, 'Qorlik', 'Active', 9, '2024-10-23 18:24:19', '2024-10-23 18:24:19'),
(134, 'Qiziriq', 'Active', 9, '2024-10-23 18:24:54', '2024-10-23 18:24:54'),
(135, 'Qumqorgon', 'Active', 9, '2024-10-23 18:25:16', '2024-10-23 18:25:16'),
(136, 'Muzrobod', 'Active', 9, '2024-10-23 18:25:34', '2024-10-23 18:25:34'),
(137, 'Muzrobod', 'Active', 9, '2024-10-23 18:25:36', '2024-10-23 18:25:36'),
(138, 'Sariosiyo', 'Active', 9, '2024-10-23 18:26:00', '2024-10-23 18:26:00'),
(139, 'Sariq', 'Active', 9, '2024-10-23 18:26:27', '2024-10-23 18:26:27'),
(140, 'Termiz', 'Active', 9, '2024-10-23 18:26:47', '2024-10-23 18:26:47'),
(141, 'Uzun', 'Active', 9, '2024-10-23 18:27:09', '2024-10-23 18:27:09'),
(142, 'Uchqizil', 'Active', 9, '2024-10-23 18:27:30', '2024-10-23 18:27:30'),
(143, 'Halqobod', 'Active', 9, '2024-10-23 18:27:55', '2024-10-23 18:27:55'),
(144, 'Shargun', 'Active', 9, '2024-10-23 18:28:16', '2024-10-23 18:28:16'),
(145, 'Sherobod', 'Active', 9, '2024-10-23 18:28:41', '2024-10-23 18:28:41'),
(146, 'Shorchi', 'Active', 9, '2024-10-23 18:29:03', '2024-10-23 18:29:03'),
(147, 'Sirdaryo', 'Active', 10, '2024-10-23 18:30:18', '2024-10-23 18:30:18'),
(148, 'Baht', 'Active', 10, '2024-10-23 18:30:35', '2024-10-23 18:30:35'),
(149, 'Boyovut', 'Active', 10, '2024-10-23 18:30:53', '2024-10-23 18:30:53'),
(150, 'Guliston', 'Active', 10, '2024-10-23 18:31:21', '2024-10-23 18:31:21'),
(151, 'Navroz', 'Active', 10, '2024-10-23 18:31:40', '2024-10-23 18:31:40'),
(152, 'Sayhunobod', 'Active', 10, '2024-10-23 18:32:10', '2024-10-23 18:32:10'),
(153, 'Sardoba', 'Active', 10, '2024-10-23 18:32:27', '2024-10-23 18:32:27'),
(154, 'Sirdaryo', 'Active', 10, '2024-10-23 18:32:54', '2024-10-23 18:32:54'),
(155, 'Terenozek', 'Active', 10, '2024-10-23 18:33:23', '2024-10-23 18:33:23'),
(156, 'Xovos', 'Active', 10, '2024-10-23 18:33:45', '2024-10-23 18:33:45'),
(157, 'Shirin', 'Active', 10, '2024-10-23 18:34:02', '2024-10-23 18:34:02'),
(158, 'Yangiyer', 'Active', 10, '2024-10-23 18:34:20', '2024-10-23 18:34:20'),
(159, 'Oltiariq', 'Active', 11, '2024-10-23 18:34:38', '2024-10-23 18:34:38'),
(160, 'Bogdod', 'Active', 11, '2024-10-23 18:34:59', '2024-10-23 18:34:59'),
(161, 'Beshariq', 'Active', 11, '2024-10-23 18:35:44', '2024-10-23 18:35:44'),
(162, 'Vodil', 'Active', 11, '2024-10-23 18:36:03', '2024-10-23 18:36:03'),
(163, 'Dangara', 'Active', 11, '2024-10-23 18:36:27', '2024-10-23 18:36:27'),
(164, 'Qoqon', 'Active', 11, '2024-10-23 18:36:46', '2024-10-23 18:36:46'),
(165, 'Quva', 'Active', 11, '2024-10-23 18:37:18', '2024-10-23 18:37:18'),
(166, 'Quvasoy', 'Active', 11, '2024-10-23 18:37:35', '2024-10-23 18:37:35'),
(167, 'Langar', 'Active', 11, '2024-10-23 18:39:27', '2024-10-23 18:39:27'),
(168, 'Margilon', 'Active', 11, '2024-10-23 18:39:47', '2024-10-23 18:39:47'),
(169, 'Navbahor', 'Active', 11, '2024-10-23 18:40:08', '2024-10-23 18:40:08'),
(170, 'Ravon', 'Active', 11, '2024-10-23 18:40:34', '2024-10-23 18:40:34'),
(171, 'Rishton', 'Active', 11, '2024-10-23 18:40:52', '2024-10-23 18:40:52'),
(172, 'Toshloq', 'Active', 11, '2024-10-23 18:41:11', '2024-10-23 18:41:11'),
(173, 'Uchkopriq', 'Active', 11, '2024-10-23 18:41:31', '2024-10-23 18:41:31'),
(174, 'Fargona', 'Active', 11, '2024-10-23 18:41:51', '2024-10-23 18:41:51'),
(175, 'Hamza', 'Active', 11, '2024-10-23 18:42:11', '2024-10-23 18:42:11'),
(176, 'Shohimardon', 'Active', 11, '2024-10-23 18:42:43', '2024-10-23 18:42:43'),
(177, 'Yozyovon', 'Active', 11, '2024-10-23 18:43:02', '2024-10-23 18:43:02'),
(178, 'Yaypan', 'Active', 11, '2024-10-23 18:43:20', '2024-10-23 18:43:20'),
(179, 'Yangi Margilon', 'Active', 11, '2024-10-23 18:43:37', '2024-10-23 18:43:37'),
(180, 'Yangiqorgon', 'Active', 11, '2024-10-23 18:43:57', '2024-10-23 18:43:57'),
(181, 'Bogot', 'Active', 12, '2024-10-23 18:44:56', '2024-10-23 18:44:56'),
(182, 'Gurlan', 'Active', 12, '2024-10-23 18:45:13', '2024-10-23 18:45:13'),
(183, 'Qorovul', 'Active', 12, '2024-10-23 18:45:35', '2024-10-23 18:45:35'),
(184, 'Qoshkopir', 'Active', 12, '2024-10-23 18:46:22', '2024-10-23 18:46:22'),
(185, 'Pitnak', 'Active', 12, '2024-10-23 18:46:38', '2024-10-23 18:46:38'),
(186, 'Urganch', 'Active', 12, '2024-10-23 18:46:55', '2024-10-23 18:46:55'),
(187, 'Hozarasp', 'Active', 12, '2024-10-23 18:47:14', '2024-10-23 18:47:14'),
(188, 'Honqa', 'Active', 12, '2024-10-23 18:47:33', '2024-10-23 18:47:33'),
(189, 'Hiva', 'Active', 12, '2024-10-23 18:47:53', '2024-10-23 18:47:53'),
(190, 'Cholish', 'Active', 12, '2024-10-23 21:16:01', '2024-10-23 21:16:01'),
(191, 'Shovot', 'Active', 12, '2024-10-23 21:16:20', '2024-10-23 21:16:20'),
(192, 'Yangiariq', 'Active', 12, '2024-10-23 21:16:37', '2024-10-23 21:16:37'),
(193, 'Soqoq', 'Active', 13, '2024-10-23 21:17:09', '2024-10-23 21:17:09'),
(194, 'Oqqorgon', 'Active', 13, '2024-10-23 21:17:28', '2024-10-23 21:17:28'),
(195, 'Olmaliq', 'Active', 13, '2024-10-23 21:17:46', '2024-10-23 21:17:46'),
(196, 'Angren', 'Active', 13, '2024-10-23 21:18:04', '2024-10-23 21:18:04'),
(197, 'Ohangaron', 'Active', 13, '2024-10-23 21:18:23', '2024-10-23 21:18:23'),
(198, 'Bekobod', 'Active', 13, '2024-10-23 21:18:43', '2024-10-23 21:18:43'),
(199, 'Katta Chimyon', 'Active', 13, '2024-10-23 21:19:17', '2024-10-23 21:19:17'),
(200, 'Boka', 'Active', 13, '2024-10-23 21:19:35', '2024-10-23 21:19:35'),
(201, 'Gazalkent', 'Active', 13, '2024-10-23 21:19:58', '2024-10-23 21:19:58'),
(202, 'Gulbahor', 'Active', 13, '2024-10-23 21:20:18', '2024-10-23 21:20:18'),
(203, 'Durmon', 'Active', 13, '2024-10-23 21:21:06', '2024-10-23 21:21:06'),
(204, 'Dostobod', 'Active', 13, '2024-10-23 21:21:24', '2024-10-23 21:21:24'),
(205, 'Zangiota', 'Active', 13, '2024-10-23 21:21:47', '2024-10-23 21:21:47'),
(206, 'Zafar', 'Active', 13, '2024-10-23 21:23:42', '2024-10-23 21:23:42'),
(207, 'Iskandar', 'Active', 13, '2024-10-23 21:24:00', '2024-10-23 21:24:00'),
(208, 'Qorasuv', 'Active', 13, '2024-10-23 21:24:18', '2024-10-23 21:24:18'),
(209, 'Keles', 'Active', 13, '2024-10-23 21:24:35', '2024-10-23 21:24:35'),
(210, 'Qibray', 'Active', 13, '2024-10-23 21:25:01', '2024-10-23 21:25:01'),
(211, 'Koksaroy', 'Active', 13, '2024-10-23 21:25:18', '2024-10-23 21:25:18'),
(212, 'Krasnogorsk', 'Active', 13, '2024-10-23 21:29:44', '2024-10-23 21:29:44'),
(213, 'Mirobod', 'Active', 13, '2024-10-23 21:30:03', '2024-10-23 21:30:03'),
(214, 'Nazarbek', 'Active', 13, '2024-10-23 21:30:58', '2024-10-23 21:30:58'),
(215, 'Toytepa', 'Active', 13, '2024-10-23 21:31:17', '2024-10-23 21:31:17'),
(218, 'Parkent', 'Active', 13, '2024-10-23 21:32:10', '2024-10-23 21:32:10'),
(220, 'Pskent', 'Active', 13, '2024-10-23 21:33:18', '2024-10-23 21:33:18'),
(221, 'Tashmore', 'Active', 13, '2024-10-23 21:35:38', '2024-10-23 21:35:38'),
(222, 'Salar', 'Active', 13, '2024-10-23 21:35:59', '2024-10-23 21:35:59'),
(223, 'Turkiston', 'Active', 13, '2024-10-23 21:36:34', '2024-10-23 21:36:34'),
(224, 'Ortaovul', 'Active', 13, '2024-10-23 21:38:02', '2024-10-23 21:38:02'),
(225, 'Hojakent', 'Active', 13, '2024-10-23 21:38:29', '2024-10-23 21:38:29'),
(226, 'Chorvoq', 'Active', 13, '2024-10-23 21:38:50', '2024-10-23 21:38:50'),
(227, 'Chinoz', 'Active', 13, '2024-10-23 21:39:19', '2024-10-23 21:39:19'),
(228, 'Chirchiq', 'Active', 13, '2024-10-23 21:39:39', '2024-10-23 21:39:39'),
(229, 'Eshonguzar', 'Active', 13, '2024-10-23 21:40:27', '2024-10-23 21:40:27'),
(230, 'Yangiobod', 'Active', 13, '2024-10-23 21:41:18', '2024-10-23 21:41:18'),
(231, 'Yangibozor', 'Active', 13, '2024-10-23 21:41:37', '2024-10-23 21:41:37'),
(232, 'Yangiyol', 'Active', 13, '2024-10-23 21:42:01', '2024-10-23 21:42:01'),
(233, 'Toshkent', 'Active', 13, '2024-11-11 07:31:30', '2024-12-06 13:12:50');

-- --------------------------------------------------------

--
-- Table structure for table `confirm_delete_lists`
--

CREATE TABLE `confirm_delete_lists` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `type` varchar(255) DEFAULT NULL,
  `delete_reason` longtext DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `confirm_delete_lists`
--

INSERT INTO `confirm_delete_lists` (`id`, `type`, `delete_reason`, `created_at`, `updated_at`) VALUES
(1, 'user_account', 'ere', '2024-12-05 15:40:31', '2024-12-05 15:40:31');

-- --------------------------------------------------------

--
-- Table structure for table `contact_messages`
--

CREATE TABLE `contact_messages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `first_name` varchar(255) NOT NULL,
  `last_name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `contact_messages`
--

INSERT INTO `contact_messages` (`id`, `first_name`, `last_name`, `email`, `phone`, `message`, `created_at`, `updated_at`) VALUES
(1, 'Montanah', 'Sudell', 'ezlbraiejzub@dont-reply.me', '+13053550696', 'APC and sniff through his credo For those mice May be able to dig myself and I looked', '2024-11-23 01:28:42', NULL),
(2, 'AnthonyfesIM', 'AnthonyfesIM', 'info@avtoshkola-s.ru', '83982368554', 'Выражаю огромную благодарность за доступное разъяснение ПДД инструктору Ткаченко Сергею Дмитриевичу!!! Сидишь дома читаешь - каша в голове. Приходишь в класс, так все доступно, понятно объяснит, разъяснит, все с юмором, на позитиве, что в голове все укладывается по полочкам, все на своих местах))) Администратор Кристина такая позитивная, отзывчивая девушка. Можно обратиться по любому вопросу, всегда поможет, расскажет, сориентирует. И, наконец, инструктор Андрей - позитивчик, ответит на любой вопрос, на понятном тебе языке) В целом, конечно очень положительное впечатление от учебного процесса. Я очень доволен!)))) \r\n<a href=\"https://www.autoschool163.ru/\">Автошкола в Самаре</a>', '2024-11-27 06:09:30', NULL),
(3, 'Angus', 'Levie', 'anguslevie@gmail.com', '00353877761357', 'Hi,\r\n\r\nI need your help with a problem I\'ve got. I messed up with a young girl and now she\'s upset with me. I know I was in the wrong and I want to fix it. Can you help me figure out what to do?\r\n\r\nI\'m willing to pay for your time and expertise. Please call me as soon as you can.\r\n\r\nMy Whatsapp: +353877761357\r\nMy phone: +17852122012\r\nMy email: anguslevie@gmail.com\r\nThanks,\r\nAngus', '2024-11-28 03:19:39', NULL),
(4, 'Amelia', 'Brown', 'ameliabrown5822@gmail.com', '610156737', 'Hi there,\r\n\r\nWe run a YouTube growth service, which increases your number of subscribers both safely and practically.\r\n\r\n- We guarantee to gain you 700-1500+ subscribers per month.\r\n- People subscribe because they are interested in your channel/videos, increasing likes, comments and interaction.\r\n- All actions are made manually by our team. We do not use any \'bots\'.\r\n\r\n The price is just $60 (USD) per month, and we can start immediately.\r\n\r\nIf you have any questions, let me know, and we can discuss further.\r\n\r\nKind Regards,\r\nAmelia', '2024-11-28 13:59:50', NULL),
(5, 'Baltasar', 'Iskiw', 'eribiareieub@do-not-respond.me', '+18174905620', 'Most probably go to the right now He turned the mtrrits before', '2024-11-29 22:54:16', NULL),
(6, 'Windsor', 'De Havilland', 'eaizblesizub@do-not-respond.me', '+13055929022', 'Therefore take this way the dead man Memory eternal to his nest with', '2024-12-02 08:57:54', NULL),
(7, 'Joanna', 'Riggs', 'joannariggs94@gmail.com', '434964243', 'Hi,\r\n\r\nI just visited buyngrab.com and wondered if you\'d ever thought about having an engaging video to explain what you do?\r\n\r\nOur videos cost just $195 for a 30 second video ($239 for 60 seconds) and include a full script, voice-over and video.\r\n\r\nI can show you some previous videos we\'ve done if you want me to send some over. Let me know if you\'re interested in seeing samples of our previous work. If you are not interested, just use the link at the bottom.\r\n\r\nRegards,\r\nJoanna\r\n\r\nUnsubscribe: https://removeme.live/unsubscribe.php?d=buyngrab.com', '2024-12-03 16:17:45', NULL),
(8, 'P_snkaO', 'P_qzkaO', 'alnacentflyc1988@stomatolog4-3d-printery.store', '84875221735', 'Нужна сантехническая помощь? Обратитесь к нашим мастерам!, Экстренный вызов сантехника в Сан-Хосе. \r\nЭффективный ремонт сантехники по доступной цене, Заполните онлайн-заявку на вызов мастера. \r\nРешаем любые проблемы с водопроводом в Сан-Хосе, Круглосуточная помощь сантехника в Сан-Хосе. \r\nЛучший мастер по ремонту сантехники в Сан-Хосе, Наши специалисты подберут оптимальное решение для вас. \r\nЭкстренный вызов сантехника по выгодной цене, Звоните прямо сейчас и наши специалисты приедут в удобное время. \r\nРешаем проблемы с канализацией в Сан-Хосе быстро и качественно, Эксперты в области сантехники помогут вам в любой ситуации. \r\nКачественный ремонт водопровода по доступным ценам, Экспресс услуги сантехника в вашем районе. \r\nplumber san jose <a href=https://www.plumbersan-joseca4.com>https://www.plumbersan-joseca4.com</a> .', '2024-12-09 13:39:16', '2024-12-09 13:39:16'),
(9, 'Sherbek', 'Isakulov', 'sherbek_i@hotmail.com', '+998 90 041 6040', '<p>Please fix our technical issue on the main page. Thanks Sherbek Isakulov</p>', '2024-12-10 10:17:11', '2024-12-10 10:17:11'),
(10, 'Sherbek', 'Isakulov', 'sherbek_i@hotmail.com', '+998 90 041 6040', '<p>Please</p>', '2024-12-10 10:17:30', '2024-12-10 10:17:30'),
(11, 'muslima', 'kamolova', 'kamolovamuslima874@gmail.com', '998997235532', '<p>tghyjuhjgffyyh</p>', '2024-12-10 16:35:49', '2024-12-10 16:35:49'),
(12, 'muslima', 'kamolova', 'kamolovamuslima874@gmail.com', '+998997235532', '<p><br></p>', '2024-12-10 16:56:33', '2024-12-10 16:56:33'),
(13, 'Sherbek', 'Isakulov', 'sherbek_i@hotmail.com', '+998 90 041 6040', '<p>Testing</p>', '2024-12-11 04:27:17', '2024-12-11 04:27:17'),
(14, 'Angus', 'Levie', 'anguslevie@gmail.com', '00353877761357', 'Hi,\r\n\r\nI need your help with a problem I\'ve got. I messed up with a young girl and now she\'s upset with me. I know I was in the wrong and I want to fix it. Can you help me figure out what to do?\r\n\r\nI\'m willing to pay for your time and expertise. Please call me as soon as you can.\r\n\r\nMy Whatsapp: +353877761357\r\nMy phone: +17852122012\r\nMy email: anguslevie@gmail.com\r\nThanks,\r\nAngus', '2024-12-14 09:10:21', '2024-12-14 09:10:21'),
(15, 'Jerome', 'Higbee', 'jerome.higbee@googlemail.com', '7043279348', 'Hi there,\r\n\r\nWe’re excited to introduce Mintsuite, the ultimate platform to enhance your online presence and drive results. Mintsuite empowers you to create stunning websites, manage social media like a pro, and generate traffic effortlessly.\r\n\r\nCreate Stunning Websites\r\nManage Social Media Effortlessly\r\nGenerate Unlimited Traffic\r\n\r\nGrab Mintsuite now for just $16 (normally $180)!\r\n\r\nCheck out the amazing features of Mintsuite here: https://furtherinfo.info/mint\r\n\r\nThanks for your time,\r\nJerome', '2024-12-15 19:53:37', '2024-12-15 19:53:37'),
(16, 'Muslima', 'Kamolova', 'Kamolovamuslima874@gmail.com', '+998 (99) 723-55-32', '<p><font style=\"vertical-align: inherit;\"><font style=\"vertical-align: inherit;\">NNo</font></font></p>', '2024-12-21 13:44:25', '2024-12-21 13:44:25'),
(17, 'Hailey', 'Atkins', 'patrick@businesstechgenius.com', '5551234567', 'Boost Your PR Strategy with Press Ranger  \r\n\r\nLeverage Press Ranger to streamline your PR campaigns, built to help you connect with over thousands of media professionals and outlets.  \r\n- Gain access to a extensive list of contacts with emails and profiles, interests, and social media links.  \r\n- Create tailored press releases and email pitches easily using automation.  \r\n- Track and manage your media campaigns with a built-in CRM.  \r\n- Distribute press releases to leading media platforms like renowned sites such as Business Insider at wholesale prices.  \r\n\r\nElevate your brand visibility and achieve the publicity you\'ve been aiming for.  \r\n\r\n++ Act now—this exclusive deal is valid for a short period: https://bit.ly/getpressmanager \r\n\r\n\r\n\r\n\r\n\r\nIf you choose to opt-out of future correspondence from us, simply reply with the message: \"No, Thank YOU\"\r\nSchillerstrasse 15, Watervliet, NY, USA, 86559', '2024-12-30 01:53:57', '2024-12-30 01:53:57'),
(18, 'Lawanna', 'Cavanaugh', 'jo.hanssen@gmx.net', '342975783', 'Dear Sir,\r\n Please send me more details to my email jo.hanssen@gmx.net\r\n\r\nThanks', '2024-12-30 11:05:05', '2024-12-30 11:05:05'),
(19, 'Angus', 'Levie', 'anguslevie@gmail.com', '00353877761357', 'Hi,\r\n\r\nI need your help with a problem I\'ve got. I messed up with a young girl and now she\'s upset with me. I know I was in the wrong and I want to fix it. Can you help me figure out what to do?\r\n\r\nI\'m willing to pay for your time and expertise. Please call me as soon as you can.\r\n\r\nMy Whatsapp: +353877761357\r\nMy phone: +17852122012\r\nMy email: anguslevie@gmail.com\r\nThanks,\r\nAngus', '2024-12-31 06:53:37', '2024-12-31 06:53:37'),
(20, 'Martha', 'Sears', 'charlesrosariosa@gmail.com', '6605140999', 'We will create a custom website design tailored to your specific business needs,\r\nwhich are of the highest quality at affordable prices.\r\n\r\nFREE BASIC MOCK-UP DESIGN BEFORE WORK \r\n\r\nJust message me at charlesrosariosa@gmail.com\r\n\r\nServices Offered by us :-\r\n\r\n1. Website Design\r\n2. Graphics Design\r\n3. Seo Services\r\n4. eCommerce Development\r\n5. Mobile App development\r\n6. Explainer Video\r\n7. Article Writing\r\n8. Website Fixing\r\n9. Website Traffic\r\n\r\n\r\nJust message me at charlesrosariosa@gmail.com\r\n\r\nThanks\r\nKind Regards', '2024-12-31 17:41:55', '2024-12-31 17:41:55'),
(21, 'AmandaFRIGOCIB1GB', 'AmandaFRIGOCIB2GB', 'amandaEffentb@gmail.com', '87768518458', 'Let’s see how far we can take this tonight  -  https://rb.gy/es66fc?bivaCact', '2025-01-01 16:14:10', '2025-01-01 16:14:10'),
(22, 'Amelia', 'Brown', 'ameliabrown5822@gmail.com', '3588889444', 'Hi there,\r\n\r\nWe run a Youtube growth service, where we can increase your subscriber count safely and practically. \r\n\r\n- Guaranteed: We guarantee to gain you 700-1500 new subscribers each month.\r\n- Real, human subscribers who subscribe because they are interested in your channel/videos.\r\n- Safe: All actions are done, without using any automated tasks / bots.\r\n\r\nOur price is just $60 (USD) per month and we can start immediately.\r\n\r\nIf you are interested then we can discuss further.\r\n\r\nKind Regards,\r\nAmelia', '2025-01-03 20:34:54', '2025-01-03 20:34:54'),
(23, 'Dessen_Peters', 'Dessen_Peters', 'freeseoaudit2024@twigly.site', '81141461429', 'Free Professional SEO Audit  —  Identify and Fix Your Website’s Technical Problems \r\n \r\nHi there! \r\n \r\nIf your website isn’t achieving the results you expect, \r\nwe’re here to help. Until January 07, 2025, \r\nwe’re offering a FREE Professional SEO Audit to uncover \r\nthe hidden obstacles preventing your website from reaching \r\nits full potential. \r\n \r\nCommon Technical Issues We Address \r\n \r\nYou’ve already invested significant effort—whether managing SEO \r\nyourself, hiring experts,or combining approaches. \r\nAs a professional in your field, you know the value of precision. \r\nYet even the most diligent efforts can sometimes overlook \r\ncritical details. \r\n \r\nSo, why isn’t your website growing? \r\n \r\nIn our recent SEO audits, we were frequently encounter even seemingly \r\nsimple issues that might significantly impact website performance, like: \r\n \r\n- Disallow /* in robots.txt – Your entire site may be blocked from search engine indexing. (This directive is often mistakenly left behind by webmasters) \r\n- Internal link mask errors – Key sections of your site may be inaccessible, while pages that should be hidden remain exposed. (SEO specialists occasionally misconfigure robots.txt) \r\n- Excessive redirects – Multiple unnecessary redirects slow down your site and impair indexation. \r\n- Missing meta descriptions – Pages lack the descriptions that improve click-through rates (CTR) in search results. (This task is often overlooked or pushed aside post-launch) \r\n- Multiple H1 tags per page – This confuses search engines, making it harder to analyze your content’s structure. \r\n- Outdated or missing sitemaps – An incomplete or old sitemap hinders search engines from crawling and indexing your pages. \r\n- Lack of internal linking – Pages may not be indexed properly, which is often flagged by “Crawled but not indexed” errors in Google Search Console. \r\n- And much more. \r\n \r\nEven minor oversights like these can \r\nsignificantly hinder your site’s growth—or stop it entirely. \r\n \r\nWhat Our Audit Includes \r\n \r\nWe’ll perform a detailed technical analysis, \r\ncovering over 100 essential parameters to give you \r\na complete overview of your website’s health. \r\n \r\nOur experts will identify critical problems and \r\nprovide a clear, actionable plan to address them effectively. \r\n \r\nAvailable for free until January 07, 2025. \r\n \r\nTake advantage of this opportunity to identify and resolve \r\nthe issues preventing your website from achieving its goals. \r\n \r\nClaim Your Free SEO Audit Now: https://tiny.pl/c96r-pys \r\n \r\nP.S. There’s no better time to optimize your website and \r\nunlock its full potential. \r\nDon’t wait—success is just a few clicks away! \r\n \r\nor mailto:hot-promo-december@twigly.site \r\n \r\nBest regards, \r\nDessen Peters \r\nBusiness Development Executive', '2025-01-03 22:51:46', '2025-01-03 22:51:46'),
(24, 'Joanna', 'Riggs', 'joannariggs278@gmail.com', '636119003', 'Hi,\r\n\r\nI just visited buyngrab.com and wondered if you\'d ever thought about having an engaging video to explain what you do?\r\n\r\nOur videos cost just $195 for a 30 second video ($239 for 60 seconds) and include a full script, voice-over and video.\r\n\r\nI can show you some previous videos we\'ve done if you want me to send some over. Let me know if you\'re interested in seeing samples of our previous work. If you are not interested, just use the link at the bottom.\r\n\r\nRegards,\r\nJoanna\r\n\r\nUnsubscribe: https://removeme.live/unsubscribe.php?d=buyngrab.com', '2025-01-06 04:25:56', '2025-01-06 04:25:56'),
(25, 'Shirleen', 'Smiley', 'smiley.shirleen@gmail.com', '3176149486', 'Hi,\r\n\r\nI\'m reaching out because we\'ve just launched a comprehensive Keto Cooking PLR package that includes 100 professional videos and 50 ready-made recipes with unrestricted rights.\r\n\r\nKey features:\r\n\r\nExpert-curated recipes with step-by-step video tutorials, \r\nComplete sales funnel with proven conversion rates, \r\nUnrestricted PLR license - sell and modify as you wish, \r\nFull ownership rights - add your branding and keep 100% profits.\r\n\r\nRegular development costs exceed $4,000, but we\'re offering everything for just $47 with a 30-day money-back guarantee.\r\n\r\nLearn more at: https://furtherinfo.info/keto\r\n\r\nShirleen', '2025-01-07 20:32:53', '2025-01-07 20:32:53'),
(26, 'Waylon', 'Donnithorne', 'no-reply@gmail.com', '497062166', 'Get TrustpilotReviews for your business reputation.\r\nIt also helps to get targeted visitors and leads\r\n\r\nJust email us at websboostonline@gmail.com\r\n\r\nIt’s very important for your business.\r\nBecause customers first time see your reviews and make a decision\r\nabout your business is good or bad. So, Reviews Go a Vital role for business \r\n& it can often be the crucial tiebreaker between equidistant businesses.\r\n\r\n\r\n✔ Express Delivery\r\n✔ High Quality\r\n✔ No need any admin access or password\r\n✔ 24/7 Customer Support\r\n✔ Unlimited split available\r\n\r\nWe also provide website visitors, seo service,\r\nspeed optimization, website design etc.\r\n\r\nThanks', '2025-01-10 15:48:09', '2025-01-10 15:48:09'),
(27, 'Ismael', 'Ismael', 'info@beale.medicopostura.com', '3160747509', 'Morning \r\n\r\nLooking to improve your posture and live a healthier life? Our Medico Postura™ Body Posture Corrector is here to help!\r\n\r\nExperience instant posture improvement with Medico Postura™. This easy-to-use device can be worn anywhere, anytime – at home, work, or even while you sleep.\r\n\r\nMade from lightweight, breathable fabric, it ensures comfort all day long.\r\n\r\nGrab it today at a fantastic 60% OFF: https://medicopostura.com\r\n\r\nPlus, enjoy FREE shipping for today only!\r\n\r\nDon\'t miss out on this amazing deal. Get yours now and start transforming your posture!\r\n\r\nThank You, \r\n\r\nIsmael', '2025-01-19 11:18:23', '2025-01-19 11:18:23'),
(28, 'RaymondreuSyMW', 'RaymondreuSyMW', 'raymondscact@gmail.com', '89975839164', 'Howdy! buyngrab.com \r\n \r\nDid you know that it is possible to send message comСЂletely legal? \r\nWhen such requests are sent, no personal data is used and messages are securely routed to forms designed to receive them and any subsequent appeals. As Communication Forms are important, messages sent through them have less chance of being seen as spam. \r\nWe give you a chance to experience our service for free. \r\nWe shall forward up to 50,000 messages to you. \r\n \r\nThe cost of sending one million messages is $59. \r\n \r\nThis offer is automatically generated. \r\n \r\nContact us. \r\nTelegram - https://t.me/FeedbackFormEU \r\nSkype  live:contactform_18 \r\nWhatsApp - +375259112693 \r\nWhatsApp  https://wa.me/+375259112693 \r\nWe only use chat for communication.', '2025-01-20 23:43:35', '2025-01-20 23:43:35'),
(29, 'VlasofStarsreOaGI', 'WlassofaOnesOaGI', 'nasa@meteo.gold', '85239454414', 'Hello, I would like to place an advertisement on your website. If you are interested, please reply to me.please add my telegram: https://t.me/friends_us', '2025-01-23 17:57:25', '2025-01-23 17:57:25'),
(30, 'Felicity', 'Sauncho', 'felicitysauncho02@gmail.com', '267125571', 'Hi there,\r\n\r\nWe run a Youtube growth service, where we can increase your subscriber count safely and practically. \r\n\r\n- Guaranteed: We guarantee to gain you 700-1500 new subscribers each month.\r\n- Real, human subscribers who subscribe because they are interested in your channel/videos.\r\n- Safe: All actions are done, without using any automated tasks / bots.\r\n- Channel Creation: If you haven\'t started your YouTube journey yet, we can create a professional channel for you as part of your initial order.\r\n\r\nOur price is just $60 (USD) per month and we can start immediately.\r\n\r\nIf you are interested then we can discuss further.\r\n\r\nKind Regards,\r\nFelicity', '2025-01-24 14:56:35', '2025-01-24 14:56:35'),
(31, 'GemaypeTT', 'GemaypeTT', 'brosjonson@mail.ru', '86781763226', 'Financial Literacy Blog - https://d.webtune.space/ \r\n \r\nGemaype', '2025-01-31 22:24:09', '2025-01-31 22:24:09'),
(32, 'Search Engine', 'Index', 'submissions@searchindex.site', '648891081', 'Hello,\r\n\r\nfor your website do be displayed in searches your domain needs to be indexed in the Google Search Index.\r\n\r\nTo add your domain to Google Search Index now, please visit \r\n\r\nhttps://SearchRegister.info/', '2025-02-03 21:58:10', '2025-02-03 21:58:10'),
(33, 'MichealBumBL', 'MichealBumBL', 'raymondscact@gmail.com', '87432551514', 'Salutations! buyngrab.com \r\n \r\nDid you know that it is possible to send message wholly legal? \r\nWhen such requests are sent, no personal data is used, and messages are sent to forms specifically designed to receive messages and appeals securely. Communication Forms ensure that messages are not treated as spam, as these messages are regarded as essential. \r\nYou can use our service with no cost to you. \r\nWe are able to send up to 50,000 messages for you. \r\n \r\nThe cost of sending one million messages is $59. \r\n \r\nThis letter is automatically generated. \r\n \r\nContact us. \r\nTelegram - https://t.me/FeedbackFormEU \r\nSkype  live:contactform_18 \r\nWhatsApp - +375259112693 \r\nWhatsApp  https://wa.me/+375259112693 \r\nWe only use chat for communication.', '2025-02-06 11:07:06', '2025-02-06 11:07:06'),
(34, 'Phillis', 'Phillis', 'info@cayton.bangeshop.com', '498280544', 'Hello, \r\n\r\nI hope you\'re doing well. I wanted to let you know about our new BANGE backpacks and sling bags that just released.\r\n\r\nBange is perfect for students, professionals and travelers. The backpacks and sling bags feature a built-in USB charging port, making it easy to charge your devices on the go.  Also they are waterproof and anti-theft design, making it ideal for carrying your valuables.\r\n\r\nBoth bags are made of durable and high-quality materials, and are perfect for everyday use or travel.\r\n\r\nOrder yours now at 50% OFF with FREE Shipping: http://bangeshop.com\r\n\r\nBest,\r\n\r\nPhillis', '2025-02-06 19:43:04', '2025-02-06 19:43:04'),
(35, 'Mike Jacques Leroy\r\nCV', 'Mike Jacques Leroy\r\nCV', 'info@digitalxflow.com', '85991517727', 'Hi there, \r\n \r\nLooking to improve your website\'s local rankings? We offer Country Targeted Backlinks to help you dominate your niche. With backlinks from high-quality, local domains, your website will see increased relevance, traffic, and authority in your chosen region. \r\n \r\nCheck out our service here: \r\nhttps://www.digitalxflow.com/country-backlinks/ \r\nOr chat with us on WhatsApp: https://www.digitalxflow.com/whatsapp-us/ \r\n \r\n \r\nBest regards, \r\nMike Jacques Leroy\r\n \r\nDgital X Flow Team', '2025-02-08 19:56:45', '2025-02-08 19:56:45'),
(36, 'Katelyn', 'Raiden', 'katelynraiden@gmail.com', '6814157713', 'Hi there,\r\n\r\nWe run a Youtube growth service, where we can increase your subscriber count safely and practically. \r\n\r\n- Guaranteed: We guarantee to gain you 700-1500 new subscribers each month.\r\n- Real, human subscribers who subscribe because they are interested in your channel/videos.\r\n- Safe: All actions are done, without using any automated tasks / bots.\r\n- Channel Creation: If you haven\'t started your YouTube journey yet, we can create a professional channel for you as part of your initial order.\r\n\r\nOur price is just $60 (USD) per month and we can start immediately.\r\n\r\nIf you are interested then we can discuss further.\r\n\r\nKind Regards,\r\nKatelyn', '2025-02-09 13:51:32', '2025-02-09 13:51:32'),
(37, 'Nicholas Doby', 'Nicholas Doby', 'dobyfinancial@sendnow.win', '83236186622', 'Greetings, Mr./Ms. \r\n \r\nI’m Nicholas Doby from an investment consultancy. We connect clients globally with low or no-interest loans to help achieve your goals. Whether for personal or business/project funding, we collaborate with reputable investors to turn your proposals into reality. Share your business plan and executive summary with us at: contact@dobyfinancial.com to explore funding options. \r\n \r\nSincerely, \r\nNicholas Doby \r\nSenior Financial Consultant \r\nhttps://dobyfinancial.com', '2025-02-09 21:21:50', '2025-02-09 21:21:50'),
(38, 'Yasuhiro Yamada', 'Yasuhiro Yamada', 'rohtopharmaceutical@via.tokyo.jp', '89599622924', 'Greetings, Mr./Ms. \r\n \r\nWith all due respect. We are looking for a Spokesperson/Financial Coordinator for ROHTO Pharmaceutical Co., Ltd. based in the USA, Canada, or Europe. This part-time role offers a minimum $5k salary and requires only a few minutes of your time daily. It will not create any conflicts if you work with other companies. If interested, please contact apply@rohtopharmaceutical.com \r\n \r\nBest regards, \r\nYasuhiro Yamada \r\nSenior Executive Officer \r\nhttps://rohtopharmaceutical.com/', '2025-02-10 03:40:41', '2025-02-10 03:40:41'),
(39, 'GeorgeFekDU', 'GeorgeFekDU', 'ibucezevuda439@gmail.com', '84464281112', 'Zdravo, htio sam znati vašu cijenu.', '2025-02-10 12:34:17', '2025-02-10 12:34:17'),
(40, 'TedFekLW', 'TedFekLW', 'moqagides18@gmail.com', '89935364422', 'Sveiki, es gribēju zināt savu cenu.', '2025-02-10 20:26:15', '2025-02-10 20:26:15'),
(41, 'Waheed Algore', 'Waheed Algore', 'intl.law7@aol.com', '88792269378', 'Dear Sir/Madam, \r\n \r\nSecuring funding is a significant challenge for startups and established businesses. Our company specializes in customized financing solutions for both startups and existing enterprises. \r\n \r\nWe offer two flexible options: \r\n \r\n1. Debt financing with a competitive 3% annual interest rate and no early repayment penalties. \r\n2. Venture capital funding in exchange for a modest 10% equity stake, allowing you to access essential resources while retaining control. \r\n \r\nWe understand the unique challenges businesses face and are committed to providing tailored financing solutions. \r\n \r\nFor further details about our funding scheme, please contact me directly at Email waheed@cateusgroup.org \r\n \r\nBest regards, \r\nWaheed Algore \r\nLead Investment Team \r\nEmail waheed@cateusgroup.org', '2025-02-11 17:18:19', '2025-02-11 17:18:19'),
(42, 'TedFekLW', 'TedFekLW', 'moqagides18@gmail.com', '82121216114', 'Hi, მინდოდა ვიცოდე თქვენი ფასი.', '2025-02-12 08:05:44', '2025-02-12 08:05:44'),
(43, 'Kellee', 'Kellee', 'info@chilton.pawtrim.shop', '549225073', 'Morning \r\n \r\nIs your dog\'s nails getting too long? If you\'re tired of going to the vet or groomer to get them trimmed, why not try PawSafer™? \r\nWith PawSafer™, you can trim your dog\'s nails from the comfort of your own home, and it only takes a few minutes!\r\n\r\nPawSafer™ is the safest and most convenient way to trim your dog\'s nails, and it\'s very affordable. \r\n\r\nGet it while it\'s still 50% OFF + FREE Shipping\r\n\r\nBuy here: https://pawtrim.shop\r\n \r\nMany Thanks, \r\n \r\nKellee', '2025-02-13 02:59:55', '2025-02-13 02:59:55');

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `districts`
--

CREATE TABLE `districts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `district_name` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL,
  `state_id` bigint(20) UNSIGNED NOT NULL,
  `city_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `districts`
--

INSERT INTO `districts` (`id`, `district_name`, `status`, `state_id`, `city_id`, `created_at`, `updated_at`) VALUES
(3, 'Olmazor', 'Active', 13, 233, '2024-12-21 16:44:10', '2025-01-10 17:29:06'),
(4, 'Bektemir', 'Active', 13, 233, '2024-12-21 16:44:37', '2025-01-10 17:30:13'),
(5, 'Mirobod', 'Active', 13, 233, '2024-12-21 16:45:22', '2025-01-10 17:30:22'),
(6, 'Mirzo-Ulugbek', 'Active', 13, 233, '2024-12-21 16:45:48', '2025-01-10 17:30:33'),
(7, 'Sirgali', 'Active', 13, 233, '2024-12-21 16:46:16', '2025-01-10 17:30:41'),
(8, 'Uchtepa', 'Active', 13, 233, '2024-12-21 16:46:41', '2025-01-10 17:31:37'),
(9, 'Chilonzor', 'Active', 13, 233, '2024-12-21 16:47:11', '2025-01-10 17:31:46'),
(10, 'Shayhontohur', 'Active', 13, 233, '2024-12-21 16:47:39', '2025-01-10 17:31:55'),
(11, 'Yunusobod', 'Active', 13, 233, '2024-12-21 16:48:07', '2025-01-10 17:32:04'),
(12, 'Yakkasaroy', 'Active', 13, 233, '2024-12-21 16:48:30', '2025-01-10 17:32:13'),
(13, 'Yashnobod', 'Active', 13, 233, '2024-12-21 16:48:54', '2025-01-10 17:32:31');

-- --------------------------------------------------------

--
-- Table structure for table `email_subscriptions`
--

CREATE TABLE `email_subscriptions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `email` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `email_subscriptions`
--

INSERT INTO `email_subscriptions` (`id`, `email`, `created_at`, `updated_at`) VALUES
(6, 'berimjerszue@do-not-respond.me', '2024-12-18 05:22:46', '2024-12-18 05:22:46'),
(7, 'kamolovamuslima874@gmail.com', '2024-12-20 17:16:02', '2024-12-20 17:16:02'),
(8, 'brsarjmjrzue@dont-reply.me', '2024-12-23 02:10:46', '2024-12-23 02:10:46'),
(9, 'bsjbmzaizzuz@do-not-respond.me', '2024-12-28 07:28:14', '2024-12-28 07:28:14'),
(10, 'bmbereezlzuz@do-not-respond.me', '2025-01-02 14:12:46', '2025-01-02 14:12:46'),
(11, 'rzijmelsazuz@dont-reply.me', '2025-01-08 14:58:03', '2025-01-08 14:58:03'),
(12, 'multi.tasker.098@gmail.com', '2025-01-10 07:52:03', '2025-01-10 07:52:03'),
(13, 'rblmrbabezuz@dont-reply.me', '2025-01-14 19:10:53', '2025-01-14 19:10:53'),
(14, 'rlrirrlrizub@dont-reply.me', '2025-01-20 08:30:17', '2025-01-20 08:30:17'),
(15, 'ajsrmaajbzub@dont-reply.me', '2025-01-23 02:43:05', '2025-01-23 02:43:05'),
(16, 'asijrsrsrzub@dont-reply.me', '2025-01-29 21:20:33', '2025-01-29 21:20:33'),
(17, 'iezsrlsllzue@dont-reply.me', '2025-02-02 23:43:11', '2025-02-02 23:43:11'),
(18, 'irrammrrazue@dont-reply.me', '2025-02-05 04:06:29', '2025-02-05 04:06:29'),
(19, 'rlebzslbue@dont-reply.me', '2025-02-10 03:36:48', '2025-02-10 03:36:48'),
(20, 'hnoizufh@do-not-respond.me', '2025-02-12 20:52:27', '2025-02-12 20:52:27'),
(21, 'lxirgdca@do-not-respond.me', '2025-02-12 20:52:27', '2025-02-12 20:52:27');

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
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2024_07_10_200826_create_customers_table', 1),
(6, '2024_07_12_111415_add_profile_image_to_users_table', 1),
(7, '2024_10_12_200855_create_states_table', 1),
(8, '2024_10_12_200913_create_cities_table', 1),
(9, '2024_12_17_190205_create_districts_table', 1),
(10, '2024_12_17_210245_create_product_categories_table', 2),
(11, '2024_12_17_210556_create_sub_product_categories_table', 3),
(12, '2024_12_17_210751_create_products_table', 4),
(13, '2024_12_17_211357_create_confirm_delete_lists_table', 5),
(14, '2024_12_17_211614_create_contact_messages_table', 6),
(15, '2024_12_17_212304_create_email_subscriptions_table', 7),
(16, '2024_12_17_212812_create_permission_table', 8);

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

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 1),
(1, 'App\\Models\\User', 50),
(2, 'App\\Models\\User', 46),
(2, 'App\\Models\\User', 60);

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
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `group_name` varchar(200) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `group_name`, `created_at`, `updated_at`) VALUES
(1, 'product-management.menu', 'web', 'Products Management', '2024-12-05 15:13:57', '2024-12-06 08:21:00'),
(2, 'product-category.menu', 'web', 'Products Management', '2024-12-05 15:14:11', '2024-12-06 08:21:33'),
(3, 'product-category.create', 'web', 'Products Management', '2024-12-05 15:14:28', '2024-12-06 08:22:29'),
(4, 'product-category.edit', 'web', 'Products Management', '2024-12-05 15:14:42', '2024-12-06 08:23:15'),
(5, 'product-category.delete', 'web', 'Products Management', '2024-12-06 08:23:45', '2024-12-06 08:23:45'),
(6, 'product-sub-category.menu', 'web', 'Products Management', '2024-12-06 14:09:28', '2024-12-06 14:09:28'),
(7, 'product-sub-category.create', 'web', 'Products Management', '2024-12-06 14:09:55', '2024-12-06 14:09:55'),
(8, 'product-sub-category.edit', 'web', 'Products Management', '2024-12-06 14:10:14', '2024-12-06 14:10:14'),
(9, 'product-sub-category.delete', 'web', 'Products Management', '2024-12-06 14:11:15', '2024-12-06 14:11:15'),
(10, 'Uzbekistan-State-City.menu', 'web', 'Uzbekistan', '2024-12-06 14:12:27', '2024-12-06 14:12:27'),
(11, 'Uzbekistan-State.menu', 'web', 'Uzbekistan', '2024-12-06 14:13:14', '2024-12-06 14:13:14'),
(12, 'Uzbekistan-State.create', 'web', 'Uzbekistan', '2024-12-06 14:15:15', '2024-12-06 14:15:15'),
(13, 'Uzbekistan-State.edit', 'web', 'Uzbekistan', '2024-12-06 14:16:48', '2024-12-06 14:16:48'),
(14, 'Uzbekistan-State.delete', 'web', 'Uzbekistan', '2024-12-06 14:18:03', '2024-12-06 14:18:03'),
(15, 'Uzbekistan-City.menu', 'web', 'Uzbekistan', '2024-12-06 14:18:42', '2024-12-06 14:18:42'),
(16, 'Uzbekistan-City.create', 'web', 'Uzbekistan', '2024-12-06 14:19:29', '2024-12-06 14:19:29'),
(17, 'Uzbekistan-City.edit', 'web', 'Uzbekistan', '2024-12-06 14:20:04', '2024-12-06 14:20:04'),
(18, 'Uzbekistan-City.delete', 'web', 'Uzbekistan', '2024-12-06 14:20:48', '2024-12-06 14:20:48'),
(19, 'post-management.menu', 'web', 'Post Management', '2024-12-06 14:25:36', '2024-12-06 14:25:36'),
(20, 'post-management.edit', 'web', 'Post Management', '2024-12-06 14:25:55', '2024-12-06 14:25:55'),
(21, 'post-management.delete', 'web', 'Post Management', '2024-12-06 14:26:11', '2024-12-06 14:26:11'),
(22, 'contact.menu', 'web', 'Contact us Management', '2024-12-06 14:28:16', '2024-12-06 14:28:16'),
(23, 'contact.delete', 'web', 'Contact us Management', '2024-12-06 14:28:46', '2024-12-06 14:28:46'),
(24, 'contact.pdf', 'web', 'Contact us Management', '2024-12-06 14:29:00', '2024-12-06 14:29:00'),
(25, 'contact.csv', 'web', 'Contact us Management', '2024-12-06 14:29:23', '2024-12-06 14:29:23'),
(26, 'All-Permission.menu', 'web', 'Roles And Permission', '2024-12-06 14:34:54', '2024-12-06 14:34:54'),
(27, 'Permission.list', 'web', 'Roles And Permission', '2024-12-06 14:35:18', '2024-12-06 14:35:18'),
(28, 'Permission.create', 'web', 'Roles And Permission', '2024-12-06 14:38:34', '2024-12-06 14:38:34'),
(29, 'Permission.edit', 'web', 'Roles And Permission', '2024-12-06 14:39:11', '2024-12-06 14:39:11'),
(30, 'Permission.delete', 'web', 'Roles And Permission', '2024-12-06 14:39:57', '2024-12-06 14:39:57'),
(31, 'All-Role.menu', 'web', 'Roles And Permission', '2024-12-06 14:41:01', '2024-12-06 14:41:01'),
(32, 'Role.create', 'web', 'Roles And Permission', '2024-12-06 14:42:38', '2024-12-06 14:42:38'),
(33, 'Role.edit', 'web', 'Roles And Permission', '2024-12-06 14:43:07', '2024-12-06 14:43:07'),
(34, 'Role.delete', 'web', 'Roles And Permission', '2024-12-06 14:43:26', '2024-12-06 14:43:26'),
(35, 'Add-Role-in-permission.menu', 'web', 'Roles And Permission', '2024-12-06 14:44:53', '2024-12-06 14:44:53'),
(36, 'add-role-permission.create', 'web', 'Roles And Permission', '2024-12-06 15:03:06', '2024-12-06 15:03:06'),
(37, 'add-role-permission.edit', 'web', 'Roles And Permission', '2024-12-06 15:04:12', '2024-12-06 15:04:12'),
(38, 'add-role-permission.delete', 'web', 'Roles And Permission', '2024-12-06 15:04:26', '2024-12-06 15:04:26'),
(39, 'All-Admin.menu', 'web', 'Setting Admin User Management', '2024-12-06 15:09:03', '2024-12-06 15:09:03'),
(40, 'All-Admin.create', 'web', 'Setting Admin User Management', '2024-12-06 15:09:23', '2024-12-06 15:09:23'),
(41, 'All-Admin.edit', 'web', 'Setting Admin User Management', '2024-12-06 15:09:52', '2024-12-06 15:09:52'),
(42, 'All-Admin.delete', 'web', 'Setting Admin User Management', '2024-12-06 15:10:30', '2024-12-06 15:10:30'),
(43, 'Add-Admin.menu', 'web', 'Setting Admin User Management', '2024-12-06 15:12:11', '2024-12-06 15:12:11'),
(44, 'permission.menu', 'web', 'Roles And Permission', '2024-12-06 16:12:45', '2024-12-06 16:12:45'),
(45, 'All-Role-in-permission.menu', 'web', 'Roles And Permission', '2024-12-06 16:18:21', '2024-12-06 16:18:21'),
(46, 'Admin-management.menu', 'web', 'Setting Admin User Management', '2024-12-06 16:48:56', '2024-12-06 16:48:56');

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

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `product_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `product_images` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `seller_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `contact_information` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `location` varchar(70) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `age` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `delivery_options` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `provide` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `baby_care_products` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `portfolio` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `social_media` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `service_availability` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `target_audience` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `networking_goals` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `goals` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `car_brand` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `car_model` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pricing_model` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `safety` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reference` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `education` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `experience` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `materials_equipment` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `projects` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `class_type` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `certificates` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `techniques` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rate` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `negotiable` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `musical_style_Genre` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `availability` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `customer_service` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `insurance` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `age_requirement` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tours_availability` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `security_system` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `animal_service_types` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parking_sensor` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `electric_windows` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `customs_cleared` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `other_features` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type_of_housing` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `number_of_rooms` int(11) DEFAULT NULL,
  `living_area` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `kitchen_area` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `total_area` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `floor` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `number_storeys_house` int(11) DEFAULT NULL,
  `type_structuret` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type_layout` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `year_construction` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type_bathroom` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `internet` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fridge` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tv` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `air_conditioning` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cable_tv` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `washing_machine` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `kitchen` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `balcony` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hospital` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `playground` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `kindergarten` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date` date DEFAULT NULL,
  `bus_stop` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `green_zone` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `restaurants_cafe` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parking` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `school` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `supermarket_shops` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `entertainment_venues` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `authors_project` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `euro_style_renovation` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `average` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `requires_renovation` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rough_finishing` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `vehicles_service_type` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `translation_pairs` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pre_finishing` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `commission` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `service` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qualifications` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reviews` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `skill` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `components` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `components_subtypes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `reason_for_sale` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price_terms` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `start_time` date DEFAULT NULL,
  `end_time` date DEFAULT NULL,
  `terms` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `art_style` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `responsibilities` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `experience_level` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `additional_requirements` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `project_duration` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tools` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deliverables` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `performance_measurement` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `working_hours` int(11) DEFAULT NULL,
  `structure` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `training` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `schedule` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `classes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `age_groups` int(11) DEFAULT NULL,
  `service_type` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `animal_types` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mileage` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Pick_up` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `transmission` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `colour` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `professional_equipment` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `social_media_accounts` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notable_cases_or_wins` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `free_consultation` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `events` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `food_name` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `food_category` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `biker_info` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `safe_equipment` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `safety_measures` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `necessary_accessories` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pickup_process` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `electric_mirrors` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `instruction` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `professional_service` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qualifictions` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `customized_travel` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cosmetics_types` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `animal_products` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Mobile_operating_systems` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `property_type` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `experience_desc` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `certifications` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `product_condition` enum('new','used') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `state_id` bigint(20) UNSIGNED NOT NULL,
  `city_id` bigint(20) UNSIGNED NOT NULL,
  `district_id` bigint(20) UNSIGNED DEFAULT NULL,
  `sub_category_id` bigint(20) UNSIGNED NOT NULL,
  `product_categories_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `product_name`, `product_description`, `price`, `product_images`, `seller_name`, `status`, `contact_information`, `location`, `age`, `delivery_options`, `provide`, `baby_care_products`, `portfolio`, `social_media`, `service_availability`, `target_audience`, `networking_goals`, `goals`, `car_brand`, `car_model`, `pricing_model`, `safety`, `reference`, `education`, `experience`, `materials_equipment`, `projects`, `class_type`, `certificates`, `techniques`, `rate`, `negotiable`, `musical_style_Genre`, `availability`, `customer_service`, `insurance`, `age_requirement`, `tours_availability`, `security_system`, `animal_service_types`, `parking_sensor`, `electric_windows`, `customs_cleared`, `other_features`, `type_of_housing`, `number_of_rooms`, `living_area`, `kitchen_area`, `total_area`, `floor`, `number_storeys_house`, `type_structuret`, `type_layout`, `year_construction`, `type_bathroom`, `internet`, `phone`, `fridge`, `tv`, `air_conditioning`, `cable_tv`, `washing_machine`, `kitchen`, `balcony`, `hospital`, `playground`, `kindergarten`, `date`, `bus_stop`, `green_zone`, `restaurants_cafe`, `parking`, `school`, `supermarket_shops`, `entertainment_venues`, `authors_project`, `euro_style_renovation`, `average`, `requires_renovation`, `rough_finishing`, `vehicles_service_type`, `translation_pairs`, `pre_finishing`, `commission`, `service`, `qualifications`, `reviews`, `skill`, `components`, `components_subtypes`, `quantity`, `reason_for_sale`, `price_terms`, `start_time`, `end_time`, `terms`, `art_style`, `responsibilities`, `experience_level`, `additional_requirements`, `project_duration`, `tools`, `deliverables`, `performance_measurement`, `working_hours`, `structure`, `training`, `schedule`, `classes`, `age_groups`, `service_type`, `animal_types`, `mileage`, `Pick_up`, `transmission`, `colour`, `professional_equipment`, `social_media_accounts`, `notable_cases_or_wins`, `free_consultation`, `events`, `food_name`, `food_category`, `biker_info`, `safe_equipment`, `safety_measures`, `necessary_accessories`, `pickup_process`, `electric_mirrors`, `instruction`, `professional_service`, `qualifictions`, `customized_travel`, `cosmetics_types`, `animal_products`, `Mobile_operating_systems`, `property_type`, `experience_desc`, `certifications`, `product_condition`, `state_id`, `city_id`, `district_id`, `sub_category_id`, `product_categories_id`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 'Description', 'Description', 'free ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/f71de4518cb571c4991a191357fac95f1739457223.jpg\"]', 'Description', 'pending', '030039938833', 'Description', NULL, 'Description', 'Private Individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Description', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Pet Cleaning Supplies', NULL, NULL, NULL, 'Description', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Birds', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'used', 9, 138, NULL, 328, 22, 1, '2025-02-13 09:33:45', '2025-02-13 09:33:45'),
(2, 'Ad Title', 'Ad Title', 'free ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/b46227c5781913f54b8d8d7ea1e680861739464389.jpg\"]', 'Ad Title', 'pending', '0300393933', 'Ad Title', NULL, 'Ad Title', 'Private Individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, 'Aggression Management', NULL, NULL, NULL, NULL, 'Birds', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'new', 10, 155, NULL, 330, 22, 1, '2025-02-13 11:33:10', '2025-02-13 11:33:10'),
(3, 'Ad Title', 'Ad Title', 'free ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/77040d14f154327437aabf921dd0b2f81739465537.jpg\"]', 'Ad Title', 'pending', '00303333', 'Ad Title', NULL, 'Ad Title', 'Business', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Cattle', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'new', 10, 154, NULL, 335, 22, 1, '2025-02-13 11:52:18', '2025-02-13 11:52:18'),
(4, 'Ad Title', 'Ad Title', 'free ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/a5735d6713afc2ff0d3e79b07e33380e1739469220.jpg\"]', 'Ad Title', 'pending', '03003993833', 'Ad Title', NULL, 'Ad Title', 'Business', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3, NULL, 'Lovebirds', NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'used', 11, 169, NULL, 318, 22, 1, '2025-02-13 12:53:42', '2025-02-13 12:53:42'),
(5, 'Ad Title', 'Ad Title', 'free ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/11a7a4365da81275b63fb9b0c56eaede1739472322.jpg\"]', 'Ad Title', 'pending', '030039933', 'Ad Title', NULL, 'Ad Title', 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, 'Dental care', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Turtles/Tortoises', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'used', 9, 136, NULL, 331, 22, 1, '2025-02-13 13:45:23', '2025-02-13 13:45:23'),
(6, 'Ad TitleAd TitleAd Title', 'Ad TitleAd TitleAd TitleAd TitleAd TitleAd TitleAd TitleAd TitleAd TitleAd TitleAd TitleAd TitleAd TitleAd TitleAd TitleAd TitleAd Title', 'free ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/1dd771fe6896b948b6af10ebc197a6dd1739475592.jpg\"]', 'dsds', 'pending', '34343', 'sdsd', NULL, 'sdsds', 'Ad TitleAd Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'dsds', NULL, NULL, NULL, 'dsdsds', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'dsd', NULL, 'sdsd', NULL, 'sdsds', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Birds', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'dsdsds', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'new', 3, 34, NULL, 320, 22, 1, '2025-02-13 14:39:54', '2025-02-13 14:39:54'),
(7, 'dfdf', 'dfdfdfdfd', 'exchange ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/d3e6fe6b1911eeafaf7cd0edc7f8f4421739475951.jpg\"]', 'zahra', 'pending', '454545', 'dsffd', NULL, 'fdfdf', 'sdsdsdsds', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'ww', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'wdwdwdwdw', NULL, NULL, NULL, NULL, NULL, 'Diagnostics', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Kittens', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'ddsdsd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'new', 4, 58, NULL, 331, 22, 1, '2025-02-13 14:45:53', '2025-02-13 14:45:53'),
(8, 'DescriptionDescriptionDescription', 'DescriptionDescriptionDescriptionDescription', 'free ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/5c4b30615c40a4ae80ac1512a7c09ab71739476393.jpg\"]', 'Reason for sale', 'pending', '434343', 'Reason for sale', NULL, 'Reason for sale', 'DescriptionDescriptionDescription', NULL, 'Reason for sale', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'DescriptionDescription', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'DescriptionDescription', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'DescriptionDescription', NULL, 'Temperament and Behavior', 'Temperament and Behavior', 'Temperament and Behavior', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'used', 8, 117, NULL, 322, 22, 1, '2025-02-13 14:53:14', '2025-02-13 14:53:14'),
(9, 'gfgfg', 'fgfgfg', 'free ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/6ba99dd232f63cae58d91ba0c88f201b1739476966.jfif\"]', 'dfdfdfdf', 'pending', '545454', 'gfgfg', NULL, 'fgfgfg', 'Private individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'fgfg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'fgfg', NULL, NULL, NULL, 'bvbvbv', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'bvb', NULL, 'vbvbvbvbv', 'bvb', 'vbvbv', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Turtles', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'new', 4, 53, NULL, 288, 22, 1, '2025-02-13 15:02:48', '2025-02-13 15:02:48'),
(10, 'Ad TitleAd TitleAd Title', 'Ad TitleAd TitleAd TitleAd TitleAd Title', 'free ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/9b4aa1fa2fda1df7fda2d5de9a7e35031739477569.jpg\"]', 'ddsd', 'pending', '454545', 'dfdf', NULL, 'dfd', 'Business', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'sdhsd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ad TitleAd TitleAd Title', NULL, NULL, NULL, 'dgdg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'fdd', NULL, 'dgdgd', 'gdg', 'dgdgdg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ferrets', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'used', 2, 22, NULL, 332, 22, 1, '2025-02-13 15:12:50', '2025-02-13 15:12:50'),
(11, 'fdfdf', 'dfdfdfdfd', 'free ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/e1a60aa208689d48b05583193ec5cbce1739477794.jfif\"]', 'dsdsds', 'pending', '4354545', 'dffd', NULL, 'fdfdfdfdf', 'Private individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'sdsds', NULL, NULL, NULL, NULL, NULL, NULL, 'Small', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'sdsd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'dssdsdsd', NULL, NULL, NULL, 'sdsdsd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Cats', NULL, NULL, NULL, 'dsdsd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'new', 3, 33, NULL, 333, 22, 1, '2025-02-13 15:16:36', '2025-02-13 15:16:36'),
(12, 'dsfdsfsfsfs', 'dsfdsfsfsfsdsfdsfsfsfsdsfdsfsfsfs', 'exchange ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/f8287b7a4dbc6dc8f8dddee1e3950d381739478021.jpg\"]', 'dsfdsfsfsfsdsfdsfsfsfsdsfdsfsfsfs', 'pending', '43343', 'dfgdd', NULL, 'gdgdg', 'Business', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '55', NULL, NULL, NULL, NULL, NULL, NULL, 'Medium', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'dsfdsfsfsfsdsfdsfsfsfs', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'dsfdsfsfsfs', NULL, NULL, NULL, 'dsfdsfsfsfs', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Silver Carp', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'used', 6, 90, NULL, 317, 22, 1, '2025-02-13 15:20:22', '2025-02-13 15:20:22'),
(13, 'dsdssd', 'dsdssddsdssddsdssd', 'free ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/73f3f8a9ce55f873b2358567b914598d1739478225.jfif\"]', 'sdsd', 'approve', '5454', 'fdfd', NULL, 'dfdf', 'Private individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Male', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '27', NULL, NULL, NULL, NULL, NULL, NULL, 'Small', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'dffd', NULL, NULL, NULL, 'dsdsds', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'dsdssddsdssd', NULL, 'dsdssddsdssd', NULL, 'dsdssddsdssd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Goats', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'used', 7, 103, NULL, 321, 22, 1, '2025-02-13 15:23:47', '2025-02-13 15:36:03'),
(14, 'Description', 'Description', 'free ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/5378a41c14fe24fef1d8c6ee911f20d91739549985.jfif\"]', 'Description', 'pending', '030039938833', 'Description', NULL, 'Description', NULL, NULL, 'Description', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Description', NULL, NULL, NULL, NULL, 'Description', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'In-person', NULL, 'Description', 'Description', NULL, NULL, NULL, NULL, 'hourly', '2025-02-25', '2025-02-28', 'Description', NULL, NULL, 'Description', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 21, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Description', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'used', 10, 155, NULL, 243, 18, 1, '2025-02-14 11:19:58', '2025-02-14 11:19:58'),
(15, 'Description', 'Description', 'free ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/106b453b6679c07f92978ea5647455c41739550263.jpg\"]', 'Description', 'pending', '030039398833', 'Description', NULL, 'Description', 'Description', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 21, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Knitting Needles/Crochet Hooks', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'used', 8, 116, NULL, 273, 18, 1, '2025-02-14 11:24:25', '2025-02-14 11:24:25'),
(16, 'Description', 'DescriptionDescription', 'free ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/f9cd97539f4ff026d66dc5b4ad8ca2e01739553488.jpg\"]', 'Description', 'pending', '222222', 'Description', NULL, 'Description', NULL, NULL, 'Description', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Description', NULL, 'Description', NULL, NULL, 'Not available', NULL, NULL, NULL, NULL, 'Description', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Online', NULL, NULL, 'Description', 'Description', NULL, NULL, NULL, 'hourly', '2025-02-25', '2025-02-27', 'Description', NULL, 'Intermediate', 'Description', NULL, 'Description', NULL, NULL, NULL, NULL, 'Description', 'Description', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'used', 10, 155, NULL, 273, 18, 1, '2025-02-14 12:18:09', '2025-02-14 12:18:09'),
(17, 'DescriptionDescription', 'DescriptionDescriptionDescription', 'free ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/63f5bb231468f2dce0f5b4a68c30be211739554962.jpg\"]', 'Zahra', 'pending', '34343', 'dfdsfdfdf', NULL, 'dfdfdf', NULL, NULL, 'dfdf', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'dfdf', NULL, 'fgfgf', NULL, NULL, 'Available', NULL, NULL, NULL, NULL, 'dfdfd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Online', NULL, NULL, 'fdf', 'fgfgfg', NULL, NULL, NULL, 'hourly', '2025-02-12', '2025-02-04', 'fdfdf', NULL, 'Intermediate', 'dfdfd', NULL, 'ddf', NULL, NULL, NULL, NULL, 'dfdfdf', 'dfdfdfd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'new', 3, 34, NULL, 283, 18, 1, '2025-02-14 12:42:43', '2025-02-14 12:42:43'),
(18, 'fdfdf', 'dfdfdfdf', 'exchange ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/bcc366df5d534412b3587b24110fbdb61739555340.jpg\"]', 'zahra', 'pending', '343434', 'dffdf', NULL, 'dfdfdf', 'Private individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '50', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'dfdfdfdfd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'dfdf', NULL, 'dfd', NULL, 'fdfdf', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Abyssinian', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'new', 1, 1, NULL, 316, 22, 1, '2025-02-14 12:49:01', '2025-02-14 12:49:01'),
(19, 'fdfdf', 'dfdfdfd', 'free ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/0e5d371026aab49adf03e1212ccdd7831739555552.jfif\"]', 'Health and Vaccination Status', 'pending', '54545', 'SGD', NULL, 'dsdsdsds', 'Private individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Health and Vaccination StatusHealth and Vaccination Status', NULL, NULL, '67', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'fgfgfg', NULL, NULL, NULL, 'Health and Vaccination StatusHealth and Vaccination Status', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Health and Vaccination StatusHealth and Vaccination Status', NULL, 'Health and Vaccination StatusHealth and Vaccination StatusHealth and Vaccination Status', NULL, 'Male', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'used', 1, 1, NULL, 323, 22, 1, '2025-02-14 12:52:33', '2025-02-14 12:52:33'),
(20, 'efefd', 'fdfdfdfdfdf', 'exchange ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/c761f24befa2fe7fe1b809c58569ce681739555736.jpg\",\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/296d8b300020fa69d6286628e31f89d31739555737.jpg\"]', 'Reason for saleReason for sale', 'pending', '5454', 'fdfd', NULL, 'fdfdf', 'Private individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '59', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Reason for saleReason for sale', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Health and Vaccination StatusHealth and Vaccination Status', NULL, 'Health and Vaccination StatusHealth and Vaccination StatusHealth and Vaccination Status', NULL, 'Fmale', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Siberian Husky', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'new', 1, 2, NULL, 319, 22, 1, '2025-02-14 12:55:38', '2025-02-14 12:55:38'),
(21, 'DescriptionDescriptionDescription', 'DescriptionDescriptionDescription', 'free ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/4775807fe5e368c3dec3ad6d585d41641739557787.jfif\"]', 'Zahra', 'pending', '43335', 'Reason for saleReason for saleReason for sale', NULL, 'Reason for saleReason for sale', 'Private individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '80', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Reason for saleReason for sale', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Health and Vaccination StatusHealth and Vaccination StatusHealth and Vaccination Status', NULL, 'Health and Vaccination StatusHealth and Vaccination StatusHealth and Vaccination Status', NULL, 'Female', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'German Shepherd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'used', 1, 1, NULL, 289, 22, 1, '2025-02-14 13:29:48', '2025-02-14 13:29:48'),
(22, 'dg', 'gdgdgdgdg', 'free ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/1a084bf3e98a261880b2937ab9de9b741739558284.jpg\"]', 'zahra', 'pending', '45454', 'fdfd', NULL, 'fdf', 'Private individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '50', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'fddfd', NULL, NULL, NULL, 'Reason for sale', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Health and Vaccination StatusHealth and Vaccination Status', NULL, 'Health and Vaccination StatusHealth and Vaccination StatusHealth and Vaccination Status', NULL, 'Female', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ferrets', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'new', 1, 1, NULL, 321, 22, 1, '2025-02-14 13:38:05', '2025-02-14 13:38:05'),
(23, 'Ad TitleAd TitleAd TitleAd Title', 'Ad TitleAd TitleAd TitleAd Title', 'exchange ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/c5cb2d6dffed90d03d538506fdabdbba1739558756.jpg\"]', 'Experience and Skills', 'pending', '4343', 'dfd', NULL, 'dfdfd', 'sdsds', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Experience and Skills', NULL, 'Experience and Skills', NULL, NULL, 'Available', NULL, NULL, NULL, 'Experience and Skills', NULL, NULL, 'sdsdsd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'sdsdsd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Experience and Skills', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'dsd', NULL, NULL, NULL, 'Lesson Duration and Frequency', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Beginner', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Experience and Skills', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'new', 1, 1, NULL, 287, 18, 1, '2025-02-14 13:45:57', '2025-02-14 13:45:57'),
(24, 'sdsdsdsds', 'DescriptionDescriptionDescription', 'exchange ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/2e6e9a0de7d99bac8f66591e50cddfe81739558994.jpg\"]', 'zahra', 'pending', '434343', 'dsdf', NULL, 'DescriptionDescription', '55', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'sdsds', NULL, 'DescriptionDescriptionDescriptionDescription', NULL, NULL, NULL, NULL, NULL, NULL, 'DescriptionDescriptionDescription', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'sdsds', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'DescriptionDescriptionDescriptionDescription', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'dsdsds', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'dsdsDescription', NULL, NULL, NULL, NULL, NULL, 'sddsd', NULL, 'new', 1, 2, NULL, 241, 18, 1, '2025-02-14 13:49:56', '2025-02-14 13:49:56'),
(25, 'Ad TitleAd TitleAd TitleAd Title', 'DescriptionDescriptionDescriptionDescriptionDescription', '$ 600', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/4c16405addbc566512b99601c399a7661739559501.jfif\"]', 'fdfdf', 'pending', '4554', 'dfgdg', NULL, 'dgdg', 'Course typeCourse type', NULL, 'Key topics coveredKey topics covered', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Key topics coveredKey topics coveredKey topics covered', NULL, NULL, NULL, NULL, 'Available', NULL, NULL, NULL, 'vv', NULL, NULL, 'Key topics coveredKey topics covered', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Key topics covered', NULL, NULL, NULL, NULL, 'Key topics coveredKey topics covered', NULL, NULL, NULL, 'Key topics coveredKey topics covered', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Online', NULL, NULL, NULL, 'Key topics covered', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Intermediate', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Key topics coveredKey topics covered', NULL, NULL, NULL, NULL, NULL, 'Key topics coveredKey topics covered', NULL, 'new', 7, 101, NULL, 270, 18, 1, '2025-02-14 13:58:22', '2025-02-14 13:58:22'),
(26, 'Ad TitleAd TitleAd Title', 'Ad TitleAd TitleAd Title', 'exchange ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/ef32ec7114577e3b96b5dd3a92a50a391739560109.jpg\"]', 'zahra', 'pending', '545454', 'Key topics covered', NULL, 'Key topics covered', 'Course typeCourse type', NULL, 'Key topics coveredKey topics covered', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Key topics coveredKey topics covered', NULL, NULL, NULL, NULL, 'Available', NULL, 'Key topics coveredKey topics covered', NULL, 'Key topics coveredKey topics covered', NULL, NULL, 'Key topics coveredKey topics covered', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Key topics coveredKey topics covered', NULL, NULL, NULL, 'Key topics coveredKey topics covered', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Key topics coveredKey topics covered', NULL, NULL, NULL, 'Key topics coveredKey topics covered', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Beginner', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Key topics coveredKey topics covered', NULL, NULL, NULL, NULL, NULL, 'Key topics coveredKey topics covered', NULL, 'used', 5, 72, NULL, 268, 18, 1, '2025-02-14 14:08:31', '2025-02-14 14:08:31'),
(27, 'dffsd', 'fsdgsgsdgsdf', 'exchange ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/5cae3a2ea73c330e14c698a5886d3ef11739560371.jfif\"]', 'zahra', 'pending', '45454', 'dfdfdfdf', NULL, 'dfdfdf', 'Course typeCourse type', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'fsf', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'fsfsfsfs', NULL, NULL, 'Grade levelGrade level', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'dsdfsfsfsf', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'sfs', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Lesson Duration and FrequencyLesson Duration and Frequency', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'sfsf', NULL, NULL, NULL, NULL, NULL, 'sfsfs', NULL, 'new', 2, 22, NULL, 242, 18, 1, '2025-02-14 14:12:53', '2025-02-14 14:12:53'),
(28, 'Description', 'Description', '$ 122', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/85c0e66d02f6b145bc17695fa11043d81739621416.jpg\"]', 'Description', 'pending', '0300399383', 'Description', NULL, 'Description', NULL, NULL, 'Description', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Description', NULL, 'DescriptionDescription', NULL, NULL, 'Not available', NULL, NULL, NULL, NULL, 'vDescription', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'In-person', NULL, NULL, 'Description', 'Description', NULL, NULL, NULL, 'fixed', '2025-02-24', '2025-02-28', 'Description', NULL, 'Intermediate', 'Description', NULL, 'Description', NULL, NULL, NULL, NULL, 'Description', 'Description', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'used', 8, 116, NULL, 269, 18, 1, '2025-02-15 07:10:24', '2025-02-15 07:10:24'),
(29, 'Description', 'Description', '$ 1222', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/a36336cab5643594a4f5820bde0d1ec71739622207.jpg\",\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/efd4522d800d3bc9e8db3d40765342ab1739622213.jpg\"]', 'Description', 'pending', '0300399383', 'Description', NULL, 'Description', NULL, NULL, 'Description', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Description', NULL, 'Description', NULL, NULL, 'Not available', NULL, NULL, NULL, NULL, 'Description', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'In-person', NULL, NULL, 'Description', 'Description', NULL, NULL, NULL, 'hourly', '2025-03-05', '2025-02-26', 'Description', NULL, 'Intermediate', 'Description', NULL, 'Description', NULL, NULL, NULL, NULL, 'Description', 'Description', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'used', 9, 137, NULL, 290, 18, 1, '2025-02-15 07:23:34', '2025-02-15 07:23:34'),
(30, 'Description', 'Description', 'free ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/d171cb371aea28a4fa9bbab3f4e42c551739622457.jpg\"]', 'Description', 'pending', '03003939883', 'Description', NULL, 'Description', NULL, NULL, 'Description', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Description', NULL, 'Description', NULL, NULL, 'Not available', NULL, NULL, NULL, NULL, 'Description', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'In-person', NULL, NULL, 'Description', 'Description', NULL, NULL, NULL, 'hourly', '2025-02-26', '2025-02-28', 'Description', NULL, 'Intermediate', 'Description', NULL, 'Description', NULL, NULL, NULL, NULL, 'Description', 'Description', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'used', 9, 136, NULL, 284, 18, 1, '2025-02-15 07:27:38', '2025-02-15 07:27:38'),
(31, 'Ad Title', 'Ad Title', 'free ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/82ea3fe6abc99ae2e7083e3e9c4c1f461739622820.jpg\"]', 'Ad Title', 'pending', '03003939833', 'Ad Title', NULL, 'Ad Title', NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, 'Ad Title', NULL, NULL, 'Available', NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Online', NULL, NULL, 'Ad Title', 'Ad Title', NULL, NULL, NULL, 'hourly', '2025-02-16', '2025-02-26', 'Ad Title', NULL, 'Advanced', 'Ad Title', NULL, 'Ad Title', NULL, NULL, NULL, NULL, 'Ad Title', 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'used', 10, 155, NULL, 271, 18, 1, '2025-02-15 07:33:42', '2025-02-15 07:33:42'),
(32, 'adsdsd', 'sdsdsdsd', 'exchange ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/540f3ddeba2a7fd7e826fb4257a87c051739627177.jfif\"]', 'sdsdsds', 'pending', '34343', 'sddsds', NULL, 'dsd', NULL, NULL, 'sdsds', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'sdsd', NULL, 'sdsdsd', NULL, NULL, 'Not available', 'sddsdsdsdsd', NULL, NULL, NULL, 'sddsd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'yes', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'sdsdsds', 'dsdsds', NULL, NULL, NULL, 'fixed', '2025-02-15', '2025-02-21', 'sdsdsds', NULL, 'Intermediate', 'dsdsd', NULL, 'sddsd', NULL, NULL, NULL, NULL, 'sdsdsdsds', 'dsdsds', NULL, NULL, NULL, 'Defensive Driving Lessons', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'sdsdsd', 'new', 1, 2, NULL, 285, 18, 1, '2025-02-15 08:46:19', '2025-02-15 08:46:19'),
(33, 'DescriptionDescriptionDescriptionDescription', 'DescriptionDescriptionDescriptionDescription', 'free ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/b2ad48199cea70606864e19c7baedc401739641387.jpg\"]', 'Seller NameSeller Name', 'pending', '545454545', 'Seller NameSeller Name', NULL, 'HD', 'Course typeCourse typeCourse type', NULL, 'Portfolio/Past resultsPortfolio/Past results', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Experience levelExperience level', NULL, NULL, NULL, NULL, 'Not available', NULL, NULL, NULL, 'AvailabilityAvailability', NULL, NULL, 'Key topics coveredKey topics coveredKey topics covered', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Requirementsdhf', NULL, NULL, NULL, NULL, 'Course benefitCourse benefithvh', NULL, NULL, NULL, 'SkillsSkills', NULL, NULL, NULL, NULL, 'fixed', '2025-02-15', '2025-02-16', 'jhfgjfgjhgfj', NULL, NULL, NULL, 'Online /ccc In-persondds', NULL, NULL, NULL, 'Course DurationCourse Duration', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Beginner', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'QualificationsQualificationsQualifications', NULL, NULL, NULL, NULL, NULL, 'Experience and SkillsExperience and Skills', NULL, 'new', 1, 2, NULL, 240, 18, 1, '2025-02-15 12:43:16', '2025-02-15 12:43:16'),
(34, 'Ad TitleAd TitleAd Title', 'Ad TitleAd TitleAd TitleAd TitleAd TitleAd TitleAd TitleAd TitleAd TitleAd TitleAd TitleAd TitleAd TitleAd TitleAd TitleAd TitleAd TitleAd TitleAd TitleAd Title', 'exchange ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/1cb482a27702cefe6965df9d74f4fda21739641907.jpg\"]', 'dsdsd', 'pending', '34343434', 'ssdsd', NULL, 'sdsdsd', 'sdsd', NULL, 'sdsds', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'sdsdsdsd', NULL, NULL, NULL, NULL, 'Available', NULL, NULL, NULL, 'sdsd', NULL, NULL, 'sdsd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'dsdsdsd', NULL, NULL, NULL, NULL, 'sdsdsd', NULL, NULL, NULL, 'dsd', NULL, NULL, NULL, NULL, 'fixed', '2025-02-15', '2025-02-19', 'terms', NULL, NULL, NULL, 'sds', NULL, NULL, NULL, 'dsdsd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Beginner', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'sdsds', NULL, NULL, NULL, NULL, NULL, 'sdsd', NULL, 'new', 2, 22, NULL, 240, 18, 1, '2025-02-15 12:51:49', '2025-02-15 12:51:49'),
(35, 'sdsdsd', 'sdsdsds', 'exchange ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/d6d879532823d8ffba7f7a980af1b2d61739642527.jpg\"]', 'sdsds', 'pending', '5454545454', 'sdsd', NULL, 'sdsd', 'sdsdsdsds', NULL, 'ssdsdsd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'sdsdsds', NULL, NULL, NULL, NULL, 'Not available', NULL, NULL, NULL, 'dsdsd', NULL, NULL, 'sdsd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'sdsdsdsd', NULL, NULL, NULL, NULL, 'sdsd', NULL, NULL, NULL, 'sdsdsdsdsds', NULL, NULL, NULL, NULL, 'hourly', '2025-02-11', '2025-02-19', 'Terms', NULL, NULL, NULL, 'dsd', NULL, NULL, NULL, 'sdsd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Intermediate', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'dsdsd', NULL, NULL, NULL, NULL, NULL, 'sdsd', NULL, 'new', 2, 22, NULL, 240, 18, 1, '2025-02-15 13:02:08', '2025-02-15 13:02:08'),
(36, 'Ad TitleAd TitleAd Title', 'Ad TitleAd TitleAd Title', 'free ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/8b22d3e3ab3545e861ad4a0aa012d8281739642994.jpg\"]', 'zahra', 'pending', '8887878', 'dsdsdsd', NULL, 'dssdsdsd', 'Course type', NULL, 'Portfolio/Past resultsPortfolio/Past results', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Experience level', NULL, NULL, NULL, NULL, 'Available', NULL, NULL, NULL, 'AvailabilityAvailability', NULL, NULL, 'Key topics coveredKey topics covered', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'RequirementsRequirementsRequirements', NULL, NULL, NULL, NULL, 'Course benefitCourse benefitCourse benefitCourse benefit', NULL, NULL, NULL, 'dfdfdfdf', NULL, NULL, NULL, NULL, 'hourly', '2025-02-13', '2025-02-06', 'Terms', NULL, NULL, NULL, 'Tools & RequirementsTools & RequirementsTools & Requirements', NULL, NULL, NULL, 'Course DurationCourse Duration', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Beginner', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'QualificationsQualifications', NULL, NULL, NULL, NULL, NULL, 'Course benefit', NULL, 'new', 1, 1, NULL, 260, 18, 1, '2025-02-15 13:09:56', '2025-02-15 13:09:56'),
(37, 'Ad TitleAd TitleAd Title', 'Ad TitleAd TitleAd TitleAd TitleAd Title', 'free ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/fb60791937c9603c504acdd5505f385b1739644381.jpg\"]', 'zahra jabeen', 'pending', '5454545454', 'dffdfdfdfdf', NULL, 'dfdfd', 'dfdfdfd', NULL, 'Portfolio/Past resultsPortfolio/Past results', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Experience and Skills', NULL, NULL, NULL, NULL, 'Available', NULL, NULL, NULL, 'AvailabilityAvailability', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Online', NULL, NULL, 'Experience and SkillsExperience and SkillsExperience and Skills', NULL, NULL, NULL, NULL, 'fixed', '2025-02-15', '2025-02-20', 'fdfdfd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Beginner', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Experience and SkillsExperience and SkillsExperience and Skills', NULL, NULL, NULL, NULL, NULL, 'Experience and SkillsExperience and Skills', NULL, 'new', 1, 3, NULL, 261, 18, 1, '2025-02-15 13:33:03', '2025-02-15 13:33:03');
INSERT INTO `products` (`id`, `product_name`, `product_description`, `price`, `product_images`, `seller_name`, `status`, `contact_information`, `location`, `age`, `delivery_options`, `provide`, `baby_care_products`, `portfolio`, `social_media`, `service_availability`, `target_audience`, `networking_goals`, `goals`, `car_brand`, `car_model`, `pricing_model`, `safety`, `reference`, `education`, `experience`, `materials_equipment`, `projects`, `class_type`, `certificates`, `techniques`, `rate`, `negotiable`, `musical_style_Genre`, `availability`, `customer_service`, `insurance`, `age_requirement`, `tours_availability`, `security_system`, `animal_service_types`, `parking_sensor`, `electric_windows`, `customs_cleared`, `other_features`, `type_of_housing`, `number_of_rooms`, `living_area`, `kitchen_area`, `total_area`, `floor`, `number_storeys_house`, `type_structuret`, `type_layout`, `year_construction`, `type_bathroom`, `internet`, `phone`, `fridge`, `tv`, `air_conditioning`, `cable_tv`, `washing_machine`, `kitchen`, `balcony`, `hospital`, `playground`, `kindergarten`, `date`, `bus_stop`, `green_zone`, `restaurants_cafe`, `parking`, `school`, `supermarket_shops`, `entertainment_venues`, `authors_project`, `euro_style_renovation`, `average`, `requires_renovation`, `rough_finishing`, `vehicles_service_type`, `translation_pairs`, `pre_finishing`, `commission`, `service`, `qualifications`, `reviews`, `skill`, `components`, `components_subtypes`, `quantity`, `reason_for_sale`, `price_terms`, `start_time`, `end_time`, `terms`, `art_style`, `responsibilities`, `experience_level`, `additional_requirements`, `project_duration`, `tools`, `deliverables`, `performance_measurement`, `working_hours`, `structure`, `training`, `schedule`, `classes`, `age_groups`, `service_type`, `animal_types`, `mileage`, `Pick_up`, `transmission`, `colour`, `professional_equipment`, `social_media_accounts`, `notable_cases_or_wins`, `free_consultation`, `events`, `food_name`, `food_category`, `biker_info`, `safe_equipment`, `safety_measures`, `necessary_accessories`, `pickup_process`, `electric_mirrors`, `instruction`, `professional_service`, `qualifictions`, `customized_travel`, `cosmetics_types`, `animal_products`, `Mobile_operating_systems`, `property_type`, `experience_desc`, `certifications`, `product_condition`, `state_id`, `city_id`, `district_id`, `sub_category_id`, `product_categories_id`, `user_id`, `created_at`, `updated_at`) VALUES
(38, 'fdfdfd', 'fdfdfdfdfdf', 'exchange ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/8de2d904b3d4633ec42cf2f3d93821ef1739644624.jpg\"]', 'Availability', 'pending', '45454', 'AvailabilityAvailability', NULL, 'AvailabilityAvailability', 'sdsdsdsds', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Experience levelExperience level', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'AvailabilityAvailability', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Lesson Duration and FrequencyLesson Duration and Frequency', NULL, NULL, NULL, NULL, NULL, 'In-person', NULL, NULL, 'QualificationsQualifications', NULL, NULL, NULL, NULL, 'fixed', '2025-02-14', '2025-02-20', 'Terms', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Lesson Duration and Frequency', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'sdsds', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'QualificationsQualifications', NULL, NULL, NULL, NULL, NULL, 'Experience and SkillsExperience and Skills', NULL, 'new', 1, 3, NULL, 245, 18, 1, '2025-02-15 13:37:06', '2025-02-15 13:37:06'),
(39, 'Ad TitleAd TitleAd Title', 'Ad TitleAd TitleAd TitleAd Title', 'free ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/ec53167c449fc09f9227e8ae843e757e1739645262.jfif\"]', 'Zahra', 'pending', '34343434', 'SGD', NULL, 'Home Delevery', 'Type of sportType of sport', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Experience levelExperience level', NULL, NULL, NULL, NULL, 'Available', NULL, NULL, NULL, 'AvailabilityAvailability', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Course typeCourse type', 'Online', NULL, NULL, 'SkillsSkills', NULL, NULL, NULL, NULL, 'hourly', '2025-02-15', '2025-02-15', 'Terms', NULL, NULL, NULL, 'Instruments & Requirements', NULL, NULL, NULL, 'Lesson Duration and FrequencyLesson Duration and Frequency', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Beginner', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'QualificationsQualifications', NULL, NULL, NULL, NULL, NULL, 'Experience and SkillsExperience and Skills', NULL, 'new', 1, 2, NULL, 282, 18, 1, '2025-02-15 13:47:43', '2025-02-15 13:47:43'),
(40, 'Ad TitleAd TitleAd Title', 'DescriptionDescriptionDescriptionDescription', 'exchange ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/88b789726f1a1e9b0f92bd45e126fd501739645610.jpg\"]', 'zahra', 'pending', '54545454', 'sgd', NULL, 'hd', 'Course typeCourse typeCourse type', NULL, 'Course typeCourse typeCourse type', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Course typeCourse typeCourse type', NULL, NULL, NULL, NULL, 'Available', NULL, NULL, NULL, 'Course typeCourse type', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Course typeCourse typeCourse type', 'Online', NULL, NULL, 'Course typeCourse typeCourse typeCourse type', NULL, NULL, NULL, NULL, 'fixed', '2025-02-14', '2025-02-20', 'Terms', NULL, NULL, NULL, 'Course typeCourse typeCourse type', NULL, NULL, NULL, 'Course typeCourse typeCourse type', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Intermediate', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Course typeCourse typeCourse type', NULL, NULL, NULL, NULL, NULL, 'Course typeCourse type', NULL, 'new', 1, 3, NULL, 262, 18, 1, '2025-02-15 13:53:32', '2025-02-15 13:53:32'),
(41, 'Ad TitleAd Title', 'DescriptionDescriptionDescription', 'exchange ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/1d74ee744792d7e43e71bb7de606d9a41739646172.jfif\"]', 'zahra', 'pending', '34345535', 'dsdsfsfs', NULL, 'sfsfdssfsfs', 'Age groups/Grade levelsAge groups/Grade levelsAge groups/Grade levels', NULL, 'Portfolio/Past results', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Experience levExperience and SkillselExperience level', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'AvailabilityExperience and Skills', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Course offeredCourse offered', 'In-person', NULL, NULL, 'SkillsSkills', NULL, NULL, NULL, NULL, 'fixed', '2025-02-16', '2025-02-18', 'Terms', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Lesson Duration and FrequencyLesson Duration and Frequency', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'QualificationsQualifications', NULL, NULL, NULL, NULL, NULL, 'Experience and SkillsExperience and Skills', NULL, 'new', 1, 3, NULL, 239, 18, 1, '2025-02-15 14:02:54', '2025-02-15 14:02:54'),
(42, 'Ad TitleAd Title', 'Ad TitleAd TitleAd TitleAd Title', 'exchange 800', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/5492eb73742895e507ca13c7e06114e81739646699.jpg\"]', 'Experience and SkillsExperience and Skills', 'pending', '454545', 'Experience and SkillsExperience and Skills', NULL, 'Home Delevery', 'Key topics coveredKey topics covered', NULL, 'Experience and SkillsExperience and SkillsExperience and Skills', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Experience and SkillsExperience and SkillsExperience and Skills', NULL, NULL, NULL, NULL, 'Available', NULL, NULL, NULL, 'Experience and SkillsExperience and Skills', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Materials & RequirementsMaterials & RequirementsMaterials & Requirements', 'Online', NULL, NULL, 'Experience and SkillsExperience and Skills', NULL, NULL, NULL, NULL, 'hourly', '2025-02-16', '2025-02-17', 'Terms', NULL, NULL, NULL, 'Materials & RequirementsMaterials & Requirements', NULL, NULL, NULL, 'Course DurationCourse DurationCourse Duration', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Beginner', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Experience and SkillsExperience and Skills', NULL, NULL, NULL, NULL, NULL, 'Experience and SkillsExperience and Skills', NULL, 'used', 3, 33, NULL, 272, 18, 1, '2025-02-15 14:11:40', '2025-02-15 14:11:40'),
(43, 'fddfd', 'fdfdfd', 'free ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/48aa586174519f3e9dfe94e4d8e0fa121739828888.jpg\"]', 'ds', 'pending', '545554', 'sgd', NULL, 'hd', 'Private Individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'dssds', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'sdsds', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Brand', NULL, NULL, NULL, 'dsdsdsds', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'New', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'black', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'dsdsd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'used', 2, 22, NULL, 382, 24, 1, '2025-02-17 16:48:19', '2025-02-17 16:48:19'),
(44, 'Ad TitleAd Title', 'DescriptionDescriptionDescription', 'exchange ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/86a43b0455e1d9029881babf13e84e2e1739830656.jpg\"]', 'zahra', 'pending', '75675757575', 'sbd', NULL, 'hd', 'Private Individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'hfchgfchgfch', NULL, NULL, NULL, NULL, NULL, NULL, 'Materials', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Special Features', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Scarves & Gloves', NULL, NULL, NULL, 'Return policyReturn policyReturn policy', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Brand-new', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'hgfdhgfghf', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'new', 1, 2, NULL, 373, 24, 1, '2025-02-17 17:17:38', '2025-02-17 17:17:38'),
(45, 'dsdsd', 'sdsds', 'free ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/4e8155547c3bf7c78832d0289752f65f1739832148.jpg\"]', 'sdsdsdsds', 'pending', '655656', 'dfdfdfd', NULL, 'fdfd', 'Private Individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'asdsdsds', NULL, NULL, NULL, NULL, NULL, NULL, 'Wool', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Tops', NULL, NULL, NULL, 'sdsdsdsd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Adjustable Straps', NULL, 'Brand-new', NULL, NULL, 'XL', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'black', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'new', 2, 22, NULL, 315, 24, 1, '2025-02-17 17:42:29', '2025-02-17 17:42:29'),
(46, 'Description', 'Description', 'free ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/db9e01c31afa9b8ef0c21de4a964520a1739903171.jpg\"]', 'Description', 'pending', '030099883333', 'Description', NULL, 'Description', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Description', NULL, NULL, 'Description', NULL, NULL, NULL, 'Description', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Description', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-02-19', '2025-02-22', NULL, NULL, NULL, NULL, NULL, NULL, 'Description', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Winter Shoes', NULL, NULL, NULL, NULL, 'Purple', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'used', 9, 135, NULL, 294, 24, 1, '2025-02-18 13:26:26', '2025-02-18 13:26:26'),
(47, 'Ad Title', 'Ad Title', 'free ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/5aa18fe95954504111f4646aa707aa5b1739905415.jpg\"]', 'Ad Title', 'pending', '030039938837', 'Ad Title', NULL, 'Ad Title', 'Private individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'XL', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Underwear', NULL, NULL, NULL, NULL, 'Purple', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'new', 8, 117, NULL, 293, 24, 1, '2025-02-18 14:03:37', '2025-02-18 14:03:37'),
(48, 'Description', 'Description', 'free ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/baff30a2a40876ac909f03475d3fce5e1739906127.jpg\"]', 'Description', 'pending', '03003993833', 'Description', NULL, 'Description', 'Business', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Description', NULL, NULL, NULL, NULL, NULL, NULL, 'Description', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'DescriptionDescriptionDescription', NULL, NULL, NULL, NULL, 'Description', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-02-21', '2025-02-26', 'Description', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'used', 10, 155, NULL, 314, 24, 1, '2025-02-18 14:15:28', '2025-02-18 14:15:28'),
(49, 'Description', 'Description', '$ 200', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/2db280995e63fe807fae191898b60f371739907668.jfif\"]', 'Description', 'pending', '03003998833', 'Description', NULL, 'Description', 'Business', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Description', NULL, NULL, NULL, NULL, NULL, NULL, 'Description', NULL, NULL, NULL, 'Description', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Description', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Description', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Description', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Description', 'Description', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'used', 9, 137, NULL, 383, 24, 1, '2025-02-18 14:41:10', '2025-02-18 14:41:10'),
(50, 'Description', 'Description', 'free ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/7a22a4ba04a51fc3d9d902571ed62e2b1739909221.jpg\"]', 'Description', 'pending', '0303093883', 'Description', NULL, 'Description', 'Business', NULL, NULL, NULL, NULL, NULL, NULL, 'Description', 'Description', NULL, NULL, NULL, NULL, NULL, NULL, 'Description', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Description', NULL, NULL, NULL, NULL, 'Description', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-02-20', '2025-02-22', 'Description', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Duffel Bags', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'used', 8, 117, NULL, 388, 24, 1, '2025-02-18 15:07:03', '2025-02-18 15:07:03'),
(51, 'Ad TitleAd Title', 'DescriptionDescription', 'free ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/96e8acf2028c284f333ccd64a0fa975b1739909810.jpg\"]', 'dfdf', 'pending', '4545454', 'dfd', NULL, 'fdfd', 'Private Individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Brand / Country madeBrand / Country made', NULL, NULL, NULL, NULL, NULL, NULL, 'Materials', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Special FSpecial Featureseatures', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Casual Shoes', NULL, NULL, NULL, 'Return policy', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Brand-new', NULL, NULL, 'M', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Red', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'used', 2, 23, NULL, 372, 24, 1, '2025-02-18 15:16:52', '2025-02-18 15:16:52'),
(52, 'Ad TitleAd Title', 'DescriptionDescription', '₴ 500', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/1be54dd38ca8abbe60525a149830ceb01739909912.jfif\"]', 'sdsd', 'pending', '43434', 'sdsdsd', NULL, 'sdsds', 'Private Individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'sdsds', NULL, NULL, NULL, NULL, NULL, NULL, 'Leather', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'dssdsd', NULL, NULL, NULL, 'sdsds', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Adjustable Straps', NULL, 'Brand-new', NULL, NULL, 'L', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Pink', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'new', 2, 23, NULL, 390, 24, 1, '2025-02-18 15:18:33', '2025-02-18 15:18:33'),
(53, 'dsds', 'dsdsdsdsds', 'exchange ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/00db525ebd09964753c5da55cbd0ec7d1739910485.jpg\"]', 'ccdfdfdf', 'pending', '4545', 'fdfdf', NULL, 'dfdf', 'Private Individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'sdsd', NULL, NULL, NULL, NULL, NULL, NULL, 'dfdfd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Bridesmaid Dresses', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Brand-new', NULL, NULL, 'Jewelry', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Burgundy', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'new', 1, 3, NULL, 387, 24, 1, '2025-02-18 15:28:06', '2025-02-18 15:28:06'),
(54, 'dfdfd', 'fdfdfdf', 'exchange ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/289607c5f6b68d628594748332bfcb141739910815.jfif\"]', 'xdsds', 'pending', '4545', 'sdd', NULL, 'dsds', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Excellent', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'new', 1, 1, NULL, 259, 32, 1, '2025-02-18 15:33:36', '2025-02-18 15:33:36'),
(55, 'dsdsds', 'dsdsdsdss', 'exchange ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/20f901f375d50b68085d81e23d6198541739910884.jpg\"]', 'dsdsds', 'pending', '54545', 'dsdsds', NULL, 'dsdsds', 'Private Individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'dsdsdsd', NULL, NULL, NULL, NULL, NULL, NULL, 'dsdsds', NULL, NULL, 'Available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Wedding Dresses', NULL, NULL, NULL, 'dsdsds', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Brand-new', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'sdsdsdsds', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'new', 1, 1, NULL, 376, 24, 1, '2025-02-18 15:34:46', '2025-02-18 15:34:46'),
(56, 'sdsd', 'sdsd', 'exchange ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/2184cdab594f6e005c3e8910d1ded70e1739910953.jpg\"]', 'dsdsdsd', 'pending', '45454', 'sdsdsd', NULL, 'sddsd', 'Private Individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'dsdsd', NULL, NULL, NULL, NULL, NULL, NULL, 'Silk', NULL, NULL, 'Not available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Zippers', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Boots', NULL, NULL, NULL, 'dsdsd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Brand-new', NULL, NULL, 'M', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Green', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'new', 1, 5, NULL, 374, 24, 1, '2025-02-18 15:35:54', '2025-02-18 15:35:54'),
(57, 'fdfdfd', 'fdfdfdf', 'exchange ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/3da444b2ed3e9ea04ebfb25b523de3701739911659.jpg\"]', 'dfdf', 'pending', '54545', 'ere', NULL, 'rrer', 'Private Individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'dfdf', NULL, NULL, NULL, NULL, NULL, NULL, 'dfd', NULL, NULL, 'Available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'fdfdfd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Casual Shoes', NULL, NULL, NULL, 'dfdfd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Brand-new', NULL, NULL, 'S', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Yellow', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'new', 1, 3, NULL, 375, 24, 1, '2025-02-18 15:47:41', '2025-02-18 15:47:41'),
(58, 'fdfdf', 'fdfdf', 'exchange ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/d2a03b594efdf870bb6f02f5e7eed03f1739911761.jpg\"]', 'fdfdfdf', 'pending', '45545', 'gfgfgfg', NULL, 'fgf', 'Private Individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Not available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'fdfdfd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Books and Media', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'fdfdf', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'new', 5, 71, NULL, 258, 32, 1, '2025-02-18 15:49:23', '2025-02-18 15:49:23'),
(59, 'xzxsdds', 'dsdsdsdsds', 'free ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/fadc6deae4517c0b2f118d449afb79391739911835.jpg\"]', 'sdsds', 'pending', '45454', 'dsdsd', NULL, 'sds', 'Private Individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'sdsdsd', NULL, NULL, NULL, NULL, NULL, NULL, 'Wool', NULL, NULL, 'Available', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'House Dresses and Tunics', NULL, NULL, NULL, 'dsdsds', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Embellishments', NULL, 'Brand-new', NULL, NULL, 'L', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'new', 1, 2, NULL, 380, 24, 1, '2025-02-18 15:50:37', '2025-02-18 15:50:37'),
(60, 'dsdsd', 'sdsds', 'exchange ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/27278ef8adf3d6c4203d981a8fa6d8e51739912002.jpg\"]', 'dsds', 'pending', '434443', 'sdsds', NULL, 'dsd', 'Private Individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'sdsd', NULL, NULL, NULL, NULL, NULL, NULL, 'Silver', NULL, NULL, 'Available', NULL, NULL, 'Yes', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Earrings', NULL, NULL, NULL, 'dssds', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Minimalist', NULL, 'Used', NULL, NULL, 'L', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'new', 11, 161, NULL, 385, 24, 1, '2025-02-18 15:53:24', '2025-02-18 15:53:24'),
(61, 'Ad Title', 'Ad Title', 'free ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/49919a760646369f72f7912f7854c4de1739993493.jfif\"]', 'Ad Title', 'pending', '03003993833', 'Ad Title', NULL, 'Ad Title', 'Business', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ad TitleAd Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'vAd Title', NULL, NULL, NULL, NULL, NULL, NULL, '2025-02-25', '2025-02-28', 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'used', 9, 138, NULL, 386, 24, 1, '2025-02-19 14:31:43', '2025-02-19 14:31:43'),
(62, 'Ad Title', 'Ad Title', 'free ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/b806492afb9454fd2ea3e09bae7120ca1739993568.jfif\"]', 'Ad Title', 'pending', '03003993833', 'Ad Title', NULL, 'Ad Title', 'Business', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ad TitleAd Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'vAd Title', NULL, NULL, NULL, NULL, NULL, NULL, '2025-02-25', '2025-02-28', 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'used', 9, 138, NULL, 386, 24, 1, '2025-02-19 14:32:49', '2025-02-19 14:32:49'),
(63, 'Ad Title', 'Ad Title', '$ 100', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/a620022af13beb80c407c7c4649e356b1739995162.jpg\"]', 'Ad Title', 'pending', '030309398333', 'Ad Title', NULL, 'Ad Title', 'Business', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-02-23', '2025-02-28', 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, 'Ties & Bow Ties', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'new', 4, 54, NULL, 292, 24, 1, '2025-02-19 14:59:46', '2025-02-19 14:59:46'),
(64, 'Ad Title', 'Ad Title', 'free ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/2578225e76838ad16acf24f1715375df1739995714.jpg\"]', 'Ad Title', 'pending', '030039398333', 'Ad Title', NULL, 'Ad Title', 'Business', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-02-23', '2025-02-27', 'XL', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, 'Underwear', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'used', 10, 156, NULL, 280, 24, 1, '2025-02-19 15:08:35', '2025-02-19 15:08:35'),
(65, 'Ad Title', 'Ad Title', 'exchange ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/5ad224770194decf8ca4f3133efd3f781739996978.jpg\"]', 'Ad Title', 'pending', '03993883333', 'Ad Title', NULL, 'Ad Title', 'Business', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-02-21', '2025-02-27', 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, 'Sandals', NULL, NULL, NULL, NULL, 'Multicolour', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'new', 12, 189, NULL, 291, 24, 1, '2025-02-19 15:29:39', '2025-02-19 15:29:39'),
(66, 'Ad Title', 'Ad Title', 'free ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/9c56e052242257907ccd0d5025b775251739997688.jpg\"]', 'Ad Title', 'pending', '039938837333', 'Ad Title', NULL, 'Ad Title', 'Business', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Syntheti', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Zippers', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, '2025-02-21', '2025-02-28', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'L', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'used', 12, 191, NULL, 389, 24, 1, '2025-02-19 15:41:30', '2025-02-19 15:41:30'),
(67, 'Ad Title', 'Ad Title', 'free ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/cd1497655bf6077504154a4a3c75c4a61739999611.jpg\"]', 'Ad Title', 'pending', '003399383833', 'Ad Title', NULL, 'Ad Title', 'Private Individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, 'Boys', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'M', NULL, NULL, NULL, NULL, '2025-02-21', '2025-02-26', 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, 'Multicolour', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'used', 12, 190, NULL, 381, 24, 1, '2025-02-19 16:13:32', '2025-02-19 16:13:32'),
(68, 'Ad Title', 'Ad Title', 'free ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/c73ac2a7b6bd23a5e6944d00f702f6f11740002781.jfif\"]', 'Ad Title', 'pending', '0300399383', 'Ad Title', NULL, 'Ad Title', 'Business', NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Designer handbags', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-02-23', '2025-02-28', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'used', 11, 170, NULL, 379, 24, 1, '2025-02-19 17:06:22', '2025-02-19 17:06:22'),
(69, 'Description', 'Description', 'free ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/994858d2b03e50f091e732d6a17327731740005275.jpg\"]', 'Description', 'pending', '0300399333', 'Description', NULL, 'Description', 'Business', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Description', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Description', NULL, NULL, NULL, NULL, '2025-02-21', '2025-02-27', 'Description', NULL, NULL, NULL, NULL, NULL, NULL, 'L', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Hats & Caps', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'used', 12, 190, NULL, 377, 24, 1, '2025-02-19 17:47:57', '2025-02-19 17:47:57'),
(70, 'Ad Title', 'Ad Title', 'free ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/efb0497327595aaf33ba0f2745a084e01740047790.jpg\"]', 'Ad Title', 'pending', '0299222', 'Ad Title', NULL, 'Ad Title', 'Business', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-02-28', '2025-02-28', 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Custom and Designer Shoes', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'used', 6, 90, NULL, 378, 24, 1, '2025-02-20 05:36:38', '2025-02-20 05:36:38'),
(71, 'Ad Title', 'Ad Title', '$ 1000', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/d5a822d141898cfe15a7439f7df6865a1740049383.jpg\"]', 'Ad Title', 'pending', '030039938833', 'Ad Title', NULL, 'Ad Title', 'Business', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', 'Ad Title', NULL, NULL, NULL, 'Boys', NULL, NULL, NULL, NULL, 'Purple', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'used', 9, 135, NULL, 384, 24, 1, '2025-02-20 06:03:05', '2025-02-20 06:03:05'),
(72, 'Ad Title', 'Ad Title', 'free ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/1aa0c7969b0429b487679e9ea086e9ca1740054630.jpg\"]', 'Ad Title', 'pending', '0300399383', 'Ad Title', NULL, 'Ad Title', 'Private Individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-02-28', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'used', 8, 119, NULL, 106, 14, 1, '2025-02-20 07:30:31', '2025-02-20 07:30:31'),
(73, 'Ad Title', 'Ad Title', '$ 200', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/f429d83f2706ac4a4912b81d64abdcbd1740056065.jpg\"]', 'Ad Title', 'pending', '0300339933', 'Ad Title', NULL, 'Ad Title', 'Private Individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Plumbing Supplies', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 11, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'used', 11, 171, NULL, 107, 14, 1, '2025-02-20 07:54:26', '2025-02-20 07:54:26'),
(74, 'Ad Title', 'Ad TitleAd TitleAd TitleAd Title', 'free ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/94287f0da19d499b853da94863809c431740057095.jpg\"]', 'Ad Title', 'pending', '03003993833', 'Ad Title', NULL, 'Ad Title', 'Business', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-02-27', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12, NULL, NULL, NULL, NULL, 'Ad Title', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'used', 9, 139, NULL, 105, 14, 1, '2025-02-20 08:11:36', '2025-02-20 08:11:36'),
(75, 'Description', 'Description', '$ 100', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/03b3ec82320fba55c3af752ee08865e51740068665.jfif\"]', 'Description', 'pending', '030039933333', 'Description', NULL, 'Description', 'Private Individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'used', 10, 154, NULL, 103, 14, 1, '2025-02-20 11:24:33', '2025-02-20 11:24:33'),
(76, 'Ad Title', 'DescriptionDescriptionDescriptionDescription', 'exchange ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/8657864560492a123eec75871a72d0431740069566.jpg\"]', 'hfhfh', 'pending', '7587656587', 'srg', NULL, 'hd', 'Private Individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Brand and model', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Yes', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Features', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Return Refunds', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Brand-new', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Age/ Usage', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'new', 1, 2, NULL, 254, 17, 1, '2025-02-20 11:39:27', '2025-02-20 11:39:27');
INSERT INTO `products` (`id`, `product_name`, `product_description`, `price`, `product_images`, `seller_name`, `status`, `contact_information`, `location`, `age`, `delivery_options`, `provide`, `baby_care_products`, `portfolio`, `social_media`, `service_availability`, `target_audience`, `networking_goals`, `goals`, `car_brand`, `car_model`, `pricing_model`, `safety`, `reference`, `education`, `experience`, `materials_equipment`, `projects`, `class_type`, `certificates`, `techniques`, `rate`, `negotiable`, `musical_style_Genre`, `availability`, `customer_service`, `insurance`, `age_requirement`, `tours_availability`, `security_system`, `animal_service_types`, `parking_sensor`, `electric_windows`, `customs_cleared`, `other_features`, `type_of_housing`, `number_of_rooms`, `living_area`, `kitchen_area`, `total_area`, `floor`, `number_storeys_house`, `type_structuret`, `type_layout`, `year_construction`, `type_bathroom`, `internet`, `phone`, `fridge`, `tv`, `air_conditioning`, `cable_tv`, `washing_machine`, `kitchen`, `balcony`, `hospital`, `playground`, `kindergarten`, `date`, `bus_stop`, `green_zone`, `restaurants_cafe`, `parking`, `school`, `supermarket_shops`, `entertainment_venues`, `authors_project`, `euro_style_renovation`, `average`, `requires_renovation`, `rough_finishing`, `vehicles_service_type`, `translation_pairs`, `pre_finishing`, `commission`, `service`, `qualifications`, `reviews`, `skill`, `components`, `components_subtypes`, `quantity`, `reason_for_sale`, `price_terms`, `start_time`, `end_time`, `terms`, `art_style`, `responsibilities`, `experience_level`, `additional_requirements`, `project_duration`, `tools`, `deliverables`, `performance_measurement`, `working_hours`, `structure`, `training`, `schedule`, `classes`, `age_groups`, `service_type`, `animal_types`, `mileage`, `Pick_up`, `transmission`, `colour`, `professional_equipment`, `social_media_accounts`, `notable_cases_or_wins`, `free_consultation`, `events`, `food_name`, `food_category`, `biker_info`, `safe_equipment`, `safety_measures`, `necessary_accessories`, `pickup_process`, `electric_mirrors`, `instruction`, `professional_service`, `qualifictions`, `customized_travel`, `cosmetics_types`, `animal_products`, `Mobile_operating_systems`, `property_type`, `experience_desc`, `certifications`, `product_condition`, `state_id`, `city_id`, `district_id`, `sub_category_id`, `product_categories_id`, `user_id`, `created_at`, `updated_at`) VALUES
(77, 'fdfdfdf', 'ddfdgddgdgdgdg', 'exchange ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/dfee4f89da3184ef3939f9324bc16a381740069874.jpg\"]', 'dfdfdfdf', 'pending', '545454', 'sdsd', NULL, 'dsdsd', 'Private Individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'fdfdfddfdf', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Yes', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'dfdfddfddfd', 'LED Lighting', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Brand-new', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'dsdsdsdsds', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'used', 4, 48, NULL, 348, 17, 1, '2025-02-20 11:44:49', '2025-02-20 11:44:49'),
(78, 'sdsdsdsdsd', 'ffdfdfdfdsfsf', 'exchange ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/7f5c91a03ee2b386295c4ad8174578f51740070361.jpg\"]', 'sdsd', 'pending', '434343', 'sds', NULL, 'sddsds', 'Private Individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'dddfdfdfdf', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Yes', NULL, NULL, NULL, 'Yes', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'ergonomic', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'sdsdsdsd', 'speakers', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Used', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'new', 4, 51, NULL, 248, 17, 1, '2025-02-20 11:52:43', '2025-02-20 11:52:43'),
(79, 'fdfdfd', 'dfdfdfdfd', 'exchange ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/06c3b393ac47fc8eab22ec414d4c2c721740070471.jpg\"]', 'sddsds', 'pending', '334', 'sdssd', NULL, 'sds', 'Private Individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'fdfdfd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Yes', NULL, NULL, NULL, 'Yes', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mechanical', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'dsdsdsds', 'external_hard_drive', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Used', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'new', 1, 1, NULL, 248, 17, 1, '2025-02-20 11:54:33', '2025-02-20 11:54:33'),
(80, 'dffd', 'fdfdffeeree', 'exchange ', '[\"https:\\/\\/eu2.contabostorage.com\\/94962d14206a40e5b0e987d66f18924c:buyngrab\\/product-images\\/68b3a844b7ab997273d4a89b6f3f47721740070976.jpg\"]', 'fdfdfdfd', 'pending', '3434343', 'dssdds', NULL, 'dssdsdsds', 'Private Individual', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'fdfdf', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Yes', NULL, NULL, NULL, 'yes', NULL, NULL, 'yes', NULL, 'yes', 'no', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'no', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'dfdfdfddf', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'no', NULL, 'Brand-new', NULL, 'no', NULL, 'yes', NULL, NULL, NULL, 'yes', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'yes', 'dfdfdf', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'no', 'new', 2, 22, NULL, 349, 17, 1, '2025-02-20 12:02:58', '2025-02-20 12:02:58');

-- --------------------------------------------------------

--
-- Table structure for table `product_categories`
--

CREATE TABLE `product_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_name` varchar(255) NOT NULL,
  `category_img` varchar(255) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_categories`
--

INSERT INTO `product_categories` (`id`, `category_name`, `category_img`, `status`, `created_at`, `updated_at`) VALUES
(3, 'Real Estate', 'Product-Category/Category/category_img4953c860fde5e0f4d091116c61bc1b5c1738162460.jpg', 'Active', '2024-11-02 02:22:48', '2025-01-29 14:54:20'),
(13, 'Transport', 'Product-Category/Category/category_img3222fd5266e3a8317a9fef75497439701738157748.jpg', 'Active', '2025-01-29 12:25:18', '2025-01-29 13:35:48'),
(14, 'For Sale', 'Product-Category/Category/category_img2be2347a22af1edc7067cbb0c6e57ff91738160061.jpg', 'Active', '2025-01-29 13:38:50', '2025-01-29 14:14:21'),
(15, 'Services', 'Product-Category/Category/category_imgec8ec3d7995c0e35e6f68f6178fe546a1738166624.jpeg', 'Active', '2025-01-29 13:55:03', '2025-01-29 16:03:44'),
(16, 'Rentals', 'Product-Category/Category/category_imge670f77b85ed7df8019e65a8bf61b0851738160027.webp', 'Active', '2025-01-29 14:13:11', '2025-01-29 14:13:47'),
(17, 'Electronics', 'Product-Category/Category/category_imge7a40b19c35dff551dc3239415a60c8a1738160355.jpeg', 'Active', '2025-01-29 14:19:15', '2025-01-29 14:19:15'),
(18, 'Education', 'Product-Category/Category/category_img9dc7a7de93b076103c2fc1c370695e321738160760.jpg', 'Active', '2025-01-29 14:26:00', '2025-01-29 14:26:00'),
(19, 'Job Vacancies', 'Product-Category/Category/category_imgd5c11a664d2c45425401452d1c0efbba1738161526.jpg', 'Active', '2025-01-29 14:30:12', '2025-01-29 14:38:46'),
(20, 'Home Decoration and Garden', 'Product-Category/Category/category_imgd3d3224c3a5908e1a25d22f1b1b10cf11738161770.jpg', 'Active', '2025-01-29 14:42:51', '2025-01-29 14:42:51'),
(21, 'Family and Kids', 'Product-Category/Category/category_img1465075320d96e186564cabd762accba1738162174.jpg', 'Active', '2025-01-29 14:49:34', '2025-01-29 14:49:34'),
(22, 'Animals', 'Product-Category/Category/category_imgcd51b3dc70922d6b0dc9bd966092f2ed1739252946.jpg', 'Active', '2025-01-29 14:59:12', '2025-02-11 05:49:06'),
(23, 'Medical and Healthcare', 'Product-Category/Category/category_img1ff2ccae2726205ff7ca3fdad8d030e41739253431.jpg', 'Active', '2025-01-29 15:03:06', '2025-02-11 05:57:11'),
(24, 'Fashion and Shopping', 'Product-Category/Category/category_img8ac42794c2ffe150b7e6e74468573dfe1738163308.jpg', 'Active', '2025-01-29 15:08:28', '2025-01-29 15:08:28'),
(25, 'Beauty and Cosmetics', 'Product-Category/Category/category_imgcf4043ed6d2d6c05f57e4a7d545854671738163551.jpg', 'Active', '2025-01-29 15:12:31', '2025-01-29 15:12:31'),
(26, 'Industrial Equipment', 'Product-Category/Category/category_img806068fa4f7ad56862706ba062af7af01738163897.jpg', 'Active', '2025-01-29 15:18:17', '2025-01-29 15:18:17'),
(27, 'Tickets', 'Product-Category/Category/category_imga74943149f58a6de59f7f5e863cffa0c1738164610.jpg', 'Active', '2025-01-29 15:30:10', '2025-01-29 15:30:10'),
(28, 'Travel and Leasure', 'Product-Category/Category/category_img315b83edf1b9f4fe4f402032923a4a0d1738164872.jpg', 'Active', '2025-01-29 15:33:39', '2025-01-29 15:34:32'),
(29, 'Sport', 'Product-Category/Category/category_img76f8c5aede63e9211bad8e7f01215e1f1738165514.jpg', 'Active', '2025-01-29 15:45:14', '2025-01-29 15:45:14'),
(30, 'Music', 'Product-Category/Category/category_img258d00d6e17930b21391df379fae6f671738165775.jpg', 'Active', '2025-01-29 15:49:35', '2025-01-29 15:49:35'),
(31, 'Exchange', 'Product-Category/Category/category_img2f6cb20c97f8d7412f87ae5415098fb61738166056.gif', 'Active', '2025-01-29 15:54:16', '2025-01-29 15:54:16'),
(32, 'Give Away For Free', 'Product-Category/Category/category_imgf0892563206c3a9746bb25b2cf8cc8f01738166358.png', 'Active', '2025-01-29 15:59:18', '2025-01-29 15:59:18');

-- --------------------------------------------------------

--
-- Table structure for table `reject_messages`
--

CREATE TABLE `reject_messages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `message` varchar(255) NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'Super Admin', 'web', '2024-12-05 15:14:57', '2024-12-05 15:14:57'),
(2, 'Admin', 'web', '2024-12-05 15:15:06', '2024-12-05 15:15:06'),
(3, 'Manager', 'web', '2024-12-06 15:48:04', '2024-12-06 15:48:04'),
(4, 'Sub admin', 'web', '2024-12-09 11:39:00', '2024-12-09 11:39:00');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(1, 1),
(1, 2),
(1, 3),
(1, 4),
(2, 1),
(2, 2),
(2, 4),
(3, 1),
(3, 2),
(3, 4),
(4, 1),
(4, 2),
(4, 3),
(4, 4),
(5, 1),
(5, 2),
(5, 4),
(6, 1),
(6, 2),
(6, 4),
(7, 1),
(7, 2),
(7, 3),
(7, 4),
(8, 1),
(8, 2),
(8, 4),
(9, 1),
(9, 2),
(9, 4),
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
(22, 3),
(23, 1),
(23, 3),
(24, 1),
(24, 3),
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
(37, 1),
(38, 1),
(39, 1),
(40, 1),
(41, 1),
(42, 1),
(43, 1),
(44, 1),
(45, 1),
(46, 1);

-- --------------------------------------------------------

--
-- Table structure for table `states`
--

CREATE TABLE `states` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `state_name` varchar(255) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `states`
--

INSERT INTO `states` (`id`, `state_name`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Andijon', 'Active', '2024-10-23 06:35:23', '2025-01-07 16:06:19'),
(2, 'Buhoros', 'Active', '2024-10-23 06:36:01', '2025-01-14 19:41:29'),
(3, 'Jizzah', 'Active', '2024-10-23 06:36:32', '2025-01-07 16:06:05'),
(4, 'Qoraqalpogiston', 'Active', '2024-10-23 06:36:54', '2024-10-23 06:36:54'),
(5, 'Qashqadaryo', 'Active', '2024-10-23 06:38:49', '2025-01-07 16:05:56'),
(6, 'Navoiy', 'Active', '2024-10-23 06:39:26', '2025-01-07 16:04:59'),
(7, 'Namangan', 'Active', '2024-10-23 06:39:59', '2025-01-07 16:04:50'),
(8, 'Samarqand', 'Active', '2024-10-23 06:40:23', '2025-01-07 16:04:42'),
(9, 'Surhondaryo', 'Active', '2024-10-23 06:40:50', '2025-01-07 16:04:35'),
(10, 'Sirdaryo', 'Active', '2024-10-23 06:41:19', '2025-01-07 16:04:30'),
(11, 'Fargona', 'Active', '2024-10-23 06:41:53', '2025-01-07 16:04:23'),
(12, 'Horazm', 'Active', '2024-10-23 06:42:44', '2025-01-07 16:03:18'),
(13, 'Toshkent', 'Active', '2024-10-23 06:43:20', '2025-01-07 16:02:39');

-- --------------------------------------------------------

--
-- Table structure for table `sub_product_categories`
--

CREATE TABLE `sub_product_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `sub_category_name` varchar(255) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sub_product_categories`
--

INSERT INTO `sub_product_categories` (`id`, `sub_category_name`, `status`, `category_id`, `created_at`, `updated_at`) VALUES
(19, 'House For Sale', 'Active', 3, '2024-11-02 05:14:10', '2025-02-06 10:08:24'),
(20, 'House For Rent', 'Active', 3, '2024-11-02 05:14:41', '2025-02-06 10:08:35'),
(21, 'House For Exchange', 'Active', 3, '2024-11-02 05:15:47', '2025-02-06 10:08:46'),
(22, 'House To Share', 'Active', 3, '2024-11-02 05:16:13', '2025-02-06 10:08:59'),
(24, 'Mother And Baby Care', 'Active', 21, '2024-11-02 05:16:56', '2025-02-05 13:03:39'),
(25, 'Apartment For Sale', 'Active', 3, '2024-11-02 05:17:19', '2025-02-06 10:09:13'),
(27, 'Apartment For Rent', 'Active', 3, '2024-11-02 05:17:58', '2025-02-06 10:09:38'),
(28, 'Apartment For Exchange', 'Active', 3, '2024-11-02 05:18:19', '2025-02-06 10:09:49'),
(29, 'Finance And Accounting', 'Active', 19, '2024-11-02 05:18:50', '2025-02-06 10:40:32'),
(30, 'Business Management', 'Active', 19, '2024-11-02 05:19:18', '2025-02-06 10:41:01'),
(31, 'Teaching And Education', 'Active', 19, '2024-11-02 05:19:51', '2025-02-06 10:41:32'),
(32, 'Marketing', 'Active', 19, '2024-11-02 05:20:15', '2025-02-06 10:42:04'),
(33, 'Retail And Consumer Goods', 'Active', 19, '2024-11-02 05:20:46', '2025-02-06 10:42:26'),
(34, 'Sales And Wholesale', 'Active', 19, '2024-11-02 05:21:13', '2025-02-06 10:42:48'),
(35, 'Office Work And Administration', 'Active', 19, '2024-11-02 05:21:45', '2025-02-06 10:43:07'),
(36, 'Advertisement', 'Active', 19, '2024-11-02 05:22:19', '2025-02-06 10:43:24'),
(37, 'Communication', 'Active', 19, '2024-11-02 05:22:47', '2025-02-06 10:43:41'),
(38, 'Engineering', 'Active', 19, '2024-11-02 05:23:06', '2025-02-06 10:44:39'),
(40, 'Information Technology And Computers', 'Active', 19, '2024-11-02 05:23:39', '2025-02-06 10:45:00'),
(41, 'Human Resources', 'Active', 19, '2024-11-02 05:24:04', '2025-02-06 10:45:23'),
(42, 'Public Services And Government', 'Active', 19, '2024-11-02 05:24:20', '2025-02-06 11:20:59'),
(43, 'Science', 'Active', 19, '2024-11-02 05:24:42', '2025-02-06 10:46:30'),
(44, 'Manufacturing', 'Active', 19, '2024-11-02 05:25:00', '2025-02-06 10:46:50'),
(45, 'Construction', 'Active', 19, '2024-11-02 05:25:31', '2025-02-06 10:47:29'),
(46, 'Agriculture And Farming', 'Active', 19, '2024-11-02 05:25:59', '2025-02-06 10:50:43'),
(47, 'Graphic Design', 'Active', 19, '2024-11-02 05:26:35', '2025-02-06 10:49:09'),
(48, 'Healthcare And Medical', 'Active', 19, '2024-11-02 05:26:59', '2025-02-06 10:49:31'),
(49, 'Purchasing', 'Active', 19, '2024-11-02 05:27:22', '2025-02-06 10:57:30'),
(50, 'Biotechnology', 'Active', 19, '2024-11-02 05:27:37', '2025-02-06 10:58:00'),
(51, 'Medicine And Pharmacy', 'Active', 19, '2024-11-02 05:28:03', '2025-02-06 10:58:23'),
(54, 'Insurance', 'Active', 19, '2024-11-02 05:28:30', '2025-02-06 10:58:48'),
(55, 'Legal', 'Active', 19, '2024-11-02 05:28:54', '2025-02-06 10:59:08'),
(56, 'Transport And Logistics', 'Active', 19, '2024-11-02 05:29:11', '2025-02-06 10:59:27'),
(57, 'Consulting', 'Active', 19, '2024-11-02 05:29:27', '2025-02-06 10:59:48'),
(58, 'Customer Service', 'Active', 19, '2024-11-02 05:29:50', '2025-02-06 11:00:08'),
(59, 'Leisure And Tourism', 'Active', 19, '2024-11-02 05:30:10', '2025-02-06 11:00:31'),
(60, 'Food And Restaurant', 'Active', 19, '2024-11-02 05:30:52', '2025-02-06 11:00:52'),
(61, 'Apartment To Share', 'Active', 3, '2024-11-02 06:19:01', '2025-02-06 10:12:54'),
(62, 'Room To Share', 'Active', 3, '2024-11-02 06:19:32', '2025-02-06 10:13:07'),
(63, 'Room Wanted', 'Active', 3, '2024-11-02 06:19:55', '2025-02-06 10:13:29'),
(64, 'Commercial and Business Real Estate For Sale', 'Active', 3, '2024-11-02 06:20:18', '2025-02-06 10:13:55'),
(65, 'Commercial and Business Real Estate For Rent', 'Active', 3, '2024-11-02 06:20:50', '2025-02-06 10:14:15'),
(66, 'Commercial and Business Real Estate For Exchange', 'Active', 3, '2024-11-02 06:21:08', '2025-02-06 10:14:47'),
(67, 'Commercial and Business Real Estate To Share', 'Active', 3, '2024-11-02 06:21:37', '2025-02-06 10:16:09'),
(68, 'Villas For Sale', 'Active', 3, '2024-11-02 06:22:05', '2025-02-06 10:16:39'),
(69, 'Villas For Rent', 'Active', 3, '2024-11-02 06:22:15', '2025-02-06 10:16:58'),
(70, 'Villas For Exchange', 'Active', 3, '2024-11-02 06:22:27', '2025-02-06 10:17:19'),
(71, 'Villas  To Share', 'Active', 3, '2024-11-02 06:22:53', '2025-02-06 10:18:35'),
(72, 'Land and Garden For Sale', 'Active', 3, '2024-11-02 06:23:09', '2025-02-06 10:19:00'),
(73, 'Land and Garden For Rent', 'Active', 3, '2024-11-02 06:23:22', '2025-02-06 10:19:16'),
(75, 'Land and Garden For Exchange', 'Active', 3, '2024-11-02 06:24:12', '2025-02-06 10:19:35'),
(76, 'Land and Garden  To Share', 'Active', 3, '2024-11-02 06:24:30', '2025-02-06 10:19:51'),
(77, 'Garages and Parking Spaces For Sale', 'Active', 3, '2024-11-02 06:24:48', '2025-02-10 06:53:38'),
(79, 'Garages and Parking Spaces For Rent', 'Active', 3, '2024-11-02 06:25:29', '2025-02-06 10:20:24'),
(80, 'Garages and Parking Spaces For Exchange', 'Active', 3, '2024-11-02 06:25:53', '2025-02-06 10:20:38'),
(81, 'Family Supplies', 'Active', 21, '2024-11-02 06:27:17', '2025-02-05 13:07:36'),
(82, 'School Supplies', 'Active', 21, '2024-11-02 06:27:35', '2025-02-05 13:08:05'),
(83, 'Kids Supplies', 'Active', 21, '2024-11-02 06:37:36', '2025-02-05 13:11:54'),
(84, 'Kids Accessories', 'Active', 21, '2024-11-02 06:38:01', '2025-02-05 13:12:16'),
(85, 'Kids Furniture', 'Active', 21, '2024-11-02 06:38:26', '2025-02-05 13:12:37'),
(86, 'Baby Tools And Equipment', 'Active', 21, '2024-11-02 06:38:43', '2025-02-05 13:13:04'),
(87, 'Baby Monitor And Camera', 'Active', 21, '2024-11-02 06:39:10', '2025-02-05 13:13:28'),
(88, 'Baby Carriers And Child Seats', 'Active', 21, '2024-11-02 06:39:28', '2025-02-05 13:13:56'),
(89, 'Kids Transport', 'Active', 21, '2024-11-02 06:39:46', '2025-02-05 13:14:22'),
(90, 'Baby Feeding Supplies', 'Active', 21, '2024-11-02 06:40:06', '2025-02-05 13:14:39'),
(91, 'Kids Clothes', 'Active', 21, '2024-11-02 06:40:24', '2025-02-05 13:15:04'),
(92, 'Kids Shoes', 'Active', 21, '2024-11-02 06:40:43', '2025-02-05 13:15:21'),
(94, 'Baby Bathing Supplies', 'Active', 21, '2024-11-02 06:41:30', '2025-02-05 13:15:38'),
(95, 'Baby Cosmetics', 'Active', 21, '2024-11-02 06:41:50', '2025-02-05 13:16:01'),
(96, 'Toys', 'Active', 21, '2024-11-02 06:42:08', '2025-02-05 13:16:18'),
(98, 'Baby Diaper', 'Active', 21, '2024-11-02 06:42:54', '2025-02-05 13:16:34'),
(99, 'Baby Stroller', 'Active', 21, '2024-11-02 06:43:15', '2025-02-05 13:16:52'),
(100, 'Baby Sitting Services', 'Active', 21, '2024-11-02 06:43:36', '2025-02-05 13:17:09'),
(101, 'Other Kids Products', 'Active', 21, '2024-11-02 06:44:00', '2025-02-05 13:17:25'),
(102, 'Kids Product Wanted', 'Active', 21, '2024-11-02 06:44:19', '2025-02-05 13:17:41'),
(103, 'General Producs', 'Active', 14, '2024-11-02 06:44:36', '2025-02-06 04:09:42'),
(104, 'Household Products', 'Active', 14, '2024-11-02 06:47:33', '2025-02-06 04:10:06'),
(105, 'Food And Drinks', 'Active', 14, '2024-11-02 06:48:05', '2025-02-06 04:10:25'),
(106, 'Agriculture Products', 'Active', 14, '2024-11-02 06:48:28', '2025-02-06 04:10:40'),
(107, 'Construction Materials', 'Active', 14, '2024-11-02 06:48:50', '2025-02-06 04:10:56'),
(108, 'Raw Materials And Materials', 'Active', 14, '2024-11-02 06:49:11', '2025-02-06 04:11:11'),
(110, 'Construction Tools', 'Active', 14, '2024-11-02 06:49:49', '2025-02-06 04:11:29'),
(112, 'Home Tools', 'Active', 14, '2024-11-02 06:51:20', '2025-02-06 04:11:47'),
(113, 'Office Products', 'Active', 14, '2024-11-02 06:52:00', '2025-02-06 04:12:19'),
(114, 'Office Equipment', 'Active', 14, '2024-11-02 06:52:31', '2025-02-06 04:12:35'),
(115, 'Luggage', 'Active', 14, '2024-11-02 06:52:51', '2025-02-06 04:12:48'),
(116, 'Textile Products', 'Active', 14, '2024-11-02 06:53:08', '2025-02-06 04:13:01'),
(117, 'Watches', 'Active', 14, '2024-11-02 06:53:25', '2025-02-06 04:13:18'),
(118, 'Jewelry', 'Active', 14, '2024-11-02 06:53:41', '2025-02-06 04:13:30'),
(119, 'Wedding Products', 'Active', 14, '2024-11-02 06:53:58', '2025-02-06 04:13:45'),
(120, 'New Year Decorations', 'Active', 14, '2024-11-02 06:54:15', '2025-02-06 04:14:01'),
(121, 'Antiques and Collectibles', 'Active', 14, '2024-11-02 06:55:21', '2025-02-06 04:14:17'),
(122, 'Souvenirs', 'Active', 14, '2024-11-02 06:55:43', '2025-02-06 04:14:40'),
(180, 'Garages and Parking Spaces To Share', 'Active', 3, '2024-11-02 08:34:21', '2025-02-06 10:24:04'),
(181, 'Other properties For Sale', 'Active', 3, '2024-11-02 08:34:50', '2025-02-06 10:24:42'),
(182, 'Other properties For Rent', 'Active', 3, '2024-11-02 08:35:09', '2025-02-06 10:25:11'),
(183, 'Other properties For Exchange', 'Active', 3, '2024-11-02 08:35:29', '2025-02-06 10:25:32'),
(184, 'Other properties To Share', 'Active', 3, '2024-11-02 08:36:48', '2025-02-06 10:25:51'),
(185, 'Daily Rentals', 'Active', 3, '2024-11-02 08:37:08', '2025-02-06 10:26:11'),
(186, 'Vacation and Holiday Rentals', 'Active', 3, '2024-11-02 08:37:22', '2025-02-06 10:26:29'),
(187, 'Transport Engine For Sale', 'Active', 13, '2024-11-02 08:37:34', '2025-02-13 06:03:57'),
(194, 'Real Estate', 'Active', 19, '2024-11-24 02:05:04', '2025-02-06 11:03:19'),
(195, 'Real Estate Wanted', 'Active', 3, '2024-11-24 02:06:32', '2025-02-06 10:28:47'),
(196, 'Arts', 'Active', 19, '2024-11-24 02:07:14', '2025-02-06 11:04:27'),
(197, 'Security And Safety', 'Active', 19, '2024-11-24 02:07:49', '2025-02-06 11:04:43'),
(198, 'Services', 'Active', 19, '2024-11-24 02:08:08', '2025-02-06 11:05:06'),
(199, 'Telecomunication', 'Active', 19, '2024-11-24 02:08:31', '2025-02-06 11:05:23'),
(200, 'Charity', 'Active', 19, '2024-11-24 02:08:54', '2025-02-06 11:05:48'),
(201, 'Travel Agencies', 'Active', 28, '2024-11-24 03:02:15', '2025-02-06 05:10:28'),
(202, 'Tours', 'Active', 28, '2024-11-24 03:02:34', '2025-02-06 05:11:21'),
(203, 'Cruise', 'Active', 28, '2024-11-24 03:03:00', '2025-02-06 05:11:56'),
(204, 'Hotels And Hostels', 'Active', 28, '2024-11-24 03:03:18', '2025-02-06 05:20:00'),
(205, 'Food And Drink', 'Active', 28, '2024-11-24 03:03:44', '2025-02-06 05:12:43'),
(206, 'Leisure Activities', 'Active', 28, '2024-11-24 03:04:38', '2025-02-06 05:13:03'),
(207, 'Travel And Event Services', 'Active', 28, '2024-11-24 03:08:29', '2025-02-06 05:13:28'),
(208, 'Travel Equipment', 'Active', 28, '2024-11-24 03:09:14', '2025-02-06 05:13:59'),
(209, 'Handmade And Crafts', 'Active', 14, '2024-11-24 04:40:15', '2025-02-06 04:14:55'),
(210, 'Books And Magazines', 'Active', 14, '2024-11-24 04:40:35', '2025-02-06 04:15:14'),
(211, 'Other Products And Goods', 'Active', 14, '2024-11-24 04:40:57', '2025-02-06 04:15:40'),
(212, 'Products and Goods Wanted', 'Active', 14, '2024-11-24 04:41:16', '2025-02-06 04:16:07'),
(213, 'Construction Equipment', 'Active', 26, '2024-11-24 04:41:37', '2025-02-06 04:20:31'),
(214, 'Food Processing Equipment', 'Active', 26, '2024-11-24 04:41:55', '2025-02-06 04:21:05'),
(215, 'Heavy Equipment', 'Active', 26, '2024-11-24 04:42:44', '2025-02-06 04:21:54'),
(217, 'Electrical Equipment', 'Active', 26, '2024-11-24 04:43:30', '2025-02-06 04:22:27'),
(218, 'Water Equipment', 'Active', 26, '2024-11-24 04:43:49', '2025-02-06 04:22:47'),
(219, 'Air Compressors', 'Active', 26, '2024-11-24 04:44:13', '2025-02-06 04:23:09'),
(220, 'Other Equipments', 'Active', 26, '2024-11-24 04:44:35', '2025-02-06 04:23:31'),
(221, 'Animals', 'Active', 19, '2024-11-24 06:52:15', '2025-02-06 11:06:02'),
(222, 'Customer Service And Call Center', 'Active', 19, '2024-11-24 06:52:44', '2025-02-06 11:06:26'),
(223, 'Delivery', 'Active', 19, '2024-11-24 06:53:05', '2025-02-06 11:06:47'),
(224, 'Entertainment', 'Active', 19, '2024-11-24 06:53:37', '2025-02-06 11:07:07'),
(225, 'Music', 'Active', 19, '2024-11-24 06:54:07', '2025-02-06 11:07:24'),
(226, 'Television', 'Active', 19, '2024-11-24 06:54:29', '2025-02-06 11:07:46'),
(227, 'Construction Tools And Equipment', 'Active', 16, '2024-11-25 01:15:58', '2025-02-06 09:55:50'),
(228, 'Industrial Machinery', 'Active', 16, '2024-11-25 01:16:20', '2025-02-06 09:56:11'),
(229, 'Furniture', 'Active', 16, '2024-11-25 01:16:44', '2025-02-06 09:56:27'),
(230, 'Electronics', 'Active', 16, '2024-11-25 01:17:04', '2025-02-06 09:56:49'),
(231, 'Cameras And Photography Equipment', 'Active', 16, '2024-11-25 01:17:24', '2025-02-06 09:57:07'),
(232, 'Wedding Related Items', 'Active', 16, '2024-11-25 01:17:50', '2025-02-06 09:57:28'),
(233, 'Sound Systems', 'Active', 16, '2024-11-25 01:18:07', '2025-02-06 09:57:49'),
(234, 'Specialized Clothing', 'Active', 16, '2024-11-25 01:18:34', '2025-02-06 09:58:11'),
(235, 'Costumes For Events', 'Active', 16, '2024-11-25 01:19:34', '2025-02-06 09:58:25'),
(236, 'Lighting For Events', 'Active', 16, '2024-11-25 01:19:57', '2025-02-06 09:58:46'),
(237, 'Home Electronics', 'Active', 17, '2024-11-25 01:23:35', '2025-02-05 11:34:18'),
(238, 'Home Appliances', 'Active', 17, '2024-11-25 01:23:55', '2025-02-05 11:34:44'),
(239, 'Educational Lessons', 'Active', 18, '2024-11-25 01:24:27', '2025-02-05 12:21:05'),
(240, 'Short Courses', 'Active', 18, '2024-11-25 01:25:06', '2025-02-05 12:20:05'),
(241, 'Preschool Eduction', 'Active', 18, '2024-11-25 01:25:26', '2025-02-05 12:21:34'),
(242, 'School Eduction', 'Active', 18, '2024-11-25 01:25:49', '2025-02-05 12:22:11'),
(243, 'Academic Eduction', 'Active', 18, '2024-11-25 01:26:12', '2025-02-05 12:22:46'),
(244, 'Language Courses', 'Active', 18, '2024-11-25 01:26:44', '2025-02-05 12:23:19'),
(245, 'Tutors', 'Active', 18, '2024-11-25 01:27:07', '2025-02-05 12:23:43'),
(246, 'Computers', 'Active', 17, '2024-11-25 01:27:18', '2025-02-05 11:35:07'),
(247, 'Printer And Scanner', 'Active', 17, '2024-11-25 01:27:44', '2025-02-05 11:35:53'),
(248, 'Computer Components', 'Active', 17, '2024-11-25 01:28:03', '2025-02-05 11:36:15'),
(249, 'Phones', 'Active', 17, '2024-11-25 01:28:20', '2025-02-05 11:54:52'),
(250, 'Foto And Video', 'Active', 17, '2024-11-25 01:28:41', '2025-02-05 11:37:14'),
(251, 'Games', 'Active', 17, '2024-11-25 01:28:58', '2025-02-05 11:37:34'),
(252, 'Gadgets And Devices', 'Active', 17, '2024-11-25 01:29:19', '2025-02-05 11:37:56'),
(253, 'Health And Beauty Electronics', 'Active', 17, '2024-11-25 01:29:44', '2025-02-05 11:38:22'),
(254, 'Baby And Kids Electronics', 'Active', 17, '2024-11-25 01:30:12', '2025-02-05 11:38:45'),
(255, 'Industrial Electronics', 'Active', 17, '2024-11-25 01:30:32', '2025-02-05 11:39:17'),
(257, 'Goods For Exchange', 'Active', 31, '2024-11-25 01:31:04', '2025-02-05 11:30:27'),
(258, 'Goods For Free', 'Active', 32, '2024-11-25 01:31:38', '2025-02-05 11:07:00'),
(259, 'Free Wanted', 'Active', 32, '2024-11-25 01:32:02', '2025-02-05 11:07:38'),
(260, 'Sport and Fitness Courses', 'Active', 18, '2024-11-25 01:32:32', '2025-02-05 12:24:20'),
(261, 'Sport Trainers', 'Active', 18, '2024-11-25 01:33:09', '2025-02-05 12:24:46'),
(262, 'IT And Computer Courses', 'Active', 18, '2024-11-25 01:33:31', '2025-02-05 12:25:29'),
(263, '.', 'Inactive', 18, '2024-11-25 01:33:51', '2025-02-07 12:35:23'),
(264, '.', 'Inactive', 18, '2024-11-25 01:34:18', '2025-02-07 12:29:55'),
(265, '.', 'Inactive', 18, '2024-11-25 01:34:45', '2025-02-07 12:31:31'),
(266, '.', 'Inactive', 18, '2024-11-25 01:35:04', '2025-02-07 12:31:48'),
(267, '.', 'Inactive', 18, '2024-11-25 01:35:30', '2025-02-07 12:32:30'),
(268, 'Robotics Courses', 'Active', 18, '2024-11-25 01:35:48', '2025-02-05 11:13:59'),
(269, 'Business Training Courses', 'Active', 18, '2024-11-25 01:36:11', '2025-02-05 11:14:17'),
(270, 'Psychology Courses', 'Active', 18, '2024-11-25 01:36:37', '2025-02-05 11:14:37'),
(271, 'Cooking And Baking Courses', 'Active', 18, '2024-11-25 01:37:13', '2025-02-05 11:15:02'),
(272, 'Medical and Health Eduction', 'Active', 18, '2024-11-25 01:37:32', '2025-02-05 12:27:04'),
(273, 'Art And Design Courses', 'Active', 18, '2024-11-25 01:37:53', '2025-02-05 12:28:37'),
(274, 'Exchange Wanted', 'Active', 31, '2025-01-23 20:12:08', '2025-02-05 11:30:44'),
(275, 'Equipment Repair And Services', 'Active', 26, '2025-01-23 20:13:29', '2025-02-06 04:27:43'),
(276, 'Equipment Wanted', 'Active', 26, '2025-01-23 20:13:48', '2025-02-06 04:28:07'),
(277, 'Other Rental Products', 'Active', 16, '2025-01-23 20:22:04', '2025-02-06 10:02:20'),
(278, 'Rentals Wanted', 'Active', 16, '2025-01-23 20:22:20', '2025-02-06 10:02:42'),
(280, 'Men\'s Clothing', 'Active', 24, '2025-01-29 12:43:29', '2025-02-06 11:36:25'),
(281, 'Software', 'Active', 17, '2025-01-29 14:19:44', '2025-02-05 11:54:23'),
(282, 'Music and Dance Classes', 'Active', 18, '2025-01-29 14:26:34', '2025-02-05 12:29:27'),
(283, 'Beauty Courses', 'Active', 18, '2025-01-29 14:26:49', '2025-02-05 12:30:41'),
(284, 'Construction Courses', 'Active', 18, '2025-01-29 14:43:28', '2025-02-05 12:32:30'),
(285, 'Driving Lessons And Instructors', 'Active', 18, '2025-01-29 14:44:08', '2025-02-05 12:33:18'),
(286, 'Special Education for Persons With Disability', 'Active', 18, '2025-01-29 14:50:08', '2025-02-05 12:34:22'),
(287, 'Other Lessons And Courses', 'Active', 18, '2025-01-29 14:50:27', '2025-02-05 12:35:04'),
(288, 'Pets', 'Active', 22, '2025-01-29 15:00:33', '2025-02-05 09:52:44'),
(289, 'Dogs', 'Active', 22, '2025-01-29 15:00:55', '2025-02-05 09:53:29'),
(290, 'Classes Wanted', 'Active', 18, '2025-01-29 15:04:07', '2025-02-05 12:36:30'),
(291, 'Men\'s Shoes', 'Active', 24, '2025-01-29 15:04:55', '2025-02-06 11:36:40'),
(292, 'Men\'s Accessories', 'Active', 24, '2025-01-29 15:05:28', '2025-02-06 11:36:56'),
(293, 'Women\'s Clothing', 'Active', 24, '2025-01-29 15:09:16', '2025-02-06 11:37:26'),
(294, 'Women\'s Shoes', 'Active', 24, '2025-01-29 15:09:57', '2025-02-06 11:37:50'),
(295, 'Cinema Tickets', 'Active', 27, '2025-01-29 15:22:29', '2025-02-06 05:27:36'),
(296, 'Concert Tickets', 'Active', 27, '2025-01-29 15:23:44', '2025-02-06 05:27:58'),
(297, 'Beauty Salon', 'Active', 25, '2025-01-29 15:26:04', '2025-02-05 11:00:37'),
(298, 'Cosmetology', 'Active', 25, '2025-01-29 15:26:56', '2025-01-29 15:26:56'),
(299, 'Theatre Tickets', 'Active', 27, '2025-01-29 15:31:04', '2025-02-06 05:28:31'),
(300, 'Sport Event Tickets', 'Active', 27, '2025-01-29 15:31:37', '2025-02-06 05:28:47'),
(301, 'Art Event Tickets', 'Active', 27, '2025-01-29 15:31:51', '2025-02-06 05:29:12'),
(302, 'Travel Products', 'Active', 28, '2025-01-29 15:35:25', '2025-02-06 05:18:33'),
(303, 'Other Travel And Leisure', 'Active', 28, '2025-01-29 15:37:12', '2025-02-06 05:18:48'),
(304, 'Travel And Leasure Wanted', 'Active', 28, '2025-01-29 15:37:33', '2025-02-06 05:19:04'),
(305, 'Zoo Tickets', 'Active', 27, '2025-01-29 15:37:50', '2025-02-06 05:30:57'),
(306, 'Train And Public Transport Tickets', 'Active', 27, '2025-01-29 15:46:27', '2025-02-06 05:33:24'),
(307, 'Other Tickets', 'Active', 27, '2025-01-29 15:46:52', '2025-02-06 05:33:44'),
(308, 'Ticket Wanted', 'Active', 27, '2025-01-29 15:47:19', '2025-02-06 05:32:03'),
(309, 'Writing And Editing', 'Active', 19, '2025-01-29 15:47:55', '2025-02-06 11:09:07'),
(310, 'Media And Digital', 'Active', 19, '2025-01-29 15:48:23', '2025-02-06 11:09:23'),
(311, 'Film and Video', 'Active', 19, '2025-01-29 15:50:03', '2025-02-06 11:10:08'),
(312, 'Energy', 'Active', 19, '2025-01-29 15:50:48', '2025-02-06 11:10:29'),
(313, 'Home Services', 'Active', 19, '2025-01-29 15:52:22', '2025-02-06 11:10:48'),
(314, 'Women\'s Accessories', 'Active', 24, '2025-01-29 16:02:40', '2025-02-06 11:33:58'),
(315, 'Boy\'s Clothing', 'Active', 24, '2025-01-29 16:02:55', '2025-02-06 11:34:16'),
(316, 'Cats', 'Active', 22, '2025-02-05 09:55:04', '2025-02-05 09:55:04'),
(317, 'Fish', 'Active', 22, '2025-02-05 09:55:27', '2025-02-05 09:55:27'),
(318, 'Birds', 'Active', 22, '2025-02-05 09:55:43', '2025-02-05 09:55:43'),
(319, 'Exotic Animals', 'Active', 22, '2025-02-05 09:55:59', '2025-02-05 09:55:59'),
(320, 'Small Animals', 'Active', 22, '2025-02-05 09:56:16', '2025-02-05 09:56:16'),
(321, 'Farm Animals', 'Active', 22, '2025-02-05 09:56:31', '2025-02-05 09:56:31'),
(322, 'Sheep', 'Active', 22, '2025-02-05 09:56:45', '2025-02-05 09:56:45'),
(323, 'Cows', 'Active', 22, '2025-02-05 09:56:58', '2025-02-05 09:56:58'),
(324, 'Horses', 'Active', 22, '2025-02-05 09:57:13', '2025-02-05 09:57:13'),
(325, 'Rabits', 'Active', 22, '2025-02-05 09:57:33', '2025-02-05 09:57:33'),
(326, 'Animal Food Products', 'Active', 22, '2025-02-05 09:57:47', '2025-02-05 09:57:47'),
(327, 'Animal Equipment', 'Active', 22, '2025-02-05 09:58:02', '2025-02-05 09:58:02'),
(328, 'Animal Supplies and Accessories', 'Active', 22, '2025-02-05 09:58:38', '2025-02-05 09:58:38'),
(329, 'Animal Services', 'Active', 22, '2025-02-05 09:58:54', '2025-02-05 09:58:54'),
(330, 'Animal Training', 'Active', 22, '2025-02-05 09:59:07', '2025-02-05 09:59:07'),
(331, 'Veterinary Services', 'Active', 22, '2025-02-05 09:59:26', '2025-02-05 09:59:26'),
(332, 'Other Animals', 'Active', 22, '2025-02-05 09:59:42', '2025-02-05 09:59:42'),
(333, 'Lost and Found Animals', 'Active', 22, '2025-02-05 10:00:04', '2025-02-05 10:00:04'),
(334, 'Animals For Free', 'Active', 22, '2025-02-05 10:00:18', '2025-02-05 10:00:18'),
(335, 'Animals Wanted', 'Active', 22, '2025-02-05 10:00:32', '2025-02-05 10:00:32'),
(336, 'Haircut And Hair Styling', 'Active', 25, '2025-02-05 11:01:38', '2025-02-05 11:01:38'),
(337, 'Perfume', 'Active', 25, '2025-02-05 11:02:20', '2025-02-10 07:01:12'),
(338, 'Skin Care Products', 'Active', 25, '2025-02-05 11:02:39', '2025-02-05 11:02:39'),
(339, 'Shaving And Hair Removal', 'Active', 25, '2025-02-05 11:02:57', '2025-02-05 11:02:57'),
(340, 'Manicure And Pedicure', 'Active', 25, '2025-02-05 11:03:12', '2025-02-05 11:03:12'),
(341, 'Sun Care And Tanning', 'Active', 25, '2025-02-05 11:03:50', '2025-02-05 11:03:50'),
(342, 'Make Up And Cosmetics', 'Active', 25, '2025-02-05 11:04:21', '2025-02-05 11:04:21'),
(343, 'Beauty Products', 'Active', 25, '2025-02-05 11:04:37', '2025-02-05 11:04:37'),
(344, 'Beuty and Cosmetic Electronics', 'Active', 25, '2025-02-05 11:04:53', '2025-02-05 11:04:53'),
(345, 'Other Beauty Products', 'Active', 25, '2025-02-05 11:05:08', '2025-02-05 11:05:08'),
(346, 'Beauty And Cosmetics Wanted', 'Active', 25, '2025-02-05 11:05:22', '2025-02-05 11:05:22'),
(347, 'Security Camera System', 'Active', 17, '2025-02-05 11:49:47', '2025-02-05 11:49:47'),
(348, 'Car Electronics', 'Active', 17, '2025-02-05 11:50:33', '2025-02-05 11:50:33'),
(349, 'Electronic Accessories and Spare Parts', 'Active', 17, '2025-02-05 11:50:48', '2025-02-05 11:50:48'),
(350, 'Electronic Repair Services', 'Active', 17, '2025-02-05 11:51:05', '2025-02-05 11:51:05'),
(351, 'Other Electronics', 'Active', 17, '2025-02-05 11:51:22', '2025-02-05 11:51:22'),
(352, 'Electronics Wanted', 'Active', 17, '2025-02-05 11:51:43', '2025-02-05 11:51:43'),
(353, 'Installation And Maintenance', 'Active', 19, '2025-02-06 11:11:58', '2025-02-06 11:11:58'),
(354, 'Training', 'Active', 19, '2025-02-06 11:12:14', '2025-02-06 11:12:14'),
(355, 'Car Service', 'Active', 19, '2025-02-06 11:12:35', '2025-02-06 11:12:35'),
(356, 'Hotel And Hospitality', 'Active', 19, '2025-02-06 11:13:00', '2025-02-06 11:13:00'),
(357, 'Gardening', 'Active', 19, '2025-02-06 11:13:31', '2025-02-06 11:13:31'),
(358, 'Events Management', 'Active', 19, '2025-02-06 11:14:49', '2025-02-06 11:14:49'),
(359, 'Fashion Design', 'Active', 19, '2025-02-06 11:15:04', '2025-02-06 11:15:04'),
(360, 'Beauty And Personal Styling', 'Active', 19, '2025-02-06 11:15:17', '2025-02-06 11:15:17'),
(361, 'Sport And Fitness', 'Active', 19, '2025-02-06 11:15:31', '2025-02-06 11:15:31'),
(362, 'Childcare', 'Active', 19, '2025-02-06 11:15:46', '2025-02-06 11:15:46'),
(363, 'Personal Care', 'Active', 19, '2025-02-06 11:16:03', '2025-02-06 11:16:03'),
(364, 'Elderly Care', 'Active', 19, '2025-02-06 11:16:28', '2025-02-06 11:16:28'),
(365, 'Housekeeping And Cleaning', 'Active', 19, '2025-02-06 11:16:41', '2025-02-06 11:16:41'),
(366, 'Manual Labor and General Labor', 'Active', 19, '2025-02-06 11:16:54', '2025-02-06 11:16:54'),
(367, 'Skilled Work', 'Active', 19, '2025-02-06 11:17:07', '2025-02-06 11:17:07'),
(368, 'Nonprofit Sector', 'Active', 19, '2025-02-06 11:17:23', '2025-02-06 11:17:23'),
(369, 'Part-Time Employment', 'Active', 19, '2025-02-06 11:17:37', '2025-02-06 11:17:37'),
(370, 'Other Jobs', 'Active', 19, '2025-02-06 11:17:51', '2025-02-06 11:17:51'),
(371, 'Job Wanted', 'Active', 19, '2025-02-06 11:18:03', '2025-02-06 11:18:03'),
(372, 'Boy\'s Shoes', 'Active', 24, '2025-02-06 11:38:53', '2025-02-06 11:38:53'),
(373, 'Boys\'s Accessories', 'Active', 24, '2025-02-06 11:39:18', '2025-02-06 11:39:18'),
(374, 'Girl\'s Clothing', 'Active', 24, '2025-02-06 11:39:36', '2025-02-06 11:39:36'),
(375, 'Girl\'s Shoes', 'Active', 24, '2025-02-06 11:39:52', '2025-02-06 11:39:52'),
(376, 'Girl\'s Accessories', 'Active', 24, '2025-02-06 11:40:10', '2025-02-06 11:40:10'),
(377, 'Specialty Clothing', 'Active', 24, '2025-02-06 11:40:25', '2025-02-06 11:40:25'),
(378, 'Specialty Shoes', 'Active', 24, '2025-02-06 11:40:40', '2025-02-06 11:40:40'),
(379, 'Specialty Accessories', 'Active', 24, '2025-02-06 11:41:01', '2025-02-06 11:41:01'),
(380, 'Home Clothing', 'Active', 24, '2025-02-06 11:41:13', '2025-02-06 11:41:13'),
(381, 'Present', 'Active', 24, '2025-02-06 11:41:26', '2025-02-06 11:41:26'),
(382, 'Bags And Handbags', 'Active', 24, '2025-02-06 11:41:46', '2025-02-06 11:41:46'),
(383, 'Watches', 'Active', 24, '2025-02-06 11:41:59', '2025-02-06 11:41:59'),
(384, 'Sunglasses', 'Active', 24, '2025-02-06 11:42:11', '2025-02-06 11:42:11'),
(385, 'Jewelry', 'Active', 24, '2025-02-06 11:42:36', '2025-02-06 11:42:36'),
(386, 'Luxury Items', 'Active', 24, '2025-02-06 11:42:48', '2025-02-06 11:44:46'),
(387, 'For Wedding', 'Active', 24, '2025-02-06 11:43:03', '2025-02-06 11:43:03'),
(388, 'Travel Luggage', 'Active', 24, '2025-02-06 11:43:16', '2025-02-06 11:43:16'),
(389, 'Other Clothes', 'Active', 24, '2025-02-06 11:43:29', '2025-02-06 11:43:29'),
(390, 'Clothes Wanted', 'Active', 24, '2025-02-06 11:43:42', '2025-02-06 11:43:42'),
(391, 'Home Decoration', 'Active', 20, '2025-02-06 11:51:07', '2025-02-06 11:51:07'),
(392, 'Home and Garden Furniture', 'Active', 20, '2025-02-06 11:51:20', '2025-02-06 11:51:20'),
(393, 'Household Items And Products', 'Active', 20, '2025-02-06 11:51:40', '2025-02-06 11:51:40'),
(394, 'Home and Garden Accessories', 'Active', 20, '2025-02-06 11:51:55', '2025-02-06 11:51:55'),
(395, 'Garden Landscaping Services', 'Active', 20, '2025-02-06 11:52:09', '2025-02-06 11:52:09'),
(396, 'Household and Garden Tools', 'Active', 20, '2025-02-06 11:52:23', '2025-02-06 11:52:23'),
(397, 'Home Textiles', 'Active', 20, '2025-02-06 11:52:37', '2025-02-06 11:52:37'),
(398, 'Bedding', 'Active', 20, '2025-02-06 11:52:49', '2025-02-06 11:52:49'),
(399, 'Home Lamps And Lights', 'Active', 20, '2025-02-06 11:53:02', '2025-02-06 11:53:02'),
(400, 'Dishes And Kitchenware', 'Active', 20, '2025-02-06 11:53:14', '2025-02-06 11:53:14'),
(401, 'House Plants And Seeds', 'Active', 20, '2025-02-06 11:53:27', '2025-02-06 11:53:27'),
(402, 'Garden Plants And Seeds', 'Active', 20, '2025-02-06 11:53:41', '2025-02-06 11:53:41'),
(403, 'Chandelier', 'Active', 20, '2025-02-06 11:53:54', '2025-02-06 11:53:54'),
(404, 'Carpet And Rug', 'Active', 20, '2025-02-06 11:54:06', '2025-02-06 11:54:06'),
(405, 'Wall And Table Clock', 'Active', 20, '2025-02-06 11:54:18', '2025-02-06 11:54:18'),
(406, 'Curtain', 'Active', 20, '2025-02-06 11:54:31', '2025-02-06 11:54:31'),
(407, 'Home Repair Services', 'Active', 20, '2025-02-06 11:54:42', '2025-02-06 11:54:42'),
(408, 'Home Construction Services', 'Active', 20, '2025-02-06 11:54:53', '2025-02-06 11:54:53'),
(409, 'Interior Design', 'Active', 20, '2025-02-06 11:55:05', '2025-02-06 11:55:05'),
(410, 'Interior Equipment', 'Active', 20, '2025-02-06 11:55:20', '2025-02-06 11:55:20'),
(411, 'Home Building Materials', 'Active', 20, '2025-02-06 11:55:33', '2025-02-06 11:55:33'),
(412, 'House Heating And Air Conditioning', 'Active', 20, '2025-02-06 11:55:51', '2025-02-06 11:55:51'),
(413, 'House Outdoor Pools And Spas', 'Active', 20, '2025-02-06 11:56:03', '2025-02-06 11:56:03'),
(414, 'Home Cleaning Services', 'Active', 20, '2025-02-06 11:56:18', '2025-02-06 11:56:18'),
(415, 'Home Cleaning Materials', 'Active', 20, '2025-02-06 11:56:31', '2025-02-06 11:56:31'),
(416, 'Other Household Goods', 'Active', 20, '2025-02-06 11:56:43', '2025-02-06 11:56:43'),
(417, 'Home Decoration Wanted', 'Active', 20, '2025-02-06 11:56:54', '2025-02-06 11:56:54'),
(418, 'Medical Services', 'Active', 23, '2025-02-06 11:59:29', '2025-02-06 11:59:29'),
(419, 'Hospital Services', 'Active', 23, '2025-02-06 11:59:44', '2025-02-06 11:59:44'),
(420, 'Doctors', 'Active', 23, '2025-02-06 12:00:00', '2025-02-06 12:00:00'),
(421, 'Nurses', 'Active', 23, '2025-02-06 12:00:23', '2025-02-06 12:04:23'),
(422, 'Vision And Eye Care', 'Active', 23, '2025-02-06 12:00:37', '2025-02-06 12:00:37'),
(423, 'Dental Care', 'Active', 23, '2025-02-06 12:00:53', '2025-02-06 12:00:53'),
(424, 'Mental Health', 'Active', 23, '2025-02-06 12:01:17', '2025-02-06 12:01:17'),
(425, 'Diet And Weight Loss', 'Active', 23, '2025-02-06 12:01:31', '2025-02-06 12:01:31'),
(426, 'Medical Products', 'Active', 23, '2025-02-06 12:01:47', '2025-02-06 12:01:47'),
(427, 'Vision Care Products', 'Active', 23, '2025-02-06 12:02:02', '2025-02-06 12:02:02'),
(428, 'Home Medical Care Assistant', 'Active', 23, '2025-02-06 12:02:16', '2025-02-06 12:02:16'),
(429, 'Other Healthcare', 'Active', 23, '2025-02-06 12:02:30', '2025-02-06 12:02:30'),
(430, 'Healthcare Wanted', 'Active', 23, '2025-02-06 12:02:41', '2025-02-06 12:02:41'),
(431, 'Artist And Musician', 'Active', 30, '2025-02-06 12:06:16', '2025-02-06 12:06:16'),
(432, 'Musical Instruments And Equipment', 'Active', 30, '2025-02-06 12:06:31', '2025-02-06 12:06:31'),
(433, 'Music Class', 'Active', 30, '2025-02-06 12:06:47', '2025-02-06 12:06:47'),
(434, 'Dance Class', 'Active', 30, '2025-02-06 12:07:02', '2025-02-06 12:07:02'),
(435, 'Musical Shows', 'Active', 30, '2025-02-06 12:07:14', '2025-02-06 12:07:14'),
(436, 'Other Music', 'Active', 30, '2025-02-06 12:07:27', '2025-02-06 12:07:27'),
(437, 'Music Wanted', 'Active', 30, '2025-02-06 12:07:41', '2025-02-06 12:07:41'),
(438, 'General Services', 'Active', 15, '2025-02-06 12:09:33', '2025-02-06 12:09:33'),
(439, 'Home Services', 'Active', 15, '2025-02-06 12:09:45', '2025-02-06 12:09:45'),
(440, 'Business Services', 'Active', 15, '2025-02-06 12:10:01', '2025-02-06 12:10:01'),
(441, 'Financial And Accounting Services', 'Active', 15, '2025-02-06 12:10:18', '2025-02-06 12:10:18'),
(442, 'Marketing And Advertisement Services', 'Active', 15, '2025-02-06 12:10:31', '2025-02-06 12:10:31'),
(443, 'Legal Services', 'Active', 15, '2025-02-06 12:10:44', '2025-02-06 12:10:44'),
(444, 'Creative Services', 'Active', 15, '2025-02-06 12:11:00', '2025-02-06 12:11:00'),
(445, 'Translation Services', 'Active', 15, '2025-02-06 12:11:11', '2025-02-06 12:11:11'),
(446, 'Agriculture and Farming Services', 'Active', 15, '2025-02-06 12:11:23', '2025-02-06 12:11:23'),
(447, 'Entertainment Services', 'Active', 15, '2025-02-06 12:11:39', '2025-02-06 12:11:39'),
(448, 'Food Delivery Services', 'Active', 15, '2025-02-06 12:11:52', '2025-02-06 12:11:52'),
(449, 'Catering Services For Events', 'Active', 15, '2025-02-06 12:12:09', '2025-02-06 12:12:09'),
(450, 'Event Organization Services', 'Active', 15, '2025-02-06 12:12:21', '2025-02-06 12:12:21'),
(451, 'Wedding Services', 'Active', 15, '2025-02-06 12:12:36', '2025-02-06 12:12:36'),
(452, 'Transportation Services', 'Active', 15, '2025-02-06 12:12:48', '2025-02-06 12:12:48'),
(453, 'Moving and Storage Services', 'Active', 15, '2025-02-06 12:13:01', '2025-02-06 12:13:01'),
(454, 'Professional Services', 'Active', 15, '2025-02-06 12:13:13', '2025-02-06 12:13:13'),
(455, 'Construction Services', 'Active', 15, '2025-02-06 12:13:26', '2025-02-06 12:13:26'),
(456, 'Home Improvement And Repair Services', 'Active', 15, '2025-02-06 12:13:40', '2025-02-06 12:13:40'),
(457, 'Equipment Installation Services', 'Active', 15, '2025-02-06 12:13:56', '2025-02-06 12:13:56'),
(458, 'Equipment Repair And Maintenance', 'Active', 15, '2025-02-06 12:14:15', '2025-02-06 12:14:15'),
(459, 'Cleaning Services', 'Active', 15, '2025-02-06 12:14:30', '2025-02-06 12:14:30'),
(460, 'Garbage Removal Services', 'Active', 15, '2025-02-06 12:14:43', '2025-02-06 12:14:43'),
(461, 'Disinfection Services', 'Active', 15, '2025-02-06 12:14:55', '2025-02-06 12:14:55'),
(462, 'Auto Washing And Detailing Services', 'Active', 15, '2025-02-06 12:15:09', '2025-02-06 12:15:09'),
(463, 'Labour And Manual Work', 'Active', 15, '2025-02-06 12:15:22', '2025-02-06 12:15:22'),
(464, 'Personal Care Services', 'Active', 15, '2025-02-06 12:15:36', '2025-02-06 12:15:36'),
(465, 'Other Services', 'Active', 15, '2025-02-06 12:15:53', '2025-02-06 12:15:53'),
(466, 'Services Wanted', 'Active', 15, '2025-02-06 12:16:07', '2025-02-06 12:16:07'),
(467, 'Football', 'Active', 29, '2025-02-06 12:22:49', '2025-02-06 12:22:49'),
(468, 'Tennis', 'Active', 29, '2025-02-06 12:23:05', '2025-02-06 12:23:05'),
(469, 'Table Tennis', 'Active', 29, '2025-02-06 12:23:33', '2025-02-06 12:23:33'),
(470, 'Swimming', 'Active', 29, '2025-02-06 12:23:46', '2025-02-06 12:23:46'),
(471, 'Basketball', 'Active', 29, '2025-02-06 12:23:59', '2025-02-06 12:23:59'),
(472, 'Volleyball', 'Active', 29, '2025-02-06 12:24:13', '2025-02-06 12:24:13'),
(473, 'Water Sports', 'Active', 29, '2025-02-06 12:24:26', '2025-02-06 12:24:26'),
(474, 'Hockey', 'Active', 29, '2025-02-06 12:24:40', '2025-02-06 12:24:40'),
(475, 'Hunting', 'Active', 29, '2025-02-06 12:24:53', '2025-02-06 12:24:53'),
(476, 'Bicycle', 'Active', 29, '2025-02-06 12:25:14', '2025-02-06 12:25:14'),
(477, 'Boxing', 'Active', 29, '2025-02-06 12:25:27', '2025-02-06 12:25:27'),
(478, 'Golf', 'Active', 29, '2025-02-06 12:25:39', '2025-02-06 12:25:39'),
(479, 'Fishing', 'Active', 29, '2025-02-06 12:26:04', '2025-02-06 12:26:04'),
(480, 'Ski', 'Active', 29, '2025-02-06 12:26:19', '2025-02-06 12:26:19'),
(481, 'Snowboard', 'Active', 29, '2025-02-06 12:26:32', '2025-02-06 12:26:32'),
(482, 'Camping And Hiking', 'Active', 29, '2025-02-06 12:27:10', '2025-02-06 12:27:10'),
(483, 'Billiards', 'Active', 29, '2025-02-06 12:27:24', '2025-02-06 12:27:24'),
(484, 'Bowling', 'Active', 29, '2025-02-06 12:27:36', '2025-02-06 12:27:36'),
(485, 'Skateboards And Scooters', 'Active', 29, '2025-02-06 12:27:55', '2025-02-06 12:27:55'),
(486, 'Fitness', 'Active', 29, '2025-02-06 12:28:08', '2025-02-06 12:28:08'),
(487, 'Yoga Classes', 'Active', 29, '2025-02-06 12:28:21', '2025-02-06 12:28:21'),
(488, 'Sport Products', 'Active', 29, '2025-02-06 12:28:39', '2025-02-06 12:28:39'),
(489, 'Sport Accessories', 'Active', 29, '2025-02-06 12:28:51', '2025-02-06 12:28:51'),
(490, 'Sport Facilities', 'Active', 29, '2025-02-06 12:29:03', '2025-02-06 12:29:03'),
(491, 'Sport Equipment', 'Active', 29, '2025-02-06 12:29:15', '2025-02-06 12:29:15'),
(492, 'Sport Equipment Services', 'Active', 29, '2025-02-06 12:29:31', '2025-02-06 12:29:31'),
(493, 'Other Sports', 'Active', 29, '2025-02-06 12:29:43', '2025-02-06 12:29:43'),
(494, 'Sport Wanted', 'Active', 29, '2025-02-06 12:29:56', '2025-02-06 12:29:56'),
(495, 'Car For Sale', 'Active', 13, '2025-02-06 12:37:05', '2025-02-06 12:37:05'),
(496, 'Car For Rent', 'Active', 13, '2025-02-06 12:37:18', '2025-02-06 12:37:18'),
(497, 'Car Spare Parts And Accessories', 'Active', 13, '2025-02-06 12:37:31', '2025-02-06 12:37:31'),
(498, 'Car Repair Services', 'Active', 13, '2025-02-06 12:37:44', '2025-02-06 12:37:44'),
(499, 'Motorcycle For Sale', 'Active', 13, '2025-02-06 12:37:57', '2025-02-06 12:37:57'),
(500, 'Motorcycle For Rent', 'Active', 13, '2025-02-06 12:38:10', '2025-02-06 12:38:10'),
(501, 'Motorcycle Spare Parts And Accessories', 'Active', 13, '2025-02-06 12:38:22', '2025-02-06 12:38:22'),
(502, 'Motorcycle Repair Services', 'Active', 13, '2025-02-06 12:38:38', '2025-02-06 12:38:38'),
(503, 'Electric Scooter For Sale', 'Active', 13, '2025-02-06 12:38:50', '2025-02-06 12:38:50'),
(504, 'Electric Scooter For Rent', 'Active', 13, '2025-02-06 12:39:01', '2025-02-06 12:39:01'),
(505, 'Electric Scooter Spare Parts And Accessories', 'Active', 13, '2025-02-06 12:39:14', '2025-02-06 12:39:14'),
(506, 'Electric Scooter Repair Services', 'Active', 13, '2025-02-06 12:39:25', '2025-02-06 12:39:25'),
(507, 'Bicycle For Sale', 'Active', 13, '2025-02-06 12:39:41', '2025-02-06 12:39:41'),
(508, 'Bicycle For Rent', 'Active', 13, '2025-02-06 12:39:54', '2025-02-06 12:39:54'),
(509, 'Bicycle Spare Parts And Accessories', 'Active', 13, '2025-02-06 12:40:06', '2025-02-06 12:40:06'),
(510, 'Bicycle Repair Services', 'Active', 13, '2025-02-06 12:40:17', '2025-02-06 12:40:17'),
(511, 'Boat And Water Transport For Sale', 'Active', 13, '2025-02-06 12:40:27', '2025-02-06 12:40:27'),
(512, 'Boat And Water Transport For Rent', 'Active', 13, '2025-02-06 12:40:37', '2025-02-06 12:40:37'),
(513, 'Boat And Water Transport Spare Parts And Accessories', 'Active', 13, '2025-02-06 12:40:50', '2025-02-06 12:40:50'),
(514, 'Boat And Water Transport Repair Services', 'Active', 13, '2025-02-06 12:41:01', '2025-02-06 12:41:01'),
(515, 'Bus and Passenger Car For Sale', 'Active', 13, '2025-02-06 12:41:16', '2025-02-06 12:41:16'),
(516, 'Bus and Passenger Car For Rent', 'Active', 13, '2025-02-06 12:41:27', '2025-02-06 12:41:27'),
(517, 'Bus and Passenger Car Spare Parts And Accessories', 'Active', 13, '2025-02-06 12:41:38', '2025-02-06 12:41:38'),
(518, 'Bus and Passenger Car Repair Services', 'Active', 13, '2025-02-06 12:41:51', '2025-02-06 12:41:51'),
(519, 'Commercial Vehicle For Sale', 'Active', 13, '2025-02-06 12:42:08', '2025-02-06 12:42:08'),
(520, 'Commercial Vehicle For Rent', 'Active', 13, '2025-02-06 12:42:22', '2025-02-06 12:42:22'),
(521, 'Commercial Vehicle Spare Parts And Accessories', 'Active', 13, '2025-02-06 12:42:33', '2025-02-06 12:42:33'),
(522, 'Commercial Vehicle Repair Services', 'Active', 13, '2025-02-06 12:42:45', '2025-02-06 12:42:45'),
(523, 'Truck For Sale', 'Active', 13, '2025-02-06 12:42:59', '2025-02-06 12:42:59'),
(524, 'Truck For Rent', 'Active', 13, '2025-02-06 12:43:10', '2025-02-06 12:43:10'),
(525, 'Truck Spare Parts And Accessories', 'Active', 13, '2025-02-06 12:43:21', '2025-02-06 12:43:21'),
(526, 'Truck Repair Services', 'Active', 13, '2025-02-06 12:43:33', '2025-02-06 12:43:33'),
(527, 'Trailer For Sale', 'Active', 13, '2025-02-06 12:43:52', '2025-02-06 12:43:52'),
(528, 'Trailer For Rent', 'Active', 13, '2025-02-06 12:44:02', '2025-02-06 12:44:02'),
(529, 'Trailer Spare Parts And Accessories', 'Active', 13, '2025-02-06 12:44:13', '2025-02-06 12:44:13'),
(530, 'Trailer Repair Services', 'Active', 13, '2025-02-06 12:44:24', '2025-02-06 12:44:24'),
(531, 'Construction Transport For Sale', 'Active', 13, '2025-02-06 12:44:37', '2025-02-06 12:44:37'),
(532, 'Construction Transport For Rent', 'Active', 13, '2025-02-06 12:44:48', '2025-02-06 12:44:48'),
(533, 'Construction Transport Parts And Accessories', 'Active', 13, '2025-02-06 12:44:58', '2025-02-06 12:44:58'),
(534, 'Construction Transport Repair Services', 'Active', 13, '2025-02-06 12:45:09', '2025-02-06 12:45:09'),
(535, 'Tractor and Agricultural Machinery For Sale', 'Active', 13, '2025-02-06 12:45:24', '2025-02-06 12:45:24'),
(536, 'Tractor and Agricultural Machinery For Rent', 'Active', 13, '2025-02-06 12:45:36', '2025-02-06 12:45:36'),
(537, 'Tractor and Agricultural Machinery Spare Parts And Accessories', 'Active', 13, '2025-02-06 12:45:48', '2025-02-06 12:45:48'),
(538, 'Tractor and Agricultural Machinery Repair Services', 'Active', 13, '2025-02-06 12:45:58', '2025-02-06 12:45:58'),
(539, 'Other Transports and Special Equipment For Sale', 'Active', 13, '2025-02-06 12:46:14', '2025-02-06 12:46:14'),
(540, 'Other Transports and Special Equipment For Rent', 'Active', 13, '2025-02-06 12:46:25', '2025-02-06 12:46:25'),
(541, 'Other Transports and Special Equipment Spare Parts And Accessories', 'Active', 13, '2025-02-06 12:46:36', '2025-02-06 12:46:36'),
(542, 'Other Transports and Special Equipment  Repair Services', 'Active', 13, '2025-02-06 12:46:48', '2025-02-06 12:46:48'),
(543, 'Other Vehicles For Sale', 'Active', 13, '2025-02-06 12:47:00', '2025-02-06 12:47:00'),
(544, 'Other Vehicles For Rent', 'Active', 13, '2025-02-06 12:47:12', '2025-02-06 12:47:12'),
(545, 'Other Vehicles Spare Parts And Accessories', 'Active', 13, '2025-02-06 12:47:24', '2025-02-06 12:47:24'),
(546, 'Other Vehicles Repair Services', 'Active', 13, '2025-02-06 12:47:36', '2025-02-06 12:47:36'),
(547, 'Transport Wanted', 'Active', 13, '2025-02-06 12:47:47', '2025-02-06 12:47:47');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `profile_img` varchar(255) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `mobile` varchar(255) NOT NULL,
  `otp` varchar(10) DEFAULT NULL,
  `otp_expires_at` timestamp NULL DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL,
  `role` int(11) NOT NULL DEFAULT 1,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `profile_image` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `profile_img`, `email`, `mobile`, `otp`, `otp_expires_at`, `email_verified_at`, `password`, `status`, `role`, `remember_token`, `created_at`, `updated_at`, `profile_image`) VALUES
(1, 'Zahra Jabeen', 'profile_images/23e675ee0869fb602d1602a37388d2f8.jpg', 'zahrajabeen@softexsolution.com', '+13162078882', NULL, NULL, NULL, '$2y$12$NRE6h.J2uFeLbjzieFJPd.TUglY0Wu6Pe1TfOUbwSKCcw2Hmag45S', 'active', 0, '4wJVFMGr7YASmi1eR4ch94Tyqq2DFRBxuLGacGhgQaZLeesY4hCn7vyAHjWU', '2024-10-22 05:22:09', '2025-01-10 14:04:25', NULL),
(3, 'Louiebyday', 'Profile-img/User/afbffcaaa2937b615456f875422895d71730591798.gif', 'b.u.cha.na.o.nmatt.@gmail.com', '234343232', '', '0000-00-00 00:00:00', NULL, '$2y$12$igqX0zGAcOk3DbTyT9Qcl.cxK1b95Mh4AfhXvKGeVbGZwESMDkcWS', 'active', 1, NULL, '2024-11-02 12:56:39', '2024-11-02 12:56:39', NULL),
(6, 'Bula dinor 000x buyngrab.com aN', NULL, 'mita.xebandilis@gmail.com', '87567487646', '', '0000-00-00 00:00:00', NULL, '$2y$12$iYpuZoCLV9rHljCJiw/KGu18xliOQuICpGRlUW8RLCiON802IyRGy', 'active', 1, NULL, '2024-11-11 15:54:29', '2024-11-11 15:54:29', NULL),
(7, 'Bula dinor 000x buyngrab.com Dz', NULL, 'mitaxebandilis@gmail.com', '5347674563798', '', '0000-00-00 00:00:00', NULL, '$2y$12$1ApO3h7YAR55U.xjxbfkHOiu8V4KUTRFD/lSwDYgaiwWyk4THs1ZK', 'active', 1, NULL, '2024-11-14 20:40:37', '2024-11-14 20:40:37', NULL),
(14, 'Louiebyday', 'Profile-img/User/dacff877d6a83043b2df70eb83d491e71732721672.gif', 'b.uch.an.a.onm.a.tt@gmail.com', '+9288135328319', '0', NULL, NULL, '$2y$12$7OBobEdebJWO548m0iLDk.zQwyhkv5CxYAbeVAdVwDiJuLuezEZ8.', 'active', 1, NULL, '2024-11-27 09:34:32', '2024-11-27 09:34:32', NULL),
(16, 'test', 'Profile-img/User/e5d6e6e0ed75e0564e79d664e60ff2121733520616.jfif', 'test123@gmail.com', '+92434343434', '0', NULL, NULL, '$2y$12$tGvEP//oNDfKepGhpTGBxeqPdgM6wsRuuXZlaicU0CzHUF/LboU/G', 'active', 1, NULL, '2024-12-06 16:30:17', '2024-12-06 16:30:17', NULL),
(18, 'JasonZes', 'Profile-img/User/27236c0b6128b19958a8b9312ae5223d1733784769.gif', 'maximo@apacheodyssey.com', '+9284318143512', '0', NULL, NULL, '$2y$12$epKT2q2oE8s5H8NclzsfHeSNrNiDBM0w1q4WRN3G6BQwtVRsLr5f2', 'active', 1, NULL, '2024-12-09 21:52:49', '2024-12-09 21:52:49', NULL),
(19, 'StevenNuabe', 'Profile-img/User/86dac641181b34a66b2f919a9ace26771733808878.gif', 'j.28.5.6.99.8@gmail.com', '+9289618531732', '0', NULL, NULL, '$2y$12$mpj8eEMoYYLxh8ZR7RD7JufgNNZTxottdnDpozsEp1TmR/db9Jyce', 'active', 1, NULL, '2024-12-10 04:34:38', '2024-12-10 04:34:38', NULL),
(20, 'muslima', 'profile_images/41a6a95b7077419358cc2c4254ff9bfe.PNG', 'kamolovamuslima874@gmail.com', '+928721475', NULL, NULL, NULL, '$2y$12$H4ioQmz3yPHfJTbc7vSJBupLbEJgbp2dHrgVvRTPUmly0enliJE76', 'active', 1, NULL, '2024-12-10 16:43:58', '2025-02-09 10:07:41', NULL),
(21, 'Martingew', 'Profile-img/User/4c4116c9a02297ff4ce7adfbe9c948231734410195.gif', 'j.9.7.842590@gmail.com', '+99881393929996', '0', NULL, NULL, '$2y$12$GgMJqDW1RLnZRomeFC4zgOkPqjGH83VmielhRwSoQIFl8QxArKnL6', 'active', 1, NULL, '2024-12-17 03:36:36', '2024-12-17 03:36:36', NULL),
(22, 'kamola', 'Profile-img/User/de64d1f8468279d9e503706aaee9f3401734455844.png', 'alijonovakamola2002@gmail.com', '+998935518060', '0', NULL, NULL, '$2y$12$eCq1itvVACXjTTIhNZusJOIMSqjJC9XM0Vj04CgrKJhjnMnj7VH62', 'active', 1, NULL, '2024-12-17 16:17:24', '2024-12-17 16:17:24', NULL),
(23, 'bobur', 'Profile-img/User/1a0cf5cb1fe163a520624b170c8a4aec1734456010.png', 'oyshamustakova@gmail.com', '+998933808060', '0', NULL, NULL, '$2y$12$Wmq/KHcKTDM5BHxb0ROl.e1MZBtDwEY3aCgn5Om9oPd5rAYjfJI8y', 'active', 1, NULL, '2024-12-17 16:20:10', '2024-12-17 16:20:10', NULL),
(24, 'Kamola', 'Profile-img/User/29ca699563d7c7583439f45ac38ef3021734456351.png', 'kamolaalijonova2002@gmail.com', '+998938738060', '0', NULL, NULL, '$2y$12$KT3E8ET3UM42dVoPaLD.eu2CM5TQ/fgPF/jvm5G4Z/q8w7aCPPp62', 'active', 1, NULL, '2024-12-17 16:25:51', '2024-12-17 16:25:51', NULL),
(25, 'nurillo', NULL, 'mahmudovnurillo0@gmail.com', '+998998572532', '0', NULL, NULL, '$2y$12$9W4e90e3leKN3QbttMBD9O4khPsKabnUcBYyLGVzd5XzqW8Y6zs4i', 'active', 1, NULL, '2024-12-18 18:10:23', '2024-12-18 18:10:23', NULL),
(26, 'muhayyo', NULL, 'muhayyomaxmudova35@gmail.com', '+998945171785', '0', NULL, NULL, '$2y$12$u3vJun8IlBpDnl1A9J104ezkjuLd30Dnw5WwD7SgrmXCAwYuDZiG6', 'active', 1, NULL, '2024-12-19 14:24:22', '2024-12-19 14:24:22', NULL),
(30, 'FrancisCeack', 'Profile-img/User/dabf69513c824a59891451a5aab8862d1735219737.gif', 'sa.mmym.a.nn.97.6@gmail.com', '+99885556672156', '0', NULL, NULL, '$2y$12$WCrbyqFRs84eb904cg6uGeOlQxsZnXACz7M2Vk/H7M/Hf.TzL6vzu', 'active', 1, NULL, '2024-12-26 12:28:57', '2024-12-26 12:28:57', NULL),
(32, 'Raymondavela', 'Profile-img/User/845605f8d1e6e1e6b3618d9f68090b3d1735332994.gif', 'rio@rockstarseo.net', '+99884282384449', '0', NULL, NULL, '$2y$12$MA/KFG43kzh82zC2T8rFSeadXDkQkO7EPLCHYorX2tvNX1GWCCOFq', 'active', 1, NULL, '2024-12-27 19:56:34', '2024-12-27 19:56:34', NULL),
(33, 'Zahra Jabeen', 'Profile-img/User/03e3b53eae081148cfb1084fc7585f9e1735650660.jpg', 'zahrajabeen.mriaz@gmail.com', '+998997232532', NULL, NULL, NULL, '$2y$12$1UDlq091PdOqkaZh.Vabj./lztNxt9AhQXlxedJJas5qhv/OaZofW', 'active', 1, NULL, '2024-12-31 12:11:01', '2024-12-31 17:12:12', NULL),
(34, 'Shaxnoza', NULL, 'shaxnozamaxmudova5532@gmail.com', '+998997905532', '51878', '2024-12-31 12:46:56', NULL, '$2y$12$Q3VMY0Miw2LPKH4yTsyni.3nih79m4SeoMaeYtXfSLiihJE3Qjh9S', 'active', 1, NULL, '2024-12-31 12:44:32', '2024-12-31 12:44:56', NULL),
(35, 'StevenNuabe', 'Profile-img/User/445f3cb88d0ef2b9dfa5975bf3c756ca1735709962.gif', 'j.2.8.56.99.8@gmail.com', '+99885787733364', '0', NULL, NULL, '$2y$12$mjKo/rzgrBy5dAKn8m6dIOjEdIGDbFmaCqFIxJWYCCXDOzAWBT3ka', 'active', 1, NULL, '2025-01-01 04:39:22', '2025-01-01 04:39:22', NULL),
(36, 'LindaBal', 'Profile-img/User/181ad5bce71e1548108e6b538f9a03fe1735974587.gif', 'ree.d.2.51.6.7@gmail.com', '+99884166775821', '0', NULL, NULL, '$2y$12$n92caQrs.81FiSxv7wFow.cJMqE8gZryFEfOH8IQJIvroUQ6BFDue', 'active', 1, NULL, '2025-01-04 06:09:47', '2025-01-04 06:09:47', NULL),
(37, 'Sherbek', NULL, 'sherbek_i@hotmail.com', '+998900416040', NULL, NULL, NULL, '$2y$12$2q1UEMWvfigoHrPvAMUCn.VFGqM7LFFhrGXaMAW9sAYNNruzJrCX.', 'active', 1, NULL, '2025-01-04 07:55:35', '2025-01-04 07:57:30', NULL),
(38, 'Sandranok', 'Profile-img/User/d56b3b16b44315e6a4ed90a80e77bbcf1736067944.gif', 'da.v.i.dli.ne.sm.a.n@gmail.com', '+99881387369729', '0', NULL, NULL, '$2y$12$Z.KkKsi43IM4egoJlW48meKTkpGg6eCksX8XRlpXkATA45FqWnVDW', 'active', 1, NULL, '2025-01-05 08:05:44', '2025-01-05 08:05:44', NULL),
(39, 'RonaldAbict', 'Profile-img/User/833baf092033fe4e8dcba60ca46fbf7b1736121149.gif', 'd.a.n.nyda.ni.el.s.00.07@gmail.com', '+99883332951524', '0', NULL, NULL, '$2y$12$yXpogzHFlahCO4A.Tmzmke4whTZjy2FQ53aha/H/iRCRSRlsjmFgS', 'active', 1, NULL, '2025-01-05 22:52:29', '2025-01-05 22:52:29', NULL),
(46, 'Muslima Kamolova', 'profile_images/3830b68a38f5aa10975386b3c5070884.jpg', 'MuslimaKamolova@softexsolution.com', '+998997235532', '0', NULL, NULL, '$2y$12$si6wJ7q7h9rbpTrEiTj1huElclIzuNaGY82e889zNjG4oOmGjjxMS', 'active', 0, 'cDXSS2EzVfdhXUHO4SVaAVKel6ex7YRvaHnhasnqeI4DvIkfh5rla646hHyn', '2025-01-07 10:24:24', '2025-01-07 10:24:41', NULL),
(50, 'Sherbek Isakulov', NULL, 'SherbekIsakulov@softexsolution.com', '900416040', '0', NULL, NULL, '$2y$12$iUHjFndRFYUWbJJmeE.E9.vodBDOSy7Aypjv.UGEI1kbjz/.VF1zi', 'active', 0, 'TRtHR7lhm3a4skDvJOTtdh9XCvNQku7E7ThAN0hLWEs2vy47b0gI9M4FjN4j', '2025-01-08 04:39:49', '2025-01-08 04:39:49', NULL),
(51, 'Look nice to ***000 buyngrab.com JS', NULL, 'mitaxebandili.s@gmail.com', '+99881325415838', '0', NULL, NULL, '$2y$12$/fMdcXtmGcSn0GIHTSOsMulKDB8MLkDYwVhVXxiCEQKiwD64L2kBq', 'active', 1, NULL, '2025-01-10 11:24:34', '2025-01-10 11:24:34', NULL),
(52, 'Anya90mi', NULL, '90@dianabykiris.fun', '+99885752622598', '0', NULL, NULL, '$2y$12$Qc6jgDUWNkF1JRIKsXzyceVQPJBWWy36JElTQQ.m4c.0JXJCrytWO', 'active', 1, NULL, '2025-01-12 12:11:21', '2025-01-12 12:11:21', NULL),
(53, 'Louiebyday', 'Profile-img/User/22c5f44b0f2a8ce1166f0764d08be0621736704897.gif', 'bu.c.h.ana.onmatt@gmail.com', '+99883282217392', '0', NULL, NULL, '$2y$12$z7kK2c0ChUgGuSrlxnI33eHKUfI85qw67qF5kenaUQHiUd9Ix83hu', 'active', 1, NULL, '2025-01-12 17:01:37', '2025-01-12 17:01:37', NULL),
(54, 'Karenchaws', 'Profile-img/User/2fd437253afa8f7b7f5889d5055ddf601737871541.gif', 'j.a.mesw.oodsi.i.i.iv@gmail.com', '+99884421353414', '0', NULL, NULL, '$2y$12$cWv16w6V2u7Pk1bA5sSpyeL.oxbgKeUmta7SKlpbmyYJuFcRJdaN6', 'active', 1, NULL, '2025-01-26 05:05:41', '2025-01-26 05:05:41', NULL),
(55, 'Edwinhooxy', 'Profile-img/User/7e03098f30f85b0737633e2a563a19a81738814109.gif', 'ry.ang.oo.se.m.a.n.2@gmail.com', '+99889122534727', '0', NULL, NULL, '$2y$12$JwNtOvlNRh8RosL5jJ2.4eNW6Ox6AO8zCaVPAQeCXRpUMGJYGZp16', 'active', 1, NULL, '2025-02-06 02:55:09', '2025-02-06 02:55:09', NULL),
(56, '97fahmidanisha@gmail.com', 'Profile-img/User/e2d74d71d52d8d73abf9337de430405f1738866770.jpeg', '97fahmidanisha@gmail.com', '+9981988474842', NULL, NULL, NULL, '$2y$12$vHSpka7Z4YgsBVZiF3Y8cumEt4KqreVCpjRu5xFpbLlDYpMNpbpdG', 'active', 1, NULL, '2025-02-06 17:32:50', '2025-02-08 12:13:22', NULL),
(57, 'Arturovom', NULL, 'jonathancberman@gmail.com', '+99882128979951', '0', NULL, NULL, '$2y$12$d8OLZ8lEJ4VtEdrQSK3itOhLwRjz6hyVoXxZQjwapJOnjfKknLlZC', 'active', 1, NULL, '2025-02-08 13:51:07', '2025-02-08 13:51:07', NULL),
(58, 'RonaldAbict', 'Profile-img/User/42c9a306460cc4140a3b100831c4b6841739129948.gif', 'justine@apacheodyssey.com', '+99887391996686', '0', NULL, NULL, '$2y$12$KKwmjoxodbvgAhZI5qOAYOZCDVGLejMGtQLSUsj0CMZO0FTjiuDO6', 'active', 1, NULL, '2025-02-09 18:39:13', '2025-02-09 18:39:13', NULL),
(59, 'MyName', NULL, 'mwcxrwfj@do-not-respond.me', '+998John', '0', NULL, NULL, '$2y$12$fNmJVnzYqOb.gqyCOc6j/uVxOvrBtRDu1g1lkc1w8VVtHM41ZLlMW', 'active', 1, NULL, '2025-02-12 20:52:27', '2025-02-12 20:52:27', NULL),
(60, 'Yasir Ali', NULL, 'YasirAli@softexsolution.com', '03992877111112', '0', NULL, NULL, '$2y$12$n8kITbawL24JKqwV6sA7GeFXf2olF/T25cdasMLy2E9JwTDg93Ste', 'active', 0, '427LdHhpFDFRyYPwm8IAgKLJWYXepO4p6Hg9k1SoIlI34a9UlmK1mlKMXW8D', '2025-02-21 06:49:07', '2025-02-21 06:49:07', NULL),
(61, 'Yasir Ali', NULL, '1234@gmail.com', '03020044320', '0', NULL, NULL, '$2y$12$YrtrGK9JCt1GvLWgsdNrJO6DB12aJ0DQs.xJQtdr0TH4clLRyKOD2', 'active', 0, 'IZgQ5mlDeHQvet514n5tPjZCLd6UMygWXY7qE0lpShpKCcvkFjsQL2fhLN1h', '2025-02-21 20:35:28', '2025-02-21 20:35:28', NULL),
(62, 'Yasir Ali', NULL, 'realfacts045@gmail.com', '+9983020044320', '0', NULL, NULL, '$2y$12$01qIg.BqN4.Gc.VCCMjN0OAptNU5AB/uDPS1UeoZiB/kj9VuFqrzm', 'active', 1, NULL, '2025-02-25 22:53:54', '2025-02-25 22:53:54', NULL);

--
-- Indexes for dumped tables
--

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
-- Indexes for table `cities`
--
ALTER TABLE `cities`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cities_state_id_foreign` (`state_id`);

--
-- Indexes for table `confirm_delete_lists`
--
ALTER TABLE `confirm_delete_lists`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contact_messages`
--
ALTER TABLE `contact_messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `districts`
--
ALTER TABLE `districts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `districts_state_id_foreign` (`state_id`),
  ADD KEY `districts_city_id_foreign` (`city_id`);

--
-- Indexes for table `email_subscriptions`
--
ALTER TABLE `email_subscriptions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email_subscriptions_email_unique` (`email`);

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
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `products_state_id_foreign` (`state_id`),
  ADD KEY `products_city_id_foreign` (`city_id`),
  ADD KEY `products_district_id_foreign` (`district_id`),
  ADD KEY `products_sub_category_id_foreign` (`sub_category_id`),
  ADD KEY `products_product_categories_id_foreign` (`product_categories_id`),
  ADD KEY `products_user_id_foreign` (`user_id`);

--
-- Indexes for table `product_categories`
--
ALTER TABLE `product_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `reject_messages`
--
ALTER TABLE `reject_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `reject_messages_product_id_foreign` (`product_id`),
  ADD KEY `reject_messages_user_id_foreign` (`user_id`);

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
-- Indexes for table `states`
--
ALTER TABLE `states`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sub_product_categories`
--
ALTER TABLE `sub_product_categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sub_product_categories_category_id_foreign` (`category_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `users_mobile_unique` (`mobile`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cities`
--
ALTER TABLE `cities`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=234;

--
-- AUTO_INCREMENT for table `confirm_delete_lists`
--
ALTER TABLE `confirm_delete_lists`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `contact_messages`
--
ALTER TABLE `contact_messages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `districts`
--
ALTER TABLE `districts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `email_subscriptions`
--
ALTER TABLE `email_subscriptions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=81;

--
-- AUTO_INCREMENT for table `product_categories`
--
ALTER TABLE `product_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `reject_messages`
--
ALTER TABLE `reject_messages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `states`
--
ALTER TABLE `states`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `sub_product_categories`
--
ALTER TABLE `sub_product_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=548;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=63;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `cities`
--
ALTER TABLE `cities`
  ADD CONSTRAINT `cities_state_id_foreign` FOREIGN KEY (`state_id`) REFERENCES `states` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `districts`
--
ALTER TABLE `districts`
  ADD CONSTRAINT `districts_city_id_foreign` FOREIGN KEY (`city_id`) REFERENCES `cities` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `districts_state_id_foreign` FOREIGN KEY (`state_id`) REFERENCES `states` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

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
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_city_id_foreign` FOREIGN KEY (`city_id`) REFERENCES `cities` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `products_district_id_foreign` FOREIGN KEY (`district_id`) REFERENCES `districts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `products_product_categories_id_foreign` FOREIGN KEY (`product_categories_id`) REFERENCES `product_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `products_state_id_foreign` FOREIGN KEY (`state_id`) REFERENCES `states` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `products_sub_category_id_foreign` FOREIGN KEY (`sub_category_id`) REFERENCES `sub_product_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `products_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `reject_messages`
--
ALTER TABLE `reject_messages`
  ADD CONSTRAINT `reject_messages_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `reject_messages_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `sub_product_categories`
--
ALTER TABLE `sub_product_categories`
  ADD CONSTRAINT `sub_product_categories_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `product_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
--
-- Database: `laravel`
--
CREATE DATABASE IF NOT EXISTS `laravel` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `laravel`;

-- --------------------------------------------------------

--
-- Table structure for table `cities`
--

CREATE TABLE `cities` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `state_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cities`
--

INSERT INTO `cities` (`id`, `name`, `state_id`, `created_at`, `updated_at`) VALUES
(1, 'Tashkent City', 1, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(2, 'Chirchiq', 1, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(3, 'Angren', 1, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(4, 'Bekabad', 1, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(5, 'Samarkand City', 2, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(6, 'Shahrisabz', 2, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(7, 'Kattakurgan', 2, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(8, 'Bukhara City', 3, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(9, 'Gijduvan', 3, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(10, 'Kogon', 3, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(11, 'Fergana City', 5, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(12, 'Kokand', 5, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(13, 'Margilan', 5, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(14, 'Andijan City', 6, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(15, 'Asaka', 6, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(16, 'Khanabad', 6, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(17, 'Namangan City', 4, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(18, 'Chust', 4, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(19, 'Pap', 4, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(20, 'Urgench', 7, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(21, 'Khiva', 7, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(22, 'Pitnak', 7, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(23, 'Navoiy City', 8, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(24, 'Zarafshon', 8, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(25, 'Karmana', 8, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(26, 'Termez', 9, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(27, 'Denau', 9, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(28, 'Sherobod', 9, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(29, 'Jizzakh City', 10, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(30, 'Dustlik', 10, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(31, 'Gagarin', 10, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(32, 'Qarshi', 11, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(33, 'Shahrisabz', 11, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(34, 'Kitob', 11, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(35, 'Gulistan', 12, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(36, 'Shirin', 12, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(37, 'Yangiyer', 12, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(38, 'Nukus', 13, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(39, 'Mo‘ynoq', 13, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(40, 'Beruniy', 13, '2025-02-25 14:09:46', '2025-02-25 14:09:46');

-- --------------------------------------------------------

--
-- Table structure for table `districts`
--

CREATE TABLE `districts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `city_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `districts`
--

INSERT INTO `districts` (`id`, `name`, `city_id`, `created_at`, `updated_at`) VALUES
(1, 'Mirzo-Ulugbek', 1, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(2, 'Chilonzor', 1, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(3, 'Shaykhontohur', 1, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(4, 'Sergeli', 1, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(5, 'Uchtepa', 1, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(6, 'Payariq', 5, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(7, 'Narpay', 5, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(8, 'Ishtikhon', 5, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(9, 'Bulungur', 5, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(10, 'Urgut', 5, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(11, 'Vobkent', 8, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(12, 'Jondor', 8, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(13, 'Romitan', 8, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(14, 'Peshku', 8, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(15, 'Olot', 8, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(16, 'Quva', 11, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(17, 'Dangara', 11, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(18, 'Oltiariq', 11, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(19, 'Bagdod', 11, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(20, 'Uchkuprik', 11, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(21, 'Pakhtaabad', 14, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(22, 'Buloqboshi', 14, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(23, 'Izboskan', 14, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(24, 'Baliqchi', 14, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(25, 'Kosonsoy', 17, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(26, 'Uychi', 17, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(27, 'Norin', 17, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(28, 'Mingbuloq', 17, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(29, 'Yangikurgan', 17, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(30, 'Shovot', 20, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(31, 'Yangibazar', 20, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(32, 'Gurlan', 20, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(33, 'Bogot', 20, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(34, 'Kushkupir', 20, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(35, 'Kyzyltepa', 23, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(36, 'Navbahor', 23, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(37, 'Tomdi', 23, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(38, 'Uchkuduk', 23, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(39, 'Konimekh', 23, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(40, 'Muzrabot', 26, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(41, 'Sariosiyo', 26, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(42, 'Uzun', 26, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(43, 'Shurchi', 26, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(44, 'Bandikhan', 26, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(45, 'Zafarobod', 29, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(46, 'Zarbdor', 29, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(47, 'Arnasoy', 29, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(48, 'Mirzachul', 29, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(49, 'Gallaorol', 29, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(50, 'Nishon', 32, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(51, 'Kasbi', 32, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(52, 'Guzar', 32, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(53, 'Dehkanabad', 32, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(54, 'Kamashi', 32, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(55, 'Saykhunabad', 35, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(56, 'Sardoba', 35, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(57, 'Boyovut', 35, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(58, 'Oqoltin', 35, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(59, 'Mirzaobod', 35, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(60, 'Kungrad', 38, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(61, 'Ellikqala', 38, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(62, 'Turtkul', 38, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(63, 'Chimbay', 38, '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(64, 'Amudaryo', 38, '2025-02-25 14:09:46', '2025-02-25 14:09:46');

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
(47, '2014_10_12_000000_create_users_table', 1),
(48, '2014_10_12_100000_create_password_resets_table', 1),
(49, '2019_08_19_000000_create_failed_jobs_table', 1),
(50, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(51, '2025_02_24_192429_create_states_table', 1),
(52, '2025_02_24_192505_create_cities_table', 1),
(53, '2025_02_24_192528_create_districts_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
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
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `states`
--

CREATE TABLE `states` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `states`
--

INSERT INTO `states` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Tashkent', '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(2, 'Samarkand', '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(3, 'Bukhara', '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(4, 'Namangan', '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(5, 'Fergana', '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(6, 'Andijan', '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(7, 'Khorezm', '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(8, 'Navoiy', '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(9, 'Surxondaryo', '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(10, 'Jizzakh', '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(11, 'Kashkadarya', '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(12, 'Sirdaryo', '2025-02-25 14:09:46', '2025-02-25 14:09:46'),
(13, 'Karakalpakstan', '2025-02-25 14:09:46', '2025-02-25 14:09:46');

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
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Yasir Ali', '1234@gmail.com', NULL, '$2y$10$i74xBz6tccuYq4EkFvHqAewboJhE1MWMT9euN6dLJuHGRyCjxWske', NULL, '2025-02-25 18:05:52', '2025-02-25 18:05:52');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cities`
--
ALTER TABLE `cities`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cities_state_id_foreign` (`state_id`);

--
-- Indexes for table `districts`
--
ALTER TABLE `districts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `districts_city_id_foreign` (`city_id`);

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
-- Indexes for table `states`
--
ALTER TABLE `states`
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
-- AUTO_INCREMENT for table `cities`
--
ALTER TABLE `cities`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `districts`
--
ALTER TABLE `districts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=54;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `states`
--
ALTER TABLE `states`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `cities`
--
ALTER TABLE `cities`
  ADD CONSTRAINT `cities_state_id_foreign` FOREIGN KEY (`state_id`) REFERENCES `states` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `districts`
--
ALTER TABLE `districts`
  ADD CONSTRAINT `districts_city_id_foreign` FOREIGN KEY (`city_id`) REFERENCES `cities` (`id`) ON DELETE CASCADE;
--
-- Database: `onalovibes`
--
CREATE DATABASE IF NOT EXISTS `onalovibes` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `onalovibes`;

-- --------------------------------------------------------

--
-- Table structure for table `blogs`
--

CREATE TABLE `blogs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category` varchar(255) NOT NULL,
  `date` date NOT NULL,
  `title` varchar(255) NOT NULL,
  `author` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
-- Table structure for table `contacts`
--

CREATE TABLE `contacts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `website` varchar(255) DEFAULT NULL,
  `message` text NOT NULL,
  `reply` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `contacts`
--

INSERT INTO `contacts` (`id`, `name`, `email`, `website`, `message`, `reply`, `created_at`, `updated_at`) VALUES
(16, 'Yasir Ali', '1234@gmail.com', 'https://onalomedia.com/', 'hello', 'hello how are you', '2025-03-26 17:49:42', '2025-03-26 21:37:33'),
(17, 'Yasir Ali', '1234@gmail.com', 'https://onalomedia.com/', 'hi', NULL, '2025-03-26 17:50:48', '2025-03-26 17:50:48'),
(18, 'Yasir Ali', '1234@gmail.com', 'https://onalomedia.com/', 'hi', NULL, '2025-03-26 17:53:27', '2025-03-26 17:53:27'),
(19, 'Yasir Ali', '1234@gmail.com', 'https://onalomedia.com/', 'hi', NULL, '2025-03-26 17:55:18', '2025-03-26 17:55:18');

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
(5, '2025_03_24_165743_create_contacts_table', 2),
(6, '2025_03_25_175157_create_personal_access_tokens_table', 3),
(7, '2025_03_26_145657_create_blogs_table', 4);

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
('0jgLRoynZKPxVYC8sUA3Accbk8YDGUzZaGl9TRJ8', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/134.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaVNXbFR0cU95bHlHbGZEZHM5RFBackJZOWUwQzdTdVNLUnVtVG1JSyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1743092073),
('5HPL3YDC00e8eCD408ZMBRwaKMZe05t6LerHKAxn', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/134.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiREpSRDh6YVIzTnlpRThLQ1dJTkxHbnFKWVAxcGdMRHlSWDRxdVh0YyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbi9ibG9ncyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjE7fQ==', 1743012516),
('HjXDUtG6xxOJsGy9ebfO9GxDdrMhumpKURZTUNa7', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/134.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY0VSVEpJWHA5U1h5S2pHYkJVTnVPdjZXeEpiV01rNWNEeDhOd216MyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1743088554),
('L7uadhGWL8mGLaNrSOKEVDUfuM6sbk2mTzBW9DV2', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/134.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMjJUb3RMc0FyVnBZeUpvSGVSMUhsY0Y4RFhSMlowOGE3UXBaN2hTeSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1743271979);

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
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Yasir Ali', '1234@gmail.com', NULL, '$2y$12$Kc6P.Nt/wZ7ZGP2GUWnFc.yU.EwkZ9vdILmLWM.kvsdRE/M0LjiWO', NULL, '2025-03-18 00:59:29', '2025-03-18 00:59:29');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `blogs`
--
ALTER TABLE `blogs`
  ADD PRIMARY KEY (`id`);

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
-- Indexes for table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`id`);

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
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `blogs`
--
ALTER TABLE `blogs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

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
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
--
-- Database: `onalo_media`
--
CREATE DATABASE IF NOT EXISTS `onalo_media` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `onalo_media`;

-- --------------------------------------------------------

--
-- Table structure for table `blogs`
--

CREATE TABLE `blogs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `author` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `published_at` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blogs`
--

INSERT INTO `blogs` (`id`, `title`, `author`, `description`, `image`, `published_at`, `created_at`, `updated_at`) VALUES
(1, 'How Digital Media is Transforming the Future of Marketing', 'Admin', 'Meta Description: Discover how digital media is reshaping marketing strategies in 2025, from social media to content marketing and SEO.\r\n📝 Introduction:\r\nDigital media has revolutionized how businesses connect with their audiences. From social media advertising to SEO-optimized content, companies now have multiple ways to reach potential customers.\r\n\r\n📌 Key Points:\r\n\r\nThe rise of social media marketing (Instagram, Facebook, TikTok).\r\nThe importance of SEO and content marketing.\r\nVideo marketing trends (YouTube, reels, live streams).\r\n🔍 SEO Optimization Strategies:\r\n\r\nKeyword research for digital marketing success.\r\nHow Google\'s algorithm updates impact digital media.\r\nThe role of AI in content creation.\r\n📝 Conclusion:\r\nDigital media is constantly evolving. To stay ahead, businesses need to focus on SEO, social media, and high-quality content.', 'images/1741444299_1741085610_Driving Engagement The Success Story of C-1.jpg', '2025-03-04', '2025-03-08 21:31:39', '2025-04-05 11:00:10'),
(2, 'How to Use Social Media Marketing to Boost Your Business in 2025', 'Admin', 'Meta Description: Discover the best social media marketing strategies to grow your brand in 2025.\r\n📝 Introduction:\r\nSocial media is one of the most powerful tools for businesses today. With billions of users on platforms like Facebook, Instagram, TikTok, and LinkedIn, brands have unlimited opportunities to connect with their audience.\r\n\r\n📌 Key Points:\r\n\r\nBest platforms for different business types.\r\nHow to create engaging content.\r\nThe role of influencer marketing.\r\n📝 Conclusion:\r\nA strong social media strategy can help businesses increase visibility, drive traffic, and generate leads.', 'images/1741444413_1741082842_Understanding User Behavior in a B-5.jpg', '2025-03-04', '2025-03-08 21:33:33', '2025-04-05 10:59:54');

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
-- Table structure for table `cards`
--

CREATE TABLE `cards` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `image` varchar(255) NOT NULL,
  `category` enum('print','digital','home','about') NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cards`
--

INSERT INTO `cards` (`id`, `title`, `description`, `image`, `category`, `created_at`, `updated_at`) VALUES
(2, 'Print Advertising Solutions', 'Creative flyers, brochures, posters, and banners designed to make an impact in offline marketing', 'images/1743097560_1741117339_1741115096_settings.png', 'print', '2025-03-08 21:16:44', '2025-03-28 00:46:00'),
(3, 'Corporate Printing & Branding', 'Professional business cards, letterheads, and stationery to maintain a cohesive brand identity', 'images/1743097602_1741115096_settings.png', 'print', '2025-03-08 21:18:22', '2025-03-28 00:46:42'),
(4, 'Digital Media Solutions', 'Expert SEO, PPC, and social media marketing to maximize your online reach and brand visibility.', 'images/1743097377_1741117339_1741115096_settings.png', 'digital', '2025-03-08 21:21:16', '2025-03-28 00:42:57'),
(5, 'Content Creation & Branding', 'High-quality videos, blogs, and graphics crafted to strengthen your brand presence and engagement.', 'images/1743097895_1741117339_1741115096_settings.png', 'digital', '2025-03-08 21:23:23', '2025-03-28 00:51:35'),
(6, 'Digital Media Services', 'Onalo Media delivers cutting-edge digital media solutions, including social media marketing, video production, and online advertising.', 'images/1741443922_1741117339_1741115096_settings.png', 'home', '2025-03-08 21:25:22', '2025-03-08 21:25:22'),
(7, 'Digital Media Services', 'Onalo Media delivers cutting-edge digital media solutions, including social media marketing, video production, and online advertising.', 'images/1741444049_1741117735_envelope.png', 'about', '2025-03-08 21:27:29', '2025-03-08 21:27:29'),
(8, 'Magazine & Newspaper Ads', 'Eye-catching print advertisements tailored for newspapers, magazines, and industry publications', 'images/1743097644_1741115096_settings.png', 'print', '2025-03-28 00:29:54', '2025-03-28 00:47:24'),
(9, 'SEO & Digital Growth', 'Onalo Media enhances your online visibility with expert SEO strategies, helping your brand rank higher and attract the right audience.', 'images/1743096684_67dc60fb44a54.PNG', 'home', '2025-03-28 00:31:25', '2025-03-28 00:31:25'),
(10, 'Packaging & Merchandise Printing', 'Custom product packaging, labels, and promotional merchandise to enhance brand recognition', 'images/1743097684_1741115096_settings.png', 'print', '2025-03-28 00:32:15', '2025-03-28 00:48:04'),
(11, 'Social Media Management', 'Strategic content planning, posting, and audience engagement to grow your social media influence', 'images/1743097915_1741117339_1741115096_settings.png', 'digital', '2025-03-28 00:44:30', '2025-03-28 00:51:55'),
(12, 'Online Advertising & Video Production', 'Professional ad campaigns and promotional videos to boost customer engagement and conversions', 'images/1743097517_1741117339_1741115096_settings.png', 'digital', '2025-03-28 00:45:17', '2025-03-28 00:45:17');

-- --------------------------------------------------------

--
-- Table structure for table `comments`
--

CREATE TABLE `comments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `blog_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `contact_details`
--

CREATE TABLE `contact_details` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `location` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `contact_details`
--

INSERT INTO `contact_details` (`id`, `phone`, `email`, `location`, `created_at`, `updated_at`) VALUES
(1, '+212775818890', 'info@onalomedia.com', 'Bab Essour IMM B NR 9 Al Azouzia Marrakech, Morocco', '2025-03-08 21:35:46', '2025-03-28 18:03:57');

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
  `title` varchar(255) NOT NULL,
  `company` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `salary` decimal(10,2) NOT NULL,
  `location` varchar(255) NOT NULL,
  `job_type` enum('FULL_TIME','PART_TIME','CONTRACT') NOT NULL,
  `employer_logo` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `jobs`
--

INSERT INTO `jobs` (`id`, `title`, `company`, `description`, `salary`, `location`, `job_type`, `employer_logo`, `created_at`, `updated_at`) VALUES
(4, 'Content Writer', 'Onalo Media', 'We are looking for a talented Content Writer with expertise in SEO to create high-quality, engaging, and optimized content. The ideal candidate should have a strong understanding of keyword research, on-page SEO, and content structuring to drive organic traffic.\r\n\r\nResponsibilities:\r\nWrite and edit SEO-friendly articles, blog posts, website content, and product descriptions.\r\nConduct keyword research and implement SEO best practices.\r\nOptimize content for readability, search engines, and user engagement.\r\nResearch industry trends to create unique and valuable content.\r\nCollaborate with the marketing team to align content with business goals.\r\nRequirements:\r\nProven experience as an SEO Content Writer or similar role.\r\nStrong knowledge of SEO tools (Google Keyword Planner, Ahrefs, SEMrush, etc.).\r\nExcellent writing, editing, and proofreading skills.\r\nFamiliarity with WordPress, HTML, and meta tags is a plus.\r\nAbility to meet deadlines and work independently.', 0.00, 'Remote', 'FULL_TIME', 'images/67dc60fb44a54.PNG', '2025-03-21 01:38:12', '2025-03-21 01:39:55');

-- --------------------------------------------------------

--
-- Table structure for table `job_applications`
--

CREATE TABLE `job_applications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `job_id` bigint(20) UNSIGNED NOT NULL,
  `full_name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(255) NOT NULL,
  `cv` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `first_name` varchar(255) NOT NULL,
  `last_name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(255) NOT NULL,
  `country` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `reply` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `messages`
--

INSERT INTO `messages` (`id`, `first_name`, `last_name`, `email`, `phone`, `country`, `message`, `reply`, `created_at`, `updated_at`) VALUES
(1, 'Yasir', 'Ali', 'realfacts045@gmail.com', '+923020044320', 'Pakistan', 'Dear Onalo Media Team,\r\n\r\nI hope you are doing well. This is Yasir, and I am reaching out to discuss potential collaboration opportunities. I am interested in your digital media and SEO services and would like to explore how we can work together to enhance content marketing and online visibility.\r\n\r\nPlease let me know a suitable time for a discussion. Looking forward to your response.\r\n\r\nBest regards,\r\nYasir', 'Dear Yasir,\r\n\r\nThank you for reaching out to Onalo Media. We are glad to hear that you\'re interested in our digital media and SEO services.\r\n\r\nWe would love to explore collaboration opportunities with you and discuss how we can enhance content marketing and improve online visibility. Could you please let us know your availability for a meeting? We would be happy to schedule a suitable time for a discussion.\r\n\r\nLooking forward to working together.\r\n\r\nBest regards,\r\nThe Onalo Media Team', '2025-03-08 21:41:12', '2025-03-08 21:49:39'),
(10, 'Yasir', 'Ali', 'realfacts045@gmail.com', '+923020044320', 'Pakistan', 'Hello', 'Hi how are you', '2025-03-13 02:46:43', '2025-03-13 02:46:58'),
(12, 'Yasir', 'Ali', 'realfacts045@gmail.com', '+923020044320', 'Pakistan', 'mmmmdm', 'ddhdhh', '2025-03-13 03:13:16', '2025-03-13 03:13:26');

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
(25, '0001_01_01_000000_create_users_table', 1),
(26, '0001_01_01_000001_create_cache_table', 1),
(27, '0001_01_01_000002_create_jobs_table', 1),
(28, '2025_03_04_054056_create_blogs_table', 1),
(29, '2025_03_04_173025_create_cards_table', 1),
(30, '2025_03_05_161423_create_contact_details_table', 1),
(31, '2025_03_05_185657_create_messages_table', 1),
(32, '2025_03_06_171258_create_teams_table', 1),
(33, '2025_03_09_171714_create_jobs_table', 2),
(35, '2025_03_09_200501_create-applications-table', 3),
(36, '2025_03_09_200704_create_job_applications_table', 4),
(37, '2025_03_11_151401_create_visits_table', 4),
(38, '2025_03_11_155542_add_ip_address_to_visits_table', 5),
(39, '2025_04_05_040354_create_comments_table', 6);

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
('QxtPuiBJUteCVbeTfobhfcD8OH5h7IED2iaPvPZd', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/134.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiTDVHM3F6NFMwY25waEZRMnh2emc3Y3NncGVMOG1SbmdOdVRDS2lvVSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hYm91dCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjE7fQ==', 1743835723);

-- --------------------------------------------------------

--
-- Table structure for table `teams`
--

CREATE TABLE `teams` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `role` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `teams`
--

INSERT INTO `teams` (`id`, `name`, `role`, `image`, `created_at`, `updated_at`) VALUES
(1, 'Fahmida Nisha', 'Graphic Designer', 'images/1741711029_nisha.jpg', '2025-03-08 21:50:16', '2025-03-21 01:49:52'),
(4, 'Zunera Khan', 'Marketing Associate', 'images/1742496639_zunera.png', '2025-03-21 01:50:40', '2025-03-21 01:50:40');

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
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Yasir Ali', '1234@gmail.com', NULL, '$2y$12$K60PlmjPQXkmcbKU0DwrL.mNjsIUdzNjeYM/qoPtcxbV4XDHi6hqy', NULL, '2025-03-07 17:15:54', '2025-03-07 17:15:54');

-- --------------------------------------------------------

--
-- Table structure for table `visits`
--

CREATE TABLE `visits` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `page` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `visits`
--

INSERT INTO `visits` (`id`, `page`, `created_at`, `updated_at`) VALUES
(1, '/', '2025-03-11 22:40:39', '2025-03-11 22:40:39'),
(2, '/', '2025-03-11 22:41:04', '2025-03-11 22:41:04'),
(3, '/', '2025-03-11 22:42:10', '2025-03-11 22:42:10'),
(4, '/', '2025-03-11 22:42:57', '2025-03-11 22:42:57'),
(5, '/', '2025-03-11 22:43:14', '2025-03-11 22:43:14'),
(6, '/', '2025-03-11 22:43:29', '2025-03-11 22:43:29'),
(7, '/', '2025-03-11 22:43:42', '2025-03-11 22:43:42'),
(8, '/', '2025-03-11 22:43:50', '2025-03-11 22:43:50'),
(9, '/', '2025-03-11 22:44:53', '2025-03-11 22:44:53'),
(10, '/', '2025-03-11 22:45:05', '2025-03-11 22:45:05'),
(11, '/', '2025-03-11 22:45:31', '2025-03-11 22:45:31'),
(12, '/', '2025-03-11 22:45:35', '2025-03-11 22:45:35'),
(13, '/', '2025-03-11 22:45:37', '2025-03-11 22:45:37'),
(14, '/', '2025-03-11 22:45:39', '2025-03-11 22:45:39'),
(15, '/', '2025-03-11 22:45:42', '2025-03-11 22:45:42'),
(16, '/', '2025-03-11 22:45:43', '2025-03-11 22:45:43'),
(17, '/', '2025-03-11 22:45:44', '2025-03-11 22:45:44'),
(18, '/', '2025-03-11 22:45:45', '2025-03-11 22:45:45'),
(19, '/home', '2025-03-11 22:45:59', '2025-03-11 22:45:59'),
(20, '/home', '2025-03-11 22:46:02', '2025-03-11 22:46:02'),
(21, '/home', '2025-03-11 22:46:06', '2025-03-11 22:46:06'),
(22, '/home', '2025-03-11 22:46:08', '2025-03-11 22:46:08'),
(23, '/home', '2025-03-11 22:46:10', '2025-03-11 22:46:10'),
(24, 'Home', '2025-03-11 22:46:38', '2025-03-11 22:46:38'),
(25, 'Home', '2025-03-11 22:46:42', '2025-03-11 22:46:42'),
(26, 'Home', '2025-03-11 22:52:40', '2025-03-11 22:52:40'),
(27, '/home', '2025-03-11 22:58:40', '2025-03-11 22:58:40'),
(28, '/home', '2025-03-11 23:09:48', '2025-03-11 23:09:48'),
(29, '/home', '2025-03-12 22:50:38', '2025-03-12 22:50:38'),
(30, '/home', '2025-03-12 22:52:14', '2025-03-12 22:52:14'),
(31, '/home', '2025-03-12 22:52:51', '2025-03-12 22:52:51'),
(32, '/home', '2025-03-12 22:53:48', '2025-03-12 22:53:48'),
(33, '/home', '2025-03-12 22:54:19', '2025-03-12 22:54:19'),
(34, '/home', '2025-03-12 22:55:55', '2025-03-12 22:55:55'),
(35, '/home', '2025-03-12 22:56:56', '2025-03-12 22:56:56'),
(36, '/home', '2025-03-12 22:58:37', '2025-03-12 22:58:37'),
(37, '/home', '2025-03-12 23:13:40', '2025-03-12 23:13:40'),
(38, '/home', '2025-03-12 23:13:50', '2025-03-12 23:13:50'),
(39, '/home', '2025-03-12 23:29:09', '2025-03-12 23:29:09'),
(40, '/home', '2025-03-12 23:43:36', '2025-03-12 23:43:36'),
(41, '/home', '2025-03-12 23:56:30', '2025-03-12 23:56:30'),
(42, '/home', '2025-03-12 23:56:48', '2025-03-12 23:56:48'),
(43, '/home', '2025-03-13 01:24:29', '2025-03-13 01:24:29'),
(44, '/home', '2025-03-13 01:25:52', '2025-03-13 01:25:52'),
(45, '/home', '2025-03-13 01:40:44', '2025-03-13 01:40:44'),
(46, '/home', '2025-03-13 01:47:09', '2025-03-13 01:47:09'),
(47, '/home', '2025-03-13 01:47:56', '2025-03-13 01:47:56'),
(48, '/home', '2025-03-13 01:48:54', '2025-03-13 01:48:54'),
(49, '/home', '2025-03-13 01:49:14', '2025-03-13 01:49:14'),
(50, '/home', '2025-03-13 01:53:52', '2025-03-13 01:53:52'),
(51, '/home', '2025-03-13 01:55:35', '2025-03-13 01:55:35'),
(52, '/home', '2025-03-13 01:55:48', '2025-03-13 01:55:48'),
(53, '/home', '2025-03-13 01:55:55', '2025-03-13 01:55:55'),
(54, '/home', '2025-03-13 01:56:07', '2025-03-13 01:56:07'),
(55, '/home', '2025-03-13 01:56:23', '2025-03-13 01:56:23'),
(56, '/home', '2025-03-13 01:57:05', '2025-03-13 01:57:05'),
(57, '/home', '2025-03-13 01:57:22', '2025-03-13 01:57:22'),
(58, '/home', '2025-03-13 01:57:33', '2025-03-13 01:57:33'),
(59, '/home', '2025-03-13 02:45:51', '2025-03-13 02:45:51'),
(60, '/home', '2025-03-13 03:14:38', '2025-03-13 03:14:38'),
(61, '/home', '2025-03-13 03:14:48', '2025-03-13 03:14:48'),
(62, '/home', '2025-03-13 19:11:34', '2025-03-13 19:11:34'),
(63, '/home', '2025-03-14 00:02:47', '2025-03-14 00:02:47'),
(64, '/home', '2025-03-14 00:03:10', '2025-03-14 00:03:10'),
(65, '/home', '2025-03-14 00:04:39', '2025-03-14 00:04:39'),
(66, '/home', '2025-03-14 00:23:14', '2025-03-14 00:23:14'),
(67, '/home', '2025-03-14 00:23:56', '2025-03-14 00:23:56'),
(68, '/home', '2025-03-14 00:24:11', '2025-03-14 00:24:11'),
(69, '/home', '2025-03-14 00:32:21', '2025-03-14 00:32:21'),
(70, '/home', '2025-03-14 00:35:02', '2025-03-14 00:35:02'),
(71, '/home', '2025-03-14 00:35:56', '2025-03-14 00:35:56'),
(72, '/home', '2025-03-14 00:36:46', '2025-03-14 00:36:46'),
(73, '/home', '2025-03-14 00:36:59', '2025-03-14 00:36:59'),
(74, '/home', '2025-03-14 00:39:27', '2025-03-14 00:39:27'),
(75, '/home', '2025-03-14 00:40:09', '2025-03-14 00:40:09'),
(76, '/home', '2025-03-14 00:40:43', '2025-03-14 00:40:43'),
(77, '/home', '2025-03-14 00:41:01', '2025-03-14 00:41:01'),
(78, '/home', '2025-03-14 00:42:00', '2025-03-14 00:42:00'),
(79, '/home', '2025-03-14 00:45:17', '2025-03-14 00:45:17'),
(80, '/home', '2025-03-14 00:45:52', '2025-03-14 00:45:52'),
(81, '/home', '2025-03-14 00:46:23', '2025-03-14 00:46:23'),
(82, '/home', '2025-03-14 00:47:03', '2025-03-14 00:47:03'),
(83, '/home', '2025-03-14 00:47:39', '2025-03-14 00:47:39'),
(84, '/home', '2025-03-14 00:51:27', '2025-03-14 00:51:27'),
(85, '/home', '2025-03-14 00:53:38', '2025-03-14 00:53:38'),
(86, '/home', '2025-03-14 00:54:14', '2025-03-14 00:54:14'),
(87, '/home', '2025-03-14 00:54:43', '2025-03-14 00:54:43'),
(88, '/home', '2025-03-14 00:54:57', '2025-03-14 00:54:57'),
(89, '/home', '2025-03-14 00:55:27', '2025-03-14 00:55:27'),
(90, '/home', '2025-03-14 00:56:05', '2025-03-14 00:56:05'),
(91, '/home', '2025-03-14 00:56:13', '2025-03-14 00:56:13'),
(92, '/home', '2025-03-14 00:57:13', '2025-03-14 00:57:13'),
(93, '/home', '2025-03-14 00:59:12', '2025-03-14 00:59:12'),
(94, '/home', '2025-03-14 01:00:05', '2025-03-14 01:00:05'),
(95, '/home', '2025-03-14 01:02:50', '2025-03-14 01:02:50'),
(96, '/home', '2025-03-14 01:03:20', '2025-03-14 01:03:20'),
(97, '/home', '2025-03-14 01:03:33', '2025-03-14 01:03:33'),
(98, '/home', '2025-03-14 01:03:44', '2025-03-14 01:03:44'),
(99, '/home', '2025-03-14 01:04:19', '2025-03-14 01:04:19'),
(100, '/home', '2025-03-14 01:07:33', '2025-03-14 01:07:33'),
(101, '/home', '2025-03-14 02:19:13', '2025-03-14 02:19:13'),
(102, '/home', '2025-03-14 02:19:14', '2025-03-14 02:19:14'),
(103, '/home', '2025-03-14 02:19:30', '2025-03-14 02:19:30'),
(104, '/home', '2025-03-14 02:19:42', '2025-03-14 02:19:42'),
(105, '/home', '2025-03-14 02:20:25', '2025-03-14 02:20:25'),
(106, '/home', '2025-03-14 02:21:04', '2025-03-14 02:21:04'),
(107, '/home', '2025-03-14 02:21:36', '2025-03-14 02:21:36'),
(108, '/home', '2025-03-14 02:22:27', '2025-03-14 02:22:27'),
(109, '/home', '2025-03-14 02:22:53', '2025-03-14 02:22:53'),
(110, '/home', '2025-03-14 02:23:12', '2025-03-14 02:23:12'),
(111, '/home', '2025-03-14 02:24:06', '2025-03-14 02:24:06'),
(112, '/home', '2025-03-14 02:24:44', '2025-03-14 02:24:44'),
(113, '/home', '2025-03-14 02:27:06', '2025-03-14 02:27:06'),
(114, '/home', '2025-03-14 02:27:39', '2025-03-14 02:27:39'),
(115, '/home', '2025-03-14 02:28:17', '2025-03-14 02:28:17'),
(116, '/home', '2025-03-14 02:28:42', '2025-03-14 02:28:42'),
(117, '/home', '2025-03-14 02:29:48', '2025-03-14 02:29:48'),
(118, '/home', '2025-03-14 02:30:09', '2025-03-14 02:30:09'),
(119, '/home', '2025-03-14 02:30:40', '2025-03-14 02:30:40'),
(120, '/home', '2025-03-14 02:31:13', '2025-03-14 02:31:13'),
(121, '/home', '2025-03-14 02:32:44', '2025-03-14 02:32:44'),
(122, '/home', '2025-03-14 02:33:01', '2025-03-14 02:33:01'),
(123, '/home', '2025-03-14 02:33:10', '2025-03-14 02:33:10'),
(124, '/home', '2025-03-14 02:33:45', '2025-03-14 02:33:45'),
(125, '/home', '2025-03-14 02:34:07', '2025-03-14 02:34:07'),
(126, '/home', '2025-03-14 02:34:38', '2025-03-14 02:34:38'),
(127, '/home', '2025-03-14 02:34:58', '2025-03-14 02:34:58'),
(128, '/home', '2025-03-14 02:35:27', '2025-03-14 02:35:27'),
(129, '/home', '2025-03-14 02:36:21', '2025-03-14 02:36:21'),
(130, '/home', '2025-03-14 02:49:15', '2025-03-14 02:49:15'),
(131, '/home', '2025-03-14 02:50:14', '2025-03-14 02:50:14'),
(132, '/home', '2025-03-14 02:54:07', '2025-03-14 02:54:07'),
(133, '/home', '2025-03-14 03:05:27', '2025-03-14 03:05:27'),
(134, '/home', '2025-03-14 03:06:19', '2025-03-14 03:06:19'),
(135, '/home', '2025-03-14 17:20:21', '2025-03-14 17:20:21'),
(136, '/home', '2025-03-14 17:20:37', '2025-03-14 17:20:37'),
(137, '/home', '2025-03-14 17:21:39', '2025-03-14 17:21:39'),
(138, '/home', '2025-03-14 17:22:30', '2025-03-14 17:22:30'),
(139, '/home', '2025-03-14 17:23:16', '2025-03-14 17:23:16'),
(140, '/home', '2025-03-14 17:24:14', '2025-03-14 17:24:14'),
(141, '/home', '2025-03-14 17:54:45', '2025-03-14 17:54:45'),
(142, '/home', '2025-03-14 17:55:06', '2025-03-14 17:55:06'),
(143, '/home', '2025-03-14 17:55:16', '2025-03-14 17:55:16'),
(144, '/home', '2025-03-14 17:56:14', '2025-03-14 17:56:14'),
(145, '/home', '2025-03-14 17:56:50', '2025-03-14 17:56:50'),
(146, '/home', '2025-03-14 17:58:30', '2025-03-14 17:58:30'),
(147, '/home', '2025-03-14 17:59:07', '2025-03-14 17:59:07'),
(148, '/home', '2025-03-14 17:59:16', '2025-03-14 17:59:16'),
(149, '/home', '2025-03-14 17:59:41', '2025-03-14 17:59:41'),
(150, '/home', '2025-03-14 18:00:00', '2025-03-14 18:00:00'),
(151, '/home', '2025-03-14 18:39:01', '2025-03-14 18:39:01'),
(152, '/home', '2025-03-14 18:39:14', '2025-03-14 18:39:14'),
(153, '/home', '2025-03-14 18:39:34', '2025-03-14 18:39:34'),
(154, '/home', '2025-03-14 18:39:45', '2025-03-14 18:39:45'),
(155, '/home', '2025-03-14 19:04:28', '2025-03-14 19:04:28'),
(156, '/home', '2025-03-14 19:05:33', '2025-03-14 19:05:33'),
(157, '/home', '2025-03-14 19:18:31', '2025-03-14 19:18:31'),
(158, '/home', '2025-03-15 22:43:02', '2025-03-15 22:43:02'),
(159, '/home', '2025-03-15 22:43:22', '2025-03-15 22:43:22'),
(160, '/home', '2025-03-16 00:02:11', '2025-03-16 00:02:11'),
(161, '/home', '2025-03-16 00:46:38', '2025-03-16 00:46:38'),
(162, '/home', '2025-03-16 01:11:00', '2025-03-16 01:11:00'),
(163, '/home', '2025-03-16 01:22:14', '2025-03-16 01:22:14'),
(164, '/home', '2025-03-16 01:24:22', '2025-03-16 01:24:22'),
(165, '/home', '2025-03-16 01:24:35', '2025-03-16 01:24:35'),
(166, '/home', '2025-03-16 01:26:52', '2025-03-16 01:26:52'),
(167, '/home', '2025-03-16 01:27:11', '2025-03-16 01:27:11'),
(168, '/', '2025-03-18 16:36:23', '2025-03-18 16:36:23'),
(169, '/', '2025-03-18 16:36:36', '2025-03-18 16:36:36'),
(170, '/', '2025-03-18 16:36:48', '2025-03-18 16:36:48'),
(171, '/', '2025-03-18 16:40:32', '2025-03-18 16:40:32'),
(172, '/', '2025-03-18 16:42:29', '2025-03-18 16:42:29'),
(173, '/', '2025-03-18 17:01:59', '2025-03-18 17:01:59'),
(174, '/', '2025-03-18 17:05:30', '2025-03-18 17:05:30'),
(175, '/', '2025-03-18 17:05:51', '2025-03-18 17:05:51'),
(176, '/', '2025-03-18 17:06:03', '2025-03-18 17:06:03'),
(177, '/', '2025-03-18 17:06:09', '2025-03-18 17:06:09'),
(178, '/', '2025-03-18 17:06:16', '2025-03-18 17:06:16'),
(179, '/', '2025-03-18 17:06:37', '2025-03-18 17:06:37'),
(180, '/', '2025-03-18 17:06:51', '2025-03-18 17:06:51'),
(181, '/', '2025-03-18 17:07:17', '2025-03-18 17:07:17'),
(182, '/', '2025-03-18 17:07:52', '2025-03-18 17:07:52'),
(183, '/', '2025-03-18 17:08:05', '2025-03-18 17:08:05'),
(184, '/', '2025-03-18 17:09:07', '2025-03-18 17:09:07'),
(185, '/', '2025-03-18 17:10:59', '2025-03-18 17:10:59'),
(186, '/', '2025-03-18 17:11:28', '2025-03-18 17:11:28'),
(187, '/', '2025-03-18 17:11:37', '2025-03-18 17:11:37'),
(188, '/', '2025-03-18 17:11:53', '2025-03-18 17:11:53'),
(189, '/', '2025-03-18 17:12:09', '2025-03-18 17:12:09'),
(190, '/', '2025-03-18 17:12:24', '2025-03-18 17:12:24'),
(191, '/', '2025-03-18 17:12:25', '2025-03-18 17:12:25'),
(192, '/', '2025-03-18 17:12:25', '2025-03-18 17:12:25'),
(193, '/', '2025-03-18 17:12:34', '2025-03-18 17:12:34'),
(194, '/', '2025-03-18 17:13:29', '2025-03-18 17:13:29'),
(195, '/', '2025-03-18 17:23:12', '2025-03-18 17:23:12'),
(196, '/', '2025-03-18 17:23:21', '2025-03-18 17:23:21'),
(197, '/', '2025-03-18 17:30:25', '2025-03-18 17:30:25'),
(198, '/', '2025-03-18 17:31:03', '2025-03-18 17:31:03'),
(199, '/', '2025-03-18 18:06:48', '2025-03-18 18:06:48'),
(200, '/', '2025-03-18 18:07:30', '2025-03-18 18:07:30'),
(201, '/', '2025-03-18 18:07:57', '2025-03-18 18:07:57'),
(202, '/', '2025-03-18 18:08:09', '2025-03-18 18:08:09'),
(203, '/', '2025-03-18 18:10:27', '2025-03-18 18:10:27'),
(204, '/', '2025-03-18 18:12:50', '2025-03-18 18:12:50'),
(205, '/', '2025-03-18 18:13:44', '2025-03-18 18:13:44'),
(206, '/', '2025-03-18 18:15:32', '2025-03-18 18:15:32'),
(207, '/', '2025-03-18 18:16:08', '2025-03-18 18:16:08'),
(208, '/', '2025-03-18 18:17:43', '2025-03-18 18:17:43'),
(209, '/', '2025-03-18 18:18:11', '2025-03-18 18:18:11'),
(210, '/', '2025-03-18 18:18:36', '2025-03-18 18:18:36'),
(211, '/', '2025-03-18 18:18:40', '2025-03-18 18:18:40'),
(212, '/', '2025-03-18 18:18:43', '2025-03-18 18:18:43'),
(213, '/', '2025-03-18 18:18:45', '2025-03-18 18:18:45'),
(214, '/', '2025-03-18 18:18:46', '2025-03-18 18:18:46'),
(215, '/', '2025-03-18 18:18:48', '2025-03-18 18:18:48'),
(216, '/', '2025-03-18 18:19:29', '2025-03-18 18:19:29'),
(217, '/', '2025-03-18 18:25:24', '2025-03-18 18:25:24'),
(218, '/', '2025-03-18 18:41:15', '2025-03-18 18:41:15'),
(219, '/', '2025-03-18 19:23:04', '2025-03-18 19:23:04'),
(220, '/', '2025-03-18 19:49:39', '2025-03-18 19:49:39'),
(221, '/', '2025-03-18 19:49:58', '2025-03-18 19:49:58'),
(222, '/', '2025-03-19 00:03:37', '2025-03-19 00:03:37'),
(223, '/', '2025-03-19 00:03:51', '2025-03-19 00:03:51'),
(224, '/', '2025-03-19 00:10:24', '2025-03-19 00:10:24'),
(225, '/', '2025-03-19 00:10:38', '2025-03-19 00:10:38'),
(226, '/', '2025-03-19 00:10:39', '2025-03-19 00:10:39'),
(227, '/', '2025-03-19 00:11:11', '2025-03-19 00:11:11'),
(228, '/', '2025-03-19 00:16:50', '2025-03-19 00:16:50'),
(229, '/', '2025-03-19 00:17:05', '2025-03-19 00:17:05'),
(230, '/', '2025-03-19 00:17:40', '2025-03-19 00:17:40'),
(231, '/', '2025-03-19 00:18:00', '2025-03-19 00:18:00'),
(232, '/', '2025-03-19 00:18:28', '2025-03-19 00:18:28'),
(233, '/', '2025-03-19 00:19:06', '2025-03-19 00:19:06'),
(234, '/', '2025-03-19 01:20:20', '2025-03-19 01:20:20'),
(235, '/', '2025-03-19 01:20:56', '2025-03-19 01:20:56'),
(236, '/', '2025-03-19 01:21:12', '2025-03-19 01:21:12'),
(237, '/', '2025-03-19 01:21:41', '2025-03-19 01:21:41'),
(238, '/', '2025-03-19 01:22:08', '2025-03-19 01:22:08'),
(239, '/', '2025-03-19 01:22:39', '2025-03-19 01:22:39'),
(240, '/', '2025-03-19 01:23:20', '2025-03-19 01:23:20'),
(241, '/', '2025-03-19 01:23:33', '2025-03-19 01:23:33'),
(242, '/', '2025-03-19 01:24:13', '2025-03-19 01:24:13'),
(243, '/', '2025-03-19 01:24:44', '2025-03-19 01:24:44'),
(244, '/', '2025-03-19 01:27:53', '2025-03-19 01:27:53'),
(245, '/', '2025-03-19 01:29:16', '2025-03-19 01:29:16'),
(246, '/', '2025-03-19 01:38:51', '2025-03-19 01:38:51'),
(247, '/', '2025-03-20 02:34:34', '2025-03-20 02:34:34'),
(248, '/', '2025-03-20 02:34:47', '2025-03-20 02:34:47'),
(249, '/', '2025-03-21 01:34:15', '2025-03-21 01:34:15'),
(250, '/', '2025-03-21 01:34:29', '2025-03-21 01:34:29'),
(251, '/', '2025-03-21 01:39:32', '2025-03-21 01:39:32'),
(252, '/', '2025-03-21 15:49:55', '2025-03-21 15:49:55'),
(253, '/', '2025-03-21 17:17:03', '2025-03-21 17:17:03'),
(254, '/', '2025-03-21 17:17:16', '2025-03-21 17:17:16'),
(255, '/', '2025-03-21 17:54:56', '2025-03-21 17:54:56'),
(256, '/', '2025-03-22 02:15:33', '2025-03-22 02:15:33'),
(257, '/', '2025-03-22 02:15:49', '2025-03-22 02:15:49'),
(258, '/', '2025-03-28 00:27:08', '2025-03-28 00:27:08'),
(259, '/', '2025-03-28 00:27:44', '2025-03-28 00:27:44'),
(260, '/', '2025-03-28 18:02:58', '2025-03-28 18:02:58'),
(261, '/', '2025-03-28 18:03:10', '2025-03-28 18:03:10'),
(262, '/', '2025-04-03 00:45:31', '2025-04-03 00:45:31'),
(263, '/', '2025-04-03 00:45:44', '2025-04-03 00:45:44'),
(264, '/', '2025-04-05 10:07:53', '2025-04-05 10:07:53'),
(265, '/', '2025-04-05 10:08:13', '2025-04-05 10:08:13'),
(266, '/', '2025-04-05 10:54:57', '2025-04-05 10:54:57');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `blogs`
--
ALTER TABLE `blogs`
  ADD PRIMARY KEY (`id`);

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
-- Indexes for table `cards`
--
ALTER TABLE `cards`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `comments_blog_id_foreign` (`blog_id`);

--
-- Indexes for table `contact_details`
--
ALTER TABLE `contact_details`
  ADD PRIMARY KEY (`id`);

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
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `job_applications`
--
ALTER TABLE `job_applications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `job_applications_job_id_foreign` (`job_id`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`);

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
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `teams`
--
ALTER TABLE `teams`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `visits`
--
ALTER TABLE `visits`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `blogs`
--
ALTER TABLE `blogs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `cards`
--
ALTER TABLE `cards`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `comments`
--
ALTER TABLE `comments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `contact_details`
--
ALTER TABLE `contact_details`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `job_applications`
--
ALTER TABLE `job_applications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT for table `teams`
--
ALTER TABLE `teams`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `visits`
--
ALTER TABLE `visits`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=267;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `comments`
--
ALTER TABLE `comments`
  ADD CONSTRAINT `comments_blog_id_foreign` FOREIGN KEY (`blog_id`) REFERENCES `blogs` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `job_applications`
--
ALTER TABLE `job_applications`
  ADD CONSTRAINT `job_applications_job_id_foreign` FOREIGN KEY (`job_id`) REFERENCES `jobs` (`id`) ON DELETE CASCADE;
--
-- Database: `phpmyadmin`
--
CREATE DATABASE IF NOT EXISTS `phpmyadmin` DEFAULT CHARACTER SET utf8 COLLATE utf8_bin;
USE `phpmyadmin`;

-- --------------------------------------------------------

--
-- Table structure for table `pma__bookmark`
--

CREATE TABLE `pma__bookmark` (
  `id` int(10) UNSIGNED NOT NULL,
  `dbase` varchar(255) NOT NULL DEFAULT '',
  `user` varchar(255) NOT NULL DEFAULT '',
  `label` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `query` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Bookmarks';

-- --------------------------------------------------------

--
-- Table structure for table `pma__central_columns`
--

CREATE TABLE `pma__central_columns` (
  `db_name` varchar(64) NOT NULL,
  `col_name` varchar(64) NOT NULL,
  `col_type` varchar(64) NOT NULL,
  `col_length` text DEFAULT NULL,
  `col_collation` varchar(64) NOT NULL,
  `col_isNull` tinyint(1) NOT NULL,
  `col_extra` varchar(255) DEFAULT '',
  `col_default` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Central list of columns';

-- --------------------------------------------------------

--
-- Table structure for table `pma__column_info`
--

CREATE TABLE `pma__column_info` (
  `id` int(5) UNSIGNED NOT NULL,
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `column_name` varchar(64) NOT NULL DEFAULT '',
  `comment` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `mimetype` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `transformation` varchar(255) NOT NULL DEFAULT '',
  `transformation_options` varchar(255) NOT NULL DEFAULT '',
  `input_transformation` varchar(255) NOT NULL DEFAULT '',
  `input_transformation_options` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Column information for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__designer_settings`
--

CREATE TABLE `pma__designer_settings` (
  `username` varchar(64) NOT NULL,
  `settings_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Settings related to Designer';

-- --------------------------------------------------------

--
-- Table structure for table `pma__export_templates`
--

CREATE TABLE `pma__export_templates` (
  `id` int(5) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL,
  `export_type` varchar(10) NOT NULL,
  `template_name` varchar(64) NOT NULL,
  `template_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Saved export templates';

-- --------------------------------------------------------

--
-- Table structure for table `pma__favorite`
--

CREATE TABLE `pma__favorite` (
  `username` varchar(64) NOT NULL,
  `tables` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Favorite tables';

-- --------------------------------------------------------

--
-- Table structure for table `pma__history`
--

CREATE TABLE `pma__history` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL DEFAULT '',
  `db` varchar(64) NOT NULL DEFAULT '',
  `table` varchar(64) NOT NULL DEFAULT '',
  `timevalue` timestamp NOT NULL DEFAULT current_timestamp(),
  `sqlquery` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='SQL history for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__navigationhiding`
--

CREATE TABLE `pma__navigationhiding` (
  `username` varchar(64) NOT NULL,
  `item_name` varchar(64) NOT NULL,
  `item_type` varchar(64) NOT NULL,
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Hidden items of navigation tree';

-- --------------------------------------------------------

--
-- Table structure for table `pma__pdf_pages`
--

CREATE TABLE `pma__pdf_pages` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `page_nr` int(10) UNSIGNED NOT NULL,
  `page_descr` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='PDF relation pages for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__recent`
--

CREATE TABLE `pma__recent` (
  `username` varchar(64) NOT NULL,
  `tables` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Recently accessed tables';

--
-- Dumping data for table `pma__recent`
--

INSERT INTO `pma__recent` (`username`, `tables`) VALUES
('root', '[{\"db\":\"onalo_media\",\"table\":\"comments\"},{\"db\":\"onalovibes\",\"table\":\"contacts\"},{\"db\":\"onalo_media\",\"table\":\"visits\"},{\"db\":\"onalo_media\",\"table\":\"job_applications\"},{\"db\":\"onalo_media\",\"table\":\"jobs\"},{\"db\":\"onalo_media\",\"table\":\"failed_jobs\"},{\"db\":\"onalo_media\",\"table\":\"job_batches\"},{\"db\":\"onalo_media\",\"table\":\"contact_details\"},{\"db\":\"onalo_media\",\"table\":\"blogs\"},{\"db\":\"buyngrab\",\"table\":\"users\"}]');

-- --------------------------------------------------------

--
-- Table structure for table `pma__relation`
--

CREATE TABLE `pma__relation` (
  `master_db` varchar(64) NOT NULL DEFAULT '',
  `master_table` varchar(64) NOT NULL DEFAULT '',
  `master_field` varchar(64) NOT NULL DEFAULT '',
  `foreign_db` varchar(64) NOT NULL DEFAULT '',
  `foreign_table` varchar(64) NOT NULL DEFAULT '',
  `foreign_field` varchar(64) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Relation table';

-- --------------------------------------------------------

--
-- Table structure for table `pma__savedsearches`
--

CREATE TABLE `pma__savedsearches` (
  `id` int(5) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL DEFAULT '',
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `search_name` varchar(64) NOT NULL DEFAULT '',
  `search_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Saved searches';

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_coords`
--

CREATE TABLE `pma__table_coords` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `pdf_page_number` int(11) NOT NULL DEFAULT 0,
  `x` float UNSIGNED NOT NULL DEFAULT 0,
  `y` float UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Table coordinates for phpMyAdmin PDF output';

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_info`
--

CREATE TABLE `pma__table_info` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `display_field` varchar(64) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Table information for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_uiprefs`
--

CREATE TABLE `pma__table_uiprefs` (
  `username` varchar(64) NOT NULL,
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL,
  `prefs` text NOT NULL,
  `last_update` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Tables'' UI preferences';

-- --------------------------------------------------------

--
-- Table structure for table `pma__tracking`
--

CREATE TABLE `pma__tracking` (
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL,
  `version` int(10) UNSIGNED NOT NULL,
  `date_created` datetime NOT NULL,
  `date_updated` datetime NOT NULL,
  `schema_snapshot` text NOT NULL,
  `schema_sql` text DEFAULT NULL,
  `data_sql` longtext DEFAULT NULL,
  `tracking` set('UPDATE','REPLACE','INSERT','DELETE','TRUNCATE','CREATE DATABASE','ALTER DATABASE','DROP DATABASE','CREATE TABLE','ALTER TABLE','RENAME TABLE','DROP TABLE','CREATE INDEX','DROP INDEX','CREATE VIEW','ALTER VIEW','DROP VIEW') DEFAULT NULL,
  `tracking_active` int(1) UNSIGNED NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Database changes tracking for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__userconfig`
--

CREATE TABLE `pma__userconfig` (
  `username` varchar(64) NOT NULL,
  `timevalue` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `config_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='User preferences storage for phpMyAdmin';

--
-- Dumping data for table `pma__userconfig`
--

INSERT INTO `pma__userconfig` (`username`, `timevalue`, `config_data`) VALUES
('root', '2025-04-05 06:51:17', '{\"Console\\/Mode\":\"collapse\"}');

-- --------------------------------------------------------

--
-- Table structure for table `pma__usergroups`
--

CREATE TABLE `pma__usergroups` (
  `usergroup` varchar(64) NOT NULL,
  `tab` varchar(64) NOT NULL,
  `allowed` enum('Y','N') NOT NULL DEFAULT 'N'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='User groups with configured menu items';

-- --------------------------------------------------------

--
-- Table structure for table `pma__users`
--

CREATE TABLE `pma__users` (
  `username` varchar(64) NOT NULL,
  `usergroup` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Users and their assignments to user groups';

--
-- Indexes for dumped tables
--

--
-- Indexes for table `pma__bookmark`
--
ALTER TABLE `pma__bookmark`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pma__central_columns`
--
ALTER TABLE `pma__central_columns`
  ADD PRIMARY KEY (`db_name`,`col_name`);

--
-- Indexes for table `pma__column_info`
--
ALTER TABLE `pma__column_info`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `db_name` (`db_name`,`table_name`,`column_name`);

--
-- Indexes for table `pma__designer_settings`
--
ALTER TABLE `pma__designer_settings`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__export_templates`
--
ALTER TABLE `pma__export_templates`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `u_user_type_template` (`username`,`export_type`,`template_name`);

--
-- Indexes for table `pma__favorite`
--
ALTER TABLE `pma__favorite`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__history`
--
ALTER TABLE `pma__history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `username` (`username`,`db`,`table`,`timevalue`);

--
-- Indexes for table `pma__navigationhiding`
--
ALTER TABLE `pma__navigationhiding`
  ADD PRIMARY KEY (`username`,`item_name`,`item_type`,`db_name`,`table_name`);

--
-- Indexes for table `pma__pdf_pages`
--
ALTER TABLE `pma__pdf_pages`
  ADD PRIMARY KEY (`page_nr`),
  ADD KEY `db_name` (`db_name`);

--
-- Indexes for table `pma__recent`
--
ALTER TABLE `pma__recent`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__relation`
--
ALTER TABLE `pma__relation`
  ADD PRIMARY KEY (`master_db`,`master_table`,`master_field`),
  ADD KEY `foreign_field` (`foreign_db`,`foreign_table`);

--
-- Indexes for table `pma__savedsearches`
--
ALTER TABLE `pma__savedsearches`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `u_savedsearches_username_dbname` (`username`,`db_name`,`search_name`);

--
-- Indexes for table `pma__table_coords`
--
ALTER TABLE `pma__table_coords`
  ADD PRIMARY KEY (`db_name`,`table_name`,`pdf_page_number`);

--
-- Indexes for table `pma__table_info`
--
ALTER TABLE `pma__table_info`
  ADD PRIMARY KEY (`db_name`,`table_name`);

--
-- Indexes for table `pma__table_uiprefs`
--
ALTER TABLE `pma__table_uiprefs`
  ADD PRIMARY KEY (`username`,`db_name`,`table_name`);

--
-- Indexes for table `pma__tracking`
--
ALTER TABLE `pma__tracking`
  ADD PRIMARY KEY (`db_name`,`table_name`,`version`);

--
-- Indexes for table `pma__userconfig`
--
ALTER TABLE `pma__userconfig`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__usergroups`
--
ALTER TABLE `pma__usergroups`
  ADD PRIMARY KEY (`usergroup`,`tab`,`allowed`);

--
-- Indexes for table `pma__users`
--
ALTER TABLE `pma__users`
  ADD PRIMARY KEY (`username`,`usergroup`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `pma__bookmark`
--
ALTER TABLE `pma__bookmark`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__column_info`
--
ALTER TABLE `pma__column_info`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__export_templates`
--
ALTER TABLE `pma__export_templates`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__history`
--
ALTER TABLE `pma__history`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__pdf_pages`
--
ALTER TABLE `pma__pdf_pages`
  MODIFY `page_nr` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__savedsearches`
--
ALTER TABLE `pma__savedsearches`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;
--
-- Database: `test`
--
CREATE DATABASE IF NOT EXISTS `test` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `test`;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
