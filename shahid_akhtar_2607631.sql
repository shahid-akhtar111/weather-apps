-- phpMyAdmin SQL Dump
-- version 4.9.0.1
-- https://www.phpmyadmin.net/
--
-- Host: sql106.infinityfree.com
-- Generation Time: Jan 31, 2026 at 07:13 AM
-- Server version: 11.4.9-MariaDB
-- PHP Version: 7.2.22

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `if0_41011850_shahidweather`
--

-- --------------------------------------------------------

--
-- Table structure for table `weather_data`
--

CREATE TABLE `weather_data` (
  `id` int(11) NOT NULL,
  `city` varchar(100) DEFAULT NULL,
  `temperature` float DEFAULT NULL,
  `weather_main` varchar(50) DEFAULT NULL,
  `weather_description` varchar(100) DEFAULT NULL,
  `weather_icon` varchar(10) DEFAULT NULL,
  `humidity` int(11) DEFAULT NULL,
  `pressure` int(11) DEFAULT NULL,
  `wind_speed` float DEFAULT NULL,
  `wind_deg` float DEFAULT NULL,
  `weather_date` date DEFAULT NULL,
  `last_updated` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `weather_data`
--

INSERT INTO `weather_data` (`id`, `city`, `temperature`, `weather_main`, `weather_description`, `weather_icon`, `humidity`, `pressure`, `wind_speed`, `wind_deg`, `weather_date`, `last_updated`) VALUES
(24, 'Goa', 29.21, 'Clear', 'clear sky', '01d', 48, 1012, 3.47, 278, '2026-01-30', '2026-01-30 12:03:05'),
(25, 'Japan', 3.24, 'Clouds', 'few clouds', '02n', 35, 1018, 8.75, 350, '2026-01-30', '2026-01-30 12:03:21'),
(26, 'New York', -12.47, 'Clear', 'clear sky', '01n', 57, 1023, 9.26, 300, '2026-01-30', '2026-01-30 12:03:41'),
(5, 'London', 6.7, 'Clouds', 'overcast clouds', '04n', 93, 990, 5.66, 90, '2026-01-30', '2026-01-31 03:44:01'),
(6, 'kalaiya', 16.92, 'Clouds', 'clear sky', '01d', 46, 1017, 3.93, 256, '2026-01-30', '2026-01-31 03:44:16'),
(27, 'Janakpur', 19.52, 'Clouds', 'few clouds', '02n', 52, 1016, 2.9, 271, '2026-01-30', '2026-01-30 12:04:04'),
(28, 'Tokyo', 2.18, 'Clouds', 'few clouds', '02n', 34, 1018, 8.75, 350, '2026-01-30', '2026-01-30 16:02:07'),
(29, 'Rampur', 16.05, 'Clouds', 'scattered clouds', '03n', 54, 1016, 2.89, 259, '2026-01-30', '2026-01-30 13:15:20'),
(30, 'Shahid', 19, 'Clouds', 'broken clouds', '04d', 34, 1018, 1.83, 145, '2026-01-30', '2026-01-30 13:17:00'),
(31, 'Raxaul', 16.44, 'Clouds', 'broken clouds', '04n', 64, 1017, 3.04, 265, '2026-01-30', '2026-01-30 14:07:25'),
(32, 'Mustang', -3.37, 'Clouds', 'few clouds', '02d', 73, 1030, 2.06, 290, '2026-01-30', '2026-01-31 03:43:40'),
(33, 'Manang', -1.16, 'Clouds', 'few clouds', '02n', 42, 1030, 5.52, 3, '2026-01-30', '2026-01-31 03:43:30'),
(34, 'Kathmandu', 12.12, 'Mist', 'mist', '50d', 76, 1020, 0, 0, '2026-01-30', '2026-01-31 03:42:54'),
(35, 'Lalitpur', 12.21, 'Mist', 'mist', '50d', 76, 1020, 0, 0, '2026-01-30', '2026-01-31 03:43:16'),
(36, 'London', 9.28, 'Clouds', 'scattered clouds', '03d', 89, 997, 2.24, 228, '2026-01-31', '2026-01-31 12:12:05');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `weather_data`
--
ALTER TABLE `weather_data`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_city_date` (`city`,`weather_date`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `weather_data`
--
ALTER TABLE `weather_data`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
