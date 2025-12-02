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
-- Table structure for table `egreso_solicitudes`
--

DROP TABLE IF EXISTS `egreso_solicitudes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `egreso_solicitudes` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `codigo` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Código correlativo ej: SOL-2024-001',
  `solicitante_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'ID del hermano que solicita',
  `solicitante_nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `proveedor_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `proveedor_nombre` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tipo_gasto` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Corriente, Capital, Extraordinario, etc.',
  `categoria` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `centro_costo_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `descripcion` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `monto_total` decimal(12,2) NOT NULL DEFAULT '0.00',
  `presupuesto_asignado` decimal(12,2) DEFAULT '0.00',
  `moneda` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PEN',
  `tipo_cambio` decimal(10,3) DEFAULT '1.000',
  `justificacion` text COLLATE utf8mb4_unicode_ci,
  `documento_referencia` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `urgencia` enum('baja','normal','alta','urgente') COLLATE utf8mb4_unicode_ci DEFAULT 'normal',
  `prioridad` enum('baja','media','alta') COLLATE utf8mb4_unicode_ci DEFAULT 'media',
  `fecha_requerida` date DEFAULT NULL,
  `fecha_limite_aprobacion` date DEFAULT NULL,
  `metodo_pago` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT 'transferencia',
  `numero_cuotas` int DEFAULT '1',
  `estado` enum('borrador','pendiente','en_revision','aprobado','rechazado','pagado') COLLATE utf8mb4_unicode_ci DEFAULT 'borrador',
  `paso_actual` int DEFAULT '1',
  `aprobado_por` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha_aprobacion` datetime DEFAULT NULL,
  `rechazado_por` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha_rechazo` datetime DEFAULT NULL,
  `motivo_rechazo` text COLLATE utf8mb4_unicode_ci,
  `observaciones` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `created_by` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`),
  KEY `idx_codigo` (`codigo`),
  KEY `idx_solicitante` (`solicitante_id`),
  KEY `idx_estado` (`estado`),
  KEY `idx_fecha` (`fecha_requerida`),
  KEY `fk_proveedor` (`proveedor_id`),
  KEY `fk_rechazado_por` (`rechazado_por`),
  KEY `fk_created_by` (`created_by`),
  KEY `idx_egreso_solicitudes_estado` (`estado`),
  KEY `idx_egreso_solicitudes_urgencia` (`urgencia`),
  KEY `idx_egreso_solicitudes_fecha_requerida` (`fecha_requerida`),
  KEY `idx_egreso_solicitudes_created_at` (`created_at`),
  KEY `idx_egreso_solicitudes_solicitante` (`solicitante_id`),
  KEY `idx_egreso_solicitudes_aprobado` (`aprobado_por`),
  KEY `idx_egreso_solicitudes_estado_urgencia` (`estado`,`urgencia`),
  KEY `idx_egreso_solicitudes_fecha_estado` (`created_at`,`estado`),
  CONSTRAINT `fk_aprobado_por` FOREIGN KEY (`aprobado_por`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_proveedor` FOREIGN KEY (`proveedor_id`) REFERENCES `proveedor` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_rechazado_por` FOREIGN KEY (`rechazado_por`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_solicitante_user` FOREIGN KEY (`solicitante_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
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

-- Dump completed on 2025-12-02 18:28:09
