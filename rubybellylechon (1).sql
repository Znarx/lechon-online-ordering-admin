-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 05, 2025 at 09:32 AM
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
-- Database: `rubybellylechon`
--

-- --------------------------------------------------------

--
-- Table structure for table `acustomer`
--

CREATE TABLE `acustomer` (
  `customerid` int(11) NOT NULL,
  `fullname` varchar(255) NOT NULL,
  `emailaddress` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `contactNumber` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `acustomer`
--

INSERT INTO `acustomer` (`customerid`, `fullname`, `emailaddress`, `password`, `address`, `contactNumber`) VALUES
(3, 'frrf', 'frrfrf', '', '', '2147483647'),
(6, 'Francis Resurreccion', 'francis.resurreccion@hcdc.edu.ph', '$2b$10$oPxdL01NLTdJZoqsxmqBmOPtQb1SmMD4TcbSJbRfsecz3/LvqRptu', NULL, '09611345280'),
(7, 'Francis Resurreccion', 'francis.resurreccion1@hcdc.edu.ph', '$2b$10$GSfXk4HEqxlRKUJ9qDdvbusScwNkd94zkhcBLsSSAA81dsb6DIS0i', NULL, '09611345280'),
(8, 'Lea Datcho', 'lea.datcho@hcdc.edu.ph', '$2b$10$M1dIxjqAspf7qGXZUSO4meVleTtyq.T5ERi0FidBJMv4OL9OKqiI2', NULL, '09611345280'),
(9, 'chris', 'brown@gmail.com', '$2b$10$DZ2SqvIwG8noEdf7xZVbw.3ylAMA9sXviJmQuTtSrQdRfY1.7y8/u', NULL, '09478236'),
(10, 'Franz franz', 'franz123@gmail.com', '$2b$10$l4dqYmnYmqVESPhQ2v0OyO7XTnz.wDZaXXHWxTpn4sTXaZq4HKpbG', 'davao', '09611345280');

-- --------------------------------------------------------

--
-- Table structure for table `adelivery`
--

CREATE TABLE `adelivery` (
  `deliverid` int(11) NOT NULL,
  `customerid` int(11) NOT NULL,
  `productid` int(11) NOT NULL,
  `payment` double NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `Id` int(11) UNSIGNED NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `pin` varchar(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`Id`, `username`, `password`, `pin`) VALUES
(1, 'admin', 'admin123', '1234');

-- --------------------------------------------------------

--
-- Table structure for table `aproducts`
--

CREATE TABLE `aproducts` (
  `productid` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `imageUrl` varchar(255) DEFAULT NULL,
  `category` varchar(100) DEFAULT NULL,
  `deleted` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `aproducts`
--

INSERT INTO `aproducts` (`productid`, `name`, `description`, `imageUrl`, `category`, `deleted`) VALUES
(1, 'Lechon Belly', 'Delicious lechon belly', 'https://partybashcatering.com/wp-content/uploads/2021/06/lechon-2.jpg', 'Lechon', 0),
(2, 'Lechon Baboy', 'Whole roasted pig', 'https://proudlyfilipino.com/wp-content/uploads/2020/12/Untitled-design-2022-07-23T090201.190.jpg', 'Lechon', 1),
(4, 'Lumpia', 'Lumpia Wrapper', 'none', 'Lumpia', 1);

-- --------------------------------------------------------

--
-- Table structure for table `aproducts_lechon`
--

CREATE TABLE `aproducts_lechon` (
  `productlechon_id` int(11) NOT NULL,
  `type` varchar(100) DEFAULT NULL,
  `weight` varchar(50) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `image_url` text DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `quantity` int(11) DEFAULT 0,
  `deleted` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `aproducts_lechon`
--

INSERT INTO `aproducts_lechon` (`productlechon_id`, `type`, `weight`, `description`, `image_url`, `price`, `quantity`, `deleted`) VALUES
(1, 'Lechon Manok', '3kg', 'lami sya', 'https://proudlyfilipino.com/wp-content/uploads/2020/12/Untitled-design-2022-07-23T090201.190.jpg', 1000.00, 8, 0);

-- --------------------------------------------------------

--
-- Table structure for table `aproducts_viands`
--

CREATE TABLE `aproducts_viands` (
  `productviands_id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `image_url` text DEFAULT NULL,
  `serves` varchar(50) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `quantity` int(11) DEFAULT 0,
  `deleted` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `aproducts_viands`
--

INSERT INTO `aproducts_viands` (`productviands_id`, `name`, `description`, `image_url`, `serves`, `price`, `quantity`, `deleted`) VALUES
(1, 'Lumpia', 'Crispy lumpia pack', 'https://64.media.tumblr.com/4ebbf75b1658c95462dd36fdeabe88ee/tumblr_nyoe068lcr1qi8hw1o1_500.jpg?fbclid=IwZXh0bgNhZW0CMTEAAR2UR4OXw_mRazqmbMcOfTXcmVtzhfifH59MtMA8oZUf-MckeKjiEdeNImQ_aem_zC7wnknqAIFvwzwnyuZ7jg', '4 pax', 350.00, 14, 0);

-- --------------------------------------------------------

--
-- Table structure for table `aproduct_prices`
--

CREATE TABLE `aproduct_prices` (
  `priceid` int(11) NOT NULL,
  `productid` int(11) DEFAULT NULL,
  `weight` varchar(50) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `aproduct_prices`
--

INSERT INTO `aproduct_prices` (`priceid`, `productid`, `weight`, `price`, `description`) VALUES
(1, 1, '3 kgs', 1800.00, 'Delicious Lechon Belly, perfect for small gatherings.'),
(2, 1, '4 kgs', 2200.00, 'A medium-sized Lechon Belly, great for family celebrations.'),
(3, 1, '5 kgs', 2600.00, 'Large Lechon Belly, ideal for parties.'),
(4, 1, '6 kgs', 2900.00, 'Extra large Lechon Belly for bigger events.'),
(5, 2, '12-14 kgs', 3600.00, 'Lechon Baboy serving 10-12 pax, perfect for festive occasions.'),
(6, 2, '15-19 kgs', 4500.00, 'Lechon Baboy serving more guests, great for larger gatherings.'),
(7, 2, '20-22 kgs', 5000.00, 'Ideal for big parties, serving ample portions for all.'),
(8, 2, '30-35 kgs', 7000.00, 'Extra large Lechon Baboy, serves a big crowd with delight.'),
(16, 2, '', 0.00, '');

-- --------------------------------------------------------

--
-- Table structure for table `astaff`
--

CREATE TABLE `astaff` (
  `staffid` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `position` varchar(255) NOT NULL,
  `contact` varchar(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `astaff`
--

INSERT INTO `astaff` (`staffid`, `name`, `position`, `contact`) VALUES
(1, 'Francis Resurreccion', 'Manager', '09611345280'),
(2, 'Glenndely Pikitpikit', 'Manager', '09222222222');

-- --------------------------------------------------------

--
-- Table structure for table `asupplier`
--

CREATE TABLE `asupplier` (
  `supplierid` int(11) NOT NULL,
  `name` varchar(11) NOT NULL,
  `amount` int(11) NOT NULL,
  `quantity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `orderid` int(11) NOT NULL,
  `tracking_number` varchar(20) DEFAULT NULL,
  `customerid` int(11) NOT NULL,
  `productid` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `date` timestamp NOT NULL DEFAULT current_timestamp(),
  `total_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `status` enum('order_placed','processing','out_for_delivery','delivered','cancelled') DEFAULT 'order_placed',
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  `payment_method` varchar(50) DEFAULT NULL,
  `delivery_address` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`orderid`, `tracking_number`, `customerid`, `productid`, `quantity`, `date`, `total_amount`, `status`, `deleted`, `payment_method`, `delivery_address`) VALUES
(1, 'LCH487067262', 9, 0, 0, '2024-10-23 14:24:47', 4050.00, 'order_placed', 0, 'COD', 'Davao City'),
(2, 'LCH349287885', 9, 0, 0, '2024-10-23 14:39:09', 4050.00, 'order_placed', 0, 'Gcash', ''),
(3, 'LCH118813816', 9, 0, 0, '2024-10-23 14:51:58', 1850.00, 'order_placed', 0, 'Gcash', 'Quirino'),
(4, 'LCH436249119', 9, 0, 0, '2024-10-23 15:30:36', 1850.00, 'order_placed', 0, 'Gcash', 'Bunawan City'),
(5, 'LCH164293243', 9, 0, 0, '2024-10-23 15:59:24', 20050.00, 'order_placed', 0, 'COD', 'Cuidad Del Sur'),
(6, 'LCH562477751', 9, 5, 2, '2024-10-23 16:22:42', 5850.00, 'order_placed', 0, 'Gcash', 'World City'),
(7, 'LCH232510803', 9, 2, 1, '2024-10-23 16:50:32', 5850.00, 'order_placed', 0, 'Gcash', 'diddy city'),
(8, 'LCH427667009', 9, 1, 4, '2024-10-23 16:53:47', 30050.00, 'order_placed', 0, 'Gcash', 'wassap'),
(17, 'TRK1764677955370643', 10, 0, 1, '2025-12-02 12:19:15', 400.00, 'cancelled', 1, 'COD', 'davao'),
(18, 'TRK1764678029025180', 10, 0, 2, '2025-12-02 12:20:29', 750.00, 'cancelled', 1, 'COD', 'davao'),
(19, 'TRK1764678191291404', 10, 0, 1, '2025-12-02 12:23:11', 400.00, 'cancelled', 1, 'COD', 'davao'),
(20, 'TRK1764915470910647', 10, 0, 1, '2025-12-05 06:17:50', 1050.00, 'delivered', 0, 'COD', 'davao'),
(21, 'TRK1764923132681685', 10, 0, 3, '2025-12-05 08:25:32', 1750.00, '', 0, 'COD', 'davao');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `orderid` int(11) NOT NULL,
  `product_type` enum('lechon','viands') NOT NULL,
  `productlechon_id` int(11) DEFAULT NULL,
  `productviands_id` int(11) DEFAULT NULL,
  `quantity` int(11) NOT NULL,
  `price_at_time` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `orderid`, `product_type`, `productlechon_id`, `productviands_id`, `quantity`, `price_at_time`) VALUES
(1, 17, 'viands', NULL, 1, 1, 350.00),
(2, 18, 'viands', NULL, 1, 2, 350.00),
(3, 19, 'viands', NULL, 1, 1, 350.00),
(4, 20, 'lechon', 1, NULL, 1, 1000.00),
(5, 21, 'lechon', 1, NULL, 1, 1000.00),
(6, 21, 'viands', NULL, 1, 2, 350.00);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `acustomer`
--
ALTER TABLE `acustomer`
  ADD PRIMARY KEY (`customerid`);

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`Id`);

--
-- Indexes for table `aproducts`
--
ALTER TABLE `aproducts`
  ADD PRIMARY KEY (`productid`);

--
-- Indexes for table `aproducts_lechon`
--
ALTER TABLE `aproducts_lechon`
  ADD PRIMARY KEY (`productlechon_id`);

--
-- Indexes for table `aproducts_viands`
--
ALTER TABLE `aproducts_viands`
  ADD PRIMARY KEY (`productviands_id`);

--
-- Indexes for table `aproduct_prices`
--
ALTER TABLE `aproduct_prices`
  ADD PRIMARY KEY (`priceid`),
  ADD KEY `productid` (`productid`);

--
-- Indexes for table `astaff`
--
ALTER TABLE `astaff`
  ADD PRIMARY KEY (`staffid`);

--
-- Indexes for table `asupplier`
--
ALTER TABLE `asupplier`
  ADD PRIMARY KEY (`supplierid`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`orderid`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `orderid` (`orderid`),
  ADD KEY `productlechon_id` (`productlechon_id`),
  ADD KEY `productviands_id` (`productviands_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `acustomer`
--
ALTER TABLE `acustomer`
  MODIFY `customerid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `Id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `aproducts`
--
ALTER TABLE `aproducts`
  MODIFY `productid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `aproducts_lechon`
--
ALTER TABLE `aproducts_lechon`
  MODIFY `productlechon_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `aproducts_viands`
--
ALTER TABLE `aproducts_viands`
  MODIFY `productviands_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `aproduct_prices`
--
ALTER TABLE `aproduct_prices`
  MODIFY `priceid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `astaff`
--
ALTER TABLE `astaff`
  MODIFY `staffid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `asupplier`
--
ALTER TABLE `asupplier`
  MODIFY `supplierid` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `orderid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `aproduct_prices`
--
ALTER TABLE `aproduct_prices`
  ADD CONSTRAINT `aproduct_prices_ibfk_1` FOREIGN KEY (`productid`) REFERENCES `aproducts` (`productid`) ON DELETE CASCADE;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`orderid`) REFERENCES `orders` (`orderid`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`productlechon_id`) REFERENCES `aproducts_lechon` (`productlechon_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `order_items_ibfk_3` FOREIGN KEY (`productviands_id`) REFERENCES `aproducts_viands` (`productviands_id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
