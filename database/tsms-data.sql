-- MySQL dump 10.13  Distrib 8.4.7, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: school_staff_db
-- ------------------------------------------------------
-- Server version	8.4.7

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
-- Table structure for table `allowance_types`
--

DROP TABLE IF EXISTS `allowance_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `allowance_types` (
  `allowance_type_id` int NOT NULL AUTO_INCREMENT,
  `type_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payment_frequency` enum('Unspecified','Monthly','Termly','Annual','One-time') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Unspecified',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`allowance_type_id`),
  UNIQUE KEY `type_name` (`type_name`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `allowance_types`
--

LOCK TABLES `allowance_types` WRITE;
/*!40000 ALTER TABLE `allowance_types` DISABLE KEYS */;
INSERT INTO `allowance_types` VALUES (1,'Games mater','One-time',1,'2026-10-13 16:31:04','2026-10-13 16:31:53'),(2,'Gross allowance','Termly',1,'2026-10-13 16:34:05','2026-10-13 16:34:05');
/*!40000 ALTER TABLE `allowance_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `appraisals`
--

DROP TABLE IF EXISTS `appraisals`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `appraisals` (
  `appraisal_id` int NOT NULL AUTO_INCREMENT,
  `staff_id` int NOT NULL,
  `term_id` int NOT NULL,
  `appraiser_id` int DEFAULT NULL,
  `teaching_score` decimal(5,2) DEFAULT NULL,
  `punctuality_score` decimal(5,2) DEFAULT NULL,
  `conduct_score` decimal(5,2) DEFAULT NULL,
  `overall_rating` enum('Outstanding','Very Good','Satisfactory','Needs Improvement','Poor') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `comments` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`appraisal_id`),
  KEY `fk_appraisals_staff_id` (`staff_id`),
  KEY `fk_appraisals_term_id` (`term_id`),
  KEY `fk_appraisals_appraiser_id` (`appraiser_id`),
  CONSTRAINT `fk_appraisals_appraiser_id` FOREIGN KEY (`appraiser_id`) REFERENCES `staff` (`staff_id`),
  CONSTRAINT `fk_appraisals_staff_id` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`staff_id`),
  CONSTRAINT `fk_appraisals_term_id` FOREIGN KEY (`term_id`) REFERENCES `terms` (`term_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `appraisals`
--

LOCK TABLES `appraisals` WRITE;
/*!40000 ALTER TABLE `appraisals` DISABLE KEYS */;
INSERT INTO `appraisals` VALUES (1,2,1,NULL,80.00,80.00,0.00,'Very Good','KEEP IT UP','2026-09-24 20:27:12','2026-10-05 20:27:00'),(2,2,1,NULL,0.00,0.00,0.00,'Satisfactory','WELL DONE','2026-09-24 20:29:17',NULL);
/*!40000 ALTER TABLE `appraisals` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `audit_log`
--

DROP TABLE IF EXISTS `audit_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `audit_log` (
  `log_id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `action` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `table_affected` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `record_id` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `details` text COLLATE utf8mb4_unicode_ci,
  `action_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`log_id`),
  KEY `fk_audit_log_user_id` (`user_id`),
  CONSTRAINT `fk_audit_log_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=410 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `audit_log`
--

LOCK TABLES `audit_log` WRITE;
/*!40000 ALTER TABLE `audit_log` DISABLE KEYS */;
INSERT INTO `audit_log` VALUES (407,1,'DELETED','audit_log',NULL,'DELETE /api/audit','2026-10-29 09:09:10'),(408,1,'LOGIN','users','1','Successful login','2026-10-29 09:21:46'),(409,1,'UPDATED','next-of-kin','1','PUT /api/next-of-kin/1','2026-10-29 09:22:11');
/*!40000 ALTER TABLE `audit_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `classes`
--

DROP TABLE IF EXISTS `classes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `classes` (
  `class_id` int NOT NULL AUTO_INCREMENT,
  `class_name` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `stream` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `school_level` enum('Nursery','Primary','Secondary') COLLATE utf8mb4_unicode_ci NOT NULL,
  `class_teacher_id` int DEFAULT NULL,
  `capacity` int DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`class_id`),
  KEY `fk_classes_class_teacher_id` (`class_teacher_id`),
  CONSTRAINT `fk_classes_class_teacher_id` FOREIGN KEY (`class_teacher_id`) REFERENCES `staff` (`staff_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `classes`
--

LOCK TABLES `classes` WRITE;
/*!40000 ALTER TABLE `classes` DISABLE KEYS */;
INSERT INTO `classes` VALUES (1,'P4','A','Primary',NULL,80,'2026-09-24 20:06:58',NULL);
/*!40000 ALTER TABLE `classes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contracts`
--

DROP TABLE IF EXISTS `contracts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contracts` (
  `contract_id` int NOT NULL AUTO_INCREMENT,
  `staff_id` int NOT NULL,
  `contract_type` enum('Permanent','Fixed Term','Probation','Part Time','Volunteer') COLLATE utf8mb4_unicode_ci NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `gross_salary` decimal(12,2) DEFAULT NULL,
  `status` enum('Active','Expired','Terminated','Renewed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`contract_id`),
  KEY `fk_contracts_staff_id` (`staff_id`),
  CONSTRAINT `fk_contracts_staff_id` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`staff_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contracts`
--

LOCK TABLES `contracts` WRITE;
/*!40000 ALTER TABLE `contracts` DISABLE KEYS */;
INSERT INTO `contracts` VALUES (1,1,'Part Time','2026-10-13','0000-00-00',100000.00,'Active','2026-10-13 17:14:02','2026-10-13 20:06:53');
/*!40000 ALTER TABLE `contracts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `departments`
--

DROP TABLE IF EXISTS `departments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `departments` (
  `department_id` int NOT NULL AUTO_INCREMENT,
  `department_name` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `department_type` enum('Academic','Administrative','Support') COLLATE utf8mb4_unicode_ci NOT NULL,
  `head_staff_id` int DEFAULT NULL,
  `description` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`department_id`),
  UNIQUE KEY `department_name` (`department_name`),
  KEY `fk_departments_head_staff_id` (`head_staff_id`),
  CONSTRAINT `fk_departments_head_staff_id` FOREIGN KEY (`head_staff_id`) REFERENCES `staff` (`staff_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `departments`
--

LOCK TABLES `departments` WRITE;
/*!40000 ALTER TABLE `departments` DISABLE KEYS */;
INSERT INTO `departments` VALUES (2,'COMPUTER SCIENCE','Academic',NULL,'IMPROVING TECHNOLOGY','2026-09-08 07:55:17','2026-09-26 13:44:18');
/*!40000 ALTER TABLE `departments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employment_history`
--

DROP TABLE IF EXISTS `employment_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employment_history` (
  `history_id` int NOT NULL AUTO_INCREMENT,
  `staff_id` int NOT NULL,
  `employer` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `position` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `is_current` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`history_id`),
  KEY `fk_employment_history_staff_id` (`staff_id`),
  CONSTRAINT `fk_employment_history_staff_id` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`staff_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employment_history`
--

LOCK TABLES `employment_history` WRITE;
/*!40000 ALTER TABLE `employment_history` DISABLE KEYS */;
INSERT INTO `employment_history` VALUES (1,1,'Hjajjj','Teacher','2026-09-25','0000-00-00',0,'2026-09-25 14:19:28',NULL),(2,2,'Appoajaj','Terartat','2026-10-13','0000-00-00',0,'2026-10-13 18:03:42',NULL);
/*!40000 ALTER TABLE `employment_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `login_attempt_logs`
--

DROP TABLE IF EXISTS `login_attempt_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `login_attempt_logs` (
  `log_id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ip_address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `result` enum('Success','Failed','Blocked') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Failed',
  `reason` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`log_id`),
  KEY `idx_login_attempts_result` (`result`),
  KEY `idx_login_attempts_created` (`created_at`)
) ENGINE=MyISAM AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `login_attempt_logs`
--

LOCK TABLES `login_attempt_logs` WRITE;
/*!40000 ALTER TABLE `login_attempt_logs` DISABLE KEYS */;
INSERT INTO `login_attempt_logs` VALUES (1,'ecepateacher','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36 Edg/154.0.0.0','Failed','Invalid password','2026-10-05 16:43:41'),(2,'ecepateacher','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36 Edg/154.0.0.0','Failed','Invalid password','2026-10-05 16:43:44'),(3,'ecepateacher','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36 Edg/154.0.0.0','Failed','Invalid password','2026-10-05 16:43:53'),(4,'ecepateacher','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36 Edg/154.0.0.0','Failed','Invalid password','2026-10-05 16:43:59'),(5,'ecepateacher','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36 Edg/154.0.0.0','Failed','Invalid password','2026-10-05 16:44:05'),(6,'ecepateacher','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36 Edg/154.0.0.0','Failed','Invalid password','2026-10-05 16:44:05'),(7,'ecepateacher','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36 Edg/154.0.0.0','Failed','Invalid password','2026-10-05 16:44:05'),(8,'ecepateacher','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36 Edg/154.0.0.0','Failed','Invalid password','2026-10-05 16:44:06'),(9,'admin','192.168.100.60','Mozilla/5.0 (Linux; Android 14; Infinix X6532 Build/UP1A.231005.007; wv) AppleWebKit/537.36 (KHTML, like Gecko) Version/4.0 Chrome/154.0.8037.57 Mobile Safari/537.36','Failed','Invalid password','2026-10-05 16:54:16'),(10,'admin','192.168.100.60','Mozilla/5.0 (Linux; Android 14; Infinix X6532 Build/UP1A.231005.007; wv) AppleWebKit/537.36 (KHTML, like Gecko) Version/4.0 Chrome/154.0.8037.57 Mobile Safari/537.36','Failed','Invalid password','2026-10-05 17:24:02'),(11,'admin','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36 Edg/154.0.0.0','Failed','Invalid password','2026-10-05 17:55:45'),(12,'admin','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36 Edg/154.0.0.0','Failed','Invalid password','2026-10-05 17:55:47'),(13,'admin','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36 Edg/154.0.0.0','Failed','Invalid password','2026-10-05 17:56:07'),(14,'admin','10.20.1.32','Mozilla/5.0 (Linux; Android 14; Infinix X6532 Build/UP1A.231005.007; wv) AppleWebKit/537.36 (KHTML, like Gecko) Version/4.0 Chrome/154.0.8037.57 Mobile Safari/537.36','Failed','Invalid password','2026-10-13 13:36:02'),(15,'ghhh','192.168.22.242','Mozilla/5.0 (Linux; Android 14; Infinix X6532 Build/UP1A.231005.007; wv) AppleWebKit/537.36 (KHTML, like Gecko) Version/4.0 Chrome/155.0.8059.43 Mobile Safari/537.36','Failed','Invalid username or email','2026-10-16 05:26:03'),(16,'ghhh','192.168.22.242','Mozilla/5.0 (Linux; Android 14; Infinix X6532 Build/UP1A.231005.007; wv) AppleWebKit/537.36 (KHTML, like Gecko) Version/4.0 Chrome/155.0.8059.43 Mobile Safari/537.36','Failed','Invalid username or email','2026-10-16 05:26:07'),(17,'admin','192.168.22.242','Mozilla/5.0 (Linux; Android 14; Infinix X6532 Build/UP1A.231005.007; wv) AppleWebKit/537.36 (KHTML, like Gecko) Version/4.0 Chrome/155.0.8059.43 Mobile Safari/537.36','Failed','Invalid password','2026-10-16 05:32:10'),(18,'admin','192.168.199.26','Mozilla/5.0 (Linux; Android 14; Infinix X6532 Build/UP1A.231005.007; wv) AppleWebKit/537.36 (KHTML, like Gecko) Version/4.0 Chrome/155.0.8059.43 Mobile Safari/537.36','Failed','Invalid password','2026-10-27 04:50:51'),(19,'admin','10.40.1.192','Mozilla/5.0 (Linux; Android 14; Infinix X6532 Build/UP1A.231005.007; wv) AppleWebKit/537.36 (KHTML, like Gecko) Version/4.0 Chrome/155.0.8059.43 Mobile Safari/537.36','Failed','Invalid password','2026-10-29 05:42:43'),(20,'admin','10.40.1.192','Mozilla/5.0 (Linux; Android 14; Infinix X6532 Build/UP1A.231005.007; wv) AppleWebKit/537.36 (KHTML, like Gecko) Version/4.0 Chrome/155.0.8059.43 Mobile Safari/537.36','Failed','Invalid password','2026-10-29 05:43:01'),(21,'admin','10.40.1.192','Mozilla/5.0 (Linux; Android 14; Infinix X6532 Build/UP1A.231005.007; wv) AppleWebKit/537.36 (KHTML, like Gecko) Version/4.0 Chrome/155.0.8059.43 Mobile Safari/537.36','Failed','Invalid password','2026-10-29 06:05:47'),(22,'admin','10.40.1.192','Mozilla/5.0 (Linux; Android 14; Infinix X6532 Build/UP1A.231005.007; wv) AppleWebKit/537.36 (KHTML, like Gecko) Version/4.0 Chrome/155.0.8059.43 Mobile Safari/537.36','Failed','Invalid password','2026-10-29 06:21:39');
/*!40000 ALTER TABLE `login_attempt_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `login_security_settings`
--

DROP TABLE IF EXISTS `login_security_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `login_security_settings` (
  `id` int NOT NULL,
  `max_failed_attempts` int NOT NULL DEFAULT '5',
  `lockout_minutes` int NOT NULL DEFAULT '15',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `login_security_settings`
--

LOCK TABLES `login_security_settings` WRITE;
/*!40000 ALTER TABLE `login_security_settings` DISABLE KEYS */;
INSERT INTO `login_security_settings` VALUES (1,5,15,'2026-10-29 05:52:05');
/*!40000 ALTER TABLE `login_security_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `next_of_kin`
--

DROP TABLE IF EXISTS `next_of_kin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `next_of_kin` (
  `kin_id` int NOT NULL AUTO_INCREMENT,
  `staff_id` int NOT NULL,
  `full_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `relationship` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`kin_id`),
  KEY `fk_next_of_kin_staff_id` (`staff_id`),
  CONSTRAINT `fk_next_of_kin_staff_id` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`staff_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `next_of_kin`
--

LOCK TABLES `next_of_kin` WRITE;
/*!40000 ALTER TABLE `next_of_kin` DISABLE KEYS */;
INSERT INTO `next_of_kin` VALUES (1,2,'emito','brother','0788999990','aminit','2026-09-24 20:00:24','2026-10-29 09:22:11'),(2,1,'Emitu','Brother ','0766555544','Admin ','2026-09-25 14:17:39',NULL);
/*!40000 ALTER TABLE `next_of_kin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_requests`
--

DROP TABLE IF EXISTS `password_reset_requests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_requests` (
  `request_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `identifier` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('Pending','Approved','Rejected','Used') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Pending',
  `token_hash` char(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `expires_at` datetime DEFAULT NULL,
  `approved_by` int DEFAULT NULL,
  `approved_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`request_id`),
  KEY `idx_reset_status` (`status`),
  KEY `idx_reset_token` (`token_hash`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_requests`
--

LOCK TABLES `password_reset_requests` WRITE;
/*!40000 ALTER TABLE `password_reset_requests` DISABLE KEYS */;
INSERT INTO `password_reset_requests` VALUES (1,2,'ecepa.pg@gmail.com','Used','166afa0d15289ad015958671ad7ba15e35f9a58f6054b8fe60f382921e298d06','2026-09-12 04:11:26',1,'2026-09-12 03:11:26','2026-09-12 00:10:27'),(2,2,'ecepa.pg@gmail.com','Approved','ed8faa5c28c107c7f1801fcb9eff719675b866e9a1171f39560a8a79d5d7b542','2026-09-26 14:11:29',1,'2026-09-26 13:11:29','2026-09-26 10:09:55'),(3,2,'ecepa.pg@gmail.com','Approved','d7d1f608f06f461735518ec4470a261c5334f06f9b24293203433a62ed2324cd','2026-10-12 19:25:29',1,'2026-10-12 18:25:28','2026-10-12 15:24:12'),(4,2,'ecepa.pg@gmail.com','Used','9f18ec987836b003a1c80ba150f95681e029065ae9a55f9ff2ec58d82e46e0ca','2026-10-13 17:58:07',1,'2026-10-13 16:58:06','2026-10-13 13:56:06');
/*!40000 ALTER TABLE `password_reset_requests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qualifications`
--

DROP TABLE IF EXISTS `qualifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qualifications` (
  `qualification_id` int NOT NULL AUTO_INCREMENT,
  `staff_id` int NOT NULL,
  `qualification_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `level` enum('Certificate','Diploma','Degree','Postgraduate','Masters','Doctorate') COLLATE utf8mb4_unicode_ci NOT NULL,
  `institution` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `year_obtained` year DEFAULT NULL,
  `document_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`qualification_id`),
  KEY `fk_qualifications_staff_id` (`staff_id`),
  CONSTRAINT `fk_qualifications_staff_id` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`staff_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qualifications`
--

LOCK TABLES `qualifications` WRITE;
/*!40000 ALTER TABLE `qualifications` DISABLE KEYS */;
INSERT INTO `qualifications` VALUES (1,1,'Degree ','Degree','Gulu',2024,NULL,'2026-09-25 14:18:14',NULL);
/*!40000 ALTER TABLE `qualifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `responsibilities`
--

DROP TABLE IF EXISTS `responsibilities`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `responsibilities` (
  `responsibility_id` int NOT NULL AUTO_INCREMENT,
  `staff_id` int NOT NULL,
  `duty_title` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `allowance` decimal(10,2) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT NULL,
  `allowance_type_id` int DEFAULT NULL,
  PRIMARY KEY (`responsibility_id`),
  KEY `fk_responsibilities_staff_id` (`staff_id`),
  CONSTRAINT `fk_responsibilities_staff_id` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`staff_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `responsibilities`
--

LOCK TABLES `responsibilities` WRITE;
/*!40000 ALTER TABLE `responsibilities` DISABLE KEYS */;
INSERT INTO `responsibilities` VALUES (2,1,'Games mater','2026-10-13','2026-10-29',30000.00,'2026-10-13 18:56:27',NULL,1),(3,5,'Gross allowance','2026-10-13','2026-10-30',500000.00,'2026-10-13 19:50:48','2026-10-13 20:11:15',2);
/*!40000 ALTER TABLE `responsibilities` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `staff`
--

DROP TABLE IF EXISTS `staff`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `staff` (
  `staff_id` int NOT NULL AUTO_INCREMENT,
  `staff_no` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `first_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `gender` enum('Male','Female') COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `staff_type` enum('Teaching','Non-Teaching','Administration') COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('Active','On Leave','Suspended','Exited') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `date_of_birth` date DEFAULT NULL,
  `national_id` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `marital_status` enum('Single','Married','Divorced','Widowed') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `department_id` int DEFAULT NULL,
  `job_title` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `system_role` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date_joined` date NOT NULL,
  `photo_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`staff_id`),
  UNIQUE KEY `staff_no` (`staff_no`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `national_id` (`national_id`),
  KEY `fk_staff_department_id` (`department_id`),
  CONSTRAINT `fk_staff_department_id` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `staff`
--

LOCK TABLES `staff` WRITE;
/*!40000 ALTER TABLE `staff` DISABLE KEYS */;
INSERT INTO `staff` VALUES (1,'TOO1','ECEPA','GEORGE','Male',NULL,'ecepa.pg@gmail.com','Non-Teaching','Active',NULL,NULL,NULL,NULL,2,'IT OFFICER',NULL,'2002-02-22','/uploads/d85f751d-d9ad-4ccc-9b39-5a67e30549df.jpg','2026-09-08 06:57:24','2026-09-25 14:20:14'),(2,'ADMIN001','System','Administrator','Male','0778552226','okiror.pg@mail.com','Administration','Active','2026-10-29','Ffsgshsjsjsbshs','Single','Amint',2,'Administrator ',NULL,'2026-09-11','/uploads/c2262ec8-22cb-4496-837c-55a6549a8018.jpg','2026-09-11 02:33:05','2026-10-29 08:53:22'),(5,'DEMO300','Demo','Teacher','Male','0701111111','demo.teacher@example.com','Teaching','Active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-09-12',NULL,'2026-09-12 03:52:05',NULL),(6,'T002','Anguria  ','Timothy','Male',NULL,'anguriatimothy2@gmail.com','Teaching','Active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-09-25','/uploads/e1fb5915-3e53-4bc1-b17b-6dd3578243b8.jpg','2026-09-25 14:51:55',NULL);
/*!40000 ALTER TABLE `staff` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `staff_attendance`
--

DROP TABLE IF EXISTS `staff_attendance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `staff_attendance` (
  `attendance_id` bigint NOT NULL AUTO_INCREMENT,
  `staff_id` int NOT NULL,
  `attendance_date` date NOT NULL,
  `time_in` time DEFAULT NULL,
  `time_out` time DEFAULT NULL,
  `status` enum('Present','Absent','Late','On Leave','Official Duty') COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`attendance_id`),
  KEY `fk_staff_attendance_staff_id` (`staff_id`),
  CONSTRAINT `fk_staff_attendance_staff_id` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`staff_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `staff_attendance`
--

LOCK TABLES `staff_attendance` WRITE;
/*!40000 ALTER TABLE `staff_attendance` DISABLE KEYS */;
INSERT INTO `staff_attendance` VALUES (1,5,'2026-09-24','08:17:00','05:35:00','Present','2026-09-24 20:17:46',NULL),(2,5,'2026-09-26','14:30:00','16:33:00','Present','2026-09-26 13:29:28',NULL),(3,5,'2026-09-30','23:30:00','00:33:00','Present','2026-09-30 23:31:14',NULL),(4,5,'2026-09-30','08:32:00','04:32:00','Present','2026-09-30 23:32:33',NULL),(5,6,'2026-09-30','08:34:00','04:40:00','Present','2026-09-30 23:35:26',NULL),(6,6,'2026-09-30','02:44:00','04:49:00','Present','2026-09-30 23:44:34',NULL);
/*!40000 ALTER TABLE `staff_attendance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `staff_discipline`
--

DROP TABLE IF EXISTS `staff_discipline`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `staff_discipline` (
  `case_id` int NOT NULL AUTO_INCREMENT,
  `staff_id` int NOT NULL,
  `case_date` date NOT NULL,
  `offence` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `action_taken` enum('Verbal Warning','Written Warning','Suspension','Demotion','Dismissal','Cleared') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `handled_by` int DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`case_id`),
  KEY `fk_staff_discipline_staff_id` (`staff_id`),
  KEY `fk_staff_discipline_handled_by` (`handled_by`),
  CONSTRAINT `fk_staff_discipline_handled_by` FOREIGN KEY (`handled_by`) REFERENCES `staff` (`staff_id`),
  CONSTRAINT `fk_staff_discipline_staff_id` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`staff_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `staff_discipline`
--

LOCK TABLES `staff_discipline` WRITE;
/*!40000 ALTER TABLE `staff_discipline` DISABLE KEYS */;
INSERT INTO `staff_discipline` VALUES (1,2,'2026-02-12','Late submission of an administrative report','Cleared',2,'2026-09-25 14:29:00','2026-10-05 20:27:24');
/*!40000 ALTER TABLE `staff_discipline` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `staff_leave`
--

DROP TABLE IF EXISTS `staff_leave`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `staff_leave` (
  `leave_id` int NOT NULL AUTO_INCREMENT,
  `staff_id` int NOT NULL,
  `leave_type` enum('Annual','Sick','Maternity','Paternity','Compassionate','Study','Unpaid') COLLATE utf8mb4_unicode_ci NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `days_taken` int NOT NULL,
  `status` enum('Applied','Approved','Rejected','Cancelled') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Applied',
  `approved_by` int DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`leave_id`),
  KEY `fk_staff_leave_staff_id` (`staff_id`),
  KEY `fk_staff_leave_approved_by` (`approved_by`),
  CONSTRAINT `fk_staff_leave_approved_by` FOREIGN KEY (`approved_by`) REFERENCES `staff` (`staff_id`),
  CONSTRAINT `fk_staff_leave_staff_id` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`staff_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `staff_leave`
--

LOCK TABLES `staff_leave` WRITE;
/*!40000 ALTER TABLE `staff_leave` DISABLE KEYS */;
INSERT INTO `staff_leave` VALUES (1,1,'Sick','2026-09-11','2026-10-12',30,'Applied',NULL,'2026-09-11 02:22:40',NULL);
/*!40000 ALTER TABLE `staff_leave` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `subject_allocations`
--

DROP TABLE IF EXISTS `subject_allocations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `subject_allocations` (
  `allocation_id` int NOT NULL AUTO_INCREMENT,
  `staff_id` int NOT NULL,
  `subject_id` int NOT NULL,
  `class_id` int NOT NULL,
  `term_id` int NOT NULL,
  `periods_per_week` tinyint NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`allocation_id`),
  KEY `fk_subject_allocations_staff_id` (`staff_id`),
  KEY `fk_subject_allocations_subject_id` (`subject_id`),
  KEY `fk_subject_allocations_class_id` (`class_id`),
  KEY `fk_subject_allocations_term_id` (`term_id`),
  CONSTRAINT `fk_subject_allocations_class_id` FOREIGN KEY (`class_id`) REFERENCES `classes` (`class_id`),
  CONSTRAINT `fk_subject_allocations_staff_id` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`staff_id`),
  CONSTRAINT `fk_subject_allocations_subject_id` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`subject_id`),
  CONSTRAINT `fk_subject_allocations_term_id` FOREIGN KEY (`term_id`) REFERENCES `terms` (`term_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `subject_allocations`
--

LOCK TABLES `subject_allocations` WRITE;
/*!40000 ALTER TABLE `subject_allocations` DISABLE KEYS */;
INSERT INTO `subject_allocations` VALUES (1,5,1,1,1,3,'2026-09-24 20:09:09',NULL);
/*!40000 ALTER TABLE `subject_allocations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `subjects`
--

DROP TABLE IF EXISTS `subjects`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `subjects` (
  `subject_id` int NOT NULL AUTO_INCREMENT,
  `subject_code` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `subject_name` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `school_level` enum('Nursery','Primary','Secondary') COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_core` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`subject_id`),
  UNIQUE KEY `subject_code` (`subject_code`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `subjects`
--

LOCK TABLES `subjects` WRITE;
/*!40000 ALTER TABLE `subjects` DISABLE KEYS */;
INSERT INTO `subjects` VALUES (1,'011','ENG','Primary',0,'2026-09-24 20:05:39','2026-09-26 13:28:09'),(2,'001','MTC','Primary',1,'2026-09-24 20:09:44',NULL);
/*!40000 ALTER TABLE `subjects` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `terms`
--

DROP TABLE IF EXISTS `terms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `terms` (
  `term_id` int NOT NULL AUTO_INCREMENT,
  `academic_year` varchar(9) COLLATE utf8mb4_unicode_ci NOT NULL,
  `term_name` enum('Term 1','Term 2','Term 3') COLLATE utf8mb4_unicode_ci NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `is_current` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`term_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `terms`
--

LOCK TABLES `terms` WRITE;
/*!40000 ALTER TABLE `terms` DISABLE KEYS */;
INSERT INTO `terms` VALUES (1,'2026','Term 2','1016-02-22','2026-11-24',0,'2026-09-24 20:08:40','2026-10-05 19:56:04');
/*!40000 ALTER TABLE `terms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `trainings`
--

DROP TABLE IF EXISTS `trainings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `trainings` (
  `training_id` int NOT NULL AUTO_INCREMENT,
  `staff_id` int NOT NULL,
  `training_title` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `provider` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `certificate_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`training_id`),
  KEY `fk_trainings_staff_id` (`staff_id`),
  CONSTRAINT `fk_trainings_staff_id` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`staff_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `trainings`
--

LOCK TABLES `trainings` WRITE;
/*!40000 ALTER TABLE `trainings` DISABLE KEYS */;
/*!40000 ALTER TABLE `trainings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password_hash` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `full_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('Administrator','Head Teacher','Deputy Head Teacher','Teacher','Human Resource Officer','School Secretary','Accountant','Cook','Store Keeper') COLLATE utf8mb4_unicode_ci NOT NULL,
  `linked_id` int DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `last_login` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT NULL,
  `failed_login_attempts` int NOT NULL DEFAULT '0',
  `locked_until` datetime DEFAULT NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'admin','$2b$12$Ybb/gj/MwWXxpnSdl1p50.r0wv3ABF7GSF0Gyf3GoxFis6zhmvuw2','System Administrator','Administrator',2,1,'2026-10-29 09:21:46','2026-09-08 09:47:39','2026-10-13 19:11:35',0,NULL),(2,'ecepa','$2b$12$kZTQO3jRqT9Tet3YCGnhSu6PFhrRXjKM5vJdJg7euPuxR0.HJX/Eu','ECEPA GEORGE','Human Resource Officer',1,1,'2026-10-13 19:03:55','2026-09-11 03:23:01',NULL,0,NULL),(6,'demoteacher','$2b$12$xDoWeOZ0OFJ4lOexYoz/QOGaZDJIJYbcV9YAQlvcmf/fHuo5WEkWa','Demo Teacher','Head Teacher',5,1,'2026-09-12 03:52:07','2026-09-12 03:52:06','2026-10-27 08:00:10',0,NULL),(7,'ecepateacher','$2b$12$5lXMs3H0ymwCmscWlq.fOumEyP7.QFNAkwmGj9lASQkE3IPrviGiC','ECEPA GEORGE','Teacher',1,1,'2026-10-05 20:52:50','2026-09-18 09:09:49',NULL,0,NULL);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-27 12:57:44
