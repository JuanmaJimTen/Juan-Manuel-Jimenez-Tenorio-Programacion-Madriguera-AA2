/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-11.7.2-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: madriguera
-- ------------------------------------------------------
-- Server version	12.0.2-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `carritos`
--

DROP TABLE IF EXISTS `carritos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `carritos` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `codigo_factura` varchar(100) DEFAULT NULL,
  `id_usuario` int(10) unsigned DEFAULT NULL,
  `id_producto` int(10) unsigned DEFAULT NULL,
  `precio_total` float DEFAULT NULL,
  `cantidad` int(11) DEFAULT 0,
  `fecha_venta` date DEFAULT NULL,
  `enviado` tinyint(1) DEFAULT NULL,
  `id_usuarios` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `id_usuarios` (`id_usuarios`),
  CONSTRAINT `carritos_ibfk_1` FOREIGN KEY (`id_usuarios`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `carritos`
--

LOCK TABLES `carritos` WRITE;
/*!40000 ALTER TABLE `carritos` DISABLE KEYS */;
INSERT INTO `carritos` VALUES
(1,'FAC-ec83108f-dc20-4f56-8b00-311caa75c8ff',1,1,39.99,1,'2026-04-30',0,NULL),
(2,'FAC-ec83108f-dc20-4f56-8b00-311caa75c8ff',1,3,9.99,1,'2026-04-30',0,NULL),
(3,'FAC-ec83108f-dc20-4f56-8b00-311caa75c8ff',1,6,31.98,2,'2026-04-30',0,NULL),
(4,'FAC-d60fe990-fffc-4a12-b1bf-ee564155d7d2',3,3,9.99,1,'2026-05-01',0,NULL),
(5,'FAC-d60fe990-fffc-4a12-b1bf-ee564155d7d2',3,8,29.99,1,'2026-05-01',0,NULL),
(6,'FAC-d60fe990-fffc-4a12-b1bf-ee564155d7d2',3,9,59.99,1,'2026-05-01',0,NULL),
(7,'FAC-123ca2e9-25aa-4e86-b76a-b27f3bf7dab5',3,8,29.99,1,'2026-05-01',0,NULL),
(8,'FAC-63f37a04-c7c2-4df7-8144-5ebcfe94e23a',1,11,25.99,1,'2026-05-01',0,NULL);
/*!40000 ALTER TABLE `carritos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tiendas`
--

DROP TABLE IF EXISTS `tiendas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `tiendas` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `ciudad` varchar(50) DEFAULT NULL,
  `codigo_postal` int(11) DEFAULT NULL,
  `direccion` varchar(200) DEFAULT NULL,
  `abierto_findes` tinyint(1) DEFAULT 1,
  `fecha_apertura` date DEFAULT NULL,
  `superficie_m2` float DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tiendas`
--

LOCK TABLES `tiendas` WRITE;
/*!40000 ALTER TABLE `tiendas` DISABLE KEYS */;
INSERT INTO `tiendas` VALUES
(1,'San Fernando',11100,'Calle Real, 127',1,'2015-04-28',150.22),
(2,'Zaragoza',50005,'Calle Falsa, 789',0,'2021-01-28',123.34),
(5,'Barcelona',98765,'Avenida donde sea, 856',1,'2026-05-23',125.8),
(8,'Ciudad Real',13000,'Km 185 (C)',1,'2026-03-27',156.4);
/*!40000 ALTER TABLE `tiendas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tiendas_videojuegos`
--

DROP TABLE IF EXISTS `tiendas_videojuegos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `tiendas_videojuegos` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `id_tiendas` int(10) unsigned DEFAULT NULL,
  `id_videojuegos` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `id_tiendas` (`id_tiendas`),
  KEY `id_videojuegos` (`id_videojuegos`),
  CONSTRAINT `tiendas_videojuegos_ibfk_1` FOREIGN KEY (`id_tiendas`) REFERENCES `tiendas` (`id`),
  CONSTRAINT `tiendas_videojuegos_ibfk_2` FOREIGN KEY (`id_videojuegos`) REFERENCES `videojuegos` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tiendas_videojuegos`
--

LOCK TABLES `tiendas_videojuegos` WRITE;
/*!40000 ALTER TABLE `tiendas_videojuegos` DISABLE KEYS */;
/*!40000 ALTER TABLE `tiendas_videojuegos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nombre_completo` varchar(200) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `contrasena` varchar(20) DEFAULT NULL,
  `activo` tinyint(1) DEFAULT 1,
  `rol` varchar(10) DEFAULT NULL,
  `saldo_cuenta` float DEFAULT NULL,
  `codigo_postal` int(11) DEFAULT NULL,
  `direccion` varchar(200) DEFAULT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES
(1,'Juan Manuel Jiménez Tenorio','juanma@gmail.com','juanma',1,'USER',0,50005,'Calle Falsa, 123','1995-04-28'),
(2,'Admin','admin@gmail.com','admin',1,'ADMIN',15.5,50013,'Calle No Tan Falsa,345','2026-03-13'),
(3,'Alba Aparicio','alba@gmail.com','alba',1,'USER',200.35,50013,'Calle Falsa, 123','1995-10-17'),
(6,'fdsa','fdsa','asdfasdf',0,'USER',985.5,897564,'asdf','2026-04-03'),
(8,'Santiago Faci','santi@gmail.com','santi',1,'ADMIN',400,50000,'Calle Vete a saber, 789','1990-05-09');
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `videojuegos`
--

DROP TABLE IF EXISTS `videojuegos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `videojuegos` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) DEFAULT NULL,
  `descripcion` varchar(500) DEFAULT NULL,
  `precio` float DEFAULT NULL,
  `stock` int(11) DEFAULT 0,
  `fecha_lanzamiento` date DEFAULT NULL,
  `novedad` tinyint(1) DEFAULT NULL,
  `imagen` varchar(400) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `videojuegos`
