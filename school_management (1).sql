-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 02, 2026 at 04:50 PM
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
-- Database: `school_management`
--

-- --------------------------------------------------------

--
-- Table structure for table `attendance`
--

CREATE TABLE `attendance` (
  `Attendance_ID` int(11) NOT NULL,
  `Attendance_date` datetime NOT NULL,
  `Status` enum('Present','Absent') NOT NULL,
  `Student_ID` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `attendance`
--

INSERT INTO `attendance` (`Attendance_ID`, `Attendance_date`, `Status`, `Student_ID`) VALUES
(1, '2026-11-02 08:00:00', 'Present', 101),
(2, '2026-11-02 08:00:00', 'Absent', 102),
(3, '2026-11-02 08:00:00', 'Present', 103),
(4, '2026-11-02 08:00:00', 'Absent', 104),
(5, '2026-11-02 08:00:00', 'Present', 105),
(6, '2026-11-02 08:00:00', 'Present', 107),
(7, '2026-11-02 08:00:00', 'Present', 108),
(8, '2026-11-02 08:00:00', 'Absent', 109),
(9, '2026-11-02 08:00:00', 'Present', 110),
(10, '2026-11-03 08:00:00', 'Present', 101),
(11, '2026-11-03 08:00:00', 'Present', 102),
(12, '2026-11-03 08:00:00', 'Absent', 104);

--
-- Triggers `attendance`
--
DELIMITER $$
CREATE TRIGGER `check_student_status` BEFORE INSERT ON `attendance` FOR EACH ROW BEGIN
    DECLARE student_status VARCHAR(20);

    SELECT Status
    INTO student_status
    FROM Student
    WHERE Student_ID = NEW.Student_ID;

    IF student_status = 'Inactive' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Inactive students cannot have attendance records';
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `class`
--

CREATE TABLE `class` (
  `Class_ID` int(7) NOT NULL,
  `Class_name` varchar(150) NOT NULL,
  `Academic_year` int(4) NOT NULL,
  `Section` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `class`
--

INSERT INTO `class` (`Class_ID`, `Class_name`, `Academic_year`, `Section`) VALUES
(1, 'Class 8', 2026, '1'),
(2, 'Class 9', 2026, '1'),
(3, 'Class 10', 2026, '1'),
(4, 'Class 10', 2026, '2');

-- --------------------------------------------------------

--
-- Table structure for table `class_subject`
--

CREATE TABLE `class_subject` (
  `Class_ID` int(11) NOT NULL,
  `Subject_ID` int(11) NOT NULL,
  `Teacher_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `class_subject`
--

INSERT INTO `class_subject` (`Class_ID`, `Subject_ID`, `Teacher_ID`) VALUES
(1, 1, 1),
(2, 1, 1),
(3, 1, 1),
(4, 1, 1),
(2, 2, 2),
(4, 2, 2),
(1, 3, 3),
(2, 3, 3),
(1, 4, 4),
(3, 4, 4),
(3, 2, 5);

-- --------------------------------------------------------

--
-- Table structure for table `examination`
--

CREATE TABLE `examination` (
  `Exam_ID` int(11) NOT NULL,
  `Exam_name` varchar(150) NOT NULL,
  `Exam_date` datetime NOT NULL,
  `Total_marks` decimal(5,2) NOT NULL,
  `Academic_term` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `examination`
--

INSERT INTO `examination` (`Exam_ID`, `Exam_name`, `Exam_date`, `Total_marks`, `Academic_term`) VALUES
(1, 'Mid-Term Exam', '2026-06-10 09:00:00', 100.00, 'Term 1'),
(2, 'Final Exam', '2026-11-20 09:00:00', 100.00, 'Term 2');

--
-- Triggers `examination`
--
DELIMITER $$
CREATE TRIGGER `trg_exam_delete_log` AFTER DELETE ON `examination` FOR EACH ROW BEGIN
    INSERT INTO Exam_Log (Exam_ID, Exam_name, Exam_date, Total_marks, Academic_term, Deleted_at)
    VALUES (OLD.Exam_ID, OLD.Exam_name, OLD.Exam_date, OLD.Total_marks, OLD.Academic_term, NOW());
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `exam_log`
--

CREATE TABLE `exam_log` (
  `Log_ID` int(7) NOT NULL,
  `Exam_ID` int(10) DEFAULT NULL,
  `Exam_name` varchar(150) DEFAULT NULL,
  `Exam_date` datetime DEFAULT NULL,
  `Total_marks` decimal(6,2) DEFAULT NULL,
  `Academic_term` varchar(30) DEFAULT NULL,
  `Deleted_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `exam_log`
--

INSERT INTO `exam_log` (`Log_ID`, `Exam_ID`, `Exam_name`, `Exam_date`, `Total_marks`, `Academic_term`, `Deleted_at`) VALUES
(1, 3, 'Trigger Test Exam', '2026-11-06 00:00:00', 100.00, 'Test Term', '2026-11-06 16:50:48');

-- --------------------------------------------------------

--
-- Table structure for table `fee_collection`
--

CREATE TABLE `fee_collection` (
  `Payment_ID` int(7) NOT NULL,
  `Student_ID` int(10) NOT NULL,
  `Fee_type` varchar(50) NOT NULL,
  `Amount` decimal(12,2) NOT NULL,
  `Payment_date` datetime NOT NULL,
  `Payment_status` enum('Paid','Unpaid','Partial') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `fee_collection`
--

INSERT INTO `fee_collection` (`Payment_ID`, `Student_ID`, `Fee_type`, `Amount`, `Payment_date`, `Payment_status`) VALUES
(1, 101, 'Tuition', 5000.00, '2026-01-10 10:00:00', 'Paid'),
(2, 102, 'Tuition', 5000.00, '2026-01-12 11:30:00', 'Paid'),
(3, 103, 'Tuition', 4800.00, '2026-01-15 09:45:00', 'Paid'),
(4, 104, 'Tuition', 4500.00, '0000-00-00 00:00:00', 'Unpaid'),
(5, 105, 'Tuition', 5200.00, '2026-02-01 10:15:00', 'Paid'),
(6, 106, 'Tuition', 5100.00, '0000-00-00 00:00:00', 'Unpaid'),
(7, 101, 'Exam', 800.00, '2026-05-20 12:00:00', 'Paid'),
(8, 107, 'Tuition', 5000.00, '2026-01-20 10:00:00', 'Paid'),
(9, 108, 'Tuition', 5000.00, '2026-01-22 10:30:00', 'Paid'),
(10, 109, 'Tuition', 4500.00, '0000-00-00 00:00:00', 'Unpaid'),
(11, 110, 'Tuition', 4800.00, '2026-02-10 09:00:00', 'Paid'),
(12, 102, 'Exam', 800.00, '0000-00-00 00:00:00', 'Unpaid');

-- --------------------------------------------------------

--
-- Table structure for table `result`
--

CREATE TABLE `result` (
  `Student_ID` int(10) NOT NULL,
  `Subject_ID` int(11) NOT NULL,
  `Exam_ID` int(11) NOT NULL,
  `Marks_obtained` decimal(5,2) NOT NULL,
  `Grade` varchar(5) NOT NULL,
  `GPA` decimal(3,2) NOT NULL,
  `Remarks` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `result`
--

INSERT INTO `result` (`Student_ID`, `Subject_ID`, `Exam_ID`, `Marks_obtained`, `Grade`, `GPA`, `Remarks`) VALUES
(101, 1, 1, 95.00, 'A+', 3.80, 'Excellent'),
(101, 2, 1, 90.00, 'A+', 3.60, 'Excellent'),
(102, 1, 1, 88.00, 'A+', 3.52, 'Very good'),
(102, 2, 1, 92.00, 'A+', 3.68, 'Excellent'),
(103, 1, 1, 78.00, 'A', 3.12, 'Good'),
(103, 3, 1, 85.00, 'A+', 3.40, 'Very good'),
(104, 1, 1, 72.00, 'A', 2.88, 'Good'),
(104, 4, 1, 80.00, 'A+', 3.20, 'Very good'),
(105, 1, 1, 82.00, 'A+', 3.28, 'Very good'),
(105, 2, 1, 74.00, 'A', 2.96, 'Good'),
(106, 1, 1, 55.00, 'B', 2.20, 'Needs improvement'),
(107, 1, 1, 89.00, 'A+', 3.56, 'Very good'),
(107, 2, 1, 93.00, 'A+', 3.72, 'Excellent'),
(108, 1, 1, 96.00, 'A+', 3.84, 'Excellent'),
(108, 4, 1, 91.00, 'A+', 3.64, 'Excellent'),
(109, 3, 1, 68.00, 'A-', 2.72, 'Needs improvement'),
(109, 4, 1, 75.00, 'A', 3.00, 'Good'),
(110, 1, 1, 65.00, 'A-', 2.60, 'Needs improvement'),
(110, 3, 1, 70.00, 'A', 2.80, 'Good');

--
-- Triggers `result`
--
DELIMITER $$
CREATE TRIGGER `recalculate_gpa` BEFORE UPDATE ON `result` FOR EACH ROW BEGIN
    SET NEW.GPA = NEW.Marks_Obtained / 25;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `student`
--

CREATE TABLE `student` (
  `Student_ID` int(10) NOT NULL,
  `Full_name` varchar(150) NOT NULL,
  `Date_of_birth` date NOT NULL,
  `Gender` enum('Male','Female','Others') NOT NULL,
  `Address` varchar(255) NOT NULL,
  `Guardian_information` varchar(255) NOT NULL,
  `Admission_date` date NOT NULL,
  `Status` enum('Active','Inactive') NOT NULL,
  `Class_ID` int(7) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student`
--

INSERT INTO `student` (`Student_ID`, `Full_name`, `Date_of_birth`, `Gender`, `Address`, `Guardian_information`, `Admission_date`, `Status`, `Class_ID`) VALUES
(101, 'Rahim Mohammad', '2010-03-12', 'Male', 'Dhanmondi, Dhaka', 'Karim Ahmed (Father) - 01811000101', '2023-01-05', 'Active', 3),
(102, 'Karim Hasan', '2010-07-21', 'Male', 'Mirpur, Dhaka', 'Nasrin Hasan (Mother) - 01811000102', '2023-01-05', 'Active', 3),
(103, 'Nila Sultana', '2011-01-30', 'Female', 'Uttara, Dhaka', 'Abdul Sultan (Father) - 01811000103', '2024-01-04', 'Active', 2),
(104, 'Arif Khan', '2012-05-18', 'Male', 'Gulshan, Dhaka', 'Shamim Khan (Father) - 01811000104', '2024-01-04', 'Active', 1),
(105, 'Nusrat Jahan', '2011-09-09', 'Female', 'Mohammadpur, Dhaka', 'Rahela Jahan (Mother) - 01811000105', '2024-01-04', 'Active', 2),
(106, 'Fahim Hossain', '2010-11-02', 'Male', 'Banani, Dhaka', 'Mizanur Hossain (Father) - 01811000106', '2023-01-05', 'Inactive', 4),
(107, 'Tania Islam', '2011-04-14', 'Female', 'Badda, Dhaka', 'Rafiqul Islam (Father) - 01811000107', '2024-01-04', 'Active', 4),
(108, 'Rakibul Islam', '2010-12-25', 'Male', 'Tejgaon, Dhaka', 'Jahanara Islam (Mother) - 01811000108', '2023-01-05', 'Active', 3),
(109, 'Mitu Roy', '2012-02-08', 'Female', 'Wari, Dhaka', 'Subir Roy (Father) - 01811000109', '2025-01-06', 'Active', 1),
(110, 'Shakil Ahmed', '2011-08-19', 'Male', 'Motijheel, Dhaka', 'Salma Ahmed (Mother) - 01811000110', '2025-01-06', 'Active', 2);

-- --------------------------------------------------------

--
-- Table structure for table `subject`
--

CREATE TABLE `subject` (
  `Subject_ID` int(11) NOT NULL,
  `Subject_name` varchar(150) NOT NULL,
  `Subject_code` varchar(10) NOT NULL,
  `Credit_hours` decimal(3,1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `subject`
--

INSERT INTO `subject` (`Subject_ID`, `Subject_name`, `Subject_code`, `Credit_hours`) VALUES
(1, 'Mathematics', 'MAT', 4.0),
(2, 'Science', 'SCI', 3.0),
(3, 'English', 'ENG', 3.0),
(4, 'ICT', 'ICT', 2.0);

-- --------------------------------------------------------

--
-- Table structure for table `teacher`
--

CREATE TABLE `teacher` (
  `Teacher_ID` int(11) NOT NULL,
  `Full_name` varchar(150) NOT NULL,
  `Qualification` varchar(100) NOT NULL,
  `Specialization` varchar(100) NOT NULL,
  `Phone_number` int(11) NOT NULL,
  `Email` varchar(150) NOT NULL,
  `Joining_date` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `teacher`
--

INSERT INTO `teacher` (`Teacher_ID`, `Full_name`, `Qualification`, `Specialization`, `Phone_number`, `Email`, `Joining_date`) VALUES
(1, 'Hasan Ali', 'MSc in Mathematics', 'Mathematics', 1711111111, 'hasan.ali@school.edu', '2012-02-01 09:00:00'),
(2, 'Nabila Islam', 'MSc in Physics', 'Science', 1722222222, 'nabila.islam@school.edu', '2016-06-15 09:00:00'),
(3, 'Imran Hossain', 'BA in English', 'English', 1733333333, 'imran.hossain@school.edu', '2019-01-10 09:00:00'),
(4, 'Tania Rahman', 'BSc in CSE', 'ICT', 1744444444, 'tania.rahman@school.edu', '2021-08-01 09:00:00'),
(5, 'Kamal Uddin', 'MSc in Chemistry', 'Science', 0, 'kamal.uddin@school.edu', '2008-03-20 09:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `username`, `email`, `password`) VALUES
(1, 'testuser ', 'test@gmail.com', '$2y$10$6QECpisDiL8zj2HRy6spfeJr4QMqrnNtvIhaTp2Cjqkmw9rbrV2Du');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `attendance`
--
ALTER TABLE `attendance`
  ADD PRIMARY KEY (`Attendance_ID`),
  ADD KEY `Student_ID` (`Student_ID`);

--
-- Indexes for table `class`
--
ALTER TABLE `class`
  ADD PRIMARY KEY (`Class_ID`);

--
-- Indexes for table `class_subject`
--
ALTER TABLE `class_subject`
  ADD PRIMARY KEY (`Class_ID`,`Subject_ID`),
  ADD KEY `fk_cs_subject` (`Subject_ID`),
  ADD KEY `fk_cs_teacher` (`Teacher_ID`);

--
-- Indexes for table `examination`
--
ALTER TABLE `examination`
  ADD PRIMARY KEY (`Exam_ID`);

--
-- Indexes for table `exam_log`
--
ALTER TABLE `exam_log`
  ADD PRIMARY KEY (`Log_ID`);

--
-- Indexes for table `fee_collection`
--
ALTER TABLE `fee_collection`
  ADD PRIMARY KEY (`Payment_ID`),
  ADD KEY `Student_ID` (`Student_ID`);

--
-- Indexes for table `result`
--
ALTER TABLE `result`
  ADD PRIMARY KEY (`Student_ID`,`Subject_ID`,`Exam_ID`),
  ADD KEY `fk_result_subject` (`Subject_ID`),
  ADD KEY `fk_result_exam` (`Exam_ID`);

--
-- Indexes for table `student`
--
ALTER TABLE `student`
  ADD PRIMARY KEY (`Student_ID`),
  ADD KEY `Class_ID` (`Class_ID`),
  ADD KEY `Student_ID` (`Student_ID`);

--
-- Indexes for table `subject`
--
ALTER TABLE `subject`
  ADD PRIMARY KEY (`Subject_ID`);

--
-- Indexes for table `teacher`
--
ALTER TABLE `teacher`
  ADD PRIMARY KEY (`Teacher_ID`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `attendance`
--
ALTER TABLE `attendance`
  MODIFY `Attendance_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `class`
--
ALTER TABLE `class`
  MODIFY `Class_ID` int(7) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `examination`
--
ALTER TABLE `examination`
  MODIFY `Exam_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `exam_log`
--
ALTER TABLE `exam_log`
  MODIFY `Log_ID` int(7) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `fee_collection`
--
ALTER TABLE `fee_collection`
  MODIFY `Payment_ID` int(7) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `student`
--
ALTER TABLE `student`
  MODIFY `Student_ID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=112;

--
-- AUTO_INCREMENT for table `subject`
--
ALTER TABLE `subject`
  MODIFY `Subject_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `attendance`
--
ALTER TABLE `attendance`
  ADD CONSTRAINT `fk_attendance_student` FOREIGN KEY (`Student_ID`) REFERENCES `student` (`Student_ID`);

--
-- Constraints for table `class_subject`
--
ALTER TABLE `class_subject`
  ADD CONSTRAINT `fk_cs_class` FOREIGN KEY (`Class_ID`) REFERENCES `class` (`Class_ID`),
  ADD CONSTRAINT `fk_cs_subject` FOREIGN KEY (`Subject_ID`) REFERENCES `subject` (`Subject_ID`),
  ADD CONSTRAINT `fk_cs_teacher` FOREIGN KEY (`Teacher_ID`) REFERENCES `teacher` (`Teacher_ID`);

--
-- Constraints for table `fee_collection`
--
ALTER TABLE `fee_collection`
  ADD CONSTRAINT `fk_fee_student` FOREIGN KEY (`Student_ID`) REFERENCES `student` (`Student_ID`);

--
-- Constraints for table `result`
--
ALTER TABLE `result`
  ADD CONSTRAINT `fk_result_exam` FOREIGN KEY (`Exam_ID`) REFERENCES `examination` (`Exam_ID`),
  ADD CONSTRAINT `fk_result_student` FOREIGN KEY (`Student_ID`) REFERENCES `student` (`Student_ID`),
  ADD CONSTRAINT `fk_result_subject` FOREIGN KEY (`Subject_ID`) REFERENCES `subject` (`Subject_ID`);

--
-- Constraints for table `student`
--
ALTER TABLE `student`
  ADD CONSTRAINT `fk_student_class` FOREIGN KEY (`Class_ID`) REFERENCES `class` (`Class_ID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
