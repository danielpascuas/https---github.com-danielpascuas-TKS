-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: checklist_equipos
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
-- Table structure for table `checklist_equipos`
--

DROP TABLE IF EXISTS `checklist_equipos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `checklist_equipos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `placa` varchar(50) DEFAULT NULL,
  `serial` varchar(100) DEFAULT NULL,
  `responsable` varchar(100) DEFAULT NULL,
  `direccion_ip` varchar(45) DEFAULT NULL,
  `admin_crear` varchar(10) DEFAULT NULL,
  `admin_pass` varchar(10) DEFAULT NULL,
  `user_std` varchar(10) DEFAULT NULL,
  `restricciones` varchar(10) DEFAULT NULL,
  `grupo` varchar(100) DEFAULT NULL,
  `nombre_equipo` varchar(100) DEFAULT NULL,
  `ip_config` varchar(45) DEFAULT NULL,
  `logos` varchar(10) DEFAULT NULL,
  `unidad_p` varchar(10) DEFAULT NULL,
  `unidad_w` varchar(10) DEFAULT NULL,
  `unidad_m` varchar(10) DEFAULT NULL,
  `unidad_y` varchar(10) DEFAULT NULL,
  `unidad_z` varchar(10) DEFAULT NULL,
  `proxy` varchar(10) DEFAULT NULL,
  `drive` varchar(10) DEFAULT NULL,
  `bios_audio` varchar(10) DEFAULT NULL,
  `bios_wifi` varchar(10) DEFAULT NULL,
  `bios_pass` varchar(10) DEFAULT NULL,
  `antivirus` varchar(10) DEFAULT NULL,
  `usb` varchar(10) DEFAULT NULL,
  `panel` varchar(10) DEFAULT NULL,
  `programas` varchar(10) DEFAULT NULL,
  `fondo` varchar(10) DEFAULT NULL,
  `objetos` varchar(10) DEFAULT NULL,
  `desinstalar` varchar(10) DEFAULT NULL,
  `observaciones` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `serial` (`serial`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `checklist_equipos`
--

LOCK TABLES `checklist_equipos` WRITE;
/*!40000 ALTER TABLE `checklist_equipos` DISABLE KEYS */;
INSERT INTO `checklist_equipos` VALUES (3,'0054-1','1CZ11305SF','P1-CRX-105 / CLAUDIA  CALDERON ','10.10.1.31','si','si','si','si','si','si','si','si','si','no','no','no','no','si','si','si','si','si','si','si','si','si','si','si','si','','2025-12-18 21:17:22'),(5,'00424','MXL4280PW2','P1-FARM-04/ VICTOR','10.10.1.63','si','si','si','si','si','si','si','si','si','no','no','si','no','si','si','si','si','no','si','si','si','si','si','si','si','','2025-12-22 16:15:38'),(6,'SIN','MXL4240HSC','P1-FAR-05 / LILIANA GALLEGO','10.10.1.64','si','si','si','si','si','si','si','si','si','no','no','no','no','si','si','si','si','si','si','si','si','si','si','si','si','','2025-12-23 19:44:32'),(8,'1302','MXL7081PDV','P3-THU-01 / Alex','10.10.1.166','si','si','si','si','si','si','si','si','si','no','no','si','no','si','si','no','no','si','si','no','si','no','si','si','no','Equipo del área de talento humano','2025-12-24 16:05:39'),(9,'04068','MP2B4V62','	P1-SIS-05 / Daniel pascuas','10.10.1.202','si','si','si',NULL,'si','si','si','si','si','si','si','si','si','si','si','no','no','no','si','no','no','no','no','no','no','Computador ubicado En oficina de sistemas','2025-12-24 19:24:31'),(12,'51XG','MXL93251XG','P1-FAC-LABORATO / NESTOR GESTOR FACTURACION','10.10.1.77','si','si','si','si','si','si','si','si','no','si','no','no','si','si','si','no','si','no',NULL,'si','si','si','si','si','si','EQUIPO DE ABC','2026-01-19 21:11:14'),(13,'22G5','MXL74022G5','P1-ARMADO-PASANTES-PASILLO / TATIANA  OBALLE','10.10.2.108','si','si','si','si','si','si','si','si','no','si','no','no','si','si','si','no','no','no','si','no','no','no','no','no','no','equipo de la empresa ABC','2026-01-28 15:50:05'),(14,'0ZND','MXL8050ZND','P1-REANIMACIO-01','10.10.1.46','si','si','si','si','si','si','si','si','no','no','no','no','no','si','si','si','si','si','si','si','si','si','si','si','si','Computador de ABC','2026-02-02 21:36:10');
/*!40000 ALTER TABLE `checklist_equipos` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-02-05 16:37:57
