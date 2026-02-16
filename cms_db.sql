
SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";




DROP TABLE IF EXISTS `categories`;
CREATE TABLE IF NOT EXISTS `categories` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `color_code` varchar(7) DEFAULT '#CCCCCC',
  `priority` int DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;



INSERT INTO `categories` (`id`, `name`, `description`, `color_code`, `priority`, `created_at`) VALUES
(1, 'Classmate', 'Peers from my regular degree classes', '#007BFF', 5, '2026-01-11 12:37:22'),
(2, 'Lab Partner', 'Assigned partners for laboratory experiments', '#28A745', 4, '2026-01-11 12:37:22'),
(3, 'Professor', 'Academic instructors and faculty members', '#DC3545', 2, '2026-01-11 12:37:22'),
(4, 'Thesis Group', 'Teammates for final year capstone project', '#6F42C1', 1, '2026-01-11 12:37:22'),
(5, 'Badminton Club', 'Members of the university sports club', '#FD7E14', 8, '2026-01-11 12:37:22'),
(6, 'Roommate', 'Dormitory or apartment housemates', '#FFC107', 3, '2026-01-11 12:37:22'),
(7, 'High School Friend', 'Friends from hometown/previous school', '#20C997', 9, '2026-01-11 12:37:22'),
(8, 'Student Council', 'Elected student government officials', '#FFD700', 6, '2026-01-11 12:37:22'),
(9, 'Internship Peer', 'Colleagues from summer internship program', '#6C757D', 7, '2026-01-11 12:37:22'),
(10, 'Tutor', 'Private tutors or academic assistants', '#17A2B8', 5, '2026-01-11 12:37:22');


DROP TABLE IF EXISTS `contacts`;
CREATE TABLE IF NOT EXISTS `contacts` (
  `id` int NOT NULL AUTO_INCREMENT,
  `category_id` int DEFAULT NULL,
  `name` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `student_id_number` varchar(20) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `category_id` (`category_id`)
) ENGINE=MyISAM AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;



INSERT INTO `contacts` (`id`, `category_id`, `name`, `phone`, `email`, `student_id_number`, `created_at`) VALUES
(12, 3, 'test', '312412', '1@GMAIL.COM', '5125', '2026-01-11 12:51:04'),
(3, 2, 'Charlie Brown', '09191234567', 'charlie@school.edu', '2023-0003', '2026-01-11 05:03:04'),
(4, 3, 'Dr. Smith', '09201234567', 'd.smith@school.edu', 'FAC-001', '2026-01-11 05:03:04'),
(5, 4, 'Eve Davis', '09211234567', 'eve@school.edu', '2023-0004', '2026-01-11 05:03:04'),
(6, 4, 'Frank Miller', '09221234567', 'frank@school.edu', '2023-0005', '2026-01-11 05:03:04'),
(7, 5, 'Grace Ho', '09231234567', 'grace@school.edu', '2023-0006', '2026-01-11 05:03:04'),
(8, 6, 'Hank Green', '09241234567', 'hank@school.edu', '2023-0007', '2026-01-11 05:03:04'),
(9, 8, 'Ivy Collins', '09251234567', 'ivy@school.edu', '2023-0008', '2026-01-11 05:03:04'),
(10, 9, 'Jack Daniels', '09261234567', 'jack@school.edu', '2023-0009', '2026-01-11 05:03:04');






DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `email` varchar(150) NOT NULL,
  `first_name` varchar(100) DEFAULT NULL,
  `last_name` varchar(100) DEFAULT NULL,
  `role` varchar(50) DEFAULT 'student',
  `status` varchar(20) DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=MyISAM AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;



INSERT INTO `users` (`id`, `username`, `password`, `email`, `first_name`, `last_name`, `role`, `status`, `created_at`, `updated_at`) VALUES
(20, 'guest_user', 'guestpass', 'visitor@guest.com', 'Guest', 'Visitor', 'student', 'active', '2026-01-11 05:08:26', '2026-01-11 12:35:55'),
(19, 'it_support', 'fixmywifi', 'helpdesk@tech.com', 'Maurice', 'Moss', 'student', 'active', '2026-01-11 05:08:26', '2026-01-11 12:35:55'),
(17, 'gym_monitor', 'fitcheck', 'coach.rocky@school.edu', 'Rocky', 'Balboa', 'student', 'active', '2026-01-11 05:08:26', '2026-01-11 12:35:55'),
(18, 'cafeteria_staff', 'yumyumfood', 'chef.gordon@kitchen.com', 'Gordon', 'Ramsay', 'student', 'active', '2026-01-11 05:08:26', '2026-01-11 12:35:55'),
(16, 'library_admin', 'booksarelife', 'lib.manager@school.edu', 'Marian', 'Paroo', 'student', 'active', '2026-01-11 05:08:26', '2026-01-11 12:35:55'),
(14, 'hacker_wannabe', 'qwerty', 'neo@matrix.net', 'Thomas', 'Anderson', 'student', 'active', '2026-01-11 05:08:26', '2026-01-11 12:35:55'),
(15, 'class_president', 'president2026', 'prez.sarah@student.edu', 'Sarah', 'Connor', 'student', 'active', '2026-01-11 05:08:26', '2026-01-11 12:35:55'),
(13, 'student_bob', 'bobisthebest', 'bob.builder@student.edu', 'Bob', 'Builder', 'student', 'active', '2026-01-11 05:08:26', '2026-01-11 12:35:55'),
(11, 'superuser', 'admin123', 'admin@system.com', 'System', 'Admin', 'student', 'active', '2026-01-11 05:08:26', '2026-01-11 12:35:55'),
(12, 'teacher_alice', 'iloveteaching', 'alice.t@school.edu', 'Alice', 'Thompson', 'student', 'active', '2026-01-11 05:08:26', '2026-01-11 12:35:55');
COMMIT;

