-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 26, 2025 at 07:52 AM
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
-- Database: `inventro`
--

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `quantity` int(11) NOT NULL,
  `category` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `description`, `price`, `quantity`, `category`, `created_at`, `updated_at`) VALUES
(1, 'Samsung Galaxy Tab s9', 'Introducing the Samsung Galaxy Tab S9, a sleek and cutting-edge tablet designed to elevate your digital experience. With its ultra-thin body and AMOLED 2x screen boasting impressive resolution, visuals leap off the display with stunning clarity. Enhancing productivity, the water-resistant S Pen 2 allows seamless note-taking and creative expression. Equipped with a powerful processor, the Galaxy Tab 9 takes performance to new heights, ensuring smooth multitasking and efficient handling of tasks. Get ready to embrace a new era of productivity and entertainment with the Galaxy Tab 9.', 152000.00, 15, 'phone', '2025-11-26 05:19:07', '2025-11-26 05:23:59'),
(2, 'Wendy Barnes', 'Nihil esse iste fac', 178.00, 696, 'Est quas quia eum m', '2025-11-26 05:24:16', '2025-11-26 05:24:16'),
(3, 'George Copeland', 'Libero laudantium s', 863.00, 4, 'Hic tempora voluptat', '2025-11-26 05:24:22', '2025-11-26 05:25:05'),
(4, 'Indira Mayo', 'Velit sit nostrum', 914.00, 308, 'Id molestiae sint qu', '2025-11-26 05:24:38', '2025-11-26 05:24:38'),
(5, 'Melvin Gardner', 'Dolorum tempor esse', 665.00, 360, 'Similique dolores vo', '2025-11-26 05:24:42', '2025-11-26 05:24:42'),
(6, 'Dahlia Burns', 'Laborum aute illo al', 741.00, 586, 'Proident explicabo', '2025-11-26 05:24:47', '2025-11-26 05:24:47');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
