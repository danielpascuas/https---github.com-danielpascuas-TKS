-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: inventario_pc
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
-- Table structure for table `equipos`
--

DROP TABLE IF EXISTS `equipos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `equipos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `hostname` varchar(100) DEFAULT NULL,
  `usuario` varchar(100) DEFAULT NULL,
  `fabricante` varchar(100) DEFAULT NULL,
  `modelo` varchar(100) DEFAULT NULL,
  `serial_placa` varchar(100) DEFAULT NULL,
  `serial_bios` varchar(100) DEFAULT NULL,
  `procesador` varchar(150) NOT NULL,
  `memoria_gb` varchar(30) NOT NULL,
  `disco_modelo` varchar(150) DEFAULT NULL,
  `disco_serial` varchar(100) DEFAULT NULL,
  `sistema_operativo` varchar(100) DEFAULT NULL,
  `office_instalado` varchar(2) NOT NULL,
  `office_producto` varchar(100) NOT NULL,
  `office_version` varchar(40) NOT NULL,
  `fecha_registro` timestamp NOT NULL DEFAULT current_timestamp(),
  `ip_ethernet` varchar(30) NOT NULL,
  `fecha_actualizacion` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `serial_placa` (`serial_placa`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `equipos`
--

LOCK TABLES `equipos` WRITE;
/*!40000 ALTER TABLE `equipos` DISABLE KEYS */;
INSERT INTO `equipos` VALUES (2,'SERVER-PROSOFT','','HP','HP ProDesk 400 G7 Small Form Factor PC','1CZ11305M3',NULL,'Intel(R) Core(TM) i5-10500 CPU @ 3.10GHz','15,78','VK000960GWSRT','S4NBNA0R708604','Microsoft Windows Server 2016 Standard','NO','','','2026-01-06 16:39:46','10.10.1.200','2026-01-07 10:32:28'),(3,'SALUDMENTAL001','SALUD MENTAL 001','HP','HP ProOne 400 G4 AiO','8CG91139WH',NULL,'Intel(R) Core(TM) i5-8500T CPU @ 2.10GHz','7,78','Patriot Burst Elite 240GB','PBELIBA22050523995','Microsoft Windows 11 Pro','','','','2026-01-06 16:45:21','',NULL),(4,'DESKTOP-VVRVR5L','HOSPITAL','Dell Inc.','Latitude 3550','B4HN544',NULL,'13th Gen Intel(R) Core(TM) i5-1335U','13,45','BM9C1 Samsung 512GB','0025_3875_4100_4FC9.','Microsoft Windows 11 Pro','','','','2026-01-06 16:51:10','',NULL),(6,'IDHDG_SISTEMAS_','Soporte','HP','HP Pro SFF 280 G9 Desktop PC','4CE514C6DP',NULL,'13th Gen Intel(R) Core(TM) i5-13500','7,69','NVMe WD PC SN5000S SDEPNSJ-512G-1006','E823_8FA6_BF53_0001_001B_444A_41F9_AACD.','Microsoft Windows 11 Pro','SI','Microsoft 365 Apps','16.0.19426.20218','2026-01-06 19:56:38','',NULL),(7,'P1-FARM-05','HOSPITAL','Hewlett-Packard','HP ProDesk 600 G1 DM','MXL4240HSC',NULL,'Intel(R) Core(TM) i3-4130T CPU @ 2.90GHz','3.9','GS-256','GD50812080249','Microsoft Windows 11 Pro','SI','Microsoft 365 Apps','16.0.19426.20218','2026-01-06 21:49:23','',NULL),(8,'DESKTOP-S6KLS1N','HOME','LENOVO','10NS0010US','MJ060RVU',NULL,'Intel(R) Core(TM) i5-6500 CPU @ 3.20GHz','7.9','ADATA SU650','2P142LA589DJ','Microsoft Windows 10 Pro','SI','Microsoft 365 Apps','16.0.19426.20218','2026-01-06 21:59:28','',NULL),(9,'DESKTOP-TQCB8QT','HOSPITAL','Hewlett-Packard','HP ProDesk 600 G1 DM','MXL4280PW2',NULL,'Intel(R) Core(TM) i3-4130T CPU @ 2.90GHz','7,91','GS-256','GD50812080151','Microsoft Windows 11 Pro','SI','Microsoft 365 Apps','16.0.19426.20218','2026-01-06 22:01:15','',NULL),(10,'P1-FAR-043','92-1','HP','HP ProDesk 400 G7 Small Form Factor PC','1CZ11305QT',NULL,'Intel(R) Core(TM) i5-10500 CPU @ 3.10GHz','7.78','SAMSUNG MZVLQ512HALU-000H1','0025_38A2_11B9_CFAC.','Microsoft Windows 11 Pro','SI','Microsoft 365 Apps','16.0.19328.20178','2026-01-06 22:05:41','',NULL),(11,'P1-FAR-041','FARMACIA_AUX_02','HP','HP ProDesk 400 G7 Small Form Factor PC','1CZ11305S4',NULL,'Intel(R) Core(TM) i5-10500 CPU @ 3.10GHz','7.37','SAMSUNG MZVLQ512HALU-000H1','0025_38A2_11B9_D1B0.','Microsoft Windows 11 Pro','NO','','','2026-01-06 22:08:37','',NULL),(12,'P1-FAR-042','17-1','HP','HP ProDesk 400 G7 Small Form Factor PC','1CZ11305QQ',NULL,'Intel(R) Core(TM) i5-10500 CPU @ 3.10GHz','7.37','SAMSUNG MZVLQ512HALU-000H1','0025_38A2_11B9_CFAE.','Microsoft Windows 11 Pro','NO','','','2026-01-06 22:18:31','',NULL),(13,'P2-CIR-REC-MED-','CIRUGIA RECUPERACION','HP','HP ProOne 400 G2 20-in Non-Touch AiO','MXL7081PD6',NULL,'Intel(R) Core(TM) i3-6100T CPU @ 3.20GHz','7,9','TOSHIBA MQ01ACF050','           178YCFP7T','Microsoft Windows 11 Pro','SI','Microsoft 365 Apps','16.0.19426.20218','2026-01-07 13:55:37','',NULL),(14,'RECUPERA_03','Medicos Recuperación','HP','HP ProDesk 400 G7 Small Form Factor PC','1CZ11305PV',NULL,'Intel(R) Core(TM) i5-10500 CPU @ 3.10GHz','7,78','SAMSUNG MZVLQ512HALU-000H1','0025_38A2_11B9_D012.','Microsoft Windows 11 Pro','SI','Microsoft 365 Apps','16.0.19127.20240','2026-01-07 13:58:14','',NULL),(16,'RECUPERA_02','59-1','HP','HP ProDesk 400 G7 Small Form Factor PC','1CZ11305TZ',NULL,'Intel(R) Core(TM) i5-10500 CPU @ 3.10GHz','7.78','SAMSUNG MZVLQ512HALU-000H1','0025_38A2_11B9_CF3F.','Microsoft Windows 11 Pro','SI','Microsoft 365 Apps','16.0.19127.20192','2026-01-07 14:00:38','',NULL),(25,'P1-CCE-085','P1-CCE-085\\46-1','HP','HP ProDesk 400 G7 Small Form Factor PC','1CZ11305J7',NULL,'Intel(R) Core(TM) i5-10500 CPU @ 3.10GHz','7,37','SAMSUNG MZVLQ512HALU-000H1','0025_38A2_11B9_D43C.','Microsoft Windows 10 Pro','SI','Office 16 Click-to-Run Licensing Component','16.0.19029.20208','2026-01-07 15:39:15','10.10.4.118','2026-01-07 10:39:36'),(27,'SISTEMAS-01','SISTEMAS-01\\HOSPITAL','LENOVO','12SD002ALS','MP2B4V62',NULL,'13th Gen Intel(R) Core(TM) i5-13420H','15.7','WD PC SN740 SDDQNQD-512G-1201','E823_8FA6_BF53_0001_001B_448B_4C36_B0CC.','Microsoft Windows 11 Pro','SI','Office 16 Click-to-Run Licensing Component','16.0.19029.20208','2026-01-07 16:18:00','10.10.1.202',NULL);
/*!40000 ALTER TABLE `equipos` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-07 15:13:24
