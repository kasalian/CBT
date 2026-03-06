-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 06, 2026 at 05:27 AM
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
-- Database: `cbt2`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `fullname` varchar(50) NOT NULL,
  `password` varchar(100) NOT NULL,
  `last_log_date` datetime NOT NULL DEFAULT current_timestamp(),
  `regDate` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `email`, `fullname`, `password`, `last_log_date`, `regDate`) VALUES
(1, 'aakasalian@gmail.com', 'Aliyu Adamu Kasallah', 'Kasalian@1144', '2026-03-06 02:21:19', '0000-00-00 00:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `questions`
--

CREATE TABLE `questions` (
  `id` int(10) NOT NULL,
  `question_id` int(10) NOT NULL,
  `course_title` varchar(50) NOT NULL,
  `questions` text NOT NULL,
  `option_A` varchar(50) NOT NULL,
  `option_B` varchar(50) NOT NULL,
  `option_C` varchar(50) NOT NULL,
  `option_D` varchar(50) NOT NULL,
  `answer` varchar(50) NOT NULL,
  `date_added` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `questions`
--

INSERT INTO `questions` (`id`, `question_id`, `course_title`, `questions`, `option_A`, `option_B`, `option_C`, `option_D`, `answer`, `date_added`) VALUES
(1, 2147483647, 'course001', '<p>How many elements are there in the periodic table?</p>', '200', '118', '119', '117', 'B', '2026-03-06 02:39:26'),
(2, 2147483647, 'course001', '<p>What is the chemical symbol for gold?</p>', 'Fe', 'Ag', 'Au', 'Gd', 'C', '2026-03-06 02:50:57'),
(3, 2147483647, 'course001', '<p>The ability of an element to have the same atomic number but different mass number is known as ?</p>', 'Isotopy', 'Allotrophy', 'Isomerism', 'None of the above', 'A', '2026-03-06 02:54:31'),
(4, 2147483647, 'course001', '<p>Which element is a halogen?</p>', 'Oxygen', 'Sodium', 'Magnesium', 'Chlorine', 'D', '2026-03-06 03:09:27'),
(5, 2147483647, 'course001', '<p>Which type of bond involves the <strong data-start=\"716\" data-end=\"740\">sharing of electrons</strong>?</p>', 'Ionic', 'Metallic', 'Covalent', 'Hydrogen', 'C', '2026-03-06 03:10:25'),
(6, 2147483647, 'course001', '<p>Which of these is an alkaline earth metal?</p>', 'Sodium', 'Chlorine', 'Potassium', 'Calcium', 'D', '2026-03-06 03:11:22'),
(7, 2147483647, 'course001', '<p>What is the main product of the reaction between an acid and a base?</p>', 'Water and Salt', 'Water and Gas', 'Gas and Water ', 'Carbon dioxide and Water', 'A', '2026-03-06 03:12:45'),
(8, 2147483647, 'course001', '<p>Which process separates substances based on boiling points?</p>', 'Filteration', 'Distillation', 'Evaporation', 'Centrifugation', 'B', '2026-03-06 03:13:48'),
(9, 2147483647, 'course001', '<p>Which of the following is <strong data-start=\"1288\" data-end=\"1307\">NOT a noble gas</strong>?</p>', 'Helium', 'Neon', 'Argon', 'Nitrogen', 'D', '2026-03-06 03:15:05'),
(10, 2147483647, 'course001', '<p>A chemical reaction in which heat is required is known as?</p>', 'Thermal reaction', 'Endothermic reaction', 'Exothermic reaction', 'None of the above', 'B', '2026-03-06 03:17:21');

-- --------------------------------------------------------

--
-- Table structure for table `result`
--

CREATE TABLE `result` (
  `id` int(10) NOT NULL,
  `username` varchar(50) NOT NULL,
  `fullname` varchar(50) NOT NULL,
  `result` varchar(50) NOT NULL,
  `matricNo` varchar(50) NOT NULL,
  `date_taken` datetime NOT NULL DEFAULT current_timestamp(),
  `course_title` varchar(50) NOT NULL,
  `percentage_score` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `result`
--

INSERT INTO `result` (`id`, `username`, `fullname`, `result`, `matricNo`, `date_taken`, `course_title`, `percentage_score`) VALUES
(1, 'Kasalian', 'Adamu Kasallah Aliyu', '4', 'U11EE1144', '2026-03-06 04:04:54', 'course001', 40),
(2, 'Kasalian', 'Adamu Kasallah Aliyu', '1', 'U11EE1144', '2026-03-06 04:05:41', 'course001', 10);

-- --------------------------------------------------------

--
-- Table structure for table `student`
--

CREATE TABLE `student` (
  `id` int(11) NOT NULL,
  `fullname` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `emailAddress` varchar(100) NOT NULL,
  `matricNo` varchar(50) NOT NULL,
  `dept` varchar(100) NOT NULL,
  `user_password` varchar(50) NOT NULL,
  `confirmPassword` varchar(255) NOT NULL,
  `last_log_date` datetime NOT NULL DEFAULT current_timestamp(),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student`
--

INSERT INTO `student` (`id`, `fullname`, `username`, `emailAddress`, `matricNo`, `dept`, `user_password`, `confirmPassword`, `last_log_date`, `created_at`) VALUES
(1, 'Adamu Kasallah Aliyu', 'Kasalian', 'aakasalian@gmail.com', 'U11EE1144', 'Computer Science and Engineering', 'Kasalian@1144', 'Kasalian@1144', '2026-03-06 04:09:39', '2026-03-06 00:18:39');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `questions`
--
ALTER TABLE `questions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `result`
--
ALTER TABLE `result`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `student`
--
ALTER TABLE `student`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `questions`
--
ALTER TABLE `questions`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `result`
--
ALTER TABLE `result`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `student`
--
ALTER TABLE `student`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
