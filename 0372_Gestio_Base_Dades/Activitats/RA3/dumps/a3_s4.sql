/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-11.8.8-MariaDB, for Linux (x86_64)
--
-- Host: 192.168.122.254    Database: Projectes_i_supervisio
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
-- Current Database: `Projectes_i_supervisio`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `Projectes_i_supervisio` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_uca1400_ai_ci */;

USE `Projectes_i_supervisio`;

--
-- Table structure for table `ASSIGNACIO_PROJECTE`
--

DROP TABLE IF EXISTS `ASSIGNACIO_PROJECTE`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `ASSIGNACIO_PROJECTE` (
  `id_empleat` int(10) unsigned NOT NULL,
  `id_projecte` int(10) unsigned NOT NULL,
  `hores_previstes` int(10) unsigned NOT NULL,
  `rol_projecte` varchar(255) NOT NULL,
  `data_assignacio` date NOT NULL,
  PRIMARY KEY (`id_empleat`,`id_projecte`),
  KEY `ASSIGNACIO_PROJECTE_PROJECTE_FK` (`id_projecte`),
  CONSTRAINT `ASSIGNACIO_PROJECTE_EMPLEAT_FK` FOREIGN KEY (`id_empleat`) REFERENCES `EMPLEAT` (`id_empleat`) ON DELETE CASCADE,
  CONSTRAINT `ASSIGNACIO_PROJECTE_PROJECTE_FK` FOREIGN KEY (`id_projecte`) REFERENCES `PROJECTE` (`id_projecte`) ON UPDATE CASCADE,
  CONSTRAINT `HORES_CK` CHECK (`hores_previstes` > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `EMPLEAT`
--

DROP TABLE IF EXISTS `EMPLEAT`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `EMPLEAT` (
  `id_empleat` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `id_seu` int(10) unsigned NOT NULL,
  `id_supervisor` int(10) unsigned DEFAULT NULL COMMENT 'pot ser null ja que algun empleat amb rankings mes alts pot no tindre supervisors',
  `nom` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `data_alta` date NOT NULL,
  PRIMARY KEY (`id_empleat`),
  UNIQUE KEY `EMPLEAT_UNIQUE` (`email`),
  KEY `SUPERVISOR_FK` (`id_supervisor`),
  KEY `EMPLEAT_SEU_FK` (`id_seu`),
  CONSTRAINT `EMPLEAT_SEU_FK` FOREIGN KEY (`id_seu`) REFERENCES `SEU` (`id_seu`) ON UPDATE CASCADE,
  CONSTRAINT `SUPERVISOR_FK` FOREIGN KEY (`id_supervisor`) REFERENCES `EMPLEAT` (`id_empleat`) ON UPDATE CASCADE,
  CONSTRAINT `EMAIL_CK` CHECK (`email` like '%@%.%')
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `PROJECTE`
--

DROP TABLE IF EXISTS `PROJECTE`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `PROJECTE` (
  `id_projecte` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nom` varchar(255) NOT NULL,
  `data_inici` date NOT NULL,
  `data_prevista_fi` date DEFAULT NULL,
  PRIMARY KEY (`id_projecte`),
  CONSTRAINT `DATA_FI_CK` CHECK (`data_prevista_fi` is null or `data_prevista_fi` >= `data_inici`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `SEU`
--

DROP TABLE IF EXISTS `SEU`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `SEU` (
  `id_seu` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nom` varchar(255) NOT NULL,
  `ciutat` varchar(255) NOT NULL,
  PRIMARY KEY (`id_seu`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping routines for database 'Projectes_i_supervisio'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-11-17 13:52:08
