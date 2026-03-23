-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 17, 2026 at 12:04 PM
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
-- Database: `health_tracker`
--

-- --------------------------------------------------------

--
-- Table structure for table `activities`
--

CREATE TABLE `activities` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `type` varchar(255) NOT NULL,
  `duration_minutes` int(11) NOT NULL,
  `calories_burned` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `activities`
--

INSERT INTO `activities` (`id`, `user_id`, `type`, `duration_minutes`, `calories_burned`, `created_at`) VALUES
(11, 13, 'walking', 30, 133, '2025-10-21 06:58:12');

-- --------------------------------------------------------

--
-- Table structure for table `appointments`
--

CREATE TABLE `appointments` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `doctor_id` int(11) NOT NULL,
  `appointment_date` date NOT NULL,
  `appointment_time` time NOT NULL,
  `reason` text DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `status` enum('pending','accepted','declined','cancelled') DEFAULT 'pending',
  `doctor_response` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `responded_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `appointments`
--

INSERT INTO `appointments` (`id`, `user_id`, `doctor_id`, `appointment_date`, `appointment_time`, `reason`, `notes`, `status`, `doctor_response`, `created_at`, `updated_at`, `responded_at`) VALUES
(1, 13, 15, '2026-03-18', '08:05:00', 'test', 'test', 'accepted', NULL, '2026-03-17 11:00:46', '2026-03-17 11:01:13', '2026-03-17 11:01:13');

-- --------------------------------------------------------

--
-- Table structure for table `assessments`
--

CREATE TABLE `assessments` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `type` varchar(50) DEFAULT 'comprehensive',
  `responses` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`responses`)),
  `score` int(11) NOT NULL,
  `max_score` int(11) DEFAULT 100,
  `severity` enum('critical','poor','fair','good','excellent') DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `category_scores` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`category_scores`)),
  `completed_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `assessments`
--

INSERT INTO `assessments` (`id`, `user_id`, `type`, `responses`, `score`, `max_score`, `severity`, `created_at`, `category_scores`, `completed_at`) VALUES
(19, 13, 'comprehensive', '{\"type\":\"physical\",\"answers\":{\"1\":1,\"2\":1,\"3\":1,\"4\":1,\"5\":1,\"6\":1,\"7\":2,\"8\":1,\"9\":1,\"10\":1},\"max_score\":50,\"raw_score\":11}', 22, 100, 'poor', '2025-10-21 06:15:31', NULL, NULL),
(20, 13, 'comprehensive', '{\"type\":\"physical\",\"answers\":{\"1\":1,\"2\":1,\"3\":1,\"4\":1,\"5\":1,\"6\":1,\"7\":1,\"8\":1,\"9\":1,\"10\":1},\"max_score\":50,\"raw_score\":10}', 20, 100, 'poor', '2025-10-21 06:24:30', NULL, NULL),
(21, 13, 'comprehensive', '{\"type\":\"mental\",\"answers\":{\"1\":5,\"2\":5,\"3\":5,\"4\":4,\"5\":4,\"6\":4,\"7\":4,\"8\":5,\"9\":5,\"10\":5},\"max_score\":47,\"raw_score\":46}', 98, 100, 'excellent', '2025-10-21 06:39:27', NULL, NULL),
(22, 17, 'comprehensive', '{\"type\":\"mental\",\"answers\":{\"1\":1,\"2\":2,\"3\":1,\"4\":1,\"5\":2,\"6\":1,\"7\":2,\"8\":1,\"9\":1,\"10\":0},\"max_score\":47,\"raw_score\":0}', 0, 100, 'critical', '2025-10-22 08:08:48', NULL, NULL),
(23, 13, 'comprehensive', '{\"type\":\"physical\",\"answers\":{\"1\":1,\"2\":2,\"3\":2,\"4\":3,\"5\":1,\"6\":1,\"7\":2,\"8\":1,\"9\":1,\"10\":1},\"max_score\":50,\"raw_score\":15}', 30, 100, 'poor', '2025-10-29 12:27:29', NULL, NULL),
(24, 13, 'comprehensive', '{\"type\":\"physical\",\"answers\":{\"1\":2,\"2\":2,\"3\":3,\"4\":2,\"5\":1,\"6\":1,\"7\":2,\"8\":3,\"9\":3,\"10\":3},\"max_score\":50,\"raw_score\":22}', 44, 100, 'fair', '2025-10-29 12:52:42', NULL, NULL),
(25, 13, 'comprehensive', '{\"type\":\"mental\",\"answers\":{\"1\":2,\"2\":2,\"3\":1,\"4\":1,\"5\":1,\"6\":2,\"7\":1,\"8\":1,\"9\":1,\"10\":0},\"max_score\":47,\"raw_score\":0}', 0, 100, 'critical', '2025-10-29 13:08:32', NULL, NULL),
(27, 13, 'comprehensive', '{\"type\":\"physical\",\"answers\":{\"1\":1,\"2\":2,\"3\":1,\"4\":2,\"5\":2,\"6\":1,\"7\":2,\"8\":2,\"9\":2,\"10\":2},\"max_score\":50,\"raw_score\":17}', 34, 100, 'poor', '2025-10-30 12:45:22', NULL, NULL),
(29, 19, 'comprehensive', '{\"type\":\"mental\",\"answers\":{\"1\":5,\"2\":4,\"3\":4,\"4\":4,\"5\":4,\"6\":4,\"7\":4,\"8\":4,\"9\":5,\"10\":5},\"max_score\":47,\"raw_score\":43}', 91, 100, 'excellent', '2025-11-21 09:15:31', NULL, NULL),
(30, 19, 'comprehensive', '{\"type\":\"mental\",\"answers\":{\"1\":5,\"2\":4,\"3\":4,\"4\":4,\"5\":4,\"6\":4,\"7\":4,\"8\":4,\"9\":5,\"10\":5},\"max_score\":47,\"raw_score\":43}', 91, 100, 'excellent', '2025-11-21 09:15:35', NULL, NULL),
(31, 19, 'comprehensive', '{\"type\":\"mental\",\"answers\":{\"1\":5,\"2\":4,\"3\":4,\"4\":4,\"5\":4,\"6\":4,\"7\":4,\"8\":4,\"9\":5,\"10\":5},\"max_score\":47,\"raw_score\":43}', 91, 100, 'excellent', '2025-11-21 09:15:39', NULL, NULL),
(32, 19, 'comprehensive', '{\"type\":\"mental\",\"answers\":{\"1\":5,\"2\":4,\"3\":4,\"4\":4,\"5\":4,\"6\":4,\"7\":4,\"8\":4,\"9\":5,\"10\":5},\"max_score\":47,\"raw_score\":43}', 91, 100, 'excellent', '2025-11-21 09:15:42', NULL, NULL),
(33, 13, 'comprehensive', '{\"type\":\"mental\",\"answers\":{\"1\":2,\"2\":1,\"3\":2,\"4\":1,\"5\":2,\"6\":1,\"7\":2,\"8\":1,\"9\":2,\"10\":1},\"max_score\":47,\"raw_score\":0}', 0, 100, 'critical', '2025-12-18 07:27:17', NULL, NULL),
(34, 13, 'comprehensive', '{\"type\":\"mental\",\"answers\":{\"1\":2,\"2\":2,\"3\":1,\"4\":2,\"5\":1,\"6\":2,\"7\":1,\"8\":2,\"9\":2,\"10\":0},\"max_score\":47,\"raw_score\":0}', 0, 100, 'critical', '2025-12-18 08:20:02', NULL, NULL),
(35, 22, 'comprehensive', '{\"type\":\"mental\",\"answers\":{\"1\":2,\"2\":2,\"3\":2,\"4\":2,\"5\":2,\"6\":2,\"7\":2,\"8\":2,\"9\":2,\"10\":1},\"max_score\":47,\"raw_score\":0}', 0, 100, 'critical', '2025-12-18 08:30:16', NULL, NULL),
(36, 18, 'comprehensive', '{\"type\":\"physical\",\"answers\":{\"1\":2,\"2\":2,\"3\":2,\"4\":2,\"5\":2,\"6\":1,\"7\":2,\"8\":2,\"9\":2,\"10\":1},\"max_score\":50,\"raw_score\":18}', 36, 100, 'poor', '2025-12-18 08:35:54', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `assessment_questions`
--

CREATE TABLE `assessment_questions` (
  `id` int(11) NOT NULL,
  `question_text` text NOT NULL,
  `question_type` enum('multiple_choice','scale','text') DEFAULT 'scale',
  `category` enum('mental_health','physical_health','lifestyle','nutrition','stress') NOT NULL,
  `options` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`options`)),
  `weight` decimal(3,2) DEFAULT 1.00,
  `order_index` int(11) NOT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `assessment_questions`
--

