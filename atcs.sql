-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 16, 2023 at 07:53 AM
-- Server version: 10.4.21-MariaDB
-- PHP Version: 7.3.31

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `atcs`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin_login`
--

CREATE TABLE `admin_login` (
  `id` int(11) NOT NULL,
  `admin_user` varchar(55) NOT NULL,
  `admin_pwd` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `admin_login`
--

INSERT INTO `admin_login` (`id`, `admin_user`, `admin_pwd`) VALUES
(1, 'admin', '12345');

-- --------------------------------------------------------

--
-- Table structure for table `details`
--

CREATE TABLE `details` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `address` varchar(255) NOT NULL,
  `phone` int(11) NOT NULL,
  `carNumber` varchar(50) NOT NULL,
  `car_type` varchar(50) NOT NULL,
  `accountNumber` text NOT NULL,
  `tollAmount` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `details`
--

INSERT INTO `details` (`id`, `name`, `address`, `phone`, `carNumber`, `car_type`, `accountNumber`, `tollAmount`) VALUES
(1, 'Mr.sakib', 'house #92, road #11/a, dhanmondi r/a, 1209', 1396885746, 'ঢাকা মেট্রো ব ১২-৬৩৬৩', 'Bus', '4170334036814679', 2000),
(2, 'Mr. Nuruzzaman Miah', 'ibrahim mansion (2nd floor), room # 10, purana paltan, 1000', 1798098981, 'ঢাকা মেট্রো ব ১২-৪৮৮৫', 'Bus', '9686756495863546', 3000),
(3, 'Mr. Rasel Ahammed', 'circle 1, gulshan 1, 1212', 1787230912, 'ঢাকা মেট্রো ব ১২-৮৫৮৫', 'Bus', '8761340123416547', 4000);

-- --------------------------------------------------------

--
-- Table structure for table `scanning_details`
--

CREATE TABLE `scanning_details` (
  `id` int(11) NOT NULL,
  `name` varchar(55) NOT NULL,
  `address` varchar(11) NOT NULL,
  `phone` int(11) NOT NULL,
  `reg` varchar(55) NOT NULL,
  `car_type` varchar(55) NOT NULL,
  `account_num` int(100) NOT NULL,
  `toll_amount` int(11) NOT NULL,
  `date&time` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `scanning_details`
--

INSERT INTO `scanning_details` (`id`, `name`, `address`, `phone`, `reg`, `car_type`, `account_num`, `toll_amount`, `date&time`) VALUES
(1, 'Mr.sakib', 'house #92, ', 1396885746, 'ঢাকা মেট্রো ব ১২-৬৩৬৩', 'Bus', 2147483647, 2000, '2023-06-14 21:08:05'),
(2, 'Mr.sakib', 'house #92, ', 1396885746, 'ঢাকা মেট্রো ব ১২-৬৩৬৩', 'Bus', 2147483647, 2000, '2023-06-14 21:08:30'),
(3, 'Mr.sakib', 'house #92, ', 1396885746, 'ঢাকা মেট্রো ব ১২-৬৩৬৩', 'Bus', 2147483647, 2000, '2023-06-14 21:08:33'),
(4, 'Mr.sakib', 'house #92, ', 1396885746, 'ঢাকা মেট্রো ব ১২-৬৩৬৩', 'Bus', 2147483647, 2000, '2023-06-14 21:56:59'),
(5, 'Mr.sakib', 'house #92, ', 1396885746, 'ঢাকা মেট্রো ব ১২-৬৩৬৩', 'Bus', 2147483647, 2000, '2023-06-14 21:57:02'),
(6, 'Mr.sakib', 'house #92, ', 1396885746, 'ঢাকা মেট্রো ব ১২-৬৩৬৩', 'Bus', 2147483647, 2000, '2023-06-14 21:57:12'),
(7, 'Mr.sakib', 'house #92, ', 1396885746, 'ঢাকা মেট্রো ব ১২-৬৩৬৩', 'Bus', 2147483647, 2000, '2023-06-14 21:57:31'),
(8, '', '', 0, '', '', 0, 0, '2023-06-14 21:57:34'),
(9, 'Mr.sakib', 'house #92, ', 1396885746, 'ঢাকা মেট্রো ব ১২-৬৩৬৩', 'Bus', 2147483647, 2000, '2023-06-14 21:57:50'),
(10, 'Mr.sakib', 'house #92, ', 1396885746, 'ঢাকা মেট্রো ব ১২-৬৩৬৩', 'Bus', 2147483647, 2000, '2023-06-14 21:58:00'),
(11, '', '', 0, '', '', 0, 0, '2023-06-14 21:58:09'),
(12, 'Mr.sakib', 'house #92, ', 1396885746, 'ঢাকা মেট্রো ব ১২-৬৩৬৩', 'Bus', 2147483647, 2000, '2023-06-14 21:58:31'),
(13, 'Mr.sakib', 'house #92, ', 1396885746, 'ঢাকা মেট্রো ব ১২-৬৩৬৩', 'Bus', 2147483647, 2000, '2023-06-15 20:24:09'),
(14, 'Mr.sakib', 'house #92, ', 1396885746, 'ঢাকা মেট্রো ব ১২-৬৩৬৩', 'Bus', 2147483647, 2000, '2023-06-15 20:24:48');

-- --------------------------------------------------------

--
-- Table structure for table `totalcollection`
--

CREATE TABLE `totalcollection` (
  `id` int(11) NOT NULL,
  `totalAmount` int(11) NOT NULL,
  `date` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `totalcollection`
--

INSERT INTO `totalcollection` (`id`, `totalAmount`, `date`) VALUES
(1, 401000, '2023-06-14 06:55:34');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin_login`
--
ALTER TABLE `admin_login`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `details`
--
ALTER TABLE `details`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `scanning_details`
--
ALTER TABLE `scanning_details`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `totalcollection`
--
ALTER TABLE `totalcollection`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin_login`
--
ALTER TABLE `admin_login`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `details`
--
ALTER TABLE `details`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `scanning_details`
--
ALTER TABLE `scanning_details`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `totalcollection`
--
ALTER TABLE `totalcollection`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
