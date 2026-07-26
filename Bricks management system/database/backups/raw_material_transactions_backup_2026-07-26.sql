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
-- Table structure for table `raw_material_transactions`
--

DROP TABLE IF EXISTS `raw_material_transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `raw_material_transactions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `material_id` int DEFAULT NULL,
  `transaction_type` enum('in','out') COLLATE utf8mb4_unicode_ci DEFAULT 'in',
  `quantity` decimal(10,2) DEFAULT NULL,
  `date` date DEFAULT NULL,
  `reference` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`),
  KEY `material_id` (`material_id`),
  CONSTRAINT `raw_material_transactions_ibfk_1` FOREIGN KEY (`material_id`) REFERENCES `raw_materials` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `raw_material_transactions`
--

LOCK TABLES `raw_material_transactions` WRITE;
/*!40000 ALTER TABLE `raw_material_transactions` DISABLE KEYS */;
INSERT INTO `raw_material_transactions` VALUES (1,1,'in',5000.00,'2026-06-05','PO-001','Purchase from Al-Madina'),(2,1,'out',2000.00,'2026-06-11','PRD-101','Used in production batch 101'),(3,2,'in',3000.00,'2026-06-08','PO-002','Purchase from Punjab Sand Traders'),(4,3,'in',2000.00,'2026-06-10','PO-003','Coal purchase for kiln'),(5,3,'out',800.00,'2026-06-13','KLN-001','Kiln firing consumption'),(6,1,'in',8000.00,'2026-04-05','PO-004','Clay purchase April'),(7,1,'out',5000.00,'2026-04-10','PRD-102','Production batch 102'),(8,2,'in',4000.00,'2026-04-08','PO-005','Sand April'),(9,3,'in',3000.00,'2026-04-10','PO-006','Coal April'),(10,3,'out',1500.00,'2026-04-15','KLN-002','Kiln consumption'),(11,1,'in',6000.00,'2026-04-20','PO-007','Clay April batch 2'),(12,1,'out',4000.00,'2026-04-25','PRD-103','Production batch 103'),(13,4,'in',1500.00,'2026-04-12','PO-008','Rice husk April'),(14,4,'out',800.00,'2026-04-28','KLN-003','Kiln fuel usage'),(15,1,'in',9000.00,'2026-05-05','PO-009','Clay May batch 1'),(16,3,'in',4000.00,'2026-05-08','PO-010','Coal May'),(17,3,'out',2500.00,'2026-05-15','KLN-004','Kiln May firing'),(18,1,'out',6000.00,'2026-05-20','PRD-104','Production batch 104'),(19,2,'in',5000.00,'2026-05-02','PO-011','Sand May'),(20,2,'out',3000.00,'2026-05-25','PRD-105','Mixed in production 105'),(21,1,'in',10000.00,'2026-06-03','PO-012','Clay June batch 1'),(22,3,'in',5000.00,'2026-06-05','PO-013','Coal June'),(23,3,'out',2000.00,'2026-06-10','KLN-005','Kiln June consumption'),(24,1,'out',7000.00,'2026-06-12','PRD-106','Production batch 106'),(25,4,'in',1500.00,'2026-06-10','PO-014','Rice husk June');
/*!40000 ALTER TABLE `raw_material_transactions` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-07-26 12:00:25