INSERT INTO `assessment_questions` (`id`, `question_text`, `question_type`, `category`, `options`, `weight`, `order_index`, `is_active`, `created_at`) VALUES
(1, 'How would you rate your overall mental well-being?/////////   Betty', 'multiple_choice', 'mental_health', '[\"Very poor\",\"Poor\",\"Fair\",\"Good\",\"Excellent\"]', 1.20, 1, 1, '2025-09-28 10:59:03'),
(2, 'How often do you feel anxious or worried?', 'multiple_choice', 'mental_health', '[\"Always\",\"Often\",\"Sometimes\",\"Rarely\",\"Never\"]', 1.10, 2, 1, '2025-09-28 10:59:03'),
(3, 'How well do you handle stress?', 'scale', 'mental_health', '[\"Very poorly\", \"Poorly\", \"Adequately\", \"Well\", \"Very well\"]', 1.30, 3, 1, '2025-09-28 10:59:03'),
(4, 'How satisfied are you with your social relationships?', 'scale', 'mental_health', '[\"Very dissatisfied\", \"Dissatisfied\", \"Neutral\", \"Satisfied\", \"Very satisfied\"]', 1.00, 4, 1, '2025-09-28 10:59:03'),
(5, 'How would you rate your current physical fitness?', 'scale', 'physical_health', '[\"Very poor\", \"Poor\", \"Fair\", \"Good\", \"Excellent\"]', 1.30, 5, 1, '2025-09-28 10:59:03'),
(6, 'How many days per week do you exercise?', 'multiple_choice', 'physical_health', '[\"0 days\", \"1-2 days\", \"3-4 days\", \"5-6 days\", \"7 days\"]', 1.20, 6, 1, '2025-09-28 10:59:03'),
(7, 'How would you rate your energy levels throughout the day?', 'scale', 'physical_health', '[\"Very low\", \"Low\", \"Moderate\", \"High\", \"Very high\"]', 1.10, 7, 1, '2025-09-28 10:59:03'),
(8, 'How often do you experience physical pain or discomfort?', 'scale', 'physical_health', '[\"Always\", \"Often\", \"Sometimes\", \"Rarely\", \"Never\"]', 1.00, 8, 1, '2025-09-28 10:59:03'),
(9, 'How many hours of sleep do you get on average per night?', 'multiple_choice', 'lifestyle', '[\"Less than 5 hours\",\"5-6 hours\",\"6-7 hours\",\"7-8 hours\",\"More than 8 hours\"]', 1.30, 9, 1, '2025-09-28 10:59:03'),
(10, 'How would you rate the quality of your sleep?', 'scale', 'lifestyle', '[\"Very poor\", \"Poor\", \"Fair\", \"Good\", \"Excellent\"]', 1.20, 10, 1, '2025-09-28 10:59:03'),
(11, 'How often do you engage in recreational activities or hobbies?', 'scale', 'lifestyle', '[\"Never\", \"Rarely\", \"Sometimes\", \"Often\", \"Very often\"]', 1.00, 11, 1, '2025-09-28 10:59:03'),
(12, 'How would you rate your work-life balance?', 'scale', 'lifestyle', '[\"Very poor\", \"Poor\", \"Fair\", \"Good\", \"Excellent\"]', 1.10, 12, 1, '2025-09-28 10:59:03'),
(13, 'How would you rate your overall diet quality?', 'scale', 'nutrition', '[\"Very poor\", \"Poor\", \"Fair\", \"Good\", \"Excellent\"]', 1.30, 13, 1, '2025-09-28 10:59:03'),
(14, 'How many servings of fruits and vegetables do you eat daily?', 'multiple_choice', 'nutrition', '[\"0-1 servings\", \"2-3 servings\", \"4-5 servings\", \"6-7 servings\", \"8+ servings\"]', 1.20, 14, 1, '2025-09-28 10:59:03'),
(15, 'How often do you eat fast food or processed meals?', 'scale', 'nutrition', '[\"Daily\", \"Several times a week\", \"Weekly\", \"Occasionally\", \"Never\"]', 1.10, 15, 1, '2025-09-28 10:59:03'),
(16, 'How much water do you drink daily?', 'multiple_choice', 'nutrition', '[\"Less than 4 glasses\", \"4-6 glasses\", \"6-8 glasses\", \"8-10 glasses\", \"More than 10 glasses\"]', 1.00, 16, 1, '2025-09-28 10:59:03'),
(17, 'How well do you manage daily stress?', 'scale', 'stress', '[\"Very poorly\", \"Poorly\", \"Adequately\", \"Well\", \"Very well\"]', 1.30, 17, 1, '2025-09-28 10:59:03'),
(18, 'Do you have effective stress-relief techniques?', 'scale', 'stress', '[\"None at all\", \"Few techniques\", \"Some techniques\", \"Many techniques\", \"Very effective techniques\"]', 1.20, 18, 1, '2025-09-28 10:59:03'),
(19, 'How often do you take time for relaxation or mindfulness?', 'scale', 'stress', '[\"Never\", \"Rarely\", \"Sometimes\", \"Often\", \"Daily\"]', 1.10, 19, 1, '2025-09-28 10:59:03'),
(20, 'How would you rate your ability to cope with unexpected challenges?', 'scale', 'stress', '[\"Very poor\", \"Poor\", \"Fair\", \"Good\", \"Excellent\"]', 1.00, 20, 1, '2025-09-28 10:59:03');

-- --------------------------------------------------------

--
-- Table structure for table `assessment_views`
--

