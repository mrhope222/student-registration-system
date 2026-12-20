-- MySQL dump 10.13  Distrib 26.10.0, for Win64 (x86_64)
--
-- Host: localhost    Database: student_registration_db
-- ------------------------------------------------------
-- Server version	26.10.0

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `admins`
--

DROP TABLE IF EXISTS `admins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admins` (
  `admin_id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('Registrar','DepartmentHead') DEFAULT 'Registrar',
  PRIMARY KEY (`admin_id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admins`
--

LOCK TABLES `admins` WRITE;
/*!40000 ALTER TABLE `admins` DISABLE KEYS */;
INSERT INTO `admins` VALUES (1,'registrar','System Registrar','hashed_admin_pass','Registrar');
/*!40000 ALTER TABLE `admins` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `courses`
--

DROP TABLE IF EXISTS `courses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `courses` (
  `course_code` varchar(15) NOT NULL,
  `course_title` varchar(120) NOT NULL,
  `credit_hours` int NOT NULL,
  `department` varchar(60) NOT NULL,
  `semester` int NOT NULL,
  `max_capacity` int DEFAULT '60',
  PRIMARY KEY (`course_code`),
  CONSTRAINT `courses_chk_1` CHECK ((`credit_hours` > 0)),
  CONSTRAINT `courses_chk_2` CHECK ((`semester` in (1,2)))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `courses`
--

LOCK TABLES `courses` WRITE;
/*!40000 ALTER TABLE `courses` DISABLE KEYS */;
INSERT INTO `courses` VALUES ('INSC 2111','Introduction to Information Science',3,'Information Science',1,60),('INSC 2113','Information and Digital Literacy',3,'Information Science',1,60),('INSC 2115','Fundamentals of Database',3,'Information Science',1,60),('INSC 2221','Fundamentals of Programming I',3,'Information Science',1,60);
/*!40000 ALTER TABLE `courses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `enrollments`
--

DROP TABLE IF EXISTS `enrollments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `enrollments` (
  `enrollment_id` int NOT NULL AUTO_INCREMENT,
  `student_id` varchar(20) NOT NULL,
  `course_code` varchar(15) NOT NULL,
  `academic_year` varchar(15) NOT NULL,
  `status` enum('Enrolled','Dropped','Completed') DEFAULT 'Enrolled',
  `enrolled_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`enrollment_id`),
  UNIQUE KEY `unique_enrollment` (`student_id`,`course_code`,`academic_year`),
  KEY `course_code` (`course_code`),
  CONSTRAINT `enrollments_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`) ON DELETE CASCADE,
  CONSTRAINT `enrollments_ibfk_2` FOREIGN KEY (`course_code`) REFERENCES `courses` (`course_code`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `enrollments`
--

LOCK TABLES `enrollments` WRITE;
/*!40000 ALTER TABLE `enrollments` DISABLE KEYS */;
INSERT INTO `enrollments` VALUES (1,'RR0003/17','INSC 2111','2026/27','Enrolled','2026-12-19 12:31:56'),(2,'RR0003/17','INSC 2115','2026/27','Enrolled','2026-12-19 12:31:56'),(3,'RU0261/18','INSC 2111','2026/27','Enrolled','2026-12-19 12:31:56'),(4,'RR0031/17','INSC 2221','2026/27','Enrolled','2026-12-19 12:38:53'),(6,'RR0001/17','INSC 2111','2026/27','Enrolled','2026-12-19 20:29:55'),(12,'RR0001/17','INSC 2113','2026/27','Enrolled','2026-12-19 20:48:24');
/*!40000 ALTER TABLE `enrollments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `students`
--

DROP TABLE IF EXISTS `students`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `students` (
  `student_id` varchar(20) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `department` varchar(60) NOT NULL,
  `year_of_study` int NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`student_id`),
  UNIQUE KEY `email` (`email`),
  CONSTRAINT `students_chk_1` CHECK ((`year_of_study` between 1 and 6))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `students`
--

LOCK TABLES `students` WRITE;
/*!40000 ALTER TABLE `students` DISABLE KEYS */;
INSERT INTO `students` VALUES ('RR0001/17','ABAZAR AMINO','ose96282162@gmail.com','Information Science',2,'temp_hash','2026-12-19 20:22:31'),('RR0003/17','Abdi Abanaim Abadura','abdi57502126@gmail.com','Information Science',2,'hashed_pass_1','2026-12-19 12:31:56'),('RR0031/17','Alasad Mohammed Sani','alasad@ju.edu.et','Information Science',2,'hashed_pass_3','2026-12-19 12:31:56'),('RU00752/18','DANIEL KASAHUN','dani213456@gmail.com','Information Science',2,'temp_hash','2026-12-19 20:28:52'),('RU0261/18','Akrem Mohammed Hassen','akrem@ju.edu.et','Information Science',2,'hashed_pass_2','2026-12-19 12:31:56'),('RU0646/18','BLEN ABEBE','Blen34232872@gmail.com','DATABASE',2,'temp_hash','2026-12-19 20:27:03'),('RU2174/18','MUZAYN ABDU','muzeyn12@gmail.com','Information Science',2,'temp_hash','2026-12-19 20:34:05'),('RU2345/18','SABIRI MAHAMAD','SABI@gmai.com','civil engineering',2,'temp_hash','2026-12-20 07:06:47'),('RU2567/18','ABDI CIFRA','abd54@gmail.com','Information Science',2,'temp_hash','2026-12-20 07:09:18'),('RU2829/18','TINSAE GETACHEW','TIN123456@GMAIL.COM','Information Science',2,'temp_hash','2026-12-19 20:32:17'),('RU4326/18','NIMONA TOLASA','ANIMO@GMAIL.COM','SOFTWARE ENGINEERING',2,'temp_hash','2026-12-19 20:46:20'),('RU6523/18','mirgan usman','yaamiinusman1@gmail.com','computer science',2,'temp_hash','2026-12-19 20:39:29');
/*!40000 ALTER TABLE `students` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `v_enrollment_report`
--

DROP TABLE IF EXISTS `v_enrollment_report`;
/*!50001 DROP VIEW IF EXISTS `v_enrollment_report`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_enrollment_report` AS SELECT 
 1 AS `student_id`,
 1 AS `full_name`,
 1 AS `department`,
 1 AS `year_of_study`,
 1 AS `course_code`,
 1 AS `course_title`,
 1 AS `credit_hours`,
 1 AS `academic_year`,
 1 AS `status`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_student_credit_load`
--

DROP TABLE IF EXISTS `v_student_credit_load`;
/*!50001 DROP VIEW IF EXISTS `v_student_credit_load`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_student_credit_load` AS SELECT 
 1 AS `student_id`,
 1 AS `full_name`,
 1 AS `total_credits`,
 1 AS `total_courses`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping routines for database 'student_registration_db'
--
/*!50003 DROP PROCEDURE IF EXISTS `sp_drop_course` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_drop_course`(
    IN p_student_id VARCHAR(20),
    IN p_course_code VARCHAR(15),
    IN p_academic_year VARCHAR(15)
)
BEGIN
    UPDATE enrollments
    SET status = 'Dropped'
    WHERE student_id = p_student_id
      AND course_code = p_course_code
      AND academic_year = p_academic_year;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_enroll_student` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_enroll_student`(
    IN p_student_id VARCHAR(20),
    IN p_course_code VARCHAR(15),
    IN p_academic_year VARCHAR(15)
)
BEGIN
    INSERT INTO enrollments (student_id, course_code, academic_year, status)
    VALUES (p_student_id, p_course_code, p_academic_year, 'Enrolled');
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `v_enrollment_report`
--

/*!50001 DROP VIEW IF EXISTS `v_enrollment_report`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = cp850 */;
/*!50001 SET character_set_results     = cp850 */;
/*!50001 SET collation_connection      = cp850_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_enrollment_report` AS select `s`.`student_id` AS `student_id`,`s`.`full_name` AS `full_name`,`s`.`department` AS `department`,`s`.`year_of_study` AS `year_of_study`,`c`.`course_code` AS `course_code`,`c`.`course_title` AS `course_title`,`c`.`credit_hours` AS `credit_hours`,`e`.`academic_year` AS `academic_year`,`e`.`status` AS `status` from ((`enrollments` `e` join `students` `s` on((`e`.`student_id` = `s`.`student_id`))) join `courses` `c` on((`e`.`course_code` = `c`.`course_code`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_student_credit_load`
--

/*!50001 DROP VIEW IF EXISTS `v_student_credit_load`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = cp850 */;
/*!50001 SET character_set_results     = cp850 */;
/*!50001 SET collation_connection      = cp850_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_student_credit_load` AS select `s`.`student_id` AS `student_id`,`s`.`full_name` AS `full_name`,coalesce(sum(`c`.`credit_hours`),0) AS `total_credits`,count(`e`.`course_code`) AS `total_courses` from ((`students` `s` left join `enrollments` `e` on(((`s`.`student_id` = `e`.`student_id`) and (`e`.`status` = 'Enrolled')))) left join `courses` `c` on((`e`.`course_code` = `c`.`course_code`))) group by `s`.`student_id`,`s`.`full_name` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-20  2:17:04
