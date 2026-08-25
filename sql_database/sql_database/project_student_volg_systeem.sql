-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 15, 2023 at 02:51 AM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `project_student_volg_systeem`
--

-- --------------------------------------------------------

--
-- Table structure for table `activiteiten`
--

CREATE TABLE `activiteiten` (
  `id` int(11) NOT NULL,
  `Activiteit` text NOT NULL,
  `Datum` date NOT NULL,
  `Omschrijving` text NOT NULL,
  `Docent_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `activiteiten`
--

INSERT INTO `activiteiten` (`id`, `Activiteit`, `Datum`, `Omschrijving`, `Docent_id`) VALUES
(11, 'Sportdag (ICT\'ers, AV en PT)', '2023-06-09', 'Op 15 juni is er een sportdag binnen de PT richtingen.', 4),
(14, 'Ouderochtend', '2023-06-10', 'Op zaterdag 10 juni 2023 is er een ouderochtend van alle ICT klassen.', 2),
(15, 'Workshop ICT', '2023-06-08', 'Don\'t ask me to code! Ask ChatGPT instead then you\'re legend.', 2),
(17, 'Samenwerking binnen Project', '2023-06-09', 'Op 23 juni zal er bij alle ICT klassen een presentatie gehouden worden over de samenwerking binnen de projecten en dan was het jds hjhusgdysgdshdsg dysgdshdddddddhsgdshgdysssss sssssssssssssssssssgdysgdysgdysgdysgd yssssss ssdgjdndj fgy dftgsd gsyg', 6),
(19, 'Natin Logo', '2023-06-13', 'Natin log is not supposed to be added on T-shirts.', 3),
(23, 'Test', '2023-07-06', 'I am testing this thing tho.........😂', 5);

-- --------------------------------------------------------

--
-- Table structure for table `attendance`
--

CREATE TABLE `attendance` (
  `id` int(11) NOT NULL,
  `Attendance_type` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `attendance`
--

INSERT INTO `attendance` (`id`, `Attendance_type`) VALUES
(1, 'Present'),
(2, 'Absent'),
(3, 'Sick'),
(4, 'Late');

-- --------------------------------------------------------

--
-- Table structure for table `cijfers`
--

CREATE TABLE `cijfers` (
  `id` int(11) NOT NULL,
  `Student_id` int(11) NOT NULL,
  `Klas_id` int(11) NOT NULL,
  `Vak_id` int(11) NOT NULL,
  `Docent_id` int(11) NOT NULL,
  `periode_num` int(11) NOT NULL,
  `Cijfer` double NOT NULL,
  `Deleted_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cijfers`
--

INSERT INTO `cijfers` (`id`, `Student_id`, `Klas_id`, `Vak_id`, `Docent_id`, `periode_num`, `Cijfer`, `Deleted_id`) VALUES
(6, 3, 13, 4, 2, 3, 3.7, 0),
(7, 52, 13, 14, 12, 8, 7, 0),
(8, 3, 15, 7, 5, 7, 3.3, 0),
(14, 50, 17, 8, 6, 9, 6, 0),
(15, 3, 13, 14, 12, 2, 10, 0),
(16, 32, 15, 4, 2, 7, 6, 0),
(17, 60, 13, 4, 2, 9, 10, 0),
(18, 50, 17, 7, 5, 9, 8, 0);

-- --------------------------------------------------------

--
-- Table structure for table `comp`
--

CREATE TABLE `comp` (
  `id` int(11) NOT NULL,
  `Soort_comp` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `comp`
--

INSERT INTO `comp` (`id`, `Soort_comp`) VALUES
(1, 'Alles optijd doen'),
(2, 'Samenwerken'),
(3, 'Plannen en organiseren'),
(4, 'Flexibel');

-- --------------------------------------------------------

--
-- Table structure for table `competenties`
--

CREATE TABLE `competenties` (
  `id` int(11) NOT NULL,
  `Student_id` int(11) NOT NULL,
  `Comp_id` int(11) NOT NULL,
  `Klas_id` int(11) NOT NULL,
  `Beschrijving` text NOT NULL,
  `Score_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `competenties`
--

INSERT INTO `competenties` (`id`, `Student_id`, `Comp_id`, `Klas_id`, `Beschrijving`, `Score_id`) VALUES
(19, 49, 3, 17, 'Slecht', 1),
(20, 3, 2, 12, 'Wilt soms alles doen', 2),
(21, 3, 2, 15, 'Good', 3),
(22, 52, 1, 17, 'Beheersd al een beetje', 2),
(31, 60, 4, 13, 'Kan het', 3),
(32, 3, 1, 13, 'DEMO', 2),
(33, 32, 1, 13, 'DEMO', 2);

-- --------------------------------------------------------

--
-- Table structure for table `deleted_items`
--

CREATE TABLE `deleted_items` (
  `id` int(11) NOT NULL,
  `Datum` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `docent`
--

CREATE TABLE `docent` (
  `id` int(11) NOT NULL,
  `Voornaam` text NOT NULL,
  `Achternaam` text NOT NULL,
  `Vak_id` int(11) NOT NULL,
  `Email` text NOT NULL,
  `Mobiel` int(11) NOT NULL,
  `Status_id` int(11) NOT NULL,
  `Deleted_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `docent`
--

INSERT INTO `docent` (`id`, `Voornaam`, `Achternaam`, `Vak_id`, `Email`, `Mobiel`, `Status_id`, `Deleted_id`) VALUES
(2, 'Sardha', 'Raghosingh', 4, 'sraghosing@gmail.com', 12345678, 1, 0),
(3, 'Sharrol', 'Vliese', 4, 'svliese@docent.natin.sr', 212134323, 2, 0),
(4, 'Farida', 'Newland', 9, 'fnewland@natin.sr', 2147483647, 1, 0),
(5, 'Varsha', 'Sietaram', 7, 'vsietaram@natin.sr', 2147483647, 1, 0),
(6, 'Erwin', 'Noordwijk', 8, 'enoordwijk@natin.sr', 23234534, 1, 0),
(7, 'Giorgio', 'Sawil', 11, 'gsawil@docent.natin.sr', 2147483647, 1, 0),
(12, 'Carol', 'Arsomedjo', 14, 'arso@gmail.com', 2323232, 1, 0);

-- --------------------------------------------------------

--
-- Table structure for table `gebruikers`
--

CREATE TABLE `gebruikers` (
  `id` int(11) NOT NULL,
  `Docent_id` int(11) NOT NULL,
  `Student_id` int(11) NOT NULL,
  `Voornaam` text NOT NULL,
  `Achternaam` text NOT NULL,
  `Rol` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `klas`
--

CREATE TABLE `klas` (
  `id` int(11) NOT NULL,
  `Klas` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `klas`
--

INSERT INTO `klas` (`id`, `Klas`) VALUES
(12, 'PT 1.06.01'),
(13, 'PT 1.06.02'),
(15, 'PT 2.06.01'),
(17, 'PT 2.06.02');

-- --------------------------------------------------------

--
-- Table structure for table `presentie`
--

CREATE TABLE `presentie` (
  `id` int(11) NOT NULL,
  `Student_id` int(11) NOT NULL,
  `Docent_id` int(11) NOT NULL,
  `Klas_id` int(11) NOT NULL,
  `Vak_id` int(11) NOT NULL,
  `Periode` int(11) NOT NULL,
  `Datum` date NOT NULL,
  `Blok` int(11) NOT NULL,
  `Attendance_id` int(11) NOT NULL,
  `Deleted_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `presentie`
--

INSERT INTO `presentie` (`id`, `Student_id`, `Docent_id`, `Klas_id`, `Vak_id`, `Periode`, `Datum`, `Blok`, `Attendance_id`, `Deleted_id`) VALUES
(9, 3, 0, 12, 7, 9, '2023-06-28', 1, 1, 0),
(10, 32, 2, 12, 4, 9, '2023-06-28', 1, 3, 0),
(11, 49, 0, 13, 11, 9, '2023-06-28', 3, 4, 0),
(12, 50, 5, 12, 7, 9, '2023-06-28', 1, 1, 0),
(15, 3, 2, 12, 4, 4, '2023-07-02', 5, 2, 0),
(16, 50, 2, 13, 16, 9, '2023-07-07', 2, 1, 0),
(17, 52, 2, 17, 7, 9, '2023-07-04', 3, 1, 0),
(18, 32, 7, 17, 11, 9, '2023-07-10', 1, 1, 0),
(19, 49, 7, 17, 11, 9, '2023-07-10', 1, 1, 0),
(21, 60, 2, 13, 4, 9, '2023-11-07', 3, 2, 0);

-- --------------------------------------------------------

--
-- Table structure for table `score_comp`
--

CREATE TABLE `score_comp` (
  `id` int(11) NOT NULL,
  `Score` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `score_comp`
--

INSERT INTO `score_comp` (`id`, `Score`) VALUES
(1, 'Onvoldoende'),
(2, 'Matig'),
(3, 'Voldoende');

-- --------------------------------------------------------

--
-- Table structure for table `status`
--

CREATE TABLE `status` (
  `id` int(11) NOT NULL,
  `Status` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `status`
--

INSERT INTO `status` (`id`, `Status`) VALUES
(1, 'Active'),
(2, 'Inactive'),
(17, '');

-- --------------------------------------------------------

--
-- Table structure for table `student`
--

CREATE TABLE `student` (
  `id` int(11) NOT NULL,
  `Voornaam` text NOT NULL,
  `Achternaam` text NOT NULL,
  `Klas_id` int(11) NOT NULL,
  `Email` text NOT NULL,
  `Mobiel` int(11) NOT NULL,
  `ID_Nummer` text NOT NULL,
  `Geboortedatum` date NOT NULL,
  `Adres` text NOT NULL,
  `Woonplaats` text NOT NULL,
  `Notes` text NOT NULL,
  `Status_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student`
--

INSERT INTO `student` (`id`, `Voornaam`, `Achternaam`, `Klas_id`, `Email`, `Mobiel`, `ID_Nummer`, `Geboortedatum`, `Adres`, `Woonplaats`, `Notes`, `Status_id`) VALUES
(3, 'Daijvane', 'Archer', 12, 'archer@gmail.com', 12345678, 'Fv565263525', '2023-06-09', 'dsadsads', 'dasdadd', '', 1),
(32, 'Shanil', 'Ramkhelawan', 17, 'justin@gmail.com', 2323232, 'fvewewe1', '2023-07-05', 'Ergens', 'Paramribo', '', 1),
(49, 'Jay', 'Mohabir', 17, 'mohabir@gmail.com', 3233232, 'Fv8273823', '2023-06-25', 'Ergens', 'Marienburg', 'Ye pley pley jongo....', 2),
(50, 'Kiran', 'Mahadew', 12, 'kiran@gmail.com', 43434344, 'FV32837823', '2023-06-16', 'hdgfgdfghdf', 'Paramaribo', '', 2),
(52, 'Srikant', 'Ragghu', 17, 'srikant.ragghu@student.natin.sr', 8606280, 'FVreuy37347', '2023-07-07', 'Weg', 'Paramaribo', 'Student werkt goed er zijn tot nu toe geen opmerkingen of klachten van dit student.', 1),
(60, 'Joshua', 'Kasmani', 13, 'joshua.kasmani@student.natin.sr', 4546555, 'FV434757', '0000-00-00', 'Noord #1', 'Paramribo', 'Great Stud', 1);

-- --------------------------------------------------------

--
-- Table structure for table `uploads`
--

CREATE TABLE `uploads` (
  `id` int(11) NOT NULL,
  `Docent_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `Uploads_Naam` varchar(255) NOT NULL,
  `Datum` date NOT NULL,
  `Deleted_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `uploads`
--

INSERT INTO `uploads` (`id`, `Docent_id`, `title`, `Uploads_Naam`, `Datum`, `Deleted_id`) VALUES
(14, 2, 'FinalOpdracht Distri.pdf', 'uploads/', '2023-07-09', 0);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `usersName` varchar(255) NOT NULL,
  `usersEmail` varchar(255) NOT NULL,
  `usersType` varchar(255) NOT NULL,
  `usersPwd` varchar(255) NOT NULL,
  `code` int(11) NOT NULL,
  `related_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `usersName`, `usersEmail`, `usersType`, `usersPwd`, `code`, `related_id`) VALUES
(38, 'Sharda Raghosingh', 'sraghosingh@docent.natin.sr', 'docent', '12345', 0, 2),
(39, 'Ragghu Srikant', 'srikant.ragghu@student.natin.sr', 'student', '1234', 0, 52),
(40, 'Kiran Mahadew', 'kiran@student.natin.sr', 'student', '1234', 0, 50),
(43, 'Admin', 'admin001@natin.sr', 'admin', '123', 0, 43),
(50, 'Test', 'test@student.natin.sr', '', '1234', 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `vak`
--

CREATE TABLE `vak` (
  `id` int(11) NOT NULL,
  `Soort_vak` text NOT NULL,
  `Deleted_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `vak`
--

INSERT INTO `vak` (`id`, `Soort_vak`, `Deleted_id`) VALUES
(4, 'DA', 0),
(6, 'Engels', 0),
(7, 'Ondernemerschap', 0),
(8, 'Informatiekunde', 0),
(9, 'SLB', 0),
(11, 'Domotica', 0),
(14, 'Nederlands', 0),
(15, 'MAD', 0),
(16, 'Programmeren', 0);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activiteiten`
--
ALTER TABLE `activiteiten`
  ADD PRIMARY KEY (`id`),
  ADD KEY `Docent_id` (`Docent_id`);

--
-- Indexes for table `attendance`
--
ALTER TABLE `attendance`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cijfers`
--
ALTER TABLE `cijfers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `Docent_id` (`Student_id`,`Vak_id`,`Deleted_id`),
  ADD KEY `Vak_id` (`Vak_id`),
  ADD KEY `Deleted_id` (`Deleted_id`),
  ADD KEY `Klas_id` (`Klas_id`),
  ADD KEY `Docent_id_2` (`Docent_id`);

--
-- Indexes for table `comp`
--
ALTER TABLE `comp`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `competenties`
--
ALTER TABLE `competenties`
  ADD PRIMARY KEY (`id`),
  ADD KEY `Student_id` (`Student_id`,`Score_id`),
  ADD KEY `Score_id` (`Score_id`),
  ADD KEY `Klas_id` (`Klas_id`),
  ADD KEY `Soort_comp` (`Comp_id`),
  ADD KEY `Comp_id` (`Comp_id`);

--
-- Indexes for table `deleted_items`
--
ALTER TABLE `deleted_items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `docent`
--
ALTER TABLE `docent`
  ADD PRIMARY KEY (`id`),
  ADD KEY `Vak_id` (`Vak_id`,`Status_id`,`Deleted_id`),
  ADD KEY `Status_id` (`Status_id`),
  ADD KEY `Deleted_id` (`Deleted_id`);

--
-- Indexes for table `gebruikers`
--
ALTER TABLE `gebruikers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `Docent_id` (`Docent_id`,`Student_id`),
  ADD KEY `Student_id` (`Student_id`);

--
-- Indexes for table `klas`
--
ALTER TABLE `klas`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `presentie`
--
ALTER TABLE `presentie`
  ADD PRIMARY KEY (`id`),
  ADD KEY `Student_id` (`Student_id`,`Vak_id`,`Attendance_id`,`Deleted_id`),
  ADD KEY `Vak_id` (`Vak_id`),
  ADD KEY `Attendance_id` (`Attendance_id`),
  ADD KEY `Deleted_id` (`Deleted_id`);

--
-- Indexes for table `score_comp`
--
ALTER TABLE `score_comp`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `status`
--
ALTER TABLE `status`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `student`
--
ALTER TABLE `student`
  ADD PRIMARY KEY (`id`),
  ADD KEY `Klas_id` (`Klas_id`,`Status_id`),
  ADD KEY `Klas_id_2` (`Klas_id`,`Status_id`),
  ADD KEY `Status_id` (`Status_id`);

--
-- Indexes for table `uploads`
--
ALTER TABLE `uploads`
  ADD PRIMARY KEY (`id`),
  ADD KEY `Docent_id` (`Docent_id`,`Deleted_id`),
  ADD KEY `Deleted_id` (`Deleted_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `vak`
--
ALTER TABLE `vak`
  ADD PRIMARY KEY (`id`),
  ADD KEY `Docent_id` (`Deleted_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activiteiten`
--
ALTER TABLE `activiteiten`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `attendance`
--
ALTER TABLE `attendance`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `cijfers`
--
ALTER TABLE `cijfers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `comp`
--
ALTER TABLE `comp`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `competenties`
--
ALTER TABLE `competenties`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `deleted_items`
--
ALTER TABLE `deleted_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `docent`
--
ALTER TABLE `docent`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `gebruikers`
--
ALTER TABLE `gebruikers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `klas`
--
ALTER TABLE `klas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `presentie`
--
ALTER TABLE `presentie`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `score_comp`
--
ALTER TABLE `score_comp`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `status`
--
ALTER TABLE `status`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `student`
--
ALTER TABLE `student`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=67;

--
-- AUTO_INCREMENT for table `uploads`
--
ALTER TABLE `uploads`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `vak`
--
ALTER TABLE `vak`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `activiteiten`
--
ALTER TABLE `activiteiten`
  ADD CONSTRAINT `activiteiten_ibfk_3` FOREIGN KEY (`Docent_id`) REFERENCES `docent` (`id`);

--
-- Constraints for table `cijfers`
--
ALTER TABLE `cijfers`
  ADD CONSTRAINT `cijfers_ibfk_2` FOREIGN KEY (`Student_id`) REFERENCES `student` (`id`),
  ADD CONSTRAINT `cijfers_ibfk_3` FOREIGN KEY (`Vak_id`) REFERENCES `vak` (`id`),
  ADD CONSTRAINT `cijfers_ibfk_4` FOREIGN KEY (`Docent_id`) REFERENCES `docent` (`id`),
  ADD CONSTRAINT `cijfers_ibfk_5` FOREIGN KEY (`Klas_id`) REFERENCES `klas` (`id`);

--
-- Constraints for table `competenties`
--
ALTER TABLE `competenties`
  ADD CONSTRAINT `competenties_ibfk_1` FOREIGN KEY (`Student_id`) REFERENCES `student` (`id`),
  ADD CONSTRAINT `competenties_ibfk_2` FOREIGN KEY (`Score_id`) REFERENCES `score_comp` (`id`),
  ADD CONSTRAINT `competenties_ibfk_3` FOREIGN KEY (`Klas_id`) REFERENCES `klas` (`id`),
  ADD CONSTRAINT `competenties_ibfk_4` FOREIGN KEY (`Comp_id`) REFERENCES `comp` (`id`);

--
-- Constraints for table `docent`
--
ALTER TABLE `docent`
  ADD CONSTRAINT `docent_ibfk_1` FOREIGN KEY (`Vak_id`) REFERENCES `vak` (`id`),
  ADD CONSTRAINT `docent_ibfk_2` FOREIGN KEY (`Status_id`) REFERENCES `status` (`id`);

--
-- Constraints for table `gebruikers`
--
ALTER TABLE `gebruikers`
  ADD CONSTRAINT `gebruikers_ibfk_1` FOREIGN KEY (`Student_id`) REFERENCES `student` (`id`),
  ADD CONSTRAINT `gebruikers_ibfk_2` FOREIGN KEY (`Docent_id`) REFERENCES `docent` (`id`);

--
-- Constraints for table `presentie`
--
ALTER TABLE `presentie`
  ADD CONSTRAINT `presentie_ibfk_1` FOREIGN KEY (`Student_id`) REFERENCES `student` (`id`),
  ADD CONSTRAINT `presentie_ibfk_2` FOREIGN KEY (`Vak_id`) REFERENCES `vak` (`id`),
  ADD CONSTRAINT `presentie_ibfk_3` FOREIGN KEY (`Attendance_id`) REFERENCES `attendance` (`id`);

--
-- Constraints for table `student`
--
ALTER TABLE `student`
  ADD CONSTRAINT `student_ibfk_1` FOREIGN KEY (`Klas_id`) REFERENCES `klas` (`id`),
  ADD CONSTRAINT `student_ibfk_3` FOREIGN KEY (`Status_id`) REFERENCES `status` (`id`);

--
-- Constraints for table `uploads`
--
ALTER TABLE `uploads`
  ADD CONSTRAINT `uploads_ibfk_1` FOREIGN KEY (`Docent_id`) REFERENCES `docent` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
