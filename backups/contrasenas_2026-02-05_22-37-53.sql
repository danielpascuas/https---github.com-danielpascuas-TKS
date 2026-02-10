-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: contrasenas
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
-- Table structure for table `notificaciones`
--

DROP TABLE IF EXISTS `notificaciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `notificaciones` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `ticket_id` int(11) NOT NULL,
  `mensaje` varchar(255) NOT NULL,
  `fecha` datetime DEFAULT current_timestamp(),
  `leido` tinyint(1) DEFAULT 0 COMMENT '0 = no leído, 1 = leído',
  `usu_id_destino` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_ticket_id` (`ticket_id`),
  KEY `idx_usu_id_destino` (`usu_id_destino`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notificaciones`
--

LOCK TABLES `notificaciones` WRITE;
/*!40000 ALTER TABLE `notificaciones` DISABLE KEYS */;
INSERT INTO `notificaciones` VALUES (1,1,'El ticket #1 fue cerrado por DANIEL ALBERTO MAQUERRY PASCUAS BERMUDEZ.','2025-12-19 08:25:30',0,1120378817),(2,2,'El ticket #2 fue cerrado por DANIEL ALBERTO MAQUERRY PASCUAS BERMUDEZ.','2025-12-19 15:57:05',0,1120378817),(3,3,'El ticket #3 fue cerrado por DANIEL ALBERTO MAQUERRY PASCUAS BERMUDEZ.','2025-12-20 18:34:36',0,1120378817),(4,4,'El ticket #4 fue cerrado por DANIEL ALBERTO MAQUERRY PASCUAS BERMUDEZ.','2025-12-22 14:57:05',0,1120378817),(5,5,'El ticket #5 fue cerrado por DANIEL ALBERTO MAQUERRY PASCUAS BERMUDEZ.','2025-12-22 16:38:50',0,86009129),(6,6,'El ticket #6 fue cerrado por DANIEL ALBERTO MAQUERRY PASCUAS BERMUDEZ.','2025-12-23 15:02:17',0,1120378817),(7,7,'El ticket #7 fue cerrado por DANIEL ALBERTO MAQUERRY PASCUAS BERMUDEZ.','2025-12-26 09:44:58',0,1120378817),(8,8,'El ticket #8 fue cerrado por DANIEL ALBERTO MAQUERRY PASCUAS BERMUDEZ.','2025-12-29 11:13:42',0,1120378817),(9,9,'El ticket #9 fue cerrado por DANIEL ALBERTO MAQUERRY PASCUAS BERMUDEZ.','2025-12-29 17:45:18',0,1120378817),(10,10,'El ticket #10 fue cerrado por DANIEL ALBERTO MAQUERRY PASCUAS BERMUDEZ.','2025-12-30 15:50:50',0,1120378817),(11,11,'El ticket #11 fue cerrado por DANIEL ALBERTO MAQUERRY PASCUAS BERMUDEZ.','2025-12-30 17:11:41',0,1120378817),(12,12,'El ticket #12 fue cerrado por DANIEL ALBERTO MAQUERRY PASCUAS BERMUDEZ.','2026-01-05 16:54:20',0,1120378817),(13,13,'El ticket #13 fue cerrado por DANIEL ALBERTO MAQUERRY PASCUAS BERMUDEZ.','2026-01-07 08:06:52',0,1120378817),(14,14,'El ticket #14 fue cerrado por DANIEL ALBERTO MAQUERRY PASCUAS BERMUDEZ.','2026-01-07 09:07:31',0,1120378817),(15,15,'El ticket #15 fue cerrado por DANIEL ALBERTO MAQUERRY PASCUAS BERMUDEZ.','2026-01-07 17:10:02',0,1120378817),(16,16,'El ticket #16 fue cerrado por DANIEL ALBERTO MAQUERRY PASCUAS BERMUDEZ.','2026-01-08 17:29:21',0,1120378817),(17,17,'El ticket #17 fue cerrado por DANIEL ALBERTO MAQUERRY PASCUAS BERMUDEZ.','2026-01-09 10:59:49',0,1120378817),(18,18,'El ticket #18 fue cerrado por DANIEL ALBERTO MAQUERRY PASCUAS BERMUDEZ.','2026-01-19 10:39:08',0,1120378817),(19,19,'El ticket #19 fue cerrado por DANIEL ALBERTO MAQUERRY PASCUAS BERMUDEZ.','2026-01-19 16:50:58',0,1120378817),(20,20,'El ticket #20 fue cerrado por DANIEL ALBERTO MAQUERRY PASCUAS BERMUDEZ.','2026-01-20 08:02:20',0,1120378817),(21,21,'El ticket #21 fue cerrado por DANIEL ALBERTO MAQUERRY PASCUAS BERMUDEZ.','2026-01-20 10:30:26',0,1120378817),(22,22,'El ticket #22 fue cerrado por DANIEL ALBERTO MAQUERRY PASCUAS BERMUDEZ.','2026-01-21 08:29:55',0,1120378817),(23,23,'El ticket #23 fue cerrado por DANIEL ALBERTO MAQUERRY PASCUAS BERMUDEZ.','2026-01-26 10:39:42',0,1120378817),(24,24,'El ticket #24 fue cerrado por DANIEL ALBERTO MAQUERRY PASCUAS BERMUDEZ.','2026-01-27 10:32:52',0,1120378817),(25,25,'El ticket #25 fue cerrado por DANIEL ALBERTO MAQUERRY PASCUAS BERMUDEZ.','2026-01-27 10:38:29',0,1120378817),(26,26,'El ticket #26 fue cerrado por DANIEL ALBERTO MAQUERRY PASCUAS BERMUDEZ.','2026-01-28 14:17:02',0,1120378817),(27,27,'El ticket #27 fue cerrado por DANIEL ALBERTO MAQUERRY PASCUAS BERMUDEZ.','2026-02-03 10:35:52',0,1120378817);
/*!40000 ALTER TABLE `notificaciones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tm_respuesta`
--

DROP TABLE IF EXISTS `tm_respuesta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tm_respuesta` (
  `tick_id` int(11) NOT NULL DEFAULT current_timestamp(),
  `usu_id` int(11) NOT NULL,
  `usu_mon` varchar(50) NOT NULL,
  `usu_ape` varchar(50) NOT NULL,
  `respuesta` text NOT NULL,
  `fecha_creacion` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tm_respuesta`
--

LOCK TABLES `tm_respuesta` WRITE;
/*!40000 ALTER TABLE `tm_respuesta` DISABLE KEYS */;
INSERT INTO `tm_respuesta` VALUES (1,1120378817,'DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ','Se restaura el equipo de cómputo y se almacena en carpeta escritorio una copia  temporal,  carpeta oculta, se instala  aplicativo Prosoft y verifica lista de chequeo, \"políticas de seguridad\"  instalación impresora del área de consulta externa             \r\nMODELO: HP ProDesk 400 G7 SFF\r\nSERIE:  1CZ11305SF','2025-12-18 16:50:27'),(1,1120378817,'DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ','Se realiza instalación Del equipo En área De consulta externa Consultar 105. Instalación  impresora Y de enlace Para visualizar imágenes. Se retira equipo Portátil que estaba en calidad de préstamo.','2025-12-19 08:25:30'),(2,1120378817,'DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ','Se evidencia Que indica un fallo con el tóner, Se realiza el cambio de tóner y funciona correctamente','2025-12-19 15:57:05'),(3,1120378817,'DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ','cambio de pantalla y se revisa, se encuentra emulador para juegos bluestarcks  más halo.\r\ndesinstalan y se pone nuevo antivirus                  \r\nMODELO:HP ProDesk 600 G1 DM\r\nSERIE: MXL4280PW3','2025-12-20 18:33:43'),(3,1120378817,'DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ','                            \r\nMODELO:\r\nSERIE: ','2025-12-20 18:34:36'),(5,86009129,'Rodrigo ','León Muriel','Se atiende llamado de parte de Secretaria de Gerencia, Yesica Natalia Castro Fajardo; se traslada disco duro a Soporte TIC para revisión.\r\nDESCRIPCIÓN: Disco duro USB \r\nMARCA: Toshiba\r\nMODELO: DER410 1 TB\r\nSERIE: Z6TISNCFS58E','2025-12-22 09:14:59'),(4,1120378817,'DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ','Se realiza recesión del equipo y mantenimiento general para proceder a instalación de disco SSD 256 GB  de la marca (GUDGA) PN: GS-256 SN: 9Z50823189435                           \r\nMODELO: HP ProDesk 600 G1 DM Business PC\r\nSERIE: MXL4280PW2','2025-12-22 09:15:10'),(4,1120378817,'DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ','Se realiza instalación De sistema operativo Windows 11. Se le instalan programas Prosoft y Paquete de Office. Se verifican políticas de seguridad Y se  entrega en el servicio de farmacia. ','2025-12-22 14:57:05'),(5,1120378817,'DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ','Disco duro con daño físico imposibilita la recuperación de información  ','2025-12-22 16:38:50'),(6,1120378817,'DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ','Se realiza recesión del equipo y mantenimiento general para proceder a instalación de disco SSD\r\n256 GB de la marca (GUDGA) PN: GS-256 SN: 9Z50823189331\r\nMODELO: HP ProDesk 600 G1 DM Business PC\r\nSERIE:MXL4240HSC                             ','2025-12-23 10:32:05'),(6,1120378817,'DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ','Mantenimiento general, Se instala disco SSD, Se formatea A Windows 11 pro,  Instalación de módulos de Prosoft,  Más módulo de Power cobol, Instalación de paquete de Office 365, Se pasa copia de seguridad del equipo, Queda pendiente  Aumento de memoria RAM. Se instala en área de farmacia','2025-12-23 15:02:17'),(7,1120378817,'DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ','Se instala disco duro SSD de 256 GB y mantenimiento general. Instalación del sistema operativo Windows 11 pro y se diligencia, política de seguridad Se instalar Office 365, módulos de prosoft más POWER ','2025-12-24 12:28:52'),(7,1120378817,'DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ','Se instala equipo en área de talento humano, se realiza copia de los archivos del equipo que se retira y se entrega  a Alexander moreno  ','2025-12-26 09:44:58'),(8,1120378817,'DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ','Se instala equipo que va funcionando con red correctamente','2025-12-29 11:13:42'),(9,1120378817,'DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ','Se hace inspección física Y se retira a tasco en el Fusor. La impresora queda funcionando correctamente','2025-12-29 17:45:18'),(10,1120378817,'DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ','Se verificó y estaba correcto','2025-12-30 15:50:50'),(11,1120378817,'DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ','Se revisa  el equipo funcionado correctamente  Se evidencia lentitud en aplicativo prosoft  ','2025-12-30 17:11:41'),(12,1120378817,'DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ','Se realiza verificación, se encuentra un atasco y se retira Equipo queda funcionando correctamente','2026-01-05 16:54:20'),(13,1120378817,'DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ','Se identifica inconveniente con la red Router del área navegando A 100 Megabits Genera un juez de botella y no permite actualizar correctamente Se verifica la conexión Queda funcionando correctamente a un gigabit','2026-01-07 08:06:52'),(14,1120378817,'DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ','Verífica la conexión Se encuentra que está desconectado del router del área Se conecta y se verifica la conexión estable\r\nMODELO: HP ProOne 400 G2 20-in Non-Touch AiO\r\nSERIE:  MXL7081PD6','2026-01-07 09:07:31'),(15,1120378817,'DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ','Se notifica  a ABC, empresa encargada de mantenimiento de la impresora,  para programar revisión técnica. Se instala impresora de respaldo  ','2026-01-07 17:10:02'),(16,1120378817,'DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ','Se configura IP  10.10.4.156   Se verifica coretto funzionamento \r\nMODELO: HP ProOne 600 G3 21.5-in Non-Touch AiO\r\nSERIE: MXL8050ZP8','2026-01-08 17:29:20'),(17,1120378817,'DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ','se verifica punto de red  encontrado un problema de desconexión en un Reuter en el área. seda solución pero se espera material para hacer mejor adecuación de la red de el área de almacén ','2026-01-09 10:59:49'),(18,1120378817,'DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ','Se reporta a ABC, quien trae un equipo para reemplazar el anterior en óptimas condiciones. Se instalan programas y aplicativo Prosoft.  \r\nMODELO: HP EliteOne 800 G4 23.8 NT HC noRFID AiO\r\nSERIE: MXL93251XG\r\nSe retira equipo para la entrega a ABC.','2026-01-19 10:39:08'),(19,1120378817,'DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ','Se revisa el equipo y se evidencia que ya tiene instalado el módulo de salud; se deja acceso directo en el escritorio','2026-01-19 16:50:58'),(20,1120378817,'DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ',' Se evidencia que el equipo presenta inconvenientes, ya que está compartiendo Internet a través de la tarjeta Wi-Fi, y esto genera inconvenientes de red y no permite la correcta comunicación con el aplicativo Prosoft y el servidor.\r\nSe deshabilita la tarjeta de red Wi-Fi, ya que no es requerida para las funciones del colaborador.\r\nMODELO: HP ProDesk 400 G7 Small Form Factor PC\r\nSERIE: 1CZ11305TF','2026-01-20 08:02:20'),(21,1120378817,'DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ','Se inspecciona el punto de red y se evidencia que no hay comunicación.  \r\nSe instala una nueva terminal dando solución. ','2026-01-20 10:30:26'),(22,1120378817,'DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ','Se evidencia un switch desconectado.  Se energiza y verifica que está funcionando correctamente la red.\r\nSe informa al personal para que tenga precaución con el cable','2026-01-21 08:29:55'),(23,1120378817,'DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ','Se evidencia inconveniente al momento de generar archivos de historia clínica, ya que aparecen al 150% \r\nSe configura en el litro al 75%. Se deja predeterminado\r\n','2026-01-26 10:39:42'),(24,1120378817,'DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ','Se revisa y reporta a ABC para que realice el pertinente mantenimiento de la bandeja dos que presenta fallas; queda funcionando con la bandeja 1','2026-01-27 10:32:52'),(25,1120378817,'DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ','Se revisa y se evidencia una falla al momento de anexar archivos con Nitro Pro. No se anexa información, por lo que se desinstala la versión de Nitro y se instala una versión más actualizada.\r\nQueda funcionando correctamente. \r\nMODELO: HP ProOne 440 23.8 inch G9 All-in-One Desktop PC\r\nSERIE: 8CN3010037','2026-01-27 10:38:29'),(26,1120378817,'DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ','Falla persistente y no permite desinstalar actualizaciones. Proloque se procede a hacer copia de seguridad para proceder a formater el equipo\r\nIP 10.10.2.108                          \r\nMODELO: HP ProOne 600 G3 21.5-in Non-Touch AiO\r\nSERIE: MXL74022G5','2026-01-28 09:03:17'),(26,1120378817,'DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ','Se formatea con Windows 11. Se instalan aplicaciones de Office 365. Se instala Prosoft y el Nitro Pro 13.\r\nSe pasa información de la copia de seguridad y se verifica que está correcta. configuración y lista de chequeo completo.','2026-01-28 14:17:02'),(27,1120378817,'DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ','Se revisa el equipo múltiples veces pero la falla preexiste con lentitud y el sistema se congela quedado en pantalla negra. Se dispone para formatear el equipo de computo.\r\nMODELO: HP ProOne 600 G3 21.5-in Non-Touch AiO\r\nSERIE: MXL8050ZND','2026-02-02 11:37:20'),(27,1120378817,'DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ','Se realiza el formateó del equipo. Se instala programas como libre office, Prosoft salud y hiclin. Verificación de las políticas de seguridad \r\nse entrega en el área de reanimación  ','2026-02-03 10:35:52');
/*!40000 ALTER TABLE `tm_respuesta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tm_ticket`
--

DROP TABLE IF EXISTS `tm_ticket`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tm_ticket` (
  `tick_id` int(11) NOT NULL AUTO_INCREMENT,
  `usu_id` int(11) NOT NULL,
  `cat_id` varchar(90) NOT NULL,
  `tick_titulo` varchar(150) NOT NULL,
  `tick_descrip` text NOT NULL,
  `estado` enum('Abierto','En proceso','Cerrado') DEFAULT 'Abierto',
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp(),
  `usu_mon` varchar(50) NOT NULL,
  `usu_ape` varchar(50) NOT NULL,
  PRIMARY KEY (`tick_id`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tm_ticket`
--

LOCK TABLES `tm_ticket` WRITE;
/*!40000 ALTER TABLE `tm_ticket` DISABLE KEYS */;
INSERT INTO `tm_ticket` VALUES (1,1120378817,'Consulta externa','Computador','Computador de imagenes entregado por parte de el consorsio.\r\nPara formater y configurar para el consulrorio  105 ','Cerrado','2025-12-18 20:00:24','DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ'),(2,1120378817,'Administración','Impresora','Nos pueden por favor colaborar en administración con la impresora','Cerrado','2025-12-19 20:35:02','DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ'),(3,1120378817,'UCI','Computador','FALLA DE PANTALLA  NO FUNCIONA ','Cerrado','2025-12-20 23:21:26','DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ'),(4,1120378817,'Farmacia','Computador','  Equipo lento se solicita hacer una actualización de disco  y aumento de memoria RAM','Cerrado','2025-12-22 13:52:45','DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ'),(5,86009129,'Administración','Otros','Disco duro Externo USB no inicia.','Cerrado','2025-12-22 14:04:44','Rodrigo ','León Muriel'),(6,1120378817,'Farmacia','Computador','Equipo lento se solicita hacer una actualización de disco y aumento de memoria RAM\r\n','Cerrado','2025-12-23 15:29:36','DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ'),(7,1120378817,'Administración','Computador','Adecuar computador para talento humano ','Cerrado','2025-12-24 14:19:21','DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ'),(8,1120378817,'Hospitalización ginecopediátrica','Computador',' Nos ayudan con la instalación del equipo de auxiliar de enfermería en pediatría\r\nEl equipo que se había trasladado para el mesón.','Cerrado','2025-12-29 15:53:32','DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ'),(9,1120378817,'UCIN','Computador','Buena tarde, me ayudan por favor con la impresora de UCI NEONATAL que no funciona y ya la reiniciamos','Cerrado','2025-12-29 22:32:59','DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ'),(10,1120378817,'Cirugía','Computador','Necesitamos apoyo en cx, ya que se requiere que los computadores de los quirófanos estén configurados con la impresora de recuperación de cx','Cerrado','2025-12-30 15:53:15','DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ'),(11,1120378817,'Farmacia','Computador','Necesitamos ayuda con el sistema Buenas tardes nos ayudan por favor, farmacia principal y satélite','Cerrado','2025-12-30 21:42:20','DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ'),(12,1120378817,'Administración','Impresora','Nos pueden por favor ayudar con esta bandeja que no quiere cerrar en administración','Cerrado','2026-01-05 21:37:24','DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ'),(13,1120378817,'Facturación hospitalización','Prosoft','Buenos días en hospitalización 2do piso no actualiza el prosoft ya lleva 20 minutos así.\r\nNos pueden colaborar por favor Gracias','Cerrado','2026-01-07 13:01:45','DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ'),(14,1120378817,'Recuperación','Red','Buenos días, tengo problemas de conexión de internet en recuperación de cirugía gracias','Cerrado','2026-01-07 13:32:09','DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ'),(15,1120378817,'Consulta externa','Impresora','Impresora se está trabando cada 5 minutos  Consulta externa pasillo','Cerrado','2026-01-07 21:59:44','DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ'),(16,1120378817,'HEMODINAMIAR','Computador','Servicio de hemodinámia  sin internet ','Cerrado','2026-01-08 22:15:59','DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ'),(17,1120378817,'Almacén','Red','Buenos días\r\nEn almacén estamos sin internet','Cerrado','2026-01-09 15:30:49','DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ'),(18,1120378817,'Laboratorio','Computador','Daño en la pantalla imagen borrosa','Cerrado','2026-01-19 15:14:08','DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ'),(19,1120378817,'Citas','Computador','Buenas tardes, necesito el módulo de salud en el equipo de siau c.e','Cerrado','2026-01-19 21:14:01','DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ'),(20,1120378817,'Facturación urgencias','Prosoft','Buenos días el computador dé apoyo urgencias no le funciona prosoft ','Cerrado','2026-01-20 12:57:50','DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ'),(21,1120378817,'Laboratorio','Otros','Buen días por favor en laboratorio se requiere apoyo de interfaz y dirección IP en el área de microbiología gracias.','Cerrado','2026-01-20 14:35:54','DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ'),(22,1120378817,'Facturación hospitalización','Red','Buenos días me colaboran por favor no tenemos Internet facturación segundo piso gracias','Cerrado','2026-01-21 13:16:42','DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ'),(23,1120378817,'Citas','Computador','Por favor, pueden pasar por agendamiento de citas.','Cerrado','2026-01-26 15:35:35','DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ'),(24,1120378817,'Almacén','Impresora','Buenos dias, la impresora del almacen se está atascando de manera permanente.','Cerrado','2026-01-27 15:27:50','DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ'),(25,1120378817,'Facturación UMI','Computador','Buenos días, me colaboran por favor con el computador de facturación de CX no deja adjuntar los archivos','Cerrado','2026-01-27 15:30:33','DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ'),(26,1120378817,'Facturación armado de cuentas','Computador','Nitro no funciona.  No abre ','Cerrado','2026-01-28 13:30:08','DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ'),(27,1120378817,'Reanimación','Computador','Computador de reanimación muy lento llevamos varios días así ','Cerrado','2026-02-02 16:29:54','DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ');
/*!40000 ALTER TABLE `tm_ticket` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tm_usuario`
--

DROP TABLE IF EXISTS `tm_usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tm_usuario` (
  `usu_id` int(15) NOT NULL,
  `usu_mon` varchar(150) DEFAULT NULL,
  `usu_ape` varchar(150) DEFAULT NULL,
  `usu_correo` varchar(150) NOT NULL,
  `usu_pass` varchar(150) NOT NULL,
  `fecha_crea` datetime DEFAULT NULL,
  `fecha_modi` datetime DEFAULT NULL,
  `fecha_elim` datetime DEFAULT NULL,
  `estado` int(11) NOT NULL,
  `rol` enum('admin','usuario') DEFAULT 'usuario'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci COMMENT='tabla mantenedora de usuarios';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tm_usuario`
--

LOCK TABLES `tm_usuario` WRITE;
/*!40000 ALTER TABLE `tm_usuario` DISABLE KEYS */;
INSERT INTO `tm_usuario` VALUES (1120378817,'DANIEL ALBERTO MAQUERRY','PASCUAS BERMUDEZ','dapascuas777@gmail.com','$2y$10$PEhRk1FRL0BVtCfK8ARNbevQwngx7sIxzUuHymuuP4QiDDgWsNCA6','2025-12-18 09:48:14','2025-12-18 09:52:03',NULL,1,'admin'),(86009129,'Rodrigo ','León Muriel','rodrigoleonmuriel@gmail.com','$2y$10$GwJpv6LyufiUZpKMUhgKxOKOiTzfjL0j1Ctd5F6psWEp7olBO22K6','2025-12-22 08:56:59','2025-12-22 09:00:50',NULL,1,'admin'),(86012981,'andres','garcia','archivo@hospitalgranada.gov.co','$2y$10$CEZprBqbHKEnXNLa6xSJWu290ObA9wzEi8qghTX4eFm2xwLQoYAD.','2026-01-21 15:11:41',NULL,NULL,1,'usuario');
/*!40000 ALTER TABLE `tm_usuario` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-02-05 16:37:54