--

LOCK TABLES `videojuegos` WRITE;
/*!40000 ALTER TABLE `videojuegos` DISABLE KEYS */;
INSERT INTO `videojuegos` VALUES
(1,'The Last of Us','Videojuego de Naughty Dog, original de PS3 que ahora abarca múltiples plataformas. Entra en el papel de Joel acompañado por Ellie en un mundo apocalíptico.',39.99,68,'2013-06-13',0,'The-Last-of-Us.jpg'),
(3,'Stardew Valley','Juego de Granjas\r\n',9.99,100,'2026-04-09',1,'Stardew-Valley.jpg'),
(6,'Crash Bandicoot','Juego de plataformas de Naughty Dog',15.99,276,'1996-08-31',1,'Crash-Bandicoot.jpg'),
(7,'Helldivers 2','Shooter en 3ª persona cooperativo online ¡A matar bichos!',45.49,178,'2024-02-08',1,'helldivers-2.jpg'),
(8,'Timberborn','La humanidad destruye su planeta, y solo quedan unos castores con ganas de hacer el arte de la ingeniería. Un simulador de colonias de castores con gestión de recursos.',29.99,322,'2021-09-15',0,'timberborn.webp'),
(9,'Baldur\'s Gate3','El, probablemente, mejor CRPG del mercado actualmente, con las reglas de D&D y una capacidad bestial de darte a elegir',59.99,456,'2023-08-03',1,'baldurs-gate-3.jpg'),
(11,'The Binding of Isaac','Juego roguelike de un niño con problemas',25.99,95,'2014-11-04',0,'Binding_of_isaac_header.jpg');
/*!40000 ALTER TABLE `videojuegos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `videojuegos_carritos`
--

DROP TABLE IF EXISTS `videojuegos_carritos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `videojuegos_carritos` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `id_videojuegos` int(10) unsigned DEFAULT NULL,
  `id_carritos` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `id_videojuegos` (`id_videojuegos`),
  KEY `id_carritos` (`id_carritos`),
  CONSTRAINT `videojuegos_carritos_ibfk_1` FOREIGN KEY (`id_videojuegos`) REFERENCES `videojuegos` (`id`),
  CONSTRAINT `videojuegos_carritos_ibfk_2` FOREIGN KEY (`id_carritos`) REFERENCES `carritos` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `videojuegos_carritos`
--

LOCK TABLES `videojuegos_carritos` WRITE;
/*!40000 ALTER TABLE `videojuegos_carritos` DISABLE KEYS */;
/*!40000 ALTER TABLE `videojuegos_carritos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'madriguera'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-05-01 14:34:43
