-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Dec 03, 2026 at 03:31 PM
-- Server version: 10.11.19-MariaDB
-- PHP Version: 8.5.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_dev`
--

-- --------------------------------------------------------

--
-- Table structure for table `facility`
--

CREATE TABLE `facility` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `capacity` int(11) NOT NULL,
  `open_time` time NOT NULL,
  `close_time` time NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `facility`
--

INSERT INTO `facility` (`id`, `name`, `capacity`, `open_time`, `close_time`, `is_active`) VALUES
(1, 'Gymnasium', 1500, '07:00:00', '21:00:00', 1),
(2, 'Auditorium', 800, '07:00:00', '21:00:00', 1),
(3, 'Theater', 200, '07:00:00', '21:00:00', 1),
(4, 'AVR 1', 60, '07:00:00', '20:00:00', 1),
(5, 'Covered Court', 2000, '07:00:00', '21:00:00', 1);

-- --------------------------------------------------------

--
-- Table structure for table `requester_accounts`
--

CREATE TABLE `requester_accounts` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `requester_accounts`
--

INSERT INTO `requester_accounts` (`id`, `name`, `email`, `password_hash`, `created_at`) VALUES
(1, 'kacey', 'sangbaank@gmail.com', '$2y$10$V64PggbwTmb0QaNKQ54wIOrrBgoTkncMsmJ78HPZcc/nt8y4zNdju', '2026-11-19 20:10:19'),
(2, 'test', 'testest@gmail.con', '$2y$12$IMQFWZXBuXjP5w3qS/WkWupGSA54E8.xoklAki8QS9g69T60/vbVG', '2026-12-01 10:56:18');

-- --------------------------------------------------------

--
-- Table structure for table `sarf`
--

CREATE TABLE `sarf` (
  `id` int(11) NOT NULL,
  `admin_id` int(11) DEFAULT NULL,
  `control_number` varchar(100) DEFAULT NULL,
  `status` enum('pending','approved','rejected','cancelled') NOT NULL DEFAULT 'pending',
  `reject_reason` text DEFAULT NULL,
  `scan_path` varchar(255) DEFAULT NULL,
  `decided_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `requester_id` int(11) DEFAULT NULL,
  `hidden_by_requester_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sarf`
--

