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
-- Table structure for table `payroll`
--

DROP TABLE IF EXISTS `payroll`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payroll` (
  `id` int NOT NULL AUTO_INCREMENT,
  `employee_id` int DEFAULT NULL,
  `department_type` enum('Maker','Carrier','Converter','Transporter','Other') COLLATE utf8mb4_unicode_ci DEFAULT 'Other',
  `total_bricks` int DEFAULT '0',
  `rate_per_100` decimal(10,2) DEFAULT '0.00',
  `calculated_salary` decimal(10,2) DEFAULT '0.00',
  `month` int DEFAULT NULL,
  `year` int DEFAULT NULL,
  `basic_salary` decimal(10,2) DEFAULT NULL,
  `advance_amount` decimal(10,2) DEFAULT '0.00',
  `deductions` decimal(10,2) DEFAULT '0.00',
  `net_salary` decimal(10,2) DEFAULT NULL,
  `payment_date` date DEFAULT NULL,
  `payment_type` enum('weekly','advance','monthly') COLLATE utf8mb4_unicode_ci DEFAULT 'monthly',
  `status` enum('pending','paid') COLLATE utf8mb4_unicode_ci DEFAULT 'pending',
  `notes` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`),
  KEY `employee_id` (`employee_id`),
  CONSTRAINT `payroll_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=59 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payroll`
--

