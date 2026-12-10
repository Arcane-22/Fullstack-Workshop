-- phpMyAdmin SQL Dump
-- version 5.2.3deb1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 09, 2026 at 04:15 PM
-- Server version: 11.8.6-MariaDB-5ubuntu0.1 from Ubuntu
-- PHP Version: 8.5.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `np03cs4a250072`
--

-- --------------------------------------------------------

--
-- Stand-in structure for view `course_details`
-- (See below for the actual view)
--
CREATE TABLE `course_details` (
`title` varchar(100)
,`duration_weeks` int(11)
,`level` varchar(20)
);

-- --------------------------------------------------------

--
-- Table structure for table `CustomerPhones`
--

CREATE TABLE `CustomerPhones` (
  `CustomerID` varchar(10) NOT NULL,
  `Phone` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `CustomerPhones`
--

INSERT INTO `CustomerPhones` (`CustomerID`, `Phone`) VALUES
('C01', '9841000001'),
('C01', '9841000009'),
('C02', '9862000002'),
('C03', '9803000004');

-- --------------------------------------------------------

--
-- Table structure for table `Customers`
--

CREATE TABLE `Customers` (
  `CustomerID` varchar(10) NOT NULL,
  `CustomerName` varchar(100) NOT NULL,
  `CustomerCity` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `Customers`
--

INSERT INTO `Customers` (`CustomerID`, `CustomerName`, `CustomerCity`) VALUES
('C01', 'Sunita Rai', 'Kathmandu'),
('C02', 'Rajan Thapa', 'Pokhara'),
('C03', 'Anisha Gurung', 'Lalitpur');

-- --------------------------------------------------------

--
-- Table structure for table `Orders`
--

CREATE TABLE `Orders` (
  `OrderID` int(11) NOT NULL,
  `CustomerID` varchar(10) NOT NULL,
  `ProductID` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `Orders`
--

INSERT INTO `Orders` (`OrderID`, `CustomerID`, `ProductID`) VALUES
(101, 'C01', 'P01'),
(102, 'C01', 'P02'),
(103, 'C02', 'P01');

-- --------------------------------------------------------

--
-- Table structure for table `Products`
--

CREATE TABLE `Products` (
  `ProductID` varchar(10) NOT NULL,
  `ProductName` varchar(100) NOT NULL,
  `Price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `Products`
--

INSERT INTO `Products` (`ProductID`, `ProductName`, `Price`) VALUES
('P01', 'Wireless Mouse', 850.00),
('P02', 'USB-C Cable', 350.00);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_KathmanduOrders`
-- (See below for the actual view)
--
CREATE TABLE `vw_KathmanduOrders` (
`customerName` varchar(100)
,`CustomerCity` varchar(50)
,`OrderID` int(11)
,`ProductName` varchar(100)
,`Price` decimal(10,2)
);

-- --------------------------------------------------------

--
-- Table structure for table `wp_announcements`
--

CREATE TABLE `wp_announcements` (
  `id` int(11) NOT NULL,
  `date_label` varchar(30) NOT NULL,
  `message` varchar(255) NOT NULL,
  `course_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `wp_announcements`
--

INSERT INTO `wp_announcements` (`id`, `date_label`, `message`, `course_id`) VALUES
(1, 'Dec 13-14', 'Geminid meteor shower peaks', 4),
(2, 'Dec 21', 'December solstice, the shortest day in the north', NULL),
(3, 'Dec 21-22', 'Ursid meteor shower peaks', 4),
(4, 'New', 'Lesson: Staying in orbit', 2);

-- --------------------------------------------------------

--
-- Table structure for table `wp_categories`
--

CREATE TABLE `wp_categories` (
  `id` int(11) NOT NULL,
  `level` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `wp_categories`
--

INSERT INTO `wp_categories` (`id`, `level`) VALUES
(1, 'Beginner'),
(2, 'Intermediate'),
(3, 'Advanced');

-- --------------------------------------------------------

--
-- Table structure for table `wp_courses`
--

CREATE TABLE `wp_courses` (
  `id` int(11) NOT NULL,
  `title` varchar(100) NOT NULL,
  `description` varchar(255) NOT NULL,
  `img` varchar(255) NOT NULL,
  `alt` varchar(255) NOT NULL,
  `btn_text` varchar(25) NOT NULL,
  `duration_weeks` int(11) NOT NULL,
  `category_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `wp_courses`
--

INSERT INTO `wp_courses` (`id`, `title`, `description`, `img`, `alt`, `btn_text`, `duration_weeks`, `category_id`) VALUES
(1, 'Solar System 101', 'Tour the sun, eight planets and their moons.', 'assets/images/solar-system.jpg', 'The sun and eight planets orbiting it', 'Start here', 4, 1),
(2, 'Rockets and Spaceflight', 'From launch to orbit, how we leave Earth.', 'assets/images/rocket.jpg', 'A space shuttle on the launch pad', 'Open', 3, 2),
(3, 'Stars and Galaxies', 'How stars are born, live and die.', 'assets/images/galaxy.jpg', 'The Milky Way glowing across a starry sky', 'Open', 5, 2),
(4, 'Stargazing Basics', 'Find planets and constellations by eye.', 'assets/images/gazing.jpg', 'A constellation outlined against the night sky', 'Open', 2, 1);

-- --------------------------------------------------------

--
-- Table structure for table `wp_topics`
--

CREATE TABLE `wp_topics` (
  `id` int(11) NOT NULL,
  `title` varchar(100) NOT NULL,
  `description` varchar(255) NOT NULL,
  `img` varchar(255) NOT NULL,
  `alt` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `wp_topics`
--

INSERT INTO `wp_topics` (`id`, `title`, `description`, `img`, `alt`) VALUES
(1, 'Planets', 'The eight worlds of our solar system.', 'assets/images/planets.jpg', 'The eight planets of the solar system lined up in order from the sun'),
(2, 'Moons', 'Natural satellites, from Luna to Europa.', 'assets/images/moons.jpg', 'Earth\'s moon glowing against a dark sky'),
(3, 'Stars', 'How they form, shine and fade.', 'assets/images/stars.jpg', 'Bright stars scattered across the night sky'),
(4, 'Galaxies', 'Billions of stars bound by gravity.', 'assets/images/galaxies.jpg', 'A spiral galaxy with glowing arms of stars'),
(5, 'Black Holes', 'Where gravity is so strong light can\'t escape.', 'assets/images/black-holes.jpg', 'A black hole bending glowing light around its dark center'),
(6, 'Comets and Asteroids', 'Icy and rocky leftovers from the early solar system.', 'assets/images/comets.jpg', 'A comet with a long glowing tail crossing the sky');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `CustomerPhones`
--
ALTER TABLE `CustomerPhones`
  ADD PRIMARY KEY (`CustomerID`,`Phone`);

--
-- Indexes for table `Customers`
--
ALTER TABLE `Customers`
  ADD PRIMARY KEY (`CustomerID`);

--
-- Indexes for table `Orders`
--
ALTER TABLE `Orders`
  ADD PRIMARY KEY (`OrderID`),
  ADD KEY `CustomerID` (`CustomerID`),
  ADD KEY `ProductID` (`ProductID`);

--
-- Indexes for table `Products`
--
ALTER TABLE `Products`
  ADD PRIMARY KEY (`ProductID`);

--
-- Indexes for table `wp_announcements`
--
ALTER TABLE `wp_announcements`
  ADD PRIMARY KEY (`id`),
  ADD KEY `course_id` (`course_id`);

--
-- Indexes for table `wp_categories`
--
ALTER TABLE `wp_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `wp_courses`
--
ALTER TABLE `wp_courses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `wp_topics`
--
ALTER TABLE `wp_topics`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `wp_announcements`
--
ALTER TABLE `wp_announcements`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `wp_categories`
--
ALTER TABLE `wp_categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `wp_courses`
--
ALTER TABLE `wp_courses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `wp_topics`
--
ALTER TABLE `wp_topics`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

-- --------------------------------------------------------

--
-- Structure for view `course_details`
--
DROP TABLE IF EXISTS `course_details`;

CREATE ALGORITHM=UNDEFINED DEFINER=`np03cs4a250072`@`localhost` SQL SECURITY DEFINER VIEW `course_details`  AS SELECT `c`.`title` AS `title`, `c`.`duration_weeks` AS `duration_weeks`, `ctg`.`level` AS `level` FROM (`wp_courses` `c` join `wp_categories` `ctg` on(`c`.`category_id` = `ctg`.`id`)) ;

-- --------------------------------------------------------

--
-- Structure for view `vw_KathmanduOrders`
--
DROP TABLE IF EXISTS `vw_KathmanduOrders`;

CREATE ALGORITHM=UNDEFINED DEFINER=`np03cs4a250072`@`localhost` SQL SECURITY DEFINER VIEW `vw_KathmanduOrders`  AS SELECT `c`.`CustomerName` AS `customerName`, `c`.`CustomerCity` AS `CustomerCity`, `o`.`OrderID` AS `OrderID`, `p`.`ProductName` AS `ProductName`, `p`.`Price` AS `Price` FROM ((`Customers` `c` join `Orders` `o` on(`o`.`CustomerID` = `c`.`CustomerID`)) join `Products` `p` on(`p`.`ProductID` = `o`.`ProductID`)) WHERE `c`.`CustomerCity` = 'Kathmandu' ;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `CustomerPhones`
--
ALTER TABLE `CustomerPhones`
  ADD CONSTRAINT `CustomerPhones_ibfk_1` FOREIGN KEY (`CustomerID`) REFERENCES `Customers` (`CustomerID`);

--
-- Constraints for table `Orders`
--
ALTER TABLE `Orders`
  ADD CONSTRAINT `Orders_ibfk_1` FOREIGN KEY (`CustomerID`) REFERENCES `Customers` (`CustomerID`),
  ADD CONSTRAINT `Orders_ibfk_2` FOREIGN KEY (`ProductID`) REFERENCES `Products` (`ProductID`);

--
-- Constraints for table `wp_announcements`
--
ALTER TABLE `wp_announcements`
  ADD CONSTRAINT `wp_announcements_ibfk_1` FOREIGN KEY (`course_id`) REFERENCES `wp_courses` (`id`);

--
-- Constraints for table `wp_courses`
--
ALTER TABLE `wp_courses`
  ADD CONSTRAINT `wp_courses_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `wp_categories` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
