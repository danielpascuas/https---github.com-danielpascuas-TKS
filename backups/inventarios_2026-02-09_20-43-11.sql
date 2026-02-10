-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: inventarios
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `inventario_equipos`
--

DROP TABLE IF EXISTS `inventario_equipos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `inventario_equipos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `dispositivo` varchar(100) DEFAULT NULL,
  `ip_ethernet` varchar(50) NOT NULL,
  `dependencia` varchar(100) DEFAULT NULL,
  `nombre_equipo` varchar(100) DEFAULT NULL,
  `responsable` varchar(100) DEFAULT NULL,
  `ip` varchar(45) DEFAULT NULL,
  `office` varchar(50) DEFAULT NULL,
  `sistema_operativo` varchar(100) DEFAULT NULL,
  `antivirus` varchar(100) DEFAULT NULL,
  `marca` varchar(100) DEFAULT NULL,
  `modelo` varchar(100) DEFAULT NULL,
  `serial` varchar(100) DEFAULT NULL,
  `placa` varchar(50) DEFAULT NULL,
  `disco_duro` varchar(100) DEFAULT NULL,
  `procesador` varchar(100) DEFAULT NULL,
  `memoria_ram` varchar(50) DEFAULT NULL,
  `modelo_pantalla` varchar(100) DEFAULT NULL,
  `serial_pantalla` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `serial` (`serial`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventario_equipos`
--

LOCK TABLES `inventario_equipos` WRITE;
/*!40000 ALTER TABLE `inventario_equipos` DISABLE KEYS */;
INSERT INTO `inventario_equipos` VALUES (1,'COMPUTADOR','','CONSULTA EXTERNA 105','P1-CRX-105','CLAUDIA  CALDERON ','10.10.1.31','NO','Windows 11 Pro','si','HP','HP ProDesk 400 G7 SFF','1CZ11305SF','0054-1','SSD 512 GB','Intel(R) Core(TM) i5-10500 CPU @ 3.10GHz','DIMM 8 GB','V214a','CNC0202NJN','2025-12-18 21:01:03'),(2,'PORTATLIL','','SISTEMAS','P1-SIST-05','Daniel pascuas','10.10.4.163','office 365','Windows 11 pro','si','ASUS','X450L','E6N0CX060039264','1563','SSD SATA 256 GB','Intel (R)Core(TM) i7-4510U CPU 2.00GHz',' 8 gb','','','2025-12-19 14:42:24'),(3,'COMPUTADOR','','FARMACIA','P1-FARM-04','VICTOR ','10.10.1.63','SI','Windows 11 Pro','si','HP','HP ProDesk 600 G1 DM Business PC','MXL4280PW2','00424','SSD 256','Intel(R) Core(TM) i3-4130T CPU @ 2.90GHz','8 GB','','','2025-12-22 16:13:38'),(4,'COMPUTADOR','','FARMACIA','P1-FARM-05','LILIANA GALLEGO','10.10.1.64','OFFICE 365','Windows 11 Pro','si','HP','HP ProDesk 600 G1 DM Business PC','MXL4240HSC ','SIN','SSD 256','Intel(R) Core(TM) i3-4130T CPU @ 2.90GHz','4 GB','','','2025-12-23 19:48:53'),(5,'COMPUTADOR','','Administración talento humano','P3-THU-01','Alex ','10.10.1.166','OFFICE 365','Windows 11 Pro','','hp','HP ProOne 600 G2','MXL7081PDV','1302','SSD 256','Intel(R) Core(TM) i3-6100T CPU @ 3.20GHz ','8 GB','','','2025-12-24 16:05:44'),(6,'COMPUDADOR ','','SISTEMAS','P1-SIST-05','Daniel Pascuas Bermudez','10.10.1.202','office 365','Windows 11 pro','si','hp','12SD002ALS','MP2B4V62','4068','SSD NVMe 512 gb','13th Gen Intel(R) Core(TM) i5-13420H (2.10 GHz)','16 GB','','','2025-12-24 19:22:02'),(7,'PORTATLIL','','SISTEMAS','P1-SIST-05','diniel sistemas ','','office 365','Windows 11 pro','si','DELL','Latitude 3550','B4HN544','4073','SSD NVMe 512 gb','13th Gen Intel(R) Core(TM) i5-1335U, 1300 Mhz, 10 procesadores principales, 12 procesadores lógicos','16 GB','','','2025-12-26 00:19:53');
/*!40000 ALTER TABLE `inventario_equipos` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-02-09 14:43:11