LOCK TABLES `payroll` WRITE;
/*!40000 ALTER TABLE `payroll` DISABLE KEYS */;
INSERT INTO `payroll` VALUES (1,1,'Other',0,0.00,0.00,5,2026,25000.00,2000.00,500.00,22500.00,'2026-05-31','monthly','paid',NULL),(2,2,'Other',0,0.00,0.00,5,2026,20000.00,0.00,200.00,19800.00,'2026-05-31','monthly','paid',NULL),(3,3,'Other',0,0.00,0.00,5,2026,22000.00,1000.00,300.00,20700.00,'2026-05-31','monthly','paid',NULL),(4,4,'Other',0,0.00,0.00,5,2026,28000.00,0.00,500.00,27500.00,'2026-05-31','monthly','paid',NULL),(5,5,'Other',0,0.00,0.00,5,2026,35000.00,0.00,1000.00,34000.00,'2026-05-31','monthly','paid',NULL),(6,1,'Other',0,0.00,0.00,6,2026,25000.00,5000.00,0.00,20000.00,'2026-06-07','advance','paid',NULL),(7,2,'Other',0,0.00,0.00,6,2026,20000.00,0.00,0.00,20000.00,NULL,'monthly','pending',NULL),(8,1,'Other',0,0.00,0.00,3,2026,25000.00,0.00,500.00,24500.00,'2026-03-31','monthly','paid','March salary'),(9,2,'Other',0,0.00,0.00,3,2026,22000.00,0.00,200.00,21800.00,'2026-03-31','monthly','paid','March salary'),(10,3,'Other',0,0.00,0.00,3,2026,28000.00,1000.00,0.00,27000.00,'2026-03-31','monthly','paid','March salary'),(11,4,'Other',0,0.00,0.00,3,2026,20000.00,0.00,400.00,19600.00,'2026-03-31','monthly','paid','March salary'),(12,5,'Other',0,0.00,0.00,3,2026,18000.00,0.00,0.00,18000.00,'2026-03-31','monthly','paid','March salary'),(13,6,'Other',0,0.00,0.00,3,2026,30000.00,0.00,600.00,29400.00,'2026-03-31','monthly','paid','March salary'),(14,7,'Other',0,0.00,0.00,3,2026,15000.00,0.00,0.00,15000.00,'2026-03-31','monthly','paid','March salary'),(15,1,'Other',0,0.00,0.00,4,2026,25000.00,3000.00,500.00,21500.00,'2026-04-30','monthly','paid','April salary'),(16,2,'Other',0,0.00,0.00,4,2026,22000.00,0.00,200.00,21800.00,'2026-04-30','monthly','paid','April salary'),(17,3,'Other',0,0.00,0.00,4,2026,28000.00,0.00,300.00,27700.00,'2026-04-30','monthly','paid','April salary'),(18,4,'Other',0,0.00,0.00,4,2026,20000.00,2000.00,0.00,18000.00,'2026-04-30','monthly','paid','April salary'),(19,5,'Other',0,0.00,0.00,4,2026,18000.00,0.00,200.00,17800.00,'2026-04-30','monthly','paid','April salary'),(20,6,'Other',0,0.00,0.00,4,2026,30000.00,0.00,0.00,30000.00,'2026-04-30','monthly','paid','April salary'),(21,8,'Other',0,0.00,0.00,4,2026,16000.00,0.00,0.00,16000.00,'2026-04-30','monthly','paid','April salary'),(22,9,'Other',0,0.00,0.00,4,2026,19000.00,0.00,300.00,18700.00,'2026-04-30','monthly','paid','April salary'),(23,1,'Other',0,0.00,0.00,4,2026,0.00,5000.00,0.00,-5000.00,'2026-04-10','advance','paid','Advance against salary'),(24,3,'Other',0,0.00,0.00,4,2026,0.00,3000.00,0.00,-3000.00,'2026-04-15','advance','paid','Medical emergency advance'),(25,1,'Other',0,0.00,0.00,5,2026,25000.00,2000.00,500.00,22500.00,'2026-05-31','monthly','paid',NULL),(26,2,'Other',0,0.00,0.00,5,2026,22000.00,0.00,0.00,22000.00,'2026-05-31','monthly','paid',NULL),(27,3,'Other',0,0.00,0.00,5,2026,28000.00,1000.00,300.00,26700.00,'2026-05-31','monthly','paid',NULL),(28,4,'Other',0,0.00,0.00,5,2026,20000.00,0.00,200.00,19800.00,'2026-05-31','monthly','paid',NULL),(29,5,'Other',0,0.00,0.00,5,2026,18000.00,0.00,0.00,18000.00,'2026-05-31','monthly','paid',NULL),(30,6,'Other',0,0.00,0.00,5,2026,30000.00,0.00,500.00,29500.00,'2026-05-31','monthly','paid',NULL),(31,7,'Other',0,0.00,0.00,5,2026,15000.00,0.00,0.00,15000.00,'2026-05-31','monthly','paid',NULL),(32,8,'Other',0,0.00,0.00,5,2026,16000.00,1000.00,0.00,15000.00,'2026-05-31','monthly','paid',NULL),(33,9,'Other',0,0.00,0.00,5,2026,19000.00,0.00,0.00,19000.00,'2026-05-31','monthly','paid',NULL),(34,10,'Other',0,0.00,0.00,5,2026,17000.00,0.00,300.00,16700.00,'2026-05-31','monthly','paid',NULL),(35,11,'Other',0,0.00,0.00,5,2026,21000.00,0.00,0.00,21000.00,'2026-05-31','monthly','paid',NULL),(36,12,'Other',0,0.00,0.00,5,2026,24000.00,2000.00,400.00,21600.00,'2026-05-31','monthly','paid',NULL),(37,1,'Other',0,0.00,0.00,5,2026,0.00,6000.00,0.00,-6000.00,'2026-05-07','weekly','paid','Week 1'),(38,2,'Other',0,0.00,0.00,5,2026,0.00,5000.00,0.00,-5000.00,'2026-05-07','weekly','paid','Week 1'),(39,4,'Other',0,0.00,0.00,5,2026,0.00,4500.00,0.00,-4500.00,'2026-05-14','weekly','paid','Week 2'),(40,5,'Other',0,0.00,0.00,5,2026,0.00,4000.00,0.00,-4000.00,'2026-05-14','weekly','paid','Week 2'),(41,1,'Other',0,0.00,0.00,6,2026,25000.00,5000.00,0.00,20000.00,'2026-06-07','advance','paid','June advance'),(42,2,'Other',0,0.00,0.00,6,2026,22000.00,0.00,0.00,22000.00,NULL,'monthly','pending',NULL),(43,3,'Other',0,0.00,0.00,6,2026,28000.00,0.00,300.00,27700.00,NULL,'monthly','pending',NULL),(44,4,'Other',0,0.00,0.00,6,2026,20000.00,1000.00,200.00,18800.00,NULL,'monthly','pending',NULL),(45,5,'Other',0,0.00,0.00,6,2026,18000.00,0.00,0.00,18000.00,NULL,'monthly','pending',NULL),(46,6,'Other',0,0.00,0.00,6,2026,30000.00,0.00,500.00,29500.00,NULL,'monthly','pending',NULL),(47,7,'Other',0,0.00,0.00,6,2026,15000.00,0.00,0.00,15000.00,'2026-06-21','monthly','paid',NULL),(48,8,'Other',0,0.00,0.00,6,2026,16000.00,0.00,0.00,16000.00,NULL,'monthly','pending',NULL),(49,9,'Other',0,0.00,0.00,6,2026,19000.00,2000.00,0.00,17000.00,NULL,'monthly','pending',NULL),(50,10,'Other',0,0.00,0.00,6,2026,17000.00,0.00,200.00,16800.00,NULL,'monthly','pending',NULL),(51,11,'Other',0,0.00,0.00,6,2026,21000.00,0.00,0.00,21000.00,NULL,'monthly','pending',NULL),(52,12,'Other',0,0.00,0.00,6,2026,24000.00,0.00,400.00,23600.00,'2026-06-17','monthly','paid',NULL),(53,13,'Other',0,0.00,0.00,6,2026,26000.00,0.00,0.00,26000.00,'2026-06-17','monthly','paid',''),(54,14,'Other',0,0.00,0.00,6,2026,18500.00,0.00,300.00,18200.00,'2026-06-17','monthly','paid',NULL),(55,15,'Other',0,0.00,0.00,6,2026,22000.00,0.00,0.00,22000.00,'2026-06-17','monthly','paid',NULL),(56,16,'Other',0,0.00,0.00,6,2026,20000.00,1500.00,0.00,18500.00,'2026-06-17','monthly','paid',NULL),(57,7,'Other',0,0.00,0.00,1,2026,12000.00,12000.00,2300.00,-2300.00,'2026-06-17','monthly','paid','qwasdhjgsadwsvtrb jf    bv'),(58,36,'Carrier',12000,1222.00,146640.00,1,2026,146640.00,1000.00,1999.00,143641.00,'2026-12-12','weekly','paid','drjnksfvsdf nsjsdrf wefj ');
/*!40000 ALTER TABLE `payroll` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-07-26  2:26:37
