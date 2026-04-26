-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: localhost
-- Thời gian đã tạo: Th1 01, 2026 lúc 04:33 PM
-- Phiên bản máy phục vụ: 10.4.28-MariaDB
-- Phiên bản PHP: 8.0.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `wisequiz`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `app_user`
--

CREATE TABLE `app_user` (
  `id` bigint(20) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `firstname` varchar(255) DEFAULT NULL,
  `lastname` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `username` varchar(255) DEFAULT NULL,
  `image` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `app_user`
--

INSERT INTO `app_user` (`id`, `email`, `firstname`, `lastname`, `password`, `username`, `image`) VALUES
(5, 'VIP@gmail.com', 'Admin', 'VIP', '$2a$10$5NWwN1L4t1coIsVGrklQJuruUYEBN2.hzfkQon5wjmHdlJ4dJTi1a', 'admin', '/images/dog.jpg'),
(7, 'tihamgai@gmail.com', 'user1', 'huytran', '$2a$10$DQbAt9ddjBiievWK.Or1FunypUn3YyYQ88BLT4DuKTBloTLP6SKEm', 'user1', '/avatars/bc8ae372-e98f-4ba1-9159-617d12955318.jpeg'),
(555, 'test@gmail.com', 'ti', 'tran', '$2a$10$lKJcc7hzGuTJSF4/.5Cbuup/d5UhlTEFxtPtyod1SD6SeRIGnnbsi', 'user2', NULL),
(592, '123@gmail.com', 'hy', '1', '$2a$10$z/o.SMTecJ2amt3U2eYOZOrrPQJXsLpb85ajRFokA2GJeo0Ze2HzS', 'tihamgai2', NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `app_user_roles`
--

CREATE TABLE `app_user_roles` (
  `app_user_id` bigint(20) NOT NULL,
  `roles_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `app_user_roles`
--

INSERT INTO `app_user_roles` (`app_user_id`, `roles_id`) VALUES
(5, 2),
(5, 1),
(7, 1),
(555, 1),
(592, 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `flashcards`
--

CREATE TABLE `flashcards` (
  `id` bigint(20) NOT NULL,
  `study_set_id` bigint(20) NOT NULL,
  `term` text NOT NULL,
  `definition` text NOT NULL,
  `position` int(11) DEFAULT 0,
  `is_starred` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `image_url` varchar(500) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `flashcards`
--

INSERT INTO `flashcards` (`id`, `study_set_id`, `term`, `definition`, `position`, `is_starred`, `created_at`, `image_url`, `updated_at`) VALUES
(23, 7, 'React', 'A JavaScript library for building user interfaces', 0, 0, '2025-10-28 06:41:06', NULL, NULL),
(24, 7, 'JSX', 'JavaScript XML - allows writing HTML in JavaScript', 0, 0, '2025-10-28 06:41:06', NULL, NULL),
(25, 7, 'useState', 'React Hook for managing component state', 0, 0, '2025-10-28 06:41:06', NULL, NULL),
(26, 7, 'useEffect', 'React Hook for handling side effects', 0, 0, '2025-10-28 06:41:06', NULL, NULL),
(27, 7, 'Props', 'Short for properties - data passed to components', 0, 0, '2025-10-28 06:41:06', NULL, NULL),
(28, 7, 'Component', 'Reusable, independent piece of UI', 0, 0, '2025-10-28 06:41:06', NULL, NULL),
(29, 7, 'Virtual DOM', 'Lightweight copy of actual DOM', 0, 0, '2025-10-28 06:41:06', NULL, NULL),
(30, 7, 'State', 'Data that changes over time in a component', 0, 0, '2025-10-28 06:41:06', NULL, NULL),
(31, 7, 'Hooks', 'Functions that let you use React features', 0, 0, '2025-10-28 06:41:06', NULL, NULL),
(32, 7, 'Redux', 'State management library for React', 0, 0, '2025-10-28 06:41:06', NULL, NULL),
(43, 9, 'React', 'A JavaScript library for building user interfaces', 0, 0, '2025-11-08 16:42:56', NULL, '2025-11-08 16:42:56'),
(44, 9, 'JSX', 'JavaScript XML - allows writing HTML in JavaScript', 0, 0, '2025-11-08 16:42:56', NULL, '2025-11-08 16:42:56'),
(45, 9, 'useState', 'React Hook for managing component state', 0, 0, '2025-11-08 16:42:56', NULL, '2025-11-08 16:42:56'),
(46, 9, 'useEffect', 'React Hook for handling side effects', 0, 0, '2025-11-08 16:42:56', NULL, '2025-11-08 16:42:56'),
(47, 9, 'Props', 'Short for properties - data passed to components', 0, 0, '2025-11-08 16:42:56', NULL, '2025-11-08 16:42:56'),
(48, 9, 'Component', 'Reusable, independent piece of UI', 0, 0, '2025-11-08 16:42:56', NULL, '2025-11-08 16:42:56'),
(49, 9, 'Virtual DOM', 'Lightweight copy of actual DOM', 0, 0, '2025-11-08 16:42:56', NULL, '2025-11-08 16:42:56'),
(50, 9, 'State', 'Data that changes over time in a component', 0, 0, '2025-11-08 16:42:56', NULL, '2025-11-08 16:42:56'),
(51, 9, 'Hooks', 'Functions that let you use React features', 0, 0, '2025-11-08 16:42:56', NULL, '2025-11-08 16:42:56'),
(52, 9, 'Redux', 'State management library for React', 0, 0, '2025-11-08 16:42:56', NULL, '2025-11-08 16:42:56'),
(53, 8, 'React', 'A JavaScript library for building user interfaces', 0, 0, '2025-11-23 13:32:32', NULL, '2025-11-23 13:32:32'),
(54, 8, 'JSX', 'JavaScript XML - allows writing HTML in JavaScript', 1, 0, '2025-11-23 13:32:32', NULL, '2025-11-23 13:32:32'),
(55, 8, 'useState', 'React Hook for managing component state', 2, 0, '2025-11-23 13:32:32', NULL, '2025-11-23 13:32:32'),
(56, 8, 'useEffect', 'React Hook for handling side effects', 3, 0, '2025-11-23 13:32:32', NULL, '2025-11-23 13:32:32'),
(57, 8, 'Props', 'Short for properties - data passed to components', 4, 0, '2025-11-23 13:32:32', NULL, '2025-11-23 13:32:32'),
(58, 8, 'Component', 'Reusable, independent piece of UI', 5, 0, '2025-11-23 13:32:32', NULL, '2025-11-23 13:32:32'),
(59, 8, 'Virtual DOM', 'Lightweight copy of actual DOM', 6, 0, '2025-11-23 13:32:32', NULL, '2025-11-23 13:32:32'),
(60, 8, 'State', 'Data that changes over time in a component', 7, 0, '2025-11-23 13:32:32', NULL, '2025-11-23 13:32:32'),
(61, 8, 'Hooks', 'Functions that let you use React features', 8, 0, '2025-11-23 13:32:32', NULL, '2025-11-23 13:32:32'),
(62, 8, 'Redux', 'State management library for React', 9, 0, '2025-11-23 13:32:32', NULL, '2025-11-23 13:32:32'),
(73, 6, 'React', 'A JavaScript library for building user interfaces', 0, 0, '2025-11-28 18:06:48', NULL, '2025-11-28 18:06:48'),
(74, 6, 'JSX', 'JavaScript XML - allows writing HTML in JavaScript', 1, 0, '2025-11-28 18:06:48', NULL, '2025-11-28 18:06:48'),
(75, 6, 'useState', 'React Hook for managing component state', 2, 0, '2025-11-28 18:06:48', NULL, '2025-11-28 18:06:48'),
(76, 6, 'useEffect', 'React Hook for handling side effects', 3, 0, '2025-11-28 18:06:48', NULL, '2025-11-28 18:06:48'),
(77, 6, 'Props', 'Short for properties - data passed to components', 4, 0, '2025-11-28 18:06:48', NULL, '2025-11-28 18:06:48'),
(78, 6, 'Component', 'Reusable, independent piece of UI', 5, 0, '2025-11-28 18:06:48', NULL, '2025-11-28 18:06:48'),
(79, 6, 'Virtual DOM', 'Lightweight copy of actual DOM', 6, 0, '2025-11-28 18:06:48', NULL, '2025-11-28 18:06:48'),
(80, 6, 'State', 'Data that changes over time in a component', 7, 0, '2025-11-28 18:06:48', NULL, '2025-11-28 18:06:48'),
(81, 6, 'Hooks', 'Functions that let you use React features', 8, 0, '2025-11-28 18:06:48', NULL, '2025-11-28 18:06:48'),
(82, 6, 'Redux', 'State management library for React', 9, 0, '2025-11-28 18:06:48', NULL, '2025-11-28 18:06:48'),
(83, 10, 'React', 'A JavaScript library for building user interfaces', 0, 0, '2025-11-29 04:05:47', NULL, '2025-11-29 04:05:47'),
(84, 10, 'JSX', 'JavaScript XML - allows writing HTML in JavaScript', 0, 0, '2025-11-29 04:05:47', NULL, '2025-11-29 04:05:47'),
(85, 10, 'useState', 'React Hook for managing component state', 0, 0, '2025-11-29 04:05:47', NULL, '2025-11-29 04:05:47'),
(86, 10, 'useEffect', 'React Hook for handling side effects', 0, 0, '2025-11-29 04:05:47', NULL, '2025-11-29 04:05:47'),
(87, 10, 'Props', 'Short for properties - data passed to components', 0, 0, '2025-11-29 04:05:47', NULL, '2025-11-29 04:05:47'),
(88, 10, 'Component', 'Reusable, independent piece of UI', 0, 0, '2025-11-29 04:05:47', NULL, '2025-11-29 04:05:47'),
(89, 10, 'Virtual DOM', 'Lightweight copy of actual DOM', 0, 0, '2025-11-29 04:05:47', NULL, '2025-11-29 04:05:47'),
(90, 10, 'State', 'Data that changes over time in a component', 0, 0, '2025-11-29 04:05:47', NULL, '2025-11-29 04:05:47'),
(91, 10, 'Hooks', 'Functions that let you use React features', 0, 0, '2025-11-29 04:05:47', NULL, '2025-11-29 04:05:47'),
(92, 10, 'Redux', 'State management library for React', 0, 0, '2025-11-29 04:05:47', NULL, '2025-11-29 04:05:47');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `folder`
--

CREATE TABLE `folder` (
  `id` bigint(20) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `description` varchar(500) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `username` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `hibernate_sequence`
--

CREATE TABLE `hibernate_sequence` (
  `next_val` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `hibernate_sequence`
--

INSERT INTO `hibernate_sequence` (`next_val`) VALUES
(609);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `question`
--

CREATE TABLE `question` (
  `id` bigint(20) NOT NULL,
  `answer` varchar(255) DEFAULT NULL,
  `option1` varchar(255) DEFAULT NULL,
  `option2` varchar(255) DEFAULT NULL,
  `option3` varchar(255) DEFAULT NULL,
  `option4` varchar(255) DEFAULT NULL,
  `question` varchar(255) DEFAULT NULL,
  `image_url` varchar(500) DEFAULT NULL,
  `quiz_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `question`
--

INSERT INTO `question` (`id`, `answer`, `option1`, `option2`, `option3`, `option4`, `question`, `image_url`, `quiz_id`) VALUES
(5, '@RestController', '@Controller', '@RestController', '@Component', '@Service', 'What annotation is used for REST controller?', NULL, 0),
(6, '8080', '8080', '8000', '3000', '9090', 'Default port of Spring Boot?', NULL, 0),
(7, 'Structured Query Language', 'Structured Query Language', 'Simple Query Language', 'Standard Query Language', 'None', 'What does SQL stand for?', NULL, 0),
(8, 'MongoDB', 'MySQL', 'PostgreSQL', 'MongoDB', 'Oracle', 'Which is a NoSQL database?', NULL, 0),
(9, 'Unique identifier', 'Unique identifier', 'Foreign key', 'Index', 'Constraint', 'What is PRIMARY KEY?', NULL, 0),
(13, 'Hanoi', 'Hanoi', 'Ho Chi Minh City', 'Da Nang', 'Hue', 'What is the capital of Vietnam?', NULL, 12),
(14, '2', '2', '4', '5', '6', 'What is 2 + 2?', NULL, 12),
(15, 'Java', 'Python', 'Java', 'JavaScript', 'C++', 'Which language is Spring Boot?', NULL, 12),
(429, '2', '3', '4', '5', '6', 'What is 2 + 2?', NULL, 428),
(430, '2', 'Venus', 'Mars', 'Jupiter', 'Saturn', 'Which planet is known as the Red Planet?', NULL, 428),
(431, '1', 'Tokyo', 'Kyoto', 'Osaka', 'Nagoya', 'What is the capital of Japan?', NULL, 428),
(432, '3', 'Oxygen', 'Nitrogen', 'Carbon dioxide', 'Helium', 'Which gas do plants absorb during photosynthesis?', NULL, 428),
(433, '2', 'Charles Dickens', 'William Shakespeare', 'Mark Twain', 'Jane Austen', 'Who wrote \"Romeo and Juliet\"?', NULL, 428),
(434, '2', 'African Elephant', 'Blue Whale', 'Giraffe', 'Hippopotamus', 'What is the largest mammal?', NULL, 428),
(435, '2', 'Hydrogen Peroxide', 'Water', 'Oxygen', 'Salt', 'What is H2O commonly known as?', NULL, 428),
(436, '2', 'Python', 'Java', 'JavaScript', 'C++', 'Which language is primarily used with Spring Boot?', NULL, 428),
(437, '3', 'Berlin', 'Madrid', 'Paris', 'Rome', 'What is the capital of France?', NULL, 428),
(438, '3', 'Five', 'Six', 'Seven', 'Eight', 'How many continents are there on Earth?', NULL, 428),
(439, '3', '50°C', '75°C', '100°C', '120°C', 'What is the boiling point of water at sea level?', NULL, 428),
(440, '2', 'Iron', 'Mercury', 'Aluminum', 'Copper', 'Which metal is liquid at room temperature?', NULL, 428),
(441, '3', '7', '8', '9', '10', 'What is the square root of 81?', NULL, 428),
(442, '3', 'Vincent van Gogh', 'Pablo Picasso', 'Leonardo da Vinci', 'Claude Monet', 'Who painted the Mona Lisa?', NULL, 428),
(443, '4', 'Atlantic Ocean', 'Indian Ocean', 'Arctic Ocean', 'Pacific Ocean', 'Which ocean is the largest?', NULL, 428),
(444, '2', 'China', 'Brazil', 'United Kingdom', 'Russia', 'Which country hosted the 2016 Summer Olympics?', NULL, 428),
(445, '1', 'Central Processing Unit', 'Computer Power Unit', 'Central Power Utility', 'Core Processing Utility', 'What does CPU stand for?', NULL, 428),
(446, '3', 'Violin', 'Flute', 'Piano', 'Drum', 'Which instrument has keys, pedals, and strings?', NULL, 428),
(447, '1', 'Au', 'Ag', 'Fe', 'Pb', 'What is the chemical symbol for gold?', NULL, 428),
(448, '3', '15', '21', '29', '33', 'Which number is a prime?', NULL, 428),
(449, '3', 'AB+', 'O+', 'O-', 'A-', 'Which blood type is known as the universal donor?', NULL, 428),
(450, '2', 'Lungs', 'Heart', 'Liver', 'Kidney', 'Which organ pumps blood through the body?', NULL, 428),
(451, '3', 'Asia', 'Europe', 'Africa', 'South America', 'Which continent is Egypt part of?', NULL, 428),
(452, '2', '56', '63', '72', '81', 'What is 9 × 7?', NULL, 428),
(453, '2', 'Oxygen', 'Nitrogen', 'Carbon Dioxide', 'Argon', 'Which gas makes up most of the Earth\'s atmosphere?', NULL, 428),
(454, '2', 'Amazon River', 'Nile River', 'Yangtze River', 'Mississippi River', 'What is the longest river in the world (by length)?', NULL, 428),
(455, '2', 'Kotlin', 'Swift', 'C#', 'Ruby', 'Which language is primarily used for modern iOS development?', NULL, 428),
(456, '3', 'Toronto', 'Vancouver', 'Ottawa', 'Montreal', 'What is the capital of Canada?', NULL, 428),
(457, '3', '0', '1', '2', '3', 'Which is the smallest prime number?', NULL, 428),
(458, '1', 'Random Access Memory', 'Readily Available Memory', 'Rapid Active Memory', 'Random Active Module', 'What does RAM stand for?', NULL, 428),
(459, '2', 'Helium', 'Hydrogen', 'Lithium', 'Oxygen', 'Which element has atomic number 1?', NULL, 428),
(460, '2', 'Isaac Newton', 'Albert Einstein', 'Galileo Galilei', 'Niels Bohr', 'Who developed the theory of relativity?', NULL, 428),
(461, '2', 'China', 'Japan', 'South Korea', 'Thailand', 'Which country is known as the Land of the Rising Sun?', NULL, 428),
(462, '4', 'Sahara', 'Arabian', 'Gobi', 'Antarctic Desert', 'Which is the largest desert in the world?', NULL, 428),
(463, '3', 'Sydney', 'Melbourne', 'Canberra', 'Perth', 'What is the capital of Australia?', NULL, 428),
(464, '2', 'Stack', 'Queue', 'Tree', 'Graph', 'Which data structure uses FIFO?', NULL, 428),
(465, '3', 'POST', 'PUT', 'GET', 'PATCH', 'Which HTTP method is idempotent and used to retrieve data?', NULL, 428),
(466, '1', 'DROP TABLE', 'DELETE TABLE', 'REMOVE TABLE', 'ERASE TABLE', 'Which SQL command is used to remove a table?', NULL, 428),
(467, '3', '20', '25', '30', '35', 'What is 15% of 200?', NULL, 428),
(468, '2', 'Greece', 'Turkey', 'Italy', 'Spain', 'Which country has the city of Istanbul?', NULL, 428),
(469, '1', 'Cascading Style Sheets', 'Computer Style System', 'Creative Style Sheets', 'Cascaded Simple Styles', 'What does CSS stand for?', NULL, 428),
(470, '3', 'Volt', 'Ohm', 'Ampere', 'Watt', 'Which unit is used to measure electric current?', NULL, 428),
(471, '2', 'Tiger', 'Lion', 'Leopard', 'Cheetah', 'Which animal is known as the King of the Jungle?', NULL, 428),
(472, '4', '30', '45', '60', '90', 'How many degrees are in a right angle?', NULL, 428),
(473, '2', 'Venus', 'Mercury', 'Earth', 'Mars', 'Which planet is closest to the Sun?', NULL, 428),
(474, '2', 'K2', 'Mount Everest', 'Kangchenjunga', 'Lhotse', 'What is the tallest mountain above sea level?', NULL, 428),
(475, '3', 'Java', 'C++', 'JavaScript', 'Go', 'Which language runs in a browser?', NULL, 428),
(476, '1', '0', '-10', '10', '-5', 'What is the freezing point of water (°C)?', NULL, 428),
(477, '3', 'South America', 'Europe', 'Africa', 'Asia', 'Which continent has the most countries?', NULL, 428),
(478, '3', 'Hyperlinks and Text Markup Language', 'Hyper Tool Multi Language', 'HyperText Markup Language', 'Hyper Transfer Markup Language', 'HTML stands for?', NULL, 428),
(479, '2', 'Heart', 'Liver', 'Kidney', 'Spleen', 'Which organ is primarily responsible for detoxification?', NULL, 428),
(480, '3', '100', '110', '121', '144', 'What is 11 squared?', NULL, 428),
(481, '3', 'HTTP', 'FTP', 'HTTPS', 'SMTP', 'Which protocol is used for secure web browsing?', NULL, 428),
(482, '2', 'Switch', 'Router', 'Hub', 'Repeater', 'Which device routes traffic between networks?', NULL, 428),
(483, '2', 'git init', 'git branch <name>', 'git clone', 'git merge', 'In Git, which command creates a new branch?', NULL, 428),
(484, '2', 'Vuex', 'Redux', 'Laravel', 'Flask', 'Which state manager is common with React?', NULL, 428),
(485, '3', 'var', 'let', 'const', 'static', 'Which keyword defines a constant in JavaScript?', NULL, 428),
(486, '2', 'Mars', 'Saturn', 'Neptune', 'Uranus', 'Which planet has rings most prominently visible?', NULL, 428),
(487, '2', 'Indonesia', 'Australia', 'Philippines', 'New Zealand', 'Which country has the Great Barrier Reef?', NULL, 428),
(488, '2', '.html', '.css', '.js', '.json', 'Which file format is used for cascading styles?', NULL, 428),
(489, '2', '3', '6', '9', '12', 'What is 3! (factorial)?', NULL, 428),
(490, '3', 'MySQL', 'PostgreSQL', 'MongoDB', 'SQLite', 'Which database is document-oriented?', NULL, 428),
(491, '1', 'Rome', 'Milan', 'Naples', 'Turin', 'What is the capital of Italy?', NULL, 428),
(492, '3', 'Steve Jobs', 'Bill Gates', 'Charles Babbage', 'Alan Turing', 'Who is known as the Father of Computers?', NULL, 428),
(493, '3', '200', '301', '404', '500', 'Which HTTP status means \"Not Found\"?', NULL, 428),
(494, '3', 'Bubble sort', 'Insertion sort', 'Merge sort', 'Selection sort', 'Which sorting algorithm has average O(n log n) complexity?', NULL, 428),
(495, '3', 'XML', 'CSV', 'JSON', 'TXT', 'Which data format is commonly used for APIs?', NULL, 428),
(496, '2', 'IP to MAC', 'Domain to IP', 'Port to Service', 'Path to File', 'What does DNS resolve?', NULL, 428),
(497, '2', 'North America', 'South America', 'Europe', 'Africa', 'Which continent is Brazil in?', NULL, 428),
(498, '3', 'China', 'South Korea', 'Japan', 'Vietnam', 'Which country uses the yen?', NULL, 428),
(499, '1', '0', '1', 'Undefined', '5', 'What is 0 divided by 5?', NULL, 428),
(500, '2', 'Python', 'HTML', 'Java', 'Ruby', 'Which is not a programming language?', NULL, 428),
(501, '3', 'Google Cloud', 'Microsoft Azure', 'Amazon Web Services', 'IBM Cloud', 'Which cloud provider offers S3?', NULL, 428),
(502, '3', 'RSA', 'ECC', 'AES', 'DSA', 'Which cipher is symmetric?', NULL, 428),
(503, '3', 'POP3', 'IMAP', 'SMTP', 'SNMP', 'Which protocol sends emails?', NULL, 428),
(504, '3', 'Pakistan', 'Bangladesh', 'India', 'Sri Lanka', 'Which country has the city of Mumbai?', NULL, 428),
(505, '2', '1000', '1024', '512', '2048', '1 kilobyte (binary) equals how many bytes?', NULL, 428),
(506, '2', '<div>', '<a>', '<p>', '<span>', 'Which tag defines a link in HTML?', NULL, 428),
(507, '1', 'final', 'static', 'abstract', 'private', 'Which Java keyword prevents inheritance?', NULL, 428),
(508, '2', 'Queue', 'Stack', 'Heap', 'Hash Table', 'Which structure is LIFO?', NULL, 428),
(509, '2', 'font-size', 'color', 'text-style', 'background', 'Which CSS property changes text color?', NULL, 428),
(510, '2', 'Ho Chi Minh City', 'Hanoi', 'Da Nang', 'Hue', 'Which city is the capital of Vietnam?', NULL, 428),
(511, '3', 'Oracle', 'SQL Server', 'Cassandra', 'MariaDB', 'Which of these is a NoSQL database?', NULL, 428),
(512, '4', 'Apple', 'Mozilla', 'Microsoft', 'Google', 'Which company develops the Chromium project?', NULL, 428),
(513, '2', 'Data Link', 'Network', 'Transport', 'Session', 'Which layer of the OSI model handles routing?', NULL, 428),
(514, '3', '124', '132', '144', '156', 'What is 12 × 12?', NULL, 428),
(515, '4', 'Python', 'JavaScript', 'TypeScript', 'Java', 'Which is a statically typed language?', NULL, 428),
(516, '4', 'PATCH', 'GET', 'DELETE', 'PUT', 'Which HTTP method updates a resource entirely?', NULL, 428),
(517, '3', '==', '!=', '===', '<=', 'Which operator checks strict equality in JavaScript?', NULL, 428),
(518, '4', 'Earth', 'Mars', 'Saturn', 'Jupiter', 'Which planet is known for its Great Red Spot?', NULL, 428),
(519, '2', 'USA', 'Canada', 'UK', 'Australia', 'Which country’s flag has a maple leaf?', NULL, 428),
(520, '3', 'ORDER BY', 'GROUP BY', 'WHERE', 'HAVING', 'In SQL, which clause filters rows?', NULL, 428),
(521, '3', 'Django', 'Laravel', 'Angular', 'Spring', 'Which is a frontend framework?', NULL, 428),
(522, '2', 'Volumes', 'Images', 'Networks', 'Contexts', 'Docker containers are built from what?', NULL, 428),
(523, '3', 'Deployment', 'Pod', 'Service (LoadBalancer)', 'ConfigMap', 'Which Kubernetes object exposes services externally?', NULL, 428),
(524, '2', 'Newton', 'Hertz', 'Pascal', 'Joule', 'Which unit measures frequency?', NULL, 428),
(525, '3', 'So', 'Sd', 'Na', 'Sn', 'What is the chemical symbol for Sodium?', NULL, 428),
(526, '1', 'package.json', 'package.lock', 'node.json', 'deps.json', 'Which file contains Node.js dependencies?', NULL, 428),
(527, '2', 'git fetch', 'git push', 'git status', 'git reset', 'Which Git command uploads local commits?', NULL, 428),
(528, '1', 'JUnit', 'Mocha', 'RSpec', 'Jest', 'Which of these is a Java test framework?', NULL, 428),
(573, '2', 'implements', 'extends', 'inherits', 'super', 'Which keyword is used to inherit a class in Java?', NULL, 562),
(574, '2', 'true', 'false', '0', 'null', 'What is the default value of a boolean variable in Java?', NULL, 562),
(575, '3', 'int', 'float', 'String', 'boolean', 'Which of the following is NOT a primitive data type in Java?', NULL, 562),
(576, '2', 'The method cannot be called', 'The method cannot be overridden', 'The method must be static', 'The method cannot have parameters', 'What is the purpose of the final keyword when applied to a method?', NULL, 562),
(577, '3', 'HashSet', 'TreeSet', 'ArrayList', 'HashMap', 'Which collection class allows duplicate elements and maintains insertion order?', NULL, 562),
(578, '3', '3.33', '3.0', '3', 'Compilation error', 'What is the output of: System.out.println(10 / 3);', NULL, 562),
(579, '2', 'Thread', 'Runnable', 'Executor', 'Callable', 'Which interface must be implemented to create a thread in Java?', NULL, 562),
(580, '3', 'Person p = Person();', 'Person p = new Person[];', 'Person p = new Person();', 'Person p = Person.new();', 'What is the correct way to create an object of class Person?', NULL, 562),
(581, '2', 'NullPointerException', 'ArithmeticException', 'ArrayIndexOutOfBoundsException', 'NumberFormatException', 'Which exception is thrown when dividing by zero in Java?', NULL, 562),
(582, '2', '16 bits', '32 bits', '64 bits', '8 bits', 'What is the size of int data type in Java?', NULL, 562),
(583, '4', 'private', 'public', 'protected', 'default (no modifier)', 'Which access modifier makes a member accessible only within the same package?', NULL, 562),
(584, '3', '0', 'null', 'NullPointerException', 'Compilation error', 'What is the output of: String s = null; System.out.println(s.length());', NULL, 562),
(585, '2', 'run()', 'start()', 'begin()', 'execute()', 'Which method is used to start a thread in Java?', NULL, 562),
(586, '3', 'System', 'Main', 'Object', 'Class', 'What is the parent class of all classes in Java?', NULL, 562),
(587, '2', 'static', 'final', 'private', 'sealed', 'Which keyword is used to prevent a class from being inherited?', NULL, 562),
(588, '1', 'int[] arr = new int;', 'int arr[] = int;', 'array int arr = new;', 'int arr = new int[];', 'What is the correct syntax to declare an array in Java?', NULL, 562),
(589, '3', 'if-else', 'switch-case', 'try-catch', 'for-loop', 'Which of the following is used to handle exceptions in Java?', NULL, 562),
(590, '1', 'true', 'false', 'Compilation error', 'NullPointerException', 'What is the result of: \"Java\" == \"Java\"', NULL, 562),
(591, '2', 'super()', 'this()', 'new()', 'constructor()', 'Which keyword is used to call a constructor from another constructor in the same class?', NULL, 562),
(593, '1', '68', '72', '65', '70', '45 + 23 = ?', NULL, 563),
(594, '2', '45', '47', '50', '43', '84 - 37 = ?', NULL, 563),
(595, '1', '96', '102', '88', '94', '12 x 8 = ?', NULL, 563),
(596, '2', 'Structured Question List', 'Structured Query Language', 'Simple Query Logic', 'Standard Query List', 'SQL là viết tắt của thuật ngữ nào?', NULL, 564),
(597, '3', 'Có thể chứa giá trị NULL', 'Cho phép các giá trị trùng lặp', 'Phải là duy nhất (unique) và không được chứa giá trị NULL', 'Chỉ được chứa dữ liệu số', 'Khóa chính (Primary Key) trong một bảng dữ liệu có đặc điểm gì?', NULL, 564),
(598, '3', 'CREATE TABLE', 'ALTER TABLE', 'INSERT INTO', 'DROP DATABASE', 'Câu lệnh nào sau đây thuộc nhóm DML (Data Manipulation Language)?', NULL, 564),
(599, '2', 'Tăng tối đa tốc độ đọc dữ liệu', 'Giảm thiểu sự dư thừa dữ liệu và tránh các dị thường khi cập nhật', 'Mã hóa dữ liệu để tăng tính bảo mật', 'Gom tất cả dữ liệu vào một bảng duy nhất', 'Mục đích chính của quá trình chuẩn hóa (Normalization) dữ liệu là gì?', NULL, 564),
(600, '4', 'MySQL', 'PostgreSQL', 'Microsoft SQL Server', 'MongoDB', 'Hệ quản trị cơ sở dữ liệu nào dưới đây được phân loại là NoSQL?', NULL, 564),
(601, '1', '@Controller và @Service', '@Controller và @ResponseBody', '@Component và @ResponseBody', '@Service và @Repository', 'Annotation @RestController trong Spring Boot là sự kết hợp của hai annotation nào?', NULL, 565),
(602, '1', 'Jetty', 'Undertow', 'Tomcat', 'Netty', 'Khi sử dụng spring-boot-starter-web, server nhúng (embedded server) mặc định nào được sử dụng?', NULL, 565),
(603, '1', 'config.xml', 'web.xml', 'settings.json', 'application.properties', 'File nào sau đây là file cấu hình mặc định mà Spring Boot tự động tải khi khởi động?', NULL, 565),
(604, '1', 'spring-boot-starter-security', 'spring-boot-starter-actuator', 'spring-boot-starter-test', 'spring-boot-starter-web', 'Dependency nào cung cấp các endpoint (như /actuator/health, /actuator/info) để giám sát và quản lý ứng dụng?', NULL, 565),
(605, '1', '@SpringBootConfiguration', '@EnableAutoConfiguration', '@SpringBootApplication', '@ComponentScan', 'Annotation nào thường được đặt ở class chính (main class) để kích hoạt tính năng tự động cấu hình (auto-configuration) và quét component?', NULL, 565),
(606, '1', 'Hanoi', 'Ho Chi Minh City', 'Da Nang', 'Hue', 'What is the capital of Vietnam?', NULL, 566),
(607, '2', '3', '4', '5', '6', 'What is 2 + 2?', NULL, 566),
(608, '2', 'Python', 'Java', 'JavaScript', 'C++', 'Which language is Spring Boot?', NULL, 566);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `questions_backup`
--

CREATE TABLE `questions_backup` (
  `id` bigint(20) NOT NULL,
  `answer` varchar(255) DEFAULT NULL,
  `option1` varchar(255) DEFAULT NULL,
  `option2` varchar(255) DEFAULT NULL,
  `option3` varchar(255) DEFAULT NULL,
  `option4` varchar(255) DEFAULT NULL,
  `question` varchar(255) DEFAULT NULL,
  `image_url` varchar(500) DEFAULT NULL,
  `quiz_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `questions_backup`
--

INSERT INTO `questions_backup` (`id`, `answer`, `option1`, `option2`, `option3`, `option4`, `question`, `image_url`, `quiz_id`) VALUES
(1, '32 bit', '16 bit', '32 bit', '64 bit', '8 bit', 'What is the size of int in Java?', NULL, 0),
(2, 'extends', 'extends', 'implements', 'inherits', 'super', 'Which keyword is used for inheritance?', NULL, 0),
(3, 'Java Virtual Machine', 'Java Virtual Machine', 'Java Variable Method', 'Java Version Manager', 'None', 'What is JVM?', NULL, 0),
(4, 'A framework', 'A framework', 'A library', 'A programming language', 'An IDE', 'What is Spring Boot?', NULL, 0),
(5, '@RestController', '@Controller', '@RestController', '@Component', '@Service', 'What annotation is used for REST controller?', NULL, 0),
(6, '8080', '8080', '8000', '3000', '9090', 'Default port of Spring Boot?', NULL, 0),
(7, 'Structured Query Language', 'Structured Query Language', 'Simple Query Language', 'Standard Query Language', 'None', 'What does SQL stand for?', NULL, 0),
(8, 'MongoDB', 'MySQL', 'PostgreSQL', 'MongoDB', 'Oracle', 'Which is a NoSQL database?', NULL, 0),
(9, 'Unique identifier', 'Unique identifier', 'Foreign key', 'Index', 'Constraint', 'What is PRIMARY KEY?', NULL, 0),
(13, 'Hanoi', 'Hanoi', 'Ho Chi Minh City', 'Da Nang', 'Hue', 'What is the capital of Vietnam?', NULL, 12),
(14, '2', '2', '4', '5', '6', 'What is 2 + 2?', NULL, 12),
(15, 'Java', 'Python', 'Java', 'JavaScript', 'C++', 'Which language is Spring Boot?', NULL, 12),
(118, '3', '3', '4', '5', '6', 'What is 2 + 2?', NULL, 117),
(119, 'Venus', 'Venus', 'Mars', 'Jupiter', 'Saturn', 'Which planet is known as the Red Planet?', NULL, 117),
(120, 'Tokyo', 'Tokyo', 'Kyoto', 'Osaka', 'Nagoya', 'What is the capital of Japan?', NULL, 117),
(121, 'Oxygen', 'Oxygen', 'Nitrogen', 'Carbon dioxide', 'Helium', 'Which gas do plants absorb during photosynthesis?', NULL, 117),
(122, 'Charles Dickens', 'Charles Dickens', 'William Shakespeare', 'Mark Twain', 'Jane Austen', 'Who wrote \"Romeo and Juliet\"?', NULL, 117),
(123, 'African Elephant', 'African Elephant', 'Blue Whale', 'Giraffe', 'Hippopotamus', 'What is the largest mammal?', NULL, 117),
(124, 'Hydrogen Peroxide', 'Hydrogen Peroxide', 'Water', 'Oxygen', 'Salt', 'What is H2O commonly known as?', NULL, 117),
(125, 'Python', 'Python', 'Java', 'JavaScript', 'C++', 'Which language is primarily used with Spring Boot?', NULL, 117),
(126, 'Berlin', 'Berlin', 'Madrid', 'Paris', 'Rome', 'What is the capital of France?', NULL, 117),
(127, 'Five', 'Five', 'Six', 'Seven', 'Eight', 'How many continents are there on Earth?', NULL, 117),
(128, '50°C', '50°C', '75°C', '100°C', '120°C', 'What is the boiling point of water at sea level?', NULL, 117),
(129, 'Iron', 'Iron', 'Mercury', 'Aluminum', 'Copper', 'Which metal is liquid at room temperature?', NULL, 117),
(130, '7', '7', '8', '9', '10', 'What is the square root of 81?', NULL, 117),
(131, 'Vincent van Gogh', 'Vincent van Gogh', 'Pablo Picasso', 'Leonardo da Vinci', 'Claude Monet', 'Who painted the Mona Lisa?', NULL, 117),
(132, 'Atlantic Ocean', 'Atlantic Ocean', 'Indian Ocean', 'Arctic Ocean', 'Pacific Ocean', 'Which ocean is the largest?', NULL, 117),
(133, 'China', 'China', 'Brazil', 'United Kingdom', 'Russia', 'Which country hosted the 2016 Summer Olympics?', NULL, 117),
(134, 'Central Processing Unit', 'Central Processing Unit', 'Computer Power Unit', 'Central Power Utility', 'Core Processing Utility', 'What does CPU stand for?', NULL, 117),
(135, 'Violin', 'Violin', 'Flute', 'Piano', 'Drum', 'Which instrument has keys, pedals, and strings?', NULL, 117),
(136, 'Au', 'Au', 'Ag', 'Fe', 'Pb', 'What is the chemical symbol for gold?', NULL, 117),
(137, '15', '15', '21', '29', '33', 'Which number is a prime?', NULL, 117),
(138, 'AB+', 'AB+', 'O+', 'O-', 'A-', 'Which blood type is known as the universal donor?', NULL, 117),
(139, 'Lungs', 'Lungs', 'Heart', 'Liver', 'Kidney', 'Which organ pumps blood through the body?', NULL, 117),
(140, 'Asia', 'Asia', 'Europe', 'Africa', 'South America', 'Which continent is Egypt part of?', NULL, 117),
(141, '56', '56', '63', '72', '81', 'What is 9 × 7?', NULL, 117),
(142, 'Oxygen', 'Oxygen', 'Nitrogen', 'Carbon Dioxide', 'Argon', 'Which gas makes up most of the Earth\'s atmosphere?', NULL, 117),
(143, 'Amazon River', 'Amazon River', 'Nile River', 'Yangtze River', 'Mississippi River', 'What is the longest river in the world (by length)?', NULL, 117),
(144, 'Kotlin', 'Kotlin', 'Swift', 'C#', 'Ruby', 'Which language is primarily used for modern iOS development?', NULL, 117),
(145, 'Toronto', 'Toronto', 'Vancouver', 'Ottawa', 'Montreal', 'What is the capital of Canada?', NULL, 117),
(146, '0', '0', '1', '2', '3', 'Which is the smallest prime number?', NULL, 117),
(147, 'Random Access Memory', 'Random Access Memory', 'Readily Available Memory', 'Rapid Active Memory', 'Random Active Module', 'What does RAM stand for?', NULL, 117),
(148, 'Helium', 'Helium', 'Hydrogen', 'Lithium', 'Oxygen', 'Which element has atomic number 1?', NULL, 117),
(149, 'Isaac Newton', 'Isaac Newton', 'Albert Einstein', 'Galileo Galilei', 'Niels Bohr', 'Who developed the theory of relativity?', NULL, 117),
(150, 'China', 'China', 'Japan', 'South Korea', 'Thailand', 'Which country is known as the Land of the Rising Sun?', NULL, 117),
(151, 'Sahara', 'Sahara', 'Arabian', 'Gobi', 'Antarctic Desert', 'Which is the largest desert in the world?', NULL, 117),
(152, 'Sydney', 'Sydney', 'Melbourne', 'Canberra', 'Perth', 'What is the capital of Australia?', NULL, 117),
(153, 'Stack', 'Stack', 'Queue', 'Tree', 'Graph', 'Which data structure uses FIFO?', NULL, 117),
(154, 'POST', 'POST', 'PUT', 'GET', 'PATCH', 'Which HTTP method is idempotent and used to retrieve data?', NULL, 117),
(155, 'DROP TABLE', 'DROP TABLE', 'DELETE TABLE', 'REMOVE TABLE', 'ERASE TABLE', 'Which SQL command is used to remove a table?', NULL, 117),
(156, '20', '20', '25', '30', '35', 'What is 15% of 200?', NULL, 117),
(157, 'Greece', 'Greece', 'Turkey', 'Italy', 'Spain', 'Which country has the city of Istanbul?', NULL, 117),
(158, 'Cascading Style Sheets', 'Cascading Style Sheets', 'Computer Style System', 'Creative Style Sheets', 'Cascaded Simple Styles', 'What does CSS stand for?', NULL, 117),
(159, 'Volt', 'Volt', 'Ohm', 'Ampere', 'Watt', 'Which unit is used to measure electric current?', NULL, 117),
(160, 'Tiger', 'Tiger', 'Lion', 'Leopard', 'Cheetah', 'Which animal is known as the King of the Jungle?', NULL, 117),
(161, '30', '30', '45', '60', '90', 'How many degrees are in a right angle?', NULL, 117),
(162, 'Venus', 'Venus', 'Mercury', 'Earth', 'Mars', 'Which planet is closest to the Sun?', NULL, 117),
(163, 'K2', 'K2', 'Mount Everest', 'Kangchenjunga', 'Lhotse', 'What is the tallest mountain above sea level?', NULL, 117),
(164, 'Java', 'Java', 'C++', 'JavaScript', 'Go', 'Which language runs in a browser?', NULL, 117),
(165, '0', '0', '-10', '10', '-5', 'What is the freezing point of water (°C)?', NULL, 117),
(166, 'South America', 'South America', 'Europe', 'Africa', 'Asia', 'Which continent has the most countries?', NULL, 117),
(167, 'Hyperlinks and Text Markup Language', 'Hyperlinks and Text Markup Language', 'Hyper Tool Multi Language', 'HyperText Markup Language', 'Hyper Transfer Markup Language', 'HTML stands for?', NULL, 117),
(168, 'Heart', 'Heart', 'Liver', 'Kidney', 'Spleen', 'Which organ is primarily responsible for detoxification?', NULL, 117),
(169, '100', '100', '110', '121', '144', 'What is 11 squared?', NULL, 117),
(170, 'HTTP', 'HTTP', 'FTP', 'HTTPS', 'SMTP', 'Which protocol is used for secure web browsing?', NULL, 117),
(171, 'Switch', 'Switch', 'Router', 'Hub', 'Repeater', 'Which device routes traffic between networks?', NULL, 117),
(172, 'git init', 'git init', 'git branch <name>', 'git clone', 'git merge', 'In Git, which command creates a new branch?', NULL, 117),
(173, 'Vuex', 'Vuex', 'Redux', 'Laravel', 'Flask', 'Which state manager is common with React?', NULL, 117),
(174, 'var', 'var', 'let', 'const', 'static', 'Which keyword defines a constant in JavaScript?', NULL, 117),
(175, 'Mars', 'Mars', 'Saturn', 'Neptune', 'Uranus', 'Which planet has rings most prominently visible?', NULL, 117),
(176, 'Indonesia', 'Indonesia', 'Australia', 'Philippines', 'New Zealand', 'Which country has the Great Barrier Reef?', NULL, 117),
(177, '.html', '.html', '.css', '.js', '.json', 'Which file format is used for cascading styles?', NULL, 117),
(178, '3', '3', '6', '9', '12', 'What is 3! (factorial)?', NULL, 117),
(179, 'MySQL', 'MySQL', 'PostgreSQL', 'MongoDB', 'SQLite', 'Which database is document-oriented?', NULL, 117),
(180, 'Rome', 'Rome', 'Milan', 'Naples', 'Turin', 'What is the capital of Italy?', NULL, 117),
(181, 'Steve Jobs', 'Steve Jobs', 'Bill Gates', 'Charles Babbage', 'Alan Turing', 'Who is known as the Father of Computers?', NULL, 117),
(182, '200', '200', '301', '404', '500', 'Which HTTP status means \"Not Found\"?', NULL, 117),
(183, 'Bubble sort', 'Bubble sort', 'Insertion sort', 'Merge sort', 'Selection sort', 'Which sorting algorithm has average O(n log n) complexity?', NULL, 117),
(184, 'XML', 'XML', 'CSV', 'JSON', 'TXT', 'Which data format is commonly used for APIs?', NULL, 117),
(185, 'IP to MAC', 'IP to MAC', 'Domain to IP', 'Port to Service', 'Path to File', 'What does DNS resolve?', NULL, 117),
(186, 'North America', 'North America', 'South America', 'Europe', 'Africa', 'Which continent is Brazil in?', NULL, 117),
(187, 'China', 'China', 'South Korea', 'Japan', 'Vietnam', 'Which country uses the yen?', NULL, 117),
(188, '0', '0', '1', 'Undefined', '5', 'What is 0 divided by 5?', NULL, 117),
(189, 'Python', 'Python', 'HTML', 'Java', 'Ruby', 'Which is not a programming language?', NULL, 117),
(190, 'Google Cloud', 'Google Cloud', 'Microsoft Azure', 'Amazon Web Services', 'IBM Cloud', 'Which cloud provider offers S3?', NULL, 117),
(191, 'RSA', 'RSA', 'ECC', 'AES', 'DSA', 'Which cipher is symmetric?', NULL, 117),
(192, 'POP3', 'POP3', 'IMAP', 'SMTP', 'SNMP', 'Which protocol sends emails?', NULL, 117),
(193, 'Pakistan', 'Pakistan', 'Bangladesh', 'India', 'Sri Lanka', 'Which country has the city of Mumbai?', NULL, 117),
(194, '1000', '1000', '1024', '512', '2048', '1 kilobyte (binary) equals how many bytes?', NULL, 117),
(195, '<div>', '<div>', '<a>', '<p>', '<span>', 'Which tag defines a link in HTML?', NULL, 117),
(196, 'final', 'final', 'static', 'abstract', 'private', 'Which Java keyword prevents inheritance?', NULL, 117),
(197, 'Queue', 'Queue', 'Stack', 'Heap', 'Hash Table', 'Which structure is LIFO?', NULL, 117),
(198, 'font-size', 'font-size', 'color', 'text-style', 'background', 'Which CSS property changes text color?', NULL, 117),
(199, 'Ho Chi Minh City', 'Ho Chi Minh City', 'Hanoi', 'Da Nang', 'Hue', 'Which city is the capital of Vietnam?', NULL, 117),
(200, 'Oracle', 'Oracle', 'SQL Server', 'Cassandra', 'MariaDB', 'Which of these is a NoSQL database?', NULL, 117),
(201, 'Apple', 'Apple', 'Mozilla', 'Microsoft', 'Google', 'Which company develops the Chromium project?', NULL, 117),
(202, 'Data Link', 'Data Link', 'Network', 'Transport', 'Session', 'Which layer of the OSI model handles routing?', NULL, 117),
(203, '124', '124', '132', '144', '156', 'What is 12 × 12?', NULL, 117),
(204, 'Python', 'Python', 'JavaScript', 'TypeScript', 'Java', 'Which is a statically typed language?', NULL, 117),
(205, 'PATCH', 'PATCH', 'GET', 'DELETE', 'PUT', 'Which HTTP method updates a resource entirely?', NULL, 117),
(206, '==', '==', '!=', '===', '<=', 'Which operator checks strict equality in JavaScript?', NULL, 117),
(207, 'Earth', 'Earth', 'Mars', 'Saturn', 'Jupiter', 'Which planet is known for its Great Red Spot?', NULL, 117),
(208, 'USA', 'USA', 'Canada', 'UK', 'Australia', 'Which country’s flag has a maple leaf?', NULL, 117),
(209, 'ORDER BY', 'ORDER BY', 'GROUP BY', 'WHERE', 'HAVING', 'In SQL, which clause filters rows?', NULL, 117),
(210, 'Django', 'Django', 'Laravel', 'Angular', 'Spring', 'Which is a frontend framework?', NULL, 117),
(211, 'Volumes', 'Volumes', 'Images', 'Networks', 'Contexts', 'Docker containers are built from what?', NULL, 117),
(212, 'Deployment', 'Deployment', 'Pod', 'Service (LoadBalancer)', 'ConfigMap', 'Which Kubernetes object exposes services externally?', NULL, 117),
(213, 'Newton', 'Newton', 'Hertz', 'Pascal', 'Joule', 'Which unit measures frequency?', NULL, 117),
(214, 'So', 'So', 'Sd', 'Na', 'Sn', 'What is the chemical symbol for Sodium?', NULL, 117),
(215, 'package.json', 'package.json', 'package.lock', 'node.json', 'deps.json', 'Which file contains Node.js dependencies?', NULL, 117),
(216, 'git fetch', 'git fetch', 'git push', 'git status', 'git reset', 'Which Git command uploads local commits?', NULL, 117),
(217, 'JUnit', 'JUnit', 'Mocha', 'RSpec', 'Jest', 'Which of these is a Java test framework?', NULL, 117);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `quiz`
--

CREATE TABLE `quiz` (
  `id` bigint(20) NOT NULL,
  `category` varchar(255) DEFAULT NULL,
  `quizname` varchar(255) DEFAULT NULL,
  `thumbnail` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `quiz`
--

INSERT INTO `quiz` (`id`, `category`, `quizname`, `thumbnail`) VALUES
(12, 'Mathematics', 'Imported from test-quiz.txt', NULL),
(428, 'Imported quiz with 100 questions', 'Full Question', 'https://cdn1.fahasa.com/media/catalog/product/8/9/8935212370479.png'),
(562, 'Programming', 'java', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQBIZ4Ht_urKSEK3zAoAm4dECCo_mac5LS4cQ&s'),
(563, 'Imported quiz with 3 questions', 'toan hoc test', NULL),
(564, 'Database', '5 câu database', 'https://cdn2.fptshop.com.vn/unsafe/1920x0/filters:format(webp):quality(75)/2024_1_10_638404747041993926_database-la-gi-1-1.jpg'),
(565, 'Framework', '5 câu Springboot', 'https://huongdanjava.com/wp-content/uploads/2018/03/spring-boot-1.png'),
(566, 'Imported quiz with 3 questions', 'Imported from test-quiz.txt', NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `quiz_history`
--

CREATE TABLE `quiz_history` (
  `id` bigint(20) NOT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `username` varchar(255) NOT NULL,
  `quiz_id` bigint(20) NOT NULL,
  `quiz_name` varchar(255) DEFAULT NULL,
  `room_id` varchar(255) DEFAULT NULL,
  `quiz_mode` varchar(50) DEFAULT NULL,
  `total_questions` int(11) DEFAULT NULL,
  `correct_answers` int(11) DEFAULT NULL,
  `wrong_answers` int(11) DEFAULT NULL,
  `score` int(11) DEFAULT NULL,
  `accuracy` double DEFAULT NULL,
  `time_taken` bigint(20) DEFAULT NULL,
  `rank` int(11) DEFAULT NULL,
  `is_passed` tinyint(1) DEFAULT NULL,
  `finished_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `quiz_history`
--

INSERT INTO `quiz_history` (`id`, `user_id`, `username`, `quiz_id`, `quiz_name`, `room_id`, `quiz_mode`, `total_questions`, `correct_answers`, `wrong_answers`, `score`, `accuracy`, `time_taken`, `rank`, `is_passed`, `finished_at`, `created_at`) VALUES
(1, NULL, 'tihamgai', 12, 'Quiz 12', '45D4957E', 'SYNCHRONIZED', 0, 0, 0, 0, 0, 0, 1, 0, '2025-11-01 17:26:22', '2025-11-01 17:26:22'),
(2, NULL, 'tihamgai', 12, 'Quiz 12', '0243DBEA', 'SYNCHRONIZED', 0, 0, 0, 0, 0, 0, 1, 0, '2025-11-01 17:32:57', '2025-11-01 17:32:57'),
(3, NULL, 'tihamgai', 12, 'Quiz 12', 'B9CFC366', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-01 19:09:51', '2025-11-01 19:09:51'),
(4, NULL, 'tihamgai1', 12, 'Quiz 12', 'B9CFC366', 'SYNCHRONIZED', 3, 2, 1, 20, 66.66666666666666, 0, 2, 1, '2025-11-01 19:09:51', '2025-11-01 19:09:51'),
(5, NULL, 'tihamgai', 12, 'Quiz 12', 'B9CFC366', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-01 19:18:17', '2025-11-01 19:18:17'),
(6, NULL, 'tihamgai1', 12, 'Quiz 12', 'B9CFC366', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-01 19:18:17', '2025-11-01 19:18:17'),
(7, NULL, 'tihamgai1', 12, 'Quiz 12', 'B9CFC366', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-01 19:25:07', '2025-11-01 19:25:07'),
(8, NULL, 'tihamgai', 12, 'Quiz 12', 'B9CFC366', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-01 19:25:08', '2025-11-01 19:25:08'),
(9, NULL, 'tihamgai', 12, 'Quiz 12', 'B9CFC366', 'SYNCHRONIZED', 3, 2, 1, 20, 66.66666666666666, 0, 1, 1, '2025-11-01 19:27:11', '2025-11-01 19:27:11'),
(10, NULL, 'tihamgai1', 12, 'Quiz 12', 'B9CFC366', 'SYNCHRONIZED', 0, 0, 0, 0, 0, 0, 2, 0, '2025-11-01 19:27:11', '2025-11-01 19:27:11'),
(11, NULL, 'tihamgai', 12, 'Quiz 12', 'B9CFC366', 'SYNCHRONIZED', 3, 5, -2, 50, 166.66666666666669, 0, 1, 1, '2025-11-01 19:27:53', '2025-11-01 19:27:53'),
(12, NULL, 'tihamgai1', 12, 'Quiz 12', 'B9CFC366', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 2, 1, '2025-11-01 19:27:53', '2025-11-01 19:27:53'),
(13, NULL, 'tihamgai', 12, 'Quiz 12', 'AFA36834', 'SYNCHRONIZED', 3, 2, 1, 20, 66.66666666666666, 0, 1, 1, '2025-11-01 21:37:06', '2025-11-01 21:37:06'),
(14, NULL, 'tihamgai1', 12, 'Quiz 12', 'AFA36834', 'SYNCHRONIZED', 3, 2, 1, 20, 66.66666666666666, 0, 1, 1, '2025-11-01 21:37:06', '2025-11-01 21:37:06'),
(15, NULL, 'tihamgai', 12, 'Quiz 12', '48B68B4B', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-01 21:40:28', '2025-11-01 21:40:28'),
(16, NULL, 'tihamgai', 12, 'Quiz 12', '8B8F9575', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-01 21:44:30', '2025-11-01 21:44:30'),
(17, NULL, 'tihamgai', 12, 'Quiz 12', '020E89EE', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-01 21:54:27', '2025-11-01 21:54:27'),
(18, NULL, 'tihamgai', 12, 'Quiz 12', '67B9544E', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-01 22:00:19', '2025-11-01 22:00:19'),
(19, NULL, 'tihamgai', 12, 'Quiz 12', 'A35C85B0', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-01 22:55:06', '2025-11-01 22:55:06'),
(20, 5, 'tihamgai', 560, 'Imported from test-quiz.txt', '8AE0E576', 'SYNCHRONIZED', 3, 2, 1, 20, 66.66666666666666, 0, 1, 1, '2025-11-18 18:23:11', '2025-11-18 18:23:11'),
(21, 5, 'tihamgai', 560, 'Imported from test-quiz.txt', 'FE4E8494', 'SYNCHRONIZED', 3, 1, 2, 10, 33.33333333333333, 0, 1, 0, '2025-11-18 18:24:27', '2025-11-18 18:24:27'),
(22, 5, 'tihamgai', 556, 'Imported from test-quiz.txt', '232E4617', 'SYNCHRONIZED', 3, 1, 2, 10, 33.33333333333333, 0, 1, 0, '2025-11-18 18:27:47', '2025-11-18 18:27:47'),
(23, 5, 'tihamgai', 556, 'Imported from test-quiz.txt', '8ACF8650', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-18 18:32:53', '2025-11-18 18:32:53'),
(24, 5, 'tihamgai', 560, 'Imported from test-quiz.txt', 'E96EA629', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-18 18:49:24', '2025-11-18 18:49:24'),
(25, 5, 'tihamgai', 560, 'Imported from test-quiz.txt', '2421F627', 'SYNCHRONIZED', 3, 2, 1, 20, 66.66666666666666, 0, 1, 1, '2025-11-18 19:20:15', '2025-11-18 19:20:15'),
(26, 5, 'tihamgai', 561, 'Imported from test-quiz.txt', 'AADDABC3', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-18 19:21:37', '2025-11-18 19:21:37'),
(27, 5, 'tihamgai', 556, 'Imported from test-quiz.txt', '6444A4BB', 'SYNCHRONIZED', 3, 1, 2, 10, 33.33333333333333, 0, 1, 0, '2025-11-18 19:43:13', '2025-11-18 19:43:13'),
(28, 5, 'tihamgai', 560, 'Imported from test-quiz.txt', '6D57CFDA', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-18 19:47:08', '2025-11-18 19:47:08'),
(29, 5, 'tihamgai', 556, 'Imported from test-quiz.txt', '2470E030', 'SYNCHRONIZED', 3, 2, 1, 20, 66.66666666666666, 0, 1, 1, '2025-11-18 20:19:25', '2025-11-18 20:19:25'),
(30, 5, 'tihamgai', 556, 'Imported from test-quiz.txt', 'E40A2BCF', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-19 23:34:32', '2025-11-19 23:34:32'),
(31, 5, 'tihamgai', 561, 'Imported from test-quiz.txt', 'DAC02738', 'SYNCHRONIZED', 3, 2, 1, 20, 66.66666666666666, 0, 1, 1, '2025-11-20 00:15:30', '2025-11-20 00:15:30'),
(32, 5, 'tihamgai', 556, 'Imported from test-quiz.txt', 'E9D5F73F', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-20 00:20:14', '2025-11-20 00:20:14'),
(33, 5, 'tihamgai', 556, 'Imported from test-quiz.txt', '7D1E2C7C', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-20 01:30:10', '2025-11-20 01:30:10'),
(34, 7, 'tihamgai1', 556, 'Imported from test-quiz.txt', '7D1E2C7C', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-20 01:30:10', '2025-11-20 01:30:10'),
(35, 7, 'tihamgai1', 560, 'Imported from test-quiz.txt', 'E53B62CC', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-20 01:33:06', '2025-11-20 01:33:06'),
(36, 5, 'tihamgai', 560, 'Imported from test-quiz.txt', 'E53B62CC', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-20 01:33:06', '2025-11-20 01:33:06'),
(37, 5, 'tihamgai', 561, 'Imported from test-quiz.txt', '203D67C6', 'SYNCHRONIZED', 3, 2, 1, 20, 66.66666666666666, 0, 1, 1, '2025-11-20 01:38:16', '2025-11-20 01:38:16'),
(38, 5, 'tihamgai', 561, 'Imported from test-quiz.txt', '203D67C6', 'SYNCHRONIZED', 3, 5, -2, 50, 166.66666666666669, 0, 1, 1, '2025-11-20 01:39:03', '2025-11-20 01:39:03'),
(39, 5, 'tihamgai', 560, 'Imported from test-quiz.txt', 'E1D79676', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-20 01:39:44', '2025-11-20 01:39:44'),
(40, 7, 'tihamgai1', 560, 'Imported from test-quiz.txt', '46178278', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-20 01:49:29', '2025-11-20 01:49:29'),
(41, 5, 'tihamgai', 560, 'Imported from test-quiz.txt', '46178278', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-20 01:49:30', '2025-11-20 01:49:30'),
(42, 5, 'tihamgai', 561, 'Imported from test-quiz.txt', '7B8D1D90', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-20 01:50:39', '2025-11-20 01:50:39'),
(43, 7, 'tihamgai1', 560, 'Imported from test-quiz.txt', 'D4039831', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-20 01:57:43', '2025-11-20 01:57:43'),
(44, 5, 'tihamgai', 560, 'Imported from test-quiz.txt', 'D4039831', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-20 01:57:43', '2025-11-20 01:57:43'),
(45, 5, 'tihamgai', 556, 'Imported from test-quiz.txt', '25E274AC', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-20 02:02:44', '2025-11-20 02:02:44'),
(46, 7, 'tihamgai1', 560, 'Imported from test-quiz.txt', '52E7B7F6', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-20 03:19:25', '2025-11-20 03:19:25'),
(47, 5, 'tihamgai', 560, 'Imported from test-quiz.txt', '52E7B7F6', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-20 03:19:26', '2025-11-20 03:19:26'),
(48, 5, 'tihamgai', 560, 'Imported from test-quiz.txt', 'B1808F77', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-20 03:26:11', '2025-11-20 03:26:11'),
(49, 7, 'tihamgai1', 560, 'Imported from test-quiz.txt', 'A197E155', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-20 03:28:17', '2025-11-20 03:28:17'),
(50, 5, 'tihamgai', 560, 'Imported from test-quiz.txt', 'A197E155', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-20 03:28:17', '2025-11-20 03:28:17'),
(51, 7, 'tihamgai1', 560, 'Imported from test-quiz.txt', 'C7D35F67', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-20 03:32:11', '2025-11-20 03:32:11'),
(52, 5, 'tihamgai', 560, 'Imported from test-quiz.txt', 'C7D35F67', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-20 03:32:11', '2025-11-20 03:32:11'),
(53, 7, 'tihamgai1', 556, 'Imported from test-quiz.txt', '0D5A4EA6', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-20 21:10:18', '2025-11-20 21:10:18'),
(54, 5, 'tihamgai', 556, 'Imported from test-quiz.txt', '0D5A4EA6', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-20 21:10:18', '2025-11-20 21:10:18'),
(55, 7, 'tihamgai1', 561, 'Imported from test-quiz.txt', '7D17EDDF', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-20 21:14:13', '2025-11-20 21:14:13'),
(56, 5, 'tihamgai', 561, 'Imported from test-quiz.txt', '7D17EDDF', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-20 21:14:13', '2025-11-20 21:14:13'),
(57, 7, 'tihamgai1', 561, 'Imported from test-quiz.txt', 'FC7D6576', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-20 21:19:02', '2025-11-20 21:19:02'),
(58, 5, 'tihamgai', 561, 'Imported from test-quiz.txt', 'FC7D6576', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-20 21:19:02', '2025-11-20 21:19:02'),
(59, 5, 'tihamgai', 561, 'Imported from test-quiz.txt', '01A891C0', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 1, 0, '2025-11-20 21:25:22', '2025-11-20 21:25:22'),
(60, 7, 'tihamgai1', 561, 'Imported from test-quiz.txt', '01A891C0', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-20 21:25:22', '2025-11-20 21:25:22'),
(61, 7, 'tihamgai1', 561, 'Imported from test-quiz.txt', '01A891C0', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-20 21:26:00', '2025-11-20 21:26:00'),
(62, 5, 'tihamgai', 561, 'Imported from test-quiz.txt', '01A891C0', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-20 21:26:00', '2025-11-20 21:26:00'),
(63, 7, 'tihamgai1', 561, 'Imported from test-quiz.txt', '877FD6FF', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-20 21:27:23', '2025-11-20 21:27:23'),
(64, 5, 'tihamgai', 561, 'Imported from test-quiz.txt', '877FD6FF', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-20 21:27:23', '2025-11-20 21:27:23'),
(65, 7, 'tihamgai1', 560, 'Imported from test-quiz.txt', 'CD2B82B7', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-20 21:31:02', '2025-11-20 21:31:02'),
(66, 5, 'tihamgai', 560, 'Imported from test-quiz.txt', 'CD2B82B7', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-20 21:31:02', '2025-11-20 21:31:02'),
(67, 7, 'tihamgai1', 561, 'Imported from test-quiz.txt', 'B79681F9', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-20 21:35:58', '2025-11-20 21:35:58'),
(68, 5, 'tihamgai', 561, 'Imported from test-quiz.txt', 'B79681F9', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-20 21:35:58', '2025-11-20 21:35:58'),
(69, 7, 'tihamgai1', 560, 'Imported from test-quiz.txt', '3E6F4540', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-20 21:48:13', '2025-11-20 21:48:13'),
(70, 5, 'tihamgai', 560, 'Imported from test-quiz.txt', '3E6F4540', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-20 21:48:13', '2025-11-20 21:48:13'),
(71, 7, 'tihamgai1', 560, 'Imported from test-quiz.txt', 'ED4DB5FD', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-20 21:55:15', '2025-11-20 21:55:15'),
(72, 5, 'tihamgai', 560, 'Imported from test-quiz.txt', 'ED4DB5FD', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-20 21:55:15', '2025-11-20 21:55:15'),
(73, 5, 'tihamgai', 560, 'Imported from test-quiz.txt', '496D6C73', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-20 21:58:35', '2025-11-20 21:58:35'),
(74, 7, 'tihamgai1', 561, 'Imported from test-quiz.txt', 'E23C0242', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-20 21:59:17', '2025-11-20 21:59:17'),
(75, 5, 'tihamgai', 561, 'Imported from test-quiz.txt', 'E23C0242', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-20 21:59:17', '2025-11-20 21:59:17'),
(76, 7, 'tihamgai1', 560, 'Imported from test-quiz.txt', '35EF64E6', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-20 22:00:49', '2025-11-20 22:00:49'),
(77, 5, 'tihamgai', 560, 'Imported from test-quiz.txt', '35EF64E6', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-20 22:00:49', '2025-11-20 22:00:49'),
(78, 592, 'tihamgai2', 556, 'Imported from test-quiz.txt', 'B8B9B28B', 'INDIVIDUAL', 3, 2, 1, 20, 66.66666666666666, 0, 1, 1, '2025-11-20 22:04:56', '2025-11-20 22:04:56'),
(79, 5, 'tihamgai', 556, 'Imported from test-quiz.txt', 'B8B9B28B', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-20 22:04:56', '2025-11-20 22:04:56'),
(80, 7, 'tihamgai1', 556, 'Imported from test-quiz.txt', 'B8B9B28B', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-20 22:04:56', '2025-11-20 22:04:56'),
(81, 7, 'tihamgai1', 560, 'Imported from test-quiz.txt', '4452ADAB', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-20 22:09:09', '2025-11-20 22:09:09'),
(82, 7, 'tihamgai1', 560, 'Imported from test-quiz.txt', '4452ADAB', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-20 22:09:09', '2025-11-20 22:09:09'),
(83, 5, 'tihamgai', 560, 'Imported from test-quiz.txt', '4452ADAB', 'SYNCHRONIZED', 3, 2, 1, 20, 66.66666666666666, 0, 2, 1, '2025-11-20 22:09:09', '2025-11-20 22:09:09'),
(84, 5, 'tihamgai', 560, 'Imported from test-quiz.txt', '4452ADAB', 'SYNCHRONIZED', 3, 2, 1, 20, 66.66666666666666, 0, 2, 1, '2025-11-20 22:09:09', '2025-11-20 22:09:09'),
(85, 592, 'tihamgai2', 560, 'Imported from test-quiz.txt', '4452ADAB', 'SYNCHRONIZED', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-20 22:09:09', '2025-11-20 22:09:09'),
(86, 592, 'tihamgai2', 560, 'Imported from test-quiz.txt', '4452ADAB', 'SYNCHRONIZED', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-20 22:09:09', '2025-11-20 22:09:09'),
(87, 5, 'tihamgai', 560, 'Imported from test-quiz.txt', 'A7CB5A8F', 'SYNCHRONIZED', 3, 2, 1, 20, 66.66666666666666, 0, 1, 1, '2025-11-20 22:19:07', '2025-11-20 22:19:07'),
(88, 592, 'tihamgai2', 560, 'Imported from test-quiz.txt', 'A7CB5A8F', 'SYNCHRONIZED', 3, 1, 2, 10, 33.33333333333333, 0, 2, 0, '2025-11-20 22:19:07', '2025-11-20 22:19:07'),
(89, 7, 'tihamgai1', 560, 'Imported from test-quiz.txt', 'A7CB5A8F', 'SYNCHRONIZED', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-20 22:19:07', '2025-11-20 22:19:07'),
(90, 7, 'tihamgai1', 556, 'Imported from test-quiz.txt', '6E5C975F', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-20 23:21:43', '2025-11-20 23:21:43'),
(91, 592, 'tihamgai2', 556, 'Imported from test-quiz.txt', '6E5C975F', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 2, 1, '2025-11-20 23:21:43', '2025-11-20 23:21:43'),
(92, 5, 'tihamgai', 556, 'Imported from test-quiz.txt', '6E5C975F', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 3, 1, '2025-11-20 23:21:43', '2025-11-20 23:21:43'),
(93, 5, 'tihamgai', 561, 'Imported from test-quiz.txt', '312A8AD4', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-20 23:33:58', '2025-11-20 23:33:58'),
(94, 7, 'tihamgai1', 561, 'Imported from test-quiz.txt', 'F7714CD9', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-20 23:37:59', '2025-11-20 23:37:59'),
(95, 5, 'tihamgai', 561, 'Imported from test-quiz.txt', 'F7714CD9', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-20 23:37:59', '2025-11-20 23:37:59'),
(96, 5, 'tihamgai', 428, 'Full Question', '549D9ACC', 'SYNCHRONIZED', 10, 4, 6, 40, 40, 0, 1, 0, '2025-11-21 00:03:54', '2025-11-21 00:03:54'),
(97, 5, 'tihamgai', 428, 'Full Question', '549D9ACC', 'SYNCHRONIZED', 10, 10, 0, 100, 100, 0, 1, 1, '2025-11-21 00:06:55', '2025-11-21 00:06:55'),
(98, 7, 'tihamgai1', 428, 'Full Question', '549D9ACC', 'SYNCHRONIZED', 10, 5, 5, 50, 50, 0, 2, 1, '2025-11-21 00:06:55', '2025-11-21 00:06:55'),
(99, 5, 'tihamgai', 556, 'Imported from test-quiz.txt', 'C401D741', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-21 00:14:34', '2025-11-21 00:14:34'),
(100, 7, 'tihamgai1', 556, 'Imported from test-quiz.txt', 'C401D741', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 2, 1, '2025-11-21 00:14:34', '2025-11-21 00:14:34'),
(101, 5, 'tihamgai', 556, 'Imported from test-quiz.txt', '657BC162', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-21 00:40:57', '2025-11-21 00:40:57'),
(102, 7, 'tihamgai1', 556, 'Imported from test-quiz.txt', '657BC162', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 2, 1, '2025-11-21 00:40:57', '2025-11-21 00:40:57'),
(103, 5, 'tihamgai', 556, 'Imported from test-quiz.txt', 'C198CCCD', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-21 00:44:31', '2025-11-21 00:44:31'),
(104, 7, 'tihamgai1', 556, 'Imported from test-quiz.txt', 'C198CCCD', 'SYNCHRONIZED', 3, 2, 1, 20, 66.66666666666666, 0, 2, 1, '2025-11-21 00:44:31', '2025-11-21 00:44:31'),
(105, 5, 'tihamgai', 560, 'Imported from test-quiz.txt', '540831B6', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-21 00:46:54', '2025-11-21 00:46:54'),
(106, 7, 'tihamgai1', 560, 'Imported from test-quiz.txt', '540831B6', 'SYNCHRONIZED', 3, 2, 1, 20, 66.66666666666666, 0, 2, 1, '2025-11-21 00:46:54', '2025-11-21 00:46:54'),
(107, 5, 'tihamgai', 556, 'Imported from test-quiz.txt', '4E5088FC', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-21 00:51:14', '2025-11-21 00:51:14'),
(108, 7, 'tihamgai1', 556, 'Imported from test-quiz.txt', '4E5088FC', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 2, 1, '2025-11-21 00:51:14', '2025-11-21 00:51:14'),
(109, 5, 'tihamgai', 556, 'Imported from test-quiz.txt', '8D19185D', 'SYNCHRONIZED', 3, 0, 3, 0, 0, 0, 1, 0, '2025-11-21 01:26:32', '2025-11-21 01:26:32'),
(110, 7, 'tihamgai1', 561, 'Imported from test-quiz.txt', '5849C11B', 'SYNCHRONIZED', 3, 1, 2, 10, 33.33333333333333, 0, 1, 0, '2025-11-21 23:58:44', '2025-11-21 23:58:44'),
(111, 5, 'tihamgai', 561, 'Imported from test-quiz.txt', '5849C11B', 'SYNCHRONIZED', 3, 1, 2, 10, 33.33333333333333, 0, 2, 0, '2025-11-21 23:58:44', '2025-11-21 23:58:44'),
(112, 7, 'tihamgai1', 556, 'Imported from test-quiz.txt', 'DE5A14A8', 'SYNCHRONIZED', 3, 1, 2, 10, 33.33333333333333, 0, 1, 0, '2025-11-22 00:00:05', '2025-11-22 00:00:05'),
(113, 592, 'tihamgai2', 556, 'Imported from test-quiz.txt', 'DE5A14A8', 'SYNCHRONIZED', 3, 1, 2, 10, 33.33333333333333, 0, 2, 0, '2025-11-22 00:00:05', '2025-11-22 00:00:05'),
(114, 5, 'tihamgai', 556, 'Imported from test-quiz.txt', 'DE5A14A8', 'SYNCHRONIZED', 3, 1, 2, 10, 33.33333333333333, 0, 3, 0, '2025-11-22 00:00:05', '2025-11-22 00:00:05'),
(115, 592, 'tihamgai2', 561, 'Imported from test-quiz.txt', '2A1B2E35', 'SYNCHRONIZED', 3, 2, 1, 20, 66.66666666666666, 0, 1, 1, '2025-11-22 00:17:29', '2025-11-22 00:17:29'),
(116, 5, 'tihamgai', 561, 'Imported from test-quiz.txt', '2A1B2E35', 'SYNCHRONIZED', 3, 1, 2, 10, 33.33333333333333, 0, 2, 0, '2025-11-22 00:17:29', '2025-11-22 00:17:29'),
(117, 7, 'tihamgai1', 561, 'Imported from test-quiz.txt', '2A1B2E35', 'SYNCHRONIZED', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-22 00:17:29', '2025-11-22 00:17:29'),
(118, 7, 'tihamgai1', 560, 'Imported from test-quiz.txt', 'E3D389BE', 'SYNCHRONIZED', 3, 1, 2, 10, 33.33333333333333, 0, 1, 0, '2025-11-22 00:36:25', '2025-11-22 00:36:25'),
(119, 5, 'tihamgai', 560, 'Imported from test-quiz.txt', 'E3D389BE', 'SYNCHRONIZED', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-22 00:36:25', '2025-11-22 00:36:25'),
(120, 592, 'tihamgai2', 560, 'Imported from test-quiz.txt', 'E3D389BE', 'SYNCHRONIZED', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-22 00:36:25', '2025-11-22 00:36:25'),
(121, 5, 'tihamgai', 560, 'Imported from test-quiz.txt', '6D65B499', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-22 00:37:51', '2025-11-22 00:37:51'),
(122, 7, 'tihamgai1', 560, 'Imported from test-quiz.txt', '6D65B499', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 2, 1, '2025-11-22 00:37:51', '2025-11-22 00:37:51'),
(123, 592, 'tihamgai2', 560, 'Imported from test-quiz.txt', '6D65B499', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 3, 1, '2025-11-22 00:37:51', '2025-11-22 00:37:51'),
(124, 592, 'tihamgai2', 560, 'Imported from test-quiz.txt', '3E0F07B7', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-22 23:30:11', '2025-11-22 23:30:11'),
(125, 5, 'tihamgai', 560, 'Imported from test-quiz.txt', '3E0F07B7', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 2, 1, '2025-11-22 23:30:11', '2025-11-22 23:30:11'),
(126, 7, 'tihamgai1', 560, 'Imported from test-quiz.txt', '3E0F07B7', 'SYNCHRONIZED', 3, 2, 1, 20, 66.66666666666666, 0, 3, 1, '2025-11-22 23:30:11', '2025-11-22 23:30:11'),
(127, 592, 'tihamgai2', 561, 'Imported from test-quiz.txt', 'ACA653C2', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-22 23:31:28', '2025-11-22 23:31:28'),
(128, 5, 'tihamgai', 561, 'Imported from test-quiz.txt', 'ACA653C2', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-22 23:31:28', '2025-11-22 23:31:28'),
(129, 7, 'tihamgai1', 561, 'Imported from test-quiz.txt', 'ACA653C2', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-22 23:31:29', '2025-11-22 23:31:29'),
(130, 592, 'tihamgai2', 556, 'Imported from test-quiz.txt', '50EA7746', 'INDIVIDUAL', 3, 1, 2, 10, 33.33333333333333, 0, 1, 0, '2025-11-23 00:17:50', '2025-11-23 00:17:50'),
(131, 5, 'tihamgai', 556, 'Imported from test-quiz.txt', '50EA7746', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-23 00:17:50', '2025-11-23 00:17:50'),
(132, 7, 'tihamgai1', 556, 'Imported from test-quiz.txt', '50EA7746', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-23 00:17:50', '2025-11-23 00:17:50'),
(133, 5, 'tihamgai', 556, 'Imported from test-quiz.txt', '4F66B44F', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-23 00:19:06', '2025-11-23 00:19:06'),
(134, 7, 'tihamgai1', 556, 'Imported from test-quiz.txt', '4F66B44F', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 2, 1, '2025-11-23 00:19:06', '2025-11-23 00:19:06'),
(135, 592, 'tihamgai2', 556, 'Imported from test-quiz.txt', '4F66B44F', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 3, 1, '2025-11-23 00:19:06', '2025-11-23 00:19:06'),
(136, 7, 'tihamgai1', 560, 'Imported from test-quiz.txt', 'D782D8F3', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-23 00:34:20', '2025-11-23 00:34:20'),
(137, 5, 'tihamgai', 560, 'Imported from test-quiz.txt', 'D782D8F3', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-23 00:34:20', '2025-11-23 00:34:20'),
(138, 592, 'tihamgai2', 560, 'Imported from test-quiz.txt', 'D782D8F3', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-23 00:34:20', '2025-11-23 00:34:20'),
(139, 5, 'tihamgai', 561, 'Imported from test-quiz.txt', 'AE43594E', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 1, 0, '2025-11-23 00:40:31', '2025-11-23 00:40:31'),
(140, 7, 'tihamgai1', 561, 'Imported from test-quiz.txt', 'AE43594E', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-23 00:40:31', '2025-11-23 00:40:31'),
(141, 592, 'tihamgai2', 561, 'Imported from test-quiz.txt', 'AE43594E', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-23 00:40:31', '2025-11-23 00:40:31'),
(142, 5, 'tihamgai', 556, 'Imported from test-quiz.txt', 'DFFB1DC5', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-23 00:54:37', '2025-11-23 00:54:37'),
(143, 7, 'tihamgai1', 556, 'Imported from test-quiz.txt', 'DFFB1DC5', 'SYNCHRONIZED', 3, 2, 1, 20, 66.66666666666666, 0, 2, 1, '2025-11-23 00:54:37', '2025-11-23 00:54:37'),
(144, 592, 'tihamgai2', 556, 'Imported from test-quiz.txt', 'DFFB1DC5', 'SYNCHRONIZED', 3, 2, 1, 20, 66.66666666666666, 0, 3, 1, '2025-11-23 00:54:37', '2025-11-23 00:54:37'),
(145, 7, 'tihamgai1', 560, 'Imported from test-quiz.txt', '78498309', 'INDIVIDUAL', 3, 2, 1, 20, 66.66666666666666, 0, 1, 1, '2025-11-23 00:55:44', '2025-11-23 00:55:44'),
(146, 592, 'tihamgai2', 560, 'Imported from test-quiz.txt', '78498309', 'INDIVIDUAL', 3, 1, 2, 10, 33.33333333333333, 0, 2, 0, '2025-11-23 00:55:44', '2025-11-23 00:55:44'),
(147, 5, 'tihamgai', 560, 'Imported from test-quiz.txt', '78498309', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-23 00:55:44', '2025-11-23 00:55:44'),
(148, 5, 'tihamgai', 556, 'Imported from test-quiz.txt', 'DC7DF239', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-23 01:07:25', '2025-11-23 01:07:25'),
(149, 7, 'tihamgai1', 556, 'Imported from test-quiz.txt', 'DC7DF239', 'SYNCHRONIZED', 3, 2, 1, 20, 66.66666666666666, 0, 2, 1, '2025-11-23 01:07:25', '2025-11-23 01:07:25'),
(150, 592, 'tihamgai2', 556, 'Imported from test-quiz.txt', 'DC7DF239', 'SYNCHRONIZED', 3, 2, 1, 20, 66.66666666666666, 0, 3, 1, '2025-11-23 01:07:25', '2025-11-23 01:07:25'),
(151, 5, 'tihamgai', 561, 'Imported from test-quiz.txt', 'D45146D4', 'INDIVIDUAL', 3, 1, 2, 10, 33.33333333333333, 0, 1, 0, '2025-11-23 01:08:56', '2025-11-23 01:08:56'),
(152, 592, 'tihamgai2', 561, 'Imported from test-quiz.txt', 'D45146D4', 'INDIVIDUAL', 3, 1, 2, 10, 33.33333333333333, 0, 2, 0, '2025-11-23 01:08:56', '2025-11-23 01:08:56'),
(153, 7, 'tihamgai1', 561, 'Imported from test-quiz.txt', 'D45146D4', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-23 01:08:56', '2025-11-23 01:08:56'),
(154, 5, 'tihamgai', 560, 'Imported from test-quiz.txt', '1776FB68', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-23 17:29:54', '2025-11-23 17:29:54'),
(155, 592, 'tihamgai2', 560, 'Imported from test-quiz.txt', '1776FB68', 'SYNCHRONIZED', 3, 2, 1, 20, 66.66666666666666, 0, 2, 1, '2025-11-23 17:29:54', '2025-11-23 17:29:54'),
(156, 7, 'tihamgai1', 560, 'Imported from test-quiz.txt', '1776FB68', 'SYNCHRONIZED', 3, 1, 2, 10, 33.33333333333333, 0, 3, 0, '2025-11-23 17:29:54', '2025-11-23 17:29:54'),
(157, 5, 'tihamgai', 556, 'Imported from test-quiz.txt', '137F65D0', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-23 17:52:35', '2025-11-23 17:52:35'),
(158, 592, 'tihamgai2', 556, 'Imported from test-quiz.txt', '137F65D0', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 2, 1, '2025-11-23 17:52:35', '2025-11-23 17:52:35'),
(159, 592, 'tihamgai2', 560, 'Imported from test-quiz.txt', '69814F95', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 1, 0, '2025-11-23 17:55:12', '2025-11-23 17:55:12'),
(160, 5, 'tihamgai', 560, 'Imported from test-quiz.txt', '69814F95', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-23 17:55:12', '2025-11-23 17:55:12'),
(161, 592, 'tihamgai2', 560, 'Imported from test-quiz.txt', '94C545D8', 'INDIVIDUAL', 3, 2, 1, 20, 66.66666666666666, 0, 1, 1, '2025-11-23 17:57:16', '2025-11-23 17:57:16'),
(162, 7, 'tihamgai1', 560, 'Imported from test-quiz.txt', '94C545D8', 'INDIVIDUAL', 3, 1, 2, 10, 33.33333333333333, 0, 2, 0, '2025-11-23 17:57:16', '2025-11-23 17:57:16'),
(163, 5, 'tihamgai', 560, 'Imported from test-quiz.txt', '94C545D8', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-23 17:57:16', '2025-11-23 17:57:16'),
(164, 592, 'tihamgai2', 561, 'Imported from test-quiz.txt', 'C031E510', 'INDIVIDUAL', 3, 1, 2, 10, 33.33333333333333, 0, 1, 0, '2025-11-23 17:58:18', '2025-11-23 17:58:18'),
(165, 5, 'tihamgai', 561, 'Imported from test-quiz.txt', 'C031E510', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-23 17:58:18', '2025-11-23 17:58:18'),
(166, 7, 'tihamgai1', 561, 'Imported from test-quiz.txt', 'C031E510', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-23 17:58:18', '2025-11-23 17:58:18'),
(167, 7, 'tihamgai1', 561, 'Imported from test-quiz.txt', 'A8D42308', 'INDIVIDUAL', 3, 4, -1, 40, 133.33333333333331, 0, 1, 1, '2025-11-23 19:11:20', '2025-11-23 19:11:20'),
(168, 592, 'tihamgai2', 561, 'Imported from test-quiz.txt', 'A8D42308', 'INDIVIDUAL', 3, 1, 2, 10, 33.33333333333333, 0, 2, 0, '2025-11-23 19:11:20', '2025-11-23 19:11:20'),
(169, 5, 'tihamgai', 561, 'Imported from test-quiz.txt', 'A8D42308', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-23 19:11:20', '2025-11-23 19:11:20'),
(170, 7, 'tihamgai1', 561, 'Imported from test-quiz.txt', 'A8D42308', 'INDIVIDUAL', 3, 4, -1, 40, 133.33333333333331, 0, 1, 1, '2025-11-23 19:11:41', '2025-11-23 19:11:41'),
(171, 592, 'tihamgai2', 561, 'Imported from test-quiz.txt', 'A8D42308', 'INDIVIDUAL', 3, 1, 2, 10, 33.33333333333333, 0, 2, 0, '2025-11-23 19:11:41', '2025-11-23 19:11:41'),
(172, 5, 'tihamgai', 561, 'Imported from test-quiz.txt', 'A8D42308', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-23 19:11:41', '2025-11-23 19:11:41'),
(173, 5, 'tihamgai', 561, 'Imported from test-quiz.txt', 'AA5C813E', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 1, 0, '2025-11-23 19:15:17', '2025-11-23 19:15:17'),
(174, 7, 'tihamgai1', 561, 'Imported from test-quiz.txt', 'AA5C813E', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-23 19:15:17', '2025-11-23 19:15:17'),
(175, 592, 'tihamgai2', 561, 'Imported from test-quiz.txt', 'AA5C813E', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-23 19:15:17', '2025-11-23 19:15:17'),
(176, 7, 'tihamgai1', 561, 'Imported from test-quiz.txt', 'AA5C813E', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-23 19:15:48', '2025-11-23 19:15:48'),
(177, 592, 'tihamgai2', 561, 'Imported from test-quiz.txt', 'AA5C813E', 'INDIVIDUAL', 3, 2, 1, 20, 66.66666666666666, 0, 2, 1, '2025-11-23 19:15:48', '2025-11-23 19:15:48'),
(178, 5, 'tihamgai', 561, 'Imported from test-quiz.txt', 'AA5C813E', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-23 19:15:48', '2025-11-23 19:15:48'),
(179, 7, 'tihamgai1', 561, 'Imported from test-quiz.txt', 'AA5C813E', 'INDIVIDUAL', 3, 4, -1, 40, 133.33333333333331, 0, 1, 1, '2025-11-23 19:15:51', '2025-11-23 19:15:51'),
(180, 592, 'tihamgai2', 561, 'Imported from test-quiz.txt', 'AA5C813E', 'INDIVIDUAL', 3, 2, 1, 20, 66.66666666666666, 0, 2, 1, '2025-11-23 19:15:51', '2025-11-23 19:15:51'),
(181, 5, 'tihamgai', 561, 'Imported from test-quiz.txt', 'AA5C813E', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-23 19:15:51', '2025-11-23 19:15:51'),
(182, 7, 'tihamgai1', 561, 'Imported from test-quiz.txt', 'AA5C813E', 'INDIVIDUAL', 3, 4, -1, 40, 133.33333333333331, 0, 1, 1, '2025-11-23 19:16:32', '2025-11-23 19:16:32'),
(183, 592, 'tihamgai2', 561, 'Imported from test-quiz.txt', 'AA5C813E', 'INDIVIDUAL', 3, 2, 1, 20, 66.66666666666666, 0, 2, 1, '2025-11-23 19:16:32', '2025-11-23 19:16:32'),
(184, 5, 'tihamgai', 561, 'Imported from test-quiz.txt', 'AA5C813E', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-23 19:16:32', '2025-11-23 19:16:32'),
(185, 7, 'tihamgai1', 560, 'Imported from test-quiz.txt', '2BB1E754', 'SYNCHRONIZED', 3, 2, 1, 20, 66.66666666666666, 0, 1, 1, '2025-11-23 19:22:23', '2025-11-23 19:22:23'),
(186, 5, 'tihamgai', 560, 'Imported from test-quiz.txt', '2BB1E754', 'SYNCHRONIZED', 3, 2, 1, 20, 66.66666666666666, 0, 2, 1, '2025-11-23 19:22:23', '2025-11-23 19:22:23'),
(187, 592, 'tihamgai2', 560, 'Imported from test-quiz.txt', '2BB1E754', 'SYNCHRONIZED', 3, 2, 1, 20, 66.66666666666666, 0, 3, 1, '2025-11-23 19:22:23', '2025-11-23 19:22:23'),
(188, 5, 'tihamgai', 561, 'Imported from test-quiz.txt', 'BBBE12B4', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-23 21:13:05', '2025-11-23 21:13:05'),
(189, 5, 'tihamgai', 561, 'Imported from test-quiz.txt', '0DB2A4CD', 'SYNCHRONIZED', 3, 2, 1, 20, 66.66666666666666, 0, 1, 1, '2025-11-23 21:26:40', '2025-11-23 21:26:40'),
(190, 5, 'tihamgai', 561, 'Imported from test-quiz.txt', 'C369F8F2', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-23 21:28:00', '2025-11-23 21:28:00'),
(191, 5, 'tihamgai', 562, 'Imported from java-2.txt', 'D8E203A6', 'SYNCHRONIZED', 10, 1, 9, 10, 10, 0, 1, 0, '2025-11-23 21:29:35', '2025-11-23 21:29:35'),
(192, 5, 'tihamgai', 561, 'Imported from test-quiz.txt', '3C569112', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-23 21:30:06', '2025-11-23 21:30:06'),
(193, 5, 'tihamgai', 560, 'Imported from test-quiz.txt', 'B29D8734', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-23 21:38:13', '2025-11-23 21:38:13'),
(194, 5, 'tihamgai', 561, 'Imported from test-quiz.txt', 'BC4205AE', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-23 21:54:44', '2025-11-23 21:54:44'),
(195, 7, 'tihamgai1', 561, 'Imported from test-quiz.txt', 'BC4205AE', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 2, 1, '2025-11-23 21:54:44', '2025-11-23 21:54:44'),
(196, 592, 'tihamgai2', 561, 'Imported from test-quiz.txt', 'BC4205AE', 'SYNCHRONIZED', 3, 2, 1, 20, 66.66666666666666, 0, 3, 1, '2025-11-23 21:54:44', '2025-11-23 21:54:44'),
(197, 5, 'tihamgai', 563, 'toan hoc test', '925D2DEB', 'SYNCHRONIZED', 3, 2, 1, 20, 66.66666666666666, 0, 1, 1, '2025-11-23 21:58:12', '2025-11-23 21:58:12'),
(198, 7, 'tihamgai1', 563, 'toan hoc test', '925D2DEB', 'SYNCHRONIZED', 3, 2, 1, 20, 66.66666666666666, 0, 2, 1, '2025-11-23 21:58:12', '2025-11-23 21:58:12'),
(199, 592, 'tihamgai2', 563, 'toan hoc test', '925D2DEB', 'SYNCHRONIZED', 3, 1, 2, 10, 33.33333333333333, 0, 3, 0, '2025-11-23 21:58:12', '2025-11-23 21:58:12'),
(200, 592, 'tihamgai2', 565, '5 câu Springboot', '3BA981E0', 'INDIVIDUAL', 5, 1, 4, 10, 20, 0, 1, 0, '2025-11-29 03:26:19', '2025-11-29 03:26:19'),
(201, 5, 'admin', 565, '5 câu Springboot', '3BA981E0', 'INDIVIDUAL', 5, 0, 5, 0, 0, 0, 2, 0, '2025-11-29 03:26:19', '2025-11-29 03:26:19'),
(202, NULL, 'tihamgai1', 565, '5 câu Springboot', '3BA981E0', 'INDIVIDUAL', 5, 0, 5, 0, 0, 0, 3, 0, '2025-11-29 03:26:20', '2025-11-29 03:26:20'),
(203, 592, 'tihamgai2', 565, '5 câu Springboot', '3BA981E0', 'INDIVIDUAL', 5, 3, 2, 30, 60, 0, 1, 1, '2025-11-29 03:26:39', '2025-11-29 03:26:39'),
(204, 5, 'admin', 565, '5 câu Springboot', '3BA981E0', 'INDIVIDUAL', 5, 0, 5, 0, 0, 0, 2, 0, '2025-11-29 03:26:39', '2025-11-29 03:26:39'),
(205, NULL, 'tihamgai1', 565, '5 câu Springboot', '3BA981E0', 'INDIVIDUAL', 5, 0, 5, 0, 0, 0, 3, 0, '2025-11-29 03:26:39', '2025-11-29 03:26:39'),
(206, 592, 'tihamgai2', 565, '5 câu Springboot', '3BA981E0', 'INDIVIDUAL', 5, 3, 2, 30, 60, 0, 1, 1, '2025-11-29 03:27:22', '2025-11-29 03:27:22'),
(207, 5, 'admin', 565, '5 câu Springboot', '3BA981E0', 'INDIVIDUAL', 5, 0, 5, 0, 0, 0, 2, 0, '2025-11-29 03:27:22', '2025-11-29 03:27:22'),
(208, NULL, 'tihamgai1', 565, '5 câu Springboot', '3BA981E0', 'INDIVIDUAL', 5, 0, 5, 0, 0, 0, 3, 0, '2025-11-29 03:27:22', '2025-11-29 03:27:22'),
(209, 592, 'tihamgai2', 563, 'toan hoc test', '41EF9F28', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-29 03:29:42', '2025-11-29 03:29:42'),
(210, 5, 'admin', 563, 'toan hoc test', '41EF9F28', 'SYNCHRONIZED', 3, 2, 1, 20, 66.66666666666666, 0, 2, 1, '2025-11-29 03:29:42', '2025-11-29 03:29:42'),
(211, 555, 'user2', 563, 'toan hoc test', '41EF9F28', 'SYNCHRONIZED', 3, 2, 1, 20, 66.66666666666666, 0, 3, 1, '2025-11-29 03:29:42', '2025-11-29 03:29:42'),
(212, 5, 'admin', 563, 'toan hoc test', '146E399B', 'SYNCHRONIZED', 3, 2, 1, 20, 66.66666666666666, 0, 1, 1, '2025-11-29 03:30:40', '2025-11-29 03:30:40'),
(213, 592, 'tihamgai2', 563, 'toan hoc test', '146E399B', 'SYNCHRONIZED', 3, 1, 2, 10, 33.33333333333333, 0, 2, 0, '2025-11-29 03:30:40', '2025-11-29 03:30:40'),
(214, 555, 'user2', 563, 'toan hoc test', '18F929DA', 'SYNCHRONIZED', 3, 2, 1, 20, 66.66666666666666, 0, 1, 1, '2025-11-29 03:36:02', '2025-11-29 03:36:02'),
(215, 5, 'admin', 563, 'toan hoc test', '18F929DA', 'SYNCHRONIZED', 3, 2, 1, 20, 66.66666666666666, 0, 2, 1, '2025-11-29 03:36:02', '2025-11-29 03:36:02'),
(216, 592, 'tihamgai2', 563, 'toan hoc test', '18F929DA', 'SYNCHRONIZED', 3, 1, 2, 10, 33.33333333333333, 0, 3, 0, '2025-11-29 03:36:02', '2025-11-29 03:36:02'),
(217, 5, 'admin', 563, 'toan hoc test', '684041E5', 'INDIVIDUAL', 3, 1, 2, 10, 33.33333333333333, 0, 1, 0, '2025-11-29 03:37:51', '2025-11-29 03:37:51'),
(218, 555, 'user2', 563, 'toan hoc test', '684041E5', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-29 03:37:51', '2025-11-29 03:37:51'),
(219, 592, 'tihamgai2', 563, 'toan hoc test', '684041E5', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 03:37:51', '2025-11-29 03:37:51'),
(220, 5, 'admin', 563, 'toan hoc test', '684041E5', 'INDIVIDUAL', 3, 2, 1, 20, 66.66666666666666, 0, 1, 1, '2025-11-29 03:37:56', '2025-11-29 03:37:56'),
(221, 555, 'user2', 563, 'toan hoc test', '684041E5', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-29 03:37:56', '2025-11-29 03:37:56'),
(222, 592, 'tihamgai2', 563, 'toan hoc test', '684041E5', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 03:37:56', '2025-11-29 03:37:56'),
(223, 5, 'admin', 563, 'toan hoc test', '684041E5', 'INDIVIDUAL', 3, 2, 1, 20, 66.66666666666666, 0, 1, 1, '2025-11-29 03:38:33', '2025-11-29 03:38:33'),
(224, 555, 'user2', 563, 'toan hoc test', '684041E5', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-29 03:38:33', '2025-11-29 03:38:33'),
(225, 592, 'tihamgai2', 563, 'toan hoc test', '684041E5', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 03:38:33', '2025-11-29 03:38:33'),
(226, 555, 'user2', 563, 'toan hoc test', 'D6237520', 'INDIVIDUAL', 3, 1, 2, 10, 33.33333333333333, 0, 1, 0, '2025-11-29 03:40:22', '2025-11-29 03:40:22'),
(227, 592, 'tihamgai2', 563, 'toan hoc test', 'D6237520', 'INDIVIDUAL', 3, 1, 2, 10, 33.33333333333333, 0, 2, 0, '2025-11-29 03:40:22', '2025-11-29 03:40:22'),
(228, 5, 'admin', 563, 'toan hoc test', 'D6237520', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 03:40:22', '2025-11-29 03:40:22'),
(229, 555, 'user2', 563, 'toan hoc test', 'D6237520', 'INDIVIDUAL', 3, 2, 1, 20, 66.66666666666666, 0, 1, 1, '2025-11-29 03:40:30', '2025-11-29 03:40:30'),
(230, 592, 'tihamgai2', 563, 'toan hoc test', 'D6237520', 'INDIVIDUAL', 3, 2, 1, 20, 66.66666666666666, 0, 2, 1, '2025-11-29 03:40:30', '2025-11-29 03:40:30'),
(231, 5, 'admin', 563, 'toan hoc test', 'D6237520', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 03:40:30', '2025-11-29 03:40:30'),
(232, 592, 'tihamgai2', 563, 'toan hoc test', 'D6237520', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-29 03:40:32', '2025-11-29 03:40:32'),
(233, 555, 'user2', 563, 'toan hoc test', 'D6237520', 'INDIVIDUAL', 3, 2, 1, 20, 66.66666666666666, 0, 2, 1, '2025-11-29 03:40:32', '2025-11-29 03:40:32'),
(234, 5, 'admin', 563, 'toan hoc test', 'D6237520', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 03:40:32', '2025-11-29 03:40:32'),
(235, 592, 'tihamgai2', 563, 'toan hoc test', 'D6237520', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-29 03:40:47', '2025-11-29 03:40:47'),
(236, 555, 'user2', 563, 'toan hoc test', 'D6237520', 'INDIVIDUAL', 3, 2, 1, 20, 66.66666666666666, 0, 2, 1, '2025-11-29 03:40:47', '2025-11-29 03:40:47'),
(237, 5, 'admin', 563, 'toan hoc test', 'D6237520', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 03:40:47', '2025-11-29 03:40:47'),
(238, 555, 'user2', 563, 'toan hoc test', '9B7C066A', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 1, 0, '2025-11-29 03:48:01', '2025-11-29 03:48:01'),
(239, 5, 'admin', 563, 'toan hoc test', '9B7C066A', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-29 03:48:01', '2025-11-29 03:48:01'),
(240, 592, 'tihamgai2', 563, 'toan hoc test', '9B7C066A', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 03:48:01', '2025-11-29 03:48:01'),
(241, 5, 'admin', 563, 'toan hoc test', '9B7C066A', 'INDIVIDUAL', 3, 1, 2, 10, 33.33333333333333, 0, 1, 0, '2025-11-29 03:48:27', '2025-11-29 03:48:27'),
(242, 555, 'user2', 563, 'toan hoc test', '9B7C066A', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-29 03:48:28', '2025-11-29 03:48:28'),
(243, 592, 'tihamgai2', 563, 'toan hoc test', '9B7C066A', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 03:48:28', '2025-11-29 03:48:28'),
(244, 5, 'admin', 563, 'toan hoc test', '9B7C066A', 'INDIVIDUAL', 3, 1, 2, 10, 33.33333333333333, 0, 1, 0, '2025-11-29 03:48:33', '2025-11-29 03:48:33'),
(245, 555, 'user2', 563, 'toan hoc test', '9B7C066A', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-29 03:48:33', '2025-11-29 03:48:33'),
(246, 592, 'tihamgai2', 563, 'toan hoc test', '9B7C066A', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 03:48:33', '2025-11-29 03:48:33'),
(247, 5, 'admin', 563, 'toan hoc test', '9B7C066A', 'INDIVIDUAL', 3, 1, 2, 10, 33.33333333333333, 0, 1, 0, '2025-11-29 03:48:43', '2025-11-29 03:48:43'),
(248, 555, 'user2', 563, 'toan hoc test', '9B7C066A', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-29 03:48:43', '2025-11-29 03:48:43'),
(249, 592, 'tihamgai2', 563, 'toan hoc test', '9B7C066A', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 03:48:43', '2025-11-29 03:48:43'),
(250, 5, 'admin', 563, 'toan hoc test', '9B7C066A', 'INDIVIDUAL', 3, 2, 1, 20, 66.66666666666666, 0, 1, 1, '2025-11-29 03:48:56', '2025-11-29 03:48:56'),
(251, 555, 'user2', 563, 'toan hoc test', '9B7C066A', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-29 03:48:56', '2025-11-29 03:48:56'),
(252, 592, 'tihamgai2', 563, 'toan hoc test', '9B7C066A', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 03:48:56', '2025-11-29 03:48:56'),
(253, 5, 'admin', 563, 'toan hoc test', '9B7C066A', 'INDIVIDUAL', 3, 2, 1, 20, 66.66666666666666, 0, 1, 1, '2025-11-29 03:49:25', '2025-11-29 03:49:25'),
(254, 555, 'user2', 563, 'toan hoc test', '9B7C066A', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-29 03:49:25', '2025-11-29 03:49:25'),
(255, 592, 'tihamgai2', 563, 'toan hoc test', '9B7C066A', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 03:49:25', '2025-11-29 03:49:25'),
(256, 592, 'tihamgai2', 563, 'toan hoc test', 'A0B343C0', 'INDIVIDUAL', 3, 1, 2, 10, 33.33333333333333, 0, 1, 0, '2025-11-29 03:51:13', '2025-11-29 03:51:13'),
(257, 555, 'user2', 563, 'toan hoc test', 'A0B343C0', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-29 03:51:13', '2025-11-29 03:51:13'),
(258, 5, 'admin', 563, 'toan hoc test', 'A0B343C0', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 03:51:13', '2025-11-29 03:51:13'),
(259, 592, 'tihamgai2', 563, 'toan hoc test', 'A0B343C0', 'INDIVIDUAL', 3, 1, 2, 10, 33.33333333333333, 0, 1, 0, '2025-11-29 03:51:22', '2025-11-29 03:51:22'),
(260, 555, 'user2', 563, 'toan hoc test', 'A0B343C0', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-29 03:51:22', '2025-11-29 03:51:22'),
(261, 5, 'admin', 563, 'toan hoc test', 'A0B343C0', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 03:51:22', '2025-11-29 03:51:22'),
(262, 592, 'tihamgai2', 563, 'toan hoc test', 'A0B343C0', 'INDIVIDUAL', 3, 1, 2, 10, 33.33333333333333, 0, 1, 0, '2025-11-29 03:51:46', '2025-11-29 03:51:46'),
(263, 555, 'user2', 563, 'toan hoc test', 'A0B343C0', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-29 03:51:46', '2025-11-29 03:51:46'),
(264, 5, 'admin', 563, 'toan hoc test', 'A0B343C0', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 03:51:46', '2025-11-29 03:51:46'),
(265, 592, 'tihamgai2', 563, 'toan hoc test', 'A0B343C0', 'INDIVIDUAL', 3, 1, 2, 10, 33.33333333333333, 0, 1, 0, '2025-11-29 03:51:57', '2025-11-29 03:51:57'),
(266, 555, 'user2', 563, 'toan hoc test', 'A0B343C0', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-29 03:51:57', '2025-11-29 03:51:57'),
(267, 5, 'admin', 563, 'toan hoc test', 'A0B343C0', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 03:51:57', '2025-11-29 03:51:57'),
(268, 555, 'user2', 563, 'toan hoc test', '60ECBE71', 'SYNCHRONIZED', 3, 2, 1, 20, 66.66666666666666, 0, 1, 1, '2025-11-29 03:54:22', '2025-11-29 03:54:22'),
(269, 5, 'admin', 563, 'toan hoc test', '60ECBE71', 'SYNCHRONIZED', 3, 1, 2, 10, 33.33333333333333, 0, 2, 0, '2025-11-29 03:54:22', '2025-11-29 03:54:22'),
(270, 592, 'tihamgai2', 563, 'toan hoc test', '60ECBE71', 'SYNCHRONIZED', 3, 1, 2, 10, 33.33333333333333, 0, 3, 0, '2025-11-29 03:54:22', '2025-11-29 03:54:22'),
(271, 555, 'user2', 563, 'toan hoc test', 'E8450AC3', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-29 03:58:18', '2025-11-29 03:58:18'),
(272, 592, 'tihamgai2', 563, 'toan hoc test', 'E8450AC3', 'SYNCHRONIZED', 3, 2, 1, 20, 66.66666666666666, 0, 2, 1, '2025-11-29 03:58:18', '2025-11-29 03:58:18'),
(273, 5, 'admin', 563, 'toan hoc test', 'E8450AC3', 'SYNCHRONIZED', 3, 2, 1, 20, 66.66666666666666, 0, 3, 1, '2025-11-29 03:58:18', '2025-11-29 03:58:18'),
(274, 555, 'user2', 12, 'Imported from test-quiz.txt', '8244C110', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 1, 0, '2025-11-29 03:59:12', '2025-11-29 03:59:12'),
(275, 5, 'admin', 12, 'Imported from test-quiz.txt', '8244C110', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-29 03:59:12', '2025-11-29 03:59:12'),
(276, 592, 'tihamgai2', 12, 'Imported from test-quiz.txt', '8244C110', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 03:59:12', '2025-11-29 03:59:12'),
(277, 555, 'user2', 12, 'Imported from test-quiz.txt', '8244C110', 'INDIVIDUAL', 3, 2, 1, 20, 66.66666666666666, 0, 1, 1, '2025-11-29 03:59:20', '2025-11-29 03:59:20'),
(278, 5, 'admin', 12, 'Imported from test-quiz.txt', '8244C110', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-29 03:59:20', '2025-11-29 03:59:20'),
(279, 592, 'tihamgai2', 12, 'Imported from test-quiz.txt', '8244C110', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 03:59:20', '2025-11-29 03:59:20'),
(280, 555, 'user2', 12, 'Imported from test-quiz.txt', '8244C110', 'INDIVIDUAL', 3, 2, 1, 20, 66.66666666666666, 0, 1, 1, '2025-11-29 03:59:24', '2025-11-29 03:59:24'),
(281, 5, 'admin', 12, 'Imported from test-quiz.txt', '8244C110', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-29 03:59:24', '2025-11-29 03:59:24'),
(282, 592, 'tihamgai2', 12, 'Imported from test-quiz.txt', '8244C110', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 03:59:24', '2025-11-29 03:59:24'),
(283, 555, 'user2', 12, 'Imported from test-quiz.txt', '8244C110', 'INDIVIDUAL', 3, 2, 1, 20, 66.66666666666666, 0, 1, 1, '2025-11-29 03:59:26', '2025-11-29 03:59:26'),
(284, 5, 'admin', 12, 'Imported from test-quiz.txt', '8244C110', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-29 03:59:26', '2025-11-29 03:59:26'),
(285, 592, 'tihamgai2', 12, 'Imported from test-quiz.txt', '8244C110', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 03:59:26', '2025-11-29 03:59:26'),
(286, 555, 'user2', 12, 'Imported from test-quiz.txt', '8244C110', 'INDIVIDUAL', 3, 2, 1, 20, 66.66666666666666, 0, 1, 1, '2025-11-29 03:59:27', '2025-11-29 03:59:27'),
(287, 5, 'admin', 12, 'Imported from test-quiz.txt', '8244C110', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-29 03:59:27', '2025-11-29 03:59:27'),
(288, 592, 'tihamgai2', 12, 'Imported from test-quiz.txt', '8244C110', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 03:59:27', '2025-11-29 03:59:27'),
(289, 555, 'user2', 12, 'Imported from test-quiz.txt', '8244C110', 'INDIVIDUAL', 3, 2, 1, 20, 66.66666666666666, 0, 1, 1, '2025-11-29 04:01:37', '2025-11-29 04:01:37'),
(290, 5, 'admin', 12, 'Imported from test-quiz.txt', '8244C110', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-29 04:01:37', '2025-11-29 04:01:37'),
(291, 592, 'tihamgai2', 12, 'Imported from test-quiz.txt', '8244C110', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 04:01:37', '2025-11-29 04:01:37'),
(292, 592, 'tihamgai2', 563, 'toan hoc test', 'A9910D95', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 1, 0, '2025-11-29 04:03:39', '2025-11-29 04:03:39'),
(293, 592, 'tihamgai2', 563, 'toan hoc test', 'A9910D95', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 1, 0, '2025-11-29 04:03:39', '2025-11-29 04:03:39'),
(294, 5, 'admin', 563, 'toan hoc test', 'BE3F7CF1', 'INDIVIDUAL', 3, 2, 1, 20, 66.66666666666666, 0, 1, 1, '2025-11-29 04:04:53', '2025-11-29 04:04:53'),
(295, 592, 'tihamgai2', 563, 'toan hoc test', 'BE3F7CF1', 'INDIVIDUAL', 3, 1, 2, 10, 33.33333333333333, 0, 2, 0, '2025-11-29 04:04:53', '2025-11-29 04:04:53'),
(296, 555, 'user2', 563, 'toan hoc test', 'BE3F7CF1', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 04:04:53', '2025-11-29 04:04:53'),
(297, 5, 'admin', 563, 'toan hoc test', 'BE3F7CF1', 'INDIVIDUAL', 3, 2, 1, 20, 66.66666666666666, 0, 1, 1, '2025-11-29 04:04:57', '2025-11-29 04:04:57'),
(298, 592, 'tihamgai2', 563, 'toan hoc test', 'BE3F7CF1', 'INDIVIDUAL', 3, 1, 2, 10, 33.33333333333333, 0, 2, 0, '2025-11-29 04:04:57', '2025-11-29 04:04:57'),
(299, 555, 'user2', 563, 'toan hoc test', 'BE3F7CF1', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 04:04:57', '2025-11-29 04:04:57'),
(300, 555, 'user2', 563, 'toan hoc test', '42454F38', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-29 04:07:55', '2025-11-29 04:07:55'),
(301, 5, 'admin', 563, 'toan hoc test', '42454F38', 'INDIVIDUAL', 3, 2, 1, 20, 66.66666666666666, 0, 2, 1, '2025-11-29 04:07:55', '2025-11-29 04:07:55'),
(302, 592, 'tihamgai2', 563, 'toan hoc test', '42454F38', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 04:07:55', '2025-11-29 04:07:55'),
(303, 555, 'user2', 563, 'toan hoc test', '42454F38', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-29 04:07:59', '2025-11-29 04:07:59'),
(304, 5, 'admin', 563, 'toan hoc test', '42454F38', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 2, 1, '2025-11-29 04:07:59', '2025-11-29 04:07:59'),
(305, 592, 'tihamgai2', 563, 'toan hoc test', '42454F38', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 04:07:59', '2025-11-29 04:07:59'),
(306, 555, 'user2', 563, 'toan hoc test', '42454F38', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-29 04:08:01', '2025-11-29 04:08:01'),
(307, 5, 'admin', 563, 'toan hoc test', '42454F38', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 2, 1, '2025-11-29 04:08:01', '2025-11-29 04:08:01'),
(308, 592, 'tihamgai2', 563, 'toan hoc test', '42454F38', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 04:08:01', '2025-11-29 04:08:01'),
(309, 555, 'user2', 563, 'toan hoc test', '42454F38', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-29 04:08:01', '2025-11-29 04:08:01'),
(310, 5, 'admin', 563, 'toan hoc test', '42454F38', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 2, 1, '2025-11-29 04:08:01', '2025-11-29 04:08:01'),
(311, 592, 'tihamgai2', 563, 'toan hoc test', '42454F38', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 04:08:01', '2025-11-29 04:08:01'),
(312, 555, 'user2', 563, 'toan hoc test', '42454F38', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-29 04:08:01', '2025-11-29 04:08:01'),
(313, 5, 'admin', 563, 'toan hoc test', '42454F38', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 2, 1, '2025-11-29 04:08:01', '2025-11-29 04:08:01'),
(314, 592, 'tihamgai2', 563, 'toan hoc test', '42454F38', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 04:08:01', '2025-11-29 04:08:01'),
(315, 555, 'user2', 563, 'toan hoc test', '42454F38', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-29 04:08:01', '2025-11-29 04:08:01'),
(316, 5, 'admin', 563, 'toan hoc test', '42454F38', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 2, 1, '2025-11-29 04:08:01', '2025-11-29 04:08:01'),
(317, 592, 'tihamgai2', 563, 'toan hoc test', '42454F38', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 04:08:01', '2025-11-29 04:08:01'),
(318, 555, 'user2', 563, 'toan hoc test', '42454F38', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-29 04:08:01', '2025-11-29 04:08:01'),
(319, 5, 'admin', 563, 'toan hoc test', '42454F38', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 2, 1, '2025-11-29 04:08:01', '2025-11-29 04:08:01'),
(320, 592, 'tihamgai2', 563, 'toan hoc test', '42454F38', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 04:08:01', '2025-11-29 04:08:01'),
(321, 555, 'user2', 563, 'toan hoc test', '42454F38', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-29 04:08:06', '2025-11-29 04:08:06'),
(322, 5, 'admin', 563, 'toan hoc test', '42454F38', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 2, 1, '2025-11-29 04:08:06', '2025-11-29 04:08:06'),
(323, 592, 'tihamgai2', 563, 'toan hoc test', '42454F38', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 04:08:06', '2025-11-29 04:08:06'),
(324, 555, 'user2', 563, 'toan hoc test', '42454F38', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-29 04:08:06', '2025-11-29 04:08:06');
INSERT INTO `quiz_history` (`id`, `user_id`, `username`, `quiz_id`, `quiz_name`, `room_id`, `quiz_mode`, `total_questions`, `correct_answers`, `wrong_answers`, `score`, `accuracy`, `time_taken`, `rank`, `is_passed`, `finished_at`, `created_at`) VALUES
(325, 5, 'admin', 563, 'toan hoc test', '42454F38', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 2, 1, '2025-11-29 04:08:06', '2025-11-29 04:08:06'),
(326, 592, 'tihamgai2', 563, 'toan hoc test', '42454F38', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 04:08:06', '2025-11-29 04:08:06'),
(327, 555, 'user2', 563, 'toan hoc test', '42454F38', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-29 04:08:06', '2025-11-29 04:08:06'),
(328, 5, 'admin', 563, 'toan hoc test', '42454F38', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 2, 1, '2025-11-29 04:08:06', '2025-11-29 04:08:06'),
(329, 592, 'tihamgai2', 563, 'toan hoc test', '42454F38', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 04:08:06', '2025-11-29 04:08:06'),
(330, 592, 'tihamgai2', 563, 'toan hoc test', 'C6DFAAC9', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-29 04:09:12', '2025-11-29 04:09:12'),
(331, 5, 'admin', 563, 'toan hoc test', 'C6DFAAC9', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 2, 1, '2025-11-29 04:09:12', '2025-11-29 04:09:12'),
(332, 555, 'user2', 563, 'toan hoc test', 'C6DFAAC9', 'SYNCHRONIZED', 3, 2, 1, 20, 66.66666666666666, 0, 3, 1, '2025-11-29 04:09:12', '2025-11-29 04:09:12'),
(333, 5, 'admin', 563, 'toan hoc test', '218F9479', 'SYNCHRONIZED', 3, 1, 2, 10, 33.33333333333333, 0, 1, 0, '2025-11-29 09:15:14', '2025-11-29 09:15:14'),
(334, 5, 'admin', 563, 'toan hoc test', '9A24A331', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-29 10:57:49', '2025-11-29 10:57:49'),
(335, 7, 'user1', 563, 'toan hoc test', '9A24A331', 'SYNCHRONIZED', 3, 3, 0, 30, 100, 0, 2, 1, '2025-11-29 10:57:49', '2025-11-29 10:57:49'),
(336, 555, 'user2', 563, 'toan hoc test', '9A24A331', 'SYNCHRONIZED', 3, 2, 1, 20, 66.66666666666666, 0, 3, 1, '2025-11-29 10:57:49', '2025-11-29 10:57:49'),
(337, 7, 'user1', 563, 'toan hoc test', '07FA8386', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-29 10:59:00', '2025-11-29 10:59:00'),
(338, 555, 'user2', 563, 'toan hoc test', '07FA8386', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-29 10:59:00', '2025-11-29 10:59:00'),
(339, 5, 'admin', 563, 'toan hoc test', '07FA8386', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 10:59:00', '2025-11-29 10:59:00'),
(340, 7, 'user1', 563, 'toan hoc test', '07FA8386', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-29 10:59:03', '2025-11-29 10:59:03'),
(341, 555, 'user2', 563, 'toan hoc test', '07FA8386', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-29 10:59:03', '2025-11-29 10:59:03'),
(342, 5, 'admin', 563, 'toan hoc test', '07FA8386', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 10:59:03', '2025-11-29 10:59:03'),
(343, 7, 'user1', 563, 'toan hoc test', '07FA8386', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-29 10:59:07', '2025-11-29 10:59:07'),
(344, 555, 'user2', 563, 'toan hoc test', '07FA8386', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-29 10:59:07', '2025-11-29 10:59:07'),
(345, 5, 'admin', 563, 'toan hoc test', '07FA8386', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 10:59:07', '2025-11-29 10:59:07'),
(346, 7, 'user1', 12, 'Imported from test-quiz.txt', '5E78C100', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 1, 0, '2025-11-29 11:00:18', '2025-11-29 11:00:18'),
(347, 555, 'user2', 12, 'Imported from test-quiz.txt', '5E78C100', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-29 11:00:18', '2025-11-29 11:00:18'),
(348, 5, 'admin', 12, 'Imported from test-quiz.txt', '5E78C100', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 11:00:18', '2025-11-29 11:00:18'),
(349, 7, 'user1', 12, 'Imported from test-quiz.txt', '5E78C100', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 1, 0, '2025-11-29 11:00:18', '2025-11-29 11:00:18'),
(350, 555, 'user2', 12, 'Imported from test-quiz.txt', '5E78C100', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-29 11:00:18', '2025-11-29 11:00:18'),
(351, 5, 'admin', 12, 'Imported from test-quiz.txt', '5E78C100', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 11:00:18', '2025-11-29 11:00:18'),
(352, 7, 'user1', 12, 'Imported from test-quiz.txt', '5E78C100', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 1, 0, '2025-11-29 11:01:33', '2025-11-29 11:01:33'),
(353, 5, 'admin', 12, 'Imported from test-quiz.txt', '5E78C100', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 2, 0, '2025-11-29 11:01:33', '2025-11-29 11:01:33'),
(354, 7, 'user1', 12, 'Imported from test-quiz.txt', '0CB7F4BD', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-29 11:03:04', '2025-11-29 11:03:04'),
(355, 555, 'user2', 12, 'Imported from test-quiz.txt', '0CB7F4BD', 'INDIVIDUAL', 3, 2, 1, 20, 66.66666666666666, 0, 2, 1, '2025-11-29 11:03:04', '2025-11-29 11:03:04'),
(356, 5, 'admin', 12, 'Imported from test-quiz.txt', '0CB7F4BD', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 11:03:04', '2025-11-29 11:03:04'),
(357, 7, 'user1', 12, 'Imported from test-quiz.txt', '0CB7F4BD', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-29 11:03:08', '2025-11-29 11:03:08'),
(358, 555, 'user2', 12, 'Imported from test-quiz.txt', '0CB7F4BD', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 2, 1, '2025-11-29 11:03:08', '2025-11-29 11:03:08'),
(359, 5, 'admin', 12, 'Imported from test-quiz.txt', '0CB7F4BD', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 11:03:08', '2025-11-29 11:03:08'),
(360, 7, 'user1', 12, 'Imported from test-quiz.txt', '0CB7F4BD', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 1, 1, '2025-11-29 11:03:13', '2025-11-29 11:03:13'),
(361, 555, 'user2', 12, 'Imported from test-quiz.txt', '0CB7F4BD', 'INDIVIDUAL', 3, 3, 0, 30, 100, 0, 2, 1, '2025-11-29 11:03:13', '2025-11-29 11:03:13'),
(362, 5, 'admin', 12, 'Imported from test-quiz.txt', '0CB7F4BD', 'INDIVIDUAL', 3, 0, 3, 0, 0, 0, 3, 0, '2025-11-29 11:03:13', '2025-11-29 11:03:13');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `quiz_questions`
--

CREATE TABLE `quiz_questions` (
  `quiz_id` bigint(20) NOT NULL,
  `questions_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `role`
--

CREATE TABLE `role` (
  `id` bigint(20) NOT NULL,
  `rolename` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `role`
--

INSERT INTO `role` (`id`, `rolename`) VALUES
(1, 'ROLE_USER'),
(2, 'ROLE_ADMIN');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `study_session`
--

CREATE TABLE `study_session` (
  `id` bigint(20) NOT NULL,
  `activity_type` varchar(255) DEFAULT NULL,
  `completed_at` datetime(6) NOT NULL,
  `quiz_id` bigint(20) DEFAULT NULL,
  `quiz_name` varchar(255) NOT NULL,
  `score` int(11) NOT NULL,
  `total_questions` int(11) NOT NULL,
  `username` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `study_sets`
--

CREATE TABLE `study_sets` (
  `id` bigint(20) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `view_count` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `category` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `study_sets`
--

INSERT INTO `study_sets` (`id`, `title`, `description`, `user_id`, `view_count`, `created_at`, `updated_at`, `category`) VALUES
(6, 'test', NULL, NULL, 0, '2025-10-26 15:11:39', '2025-11-28 18:06:48', NULL),
(7, 'Imported from file.txt', '', NULL, 0, '2025-10-28 06:41:06', '2025-10-28 06:41:06', NULL),
(8, 'Imported from file.txt111', '1', NULL, 0, '2025-11-05 16:40:22', '2025-11-23 13:32:32', NULL),
(9, 'Imported from file.txt', '', NULL, 0, '2025-11-08 16:42:56', '2025-11-08 16:42:56', NULL),
(10, 'Imported from file.txt', '', NULL, 0, '2025-11-29 04:05:47', '2025-11-29 04:05:47', NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `system_settings`
--

CREATE TABLE `system_settings` (
  `id` bigint(20) NOT NULL,
  `category` varchar(255) DEFAULT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `setting_key` varchar(255) NOT NULL,
  `setting_type` varchar(255) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `setting_value` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `app_user`
--
ALTER TABLE `app_user`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `app_user_roles`
--
ALTER TABLE `app_user_roles`
  ADD KEY `FK23e7b5jyl3ql41rk3566gywdd` (`roles_id`),
  ADD KEY `FKkwxexnudtp5gmt82j0qtytnoe` (`app_user_id`);

--
-- Chỉ mục cho bảng `flashcards`
--
ALTER TABLE `flashcards`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_study_set` (`study_set_id`),
  ADD KEY `idx_position` (`position`);

--
-- Chỉ mục cho bảng `folder`
--
ALTER TABLE `folder`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `question`
--
ALTER TABLE `question`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `quiz`
--
ALTER TABLE `quiz`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `quiz_history`
--
ALTER TABLE `quiz_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_username` (`username`),
  ADD KEY `idx_quiz_id` (`quiz_id`),
  ADD KEY `idx_finished_at` (`finished_at`),
  ADD KEY `idx_user_quiz` (`username`,`quiz_id`);

--
-- Chỉ mục cho bảng `quiz_questions`
--
ALTER TABLE `quiz_questions`
  ADD UNIQUE KEY `UK_pfk49sobo174wlj8wb6c8082k` (`questions_id`),
  ADD KEY `FKcgp9e1c6ww3t383aui4w8feae` (`quiz_id`);

--
-- Chỉ mục cho bảng `role`
--
ALTER TABLE `role`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `study_session`
--
ALTER TABLE `study_session`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `study_sets`
--
ALTER TABLE `study_sets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `idx_created_at` (`created_at`),
  ADD KEY `idx_view_count` (`view_count`);

--
-- Chỉ mục cho bảng `system_settings`
--
ALTER TABLE `system_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UK_nm18l4pyovtvd8y3b3x0l2y64` (`setting_key`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `flashcards`
--
ALTER TABLE `flashcards`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=93;

--
-- AUTO_INCREMENT cho bảng `folder`
--
ALTER TABLE `folder`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `question`
--
ALTER TABLE `question`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=609;

--
-- AUTO_INCREMENT cho bảng `quiz`
--
ALTER TABLE `quiz`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=567;

--
-- AUTO_INCREMENT cho bảng `quiz_history`
--
ALTER TABLE `quiz_history`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=363;

--
-- AUTO_INCREMENT cho bảng `study_session`
--
ALTER TABLE `study_session`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `study_sets`
--
ALTER TABLE `study_sets`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT cho bảng `system_settings`
--
ALTER TABLE `system_settings`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `app_user_roles`
--
ALTER TABLE `app_user_roles`
  ADD CONSTRAINT `FK23e7b5jyl3ql41rk3566gywdd` FOREIGN KEY (`roles_id`) REFERENCES `role` (`id`),
  ADD CONSTRAINT `FKkwxexnudtp5gmt82j0qtytnoe` FOREIGN KEY (`app_user_id`) REFERENCES `app_user` (`id`);

--
-- Các ràng buộc cho bảng `flashcards`
--
ALTER TABLE `flashcards`
  ADD CONSTRAINT `flashcards_ibfk_1` FOREIGN KEY (`study_set_id`) REFERENCES `study_sets` (`id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `quiz_questions`
--
ALTER TABLE `quiz_questions`
  ADD CONSTRAINT `FKcgp9e1c6ww3t383aui4w8feae` FOREIGN KEY (`quiz_id`) REFERENCES `quiz` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `FKpmfvwer12y1nrjc0efm04dq16` FOREIGN KEY (`questions_id`) REFERENCES `question` (`id`);

--
-- Các ràng buộc cho bảng `study_sets`
--
ALTER TABLE `study_sets`
  ADD CONSTRAINT `study_sets_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `app_user` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
