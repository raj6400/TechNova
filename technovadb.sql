CREATE DATABASE IF NOT EXISTS `technovadb`;
USE `technovadb`;

-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Nov 21, 2026 at 07:02 AM
-- Server version: 8.0.30
-- PHP Version: 8.2.29

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `technovadb`
--

-- --------------------------------------------------------

--
-- Table structure for table `aspnetroleclaims`
--

CREATE TABLE `aspnetroleclaims` (
  `Id` int NOT NULL,
  `RoleId` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `ClaimType` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `ClaimValue` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `aspnetroles`
--

CREATE TABLE `aspnetroles` (
  `Id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Name` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `NormalizedName` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `ConcurrencyStamp` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `aspnetroles`
--

INSERT INTO `aspnetroles` (`Id`, `Name`, `NormalizedName`, `ConcurrencyStamp`) VALUES
('1f706b88-a36f-4fe5-b3bf-06a39c7095f7', 'Admin', 'ADMIN', NULL),
('420310da-3588-48b7-991d-78e220350931', 'Manager', 'MANAGER', NULL),
('f325f777-a46c-481d-b533-026e1572b75f', 'Customer', 'CUSTOMER', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `aspnetuserclaims`
--

CREATE TABLE `aspnetuserclaims` (
  `Id` int NOT NULL,
  `UserId` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `ClaimType` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `ClaimValue` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `aspnetuserlogins`
--

CREATE TABLE `aspnetuserlogins` (
  `LoginProvider` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `ProviderKey` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `ProviderDisplayName` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `UserId` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `aspnetuserroles`
--

CREATE TABLE `aspnetuserroles` (
  `UserId` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `RoleId` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `aspnetuserroles`
--

INSERT INTO `aspnetuserroles` (`UserId`, `RoleId`) VALUES
('15efadca-cc0d-4019-9254-52f25802d0e3', '1f706b88-a36f-4fe5-b3bf-06a39c7095f7'),
('ff579fc2-dff8-4dfc-bffc-df3e30affc22', '1f706b88-a36f-4fe5-b3bf-06a39c7095f7'),
('41f9b7cb-72a9-44e4-834e-f937987acada', 'f325f777-a46c-481d-b533-026e1572b75f');

-- --------------------------------------------------------

--
-- Table structure for table `aspnetusers`
--

CREATE TABLE `aspnetusers` (
  `Id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `FirstName` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `LastName` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Address` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `City` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `PostalCode` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `Country` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `ProfileImageUrl` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `DateOfBirth` datetime(6) DEFAULT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `IsActive` tinyint(1) NOT NULL,
  `UserName` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `NormalizedUserName` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `Email` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `NormalizedEmail` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `EmailConfirmed` tinyint(1) NOT NULL,
  `PasswordHash` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `SecurityStamp` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `ConcurrencyStamp` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `PhoneNumber` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `PhoneNumberConfirmed` tinyint(1) NOT NULL,
  `TwoFactorEnabled` tinyint(1) NOT NULL,
  `LockoutEnd` datetime(6) DEFAULT NULL,
  `LockoutEnabled` tinyint(1) NOT NULL,
  `AccessFailedCount` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `aspnetusers`
--

INSERT INTO `aspnetusers` (`Id`, `FirstName`, `LastName`, `Address`, `City`, `PostalCode`, `Country`, `ProfileImageUrl`, `DateOfBirth`, `CreatedAt`, `IsActive`, `UserName`, `NormalizedUserName`, `Email`, `NormalizedEmail`, `EmailConfirmed`, `PasswordHash`, `SecurityStamp`, `ConcurrencyStamp`, `PhoneNumber`, `PhoneNumberConfirmed`, `TwoFactorEnabled`, `LockoutEnd`, `LockoutEnabled`, `AccessFailedCount`) VALUES
('15efadca-cc0d-4019-9254-52f25802d0e3', 'System', 'Administrator', NULL, NULL, NULL, 'Pakistan', NULL, NULL, '2026-10-03 19:11:39.527142', 1, 'admin@TechNova.com', 'ADMIN@TECHNOVA.COM', 'admin@TechNova.com', 'ADMIN@TECHNOVA.COM', 1, 'AQAAAAIAAYagAAAAEAXrXVeEk/M5My7tsyEFK2xX8qc+m/F9Wo/5ju11H5puvhEeOEx3DjRMOkn4dkUyfg==', 'PAKDLQJPT2556XZI523C7K3E5YAHGKFQ', 'd8ac61e4-2bd8-408f-a739-6113ecccfa31', '+92-3143076781', 0, 0, NULL, 1, 0),
('41f9b7cb-72a9-44e4-834e-f937987acada', 'Raj ', 'Kikani', NULL, NULL, NULL, 'Pakistan', '/images/profiles/e52f9e95-1f53-4525-8232-d1d853bfdd13.png', NULL, '2026-10-30 16:20:10.082481', 1, 'rajpatel6872@gmail.com', 'RAJPATEL6872@GMAIL.COM', 'rajpatel6872@gmail.com', 'RAJPATEL6872@GMAIL.COM', 1, 'AQAAAAIAAYagAAAAEPmpGylqnUrgseCFXFUkumjecte0JWVFgnpWCUCXEtfRwgggsQHDtCQXqsz1NLICIA==', 'K4TXMYJASKZ2QXXAPCWZOPRMLTWVCLMP', 'd6aa0721-627e-45af-bf06-95c12975310f', '9106848736', 0, 0, NULL, 1, 0),
('ff579fc2-dff8-4dfc-bffc-df3e30affc22', 'System', 'Administrator', NULL, NULL, NULL, 'Pakistan', NULL, NULL, '2026-10-03 13:33:18.202893', 1, 'admin@mobileshop.com', 'ADMIN@MOBILESHOP.COM', 'admin@mobileshop.com', 'ADMIN@MOBILESHOP.COM', 1, 'AQAAAAIAAYagAAAAEJP0agl+GzGDRyrNBFJzV+nFEfl2/doMrFhy8yiZ3Fxv0SOvY0yfm5D3LHps8rUjXg==', '2LVB7YVKMLNAFN3I3OSGEDDWYUGBBVWX', 'd89ae042-3483-404a-a774-aab14e79f7bb', '+92-3143076781', 0, 0, NULL, 1, 0);

-- --------------------------------------------------------

--
-- Table structure for table `aspnetusertokens`
--

CREATE TABLE `aspnetusertokens` (
  `UserId` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `LoginProvider` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Value` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `Id` int NOT NULL,
  `Name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `LogoUrl` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `Country` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `WebsiteUrl` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `IsActive` tinyint(1) NOT NULL,
  `CreatedAt` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `brands`
--

INSERT INTO `brands` (`Id`, `Name`, `Description`, `LogoUrl`, `Country`, `WebsiteUrl`, `IsActive`, `CreatedAt`) VALUES
(1, 'Apple', 'Premium smartphones and devices', NULL, 'USA', 'https://www.apple.com', 1, '2026-10-02 23:43:44.000000'),
(2, 'Samsung', 'Innovative technology solutions', NULL, 'South Korea', 'https://www.samsung.com', 1, '2026-10-02 23:43:44.000000'),
(3, 'Xiaomi', 'High-quality at affordable prices', NULL, 'China', 'https://www.mi.com', 1, '2026-10-02 23:43:44.000000'),
(4, 'OnePlus', 'Flagship killer smartphones', NULL, 'China', 'https://www.oneplus.com', 1, '2026-10-02 23:43:44.000000'),
(5, 'Google', 'Pixel smartphones by Google', NULL, 'USA', 'https://store.google.com', 1, '2026-10-02 23:43:44.000000'),
(6, 'Hp', 'Leptop', NULL, 'China', 'https://www.hp.com', 1, '2026-10-02 23:43:44.000000'),
(7, 'Dell', 'Leptop', NULL, 'China', 'https://www.dell.com', 1, '2026-10-02 23:43:44.000000'),
(8, 'Asus ', 'Gaming Leptop', NULL, 'China', 'https://www.asus.com', 1, '2026-10-02 23:43:44.000000'),
(9, 'Lenovo', 'ThinkPad business computers, Yoga convertibles, and Legion gaming hardware.', NULL, 'China', 'https://www.lenovo.com', 1, '2026-11-11 20:41:43.028232'),
(10, 'ASUS', 'Innovative laptops, displays, components, and gaming devices.', NULL, 'Taiwan', 'https://www.asus.com', 1, '2026-11-11 20:41:43.028235'),
(11, 'Acer', 'Affordable laptops, monitors, and gaming computers for every lifestyle.', NULL, 'Taiwan', 'https://www.acer.com', 1, '2026-11-11 20:41:43.028235'),
(12, 'Sony', 'Premium cameras, headphones, televisions, and entertainment products.', NULL, 'Japan', 'https://www.sony.co.in', 1, '2026-11-11 20:41:43.028236'),
(13, 'LG', 'OLED televisions, monitors, appliances, and smart electronics.', NULL, 'South Korea', 'https://www.lg.com/in', 1, '2026-11-11 20:41:43.028238'),
(14, 'JBL', 'Wireless speakers and headphones with powerful, portable sound.', NULL, 'USA', 'https://in.jbl.com', 1, '2026-11-11 20:41:43.028238'),
(15, 'Canon', 'Digital cameras, lenses, and imaging solutions for creators.', NULL, 'Japan', 'https://in.canon', 1, '2026-11-11 20:41:43.028239'),
(16, 'Logitech', 'Keyboards, mice, webcams, and accessories for work and play.', NULL, 'Switzerland', 'https://www.logitech.com', 1, '2026-11-11 20:41:43.028240'),
(17, 'Nothing', 'Distinctive smartphones and audio products with a clean design language.', NULL, 'United Kingdom', 'https://in.nothing.tech', 1, '2026-11-11 20:41:43.028240'),
(18, 'Nintendo', 'Family-friendly consoles and games for shared entertainment.', NULL, 'Japan', 'https://www.nintendo.com', 1, '2026-11-11 20:41:43.028284'),
(19, 'Microsoft', 'Surface devices, Xbox gaming consoles, and productivity software for work and entertainment.', NULL, 'USA', 'https://www.microsoft.com/en-in', 1, '2026-11-17 20:11:24.319001');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `Id` int NOT NULL,
  `Name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `ImageUrl` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `DisplayOrder` int NOT NULL,
  `IsActive` tinyint(1) NOT NULL,
  `CreatedAt` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`Id`, `Name`, `Description`, `ImageUrl`, `DisplayOrder`, `IsActive`, `CreatedAt`) VALUES
(1, 'Smartphones', 'Latest smartphones from top brands', '/images/categories/smartphones.jpg', 1, 1, '2026-10-02 23:43:44.000000'),
(2, 'Feature Phones', 'Basic phones with essential features', '/images/categories/feature-phones.jpg', 2, 1, '2026-10-02 23:43:44.000000'),
(3, 'Accessories', 'Phone cases, chargers, and more', '/images/categories/accessories.jpg', 3, 1, '2026-10-02 23:43:44.000000'),
(4, 'Tablets', 'Tablets and iPads', '/images/categories/tablets.jpg', 4, 1, '2026-10-02 23:43:44.000000'),
(5, 'Raj', 'Raj', 'raj ', 5, 0, '2026-11-06 01:15:30.926012'),
(6, 'Laptops', 'Thin-and-light notebooks, professional workstations, and gaming laptops.', '/images/Products/11_pro.webp', 5, 1, '2026-11-11 20:41:42.898245'),
(7, 'Desktops', 'Powerful desktop computers for home, office, and creative work.', '/images/Products/18_pro.webp', 6, 1, '2026-11-11 20:41:42.898279'),
(8, 'Monitors', 'High-resolution displays for productivity, gaming, and content creation.', '/images/Products/26.webp', 7, 1, '2026-11-11 20:41:42.898279'),
(9, 'Audio', 'Headphones, earbuds, speakers, and audio accessories.', '/images/Products/duo.jpg', 8, 1, '2026-11-11 20:41:42.898280'),
(10, 'Televisions', 'Smart TVs and home-theater displays for immersive entertainment.', '/images/Products/18_pro_max.webp', 9, 1, '2026-11-11 20:41:42.898280'),
(11, 'Smartwatches', 'Connected watches for health, fitness, communication, and everyday use.', '/images/Products/11_pro_xl.webp', 10, 1, '2026-11-11 20:41:42.898281'),
(12, 'Cameras', 'Digital cameras and creator equipment for photos and video.', '/images/Products/26_ultra.webp', 11, 1, '2026-11-11 20:41:42.898281'),
(13, 'Gaming', 'Gaming consoles, controllers, and performance accessories.', '/images/Products/26_+.webp', 12, 1, '2026-11-11 20:41:42.898282'),
(14, 'Smartphones', 'Flagship and everyday smartphones with premium displays, cameras, and performance.', '/images/Products/11_pro.jpg', 5, 1, '2026-11-11 20:48:20.674433');

-- --------------------------------------------------------

--
-- Table structure for table `contactinfos`
--

CREATE TABLE `contactinfos` (
  `Id` int NOT NULL,
  `CompanyName` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Address` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Phone` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Email` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `WhatsApp` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `MapAddress` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `WorkingHours` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `Facebook` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `Instagram` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `Twitter` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `LinkedIn` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `Description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `contactinfos`
--

INSERT INTO `contactinfos` (`Id`, `CompanyName`, `Address`, `Phone`, `Email`, `WhatsApp`, `MapAddress`, `WorkingHours`, `Facebook`, `Instagram`, `Twitter`, `LinkedIn`, `Description`) VALUES
(1, 'TechNova', 'Rajkot, Gujarat, India', '9106848736', 'rajpatel6872@gmail.com', '9106848736', 'Rajkot, Gujarat, India', 'Monday - Saturday: 9 AM - 6 PM', NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `contactmessages`
--

CREATE TABLE `contactmessages` (
  `Id` int NOT NULL,
  `Name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Email` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Phone` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `Subject` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Message` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `IsRead` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orderitems`
--

CREATE TABLE `orderitems` (
  `Id` int NOT NULL,
  `Quantity` int NOT NULL,
  `UnitPrice` decimal(18,2) NOT NULL,
  `Discount` decimal(18,2) NOT NULL,
  `OrderId` int NOT NULL,
  `ProductId` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `orderitems`
--

INSERT INTO `orderitems` (`Id`, `Quantity`, `UnitPrice`, `Discount`, `OrderId`, `ProductId`) VALUES
(1, 1, 159999.00, 0.00, 1, 1),
(2, 1, 179999.00, 0.00, 1, 2),
(3, 1, 99999.00, 0.00, 2, 5),
(4, 1, 229999.00, 0.00, 3, 3),
(5, 1, 124990.00, 0.00, 4, 12);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `Id` int NOT NULL,
  `OrderNumber` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Subtotal` decimal(18,2) NOT NULL,
  `TaxAmount` decimal(18,2) NOT NULL,
  `ShippingCost` decimal(18,2) NOT NULL,
  `DiscountAmount` decimal(18,2) NOT NULL,
  `TotalAmount` decimal(18,2) NOT NULL,
  `Status` int NOT NULL,
  `PaymentStatus` int NOT NULL,
  `PaymentMethod` int NOT NULL,
  `TransactionId` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `ShippingAddress` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `ShippingCity` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `ShippingPostalCode` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `ShippingCountry` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `ShippingPhone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `Notes` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `OrderDate` datetime(6) NOT NULL,
  `ShippedDate` datetime(6) DEFAULT NULL,
  `DeliveredDate` datetime(6) DEFAULT NULL,
  `UserId` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `CustomerEmail` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '',
  `CustomerFirstName` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '',
  `CustomerLastName` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '',
  `ShippingAddress2` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `ShippingState` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`Id`, `OrderNumber`, `Subtotal`, `TaxAmount`, `ShippingCost`, `DiscountAmount`, `TotalAmount`, `Status`, `PaymentStatus`, `PaymentMethod`, `TransactionId`, `ShippingAddress`, `ShippingCity`, `ShippingPostalCode`, `ShippingCountry`, `ShippingPhone`, `Notes`, `OrderDate`, `ShippedDate`, `DeliveredDate`, `UserId`, `CustomerEmail`, `CustomerFirstName`, `CustomerLastName`, `ShippingAddress2`, `ShippingState`) VALUES
(1, 'ORD-20261102-111B8037', 339998.00, 61199.64, 0.00, 0.00, 401197.64, 4, 1, 4, NULL, 'abd', 'abd', 'abd', 'Pakistan', '9106848736', 'abd', '2026-11-02 08:35:52.238197', NULL, NULL, '41f9b7cb-72a9-44e4-834e-f937987acada', 'rajpatel6872@gmail.com', 'Raj ', 'Kikani', 'abd', 'abd'),
(2, 'ORD-20261102-DFB86E6E', 99999.00, 17999.82, 0.00, 0.00, 117998.82, 5, 1, 4, NULL, 'abd', 'abd', 'abd', 'Pakistan', '9106848736', NULL, '2026-11-02 09:46:29.480304', NULL, NULL, '41f9b7cb-72a9-44e4-834e-f937987acada', 'rajpatel6872@gmail.com', 'Raj ', 'Kikani', 'abd', 'abd'),
(3, 'ORD-20261102-BB435991', 229999.00, 41399.82, 0.00, 0.00, 271398.82, 3, 1, 4, NULL, 'abd', 'abd', 'abd', 'Pakistan', '9106848736', NULL, '2026-11-02 09:53:37.355293', NULL, NULL, '41f9b7cb-72a9-44e4-834e-f937987acada', 'rajpatel6872@gmail.com', 'Raj ', 'Kikani', 'abd', 'abd'),
(4, 'ORD-20261117-424B014C', 124990.00, 22498.20, 0.00, 0.00, 147488.20, 4, 1, 4, NULL, 'wrfgd', 'ewrt', 'ewrt', 'Pakistan', '9106848736', '3ewr4t5y6t', '2026-11-17 15:11:39.227190', NULL, NULL, '41f9b7cb-72a9-44e4-834e-f937987acada', 'rajpatel6872@gmail.com', 'Raj ', 'Kikani', 'esfrdgt', '3ewr4t');

-- --------------------------------------------------------

--
-- Table structure for table `productimages`
--

CREATE TABLE `productimages` (
  `Id` int NOT NULL,
  `ImageUrl` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `AltText` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `DisplayOrder` int NOT NULL,
  `IsMainImage` tinyint(1) NOT NULL,
  `ProductId` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `productimages`
--

INSERT INTO `productimages` (`Id`, `ImageUrl`, `AltText`, `DisplayOrder`, `IsMainImage`, `ProductId`) VALUES
(1, '/images/Products/18_pro.webp', 'Apple iPhone 18 Pro Front and Back', 1, 1, 1),
(2, '/images/Products/18_pro_max.webp', 'Apple iPhone 18 Pro Max Deep Burgundy', 1, 1, 2),
(3, '/images/Products/duo.jpg', 'Apple iPhone Fold Duo Open and Closed', 1, 1, 3),
(4, '/images/Products/26.webp', 'Samsung Galaxy S26 Cobalt Violet', 1, 1, 4),
(5, '/images/Products/26_+.webp', 'Samsung Galaxy S26+ Onyx Black', 1, 1, 5),
(6, '/images/Products/26_utlra.webp', 'Samsung Galaxy S26 Ultra with S Pen', 1, 1, 6),
(7, '/images/Products/11_pro.webp', 'Google Pixel 11 Pro Sage Green', 1, 1, 7),
(8, '/images/Products/11_pro_xl.webp', 'Google Pixel 11 Pro XL Obsidian Black', 1, 1, 8),
(9, '/images/Products/11_pro_fold.webp', 'Google Pixel 11 Pro Fold Open Foldable', 1, 1, 9);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `Id` int NOT NULL,
  `Name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Model` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `Description` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `ShortDescription` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `OriginalPrice` decimal(18,2) NOT NULL,
  `SalePrice` decimal(18,2) NOT NULL,
  `StockQuantity` int NOT NULL,
  `MainImageUrl` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `IsFeatured` tinyint(1) NOT NULL,
  `IsNewArrival` tinyint(1) NOT NULL,
  `IsBestseller` tinyint(1) NOT NULL,
  `IsActive` tinyint(1) NOT NULL,
  `CategoryId` int NOT NULL,
  `BrandId` int NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`Id`, `Name`, `Model`, `Description`, `ShortDescription`, `OriginalPrice`, `SalePrice`, `StockQuantity`, `MainImageUrl`, `IsFeatured`, `IsNewArrival`, `IsBestseller`, `IsActive`, `CategoryId`, `BrandId`, `CreatedAt`, `UpdatedAt`) VALUES
(1, 'Apple iPhone 18 Pro', 'A3291', 'The iPhone 18 Pro redefines mobile performance with Apple\'s breakthrough A19 Pro processor and second-generation 3-nanometer architecture. Built with aerospace-grade brushed titanium, it features a 6.3-inch Super Retina XDR display with Always-On and 120Hz ProMotion, an advanced 48MP Pro camera system with 5x optical telephoto zoom, and seamless all-day battery life.', 'A19 Pro 3nm chip, 48MP Triple Fusion Camera, 120Hz ProMotion Super Retina, Titanium Frame', 169999.00, 159999.00, 69, '/images/Products/18_pro.webp', 1, 1, 1, 1, 1, 1, '2026-10-03 14:10:49.000000', '2026-10-03 14:10:49.000000'),
(2, 'Apple iPhone 18 Pro Max', 'A3294', 'The pinnacle of Apple innovation. The iPhone 18 Pro Max introduces a cinematic 6.9-inch borderless Super Retina XDR display encased in sculpted Deep Burgundy titanium. Driven by the boundary-pushing A19 Pro silicon, this flagship features a groundbreaking 48MP telephoto quad-prism camera capable of up to 10x optical-quality zoom, studio-grade video recording, and class-leading battery endurance.', '6.9\" Super Retina XDR 120Hz, A19 Pro chip, 48MP Quad-Prism Camera, Deep Burgundy Titanium', 189999.00, 179999.00, 35, '/images/Products/18_pro_max.webp', 1, 1, 1, 1, 1, 1, '2026-10-03 14:10:49.000000', '2026-10-03 14:10:49.000000'),
(3, 'Apple iPhone Fold Duo', 'A3300', 'Apple\'s first revolutionary foldable smartphone. The iPhone Fold Duo seamlessly transitions from a compact 6.1-inch outer display to an expansive 7.9-inch foldable Ultra Retina XDR canvas with zero-crease titanium hinge mechanism. Powered by the A19 Pro chip with custom iOS hybrid multitasking, dual under-display cameras, and titanium ceramic construction.', 'Dual Ultra Retina OLED Displays, Zero-Crease Titanium Hinge, A19 Pro Flagship Power', 249999.00, 229999.00, 17, '/images/Products/duo.jpg', 1, 1, 0, 1, 1, 1, '2026-10-03 14:10:49.000000', '2026-10-03 14:10:49.000000'),
(4, 'Samsung Galaxy S26', 'SM-S941B', 'Sleek, pocketable perfection. The Samsung Galaxy S26 combines an ultra-compact form factor with raw flagship performance powered by the Snapdragon 8 Elite processor. Featuring an eye-catching Cobalt Violet matte glass finish, vibrant 6.2-inch Dynamic AMOLED 2X 1-120Hz display, 50MP AI-enhanced triple camera, and next-generation real-time Galaxy AI assistants.', '6.2\" Dynamic AMOLED 2X 120Hz, Snapdragon 8 Elite, Galaxy AI 2.0, Cobalt Violet', 89999.00, 84999.00, 55, '/images/Products/26.webp', 1, 1, 1, 1, 1, 2, '2026-10-03 14:10:49.000000', '2026-10-03 14:10:49.000000'),
(5, 'Samsung Galaxy S26+', 'SM-S946B', 'Engineered for maximum productivity and immersive streaming. The Galaxy S26+ features a large 6.7-inch Quad HD+ Dynamic AMOLED 2X display with razor-thin bezels in sophisticated Onyx Black. Equipped with Snapdragon 8 Elite, a heavy-duty 4900mAh battery supporting 45W Super Fast Charging, 50MP pro camera array, and full Galaxy AI productivity suite.', '6.7\" QHD+ Dynamic AMOLED 2X, Snapdragon 8 Elite, 4900mAh Battery, Onyx Black', 109999.00, 99999.00, 44, '/images/Products/26_+.webp', 1, 1, 0, 1, 1, 2, '2026-10-03 14:10:49.000000', '2026-10-03 14:10:49.000000'),
(6, 'Samsung Galaxy S26 Ultra', 'SM-S948B', 'The definitive Android smartphone. The Galaxy S26 Ultra brings ultimate creator and power-user capabilities with an embedded Bluetooth S Pen, a revolutionary 200MP Quad Telephoto camera with 100x Space Zoom, Corning Gorilla Armor anti-reflective glass, and grade-5 titanium frame in breathtaking Titanium Violet.', '200MP Quad Camera System, Built-in S Pen Stylus, Snapdragon 8 Elite, Titanium Violet', 149999.00, 139999.00, 60, '/images/Products/26_utlra.webp', 1, 1, 1, 1, 1, 2, '2026-10-03 14:10:49.000000', '2026-10-03 14:10:49.000000'),
(7, 'Google Pixel 11 Pro', 'G4X2A', 'Google\'s most intelligent pro phone yet. The Pixel 11 Pro combines Google\'s powerhouse custom Tensor G5 silicon with on-device Gemini Multimodal AI. Encased in a refined satin finish Sage Green with polished camera bar, it boasts a luminous 6.3-inch Super Actua LTPO display, 50MP pro triple camera with 30x Super Res Zoom, and Magic Editor audio/photo tools.', 'Google Tensor G5 with Gemini Nano AI, 50MP Pro Triple Camera, Super Actua Display, Sage Green', 109900.00, 99900.00, 32, '/images/Products/11_pro.webp', 1, 1, 1, 1, 1, 5, '2026-10-03 14:10:49.000000', '2026-10-03 14:10:49.000000'),
(8, 'Google Pixel 11 Pro XL', 'G4X3B', 'Maximum display real estate and untamed battery longevity. The Google Pixel 11 Pro XL features an expansive 6.8-inch Super Actua LTPO display pushing 3000 nits brightness, enveloped in classic Obsidian Black with matte back glass. Equipped with Tensor G5, 16GB RAM, an all-day 5060mAh battery with 37W charging, and Pixel\'s signature computational photography.', '6.8\" Super Actua 120Hz OLED, Tensor G5 AI, 5060mAh Battery, 37W Fast Charge, Obsidian Black', 124900.00, 114900.00, 28, '/images/Products/11_pro_xl.webp', 1, 1, 0, 1, 1, 5, '2026-10-03 14:10:49.000000', '2026-10-03 14:10:49.000000'),
(9, 'Google Pixel 11 Pro Fold', 'G5Y1C', 'Google\'s ultra-thin foldable powerhouse. The Pixel 11 Pro Fold opens into an expansive 8.0-inch Super Actua Flex inner displayÔÇöthe largest on any foldable phoneÔÇösupported by a high-strength gear-driven aerospace steel and aluminum hinge that opens completely flat. Driven by Tensor G5 with Split Screen App Pairing, dual selfie cameras, and Google AI magic.', '8.0\" Super Actua Flex Foldable Screen, Ultra-thin Hinge, Tensor G5 AI, Porcelain Gold', 179900.00, 169900.00, 20, '/images/Products/11_pro_fold.webp', 1, 1, 0, 1, 1, 5, '2026-10-03 14:10:49.000000', '2026-10-03 14:10:49.000000'),
(10, 'Apple MacBook Air M3 15-inch', 'MC9A4HN/A', 'The 15-inch MacBook Air combines the silent power of the Apple M3 chip with an expansive Liquid Retina display, all-day battery life, and a lightweight aluminium design.', 'M3 chip, 15.3-inch Liquid Retina display, 16GB RAM, 512GB SSD', 149900.00, 139990.00, 18, '/images/Products/11_pro.webp', 1, 1, 0, 1, 6, 1, '2026-11-11 20:48:20.788863', NULL),
(11, 'Dell Inspiron 14 Plus', '7440', 'A versatile productivity laptop with a sharp 2.5K display, Intel Core Ultra performance, fast SSD storage, and a comfortable backlit keyboard.', 'Core Ultra 7, 16GB RAM, 1TB SSD, 14-inch 2.5K display', 99990.00, 89990.00, 22, '/images/Products/18_pro.webp', 0, 0, 1, 1, 6, 7, '2026-11-11 20:48:20.789044', NULL),
(12, 'Lenovo Legion 5i Gaming Laptop', '83DG00', 'Built for competitive gaming and demanding creative work with a high-refresh-rate display, dedicated RTX graphics, and advanced cooling.', 'Core i7, RTX 4060, 16GB RAM, 1TB SSD, 165Hz display', 139990.00, 124990.00, 13, '/images/Products/26.webp', 1, 0, 0, 1, 6, 9, '2026-11-11 20:48:20.789062', NULL),
(13, 'HP Pavilion Plus 14', '14-ew', 'A premium everyday notebook with an OLED display, modern Intel processor, fast Wi-Fi 6E, and a compact design for work on the move.', 'Core Ultra 5, 16GB RAM, 512GB SSD, 14-inch OLED display', 89990.00, 79990.00, 20, '/images/Products/26_+.webp', 0, 1, 0, 1, 6, 6, '2026-11-11 20:48:20.789062', NULL),
(14, 'ASUS ROG Zephyrus G14', 'GA403', 'A compact premium gaming laptop with powerful Ryzen performance, GeForce RTX graphics, and a colour-accurate high-resolution display.', 'Ryzen 9, RTX 4070, 32GB RAM, 1TB SSD, 120Hz OLED', 199990.00, 179990.00, 8, '/images/Products/26_ultra.webp', 0, 0, 0, 1, 6, 10, '2026-11-11 20:48:20.789063', NULL),
(15, 'Nothing Phone (2a) Plus', 'A142', 'A distinctive mid-range smartphone with a smooth AMOLED display, capable dual cameras, clean Nothing OS software, and fast charging.', 'Dimensity 7350 Pro, 120Hz AMOLED, 50MP dual camera, 5G', 31999.00, 27999.00, 35, '/images/Products/11_pro_fold.webp', 0, 1, 0, 1, 14, 17, '2026-11-11 20:48:20.789066', NULL),
(16, 'Sony WH-1000XM5 Wireless Headphones', 'WH1000XM5', 'Industry-leading noise cancellation, rich high-resolution audio, and all-day comfort make these headphones ideal for travel and focused work.', 'Adaptive noise cancellation, 30-hour battery, multipoint Bluetooth', 34990.00, 29990.00, 26, '/images/Products/duo.jpg', 0, 0, 1, 1, 9, 12, '2026-11-11 20:48:20.789067', NULL),
(17, 'LG 55-inch OLED evo 4K Smart TV', 'OLED55C4', 'Experience cinematic contrast and vivid colour with a self-lit OLED panel, AI-powered picture processing, Dolby Vision, and a low-latency gaming mode.', '4K OLED evo, Dolby Vision, webOS, 120Hz gaming', 169990.00, 139990.00, 51, '/images/Products/18_pro_max.webp', 1, 0, 0, 1, 10, 13, '2026-11-11 20:48:20.789068', '2026-11-16 22:51:52.466078'),
(18, 'Apple Watch Series 10 GPS', 'MWWE3HN/A', 'A slim, powerful smartwatch with advanced health insights, fitness tracking, safety features, and a bright wide-angle display.', '46mm aluminium case, health tracking, GPS, fast charging', 46900.00, 42900.00, 28, '/images/Products/11_pro_xl.webp', 0, 0, 0, 1, 11, 1, '2026-11-11 20:48:20.789069', NULL),
(19, 'Canon EOS R50 Mirrorless Camera', 'EOSR50', 'Capture sharp photos and smooth 4K video with a compact mirrorless camera featuring fast autofocus, a flip-out screen, and creator-friendly controls.', '24.2MP APS-C sensor, 4K video, Dual Pixel autofocus', 74990.00, 67990.00, 12, '/images/Products/26_utlra.webp', 0, 1, 0, 1, 12, 15, '2026-11-11 20:48:20.789069', NULL),
(20, 'Logitech MX Keys S Combo', '920-011598', 'A refined wireless keyboard and mouse combo for multi-device productivity, featuring quiet typing, smart backlighting, and ergonomic control.', 'Wireless keyboard and mouse, multi-device, USB-C charging', 15995.00, 12995.00, 42, '/images/Products/26.png', 0, 0, 1, 1, 3, 16, '2026-11-11 20:48:20.789070', NULL),
(21, 'Nintendo Switch OLED Console', 'HEG-001', 'Enjoy console-quality gaming at home or on the go with a vibrant OLED screen, flexible play modes, and a library of family-friendly games.', '7-inch OLED display, docked and handheld modes, 64GB storage', 39999.00, 34999.00, 16, '/images/Products/26.avif', 1, 0, 0, 1, 13, 18, '2026-11-11 20:48:20.789071', NULL),
(26, 'Rah', 'OLED55C4', 'rgdfsa', 'drfghvjb', 789.00, 78.00, 5, '/images/products/4e2ac750-3082-4851-b288-e04057ca81bb.jpg', 1, 1, 1, 0, 1, 14, '2026-11-16 23:51:00.357823', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `productspecifications`
--

CREATE TABLE `productspecifications` (
  `Id` int NOT NULL,
  `Name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Value` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `GroupName` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `DisplayOrder` int NOT NULL,
  `ProductId` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `productspecifications`
--

INSERT INTO `productspecifications` (`Id`, `Name`, `Value`, `GroupName`, `DisplayOrder`, `ProductId`) VALUES
(81, 'Display', '6.3\" Super Retina XDR OLED, 120Hz ProMotion, 2500 nits', 'Display', 1, 1),
(82, 'Processor', 'Apple A19 Pro (3nm, 6-core CPU + 6-core GPU)', 'Performance', 2, 1),
(83, 'RAM', '8GB Unified Memory', 'Performance', 3, 1),
(84, 'Storage', '256GB High-Speed NVMe', 'Storage', 4, 1),
(85, 'Rear Camera', '48MP Main (f/1.78 OIS) + 48MP Ultra Wide + 12MP Telephoto (5x Optical)', 'Camera', 5, 1),
(86, 'Front Camera', '12MP TrueDepth Camera with Autofocus & 4K60 Dolby Vision', 'Camera', 6, 1),
(87, 'Battery', '3650 mAh, 30W Wired Fast Charge, 25W MagSafe', 'Battery', 7, 1),
(88, 'OS', 'iOS 19 with Apple Intelligence', 'Software', 8, 1),
(89, 'Connectivity', '5G Sub-6/mmWave, Wi-Fi 7, Bluetooth 5.4, UWB 2, USB-C 3.2', 'Connectivity', 9, 1),
(90, 'Build & Weight', 'Aerospace Grade 5 Titanium, Ceramic Shield, 187g, IP68', 'Physical', 10, 1),
(91, 'Display', '6.9\" Super Retina XDR OLED, 1-120Hz ProMotion, 3000 nits peak', 'Display', 1, 2),
(92, 'Processor', 'Apple A19 Pro Chip with Next-Gen Neural Accelerators', 'Performance', 2, 2),
(93, 'RAM', '8GB Unified Memory', 'Performance', 3, 2),
(94, 'Storage', '512GB High-Speed NVMe', 'Storage', 4, 2),
(95, 'Rear Camera', '48MP Main + 48MP Ultra Wide + 48MP Quad-Prism Telephoto (5x/10x Optical)', 'Camera', 5, 2),
(96, 'Front Camera', '12MP TrueDepth with 4K60 Cinematic Mode', 'Camera', 6, 2),
(97, 'Battery', '4850 mAh, 35W Fast Charging, 25W MagSafe, All-Day Battery', 'Battery', 7, 2),
(98, 'OS', 'iOS 19 with Apple Intelligence', 'Software', 8, 2),
(99, 'Connectivity', '5G Gigabit, Wi-Fi 7, Bluetooth 5.4, Satellite Emergency SOS', 'Connectivity', 9, 2),
(100, 'Build & Weight', 'Deep Burgundy Sculpted Titanium, 221g, IP68', 'Physical', 10, 2),
(101, 'Inner Display', '7.9\" Foldable Ultra Retina XDR OLED, 120Hz ProMotion, 2600 nits', 'Display', 1, 3),
(102, 'Cover Display', '6.1\" Super Retina XDR OLED, 120Hz ProMotion, Ceramic Shield', 'Display', 2, 3),
(103, 'Processor', 'Apple A19 Pro (3nm) Dual-Screen Silicon', 'Performance', 3, 3),
(104, 'RAM', '12GB Unified Memory', 'Performance', 4, 3),
(105, 'Storage', '512GB NVMe Storage', 'Storage', 5, 3),
(106, 'Rear Camera', '48MP Main (Sensor-shift OIS) + 48MP Ultra Wide + 12MP Telephoto', 'Camera', 6, 3),
(107, 'Front Camera', 'Dual 12MP Under-Display TrueDepth cameras', 'Camera', 7, 3),
(108, 'Battery', '4900 mAh Dual-Cell, 45W Fast Charging, MagSafe', 'Battery', 8, 3),
(109, 'OS', 'iOS Fold Edition with Multi-Window & Stage Manager', 'Software', 9, 3),
(110, 'Hinge & Build', 'Zero-Crease Titanium Hinge, 235g, IPX8 Water Resistance', 'Physical', 10, 3),
(111, 'Display', '6.2\" Dynamic AMOLED 2X, FHD+, 1-120Hz LTPO, 2600 nits', 'Display', 1, 4),
(112, 'Processor', 'Qualcomm Snapdragon 8 Elite (3nm, up to 4.32GHz)', 'Performance', 2, 4),
(113, 'RAM', '12GB LPDDR5X', 'Performance', 3, 4),
(114, 'Storage', '256GB UFS 4.0 High-Speed', 'Storage', 4, 4),
(115, 'Rear Camera', '50MP Main (f/1.8, OIS) + 12MP Ultra Wide + 10MP Telephoto (3x Optical)', 'Camera', 5, 4),
(116, 'Front Camera', '12MP Dual Pixel AF, 4K60 recording', 'Camera', 6, 4),
(117, 'Battery', '4000 mAh, 25W Fast Charge, Fast Wireless Charge 2.0', 'Battery', 7, 4),
(118, 'OS', 'Android 15 with One UI 7 (7 years OS updates)', 'Software', 8, 4),
(119, 'Connectivity', '5G Sub-6/mmWave, Wi-Fi 7, Bluetooth 5.4, NFC, USB-C 3.2', 'Connectivity', 9, 4),
(120, 'Build & Weight', 'Armor Aluminum 2.0, Cobalt Violet Matte Glass, 167g, IP68', 'Physical', 10, 4),
(121, 'Display', '6.7\" Dynamic AMOLED 2X, QHD+ (3120x1440), 1-120Hz LTPO', 'Display', 1, 5),
(122, 'Processor', 'Qualcomm Snapdragon 8 Elite (3nm octa-core)', 'Performance', 2, 5),
(123, 'RAM', '12GB LPDDR5X', 'Performance', 3, 5),
(124, 'Storage', '512GB UFS 4.0', 'Storage', 4, 5),
(125, 'Rear Camera', '50MP Wide (f/1.8 OIS) + 12MP Ultra Wide + 10MP Telephoto (3x Zoom)', 'Camera', 5, 5),
(126, 'Front Camera', '12MP Dual Pixel AF with Auto HDR', 'Camera', 6, 5),
(127, 'Battery', '4900 mAh with 45W Super Fast Charging 2.0', 'Battery', 7, 5),
(128, 'OS', 'Android 15 with One UI 7 & Full Galaxy AI Suite', 'Software', 8, 5),
(129, 'Connectivity', '5G, Wi-Fi 7, Bluetooth 5.4, Ultra-Wideband (UWB)', 'Connectivity', 9, 5),
(130, 'Build & Weight', 'Armor Aluminum, Onyx Black Satin Finish, 196g, IP68', 'Physical', 10, 5),
(131, 'Display', '6.8\" Dynamic AMOLED 2X, QHD+, 1-120Hz LTPO, Gorilla Armor Anti-Reflective', 'Display', 1, 6),
(132, 'Processor', 'Snapdragon 8 Elite for Galaxy (4.32GHz Prime Cores)', 'Performance', 2, 6),
(133, 'RAM', '16GB LPDDR5X', 'Performance', 3, 6),
(134, 'Storage', '512GB UFS 4.0', 'Storage', 4, 6),
(135, 'Rear Camera', '200MP Main (OIS) + 50MP Periscope (5x optical / 100x Space Zoom) + 12MP UW + 10MP Tele', 'Camera', 5, 6),
(136, 'Stylus', 'Embedded Bluetooth S Pen with Air Gestures & 2.8ms Latency', 'Special Feature', 6, 6),
(137, 'Battery', '5000 mAh, 45W Super Fast Wired, 15W Wireless, Wireless PowerShare', 'Battery', 7, 6),
(138, 'OS', 'Android 15 with One UI 7 (7 Years OS Upgrades, Circle to Search)', 'Software', 8, 6),
(139, 'Connectivity', '5G mmWave/Sub-6, Wi-Fi 7, Bluetooth 5.4, UWB, Satellite Messaging', 'Connectivity', 9, 6),
(140, 'Build & Weight', 'Grade-5 Titanium Frame, Titanium Violet, 232g, IP68', 'Physical', 10, 6),
(141, 'Display', '6.3\" Super Actua LTPO OLED (1280x2856), 1-120Hz, 3000 nits', 'Display', 1, 7),
(142, 'Processor', 'Google Tensor G5 (3nm TSMC) with Titan M3 Security', 'Performance', 2, 7),
(143, 'RAM', '16GB LPDDR5X', 'Performance', 3, 7),
(144, 'Storage', '256GB UFS 4.0', 'Storage', 4, 7),
(145, 'Rear Camera', '50MP Octa PD Main (OIS) + 48MP Ultra Wide (Macro) + 48MP Telephoto (5x Optical, 30x Zoom)', 'Camera', 5, 7),
(146, 'Front Camera', '42MP Dual PD Selfie Camera with 103┬░ Field of View & AF', 'Camera', 6, 7),
(147, 'Battery', '4700 mAh, 30W Fast Charging, Qi2 Wireless, Battery Share', 'Battery', 7, 7),
(148, 'OS', 'Android 15 / 16 (Pure Pixel UI with 7 Years OS Updates & Pixel Drops)', 'Software', 8, 7),
(149, 'Connectivity', '5G Sub-6/mmWave, Wi-Fi 7, Bluetooth 5.4, UWB, Satellite SOS', 'Connectivity', 9, 7),
(150, 'Build & Weight', 'Matte Sage Green Glass, Polished Camera Bar, 199g, IP68', 'Physical', 10, 7),
(151, 'Display', '6.8\" Super Actua LTPO OLED (1344x2992), 1-120Hz, 3000 nits peak', 'Display', 1, 8),
(152, 'Processor', 'Google Tensor G5 (3nm TSMC) with TPU v5 AI Accelerator', 'Performance', 2, 8),
(153, 'RAM', '16GB LPDDR5X', 'Performance', 3, 8),
(154, 'Storage', '512GB UFS 4.0', 'Storage', 4, 8),
(155, 'Rear Camera', '50MP Main (f/1.68 OIS) + 48MP Ultra Wide + 48MP Telephoto (5x Optical / 30x Zoom)', 'Camera', 5, 8),
(156, 'AI & Video', '8K Video Boost with Night Sight Video, Audio Magic Eraser, Best Take', 'Camera Features', 6, 8),
(157, 'Battery', '5060 mAh, 37W Fast Charging (70% in 30 mins), Qi2 Certified', 'Battery', 7, 8),
(158, 'OS', 'Android 15 / 16 with Built-in Gemini Pro Multimodal AI', 'Software', 8, 8),
(159, 'Connectivity', '5G Gigabit, Wi-Fi 7, Bluetooth 5.4, UWB, Dual SIM', 'Connectivity', 9, 8),
(160, 'Build & Weight', 'Obsidian Black Matte Glass, Aluminum Frame, 221g, IP68', 'Physical', 10, 8),
(161, 'Inner Display', '8.0\" Super Actua Flex LTPO OLED (2076x2152), 1-120Hz, 2700 nits', 'Display', 1, 9),
(162, 'Cover Display', '6.3\" Actua OLED (1080x2424), 60-120Hz, 2700 nits', 'Display', 2, 9),
(163, 'Processor', 'Google Tensor G5 (3nm) with Multi-Screen Engine', 'Performance', 3, 9),
(164, 'RAM', '16GB LPDDR5X', 'Performance', 4, 9),
(165, 'Storage', '512GB UFS 4.0', 'Storage', 5, 9),
(166, 'Rear Camera', '48MP Quad PD Main (OIS) + 10.5MP Ultra Wide + 10.8MP Telephoto (5x Zoom)', 'Camera', 6, 9),
(167, 'Front Cameras', 'Dual 10MP Dual PD cameras (Outer Cover & Inner Screen)', 'Camera', 7, 9),
(168, 'Battery', '4650 mAh, 30W Fast Charging, Wireless Charging', 'Battery', 8, 9),
(169, 'OS', 'Android 15 Fold Edition with Split Screen & Drag-and-Drop', 'Software', 9, 9),
(170, 'Build & Hinge', 'Gear-driven Zero-Gap Hinge, 10.5mm folded / 5.1mm unfolded, 257g, IPX8', 'Physical', 10, 9),
(171, 'RAM', '6GB', 'Performance', 0, 26),
(172, 'Processor', 'Snapdragon 888', 'Performance', 0, 26),
(173, 'Main Camera', '108 MP', 'Camera', 0, 26),
(174, 'Screen Size', '6.5 inches', 'Display', 0, 26);

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `Id` int NOT NULL,
  `Rating` int NOT NULL,
  `Comment` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `Title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `IsVerifiedPurchase` tinyint(1) NOT NULL,
  `IsApproved` tinyint(1) NOT NULL,
  `ProductId` int NOT NULL,
  `UserId` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `CreatedAt` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `reviews`
--

INSERT INTO `reviews` (`Id`, `Rating`, `Comment`, `Title`, `IsVerifiedPurchase`, `IsApproved`, `ProductId`, `UserId`, `CreatedAt`) VALUES
(1, 5, 'The camera quality and speed of the A19 Pro chip are completely unmatched. The titanium finish feels so premium in hand.', 'Absolute beast of a phone!', 1, 1, 1, 'ff579fc2-dff8-4dfc-bffc-df3e30affc22', '2026-10-03 14:10:49.000000'),
(2, 5, 'The 6.9-inch display is breathtaking and the deep burgundy color turns heads everywhere. Battery lasts two full days easily!', 'Best flagship on the market', 1, 1, 2, 'ff579fc2-dff8-4dfc-bffc-df3e30affc22', '2026-10-03 14:10:49.000000'),
(3, 5, 'Finally a compact phone with true flagship performance! The Cobalt Violet color is gorgeous and 120Hz screen is silky smooth.', 'Incredible compact powerhouse', 1, 1, 4, 'ff579fc2-dff8-4dfc-bffc-df3e30affc22', '2026-10-03 14:10:49.000000'),
(4, 5, 'The 200MP camera zoom is unbelievable and the anti-reflective screen makes outdoor usage so clear. The S Pen is indispensable.', 'Unstoppable device with S Pen', 1, 1, 6, 'ff579fc2-dff8-4dfc-bffc-df3e30affc22', '2026-10-03 14:10:49.000000'),
(5, 5, 'Best photos in low light and the Gemini AI features save so much time. Sage green looks modern and clean.', 'AI features and camera are magical', 1, 1, 7, 'ff579fc2-dff8-4dfc-bffc-df3e30affc22', '2026-10-03 14:10:49.000000'),
(6, 5, 'Raj KIkani', 'Nice ', 0, 1, 2, '41f9b7cb-72a9-44e4-834e-f937987acada', '2026-11-02 13:29:21.525729');

-- --------------------------------------------------------

--
-- Table structure for table `shoppingcartitems`
--

CREATE TABLE `shoppingcartitems` (
  `Id` int NOT NULL,
  `CartId` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Quantity` int NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `ProductId` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `shoppingcartitems`
--

INSERT INTO `shoppingcartitems` (`Id`, `CartId`, `Quantity`, `CreatedAt`, `ProductId`) VALUES
(3, 'dd9f3f4f-6bdb-4fb8-a2e6-2b0df8c32f38', 1, '2026-10-30 13:30:41.874065', 6),
(4, 'd9323b27-fd0a-4419-a360-0b617d332cd5', 1, '2026-11-02 13:05:20.073118', 1),
(5, 'ac8ecbc2-3380-4cb2-8039-90ace19093a9', 1, '2026-11-02 13:51:57.220373', 2),
(8, '19493ef8-b232-4f23-9d31-60659e7fd820', 1, '2026-11-02 14:20:53.026778', 3);

-- --------------------------------------------------------

--
-- Table structure for table `sliders`
--

CREATE TABLE `sliders` (
  `Id` int NOT NULL,
  `Title` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `SubTitle` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `ImagePath` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `ButtonText` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `ButtonLink` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `DisplayOrder` int NOT NULL,
  `IsActive` tinyint(1) NOT NULL,
  `CreatedAt` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `sliders`
--

INSERT INTO `sliders` (`Id`, `Title`, `SubTitle`, `ImagePath`, `ButtonText`, `ButtonLink`, `DisplayOrder`, `IsActive`, `CreatedAt`) VALUES
(2, NULL, NULL, '/images/sliders/12ef6bbc-ddb1-4503-81ed-ee0d1e3f520e.png', 'Shop Now', '/Products/Details/1', 1, 1, '2026-11-19 21:01:40.950131'),
(3, NULL, NULL, '/images/sliders/d6357851-caf8-49a0-acce-0d44fd48697d.jpg', 'Shop Now', '/Products/Details/6', 2, 1, '2026-11-19 21:10:16.963626'),
(4, NULL, NULL, '/images/sliders/85964a21-3d52-4514-8f48-8bb64d853096.png', 'Shop Now', '/Products/Details/9', 3, 1, '2026-11-19 21:15:08.449723'),
(6, NULL, NULL, '/images/sliders/56721ba9-7b4c-47b2-9c5c-72f3047280a1.jpg', 'Shop Now', '/Products/Details/14', 5, 1, '2026-11-19 21:17:56.002053'),
(7, NULL, NULL, '/images/sliders/b5722bba-1e5d-47ee-b881-86a3384dfc51.png', 'Shop Now', '/Products/Details/10', 6, 1, '2026-11-19 21:20:34.791179');

-- --------------------------------------------------------

--
-- Table structure for table `wishlistitems`
--

CREATE TABLE `wishlistitems` (
  `Id` int NOT NULL,
  `AddedAt` datetime(6) NOT NULL,
  `ProductId` int NOT NULL,
  `UserId` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `wishlistitems`
--

INSERT INTO `wishlistitems` (`Id`, `AddedAt`, `ProductId`, `UserId`) VALUES
(4, '2026-11-17 20:41:03.792378', 12, '41f9b7cb-72a9-44e4-834e-f937987acada');

-- --------------------------------------------------------

--
-- Table structure for table `__efmigrationshistory`
--

CREATE TABLE `__efmigrationshistory` (
  `MigrationId` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `ProductVersion` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `__efmigrationshistory`
--

INSERT INTO `__efmigrationshistory` (`MigrationId`, `ProductVersion`) VALUES
('20261002181345_InitialCreate', '9.0.1'),
('20261102082928_AddCheckoutDetails', '9.0.1'),
('20261119151733_AddSliders', '9.0.1'),
('20261120185026_AddContactModule', '9.0.1');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `aspnetroleclaims`
--
ALTER TABLE `aspnetroleclaims`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `IX_AspNetRoleClaims_RoleId` (`RoleId`);

--
-- Indexes for table `aspnetroles`
--
ALTER TABLE `aspnetroles`
  ADD PRIMARY KEY (`Id`),
  ADD UNIQUE KEY `RoleNameIndex` (`NormalizedName`);

--
-- Indexes for table `aspnetuserclaims`
--
ALTER TABLE `aspnetuserclaims`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `IX_AspNetUserClaims_UserId` (`UserId`);

--
-- Indexes for table `aspnetuserlogins`
--
ALTER TABLE `aspnetuserlogins`
  ADD PRIMARY KEY (`LoginProvider`,`ProviderKey`),
  ADD KEY `IX_AspNetUserLogins_UserId` (`UserId`);

--
-- Indexes for table `aspnetuserroles`
--
ALTER TABLE `aspnetuserroles`
  ADD PRIMARY KEY (`UserId`,`RoleId`),
  ADD KEY `IX_AspNetUserRoles_RoleId` (`RoleId`);

--
-- Indexes for table `aspnetusers`
--
ALTER TABLE `aspnetusers`
  ADD PRIMARY KEY (`Id`),
  ADD UNIQUE KEY `UserNameIndex` (`NormalizedUserName`),
  ADD KEY `EmailIndex` (`NormalizedEmail`);

--
-- Indexes for table `aspnetusertokens`
--
ALTER TABLE `aspnetusertokens`
  ADD PRIMARY KEY (`UserId`,`LoginProvider`,`Name`);

--
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`Id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`Id`);

--
-- Indexes for table `contactinfos`
--
ALTER TABLE `contactinfos`
  ADD PRIMARY KEY (`Id`);

--
-- Indexes for table `contactmessages`
--
ALTER TABLE `contactmessages`
  ADD PRIMARY KEY (`Id`);

--
-- Indexes for table `orderitems`
--
ALTER TABLE `orderitems`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `IX_OrderItems_OrderId` (`OrderId`),
  ADD KEY `IX_OrderItems_ProductId` (`ProductId`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`Id`),
  ADD UNIQUE KEY `IX_Orders_OrderNumber` (`OrderNumber`),
  ADD KEY `IX_Orders_OrderDate` (`OrderDate`),
  ADD KEY `IX_Orders_Status` (`Status`),
  ADD KEY `IX_Orders_UserId` (`UserId`);

--
-- Indexes for table `productimages`
--
ALTER TABLE `productimages`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `IX_ProductImages_ProductId` (`ProductId`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `IX_Products_BrandId` (`BrandId`),
  ADD KEY `IX_Products_CategoryId` (`CategoryId`),
  ADD KEY `IX_Products_IsBestseller` (`IsBestseller`),
  ADD KEY `IX_Products_IsFeatured` (`IsFeatured`),
  ADD KEY `IX_Products_IsNewArrival` (`IsNewArrival`),
  ADD KEY `IX_Products_Name` (`Name`);

--
-- Indexes for table `productspecifications`
--
ALTER TABLE `productspecifications`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `IX_ProductSpecifications_ProductId` (`ProductId`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `IX_Reviews_ProductId` (`ProductId`),
  ADD KEY `IX_Reviews_UserId` (`UserId`);

--
-- Indexes for table `shoppingcartitems`
--
ALTER TABLE `shoppingcartitems`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `IX_ShoppingCartItems_CartId` (`CartId`),
  ADD KEY `IX_ShoppingCartItems_ProductId` (`ProductId`);

--
-- Indexes for table `sliders`
--
ALTER TABLE `sliders`
  ADD PRIMARY KEY (`Id`);

--
-- Indexes for table `wishlistitems`
--
ALTER TABLE `wishlistitems`
  ADD PRIMARY KEY (`Id`),
  ADD KEY `IX_WishlistItems_ProductId` (`ProductId`),
  ADD KEY `IX_WishlistItems_UserId` (`UserId`);

--
-- Indexes for table `__efmigrationshistory`
--
ALTER TABLE `__efmigrationshistory`
  ADD PRIMARY KEY (`MigrationId`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `aspnetroleclaims`
--
ALTER TABLE `aspnetroleclaims`
  MODIFY `Id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `aspnetuserclaims`
--
ALTER TABLE `aspnetuserclaims`
  MODIFY `Id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `Id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `Id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `contactinfos`
--
ALTER TABLE `contactinfos`
  MODIFY `Id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `contactmessages`
--
ALTER TABLE `contactmessages`
  MODIFY `Id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `orderitems`
--
ALTER TABLE `orderitems`
  MODIFY `Id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `Id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `productimages`
--
ALTER TABLE `productimages`
  MODIFY `Id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `Id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `productspecifications`
--
ALTER TABLE `productspecifications`
  MODIFY `Id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=175;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `Id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `shoppingcartitems`
--
ALTER TABLE `shoppingcartitems`
  MODIFY `Id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `sliders`
--
ALTER TABLE `sliders`
  MODIFY `Id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `wishlistitems`
--
ALTER TABLE `wishlistitems`
  MODIFY `Id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `aspnetroleclaims`
--
ALTER TABLE `aspnetroleclaims`
  ADD CONSTRAINT `FK_AspNetRoleClaims_AspNetRoles_RoleId` FOREIGN KEY (`RoleId`) REFERENCES `aspnetroles` (`Id`) ON DELETE CASCADE;

--
-- Constraints for table `aspnetuserclaims`
--
ALTER TABLE `aspnetuserclaims`
  ADD CONSTRAINT `FK_AspNetUserClaims_AspNetUsers_UserId` FOREIGN KEY (`UserId`) REFERENCES `aspnetusers` (`Id`) ON DELETE CASCADE;

--
-- Constraints for table `aspnetuserlogins`
--
ALTER TABLE `aspnetuserlogins`
  ADD CONSTRAINT `FK_AspNetUserLogins_AspNetUsers_UserId` FOREIGN KEY (`UserId`) REFERENCES `aspnetusers` (`Id`) ON DELETE CASCADE;

--
-- Constraints for table `aspnetuserroles`
--
ALTER TABLE `aspnetuserroles`
  ADD CONSTRAINT `FK_AspNetUserRoles_AspNetRoles_RoleId` FOREIGN KEY (`RoleId`) REFERENCES `aspnetroles` (`Id`) ON DELETE CASCADE,
  ADD CONSTRAINT `FK_AspNetUserRoles_AspNetUsers_UserId` FOREIGN KEY (`UserId`) REFERENCES `aspnetusers` (`Id`) ON DELETE CASCADE;

--
-- Constraints for table `aspnetusertokens`
--
ALTER TABLE `aspnetusertokens`
  ADD CONSTRAINT `FK_AspNetUserTokens_AspNetUsers_UserId` FOREIGN KEY (`UserId`) REFERENCES `aspnetusers` (`Id`) ON DELETE CASCADE;

--
-- Constraints for table `orderitems`
--
ALTER TABLE `orderitems`
  ADD CONSTRAINT `FK_OrderItems_Orders_OrderId` FOREIGN KEY (`OrderId`) REFERENCES `orders` (`Id`) ON DELETE CASCADE,
  ADD CONSTRAINT `FK_OrderItems_Products_ProductId` FOREIGN KEY (`ProductId`) REFERENCES `products` (`Id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `FK_Orders_AspNetUsers_UserId` FOREIGN KEY (`UserId`) REFERENCES `aspnetusers` (`Id`);

--
-- Constraints for table `productimages`
--
ALTER TABLE `productimages`
  ADD CONSTRAINT `FK_ProductImages_Products_ProductId` FOREIGN KEY (`ProductId`) REFERENCES `products` (`Id`) ON DELETE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `FK_Products_Brands_BrandId` FOREIGN KEY (`BrandId`) REFERENCES `brands` (`Id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `FK_Products_Categories_CategoryId` FOREIGN KEY (`CategoryId`) REFERENCES `categories` (`Id`) ON DELETE RESTRICT;

--
-- Constraints for table `productspecifications`
--
ALTER TABLE `productspecifications`
  ADD CONSTRAINT `FK_ProductSpecifications_Products_ProductId` FOREIGN KEY (`ProductId`) REFERENCES `products` (`Id`) ON DELETE CASCADE;

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `FK_Reviews_AspNetUsers_UserId` FOREIGN KEY (`UserId`) REFERENCES `aspnetusers` (`Id`) ON DELETE CASCADE,
  ADD CONSTRAINT `FK_Reviews_Products_ProductId` FOREIGN KEY (`ProductId`) REFERENCES `products` (`Id`) ON DELETE CASCADE;

--
-- Constraints for table `shoppingcartitems`
--
ALTER TABLE `shoppingcartitems`
  ADD CONSTRAINT `FK_ShoppingCartItems_Products_ProductId` FOREIGN KEY (`ProductId`) REFERENCES `products` (`Id`) ON DELETE CASCADE;

--
-- Constraints for table `wishlistitems`
--
ALTER TABLE `wishlistitems`
  ADD CONSTRAINT `FK_WishlistItems_AspNetUsers_UserId` FOREIGN KEY (`UserId`) REFERENCES `aspnetusers` (`Id`) ON DELETE CASCADE,
  ADD CONSTRAINT `FK_WishlistItems_Products_ProductId` FOREIGN KEY (`ProductId`) REFERENCES `products` (`Id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
