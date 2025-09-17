-- phpMyAdmin SQL Dump
-- version 5.1.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Apr 22, 2025 at 10:58 PM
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
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `description` text,
  `image_path` varchar(100) NOT NULL,
  `stock` int(11) DEFAULT '0',
  `category` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `price`, `description`, `image_path`, `stock`, `category`) VALUES
(1, 'Fresh Apples', '1.49', 'Sweet and juicy apples', 'images/apples.png', 90, 'Fruits'),
(2, 'Fresh Grapes', '2.49', 'Sweet seedless grapes', 'images/grapes.png', 50, 'Fruits'),
(3, 'Fresh Bananas', '0.59', 'Ready-to-eat bananas', 'images/bananas.png', 80, 'Fruits'),
(4, 'Watermelon', '4.99', 'Large juicy watermelon', 'images/watermelon.png', 30, 'Fruits'),
(5, 'Oranges', '0.89', 'Refreshing oranges', 'images/oranges.png', 70, 'Fruits'),
(6, 'Strawberries', '3.99', 'Sweet red strawberries', 'images/strawberries.png', 40, 'Fruits'),
(7, 'Blackberries', '4.49', 'Fresh organic blackberries', 'images/blackberries.png', 35, 'Fruits'),
(8, 'Fresh Tomatoes', '0.49', 'Plump and juicy tomatoes', 'images/tomatoes.png', 80, 'Vegetables'),
(9, 'Potatoes', '0.39', 'Versatile brown potatoes', 'images/potatoes.png', 100, 'Vegetables'),
(10, 'Cucumber', '0.59', 'Cool and crisp cucumbers', 'images/cucumbers.png', 60, 'Vegetables'),
(11, 'Carrots', '0.29', 'Bright orange carrots', 'images/carrots.png', 90, 'Vegetables'),
(12, 'Cabbage', '1.29', 'Fresh green cabbage', 'images/cabbage.png', 50, 'Vegetables'),
(13, 'Lettuce', '0.99', 'Crisp and clean lettuce', 'images/lettuce.png', 40, 'Vegetables'),
(14, 'Green Onions', '0.79', 'Zesty green onions', 'images/green onion.png', 70, 'Vegetables'),
(15, 'Chicken Breast', '5.99', 'Boneless chicken breasts', 'images/chicken breasts.png', 40, 'Meats'),
(16, 'Chicken Thighs', '4.99', 'Juicy chicken thighs', 'images/chicken thighs.png', 35, 'Meats'),
(17, 'Whole Chicken', '8.99', 'Whole raw chicken', 'images/whole chicken.png', 25, 'Meats'),
(18, 'Pork Belly', '6.99', 'Flavorful pork belly', 'images/pork belly.png', 30, 'Meats'),
(19, 'Chicken Gizzards', '3.99', 'Cleaned chicken gizzards', 'images/chicken gizzards.png', 45, 'Meats'),
(20, 'Beef', '9.99', 'Fresh beef cuts', 'images/raw beef meat.png', 35, 'Meats'),
(21, 'Lamb', '12.99', 'Premium lamb meat', 'images/lamb.png', 20, 'Meats');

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
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
