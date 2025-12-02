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
-- Table structure for table `secretaria_documentos`
--

DROP TABLE IF EXISTS `secretaria_documentos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `secretaria_documentos` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `folio` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `codigo` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `flujo_tipo_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `documento_tipo_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `titulo` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `asunto` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `descripcion` text COLLATE utf8mb4_unicode_ci,
  `estado` enum('borrador','en_proceso','en_revision','aprobado','denegado','completado','cancelado','archivado','eliminado') COLLATE utf8mb4_unicode_ci DEFAULT 'borrador',
  `prioridad` enum('baja','media','alta','urgente') COLLATE utf8mb4_unicode_ci DEFAULT 'media',
  `paso_actual_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `progreso_porcentaje` decimal(5,2) DEFAULT '0.00',
  `fecha_solicitud` date NOT NULL,
  `fecha_vencimiento` date DEFAULT NULL,
  `fecha_completado` datetime DEFAULT NULL,
  `solicitante_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `solicitante_nombre` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `usuario_asignado_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `responsable_actual_nombre` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`),
  UNIQUE KEY `folio` (`folio`),
  KEY `documento_tipo_id` (`documento_tipo_id`),
  KEY `idx_codigo` (`codigo`),
  KEY `idx_estado` (`estado`),
  KEY `idx_prioridad` (`prioridad`),
  KEY `idx_flujo` (`flujo_tipo_id`),
  KEY `idx_solicitante` (`solicitante_id`),
  KEY `idx_responsable` (`usuario_asignado_id`),
  KEY `idx_fecha_inicio` (`fecha_solicitud`),
  KEY `idx_estado_paso` (`estado`,`paso_actual_id`),
  KEY `idx_fecha_requerida` (`fecha_vencimiento`),
  KEY `idx_estado_prioridad` (`estado`,`prioridad`),
  KEY `idx_responsable_actual` (`usuario_asignado_id`),
  KEY `fk_documento_paso` (`paso_actual_id`),
  KEY `idx_created_by` (`created_by`),
  CONSTRAINT `fk_documento_colegiado_data` FOREIGN KEY (`solicitante_id`) REFERENCES `colegiado_data` (`colegiado_id`),
  CONSTRAINT `fk_documento_paso` FOREIGN KEY (`paso_actual_id`) REFERENCES `secretaria_flujos_pasos` (`id`),
  CONSTRAINT `fk_documento_user` FOREIGN KEY (`usuario_asignado_id`) REFERENCES `users` (`id`),
  CONSTRAINT `fk_secretaria_documentos_created_by_users` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `secretaria_documentos_ibfk_1` FOREIGN KEY (`flujo_tipo_id`) REFERENCES `secretaria_flujos_tipos` (`id`),
  CONSTRAINT `secretaria_documentos_ibfk_2` FOREIGN KEY (`documento_tipo_id`) REFERENCES `secretaria_documentos_tipos` (`id`)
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

-- Dump completed on 2025-12-02 18:28:12
