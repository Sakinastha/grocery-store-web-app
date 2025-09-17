-- phpMyAdmin SQL Dump
-- version 5.1.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Apr 15, 2025 at 09:11 PM
-- Server version: 5.7.24
-- PHP Version: 8.3.1

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `grocery_store`
--

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `created_at`) VALUES
(1, 'sakina shrestha', 'sakustha12@gmail.com', '$2y$10$TOQ58BAXvqTlHkou09T66.tpWz0VU71LTsaOm0vi5L9UCPgaH.Ivi', '2025-04-13 23:54:20'),
(2, 'Aayush Stha', 'aauysh3@gmail.com', '$2y$10$XSokcLyY7YwJB3k7HOB.lOoyyl6Q3vsCjJvtjPgudldnDm3fcB5zy', '2025-04-13 23:56:13'),
(3, 'rama rai', 'localgrocerpro@gmail.com', '$2y$10$Pun6ynOzplt2iH23ZGh7U.onSvyiwQ72cbwtfzDcVhLQDaURXGrcO', '2025-04-13 23:57:20'),
(4, 'kim jennie', 'jennie.kim123@gmail.com', '$2y$10$uGdaWA6KctlUcGb/6urRmO5ksm2t5cQ1Qvtf2qa6Zj8AJCGjNKD.C', '2025-04-13 23:59:53'),
(5, 'sarala shrestha', 'sarala2@gmail.com', '$2y$10$ub4wHvwFZuPBK006K7MagOPhB/NQVyP6G4o9saRBGoXwOI77U9ZT2', '2025-04-14 00:00:43'),
(6, 'junghwan hyo', 'junghwanhyo2@gmail.com', '$2y$10$K868IyJH0B1eUeUlVD/yDuFBbMqDGzxCJlCAaiOjc1bltkSYC7rIe', '2025-04-14 00:01:21'),
(7, 'melon lili', 'melonlili@gmail.com', '$2y$10$zX0djFvo3jKRCC6jOWsNhukXqnSywYIVwR8wWDPU5/.QB9J0WIX/q', '2025-04-14 00:01:42'),
(8, 'franky tyler', 'tyler@gmail.com', '$2y$10$TNfuCNUVNeq6herp9etnJuvfaH5xS4DFgt6UtVx/yQsg8k/TFmqtu', '2025-04-14 00:01:59'),
(9, 'lalisa manoban', 'lalisa@gmail.com', '$2y$10$c3lmPjp5FadDgQMjLtUA5exoRiVl2l5scLU04CMAEbNUAkPFSa8W.', '2025-04-14 00:02:16'),
(10, 'rose gurung', 'rolisa@gmail.com', '$2y$10$JZk1R6MUv2rj7mG82F0sCepifZbPDuAyg0QC38GaKyhmKOZH3aGhq', '2025-04-14 00:02:41'),
(11, 'rama gurung', 'rama23@gmail.com', '$2y$10$heLfcAAYel624m9cZ9dxUOcQozwlSohv0fDsIWzyjq9pHGvDZPP66', '2025-04-14 19:13:56'),
(12, 'halsey kaif', 'hasley23@gmail.com', '$2y$10$5srZaPuXcPPVNdyRlkJOMevqCq4segkftirk.TjcNFqKIkU76SOIK', '2025-04-15 08:15:49'),
(13, 'haruto watanabe', 'haruto23@gmail.com', '$2y$10$Qhj5jX5/YmOx6UCvcDMH5ucPAfS2/ebgp4RK03c9qGBVPMFhStvXm', '2025-04-15 21:00:34');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