CREATE TABLE `assessment_views` (
  `id` int(11) NOT NULL,
  `assessment_id` int(11) NOT NULL,
  `doctor_id` int(11) NOT NULL,
  `viewed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `assessment_views`
--

INSERT INTO `assessment_views` (`id`, `assessment_id`, `doctor_id`, `viewed_at`) VALUES
(1, 20, 15, '2025-10-21 17:12:06'),
(2, 19, 15, '2025-10-21 17:05:31'),
(3, 21, 15, '2025-11-21 09:53:40'),
(19, 22, 15, '2025-11-21 09:54:59'),
(22, 23, 15, '2025-10-29 12:32:47'),
(28, 27, 15, '2025-11-21 09:43:01'),
(29, 24, 15, '2025-11-21 07:21:37'),
(37, 25, 15, '2025-11-21 09:53:07');

-- --------------------------------------------------------

--
-- Table structure for table `doctors`
--

CREATE TABLE `doctors` (
  `id` int(11) NOT NULL,
  `specialty` varchar(255) NOT NULL,
  `license_number` varchar(100) NOT NULL,
  `availability` enum('available','busy','offline') DEFAULT 'offline',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `doctors`
--

INSERT INTO `doctors` (`id`, `specialty`, `license_number`, `availability`, `created_at`) VALUES
(15, 'physician', '12345', 'offline', '2025-10-12 09:29:48'),
(20, 'other', '456789', 'offline', '2025-12-18 07:31:18'),
(21, 'other', '34567', 'offline', '2025-12-18 08:11:37');

-- --------------------------------------------------------

--
-- Table structure for table `doctor_availability`
--

CREATE TABLE `doctor_availability` (
  `id` int(11) NOT NULL,
  `doctor_id` int(11) NOT NULL,
  `day` enum('monday','tuesday','wednesday','thursday','friday','saturday','sunday') DEFAULT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `doctor_recommendations`
--

CREATE TABLE `doctor_recommendations` (
  `id` int(11) NOT NULL,
  `assessment_id` int(11) NOT NULL,
  `doctor_id` int(11) NOT NULL,
  `recommendation_text` text NOT NULL,
  `reviewed_answers` text DEFAULT NULL COMMENT 'JSON data of reviewed answers and doctor notes',
  `status` enum('pending','completed') DEFAULT 'completed',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `doctor_recommendations`
--

INSERT INTO `doctor_recommendations` (`id`, `assessment_id`, `doctor_id`, `recommendation_text`, `reviewed_answers`, `status`, `created_at`, `updated_at`) VALUES
(2, 20, 15, 'test recommendations', '{\"doctor_name\":\"Doctor\",\"review_date\":\"2025-10-21 15:40:16\",\"notes\":\"\"}', 'completed', '2025-10-21 13:40:16', '2025-10-21 13:40:16'),
(3, 19, 15, 'test2', '{\"doctor_name\":\"Doctor\",\"review_date\":\"2025-10-21 15:40:34\",\"notes\":\"\"}', 'completed', '2025-10-21 13:40:34', '2025-10-21 13:40:34'),
(4, 20, 15, 'all good ', '{\"doctor_name\":\"Doctor\",\"review_date\":\"2025-10-21 19:12:32\",\"notes\":\"definetly good\"}', 'completed', '2025-10-21 17:12:32', '2025-10-21 17:12:32'),
(5, 22, 15, 'test \r\n', '{\"doctor_name\":\"Doctor\",\"review_date\":\"2025-10-22 11:52:40\",\"notes\":\"\"}', 'completed', '2025-10-22 09:52:40', '2025-10-22 09:52:40'),
(6, 23, 15, 'kindly visit us phyically', '{\"doctor_name\":\"Doctor\",\"review_date\":\"2025-10-29 13:32:34\",\"notes\":\"needs lots of help , just dump the patient\"}', 'completed', '2025-10-29 12:32:34', '2025-10-29 12:32:34'),
(7, 27, 15, 'not good but test', '{\"doctor_name\":\"Doctor\",\"review_date\":\"2025-11-21 12:43:11\",\"notes\":\"\"}', 'completed', '2025-11-21 09:43:11', '2025-11-21 09:43:11'),
(8, 25, 15, 'test', '{\"doctor_name\":\"Doctor\",\"review_date\":\"2025-11-21 12:53:13\",\"notes\":\"\"}', 'completed', '2025-11-21 09:53:13', '2025-11-21 09:53:13'),
(9, 22, 15, 'test', '{\"doctor_name\":\"Doctor\",\"review_date\":\"2025-11-21 12:55:05\",\"notes\":\"\"}', 'completed', '2025-11-21 09:55:05', '2025-11-21 09:55:05');

-- --------------------------------------------------------

--
-- Table structure for table `habits`
--

CREATE TABLE `habits` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `frequency` enum('daily','weekly','monthly') DEFAULT 'daily',
  `target_days` int(11) DEFAULT 30,
  `streak` int(11) DEFAULT 0,
  `completed_today` tinyint(1) DEFAULT 0,
  `last_completed_date` date DEFAULT NULL,
  `missed_days` int(11) DEFAULT 0,
  `status` enum('active','completed','abandoned') DEFAULT 'active',
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `points` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `habits`
--

INSERT INTO `habits` (`id`, `user_id`, `name`, `frequency`, `target_days`, `streak`, `completed_today`, `last_completed_date`, `missed_days`, `status`, `start_date`, `end_date`, `points`, `created_at`, `updated_at`) VALUES
(14, 13, 'swimming', 'weekly', 30, 3, 0, '2025-10-21', 0, 'active', '2025-10-01', '2025-10-31', 90, '2025-10-01 18:31:22', '2025-10-22 07:48:33'),
(15, 13, 'Bicycle cycling', 'weekly', 30, 2, 0, '2025-10-21', 23, 'active', '2025-10-01', '2025-10-31', 20, '2025-10-01 19:06:15', '2025-11-15 08:01:25'),
(21, 13, 'drinking water', 'daily', 30, 1, 0, '2025-11-18', 118, 'active', '2025-10-29', '2025-11-28', 10, '2025-10-29 12:34:27', '2026-03-17 10:42:09'),
(22, 19, 'running', 'daily', 30, 0, 0, NULL, 1, 'active', '2025-11-21', '2025-12-21', 0, '2025-11-21 09:17:20', '2025-11-22 07:21:47'),
(23, 19, 'read', 'daily', 30, 0, 0, NULL, 1, 'active', '2025-11-21', '2025-12-21', 0, '2025-11-21 09:24:18', '2025-11-22 07:21:47'),
(24, 22, 'morning exercise', 'daily', 30, 0, 0, NULL, 0, 'active', '2025-12-18', '2026-01-17', 0, '2025-12-18 08:48:04', '2025-12-18 08:48:04'),
(25, 22, 'morning exercise', 'daily', 30, 0, 0, NULL, 0, 'active', '2025-12-18', '2026-01-17', 0, '2025-12-18 08:48:12', '2025-12-18 08:48:12');

-- --------------------------------------------------------

--
-- Table structure for table `habit_completions`
--

CREATE TABLE `habit_completions` (
  `id` int(11) NOT NULL,
  `habit_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `completion_date` date NOT NULL,
  `proof_type` enum('image','video') NOT NULL,
  `proof_path` varchar(500) NOT NULL,
  `description` text DEFAULT NULL,
  `verification_status` enum('pending','approved','rejected') DEFAULT 'pending',
  `verified_by` int(11) DEFAULT NULL,
  `verified_at` timestamp NULL DEFAULT NULL,
  `verification_notes` text DEFAULT NULL,
  `points_awarded` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `habit_completions`
--

INSERT INTO `habit_completions` (`id`, `habit_id`, `user_id`, `completion_date`, `proof_type`, `proof_path`, `description`, `verification_status`, `verified_by`, `verified_at`, `verification_notes`, `points_awarded`, `created_at`, `updated_at`) VALUES
(1, 15, 13, '2025-10-01', 'image', 'uploads/habits/68dd7df845bfe_1759346168.jpg', 'gone for abut 3km', 'approved', 15, '2025-10-12 10:00:35', NULL, 10, '2025-10-01 19:16:08', '2025-10-12 10:00:35'),
(2, 14, 13, '2025-10-12', 'image', 'uploads/habits/68eb9fc5d5331_1760272325.jpg', 'test 2', 'approved', 15, '2025-10-12 12:33:28', NULL, 30, '2025-10-12 12:32:05', '2025-10-12 12:33:28'),
(3, 14, 13, '2025-10-21', 'image', 'uploads/habits/68f7316ef13f8_1761030510.jpg', '', 'approved', 15, '2025-10-21 13:39:01', NULL, 30, '2025-10-21 07:08:30', '2025-10-21 13:39:01'),
(4, 15, 13, '2025-10-21', 'image', 'uploads/habits/68f731be918f4_1761030590.jpg', '', 'approved', 15, '2025-10-21 13:39:06', NULL, 10, '2025-10-21 07:09:50', '2025-10-21 13:39:06'),
(5, 14, 13, '2025-10-21', 'image', 'uploads/habits/68f73278b62fb_1761030776.jpg', '', 'approved', 15, '2025-10-21 13:39:08', NULL, 30, '2025-10-21 07:12:56', '2025-10-21 13:39:08'),
(9, 21, 13, '2025-11-18', 'image', 'uploads/habits/691c49facd895_1763461626.jpg', '', 'approved', 15, '2025-11-18 10:32:30', NULL, 10, '2025-11-18 10:27:06', '2025-11-18 10:32:30');

-- --------------------------------------------------------

--
-- Table structure for table `habit_edit_requests`
--

CREATE TABLE `habit_edit_requests` (
  `id` int(11) NOT NULL,
  `habit_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `reason` text DEFAULT NULL,
  `status` enum('pending','approved','rejected') DEFAULT 'pending',
  `admin_id` int(11) DEFAULT NULL,
  `admin_notes` text DEFAULT NULL,
  `requested_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `reviewed_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `habit_edit_requests`
--

INSERT INTO `habit_edit_requests` (`id`, `habit_id`, `user_id`, `reason`, `status`, `admin_id`, `admin_notes`, `requested_at`, `reviewed_at`) VALUES
(5, 14, 13, 'I want to change from daily to weekly because my schedule changed', 'approved', 18, 'yes', '2025-11-15 07:51:54', '2025-11-15 07:55:15'),
(7, 14, 13, 'I would like to change the frequency from weekly to better match my current schedule and commitments. This will help me stay more consistent.', 'approved', 18, '', '2025-11-15 07:52:42', '2025-11-15 07:54:59');

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `id` int(11) NOT NULL,
  `sender_id` int(11) NOT NULL,
  `recipient_id` int(11) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `body` text NOT NULL,
  `is_read` tinyint(1) DEFAULT 0,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `messages`
--

INSERT INTO `messages` (`id`, `sender_id`, `recipient_id`, `subject`, `body`, `is_read`, `read_at`, `created_at`, `updated_at`) VALUES
(7, 15, 13, 'Health Assessment Follow-up', 'Hello, I noticed your recent health assessment results and would like to offer my support and guidance. Please feel free to reach out if you have any questions or need assistance.', 1, NULL, '2025-10-12 11:15:36', '2025-10-12 12:30:32'),
(8, 15, 13, 'Doctor Recommendation - Assessment Review', 'I have reviewed your recent health assessment and provided personalized recommendations. Please check your dashboard for details.', 1, NULL, '2025-10-12 12:29:25', '2025-10-12 12:30:32'),
(9, 13, 15, 'Message', 'hi', 1, '2025-10-12 12:30:58', '2025-10-12 12:30:52', '2025-10-12 12:30:58'),
(12, 15, 13, 'Doctor Recommendation - Assessment Review', 'I have reviewed your recent health assessment and provided personalized recommendations. Please check your dashboard for details.', 1, NULL, '2025-10-21 13:40:16', '2025-10-29 07:42:20'),
(13, 15, 13, 'Doctor Recommendation - Assessment Review', 'I have reviewed your recent health assessment and provided personalized recommendations. Please check your dashboard for details.', 1, NULL, '2025-10-21 13:40:34', '2025-10-29 07:42:20'),
(14, 15, 13, 'Health Assessment Follow-up', 'Hello, I noticed your recent health assessment results and would like to offer my support and guidance. Please feel free to reach out if you have any questions or need assistance.', 1, NULL, '2025-10-21 13:40:53', '2025-10-29 07:42:20'),
(15, 15, 13, 'Health Assessment Follow-up', 'Hello, I noticed your recent health assessment results and would like to offer my support and guidance. Please feel free to reach out if you have any questions or need assistance.', 1, NULL, '2025-10-21 13:41:53', '2025-10-29 07:42:20'),
(16, 15, 13, 'Message from Dr. Doctor', 'hi', 1, NULL, '2025-10-21 13:53:24', '2025-10-29 07:42:20'),
(17, 15, 13, 'Doctor Recommendation - Assessment Review', 'I have reviewed your recent health assessment and provided personalized recommendations. Please check your dashboard for details.', 1, NULL, '2025-10-21 17:12:32', '2025-10-29 07:42:20'),
(18, 17, 15, 'Message', 'hi', 1, '2025-10-22 07:56:25', '2025-10-22 07:56:15', '2025-10-22 07:56:25'),
(19, 15, 17, 'Message from Dr. Doctor', 'Hello! I\'m checking in to see how you\'re feeling today. Have you noticed any improvements since we last spoke?', 1, NULL, '2025-10-22 07:56:35', '2025-10-22 07:56:36'),
(20, 17, 15, 'Message', 'hey', 1, '2025-10-22 08:09:22', '2025-10-22 08:09:21', '2025-10-22 08:09:22'),
(21, 15, 17, 'Doctor Recommendation - Assessment Review', 'I have reviewed your recent health assessment and provided personalized recommendations. Please check your dashboard for details.', 0, NULL, '2025-10-22 09:52:40', '2025-10-22 09:52:40'),
(22, 15, 17, 'Message from Dr. Doctor', 'Hello! I\'m checking in to see how you\'re feeling today. Have you noticed any improvements since we last spoke?', 0, NULL, '2025-10-29 07:44:54', '2025-10-29 07:44:54'),
(23, 13, 15, 'Message', 'hi kindly help', 1, '2025-10-29 12:29:06', '2025-10-29 12:28:03', '2025-10-29 12:29:06'),
(24, 15, 13, 'Doctor Recommendation - Assessment Review', 'I have reviewed your recent health assessment and provided personalized recommendations. Please check your dashboard for details.', 1, NULL, '2025-10-29 12:32:34', '2025-10-30 11:44:19'),
(25, 13, 15, 'Message', 'hello', 1, '2025-10-30 12:10:34', '2025-10-30 11:44:29', '2025-10-30 12:10:34'),
(26, 13, 15, 'Message', 'heeey', 1, '2025-10-30 12:10:34', '2025-10-30 11:59:03', '2025-10-30 12:10:34'),
(27, 13, 15, 'Message', 'heey', 1, '2025-11-18 10:32:41', '2025-10-30 12:45:55', '2025-11-18 10:32:41'),
(28, 13, 15, 'Message', 'Hello ,I think I\'m sad', 1, '2025-11-20 10:10:13', '2025-11-20 10:08:53', '2025-11-20 10:10:13'),
(29, 13, 15, 'Message', 'hahah ur not sad at all', 1, '2025-11-20 10:10:13', '2025-11-20 10:09:17', '2025-11-20 10:10:13'),
(30, 15, 13, 'Message from Dr. Doctor', 'hi i can see ur results not that good', 1, NULL, '2025-11-20 10:10:24', '2025-11-20 10:10:26'),
(31, 13, 15, 'Message', 'How can you help me,I feel like if you send me money I\'ll be better', 1, '2025-11-20 10:11:09', '2025-11-20 10:11:05', '2025-11-20 10:11:09'),
(32, 15, 13, 'Message from Dr. Doctor', 'hahah ati pesa  die die die', 1, NULL, '2025-11-20 10:11:27', '2025-11-20 10:11:28'),
(33, 13, 15, 'Message', 'pesa ni sabuni ya roho daktari', 1, '2025-11-20 10:11:58', '2025-11-20 10:11:56', '2025-11-20 10:11:58'),
(34, 15, 13, 'Message from Dr. Doctor', 'sasa ww ukatoa wapi roho', 1, NULL, '2025-11-20 10:12:30', '2025-11-20 10:12:32'),
(35, 15, 13, 'Message from Dr. Doctor', '[14:47:57] WebRTC Test page loaded\r\n[14:47:57] Browser: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36 Edg/142.0.0.0\r\n[14:48:15] Requesting camera and microphone access...\r\n[14:48:15] Protocol: https:\r\n[14:48:15] Secure Context: true\r\n[14:48:15] Total devices found: 2\r\n[14:48:15] Video devices: 1, Audio devices: 0\r\n[14:48:15] WARNING: No audio devices found!\r\n[14:48:17] ✓ Media stream obtained!\r\n[14:48:17] Video tracks: 1\r\n[14:48:17] Audio tracks: 0\r\n[14:48:17] Track: video - Integrated Camera (174f:243f) - enabled: true\r\n[14:48:27] Creating peer connection...\r\n[14:48:27] Added track to peer connection: video\r\n[14:48:27] Creating offer...\r\n[14:48:27] Signaling state: have-local-offer\r\n[14:48:27] ✓ Offer created and set as local description\r\n[14:48:27] SDP length: 5406\r\n[14:48:27] OFFER CREATED - Copy this:\r\n[14:48:29] ICE Candidate: host\r\n[14:48:29] ICE Candidate: host\r\n[14:48:29] ICE Candidate: srflx\r\n[14:48:29] ICE Candidate: srflx\r\n[14:48:29] ICE Candidate: host\r\n[14:48:29] ICE Candidate: host\r\n[14:48:33] Creating peer connection...\r\n[14:48:33] Added track to peer connection: video\r\n[14:48:33] Creating offer...\r\n[14:48:33] Signaling state: have-local-offer\r\n[14:48:33] ✓ Offer created and set as local description\r\n[14:48:33] SDP length: 5402\r\n[14:48:33] OFFER CREATED - Copy this:\r\n[14:48:35] ✗ Error creating offer: Unexpected token \'h\', \"hi\" is not valid JSON\r\n[14:48:36] ICE Candidate: host\r\n[14:48:36] ICE Candidate: host\r\n[14:48:36] ICE Candidate: host\r\n[14:48:36] ICE Candidate: host\r\n[14:48:36] ICE Candidate: srflx\r\n[14:48:36] ICE Candidate: srflx\r\n[14:48:50] Creating peer connection...\r\n[14:48:50] Added track to peer connection: video\r\n[14:48:50] Creating offer...\r\n[14:48:51] Signaling state: have-local-offer\r\n[14:48:51] ✓ Offer created and set as local description\r\n[14:48:51] SDP length: 5406\r\n[14:48:51] OFFER CREATED - Copy this:\r\n[14:48:53] ✗ Error creating offer: Unexpected token \'h\', \"hi\" is not valid JSON\r\n[14:48:53] ICE Candidate: host\r\n[14:48:53] ICE Candidate: host\r\n[14:48:53] ICE Candidate: host\r\n[14:48:53] ICE Candidate: host\r\n[14:48:54] ICE Candidate: srflx\r\n[14:48:54] ICE Candidate: srflx', 1, NULL, '2025-11-20 11:49:39', '2025-11-20 12:23:26'),
(36, 15, 13, 'Doctor Recommendation - Assessment Review', 'I have reviewed your recent health assessment and provided personalized recommendations. Please check your dashboard for details.', 1, NULL, '2025-11-21 09:43:11', '2025-11-23 09:40:50'),
(37, 15, 13, 'Doctor Recommendation - Assessment Review', 'I have reviewed your recent health assessment and provided personalized recommendations. Please check your dashboard for details.', 1, NULL, '2025-11-21 09:53:13', '2025-11-23 09:40:50'),
(38, 15, 17, 'Doctor Recommendation - Assessment Review', 'I have reviewed your recent health assessment and provided personalized recommendations. Please check your dashboard for details.', 0, NULL, '2025-11-21 09:55:05', '2025-11-21 09:55:05');

-- --------------------------------------------------------

--
-- Table structure for table `recommendations`
--

CREATE TABLE `recommendations` (
  `id` int(11) NOT NULL,
  `assessment_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `details` text NOT NULL,
  `urgency` enum('low','medium','high') NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `rewards`
--

CREATE TABLE `rewards` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `points` int(11) DEFAULT 0,
  `tier` enum('bronze','silver','gold') DEFAULT 'bronze',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `rewards`
--

INSERT INTO `rewards` (`id`, `user_id`, `points`, `tier`, `created_at`, `updated_at`) VALUES
(7, 13, 0, 'bronze', '2025-09-28 10:09:05', '2025-09-28 10:09:05'),
(9, 13, 10, 'bronze', '2025-10-12 10:00:35', '2025-10-12 10:00:35'),
(10, 13, 40, 'bronze', '2025-10-12 12:33:28', '2025-10-12 12:33:28'),
(11, 13, 53, 'bronze', '2025-10-21 06:58:12', '2025-10-21 06:58:12'),
(12, 13, 83, 'bronze', '2025-10-21 13:39:01', '2025-10-21 13:39:01'),
(13, 13, 93, 'bronze', '2025-10-21 13:39:06', '2025-10-21 13:39:06'),
(14, 13, 123, 'bronze', '2025-10-21 13:39:08', '2025-10-21 13:39:08'),
(15, 17, 0, 'bronze', '2025-10-22 07:51:58', '2025-10-22 07:51:58'),
(16, 17, 10, 'bronze', '2025-10-22 09:08:45', '2025-10-22 09:08:45'),
(17, 17, 20, 'bronze', '2025-10-22 09:45:04', '2025-10-22 09:45:04'),
(18, 17, 30, 'bronze', '2025-10-22 09:46:33', '2025-10-22 09:46:33'),
(19, 18, 0, 'bronze', '2025-11-06 10:08:26', '2025-11-06 10:08:26'),
(20, 13, 133, 'bronze', '2025-11-18 10:32:30', '2025-11-18 10:32:30'),
(21, 19, 0, 'bronze', '2025-11-21 08:38:43', '2025-11-21 08:38:43'),
(22, 22, 0, 'bronze', '2025-12-18 08:28:33', '2025-12-18 08:28:33');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(128) NOT NULL,
  `user_id` int(11) NOT NULL,
  `expires_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `data` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `expires_at`, `data`, `created_at`) VALUES
('af5grd3fj3g9jrr4pp21vibl8e', 19, '2025-11-23 05:25:14', NULL, '2025-11-22 07:25:14'),
('f38ekoo460ic3qnmosr5bbmebu', 21, '2025-12-19 08:13:05', NULL, '2025-12-18 08:13:05'),
('g7ce0i12l0ba8a002n732cq5pj', 19, '2025-11-23 05:21:46', NULL, '2025-11-22 07:21:46'),
('o22qql60a943kc1k3f1bc25caq', 20, '2025-12-19 07:32:00', NULL, '2025-12-18 07:32:00'),
('rsjq3aqc68unl9rp1137rmr28o', 15, '2026-03-18 11:01:07', NULL, '2026-03-17 11:01:07');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `role` enum('user','doctor','admin') DEFAULT 'user',
  `email` varchar(255) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `bio` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `reset_token` varchar(255) DEFAULT NULL,
  `reset_token_expiry` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `role`, `email`, `password_hash`, `name`, `phone`, `avatar`, `bio`, `created_at`, `updated_at`, `reset_token`, `reset_token_expiry`) VALUES
(13, 'user', 'user@gmail.com', '$2y$10$.5b78udNzFscjC9zy7Mpve/ISX0T77UZYFZmWNwtUJ2IiI53W7r4m', 'user', '+254746075436', 'assets/uploads/avatars/avatar_13_1760261150.jpg', 'test update', '2025-09-28 10:09:05', '2025-10-12 09:26:42', NULL, NULL),
(15, 'doctor', 'doctor@gmail.com', '$2y$10$DGFOuL8c6qd3aKFG1TeM3OxJRMC0FeF1bJSZpDAU4bEGNLwkeb06i', 'Doctor', '0746075436', 'assets/uploads/avatars/doctor_15_1760263807.jpg', 'test doctor', '2025-10-12 09:29:48', '2025-11-06 12:19:40', NULL, NULL),
(17, 'user', 'user2@gmail.com', '$2y$10$B1DmQfEAPwoczyVFH.wFfORyR2Ij7QymFwlvoJm2hD06uCAODdKW2', 'user2', NULL, NULL, NULL, '2025-10-22 07:51:58', '2025-10-22 07:51:58', NULL, NULL),
(18, 'admin', 'admin@gmail.com', '$2y$10$0UAjFF0ZhggzVAXl.RA2dO5lGKgFatWctyTnH62voM/jU4LfzoWLO', 'admin', NULL, NULL, NULL, '2025-11-06 10:08:26', '2025-11-06 10:09:00', NULL, NULL),
(19, 'user', 'edwinmeiteikini@gmail.com', '$2y$10$YK2oodXpjE8qqdfweBld9e4/KLZlP/K.Aqp4gomQi000MSjU6vOFe', 'Edwin', NULL, NULL, NULL, '2025-11-21 08:38:43', '2025-12-19 07:48:53', NULL, NULL),
(20, 'doctor', 'kinyuabeatrice45@gmail.com', '$2y$10$zJpPGgGAuS1Nswy9BN2hgOcUqxewXpAlzyjaRMTv36Ybu6XzcC7y.', 'Beatrice Wanjiku', NULL, NULL, NULL, '2025-12-18 07:31:18', '2025-12-19 07:48:53', NULL, NULL),
(21, 'doctor', 'kinyuabeatrice75@gmail.com', '$2y$10$bzSN0c5bR0oxulOUo3UKXug6USKFqU32JsbOEfvxbEGT6Dcgw/mIK', 'therapist', NULL, NULL, NULL, '2025-12-18 08:11:37', '2025-12-18 08:11:37', NULL, NULL),
(22, 'user', 'kinyuaeric385@gmail.com', '$2y$10$AJ5NQjlG4sKUl9K1gw8mEuK.TovMeOLstG1PCzNjGWbq.ozO4rf2i', 'betty', NULL, NULL, NULL, '2025-12-18 08:28:32', '2025-12-18 08:28:32', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_doctor_connections`
--

CREATE TABLE `user_doctor_connections` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `doctor_id` int(11) NOT NULL,
  `assessment_id` int(11) DEFAULT NULL,
  `status` enum('active','completed','cancelled') DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_doctor_connections`
--

INSERT INTO `user_doctor_connections` (`id`, `user_id`, `doctor_id`, `assessment_id`, `status`, `created_at`) VALUES
(4, 13, 15, 20, 'active', '2025-10-21 13:40:53'),
(6, 17, 15, NULL, 'active', '2025-11-06 10:22:58'),
(7, 19, 15, NULL, 'active', '2025-11-21 09:06:10'),
(8, 13, 20, NULL, 'active', '2025-12-18 07:36:20'),
(9, 13, 21, NULL, 'active', '2025-12-18 08:18:58'),
(10, 22, 21, NULL, 'active', '2025-12-18 08:55:54'),
(11, 22, 15, NULL, 'active', '2025-12-18 08:56:23');

-- --------------------------------------------------------

--
-- Table structure for table `video_calls`
--

CREATE TABLE `video_calls` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `doctor_id` int(11) NOT NULL,
  `session_id` varchar(255) NOT NULL,
  `status` enum('initiating','ringing','active','ended','rejected','missed') DEFAULT 'initiating',
  `started_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `answered_at` timestamp NULL DEFAULT NULL,
  `ended_at` timestamp NULL DEFAULT NULL,
  `duration_seconds` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `video_calls`
--

INSERT INTO `video_calls` (`id`, `user_id`, `doctor_id`, `session_id`, `status`, `started_at`, `answered_at`, `ended_at`, `duration_seconds`) VALUES
(1, 13, 15, 'call_1763462645083_gomh4ojn1', 'ended', '2025-11-18 10:44:19', '2025-11-18 10:44:32', '2025-11-18 10:45:21', -7151),
(24, 13, 15, 'call_1763636789510_dpzce4d97', 'ended', '2025-11-20 11:06:32', '2025-11-20 11:06:36', '2025-11-20 11:10:36', -6960),
(32, 13, 15, 'call_1763645166028_seo6gn5ko', 'missed', '2025-11-20 13:26:07', NULL, '2025-11-20 13:26:28', 0),
(33, 13, 15, 'call_1766042449766_scr88h1vf', 'ended', '2025-12-18 07:21:03', NULL, '2025-12-18 07:21:39', 0),
(34, 22, 21, 'call_1766048681209_29cug2qt2', 'missed', '2025-12-18 09:05:44', NULL, '2025-12-18 09:06:05', 0);

-- --------------------------------------------------------

--
-- Table structure for table `video_call_signals`
--

CREATE TABLE `video_call_signals` (
  `id` int(11) NOT NULL,
  `session_id` varchar(255) NOT NULL,
  `sender_id` int(11) NOT NULL,
  `recipient` enum('user','doctor') NOT NULL,
  `signal_data` text NOT NULL,
  `delivered` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `video_call_signals`
--

INSERT INTO `video_call_signals` (`id`, `session_id`, `sender_id`, `recipient`, `signal_data`, `delivered`, `created_at`) VALUES
(1, 'call_1763462645083_gomh4ojn1', 13, 'doctor', '{\"offer\":{\"sdp\":\"v=0\\r\\no=- 4750506781475501003 2 IN IP4 127.0.0.1\\r\\ns=-\\r\\nt=0 0\\r\\na=group:BUNDLE 0 1\\r\\na=extmap-allow-mixed\\r\\na=msid-semantic: WMS 68554b5e-e4e0-4600-9488-1b18367202f1\\r\\nm=audio 9 UDP\\/TLS\\/RTP\\/SAVPF 111 63 9 0 8 13 110 126\\r\\nc=IN IP4 0.0.0.0\\r\\na=rtcp:9 IN IP4 0.0.0.0\\r\\na=ice-ufrag:WoCn\\r\\na=ice-pwd:gVQ5xVa4P9AvCUe2KIYQig3\\/\\r\\na=ice-options:trickle\\r\\na=fingerprint:sha-256 E5:34:94:CD:4E:60:8B:6A:A4:3E:6C:8F:AC:6F:A4:71:54:B2:8A:2E:A5:C2:0F:27:88:BF:2E:77:7F:17:E1:FA\\r\\na=setup:actpass\\r\\na=mid:0\\r\\na=extmap:1 urn:ietf:params:rtp-hdrext:ssrc-audio-level\\r\\na=extmap:2 http:\\/\\/www.webrtc.org\\/experiments\\/rtp-hdrext\\/abs-send-time\\r\\na=extmap:3 http:\\/\\/www.ietf.org\\/id\\/draft-holmer-rmcat-transport-wide-cc-extensions-01\\r\\na=extmap:4 urn:ietf:params:rtp-hdrext:sdes:mid\\r\\na=sendrecv\\r\\na=msid:68554b5e-e4e0-4600-9488-1b18367202f1 cb867203-8865-48c0-a636-8d75e2ae9960\\r\\na=rtcp-mux\\r\\na=rtcp-rsize\\r\\na=rtpmap:111 opus\\/48000\\/2\\r\\na=rtcp-fb:111 transport-cc\\r\\na=fmtp:111 minptime=10;useinbandfec=1\\r\\na=rtpmap:63 red\\/48000\\/2\\r\\na=fmtp:63 111\\/111\\r\\na=rtpmap:9 G722\\/8000\\r\\na=rtpmap:0 PCMU\\/8000\\r\\na=rtpmap:8 PCMA\\/8000\\r\\na=rtpmap:13 CN\\/8000\\r\\na=rtpmap:110 telephone-event\\/48000\\r\\na=rtpmap:126 telephone-event\\/8000\\r\\na=ssrc:1218314490 cname:Jlu2tWQm4Jgd6\\/YT\\r\\na=ssrc:1218314490 msid:68554b5e-e4e0-4600-9488-1b18367202f1 cb867203-8865-48c0-a636-8d75e2ae9960\\r\\nm=video 9 UDP\\/TLS\\/RTP\\/SAVPF 96 97 103 104 107 108 109 114 115 116 117 118 39 40 45 46 98 99 100 101 119 120 49 50 123 124 125\\r\\nc=IN IP4 0.0.0.0\\r\\na=rtcp:9 IN IP4 0.0.0.0\\r\\na=ice-ufrag:WoCn\\r\\na=ice-pwd:gVQ5xVa4P9AvCUe2KIYQig3\\/\\r\\na=ice-options:trickle\\r\\na=fingerprint:sha-256 E5:34:94:CD:4E:60:8B:6A:A4:3E:6C:8F:AC:6F:A4:71:54:B2:8A:2E:A5:C2:0F:27:88:BF:2E:77:7F:17:E1:FA\\r\\na=setup:actpass\\r\\na=mid:1\\r\\na=extmap:14 urn:ietf:params:rtp-hdrext:toffset\\r\\na=extmap:2 http:\\/\\/www.webrtc.org\\/experiments\\/rtp-hdrext\\/abs-send-time\\r\\na=extmap:13 urn:3gpp:video-orientation\\r\\na=extmap:3 http:\\/\\/www.ietf.org\\/id\\/draft-holmer-rmcat-transport-wide-cc-extensions-01\\r\\na=extmap:5 http:\\/\\/www.webrtc.org\\/experiments\\/rtp-hdrext\\/playout-delay\\r\\na=extmap:6 http:\\/\\/www.webrtc.org\\/experiments\\/rtp-hdrext\\/video-content-type\\r\\na=extmap:7 http:\\/\\/www.webrtc.org\\/experiments\\/rtp-hdrext\\/video-timing\\r\\na=extmap:8 http:\\/\\/www.webrtc.org\\/experiments\\/rtp-hdrext\\/color-space\\r\\na=extmap:4 urn:ietf:params:rtp-hdrext:sdes:mid\\r\\na=extmap:10 urn:ietf:params:rtp-hdrext:sdes:rtp-stream-id\\r\\na=extmap:11 urn:ietf:params:rtp-hdrext:sdes:repaired-rtp-stream-id\\r\\na=sendrecv\\r\\na=msid:68554b5e-e4e0-4600-9488-1b18367202f1 20fd8586-c32c-4efb-882e-d2848ff59858\\r\\na=rtcp-mux\\r\\na=rtcp-rsize\\r\\na=rtpmap:96 VP8\\/90000\\r\\na=rtcp-fb:96 goog-remb\\r\\na=rtcp-fb:96 transport-cc\\r\\na=rtcp-fb:96 ccm fir\\r\\na=rtcp-fb:96 nack\\r\\na=rtcp-fb:96 nack pli\\r\\na=rtpmap:97 rtx\\/90000\\r\\na=fmtp:97 apt=96\\r\\na=rtpmap:103 H264\\/90000\\r\\na=rtcp-fb:103 goog-remb\\r\\na=rtcp-fb:103 transport-cc\\r\\na=rtcp-fb:103 ccm fir\\r\\na=rtcp-fb:103 nack\\r\\na=rtcp-fb:103 nack pli\\r\\na=fmtp:103 level-asymmetry-allowed=1;packetization-mode=1;profile-level-id=42001f\\r\\na=rtpmap:104 rtx\\/90000\\r\\na=fmtp:104 apt=103\\r\\na=rtpmap:107 H264\\/90000\\r\\na=rtcp-fb:107 goog-remb\\r\\na=rtcp-fb:107 transport-cc\\r\\na=rtcp-fb:107 ccm fir\\r\\na=rtcp-fb:107 nack\\r\\na=rtcp-fb:107 nack pli\\r\\na=fmtp:107 level-asymmetry-allowed=1;packetization-mode=0;profile-level-id=42001f\\r\\na=rtpmap:108 rtx\\/90000\\r\\na=fmtp:108 apt=107\\r\\na=rtpmap:109 H264\\/90000\\r\\na=rtcp-fb:109 goog-remb\\r\\na=rtcp-fb:109 transport-cc\\r\\na=rtcp-fb:109 ccm fir\\r\\na=rtcp-fb:109 nack\\r\\na=rtcp-fb:109 nack pli\\r\\na=fmtp:109 level-asymmetry-allowed=1;packetization-mode=1;profile-level-id=42e01f\\r\\na=rtpmap:114 rtx\\/90000\\r\\na=fmtp:114 apt=109\\r\\na=rtpmap:115 H264\\/90000\\r\\na=rtcp-fb:115 goog-remb\\r\\na=rtcp-fb:115 transport-cc\\r\\na=rtcp-fb:115 ccm fir\\r\\na=rtcp-fb:115 nack\\r\\na=rtcp-fb:115 nack pli\\r\\na=fmtp:115 level-asymmetry-allowed=1;packetization-mode=0;profile-level-id=42e01f\\r\\na=rtpmap:116 rtx\\/90000\\r\\na=fmtp:116 apt=115\\r\\na=rtpmap:117 H264\\/90000\\r\\na=rtcp-fb:117 goog-remb\\r\\na=rtcp-fb:117 transport-cc\\r\\na=rtcp-fb:117 ccm fir\\r\\na=rtcp-fb:117 nack\\r\\na=rtcp-fb:117 nack pli\\r\\na=fmtp:117 level-asymmetry-allowed=1;packetization-mode=1;profile-level-id=4d001f\\r\\na=rtpmap:118 rtx\\/90000\\r\\na=fmtp:118 apt=117\\r\\na=rtpmap:39 H264\\/90000\\r\\na=rtcp-fb:39 goog-remb\\r\\na=rtcp-fb:39 transport-cc\\r\\na=rtcp-fb:39 ccm fir\\r\\na=rtcp-fb:39 nack\\r\\na=rtcp-fb:39 nack pli\\r\\na=fmtp:39 level-asymmetry-allowed=1;packetization-mode=0;profile-level-id=4d001f\\r\\na=rtpmap:40 rtx\\/90000\\r\\na=fmtp:40 apt=39\\r\\na=rtpmap:45 AV1\\/90000\\r\\na=rtcp-fb:45 goog-remb\\r\\na=rtcp-fb:45 transport-cc\\r\\na=rtcp-fb:45 ccm fir\\r\\na=rtcp-fb:45 nack\\r\\na=rtcp-fb:45 nack pli\\r\\na=fmtp:45 level-idx=5;profile=0;tier=0\\r\\na=rtpmap:46 rtx\\/90000\\r\\na=fmtp:46 apt=45\\r\\na=rtpmap:98 VP9\\/90000\\r\\na=rtcp-fb:98 goog-remb\\r\\na=rtcp-fb:98 transport-cc\\r\\na=rtcp-fb:98 ccm fir\\r\\na=rtcp-fb:98 nack\\r\\na=rtcp-fb:98 nack pli\\r\\na=fmtp:98 profile-id=0\\r\\na=rtpmap:99 rtx\\/90000\\r\\na=fmtp:99 apt=98\\r\\na=rtpmap:100 VP9\\/90000\\r\\na=rtcp-fb:100 goog-remb\\r\\na=rtcp-fb:100 transport-cc\\r\\na=rtcp-fb:100 ccm fir\\r\\na=rtcp-fb:100 nack\\r\\na=rtcp-fb:100 nack pli\\r\\na=fmtp:100 profile-id=2\\r\\na=rtpmap:101 rtx\\/90000\\r\\na=fmtp:101 apt=100\\r\\na=rtpmap:119 H264\\/90000\\r\\na=rtcp-fb:119 goog-remb\\r\\na=rtcp-fb:119 transport-cc\\r\\na=rtcp-fb:119 ccm fir\\r\\na=rtcp-fb:119 nack\\r\\na=rtcp-fb:119 nack pli\\r\\na=fmtp:119 level-asymmetry-allowed=1;packetization-mode=1;profile-level-id=64001f\\r\\na=rtpmap:120 rtx\\/90000\\r\\na=fmtp:120 apt=119\\r\\na=rtpmap:49 H265\\/90000\\r\\na=rtcp-fb:49 goog-remb\\r\\na=rtcp-fb:49 transport-cc\\r\\na=rtcp-fb:49 ccm fir\\r\\na=rtcp-fb:49 nack\\r\\na=rtcp-fb:49 nack pli\\r\\na=fmtp:49 level-id=93;profile-id=1;tier-flag=0;tx-mode=SRST\\r\\na=rtpmap:50 rtx\\/90000\\r\\na=fmtp:50 apt=49\\r\\na=rtpmap:123 red\\/90000\\r\\na=rtpmap:124 rtx\\/90000\\r\\na=fmtp:124 apt=123\\r\\na=rtpmap:125 ulpfec\\/90000\\r\\na=ssrc-group:FID 3006735360 3636921671\\r\\na=ssrc:3006735360 cname:Jlu2tWQm4Jgd6\\/YT\\r\\na=ssrc:3006735360 msid:68554b5e-e4e0-4600-9488-1b18367202f1 20fd8586-c32c-4efb-882e-d2848ff59858\\r\\na=ssrc:3636921671 cname:Jlu2tWQm4Jgd6\\/YT\\r\\na=ssrc:3636921671 msid:68554b5e-e4e0-4600-9488-1b18367202f1 20fd8586-c32c-4efb-882e-d2848ff59858\\r\\n\",\"type\":\"offer\"}}', 1, '2025-11-18 10:44:48'),
(2, 'call_1763462645083_gomh4ojn1', 13, 'doctor', '{\"ice_candidate\":{\"candidate\":\"candidate:201498078 1 tcp 1518280447 192.168.1.176 9 typ host tcptype active generation 0 ufrag WoCn network-id 1 network-cost 10\",\"sdpMid\":\"1\",\"sdpMLineIndex\":1,\"usernameFragment\":\"WoCn\"}}', 1, '2025-11-18 10:44:50'),
(3, 'call_1763462645083_gomh4ojn1', 13, 'doctor', '{\"ice_candidate\":{\"candidate\":\"candidate:4071115082 1 udp 2122260223 192.168.1.176 60908 typ host generation 0 ufrag WoCn network-id 1 network-cost 10\",\"sdpMid\":\"0\",\"sdpMLineIndex\":0,\"usernameFragment\":\"WoCn\"}}', 1, '2025-11-18 10:44:51'),
(4, 'call_1763462645083_gomh4ojn1', 13, 'doctor', '{\"ice_candidate\":{\"candidate\":\"candidate:201498078 1 tcp 1518280447 192.168.1.176 9 typ host tcptype active generation 0 ufrag WoCn network-id 1 network-cost 10\",\"sdpMid\":\"0\",\"sdpMLineIndex\":0,\"usernameFragment\":\"WoCn\"}}', 1, '2025-11-18 10:44:52'),
(5, 'call_1763462645083_gomh4ojn1', 13, 'doctor', '{\"ice_candidate\":{\"candidate\":\"candidate:4071115082 1 udp 2122260223 192.168.1.176 60909 typ host generation 0 ufrag WoCn network-id 1 network-cost 10\",\"sdpMid\":\"1\",\"sdpMLineIndex\":1,\"usernameFragment\":\"WoCn\"}}', 1, '2025-11-18 10:44:53'),
(6, 'call_1763462645083_gomh4ojn1', 13, 'doctor', '{\"ice_candidate\":{\"candidate\":\"candidate:862330368 1 udp 1686052607 154.78.77.238 60908 typ srflx raddr 192.168.1.176 rport 60908 generation 0 ufrag WoCn network-id 1 network-cost 10\",\"sdpMid\":\"0\",\"sdpMLineIndex\":0,\"usernameFragment\":\"WoCn\"}}', 1, '2025-11-18 10:44:56'),
(7, 'call_1763462645083_gomh4ojn1', 13, 'doctor', '{\"ice_candidate\":{\"candidate\":\"candidate:862330368 1 udp 1686052607 154.78.77.238 60909 typ srflx raddr 192.168.1.176 rport 60909 generation 0 ufrag WoCn network-id 1 network-cost 10\",\"sdpMid\":\"1\",\"sdpMLineIndex\":1,\"usernameFragment\":\"WoCn\"}}', 1, '2025-11-18 10:44:58'),
(248, 'call_1763636789510_dpzce4d97', 13, 'doctor', '{\"offer\":{\"sdp\":\"v=0\\r\\no=- 6840604991638852279 2 IN IP4 127.0.0.1\\r\\ns=-\\r\\nt=0 0\\r\\na=group:BUNDLE 0 1\\r\\na=extmap-allow-mixed\\r\\na=msid-semantic: WMS 3cab1e6d-a2b2-49e6-accd-50a81e964492\\r\\nm=audio 9 UDP\\/TLS\\/RTP\\/SAVPF 111 63 9 0 8 13 110 126\\r\\nc=IN IP4 0.0.0.0\\r\\na=rtcp:9 IN IP4 0.0.0.0\\r\\na=ice-ufrag:sO1B\\r\\na=ice-pwd:8jKgSiqN8K\\/bfMchs7kVByMm\\r\\na=ice-options:trickle\\r\\na=fingerprint:sha-256 50:36:61:B9:9A:FA:1E:06:7A:FD:C8:BD:58:F1:A1:72:9F:B7:63:09:86:F1:2C:CC:AF:06:97:5F:05:5C:9C:75\\r\\na=setup:actpass\\r\\na=mid:0\\r\\na=extmap:1 urn:ietf:params:rtp-hdrext:ssrc-audio-level\\r\\na=extmap:2 http:\\/\\/www.webrtc.org\\/experiments\\/rtp-hdrext\\/abs-send-time\\r\\na=extmap:3 http:\\/\\/www.ietf.org\\/id\\/draft-holmer-rmcat-transport-wide-cc-extensions-01\\r\\na=extmap:4 urn:ietf:params:rtp-hdrext:sdes:mid\\r\\na=sendrecv\\r\\na=msid:3cab1e6d-a2b2-49e6-accd-50a81e964492 ca0e8e9c-db3a-470c-a53d-ec70359b01dc\\r\\na=rtcp-mux\\r\\na=rtcp-rsize\\r\\na=rtpmap:111 opus\\/48000\\/2\\r\\na=rtcp-fb:111 transport-cc\\r\\na=fmtp:111 minptime=10;useinbandfec=1\\r\\na=rtpmap:63 red\\/48000\\/2\\r\\na=fmtp:63 111\\/111\\r\\na=rtpmap:9 G722\\/8000\\r\\na=rtpmap:0 PCMU\\/8000\\r\\na=rtpmap:8 PCMA\\/8000\\r\\na=rtpmap:13 CN\\/8000\\r\\na=rtpmap:110 telephone-event\\/48000\\r\\na=rtpmap:126 telephone-event\\/8000\\r\\na=ssrc:2678197284 cname:besqhILPH45QV1YA\\r\\na=ssrc:2678197284 msid:3cab1e6d-a2b2-49e6-accd-50a81e964492 ca0e8e9c-db3a-470c-a53d-ec70359b01dc\\r\\nm=video 9 UDP\\/TLS\\/RTP\\/SAVPF 96 97 103 104 107 108 109 114 115 116 117 118 39 40 45 46 98 99 100 101 119 120 49 50 123 124 125\\r\\nc=IN IP4 0.0.0.0\\r\\na=rtcp:9 IN IP4 0.0.0.0\\r\\na=ice-ufrag:sO1B\\r\\na=ice-pwd:8jKgSiqN8K\\/bfMchs7kVByMm\\r\\na=ice-options:trickle\\r\\na=fingerprint:sha-256 50:36:61:B9:9A:FA:1E:06:7A:FD:C8:BD:58:F1:A1:72:9F:B7:63:09:86:F1:2C:CC:AF:06:97:5F:05:5C:9C:75\\r\\na=setup:actpass\\r\\na=mid:1\\r\\na=extmap:14 urn:ietf:params:rtp-hdrext:toffset\\r\\na=extmap:2 http:\\/\\/www.webrtc.org\\/experiments\\/rtp-hdrext\\/abs-send-time\\r\\na=extmap:13 urn:3gpp:video-orientation\\r\\na=extmap:3 http:\\/\\/www.ietf.org\\/id\\/draft-holmer-rmcat-transport-wide-cc-extensions-01\\r\\na=extmap:5 http:\\/\\/www.webrtc.org\\/experiments\\/rtp-hdrext\\/playout-delay\\r\\na=extmap:6 http:\\/\\/www.webrtc.org\\/experiments\\/rtp-hdrext\\/video-content-type\\r\\na=extmap:7 http:\\/\\/www.webrtc.org\\/experiments\\/rtp-hdrext\\/video-timing\\r\\na=extmap:8 http:\\/\\/www.webrtc.org\\/experiments\\/rtp-hdrext\\/color-space\\r\\na=extmap:4 urn:ietf:params:rtp-hdrext:sdes:mid\\r\\na=extmap:10 urn:ietf:params:rtp-hdrext:sdes:rtp-stream-id\\r\\na=extmap:11 urn:ietf:params:rtp-hdrext:sdes:repaired-rtp-stream-id\\r\\na=sendrecv\\r\\na=msid:3cab1e6d-a2b2-49e6-accd-50a81e964492 d1a58bf4-31c4-4692-85a0-f08713dd1cd3\\r\\na=rtcp-mux\\r\\na=rtcp-rsize\\r\\na=rtpmap:96 VP8\\/90000\\r\\na=rtcp-fb:96 goog-remb\\r\\na=rtcp-fb:96 transport-cc\\r\\na=rtcp-fb:96 ccm fir\\r\\na=rtcp-fb:96 nack\\r\\na=rtcp-fb:96 nack pli\\r\\na=rtpmap:97 rtx\\/90000\\r\\na=fmtp:97 apt=96\\r\\na=rtpmap:103 H264\\/90000\\r\\na=rtcp-fb:103 goog-remb\\r\\na=rtcp-fb:103 transport-cc\\r\\na=rtcp-fb:103 ccm fir\\r\\na=rtcp-fb:103 nack\\r\\na=rtcp-fb:103 nack pli\\r\\na=fmtp:103 level-asymmetry-allowed=1;packetization-mode=1;profile-level-id=42001f\\r\\na=rtpmap:104 rtx\\/90000\\r\\na=fmtp:104 apt=103\\r\\na=rtpmap:107 H264\\/90000\\r\\na=rtcp-fb:107 goog-remb\\r\\na=rtcp-fb:107 transport-cc\\r\\na=rtcp-fb:107 ccm fir\\r\\na=rtcp-fb:107 nack\\r\\na=rtcp-fb:107 nack pli\\r\\na=fmtp:107 level-asymmetry-allowed=1;packetization-mode=0;profile-level-id=42001f\\r\\na=rtpmap:108 rtx\\/90000\\r\\na=fmtp:108 apt=107\\r\\na=rtpmap:109 H264\\/90000\\r\\na=rtcp-fb:109 goog-remb\\r\\na=rtcp-fb:109 transport-cc\\r\\na=rtcp-fb:109 ccm fir\\r\\na=rtcp-fb:109 nack\\r\\na=rtcp-fb:109 nack pli\\r\\na=fmtp:109 level-asymmetry-allowed=1;packetization-mode=1;profile-level-id=42e01f\\r\\na=rtpmap:114 rtx\\/90000\\r\\na=fmtp:114 apt=109\\r\\na=rtpmap:115 H264\\/90000\\r\\na=rtcp-fb:115 goog-remb\\r\\na=rtcp-fb:115 transport-cc\\r\\na=rtcp-fb:115 ccm fir\\r\\na=rtcp-fb:115 nack\\r\\na=rtcp-fb:115 nack pli\\r\\na=fmtp:115 level-asymmetry-allowed=1;packetization-mode=0;profile-level-id=42e01f\\r\\na=rtpmap:116 rtx\\/90000\\r\\na=fmtp:116 apt=115\\r\\na=rtpmap:117 H264\\/90000\\r\\na=rtcp-fb:117 goog-remb\\r\\na=rtcp-fb:117 transport-cc\\r\\na=rtcp-fb:117 ccm fir\\r\\na=rtcp-fb:117 nack\\r\\na=rtcp-fb:117 nack pli\\r\\na=fmtp:117 level-asymmetry-allowed=1;packetization-mode=1;profile-level-id=4d001f\\r\\na=rtpmap:118 rtx\\/90000\\r\\na=fmtp:118 apt=117\\r\\na=rtpmap:39 H264\\/90000\\r\\na=rtcp-fb:39 goog-remb\\r\\na=rtcp-fb:39 transport-cc\\r\\na=rtcp-fb:39 ccm fir\\r\\na=rtcp-fb:39 nack\\r\\na=rtcp-fb:39 nack pli\\r\\na=fmtp:39 level-asymmetry-allowed=1;packetization-mode=0;profile-level-id=4d001f\\r\\na=rtpmap:40 rtx\\/90000\\r\\na=fmtp:40 apt=39\\r\\na=rtpmap:45 AV1\\/90000\\r\\na=rtcp-fb:45 goog-remb\\r\\na=rtcp-fb:45 transport-cc\\r\\na=rtcp-fb:45 ccm fir\\r\\na=rtcp-fb:45 nack\\r\\na=rtcp-fb:45 nack pli\\r\\na=fmtp:45 level-idx=5;profile=0;tier=0\\r\\na=rtpmap:46 rtx\\/90000\\r\\na=fmtp:46 apt=45\\r\\na=rtpmap:98 VP9\\/90000\\r\\na=rtcp-fb:98 goog-remb\\r\\na=rtcp-fb:98 transport-cc\\r\\na=rtcp-fb:98 ccm fir\\r\\na=rtcp-fb:98 nack\\r\\na=rtcp-fb:98 nack pli\\r\\na=fmtp:98 profile-id=0\\r\\na=rtpmap:99 rtx\\/90000\\r\\na=fmtp:99 apt=98\\r\\na=rtpmap:100 VP9\\/90000\\r\\na=rtcp-fb:100 goog-remb\\r\\na=rtcp-fb:100 transport-cc\\r\\na=rtcp-fb:100 ccm fir\\r\\na=rtcp-fb:100 nack\\r\\na=rtcp-fb:100 nack pli\\r\\na=fmtp:100 profile-id=2\\r\\na=rtpmap:101 rtx\\/90000\\r\\na=fmtp:101 apt=100\\r\\na=rtpmap:119 H264\\/90000\\r\\na=rtcp-fb:119 goog-remb\\r\\na=rtcp-fb:119 transport-cc\\r\\na=rtcp-fb:119 ccm fir\\r\\na=rtcp-fb:119 nack\\r\\na=rtcp-fb:119 nack pli\\r\\na=fmtp:119 level-asymmetry-allowed=1;packetization-mode=1;profile-level-id=64001f\\r\\na=rtpmap:120 rtx\\/90000\\r\\na=fmtp:120 apt=119\\r\\na=rtpmap:49 H265\\/90000\\r\\na=rtcp-fb:49 goog-remb\\r\\na=rtcp-fb:49 transport-cc\\r\\na=rtcp-fb:49 ccm fir\\r\\na=rtcp-fb:49 nack\\r\\na=rtcp-fb:49 nack pli\\r\\na=fmtp:49 level-id=93;profile-id=1;tier-flag=0;tx-mode=SRST\\r\\na=rtpmap:50 rtx\\/90000\\r\\na=fmtp:50 apt=49\\r\\na=rtpmap:123 red\\/90000\\r\\na=rtpmap:124 rtx\\/90000\\r\\na=fmtp:124 apt=123\\r\\na=rtpmap:125 ulpfec\\/90000\\r\\na=ssrc-group:FID 1476590739 1377745102\\r\\na=ssrc:1476590739 cname:besqhILPH45QV1YA\\r\\na=ssrc:1476590739 msid:3cab1e6d-a2b2-49e6-accd-50a81e964492 d1a58bf4-31c4-4692-85a0-f08713dd1cd3\\r\\na=ssrc:1377745102 cname:besqhILPH45QV1YA\\r\\na=ssrc:1377745102 msid:3cab1e6d-a2b2-49e6-accd-50a81e964492 d1a58bf4-31c4-4692-85a0-f08713dd1cd3\\r\\n\",\"type\":\"offer\"}}', 1, '2025-11-20 11:06:38'),
(249, 'call_1763636789510_dpzce4d97', 13, 'doctor', '{\"ice_candidate\":{\"candidate\":\"candidate:1585163620 1 udp 2122260223 192.168.137.1 58151 typ host generation 0 ufrag sO1B network-id 1 network-cost 10\",\"sdpMid\":\"1\",\"sdpMLineIndex\":1,\"usernameFragment\":\"sO1B\"}}', 1, '2025-11-20 11:06:38'),
(250, 'call_1763636789510_dpzce4d97', 13, 'doctor', '{\"ice_candidate\":{\"candidate\":\"candidate:2728228629 1 udp 2122194687 172.20.47.16 58150 typ host generation 0 ufrag sO1B network-id 2 network-cost 10\",\"sdpMid\":\"0\",\"sdpMLineIndex\":0,\"usernameFragment\":\"sO1B\"}}', 1, '2025-11-20 11:06:38'),
(251, 'call_1763636789510_dpzce4d97', 13, 'doctor', '{\"ice_candidate\":{\"candidate\":\"candidate:1585163620 1 udp 2122260223 192.168.137.1 58149 typ host generation 0 ufrag sO1B network-id 1 network-cost 10\",\"sdpMid\":\"0\",\"sdpMLineIndex\":0,\"usernameFragment\":\"sO1B\"}}', 1, '2025-11-20 11:06:38'),
(252, 'call_1763636789510_dpzce4d97', 13, 'doctor', '{\"ice_candidate\":{\"candidate\":\"candidate:548687868 1 tcp 1518280447 192.168.137.1 9 typ host tcptype active generation 0 ufrag sO1B network-id 1 network-cost 10\",\"sdpMid\":\"0\",\"sdpMLineIndex\":0,\"usernameFragment\":\"sO1B\"}}', 1, '2025-11-20 11:06:38'),
(253, 'call_1763636789510_dpzce4d97', 13, 'doctor', '{\"ice_candidate\":{\"candidate\":\"candidate:2728228629 1 udp 2122194687 172.20.47.16 58152 typ host generation 0 ufrag sO1B network-id 2 network-cost 10\",\"sdpMid\":\"1\",\"sdpMLineIndex\":1,\"usernameFragment\":\"sO1B\"}}', 1, '2025-11-20 11:06:38'),
(254, 'call_1763636789510_dpzce4d97', 13, 'doctor', '{\"ice_candidate\":{\"candidate\":\"candidate:3696399757 1 tcp 1518214911 172.20.47.16 9 typ host tcptype active generation 0 ufrag sO1B network-id 2 network-cost 10\",\"sdpMid\":\"0\",\"sdpMLineIndex\":0,\"usernameFragment\":\"sO1B\"}}', 1, '2025-11-20 11:06:38'),
(255, 'call_1763636789510_dpzce4d97', 13, 'doctor', '{\"ice_candidate\":{\"candidate\":\"candidate:4046539866 1 udp 1686052607 197.136.58.40 61920 typ srflx raddr 192.168.137.1 rport 58149 generation 0 ufrag sO1B network-id 1 network-cost 10\",\"sdpMid\":\"0\",\"sdpMLineIndex\":0,\"usernameFragment\":\"sO1B\"}}', 1, '2025-11-20 11:06:38'),
(256, 'call_1763636789510_dpzce4d97', 13, 'doctor', '{\"ice_candidate\":{\"candidate\":\"candidate:548687868 1 tcp 1518280447 192.168.137.1 9 typ host tcptype active generation 0 ufrag sO1B network-id 1 network-cost 10\",\"sdpMid\":\"1\",\"sdpMLineIndex\":1,\"usernameFragment\":\"sO1B\"}}', 1, '2025-11-20 11:06:38'),
(257, 'call_1763636789510_dpzce4d97', 13, 'doctor', '{\"ice_candidate\":{\"candidate\":\"candidate:3696399757 1 tcp 1518214911 172.20.47.16 9 typ host tcptype active generation 0 ufrag sO1B network-id 2 network-cost 10\",\"sdpMid\":\"1\",\"sdpMLineIndex\":1,\"usernameFragment\":\"sO1B\"}}', 1, '2025-11-20 11:06:38'),
(258, 'call_1763636789510_dpzce4d97', 13, 'doctor', '{\"ice_candidate\":{\"candidate\":\"candidate:3798402492 1 udp 1685987071 197.136.58.40 58152 typ srflx raddr 172.20.47.16 rport 58152 generation 0 ufrag sO1B network-id 2 network-cost 10\",\"sdpMid\":\"1\",\"sdpMLineIndex\":1,\"usernameFragment\":\"sO1B\"}}', 1, '2025-11-20 11:06:38'),
(259, 'call_1763636789510_dpzce4d97', 13, 'doctor', '{\"ice_candidate\":{\"candidate\":\"candidate:4046539866 1 udp 1686052607 197.136.58.40 61921 typ srflx raddr 192.168.137.1 rport 58151 generation 0 ufrag sO1B network-id 1 network-cost 10\",\"sdpMid\":\"1\",\"sdpMLineIndex\":1,\"usernameFragment\":\"sO1B\"}}', 1, '2025-11-20 11:06:38'),
(260, 'call_1763636789510_dpzce4d97', 13, 'doctor', '{\"ice_candidate\":{\"candidate\":\"candidate:3798402492 1 udp 1685987071 197.136.58.40 58150 typ srflx raddr 172.20.47.16 rport 58150 generation 0 ufrag sO1B network-id 2 network-cost 10\",\"sdpMid\":\"0\",\"sdpMLineIndex\":0,\"usernameFragment\":\"sO1B\"}}', 1, '2025-11-20 11:06:38');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activities`
--
ALTER TABLE `activities`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_activities_user_id` (`user_id`);

--
-- Indexes for table `appointments`
--
ALTER TABLE `appointments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_appointments_user_id` (`user_id`),
  ADD KEY `idx_appointments_doctor_id` (`doctor_id`),
  ADD KEY `idx_appointments_status` (`status`),
  ADD KEY `idx_appointments_schedule` (`appointment_date`,`appointment_time`);

--
-- Indexes for table `assessments`
--
ALTER TABLE `assessments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_assessments_user_id` (`user_id`),
  ADD KEY `idx_assessments_severity` (`severity`);

--
-- Indexes for table `assessment_questions`
--
ALTER TABLE `assessment_questions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `assessment_views`
--
ALTER TABLE `assessment_views`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_view` (`assessment_id`,`doctor_id`),
  ADD KEY `doctor_id` (`doctor_id`);

--
-- Indexes for table `doctors`
--
ALTER TABLE `doctors`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `license_number` (`license_number`);

--
-- Indexes for table `doctor_availability`
--
ALTER TABLE `doctor_availability`
  ADD PRIMARY KEY (`id`),
  ADD KEY `doctor_id` (`doctor_id`);

--
-- Indexes for table `doctor_recommendations`
--
ALTER TABLE `doctor_recommendations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `assessment_id` (`assessment_id`),
  ADD KEY `doctor_id` (`doctor_id`);

--
-- Indexes for table `habits`
--
ALTER TABLE `habits`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_habits_user_id` (`user_id`);

--
-- Indexes for table `habit_completions`
--
ALTER TABLE `habit_completions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `habit_id` (`habit_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `verified_by` (`verified_by`),
  ADD KEY `idx_habit_completions_status` (`verification_status`),
  ADD KEY `idx_habit_completions_date` (`completion_date`);

--
-- Indexes for table `habit_edit_requests`
--
ALTER TABLE `habit_edit_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `habit_id` (`habit_id`),
  ADD KEY `admin_id` (`admin_id`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_user_id` (`user_id`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_messages_sender` (`sender_id`),
  ADD KEY `idx_messages_recipient` (`recipient_id`),
  ADD KEY `idx_messages_conversation` (`sender_id`,`recipient_id`,`created_at`),
  ADD KEY `idx_messages_unread` (`recipient_id`,`is_read`);

--
-- Indexes for table `recommendations`
--
ALTER TABLE `recommendations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `assessment_id` (`assessment_id`);

--
-- Indexes for table `rewards`
--
ALTER TABLE `rewards`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_sessions_user_id` (`user_id`),
  ADD KEY `idx_sessions_expires` (`expires_at`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_users_email` (`email`),
  ADD KEY `idx_users_role` (`role`),
  ADD KEY `idx_reset_token` (`reset_token`);

--
-- Indexes for table `user_doctor_connections`
--
ALTER TABLE `user_doctor_connections`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_connection` (`user_id`,`doctor_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `doctor_id` (`doctor_id`),
  ADD KEY `assessment_id` (`assessment_id`);

--
-- Indexes for table `video_calls`
--
ALTER TABLE `video_calls`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `session_id` (`session_id`),
  ADD KEY `idx_session` (`session_id`),
  ADD KEY `idx_user` (`user_id`),
  ADD KEY `idx_doctor` (`doctor_id`),
  ADD KEY `idx_status` (`status`);

--
-- Indexes for table `video_call_signals`
--
ALTER TABLE `video_call_signals`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sender_id` (`sender_id`),
  ADD KEY `idx_session` (`session_id`),
  ADD KEY `idx_delivered` (`delivered`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activities`
--
ALTER TABLE `activities`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `appointments`
--
ALTER TABLE `appointments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `assessments`
--
ALTER TABLE `assessments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `assessment_questions`
--
ALTER TABLE `assessment_questions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `assessment_views`
--
ALTER TABLE `assessment_views`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT for table `doctor_availability`
--
ALTER TABLE `doctor_availability`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `doctor_recommendations`
--
ALTER TABLE `doctor_recommendations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `habits`
--
ALTER TABLE `habits`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `habit_completions`
--
ALTER TABLE `habit_completions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `habit_edit_requests`
--
ALTER TABLE `habit_edit_requests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT for table `recommendations`
--
ALTER TABLE `recommendations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `rewards`
--
ALTER TABLE `rewards`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `user_doctor_connections`
--
ALTER TABLE `user_doctor_connections`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `video_calls`
--
ALTER TABLE `video_calls`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `video_call_signals`
--
ALTER TABLE `video_call_signals`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=363;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `activities`
--
ALTER TABLE `activities`
  ADD CONSTRAINT `activities_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `appointments`
--
ALTER TABLE `appointments`
  ADD CONSTRAINT `appointments_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `appointments_ibfk_2` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `assessments`
--
ALTER TABLE `assessments`
  ADD CONSTRAINT `assessments_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `assessment_views`
--
ALTER TABLE `assessment_views`
  ADD CONSTRAINT `assessment_views_ibfk_1` FOREIGN KEY (`assessment_id`) REFERENCES `assessments` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `assessment_views_ibfk_2` FOREIGN KEY (`doctor_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `doctors`
--
ALTER TABLE `doctors`
  ADD CONSTRAINT `doctors_ibfk_1` FOREIGN KEY (`id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `doctor_availability`
--
ALTER TABLE `doctor_availability`
  ADD CONSTRAINT `doctor_availability_ibfk_1` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `doctor_recommendations`
--
ALTER TABLE `doctor_recommendations`
  ADD CONSTRAINT `doctor_recommendations_ibfk_1` FOREIGN KEY (`assessment_id`) REFERENCES `assessments` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `doctor_recommendations_ibfk_2` FOREIGN KEY (`doctor_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `habits`
--
ALTER TABLE `habits`
  ADD CONSTRAINT `habits_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `habit_completions`
--
ALTER TABLE `habit_completions`
  ADD CONSTRAINT `habit_completions_ibfk_1` FOREIGN KEY (`habit_id`) REFERENCES `habits` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `habit_completions_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `habit_completions_ibfk_3` FOREIGN KEY (`verified_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `habit_edit_requests`
--
ALTER TABLE `habit_edit_requests`
  ADD CONSTRAINT `habit_edit_requests_ibfk_1` FOREIGN KEY (`habit_id`) REFERENCES `habits` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `habit_edit_requests_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `habit_edit_requests_ibfk_3` FOREIGN KEY (`admin_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `messages`
--
ALTER TABLE `messages`
  ADD CONSTRAINT `messages_ibfk_1` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `messages_ibfk_2` FOREIGN KEY (`recipient_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `recommendations`
--
ALTER TABLE `recommendations`
  ADD CONSTRAINT `recommendations_ibfk_1` FOREIGN KEY (`assessment_id`) REFERENCES `assessments` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `rewards`
--
ALTER TABLE `rewards`
  ADD CONSTRAINT `rewards_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `sessions`
--
ALTER TABLE `sessions`
  ADD CONSTRAINT `sessions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_doctor_connections`
--
ALTER TABLE `user_doctor_connections`
  ADD CONSTRAINT `user_doctor_connections_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_doctor_connections_ibfk_2` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_doctor_connections_ibfk_3` FOREIGN KEY (`assessment_id`) REFERENCES `assessments` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `video_calls`
--
ALTER TABLE `video_calls`
  ADD CONSTRAINT `video_calls_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `video_calls_ibfk_2` FOREIGN KEY (`doctor_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `video_call_signals`
--
ALTER TABLE `video_call_signals`
  ADD CONSTRAINT `video_call_signals_ibfk_1` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
