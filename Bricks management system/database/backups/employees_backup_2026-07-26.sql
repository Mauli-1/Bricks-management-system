mysqldump: [Warning] Using a password on the command line interface can be insecure.
-- MySQL dump 10.13  Distrib 8.0.44, for Linux (x86_64)
--
-- Host: localhost    Database: bms_db
-- ------------------------------------------------------
-- Server version	8.0.44-0ubuntu0.22.04.1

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
-- Table structure for table `employees`
--

DROP TABLE IF EXISTS `employees`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employees` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mobile` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `aadhar_number` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `photograph` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notary_pdf` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `father_name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cnic` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  `department_id` int DEFAULT NULL,
  `designation` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `joining_date` date DEFAULT NULL,
  `status` enum('active','inactive') COLLATE utf8mb4_unicode_ci DEFAULT 'active',
  PRIMARY KEY (`id`),
  KEY `department_id` (`department_id`),
  CONSTRAINT `employees_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employees`
--

LOCK TABLES `employees` WRITE;
/*!40000 ALTER TABLE `employees` DISABLE KEYS */;
INSERT INTO `employees` VALUES (1,'Muhammad Ali','03001234501','35201-1234501-1',NULL,NULL,NULL,'Haji Ahmed','35201-1234567-1','0300-1234567','House 12, Block A, Lahore',12,'Kiln Operator','2022-01-15','active'),(2,'Usman Khan','03011234502','35202-1234502-2',NULL,NULL,NULL,'Liaqat Khan','35202-2345678-2','0301-2345678','Street 5, Gujranwala',12,'Production Worker','2022-03-01','active'),(3,'Imran Hussain','03021234503','35203-1234503-3',NULL,NULL,NULL,'Ghulam Hussain','35203-3456789-3','0302-3456789','Village Chak 10, Sheikhupura',13,'Driver','2021-06-10','active'),(4,'Zahid Mehmood','03031234504','35204-1234504-4',NULL,NULL,NULL,'Mehmood Ali','35204-4567890-4','0303-4567890','Near Masjid, Kasur',14,'Mechanic','2020-11-20','active'),(5,'Tariq Iqbal','03041234505','35205-1234505-5',NULL,NULL,NULL,'Iqbal Ahmed','35205-5678901-5','0304-5678901','Colony Road, Faisalabad',15,'Office Manager','2019-08-05','active'),(6,'Asif Nawaz','03051234506','35206-1234506-6',NULL,NULL,NULL,'Nawaz Sharif','35206-6789012-6','0305-6789012','Model Town, Lahore',14,'QC Inspector','2023-02-14','active'),(7,'Bilal Ahmed','03061234507','35207-1234507-7',NULL,NULL,NULL,'Ahmed Raza','35207-7890123-7','0306-7890123','Gulberg, Lahore',12,'Production Supervisor','2021-05-01','active'),(8,'Ali Hassan','03071234508','35208-1234508-8',NULL,NULL,NULL,'Hassan Ahmed','35201-1111111-1','0311-1111001','Mohallah Islamabad, Lahore',12,'Kiln Worker','2021-03-10','active'),(9,'Shahid Iqbal','03081234509','35209-1234509-9',NULL,NULL,NULL,'Iqbal Hussain','35201-1111112-2','0311-1111002','Street 4, Model Town, Lahore',13,'Driver','2020-07-15','active'),(10,'Nadeem Butt','03091234510','35210-1234510-1',NULL,NULL,NULL,'Zulfiqar Butt','35201-1111113-3','0311-1111003','Ravi Road, Lahore',14,'Mechanic','2019-11-01','active'),(11,'Riaz Ahmed','03001234511','35211-1234511-2',NULL,NULL,NULL,'Ahmed Nawaz','35201-1111114-4','0311-1111004','Kot Lakhpat, Lahore',12,'Production Worker','2022-01-20','active'),(12,'Kamran Shah','03011234512','35212-1234512-3',NULL,NULL,NULL,'Shah Mehmood','35201-1111115-5','0311-1111005','Shahdara, Lahore',14,'Accountant','2021-09-05','active'),(13,'Wasim Akram','03021234513','35213-1234513-4',NULL,NULL,NULL,'Akram Gul','35201-1111116-6','0311-1111006','Township, Lahore',14,'QC Supervisor','2020-04-12','active'),(14,'Faisal Mehmood','03031234514','35214-1234514-5',NULL,NULL,NULL,'Mehmood Khan','35201-1111117-7','0311-1111007','Gulshan-e-Ravi, Lahore',14,'Security Guard','2023-02-01','active'),(15,'Zubair Ali','03041234515','35215-1234515-6',NULL,NULL,NULL,'Ali Raza','35201-1111118-8','0311-1111008','Badami Bagh, Lahore',14,'Packing Worker','2022-06-10','active'),(16,'Imtiaz Hussain','03051234516','35216-1234516-7',NULL,NULL,NULL,'Hussain Bakhsh','35201-1111119-9','0311-1111009','Ichhra, Lahore',12,'Kiln Operator','2021-05-25','active'),(17,'Waqar Ahmed','03061234517','35217-1234517-8',NULL,NULL,NULL,'Ahmed Raza','35201-1111120-0','0311-1111010','Harbanspura, Lahore',15,'Sales Executive','2023-01-15','active'),(18,'Javed Akhtar','03071234518','35218-1234518-9',NULL,NULL,NULL,'Akhtar Hussain','35202-2222221-1','0312-2221001','Chowburji, Lahore',12,'Production Worker','2020-08-01','active'),(19,'Pervaiz Khan','03081234519','35219-1234519-1',NULL,NULL,NULL,'Khan Bahadur','35202-2222222-2','0312-2221002','Samanabad, Lahore',13,'Driver','2021-02-14','active'),(20,'Naveed Hussain','03091234520','35220-1234520-2',NULL,NULL,NULL,'Hussain Ali','35202-2222223-3','0312-2221003','Walton Road, Lahore',14,'Electrician','2022-07-07','active'),(21,'Sajjad Mehmood','03001234521','35221-1234521-3',NULL,NULL,NULL,'Mehmood Akhtar','35202-2222224-4','0312-2221004','Multan Road, Lahore',14,'HR Officer','2019-12-01','active'),(22,'Aamir Siddiqui','03011234522','35222-1234522-4',NULL,NULL,NULL,'Siddiqui Ahmed','35202-2222225-5','0312-2221005','Sundar Industrial, Lahore',14,'QC Inspector','2023-03-20','active'),(23,'Babar Azam','03021234523','35223-1234523-5',NULL,NULL,NULL,'Azam Hussain','35202-2222226-6','0312-2221006','Gajjumata, Lahore',14,'Security Guard','2022-11-11','active'),(24,'Danish Raza','03031234524','35224-1234524-6',NULL,NULL,NULL,'Raza Ali','35202-2222227-7','0312-2221007','Bund Road, Lahore',14,'Packing Supervisor','2021-04-30','active'),(25,'Furqan Ahmed','03041234525','35225-1234525-7',NULL,NULL,NULL,'Ahmed Khan','35202-2222228-8','0312-2221008','Dharampura, Lahore',12,'Kiln Attendant','2020-10-05','active'),(26,'Ghulam Mustafa','03051234526','35226-1234526-8',NULL,NULL,NULL,'Mustafa Khan','35202-2222229-9','0312-2221009','Bhati Gate, Lahore',15,'Sales Officer','2023-04-01','active'),(27,'Hamid Raza','03061234527','35227-1234527-9',NULL,NULL,NULL,'Raza Hussain','35202-2222230-0','0312-2221010','Anarkali, Lahore',14,'Store Keeper','2021-08-15','active'),(28,'Ibrahim Shah','03071234528','35228-1234528-1',NULL,NULL,NULL,'Shah Nawaz','35203-3333331-1','0313-3331001','Shalimar, Lahore',12,'Kiln Worker','2022-09-01','active'),(29,'Junaid Ali','03081234529','35229-1234529-2',NULL,NULL,NULL,'Ali Hassan','35203-3333332-2','0313-3331002','Beghumpura, Lahore',13,'Driver','2020-03-25','inactive'),(30,'Khalid Rehman','03091234530','35230-1234530-3',NULL,NULL,NULL,'Rehman Gul','35203-3333333-3','0313-3331003','Mozang, Lahore',14,'Welder','2021-07-19','active'),(31,'Latif Butt','03001234531','35231-1234531-4',NULL,NULL,NULL,'Butt Saab','35203-3333334-4','0313-3331004','Sheranwala Gate, Lahore',14,'Clerk','2022-12-01','active'),(32,'Mansoor Ahmed','03011234532','35232-1234532-5',NULL,NULL,NULL,'Ahmed Butt','35203-3333335-5','0313-3331005','Azam Cloth Market, Lahore',14,'Inspector','2020-06-10','active'),(33,'Naeem Shahid','03021234533','35233-1234533-6',NULL,NULL,NULL,'Shahid Iqbal','35203-3333336-6','0313-3331006','Gulberg III, Lahore',14,'Guard Supervisor','2021-01-01','active'),(34,'Omer Farooq','03031234534','35234-1234534-7',NULL,NULL,NULL,'Farooq Ahmed','35203-3333337-7','0313-3331007','Cavalry Ground, Lahore',14,'Packing Worker','2023-05-10','active'),(35,'Parvez Elahi','03041234535','35235-1234535-8',NULL,NULL,NULL,'Elahi Khan','35203-3333338-8','0313-3331008','Mustafaabad, Lahore',14,'Kiln Helper','2022-04-04','active'),(36,'Qasim Raza','03051234536','35236-1234536-9',NULL,NULL,NULL,'Raza Butt','35203-3333339-9','0313-3331009','Raiwind Road, Lahore',15,'Sales Coordinator','2020-11-20','active'),(37,'Rashid Mehmood','03061234537','35237-1234537-1',NULL,NULL,NULL,'Mehmood Butt','35203-3333340-0','0313-3331010','Chungi Amar Sidhu, Lahore',14,'Store Assistant','2021-10-15','active'),(38,'Saeed Ahmad','03071234538','35238-1234538-2',NULL,NULL,NULL,'Ahmad Shah','35204-4444441-1','0314-4441001','Hanjarwal, Lahore',12,'Production Worker','2023-06-01','active'),(39,'Tahir Mahmood','03081234539','35239-1234539-3',NULL,NULL,NULL,'Mahmood Ali','35204-4444442-2','0314-4441002','Sundar, Lahore',13,'Driver','2022-02-28','active'),(40,'Umar Hayat','03091234540','35240-1234540-4',NULL,NULL,NULL,'Hayat Khan','35204-4444443-3','0314-4441003','Ferozpur Road, Lahore',13,'Generator Operator','2021-03-31','active'),(41,'Jamirahmad Mulani','09309169176','545454545454','6a175b9c9c1748f68942c7c3858755d3.jpeg',NULL,'2003-02-04','vfg bdgvrsde','','09309169176','sdifvndfv',14,'wefdfjkdfjk','2026-06-17','inactive'),(42,'Jamirahmad Mulani','09309169176','545454545454','3cd4e9d1d8084aefae315f7a92c2b99d.jpeg',NULL,'2004-02-19','dilawar','','1234567890','07',15,NULL,'2026-06-18','active');
/*!40000 ALTER TABLE `employees` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-07-26  0:59:05
