CREATE DATABASE  IF NOT EXISTS `hsmaqp` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `hsmaqp`;
-- MySQL dump 10.13  Distrib 8.0.43, for macos15 (x86_64)
--
-- Host: localhost    Database: hsmaqp
-- ------------------------------------------------------
-- Server version	9.4.0

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `fiscalizacion_casos`
--

DROP TABLE IF EXISTS `fiscalizacion_casos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fiscalizacion_casos` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `titulo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `hermano_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mayordomo_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fiscalizador_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_reporte` date NOT NULL,
  `fecha_hechos` date NOT NULL,
  `lugar_hechos` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estado` enum('investigacion','sancionado','resuelto','archivado','eliminado') COLLATE utf8mb4_unicode_ci DEFAULT 'investigacion',
  `gravedad` enum('leve','media','grave') COLLATE utf8mb4_unicode_ci NOT NULL,
  `testigos` text COLLATE utf8mb4_unicode_ci,
  `informacion_adicional` text COLLATE utf8mb4_unicode_ci,
  `total_sanciones` int DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `created_by` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_hermano` (`hermano_id`),
  KEY `idx_estado` (`estado`),
  KEY `idx_gravedad` (`gravedad`),
  KEY `idx_fecha_reporte` (`fecha_reporte`),
  KEY `fk_casos_mayordomo` (`mayordomo_id`),
  KEY `fk_casos_fiscalizador` (`fiscalizador_id`),
  KEY `fk_casos_created_by` (`created_by`),
  CONSTRAINT `fk_casos_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_casos_fiscalizador` FOREIGN KEY (`fiscalizador_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_casos_hermano` FOREIGN KEY (`hermano_id`) REFERENCES `colegiado_data` (`colegiado_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_casos_mayordomo` FOREIGN KEY (`mayordomo_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-02 18:28:31
