/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-11.8.8-MariaDB, for Linux (x86_64)
--
-- Host: 192.168.122.254    Database: Comandes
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
-- Current Database: `Comandes`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `Comandes` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_uca1400_ai_ci */;

USE `Comandes`;

--
-- Table structure for table `CLIENT`
--

DROP TABLE IF EXISTS `CLIENT`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `CLIENT` (
  `id_client` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nom` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  PRIMARY KEY (`id_client`),
  UNIQUE KEY `EMAIL_UK` (`email`),
  CONSTRAINT `EMAIL_CK` CHECK (`email` like '%@%.%')
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `COMANDA`
--

DROP TABLE IF EXISTS `COMANDA`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `COMANDA` (
  `id_comanda` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `id_client` int(10) unsigned NOT NULL,
  `data_comanda` date NOT NULL,
  `estat` tinyint(1) NOT NULL,
  PRIMARY KEY (`id_comanda`),
  KEY `COMANDA_CLIENT_FK` (`id_client`),
  CONSTRAINT `COMANDA_CLIENT_FK` FOREIGN KEY (`id_client`) REFERENCES `CLIENT` (`id_client`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `LINIA_COMANDA`
--

DROP TABLE IF EXISTS `LINIA_COMANDA`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `LINIA_COMANDA` (
  `id_comanda` int(10) unsigned NOT NULL,
  `num_linia` int(10) unsigned NOT NULL,
  `id_producte` int(10) unsigned NOT NULL,
  `quantitat` int(10) unsigned NOT NULL,
  `preu_aplicat` decimal(8,2) NOT NULL,
  PRIMARY KEY (`id_comanda`,`num_linia`),
  KEY `LINIA_COMANDA_PRODUCTE_FK` (`id_producte`),
  CONSTRAINT `LINIA_COMANDA_COMANDA_FK` FOREIGN KEY (`id_comanda`) REFERENCES `COMANDA` (`id_comanda`) ON UPDATE CASCADE,
  CONSTRAINT `LINIA_COMANDA_PRODUCTE_FK` FOREIGN KEY (`id_producte`) REFERENCES `PRODUCTE` (`id_producte`) ON UPDATE CASCADE,
  CONSTRAINT `PREU_CK` CHECK (`preu_aplicat` > 0),
  CONSTRAINT `QUANTITAT_CK` CHECK (`quantitat` > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `PRODUCTE`
--

DROP TABLE IF EXISTS `PRODUCTE`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `PRODUCTE` (
  `id_producte` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nom` varchar(255) NOT NULL,
  `preu_actual` decimal(8,2) NOT NULL,
  PRIMARY KEY (`id_producte`),
  CONSTRAINT `PREU_CK` CHECK ('preu_actual' > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping routines for database 'Comandes'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-11-17 13:52:32