INSERT INTO `sarf` (`id`, `admin_id`, `control_number`, `status`, `reject_reason`, `scan_path`, `decided_at`, `created_at`, `requester_id`, `hidden_by_requester_at`) VALUES
(92, NULL, NULL, 'pending', NULL, NULL, NULL, '2026-11-29 08:58:44', 1, NULL),
(93, 1, 'TEST1', 'approved', NULL, NULL, '2026-11-29 23:03:30', '2026-11-29 10:47:52', 1, NULL),
(94, NULL, NULL, 'pending', NULL, NULL, NULL, '2026-11-30 02:39:40', 1, NULL),
(95, 1, NULL, 'rejected', 'haha', NULL, '2026-11-30 23:49:05', '2026-11-30 23:47:53', 1, NULL),
(96, NULL, NULL, 'cancelled', NULL, NULL, NULL, '2026-11-30 23:52:23', 1, NULL),
(97, 1, NULL, 'rejected', 'ayoko', NULL, '2026-12-01 00:08:22', '2026-12-01 00:04:53', 1, NULL),
(98, 1, NULL, 'rejected', 'hello', NULL, '2026-12-01 01:26:40', '2026-12-01 01:25:45', 1, NULL),
(99, 1, 'TEST-006', 'approved', NULL, NULL, '2026-12-01 11:04:13', '2026-12-01 11:01:26', 2, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `sarf_req`
--

CREATE TABLE `sarf_req` (
  `id` int(11) NOT NULL,
  `sarf_id` int(11) NOT NULL,
  `facility_id` int(11) NOT NULL,
  `type_of_activity` enum('Academic','Non-Academic','College/Institutional') NOT NULL,
  `name_of_organizer_office_college` varchar(150) NOT NULL,
  `name_of_program` varchar(200) NOT NULL,
  `nature_of_activity` varchar(150) NOT NULL,
  `start_datetime` datetime NOT NULL,
  `end_datetime` datetime NOT NULL,
  `participants_type` varchar(255) DEFAULT NULL,
  `est_total_participants` int(11) NOT NULL,
  `in_charge_name` varchar(100) NOT NULL,
  `in_charge_designation` varchar(100) NOT NULL,
  `in_charge_contact` varchar(30) NOT NULL,
  `in_charge_email` varchar(100) NOT NULL,
  `source_of_budget` varchar(150) DEFAULT NULL,
  `estimated_total_budget` decimal(12,2) DEFAULT NULL,
  `form_data` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sarf_req`
--

INSERT INTO `sarf_req` (`id`, `sarf_id`, `facility_id`, `type_of_activity`, `name_of_organizer_office_college`, `name_of_program`, `nature_of_activity`, `start_datetime`, `end_datetime`, `participants_type`, `est_total_participants`, `in_charge_name`, `in_charge_designation`, `in_charge_contact`, `in_charge_email`, `source_of_budget`, `estimated_total_budget`, `form_data`) VALUES
(79, 92, 1, 'Academic', 'CITCS', 'CITCS week', 'Sports', '2026-12-18 08:00:00', '2026-12-18 17:00:00', 'with other UC students/employees, members/office staff only', 489, 'Tom Cruise', 'Principal', ')9123138321', 'principal@mail.com', 'Funds', 10000.00, '{\"facilityId\":\"1\",\"participants\":[\"with other UC students\\/employees\",\"members\\/office staff only\"],\"checklist\":[],\"bmo\":[\"PA system\",\"AV mixer\",\"projector\"],\"lmo\":[],\"itss\":[\"desktop station\",\"web\\/FB posting\"],\"admin\":[\"medical\\/first-aid\"],\"charges\":[],\"college\":\"Information Technology\",\"activityType\":\"Academic\",\"organization\":\"CITCS\",\"title\":\"CITCS week\",\"nature\":\"Sports\",\"start\":\"2026-12-18T08:00\",\"end\":\"2026-12-18T17:00\",\"participantsTotal\":\"489\",\"budgetSource\":\"Funds\",\"budget\":\"10000\",\"personName\":\"Tom Cruise\",\"personDesignation\":\"Principal\",\"personContact\":\")9123138321\",\"personEmail\":\"principal@mail.com\"}'),
(80, 93, 1, 'Academic', 'CHTM', 'Cooking show', 'Cooking', '2026-12-14 10:30:00', '2026-12-14 11:00:00', 'members/office staff only, with other UC students/employees', 400, 'Jan frank', 'organization president', '12312', 'org@mail.com', 'Funds', 10000.00, '{\"facilityId\":\"1\",\"participants\":[\"members\\/office staff only\",\"with other UC students\\/employees\"],\"checklist\":[],\"bmo\":[\"AV mixer\",\"PA system\"],\"lmo\":[],\"itss\":[\"web\\/FB posting\"],\"admin\":[\"medical\\/first-aid\"],\"charges\":[\"Janitorial\",\"Water\"],\"college\":\"CHTM\",\"activityType\":\"Academic\",\"organization\":\"CHTM\",\"title\":\"Cooking show\",\"nature\":\"Cooking\",\"start\":\"2026-12-14T10:30\",\"end\":\"2026-12-14T11:00\",\"participantsTotal\":\"400\",\"budgetSource\":\"Funds\",\"budget\":\"10000\",\"personName\":\"Jan frank\",\"personDesignation\":\"organization president\",\"personContact\":\"12312\",\"personEmail\":\"org@mail.com\",\"chargeJanitorial\":\"5\",\"chargeTotal\":\"5\"}'),
(81, 94, 1, 'College/Institutional', 'CITCS', 'Hackathon', 'Tech', '2026-12-19 08:00:00', '2026-12-19 11:00:00', 'members/office staff only, with other UC students/employees, open to Public/Outsiders', 10000, 'Ivan Mendiola', 'President', '09129292', 'sangbaank@gmail.com', 'Funds', 10000.00, '{\"facilityId\":\"1\",\"start\":\"2026-12-19T08:00\",\"end\":\"2026-12-19T11:00\",\"participants\":[\"members\\/office staff only\",\"with other UC students\\/employees\",\"open to Public\\/Outsiders\"],\"checklist\":[],\"bmo\":[],\"lmo\":[],\"itss\":[],\"admin\":[],\"charges\":[],\"serviceAgreement\":true,\"college\":\"Information technology\",\"activityType\":\"College\\/Institutional\",\"organization\":\"CITCS\",\"title\":\"Hackathon\",\"nature\":\"Tech\",\"participantsTotal\":\"10000\",\"budgetSource\":\"Funds\",\"budget\":\"10000\",\"personName\":\"Ivan Mendiola\",\"personDesignation\":\"President\",\"personContact\":\"09129292\",\"personEmail\":\"sangbaank@gmail.com\"}'),
(85, 98, 2, 'College/Institutional', 'asd', 'asd', 'asd', '2026-12-19 08:00:00', '2026-12-19 12:00:00', 'members/office staff only', 123, 'asd', 'asd', 'asd', 'asd@gmail.com', 'asd', 123.00, '{\"facilityId\":\"2\",\"start\":\"2026-12-19T08:00\",\"end\":\"2026-12-19T12:00\",\"participants\":[\"members\\/office staff only\"],\"checklist\":[],\"bmo\":[],\"lmo\":[],\"itss\":[],\"admin\":[],\"charges\":[],\"serviceAgreement\":true,\"college\":\"asd\",\"activityType\":\"College\\/Institutional\",\"organization\":\"asd\",\"title\":\"asd\",\"nature\":\"asd\",\"participantsTotal\":\"123\",\"budgetSource\":\"asd\",\"budget\":\"123\",\"personName\":\"asd\",\"personDesignation\":\"asd\",\"personContact\":\"asd\",\"personEmail\":\"asd@gmail.com\"}'),
(86, 99, 2, 'Non-Academic', 'rubiks cube organization', 'intro to rubiks', 'class for rubiks cube', '2026-12-15 09:30:00', '2026-12-15 10:30:00', 'open to Public/Outsiders', 50, 'Brent', 'organizer', '0921234567502739573', 'testtest@gmail.com', '10', NULL, '{\"facilityId\":\"2\",\"start\":\"2026-12-15T09:30\",\"end\":\"2026-12-15T10:30\",\"participants\":[\"open to Public\\/Outsiders\"],\"checklist\":[],\"bmo\":[\"wireless microphones\",\"wired microphones\",\"PA system\",\"laptop\",\"microphone stands\",\"projector\",\"others\"],\"lmo\":[\"teacher tables\",\"platforms\",\"long tables\",\"chairs\"],\"itss\":[\"internet connection\",\"desktop station\",\"intranet network support\",\"web\\/FB posting\",\"additional media equipment\"],\"admin\":[\"parking for vehicles\"],\"charges\":[],\"serviceAgreement\":true,\"college\":\"citcs\",\"activityType\":\"Non-Academic\",\"organization\":\"rubiks cube organization\",\"title\":\"intro to rubiks\",\"nature\":\"class for rubiks cube\",\"participantsTotal\":\"50\",\"budgetSource\":\"10\",\"personName\":\"Brent\",\"personDesignation\":\"organizer\",\"personContact\":\"0921234567502739573\",\"personEmail\":\"testtest@gmail.com\",\"bmoWirelessQty\":\"50\",\"bmoWiredQty\":\"50\",\"bmoStandsQty\":\"50\",\"bmoParQty\":\"\",\"bmoOther\":\"rubiks cube\",\"bmoOtherRequirements\":\"wala po\",\"bmoRemarks\":\"ganda naman po ng syatem nyo\",\"lmoLongTablesQty\":\"1000\",\"lmoTeacherTablesQty\":\"2\",\"lmoPlatformsQty\":\"50\",\"lmoChairsQty\":\"50\",\"lmoTrashbinsQty\":\"\",\"adminParkingQty\":\"1000000000\"}');

-- --------------------------------------------------------

--
-- Table structure for table `sarf_signed_uploads`
--

CREATE TABLE `sarf_signed_uploads` (
  `id` int(11) NOT NULL,
  `sarf_id` int(11) NOT NULL,
  `original_name` varchar(255) NOT NULL,
  `stored_name` varchar(80) NOT NULL,
  `mime_type` varchar(50) NOT NULL,
  `file_size` int(10) UNSIGNED NOT NULL,
  `review_status` enum('pending_review','verified','revision_requested') NOT NULL DEFAULT 'pending_review',
  `uploaded_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sarf_signed_uploads`
--

INSERT INTO `sarf_signed_uploads` (`id`, `sarf_id`, `original_name`, `stored_name`, `mime_type`, `file_size`, `review_status`, `uploaded_at`) VALUES
(1, 93, 'UC SARF Portal.pdf', 'f38fbf4c83e43c2605b5e33bdde13539.pdf', 'application/pdf', 130632, 'pending_review', '2026-11-29 14:29:51');

-- --------------------------------------------------------

--
-- Table structure for table `schedules`
--

CREATE TABLE `schedules` (
  `id` int(11) NOT NULL,
  `sarf_id` int(11) NOT NULL,
  `facility_id` int(11) NOT NULL,
  `event_title` varchar(255) NOT NULL,
  `start_datetime` datetime NOT NULL,
  `end_datetime` datetime NOT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'scheduled',
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `schedules`
--

INSERT INTO `schedules` (`id`, `sarf_id`, `facility_id`, `event_title`, `start_datetime`, `end_datetime`, `status`, `created_at`) VALUES
(9, 93, 1, 'Cooking show', '2026-12-14 10:30:00', '2026-12-14 11:00:00', 'scheduled', '2026-11-29 15:03:30'),
(10, 99, 2, 'intro to rubiks', '2026-12-15 09:30:00', '2026-12-15 10:30:00', 'scheduled', '2026-12-01 03:04:13');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password_hash` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password_hash`) VALUES
(1, 'Administrator', 'admin@campus.test', '$2y$10$kJC3bH5oN7AJ.SoqxYBA8uZZu.ZN7TsTA3E1SC8NrNnwP0tXPmg5O');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `facility`
--
ALTER TABLE `facility`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `requester_accounts`
--
ALTER TABLE `requester_accounts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_requester_email` (`email`);

--
-- Indexes for table `sarf`
--
ALTER TABLE `sarf`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `control_number` (`control_number`),
  ADD KEY `admin_id` (`admin_id`),
  ADD KEY `idx_sarf_requester` (`requester_id`);

--
-- Indexes for table `sarf_req`
--
ALTER TABLE `sarf_req`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `sarf_id` (`sarf_id`),
  ADD KEY `idx_overlap` (`facility_id`,`start_datetime`,`end_datetime`);

--
-- Indexes for table `sarf_signed_uploads`
--
ALTER TABLE `sarf_signed_uploads`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sarf_id` (`sarf_id`);

--
-- Indexes for table `schedules`
--
ALTER TABLE `schedules`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `sarf_id` (`sarf_id`),
  ADD KEY `facility_id` (`facility_id`),
  ADD KEY `start_datetime` (`start_datetime`,`end_datetime`);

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
-- AUTO_INCREMENT for table `facility`
--
ALTER TABLE `facility`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `requester_accounts`
--
ALTER TABLE `requester_accounts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `sarf`
--
ALTER TABLE `sarf`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=100;

--
-- AUTO_INCREMENT for table `sarf_req`
--
ALTER TABLE `sarf_req`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=87;

--
-- AUTO_INCREMENT for table `sarf_signed_uploads`
--
ALTER TABLE `sarf_signed_uploads`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `schedules`
--
ALTER TABLE `schedules`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `sarf`
--
ALTER TABLE `sarf`
  ADD CONSTRAINT `fk_sarf_requester` FOREIGN KEY (`requester_id`) REFERENCES `requester_accounts` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `sarf_ibfk_1` FOREIGN KEY (`admin_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `sarf_req`
--
ALTER TABLE `sarf_req`
  ADD CONSTRAINT `sarf_req_ibfk_1` FOREIGN KEY (`sarf_id`) REFERENCES `sarf` (`id`),
  ADD CONSTRAINT `sarf_req_ibfk_2` FOREIGN KEY (`facility_id`) REFERENCES `facility` (`id`);

--
-- Constraints for table `sarf_signed_uploads`
--
ALTER TABLE `sarf_signed_uploads`
  ADD CONSTRAINT `sarf_signed_uploads_ibfk_1` FOREIGN KEY (`sarf_id`) REFERENCES `sarf` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
