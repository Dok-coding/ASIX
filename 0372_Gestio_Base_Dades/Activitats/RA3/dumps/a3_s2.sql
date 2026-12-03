/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-11.8.8-MariaDB, for Linux (x86_64)
--
-- Host: 192.168.122.254    Database: Centre_Esportiu
-- ------------------------------------------------------
-- Server version	11.8.8-MariaDB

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
-- Current Database: `Centre_Esportiu`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `Centre_Esportiu` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_uca1400_ai_ci */;

USE `Centre_Esportiu`;

--
-- Table structure for table `ACTIVITAT`
--

DROP TABLE IF EXISTS `ACTIVITAT`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `ACTIVITAT` (
  `codi_activitat` varchar(255) NOT NULL,
  `nom` varchar(255) NOT NULL,
  `categoria` varchar(255) NOT NULL,
  `places_maximes` int(10) unsigned NOT NULL,
  PRIMARY KEY (`codi_activitat`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `INSCRIPCIO`
--

DROP TABLE IF EXISTS `INSCRIPCIO`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `INSCRIPCIO` (
  `id_soci` int(10) unsigned NOT NULL,
  `id_sessio` int(10) unsigned NOT NULL,
  `data_inscripcio` date NOT NULL,
  `estat` varchar(255) NOT NULL,
  `assistencia` tinyint(1) DEFAULT NULL COMMENT 'pot ser null ja que no es pot afegir l''assistencia final fins a completar la sessió',
  PRIMARY KEY (`id_soci`,`id_sessio`),
  KEY `INSCRIPCIO_SESSIO_FK` (`id_sessio`),
  CONSTRAINT `INSCRIPCIO_SESSIO_FK` FOREIGN KEY (`id_sessio`) REFERENCES `SESSIO` (`id_sessio`) ON UPDATE CASCADE,
  CONSTRAINT `INSCRIPCIO_SOCI_FK` FOREIGN KEY (`id_soci`) REFERENCES `SOCI` (`id_soci`) ON UPDATE CASCADE,
  CONSTRAINT `INSCRIPCIO_CHECK` CHECK (`estat` in ('confirmada','llista_espera','suspesa'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `SESSIO`
--

DROP TABLE IF EXISTS `SESSIO`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `SESSIO` (
  `id_sessio` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `codi_activitat` varchar(255) NOT NULL,
  `data_sessio` date NOT NULL,
  `hora_inici` time NOT NULL,
  `durada_minuts` int(10) unsigned NOT NULL,
  `sala` varchar(255) NOT NULL,
  PRIMARY KEY (`id_sessio`),
  KEY `SESSIO_ACTIVITAT_FK` (`codi_activitat`),
  CONSTRAINT `SESSIO_ACTIVITAT_FK` FOREIGN KEY (`codi_activitat`) REFERENCES `ACTIVITAT` (`codi_activitat`) ON UPDATE CASCADE,
  CONSTRAINT `DURADA_CK` CHECK (`durada_minuts` MOD 15 = 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `SOCI`
--

DROP TABLE IF EXISTS `SOCI`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `SOCI` (
  `id_soci` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nom` varchar(255) NOT NULL,
  `cognoms` varchar(255) NOT NULL,
  `data_alta` date NOT NULL,
  `email` varchar(255) NOT NULL,
  PRIMARY KEY (`id_soci`),
  UNIQUE KEY `SOCI_UNIQUE` (`email`),
  CONSTRAINT `EMAIL_CK` CHECK (`email` like '%@%.%')
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping routines for database 'Centre_Esportiu'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-11-17 13:52:58
