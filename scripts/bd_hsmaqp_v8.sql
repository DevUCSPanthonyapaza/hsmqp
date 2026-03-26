-- MySQL dump 10.13  Distrib 9.4.0, for macos15 (x86_64)
--
-- Host: localhost    Database: hsmaqp
-- ------------------------------------------------------
-- Server version	9.4.0

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `hsmaqp`
--

/*!40000 DROP DATABASE IF EXISTS `hsmaqp`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `hsmaqp` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `hsmaqp`;

--
-- Table structure for table `actividades_log`
--

DROP TABLE IF EXISTS `actividades_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `actividades_log` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `usuario_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `usuario_nombre` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tabla` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `accion` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'crear, editar, eliminar, aprobar, etc.',
  `entidad_tipo` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `entidad_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `entidad_nombre` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `descripcion` text COLLATE utf8mb4_unicode_ci,
  `datos_previos` json DEFAULT NULL,
  `datos_nuevos` json DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_usuario` (`usuario_id`),
  KEY `idx_modulo` (`tabla`),
  KEY `idx_fecha` (`created_at`),
  KEY `idx_entidad` (`entidad_tipo`,`entidad_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `actividades_log`
--

LOCK TABLES `actividades_log` WRITE;
/*!40000 ALTER TABLE `actividades_log` DISABLE KEYS */;
INSERT INTO `actividades_log` (`id`, `usuario_id`, `usuario_nombre`, `tabla`, `accion`, `entidad_tipo`, `entidad_id`, `entidad_nombre`, `descripcion`, `datos_previos`, `datos_nuevos`, `ip_address`, `user_agent`, `created_at`) VALUES ('622ddf16-d080-11f0-a12d-1acfbf525cd7','1295a33f-1b98-4990-be28-59898ce3c7d6','Arturo Ticona Apaco','sistema','limpieza_datos','sistema',NULL,NULL,'Limpieza completa de datos transaccionales ejecutada',NULL,NULL,'127.0.0.1',NULL,'2025-12-03 19:43:47');
/*!40000 ALTER TABLE `actividades_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `audit_logs`
--

DROP TABLE IF EXISTS `audit_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `audit_logs` (
  `id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `event_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `resource_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `resource_id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `action` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `details` json DEFAULT NULL,
  `severity` enum('LOW','MEDIUM','HIGH','CRITICAL') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'LOW',
  `success` tinyint(1) NOT NULL,
  `error_message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_event_type` (`event_type`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_timestamp` (`timestamp`),
  KEY `idx_severity` (`severity`),
  KEY `idx_success` (`success`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `audit_logs`
--

LOCK TABLES `audit_logs` WRITE;
/*!40000 ALTER TABLE `audit_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `audit_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `caja_ventapago`
--

DROP TABLE IF EXISTS `caja_ventapago`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `caja_ventapago` (
  `idcaja` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `idventa` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_pago` date NOT NULL,
  `montosoles` decimal(10,2) NOT NULL,
  `montodolares` decimal(10,2) NOT NULL,
  `tipo_pago` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `referencia` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `observaciones` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`idcaja`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `caja_ventapago`
--

LOCK TABLES `caja_ventapago` WRITE;
/*!40000 ALTER TABLE `caja_ventapago` DISABLE KEYS */;
/*!40000 ALTER TABLE `caja_ventapago` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cliente`
--

DROP TABLE IF EXISTS `cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_cliente` enum('NATURAL','JURIDICO') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_documento` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero_documento` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre_razon_social` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre_comercial` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `direccion` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telefono` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `correo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_beneficiado` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente`
--

LOCK TABLES `cliente` WRITE;
/*!40000 ALTER TABLE `cliente` DISABLE KEYS */;
/*!40000 ALTER TABLE `cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `colegiado_asignaciones`
--

DROP TABLE IF EXISTS `colegiado_asignaciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `colegiado_asignaciones` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `colegiado_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `categoria_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `cuadrilla_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `instrumento_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rol_especifico` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha_asignacion` date NOT NULL,
  `fecha_fin` date DEFAULT NULL,
  `activa` tinyint DEFAULT '1',
  `observaciones` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `asignado_por` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `estado_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `asignado_por` (`asignado_por`),
  KEY `idx_colegiado_activa` (`colegiado_id`,`activa`),
  KEY `idx_categoria_activa` (`categoria_id`,`activa`),
  KEY `idx_fecha_asignacion` (`fecha_asignacion`),
  KEY `idx_cuadrilla_activa` (`cuadrilla_id`,`activa`),
  KEY `idx_instrumento_activo` (`instrumento_id`,`activa`),
  KEY `idx_activa_categoria` (`activa`,`categoria_id`),
  KEY `fk_colegiado_asignacinoes_estado` (`estado_id`),
  CONSTRAINT `fk_asignaciones_categoria` FOREIGN KEY (`categoria_id`) REFERENCES `colegiado_categorias` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_asignaciones_colegiado` FOREIGN KEY (`colegiado_id`) REFERENCES `colegiado_data` (`colegiado_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_colegiado_asignacinoes_estado` FOREIGN KEY (`estado_id`) REFERENCES `estados` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_colegiado_asignaciones_data` FOREIGN KEY (`colegiado_id`) REFERENCES `colegiado_data` (`colegiado_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `colegiado_asignaciones`
--

LOCK TABLES `colegiado_asignaciones` WRITE;
/*!40000 ALTER TABLE `colegiado_asignaciones` DISABLE KEYS */;
/*!40000 ALTER TABLE `colegiado_asignaciones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `colegiado_auth`
--

DROP TABLE IF EXISTS `colegiado_auth`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `colegiado_auth` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `active` tinyint DEFAULT '1',
  `role_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified` tinyint DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `update_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  CONSTRAINT `fk_auth_colegiado` FOREIGN KEY (`id`) REFERENCES `colegiado_data` (`colegiado_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `colegiado_auth`
--

LOCK TABLES `colegiado_auth` WRITE;
/*!40000 ALTER TABLE `colegiado_auth` DISABLE KEYS */;
/*!40000 ALTER TABLE `colegiado_auth` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `colegiado_categorias`
--

DROP TABLE IF EXISTS `colegiado_categorias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `colegiado_categorias` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `denominacion` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `descripcion` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `requiere_pago` tinyint DEFAULT '1',
  `es_categoria_base` tinyint DEFAULT '0',
  `es_especializacion` tinyint DEFAULT '0',
  `tipo_clasificacion` enum('BASE','PRINCIPAL','ROL_CARGO','ESPECIALIZACION_INSTRUMENTO','CLIENTE') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nivel_jerarquia` int DEFAULT '1',
  `categoria_padre_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `orden_display` int DEFAULT '0',
  `activa` tinyint DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_nombre` (`nombre`),
  KEY `categoria_padre_id` (`categoria_padre_id`),
  KEY `idx_es_categoria_base` (`es_categoria_base`),
  KEY `idx_es_especializacion` (`es_especializacion`),
  KEY `idx_activa` (`activa`),
  CONSTRAINT `colegiado_categorias_ibfk_1` FOREIGN KEY (`categoria_padre_id`) REFERENCES `colegiado_categorias` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `colegiado_categorias`
--

LOCK TABLES `colegiado_categorias` WRITE;
/*!40000 ALTER TABLE `colegiado_categorias` DISABLE KEYS */;
INSERT INTO `colegiado_categorias` (`id`, `nombre`, `denominacion`, `descripcion`, `requiere_pago`, `es_categoria_base`, `es_especializacion`, `tipo_clasificacion`, `nivel_jerarquia`, `categoria_padre_id`, `orden_display`, `activa`, `created_at`, `updated_at`) VALUES ('34987c84-59b0-42d8-adfa-6a5ce4d016a7','Metales',NULL,NULL,1,0,0,'ESPECIALIZACION_INSTRUMENTO',1,'bd4e9d92-a80b-11f0-9e2b-74f46f4c300d',0,1,'2025-10-13 17:06:13','2025-10-15 13:23:53'),('52eff2d8-aaaf-11f0-9162-2e52115ea318','CLIENTE','Cliente','Personas externas que realizan compras o donaciones a la hermandad',1,0,0,'CLIENTE',1,NULL,0,1,'2025-10-16 16:44:03','2025-10-16 16:44:03'),('91d49286-9f8a-11f0-b51d-c142075dbea1','Aspirantes','Hermano Aspirante','Categoría base obligatoria para todos los hermanos',1,1,0,'PRINCIPAL',1,NULL,2,1,'2025-10-02 12:23:14','2025-10-16 14:15:09'),('91d4cddc-9f8a-11f0-b51d-c142075dbea1','Niños/Jóvenes','Niño/Joven','Categoría especial sin obligaciones de pago (menores de 18)',0,1,0,'PRINCIPAL',1,NULL,0,1,'2025-10-02 12:23:14','2025-10-16 14:15:09'),('91d4d124-9f8a-11f0-b51d-c142075dbea1','Hermanos Activos','Hermano Activo','Hermanos con plenos derechos y obligaciones',1,1,0,'PRINCIPAL',2,NULL,1,1,'2025-10-02 12:23:14','2025-10-16 14:15:09'),('91d4d246-9f8a-11f0-b51d-c142075dbea1','Cuadrillas Cantoras','Hermana Cantora','Hermanos dedicados al canto durante las procesiones',1,0,1,'PRINCIPAL',3,NULL,10,1,'2025-10-02 12:23:14','2025-10-16 14:15:09'),('91d4d372-9f8a-11f0-b51d-c142075dbea1','Cuadrillas Saumadoras','Hermano Saumador','Hermanos encargados del sahumerio',1,0,1,'PRINCIPAL',3,NULL,11,1,'2025-10-02 12:23:14','2025-10-16 14:15:09'),('91d4d480-9f8a-11f0-b51d-c142075dbea1','Cuadrillas Cargadores','Hermano Cargador','Hermanos cargadores organizados en cuadrillas numeradas',1,0,1,'PRINCIPAL',3,NULL,12,1,'2025-10-02 12:23:14','2025-10-16 14:15:09'),('91d4d584-9f8a-11f0-b51d-c142075dbea1','Cuadrillas Banda','Hermano Banda','Hermanos músicos de la banda de la hermandad',1,0,1,'PRINCIPAL',3,NULL,13,1,'2025-10-02 12:23:14','2025-10-16 14:15:09'),('91d4d700-9f8a-11f0-b51d-c142075dbea1','Cuadrillas Custodios','Hermano Custodio','Hermanos encargados de la custodia y seguridad',1,0,1,'PRINCIPAL',3,NULL,14,1,'2025-10-02 12:23:14','2025-10-16 14:15:09'),('91d4d818-9f8a-11f0-b51d-c142075dbea1','Cuadrillas Descalzas','Hermano Descalzo','Hermanos que participan descalzos en las procesiones',1,0,1,'PRINCIPAL',3,NULL,15,1,'2025-10-02 12:23:14','2025-10-16 14:15:09'),('91d4d8fe-9f8a-11f0-b51d-c142075dbea1','Tesorero',NULL,'Cargo administrativo - Tesorero de la hermandad',1,0,1,'ROL_CARGO',4,NULL,20,1,'2025-10-02 12:23:14','2025-10-17 12:09:40'),('91d4d9da-9f8a-11f0-b51d-c142075dbea1','Secretario',NULL,'Cargo administrativo - Secretario de la hermandad',1,0,1,'ROL_CARGO',4,NULL,21,1,'2025-10-02 12:23:14','2025-10-17 12:09:40'),('91d4dac0-9f8a-11f0-b51d-c142075dbea1','Vocal',NULL,'Cargo administrativo - Vocal de la hermandad',1,0,1,'ROL_CARGO',4,NULL,22,1,'2025-10-02 12:23:14','2025-10-17 12:09:40'),('bd4e667e-a80b-11f0-9e2b-74f46f4c300d','maderas',NULL,'Instrumentos de Viento Madera de la Banda',1,0,1,'ESPECIALIZACION_INSTRUMENTO',4,'91d4d584-9f8a-11f0-b51d-c142075dbea1',1,1,'2025-10-13 08:08:02','2025-10-13 15:20:19'),('bd4e9d92-a80b-11f0-9e2b-74f46f4c300d','bronce',NULL,'Instrumentos de Viento Metal de la Banda',1,0,1,'ESPECIALIZACION_INSTRUMENTO',4,'91d4d584-9f8a-11f0-b51d-c142075dbea1',2,1,'2025-10-13 08:08:02','2025-10-13 15:20:19'),('bd4ea008-a80b-11f0-9e2b-74f46f4c300d','percusion',NULL,'Instrumentos de Percusión de la Banda',1,0,1,'ESPECIALIZACION_INSTRUMENTO',4,'91d4d584-9f8a-11f0-b51d-c142075dbea1',3,1,'2025-10-13 08:08:02','2025-10-13 15:20:19');
/*!40000 ALTER TABLE `colegiado_categorias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `colegiado_colegiacion`
--

DROP TABLE IF EXISTS `colegiado_colegiacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `colegiado_colegiacion` (
  `colegiado_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_colegiacion` date NOT NULL,
  `codigo_colegiacion` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_colegiatura_regional` date DEFAULT NULL,
  `codigo_colegiatura_regional` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  KEY `colegiado_id` (`colegiado_id`),
  CONSTRAINT `fk_colegiado_colegiacion` FOREIGN KEY (`colegiado_id`) REFERENCES `colegiado_data` (`colegiado_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `colegiado_colegiacion`
--

LOCK TABLES `colegiado_colegiacion` WRITE;
/*!40000 ALTER TABLE `colegiado_colegiacion` DISABLE KEYS */;
/*!40000 ALTER TABLE `colegiado_colegiacion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `colegiado_cuadrillas`
--

DROP TABLE IF EXISTS `colegiado_cuadrillas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `colegiado_cuadrillas` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero_cuadrilla` int NOT NULL,
  `nombre` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `categoria_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `activa` tinyint DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_numero` (`numero_cuadrilla`),
  KEY `idx_categoria_activa` (`categoria_id`,`activa`),
  CONSTRAINT `colegiado_cuadrillas_ibfk_1` FOREIGN KEY (`categoria_id`) REFERENCES `colegiado_categorias` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `colegiado_cuadrillas`
--

LOCK TABLES `colegiado_cuadrillas` WRITE;
/*!40000 ALTER TABLE `colegiado_cuadrillas` DISABLE KEYS */;
INSERT INTO `colegiado_cuadrillas` (`id`, `numero_cuadrilla`, `nombre`, `descripcion`, `categoria_id`, `activa`, `created_at`, `updated_at`) VALUES ('bd4fba56-a80b-11f0-9e2b-74f46f4c300d',1,'Cuadrilla 1','Cuadrilla de Cargadores número 1','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd505754-a80b-11f0-9e2b-74f46f4c300d',2,'Cuadrilla 2','Cuadrilla de Cargadores número 2','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd505b3c-a80b-11f0-9e2b-74f46f4c300d',3,'Cuadrilla 3','Cuadrilla de Cargadores número 3','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd505d6c-a80b-11f0-9e2b-74f46f4c300d',4,'Cuadrilla 4','Cuadrilla de Cargadores número 4','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd505e98-a80b-11f0-9e2b-74f46f4c300d',5,'Cuadrilla 5','Cuadrilla de Cargadores número 5','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd505fc4-a80b-11f0-9e2b-74f46f4c300d',6,'Cuadrilla 6','Cuadrilla de Cargadores número 6','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd50610e-a80b-11f0-9e2b-74f46f4c300d',7,'Cuadrilla 7','Cuadrilla de Cargadores número 7','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd5061f4-a80b-11f0-9e2b-74f46f4c300d',8,'Cuadrilla 8','Cuadrilla de Cargadores número 8','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd506352-a80b-11f0-9e2b-74f46f4c300d',9,'Cuadrilla 9','Cuadrilla de Cargadores número 9','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd50644c-a80b-11f0-9e2b-74f46f4c300d',10,'Cuadrilla 10','Cuadrilla de Cargadores número 10','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd5065aa-a80b-11f0-9e2b-74f46f4c300d',11,'Cuadrilla 11','Cuadrilla de Cargadores número 11','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd5066a4-a80b-11f0-9e2b-74f46f4c300d',12,'Cuadrilla 12','Cuadrilla de Cargadores número 12','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd506776-a80b-11f0-9e2b-74f46f4c300d',13,'Cuadrilla 13','Cuadrilla de Cargadores número 13','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd50682a-a80b-11f0-9e2b-74f46f4c300d',14,'Cuadrilla 14','Cuadrilla de Cargadores número 14','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd506924-a80b-11f0-9e2b-74f46f4c300d',15,'Cuadrilla 15','Cuadrilla de Cargadores número 15','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd506a64-a80b-11f0-9e2b-74f46f4c300d',16,'Cuadrilla 16','Cuadrilla de Cargadores número 16','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd506b2c-a80b-11f0-9e2b-74f46f4c300d',17,'Cuadrilla 17','Cuadrilla de Cargadores número 17','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd506c26-a80b-11f0-9e2b-74f46f4c300d',18,'Cuadrilla 18','Cuadrilla de Cargadores número 18','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd506d34-a80b-11f0-9e2b-74f46f4c300d',19,'Cuadrilla 19','Cuadrilla de Cargadores número 19','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd506e06-a80b-11f0-9e2b-74f46f4c300d',20,'Cuadrilla 20','Cuadrilla de Cargadores número 20','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd506f00-a80b-11f0-9e2b-74f46f4c300d',21,'Cuadrilla 21','Cuadrilla de Cargadores número 21','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd506ff0-a80b-11f0-9e2b-74f46f4c300d',22,'Cuadrilla 22','Cuadrilla de Cargadores número 22','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd5070ae-a80b-11f0-9e2b-74f46f4c300d',23,'Cuadrilla 23','Cuadrilla de Cargadores número 23','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd5071ee-a80b-11f0-9e2b-74f46f4c300d',24,'Cuadrilla 24','Cuadrilla de Cargadores número 24','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd5072de-a80b-11f0-9e2b-74f46f4c300d',25,'Cuadrilla 25','Cuadrilla de Cargadores número 25','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd50739c-a80b-11f0-9e2b-74f46f4c300d',26,'Cuadrilla 26','Cuadrilla de Cargadores número 26','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd5074d2-a80b-11f0-9e2b-74f46f4c300d',27,'Cuadrilla 27','Cuadrilla de Cargadores número 27','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd5075f4-a80b-11f0-9e2b-74f46f4c300d',28,'Cuadrilla 28','Cuadrilla de Cargadores número 28','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd5076c6-a80b-11f0-9e2b-74f46f4c300d',29,'Cuadrilla 29','Cuadrilla de Cargadores número 29','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd5077c0-a80b-11f0-9e2b-74f46f4c300d',30,'Cuadrilla 30','Cuadrilla de Cargadores número 30','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd5078ec-a80b-11f0-9e2b-74f46f4c300d',31,'Cuadrilla 31','Cuadrilla de Cargadores número 31','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd5079be-a80b-11f0-9e2b-74f46f4c300d',32,'Cuadrilla 32','Cuadrilla de Cargadores número 32','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd507ab8-a80b-11f0-9e2b-74f46f4c300d',33,'Cuadrilla 33','Cuadrilla de Cargadores número 33','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd507be4-a80b-11f0-9e2b-74f46f4c300d',34,'Cuadrilla 34','Cuadrilla de Cargadores número 34','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd507ca2-a80b-11f0-9e2b-74f46f4c300d',35,'Cuadrilla 35','Cuadrilla de Cargadores número 35','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd507de2-a80b-11f0-9e2b-74f46f4c300d',36,'Cuadrilla 36','Cuadrilla de Cargadores número 36','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd507f0e-a80b-11f0-9e2b-74f46f4c300d',37,'Cuadrilla 37','Cuadrilla de Cargadores número 37','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02');
/*!40000 ALTER TABLE `colegiado_cuadrillas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `colegiado_data`
--

DROP TABLE IF EXISTS `colegiado_data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `colegiado_data` (
  `colegiado_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `pic_user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `foto_perfil` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dni` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `codigo` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nombres` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `apellidos` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sexo` enum('M','F','Otro') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  `lugar_nacimiento` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `region_nacimiento` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `provincia_nacimiento` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `distrito_nacimiento` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `grupo_sanguineo` enum('A+','A-','B+','B-','AB+','AB-','O+','O-','RH+','RH-') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estado_civil` enum('Soltero','Casado','Viudo','Divorciado','Conviviente','Matrimonio Religioso','Matrimonio Civil') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `licencia_conducir` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `regimen_pension` enum('ONP','AFP','Ninguno') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telefono` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `celular` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `data_update` tinyint DEFAULT '0',
  `fecha_update` datetime DEFAULT NULL,
  `grupo` int DEFAULT '0',
  `estado__id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `referencia_residencia` text COLLATE utf8mb4_unicode_ci,
  `region_residencia` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `provincia_residencia` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `distrito_residencia` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `centro_trabajo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cargo_trabajo` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sector_trabajo` enum('publico','privado','independiente') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `direccion_trabajo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `region_trabajo` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `provincia_trabajo` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `distrito_trabajo` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha_colegiacion` date DEFAULT NULL,
  `codigo_colegiacion` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `observaciones_colegiacion` text COLLATE utf8mb4_unicode_ci,
  `bautizado` tinyint(1) DEFAULT NULL,
  `primera_comunion` tinyint(1) DEFAULT NULL,
  `confirmado` tinyint(1) DEFAULT NULL,
  `nombre_parroquia` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `doc_bautizo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `doc_primera_comunion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `doc_confirmacion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `doc_matrimonio` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `numero_hijos` int DEFAULT NULL,
  `direccion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Dirección completa de residencia',
  `profesion` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ocupacion` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `participa_parroquia` tinyint(1) DEFAULT '0',
  `miembro_comunidad` tinyint(1) DEFAULT '0',
  `nombre_comunidad` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pertenece_otra_hermandad` tinyint(1) DEFAULT '0',
  `nombre_rol_otra_hermandad` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sacramentos_recibidos` json DEFAULT NULL COMMENT 'Array de sacramentos recibidos',
  `fecha_confirmacion` date DEFAULT NULL,
  `familiar_en_institucion` tinyint(1) DEFAULT '0',
  `familiar_nombre_p` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `familiar_n_parentesco` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `regularidad_participacion` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `actividades_interes` json DEFAULT NULL,
  `restricciones_participacion` json DEFAULT NULL,
  `especificar_restricciones` text COLLATE utf8mb4_unicode_ci,
  `fecha_ingreso_cuadrilla` date DEFAULT NULL,
  `donacion_organos` tinyint(1) DEFAULT '0',
  `alergias_medicamentos` tinyint(1) DEFAULT '0',
  `especificar_alergias` text COLLATE utf8mb4_unicode_ci,
  `enfermedades_cronicas` text COLLATE utf8mb4_unicode_ci,
  `contacto_emergencia_nombre` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telefono_emergencia` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parentesco_emergencia` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `antecedentes_penales` tinyint(1) DEFAULT '0',
  `antecedentes_judiciales` tinyint(1) DEFAULT '0',
  `antecedentes_policiales` tinyint(1) DEFAULT '0',
  `obligaciones_alimentarias` tinyint(1) DEFAULT '0',
  `estado` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT 'activo',
  `fecha_ingreso` date DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `categoria_principal_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Categoría actual principal',
  `estado_actual` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT 'activo',
  `fecha_ultimo_pago` date DEFAULT NULL,
  `deuda_acumulada` decimal(10,2) DEFAULT '0.00',
  `notas_internas` text COLLATE utf8mb4_unicode_ci COMMENT 'Notas privadas de administración',
  `users_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`colegiado_id`),
  UNIQUE KEY `dni` (`dni`),
  UNIQUE KEY `codigo` (`codigo`),
  KEY `idx_colegiado_estado` (`estado__id`),
  KEY `idx_estado_actual` (`estado_actual`),
  KEY `idx_categoria_principal` (`categoria_principal_id`),
  KEY `fk_colegiado_users` (`users_id`),
  CONSTRAINT `fk_colegiado_users` FOREIGN KEY (`users_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `colegiado_data`
--

LOCK TABLES `colegiado_data` WRITE;
/*!40000 ALTER TABLE `colegiado_data` DISABLE KEYS */;
/*!40000 ALTER TABLE `colegiado_data` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `colegiado_deportes`
--

DROP TABLE IF EXISTS `colegiado_deportes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `colegiado_deportes` (
  `colegiado_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deporte` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  KEY `colegiado_id` (`colegiado_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `colegiado_deportes`
--

LOCK TABLES `colegiado_deportes` WRITE;
/*!40000 ALTER TABLE `colegiado_deportes` DISABLE KEYS */;
/*!40000 ALTER TABLE `colegiado_deportes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `colegiado_documentos`
--

DROP TABLE IF EXISTS `colegiado_documentos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `colegiado_documentos` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `colegiado_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_documento` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre_archivo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ruta_archivo` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tamaño_archivo` int DEFAULT NULL,
  `tipo_mime` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `es_requerido` tinyint(1) DEFAULT '0',
  `fecha_subida` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `fecha_actualizacion` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `estado` enum('pendiente','aprobado','rechazado') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'pendiente',
  `observaciones` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_documento_por_hermano` (`colegiado_id`,`tipo_documento`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `colegiado_documentos`
--

LOCK TABLES `colegiado_documentos` WRITE;
/*!40000 ALTER TABLE `colegiado_documentos` DISABLE KEYS */;
/*!40000 ALTER TABLE `colegiado_documentos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `colegiado_estado`
--

DROP TABLE IF EXISTS `colegiado_estado`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `colegiado_estado` (
  `colegiado_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_documento` date NOT NULL,
  `ultima_fecha_pago` date NOT NULL,
  `codigo` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `concepto` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `habilitado` tinyint DEFAULT '0',
  `incorrecto` tinyint DEFAULT '0',
  `compromiso` tinyint DEFAULT '0',
  `vitalicio` tinyint DEFAULT '0',
  `fallecido` tinyint DEFAULT '0',
  `creado_en` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`colegiado_id`),
  KEY `colegiado_id` (`colegiado_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `colegiado_estado`
--

LOCK TABLES `colegiado_estado` WRITE;
/*!40000 ALTER TABLE `colegiado_estado` DISABLE KEYS */;
/*!40000 ALTER TABLE `colegiado_estado` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `colegiado_estados`
--

DROP TABLE IF EXISTS `colegiado_estados`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `colegiado_estados` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `colegiado_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_estado` date NOT NULL,
  `fecha_fin_estado` date DEFAULT NULL,
  `motivo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `observaciones` text COLLATE utf8mb4_unicode_ci,
  `archivo_justificacion` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `creado_por` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_estado_activo` (`colegiado_id`,`fecha_fin_estado`),
  KEY `estado_id` (`estado_id`),
  KEY `idx_colegiado_estado` (`colegiado_id`,`estado_id`),
  KEY `idx_fecha_estado` (`fecha_estado`),
  KEY `idx_estado_activo` (`colegiado_id`,`fecha_fin_estado`),
  CONSTRAINT `colegiado_estados_ibfk_2` FOREIGN KEY (`estado_id`) REFERENCES `estados` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `colegiado_estados`
--

LOCK TABLES `colegiado_estados` WRITE;
/*!40000 ALTER TABLE `colegiado_estados` DISABLE KEYS */;
/*!40000 ALTER TABLE `colegiado_estados` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `colegiado_estudios`
--

DROP TABLE IF EXISTS `colegiado_estudios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `colegiado_estudios` (
  `colegiado_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo` enum('superior','especialidad') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `grado_academico` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `titulo_profesional` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mencion` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `universidad` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha_expedicion` date DEFAULT NULL,
  KEY `colegiado_id` (`colegiado_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `colegiado_estudios`
--

LOCK TABLES `colegiado_estudios` WRITE;
/*!40000 ALTER TABLE `colegiado_estudios` DISABLE KEYS */;
/*!40000 ALTER TABLE `colegiado_estudios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `colegiado_familia`
--

DROP TABLE IF EXISTS `colegiado_familia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `colegiado_familia` (
  `colegiado_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo` enum('pareja','hijo','referencia') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombres` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `apellidos` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dni` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sexo` enum('M','F') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `grupo_sanguineo` enum('A+','A-','B+','B-','AB+','AB-','O+','O-') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  KEY `colegiado_id` (`colegiado_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `colegiado_familia`
--

LOCK TABLES `colegiado_familia` WRITE;
/*!40000 ALTER TABLE `colegiado_familia` DISABLE KEYS */;
/*!40000 ALTER TABLE `colegiado_familia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `colegiado_instrumentos`
--

DROP TABLE IF EXISTS `colegiado_instrumentos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `colegiado_instrumentos` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_instrumento` enum('Metales','Maderas','Percusión') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `categoria_tipo_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'FK a colegiado_categorias (Maderas, Bronce, Percusión)',
  `descripcion` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `activo` tinyint DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_nombre_tipo` (`nombre`,`tipo_instrumento`),
  KEY `idx_tipo_activo` (`tipo_instrumento`,`activo`),
  KEY `idx_categoria_activo` (`categoria_tipo_id`,`activo`),
  CONSTRAINT `colegiado_instrumentos_ibfk_1` FOREIGN KEY (`categoria_tipo_id`) REFERENCES `colegiado_categorias` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `colegiado_instrumentos`
--

LOCK TABLES `colegiado_instrumentos` WRITE;
/*!40000 ALTER TABLE `colegiado_instrumentos` DISABLE KEYS */;
INSERT INTO `colegiado_instrumentos` (`id`, `nombre`, `tipo_instrumento`, `categoria_tipo_id`, `descripcion`, `activo`, `created_at`, `updated_at`) VALUES ('1713b7e8-4dbc-44cc-9a7e-40e7c64f57f9','madera 4','Percusión','bd4ea008-a80b-11f0-9e2b-74f46f4c300d','dasdsa',1,'2025-10-13 16:10:13','2025-10-13 16:10:13'),('5f941b64-9ac0-4ddb-9c73-4bc100bb93ed','per2','Percusión','bd4ea008-a80b-11f0-9e2b-74f46f4c300d','',1,'2025-10-16 14:05:28','2025-10-16 14:05:28'),('62672148-ddf3-4efa-8756-60715046cdd4','InstrumentoPrueba3','Metales','91d49286-9f8a-11f0-b51d-c142075dbea1','',1,'2025-10-13 03:23:05','2025-10-13 03:23:05'),('64073a6e-19f4-4138-981d-a4ac79f4014c','sda','Metales','34987c84-59b0-42d8-adfa-6a5ce4d016a7','sad',1,'2025-10-13 17:06:13','2025-10-13 17:06:13'),('65d7f165-f2fc-4ff7-936f-4d8a8e7a24f9','Metal 1','Metales','91d4d584-9f8a-11f0-b51d-c142075dbea1','',1,'2025-10-13 03:34:36','2025-10-13 03:34:36'),('84c315be-e693-4fa3-a6b3-6dc54695718f','Madera 1','Maderas','91d4d584-9f8a-11f0-b51d-c142075dbea1','',1,'2025-10-13 03:35:03','2025-10-13 03:35:03'),('94f60110-8f8c-4091-be2c-e493d8337897','InstrumentoDesdeComp','Metales','91d4d584-9f8a-11f0-b51d-c142075dbea1','',1,'2025-10-13 03:27:36','2025-10-13 03:27:36'),('a980c6c0-9152-4011-a731-a96c987e8536','zxc','Percusión','bd4ea008-a80b-11f0-9e2b-74f46f4c300d','cxz',1,'2025-10-13 14:50:42','2025-10-13 14:50:42'),('cccbffa9-b792-42d3-8a91-d82c42f8a220','dsadasdas','Maderas','bd4e667e-a80b-11f0-9e2b-74f46f4c300d','asdsadsa',1,'2025-10-13 16:09:55','2025-10-13 16:09:55'),('eb672ed3-1ad9-4b4a-a2b4-77d41b679ba0','qwer','Percusión','bd4ea008-a80b-11f0-9e2b-74f46f4c300d','qwe qw',1,'2025-10-13 17:06:34','2025-10-13 17:06:34');
/*!40000 ALTER TABLE `colegiado_instrumentos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `colegiado_reglas_categoria`
--

DROP TABLE IF EXISTS `colegiado_reglas_categoria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `colegiado_reglas_categoria` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `categoria_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `edad_minima` int DEFAULT NULL,
  `tiempo_minimo_meses` int DEFAULT NULL,
  `requiere_aprobacion` tinyint DEFAULT '1',
  `maximo_asignaciones` int DEFAULT NULL,
  `activa` tinyint DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_categoria_activa` (`categoria_id`,`activa`),
  CONSTRAINT `colegiado_reglas_categoria_ibfk_1` FOREIGN KEY (`categoria_id`) REFERENCES `colegiado_categorias` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `colegiado_reglas_categoria`
--

LOCK TABLES `colegiado_reglas_categoria` WRITE;
/*!40000 ALTER TABLE `colegiado_reglas_categoria` DISABLE KEYS */;
/*!40000 ALTER TABLE `colegiado_reglas_categoria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `colegiado_residencia`
--

DROP TABLE IF EXISTS `colegiado_residencia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `colegiado_residencia` (
  `colegiado_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `direccion` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `referencia` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `region` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `provincia` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `distrito` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  KEY `colegiado_id` (`colegiado_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `colegiado_residencia`
--

LOCK TABLES `colegiado_residencia` WRITE;
/*!40000 ALTER TABLE `colegiado_residencia` DISABLE KEYS */;
/*!40000 ALTER TABLE `colegiado_residencia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `colegiado_trabajo`
--

DROP TABLE IF EXISTS `colegiado_trabajo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `colegiado_trabajo` (
  `colegiado_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `centro_trabajo` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sector` enum('publico','privado','independiente') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cargo` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `direccion` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `region` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `provincia` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `distrito` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  KEY `colegiado_id` (`colegiado_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `colegiado_trabajo`
--

LOCK TABLES `colegiado_trabajo` WRITE;
/*!40000 ALTER TABLE `colegiado_trabajo` DISABLE KEYS */;
/*!40000 ALTER TABLE `colegiado_trabajo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `concepto_egreso`
--

DROP TABLE IF EXISTS `concepto_egreso`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `concepto_egreso` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `codigo` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `concepto_egreso`
--

LOCK TABLES `concepto_egreso` WRITE;
/*!40000 ALTER TABLE `concepto_egreso` DISABLE KEYS */;
INSERT INTO `concepto_egreso` (`id`, `codigo`, `descripcion`, `tipo`, `estado`, `created_at`, `updated_at`) VALUES ('8858bdac-d0be-40da-8e9e-fc6c5c99f8da','123','prueba de registro','SERVICIOS_PUBLICOS',1,'2025-10-10 17:24:26','2025-10-10 17:24:26');
/*!40000 ALTER TABLE `concepto_egreso` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `conceptos`
--

DROP TABLE IF EXISTS `conceptos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `conceptos` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `codigo` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `precio` decimal(10,2) DEFAULT '0.00',
  `afecta_igv` tinyint(1) DEFAULT '1',
  `tipo` enum('CUOTA','SERVICIO','PRODUCTO','ALQUILER','OTRO') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'OTRO',
  `estado` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `conceptos`
--

LOCK TABLES `conceptos` WRITE;
/*!40000 ALTER TABLE `conceptos` DISABLE KEYS */;
INSERT INTO `conceptos` (`id`, `codigo`, `nombre`, `precio`, `afecta_igv`, `tipo`, `estado`, `created_at`, `updated_at`) VALUES ('01cf6271-b1d4-4cac-90bc-b872ce32990d','02','Cuotas Ordinarias',15.00,0,'CUOTA',1,'2025-09-13 16:35:43','2025-09-13 16:35:43'),('1156c596-29ec-46a8-b844-0ac5bc3b0867','090007','Solapero',35.00,1,'PRODUCTO',1,'2025-09-15 15:00:14','2025-09-15 15:00:14'),('4c0c0df5-0ef8-4e83-b596-f1b326f4c982','090006','Medalla',50.00,1,'PRODUCTO',1,'2025-09-15 14:59:51','2025-09-15 14:59:51');
/*!40000 ALTER TABLE `conceptos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `config`
--

DROP TABLE IF EXISTS `config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `config` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `igv` decimal(5,2) NOT NULL,
  `detraccion` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ruc` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre_comercial` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ubigeo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `direccion` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `departamento` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `provincia` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `distrito` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `codpais` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `razon_social` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `usuario` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `clave` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `firma` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sunat` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `configuracion_sistema`
--

DROP TABLE IF EXISTS `configuracion_sistema`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `configuracion_sistema` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `clave` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor` text COLLATE utf8mb4_unicode_ci,
  `tipo_dato` enum('string','number','boolean','json') COLLATE utf8mb4_unicode_ci DEFAULT 'string',
  `categoria` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'general, correos, pagos, etc.',
  `descripcion` text COLLATE utf8mb4_unicode_ci,
  `es_editable` tinyint(1) DEFAULT '1',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `clave` (`clave`),
  KEY `idx_categoria` (`categoria`),
  KEY `idx_clave` (`clave`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `configuracion_sistema`
--

LOCK TABLES `configuracion_sistema` WRITE;
/*!40000 ALTER TABLE `configuracion_sistema` DISABLE KEYS */;
INSERT INTO `configuracion_sistema` (`id`, `clave`, `valor`, `tipo_dato`, `categoria`, `descripcion`, `es_editable`, `updated_at`, `updated_by`) VALUES ('552221ca-aedd-11f0-bdea-19277bf14894','sistema.nombre','Sistema HSMA','string','general','Nombre del sistema',1,'2025-10-22 00:23:28',NULL),('5522267a-aedd-11f0-bdea-19277bf14894','sistema.version','1.0.0','string','general','Versión actual',1,'2025-10-22 00:23:28',NULL),('5522285a-aedd-11f0-bdea-19277bf14894','egresos.requiere_aprobacion_mayordomo','true','boolean','egresos','Toda solicitud de egreso debe ser aprobada por mayordomo',1,'2025-10-22 00:23:28',NULL),('552229ae-aedd-11f0-bdea-19277bf14894','egresos.monto_max_sin_aprobacion','500','number','egresos','Monto máximo en soles sin necesidad de aprobación',1,'2025-10-22 00:23:28',NULL),('55222aa8-aedd-11f0-bdea-19277bf14894','eventos.dias_min_anticipacion','7','number','eventos','Días mínimos para crear evento',1,'2025-10-22 00:23:28',NULL),('55222b98-aedd-11f0-bdea-19277bf14894','inventario.alerta_stock_minimo','true','boolean','inventario','Enviar alertas cuando stock llegue al mínimo',1,'2025-10-22 00:23:28',NULL),('55222c7e-aedd-11f0-bdea-19277bf14894','correos.smtp_enabled','false','boolean','correos','Habilitar envío de correos',1,'2025-10-22 00:23:28',NULL),('55222d64-aedd-11f0-bdea-19277bf14894','notificaciones.enabled','true','boolean','notificaciones','Habilitar notificaciones internas',1,'2025-10-22 00:23:28',NULL);
/*!40000 ALTER TABLE `configuracion_sistema` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `configuracion_sistema_secretaria`
--

DROP TABLE IF EXISTS `configuracion_sistema_secretaria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `configuracion_sistema_secretaria` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT (uuid()),
  `clave` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Clave de configuración (ej: notifications.email)',
  `valor` text COLLATE utf8mb4_unicode_ci COMMENT 'Valor de la configuración',
  `tipo_dato` enum('boolean','integer','string','json','decimal','date') COLLATE utf8mb4_unicode_ci DEFAULT 'string',
  `descripcion` text COLLATE utf8mb4_unicode_ci COMMENT 'Descripción de para qué sirve esta configuración',
  `categoria` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Categoría: notifications, timeLimits, reports, security, etc.',
  `es_editable` tinyint(1) DEFAULT '1' COMMENT '1 = puede ser modificado desde la interfaz',
  `es_critico` tinyint(1) DEFAULT '0' COMMENT '1 = requiere confirmación para cambiar',
  `orden_display` int DEFAULT '0',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Usuario que realizó el último cambio',
  PRIMARY KEY (`id`),
  UNIQUE KEY `clave` (`clave`),
  KEY `updated_by` (`updated_by`),
  KEY `idx_categoria` (`categoria`),
  KEY `idx_clave` (`clave`),
  KEY `idx_es_editable` (`es_editable`),
  CONSTRAINT `configuracion_sistema_secretaria_ibfk_1` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Configuraciones del sistema de secretaría';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `configuracion_sistema_secretaria`
--

LOCK TABLES `configuracion_sistema_secretaria` WRITE;
/*!40000 ALTER TABLE `configuracion_sistema_secretaria` DISABLE KEYS */;
INSERT INTO `configuracion_sistema_secretaria` (`id`, `clave`, `valor`, `tipo_dato`, `descripcion`, `categoria`, `es_editable`, `es_critico`, `orden_display`, `updated_at`, `updated_by`) VALUES ('aa6d04c6-b291-11f0-8a3f-de0a99e09859','notifications.email','true','boolean','Enviar notificaciones por correo electrónico','notifications',1,0,1,'2025-10-26 17:31:54',NULL),('aa6da548-b291-11f0-8a3f-de0a99e09859','notifications.reminders','true','boolean','Enviar recordatorios de tareas pendientes','notifications',1,0,2,'2025-10-26 17:31:54',NULL),('aa6dab1a-b291-11f0-8a3f-de0a99e09859','notifications.delays','true','boolean','Notificar sobre procesos atrasados','notifications',1,0,3,'2025-10-26 17:31:54',NULL),('aa6dae12-b291-11f0-8a3f-de0a99e09859','notifications.approval_requests','true','boolean','Notificar solicitudes de aprobación','notifications',1,0,4,'2025-10-26 17:31:54',NULL),('b8f7f99c-b291-11f0-8a3f-de0a99e09859','timeLimits.maxStepTime','7','integer','Tiempo máximo por paso en días','timeLimits',1,0,1,'2025-10-26 17:32:19',NULL),('b8f80144-b291-11f0-8a3f-de0a99e09859','timeLimits.reminderBeforeDue','2','integer','Días antes del vencimiento para enviar recordatorio','timeLimits',1,0,2,'2025-10-26 17:32:19',NULL),('b8f803ce-b291-11f0-8a3f-de0a99e09859','timeLimits.criticalThreshold','1','integer','Días antes del vencimiento considerado crítico','timeLimits',1,0,3,'2025-10-26 17:32:19',NULL),('b8f85b4e-b291-11f0-8a3f-de0a99e09859','reports.autoGenerate','true','boolean','Generar reportes automáticamente','reports',1,0,1,'2025-10-26 17:32:19',NULL),('b8f86242-b291-11f0-8a3f-de0a99e09859','reports.frequency','semanal','string','Frecuencia de generación: diario, semanal, mensual','reports',1,0,2,'2025-10-26 17:32:19',NULL),('b8f864ea-b291-11f0-8a3f-de0a99e09859','reports.schedule','09:00','string','Hora de generación de reportes','reports',1,0,3,'2025-10-26 17:32:19',NULL),('b8f866fc-b291-11f0-8a3f-de0a99e09859','reports.recipients','[]','json','Lista de emails para envío de reportes','reports',1,0,4,'2025-10-26 17:32:19',NULL),('b8f8b724-b291-11f0-8a3f-de0a99e09859','security.requireSignature','true','boolean','Requerir firma digital en documentos','security',1,1,1,'2025-10-26 17:32:19',NULL),('b8f8bf6c-b291-11f0-8a3f-de0a99e09859','security.maxFileSize','10240','integer','Tamaño máximo de archivo en KB','security',1,0,2,'2025-10-26 17:32:19',NULL),('b8f8c264-b291-11f0-8a3f-de0a99e09859','security.allowedFileTypes','[\"pdf\",\"jpg\",\"jpeg\",\"png\",\"docx\",\"xlsx\"]','json','Tipos de archivo permitidos','security',1,0,3,'2025-10-26 17:32:19',NULL);
/*!40000 ALTER TABLE `configuracion_sistema_secretaria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `correlativos`
--

DROP TABLE IF EXISTS `correlativos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `correlativos` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo` enum('prefijo','sufijo','numerador') COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `activo` tinyint DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `correlativos`
--

LOCK TABLES `correlativos` WRITE;
/*!40000 ALTER TABLE `correlativos` DISABLE KEYS */;
INSERT INTO `correlativos` (`id`, `nombre`, `valor`, `tipo`, `descripcion`, `activo`, `created_at`) VALUES ('1','Prefijo Principal','1','prefijo','Prefijo general para códigos o documentos (Hermandad del Señor de los Milagros).',1,'2025-10-13 01:03:00'),('2','Sufijo Correlativo A','1','sufijo','Sufijo A para correlativos.',1,'2025-10-13 01:03:00'),('a46b9e0b-10b3-4bdd-8aa8-4caf5b7bb241','HSM','HSM','prefijo',NULL,1,'2025-12-03 18:13:09'),('d7323e2c-cafe-47b0-a4f3-32524ce1ce39','A','A','sufijo',NULL,1,'2025-12-03 18:13:14');
/*!40000 ALTER TABLE `correlativos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dashboard_widgets_config`
--

DROP TABLE IF EXISTS `dashboard_widgets_config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dashboard_widgets_config` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `widget_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `widget_order` int DEFAULT '0',
  `is_visible` tinyint(1) DEFAULT '1',
  `widget_config` json DEFAULT NULL COMMENT 'Configuración específica del widget',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_role_widget` (`role_id`,`widget_name`),
  KEY `idx_role` (`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dashboard_widgets_config`
--

LOCK TABLES `dashboard_widgets_config` WRITE;
/*!40000 ALTER TABLE `dashboard_widgets_config` DISABLE KEYS */;
/*!40000 ALTER TABLE `dashboard_widgets_config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_egreso`
--

DROP TABLE IF EXISTS `detalle_egreso`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_egreso` (
  `iddetalle` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `idegreso` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `cantidad` decimal(10,2) NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `igv` decimal(10,2) DEFAULT '0.00',
  `subtotal` decimal(10,2) NOT NULL,
  `total` decimal(10,2) NOT NULL,
  PRIMARY KEY (`iddetalle`),
  KEY `idegreso` (`idegreso`),
  CONSTRAINT `detalle_egreso_ibfk_1` FOREIGN KEY (`idegreso`) REFERENCES `egreso` (`idegreso`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_egreso`
--

LOCK TABLES `detalle_egreso` WRITE;
/*!40000 ALTER TABLE `detalle_egreso` DISABLE KEYS */;
/*!40000 ALTER TABLE `detalle_egreso` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detracciones`
--

DROP TABLE IF EXISTS `detracciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detracciones` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `codigo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `porcentaje` decimal(5,2) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detracciones`
--

LOCK TABLES `detracciones` WRITE;
/*!40000 ALTER TABLE `detracciones` DISABLE KEYS */;
/*!40000 ALTER TABLE `detracciones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `documentos_emitidos`
--

DROP TABLE IF EXISTS `documentos_emitidos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `documentos_emitidos` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nro_documento` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha_emision` date NOT NULL,
  `destinatario` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `asunto` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tipo_codigo` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_nombre` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `archivo_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estado` enum('Borrador','Pendiente Firma','Firmado','Enviado','Entregado') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Borrador',
  `observaciones` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `documentos_emitidos`
--

LOCK TABLES `documentos_emitidos` WRITE;
/*!40000 ALTER TABLE `documentos_emitidos` DISABLE KEYS */;
/*!40000 ALTER TABLE `documentos_emitidos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `documentos_recibidos`
--

DROP TABLE IF EXISTS `documentos_recibidos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `documentos_recibidos` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nro_documento` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha_recepcion` date NOT NULL,
  `remitente` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `asunto` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tipo_codigo` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_nombre` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `archivo_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estado` enum('Pendiente','En Revisión','Derivado','Atendido','Archivado') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Pendiente',
  `observaciones` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `documentos_recibidos`
--

LOCK TABLES `documentos_recibidos` WRITE;
/*!40000 ALTER TABLE `documentos_recibidos` DISABLE KEYS */;
/*!40000 ALTER TABLE `documentos_recibidos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `documentos_tipos`
--

DROP TABLE IF EXISTS `documentos_tipos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `documentos_tipos` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `codigo` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `categoria` enum('Recibido','Emitido') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado` enum('Activo','Inactivo') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Activo',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `documentos_tipos`
--

LOCK TABLES `documentos_tipos` WRITE;
/*!40000 ALTER TABLE `documentos_tipos` DISABLE KEYS */;
INSERT INTO `documentos_tipos` (`id`, `codigo`, `nombre`, `categoria`, `estado`, `created_at`, `updated_at`) VALUES ('1b039f8f-dd5f-4d7b-b57b-4da85cd9db90','oficio123','Oficios','Emitido','Activo','2025-09-30 15:30:47','2025-09-30 15:30:47'),('f947386c-9e1b-11f0-8b43-2f0fbe8a7bca','OFICIO-001','Oficio de solicitud','Recibido','Activo','2025-09-30 16:39:03','2025-09-30 16:39:03'),('f949e120-9e1b-11f0-8b43-2f0fbe8a7bca','OFICIO-002','Carta de respuesta','Emitido','Activo','2025-09-30 16:39:03','2025-09-30 16:39:03'),('f949e27e-9e1b-11f0-8b43-2f0fbe8a7bca','OFICIO-003','Informe de actividad','Emitido','Activo','2025-09-30 16:39:03','2025-09-30 16:39:03'),('f949e2e2-9e1b-11f0-8b43-2f0fbe8a7bca','OFICIO-004','Memorando interno','Emitido','Inactivo','2025-09-30 16:39:03','2025-09-30 16:39:03'),('f949e332-9e1b-11f0-8b43-2f0fbe8a7bca','OFICIO-005','Certificado de recibo','Recibido','Activo','2025-09-30 16:39:03','2025-09-30 16:39:03');
/*!40000 ALTER TABLE `documentos_tipos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `egreso`
--

DROP TABLE IF EXISTS `egreso`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `egreso` (
  `idegreso` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `idproveedor` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_documento` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `serie` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha` date NOT NULL,
  `fecha_vencimiento` date DEFAULT NULL,
  `orden_compra` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `observaciones` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `subtotal` decimal(10,2) NOT NULL,
  `igv` decimal(10,2) NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `moneda` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado` enum('borrador','pendiente','aprobado','pagado','anulado') COLLATE utf8mb4_unicode_ci DEFAULT 'pendiente',
  `tipo_gasto` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Corriente, Capital, etc.',
  `categoria` varchar(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `metodo_pago` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `referencia_pago` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `saldo` decimal(12,2) DEFAULT '0.00' COMMENT 'Saldo pendiente por pagar',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`idegreso`),
  KEY `idproveedor` (`idproveedor`),
  KEY `idx_estado` (`estado`),
  KEY `idx_fecha` (`fecha`),
  KEY `idx_tipo_gasto` (`tipo_gasto`),
  KEY `fk_egreso_categoria` (`categoria`),
  CONSTRAINT `egreso_ibfk_1` FOREIGN KEY (`idproveedor`) REFERENCES `proveedor` (`id`),
  CONSTRAINT `fk_egreso_categoria` FOREIGN KEY (`categoria`) REFERENCES `egreso_categorias` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `egreso`
--

LOCK TABLES `egreso` WRITE;
/*!40000 ALTER TABLE `egreso` DISABLE KEYS */;
/*!40000 ALTER TABLE `egreso` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_log_egreso_aprobacion` AFTER UPDATE ON `egreso` FOR EACH ROW BEGIN
    IF OLD.estado != NEW.estado THEN
        INSERT INTO actividades_log (
            id, usuario_id, usuario_nombre, tabla, accion, entidad_tipo, entidad_id, 
            entidad_nombre, descripcion, datos_previos, datos_nuevos, ip_address, user_agent, created_at
        ) VALUES (
            UUID(), 
            'system',  -- usuario_id
            'Sistema', -- usuario_nombre
            'egreso',  -- tabla
            'cambio_estado', 
            'egreso', 
            NEW.idegreso,
            CONCAT('Egreso ', NEW.serie, '-', NEW.numero), -- entidad_nombre
            CONCAT('Cambio de estado de ', OLD.estado, ' a ', NEW.estado),
            JSON_OBJECT('estado', OLD.estado),
            JSON_OBJECT('estado', NEW.estado),
            'system',  -- ip_address
            'trigger', -- user_agent
            NOW()
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `egreso_categorias`
--

DROP TABLE IF EXISTS `egreso_categorias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `egreso_categorias` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `codigo` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_gasto` enum('Corriente','Capital','Extraordinario','Formación','Comunicación','Festividades') COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` text COLLATE utf8mb4_unicode_ci,
  `color` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT 'blue',
  `requiere_aprobacion` tinyint(1) DEFAULT '1',
  `monto_maximo_sin_aprobacion` decimal(12,2) DEFAULT '0.00',
  `activo` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`),
  KEY `idx_tipo` (`tipo_gasto`),
  KEY `idx_activo` (`activo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `egreso_categorias`
--

LOCK TABLES `egreso_categorias` WRITE;
/*!40000 ALTER TABLE `egreso_categorias` DISABLE KEYS */;
INSERT INTO `egreso_categorias` (`id`, `codigo`, `nombre`, `tipo_gasto`, `descripcion`, `color`, `requiere_aprobacion`, `monto_maximo_sin_aprobacion`, `activo`, `created_at`, `updated_at`) VALUES ('551d2f94-aedd-11f0-bdea-19277bf14894','COR-001','Servicios Básicos','Corriente',NULL,'blue',0,0.00,1,'2025-10-22 00:23:28','2025-10-22 00:23:28'),('551dda2a-aedd-11f0-bdea-19277bf14894','COR-002','Mantenimiento','Corriente',NULL,'blue',1,0.00,1,'2025-10-22 00:23:28','2025-10-22 00:23:28'),('551dde26-aedd-11f0-bdea-19277bf14894','COR-003','Suministros Oficina','Corriente',NULL,'blue',0,0.00,1,'2025-10-22 00:23:28','2025-10-22 00:23:28'),('551ddfd4-aedd-11f0-bdea-19277bf14894','CAP-001','Infraestructura','Capital',NULL,'green',1,0.00,1,'2025-10-22 00:23:28','2025-10-22 00:23:28'),('551de1a0-aedd-11f0-bdea-19277bf14894','CAP-002','Equipamiento','Capital',NULL,'green',1,0.00,1,'2025-10-22 00:23:28','2025-10-22 00:23:28'),('551de312-aedd-11f0-bdea-19277bf14894','EXT-001','Eventos Especiales','Extraordinario',NULL,'yellow',1,0.00,1,'2025-10-22 00:23:28','2025-10-22 00:23:28'),('551de466-aedd-11f0-bdea-19277bf14894','EXT-002','Emergencias','Extraordinario',NULL,'yellow',1,0.00,1,'2025-10-22 00:23:28','2025-10-22 00:23:28'),('551de5b0-aedd-11f0-bdea-19277bf14894','FOR-001','Capacitación Hermanos','Formación',NULL,'purple',1,0.00,1,'2025-10-22 00:23:28','2025-10-22 00:23:28'),('551de7cc-aedd-11f0-bdea-19277bf14894','COM-001','Material Comunicación','Comunicación',NULL,'red',0,0.00,1,'2025-10-22 00:23:28','2025-10-22 00:23:28'),('551de8b2-aedd-11f0-bdea-19277bf14894','FES-001','Procesiones','Festividades',NULL,'orange',1,0.00,1,'2025-10-22 00:23:28','2025-10-22 00:23:28');
/*!40000 ALTER TABLE `egreso_categorias` ENABLE KEYS */;
UNLOCK TABLES;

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

--
-- Dumping data for table `egreso_solicitudes`
--

LOCK TABLES `egreso_solicitudes` WRITE;
/*!40000 ALTER TABLE `egreso_solicitudes` DISABLE KEYS */;
/*!40000 ALTER TABLE `egreso_solicitudes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `egreso_solicitudes_documentos`
--

DROP TABLE IF EXISTS `egreso_solicitudes_documentos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `egreso_solicitudes_documentos` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `solicitud_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre_archivo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ruta_archivo` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_mime` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tamano_bytes` bigint DEFAULT NULL,
  `uploaded_by` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_solicitud` (`solicitud_id`),
  CONSTRAINT `egreso_solicitudes_documentos_ibfk_1` FOREIGN KEY (`solicitud_id`) REFERENCES `egreso_solicitudes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `egreso_solicitudes_documentos`
--

LOCK TABLES `egreso_solicitudes_documentos` WRITE;
/*!40000 ALTER TABLE `egreso_solicitudes_documentos` DISABLE KEYS */;
/*!40000 ALTER TABLE `egreso_solicitudes_documentos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `empresa`
--

DROP TABLE IF EXISTS `empresa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `empresa` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ruc` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nombre` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tipo_contribuyente` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ncomercial` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `condicion` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estado_contribuyente` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fechai` date DEFAULT NULL,
  `departamento` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `provincia` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `distrito` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `domicilio_fiscal` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `joined` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `empresa`
--

LOCK TABLES `empresa` WRITE;
/*!40000 ALTER TABLE `empresa` DISABLE KEYS */;
/*!40000 ALTER TABLE `empresa` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `estados`
--

DROP TABLE IF EXISTS `estados`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `estados` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `codigo` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tipo` enum('HABILITADO','SUSPENDIDO','SEPARADO','EXPULSADO','LICENCIA','FALLECIDO','RETIRADO') COLLATE utf8mb4_unicode_ci NOT NULL,
  `permite_actividades` tinyint(1) DEFAULT '0',
  `requiere_justificacion` tinyint(1) DEFAULT '0',
  `orden_display` int DEFAULT '0',
  `activo` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `estados`
--

LOCK TABLES `estados` WRITE;
/*!40000 ALTER TABLE `estados` DISABLE KEYS */;
INSERT INTO `estados` (`id`, `codigo`, `nombre`, `descripcion`, `tipo`, `permite_actividades`, `requiere_justificacion`, `orden_display`, `activo`, `created_at`, `updated_at`) VALUES ('70561e18-a9d0-11f0-8610-010f4b4a9301','HABILITADO','Habilitado','Hermano activo con todos los derechos y obligaciones','HABILITADO',1,0,1,1,'2025-10-15 14:08:35','2025-10-16 10:23:29'),('70564406-a9d0-11f0-8610-010f4b4a9301','LICENCIA','En Licencia','Hermano con licencia temporal por motivos justificados','LICENCIA',0,1,2,1,'2025-10-15 14:08:35','2025-10-15 14:08:35'),('7056462c-a9d0-11f0-8610-010f4b4a9301','SUSPENDIDO','Suspendido','Hermano suspendido temporalmente por incumplimiento','SUSPENDIDO',0,1,3,1,'2025-10-15 14:08:35','2025-10-15 14:08:35'),('7056471c-a9d0-11f0-8610-010f4b4a9301','SEPARADO','Separado','Hermano separado temporalmente de la hermandad','SEPARADO',0,1,4,1,'2025-10-15 14:08:35','2025-10-15 14:08:35'),('705647b2-a9d0-11f0-8610-010f4b4a9301','INACTIVO','Inactivo','Hermano inactivo por falta de participación','SEPARADO',0,0,5,1,'2025-10-15 14:08:35','2025-10-15 14:08:35'),('7056483e-a9d0-11f0-8610-010f4b4a9301','EXPULSADO','Expulsado','Hermano expulsado permanentemente de la hermandad','EXPULSADO',0,1,6,1,'2025-10-15 14:08:35','2025-10-15 14:08:35'),('705648d4-a9d0-11f0-8610-010f4b4a9301','FALLECIDO','Fallecido','Hermano fallecido','FALLECIDO',0,0,7,1,'2025-10-15 14:08:35','2025-10-15 14:08:35'),('705649c4-a9d0-11f0-8610-010f4b4a9301','RETIRADO','Retirado','Hermano que se retiró voluntariamente','RETIRADO',0,0,8,1,'2025-10-15 14:08:35','2025-10-15 14:08:35');
/*!40000 ALTER TABLE `estados` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `evento_tipo`
--

DROP TABLE IF EXISTS `evento_tipo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `evento_tipo` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `codigo_evento` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_evento` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado` enum('ACTIVO','INACTIVO') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'ACTIVO',
  `descripcion` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `color` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'blue',
  `icono` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `requiere_aprobacion` tinyint(1) DEFAULT '0',
  `dias_anticipacion` int DEFAULT '7' COMMENT 'Días mínimos de anticipación para crear',
  `permite_invitados` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_codigo_evento` (`codigo_evento`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `evento_tipo`
--

LOCK TABLES `evento_tipo` WRITE;
/*!40000 ALTER TABLE `evento_tipo` DISABLE KEYS */;
INSERT INTO `evento_tipo` (`id`, `codigo_evento`, `tipo_evento`, `estado`, `descripcion`, `created_at`, `updated_at`, `color`, `icono`, `requiere_aprobacion`, `dias_anticipacion`, `permite_invitados`) VALUES ('3cef2bf0-b58d-11f0-a149-aa11557a668d','CONF','Conferencia','ACTIVO','Conferencias y charlas','2025-10-30 12:37:46','2025-10-30 12:37:46','blue',NULL,0,7,0),('3cef3172-b58d-11f0-a149-aa11557a668d','REUN','Reunión','ACTIVO','Reuniones generales','2025-10-30 12:37:46','2025-10-30 12:37:46','blue',NULL,0,7,0),('3cef33de-b58d-11f0-a149-aa11557a668d','EUC','Celebración Eucarística','ACTIVO','Misas y celebraciones eucarísticas','2025-10-30 12:37:46','2025-10-30 12:37:46','blue',NULL,0,7,0),('3cef353c-b58d-11f0-a149-aa11557a668d','PROC','Procesión','ACTIVO','Procesiones religiosas','2025-10-30 12:37:46','2025-10-30 12:37:46','blue',NULL,0,7,0),('3cef3686-b58d-11f0-a149-aa11557a668d','ENS','Ensayo','ACTIVO','Ensayos de coro o grupos','2025-10-30 12:37:46','2025-10-30 12:37:46','blue',NULL,0,7,0),('3cef37b2-b58d-11f0-a149-aa11557a668d','JUNTA','Junta Directiva','ACTIVO','Reuniones de junta directiva','2025-10-30 12:37:46','2025-10-30 12:37:46','blue',NULL,0,7,0);
/*!40000 ALTER TABLE `evento_tipo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eventos`
--

DROP TABLE IF EXISTS `eventos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eventos` (
  `id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `codigo_tipo_evento` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_evento` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `asunto` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `fecha` date NOT NULL,
  `lugar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `inicio` time DEFAULT NULL,
  `finalizado` time DEFAULT NULL,
  `organizado_por` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `requiere_registro` tinyint(1) DEFAULT '0',
  `es_publico` tinyint(1) DEFAULT '1',
  `capacidad_maxima` int DEFAULT NULL,
  `codigo_acceso` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estado` enum('programado','cancelado','completado') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'programado',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `asistentes_confirmados` int DEFAULT '0',
  `imagen_evento` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `costo_entrada` decimal(10,2) DEFAULT '0.00',
  `salon_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_tipo_evento` (`codigo_tipo_evento`),
  KEY `idx_fecha` (`fecha`),
  KEY `idx_estado` (`estado`),
  CONSTRAINT `fk_evento_tipo` FOREIGN KEY (`codigo_tipo_evento`) REFERENCES `evento_tipo` (`codigo_evento`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eventos`
--

LOCK TABLES `eventos` WRITE;
/*!40000 ALTER TABLE `eventos` DISABLE KEYS */;
/*!40000 ALTER TABLE `eventos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eventos_asistencias`
--

DROP TABLE IF EXISTS `eventos_asistencias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eventos_asistencias` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT (uuid()),
  `evento_id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `hermano_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `asistencia` tinyint DEFAULT '0',
  `metodo_registro` enum('qr','manual','web') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'manual',
  `fecha_registro` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `observaciones` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_evento_hermano` (`evento_id`,`hermano_id`),
  CONSTRAINT `eventos_asistencias_ibfk_1` FOREIGN KEY (`evento_id`) REFERENCES `eventos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eventos_asistencias`
--

LOCK TABLES `eventos_asistencias` WRITE;
/*!40000 ALTER TABLE `eventos_asistencias` DISABLE KEYS */;
/*!40000 ALTER TABLE `eventos_asistencias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eventos_configuracion_documentos`
--

DROP TABLE IF EXISTS `eventos_configuracion_documentos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eventos_configuracion_documentos` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT (uuid()),
  `codigo` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `tipo` enum('documento','requisito','equipamiento') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'requisito',
  `obligatorio` tinyint DEFAULT '0',
  `activo` tinyint DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eventos_configuracion_documentos`
--

LOCK TABLES `eventos_configuracion_documentos` WRITE;
/*!40000 ALTER TABLE `eventos_configuracion_documentos` DISABLE KEYS */;
INSERT INTO `eventos_configuracion_documentos` (`id`, `codigo`, `nombre`, `descripcion`, `tipo`, `obligatorio`, `activo`, `created_at`, `updated_at`) VALUES ('c4e3385a-be5f-11f0-bd5a-e92d212244f2','TUNICA_MORADA','Túnica morada oficial','Túnica morada oficial de la hermandad','requisito',1,1,'2025-11-10 18:04:58','2025-11-10 18:04:58'),('c4e35e48-be5f-11f0-bd5a-e92d212244f2','CREDENCIAL','Credencial de hermano','Credencial vigente de identificación','requisito',1,1,'2025-11-10 18:04:58','2025-11-10 18:04:58'),('c4e382ba-be5f-11f0-bd5a-e92d212244f2','MASCARILLA','Mascarilla (opcional)','Mascarilla de protección','requisito',0,1,'2025-11-10 18:04:58','2025-11-10 18:04:58'),('c4e385a8-be5f-11f0-bd5a-e92d212244f2','AGUA','Agua para hidratación','Botella de agua personal','requisito',0,1,'2025-11-10 18:04:58','2025-11-10 18:04:58');
/*!40000 ALTER TABLE `eventos_configuracion_documentos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eventos_requisitos`
--

DROP TABLE IF EXISTS `eventos_requisitos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eventos_requisitos` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT (uuid()),
  `evento_id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `obligatorio` tinyint DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `evento_id` (`evento_id`),
  CONSTRAINT `eventos_requisitos_ibfk_1` FOREIGN KEY (`evento_id`) REFERENCES `eventos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eventos_requisitos`
--

LOCK TABLES `eventos_requisitos` WRITE;
/*!40000 ALTER TABLE `eventos_requisitos` DISABLE KEYS */;
/*!40000 ALTER TABLE `eventos_requisitos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eventos_solicitudes`
--

DROP TABLE IF EXISTS `eventos_solicitudes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eventos_solicitudes` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT (uuid()),
  `asunto` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` text COLLATE utf8mb4_unicode_ci,
  `fecha` date NOT NULL,
  `inicio` time NOT NULL,
  `fin` time DEFAULT NULL,
  `salon_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `usuario_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_evento_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `requiere_asistencia` tinyint(1) DEFAULT '0',
  `es_publico` tinyint(1) DEFAULT '0',
  `capacidad_maxima` int DEFAULT NULL,
  `observaciones` text COLLATE utf8mb4_unicode_ci,
  `estado` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT 'pendiente',
  `aprobado_por` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rechazado_por` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `evento_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `motivo_rechazo` text COLLATE utf8mb4_unicode_ci,
  `fecha_aprobacion` timestamp NULL DEFAULT NULL,
  `fecha_rechazo` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_solicitudes_aprobado_por` (`aprobado_por`),
  KEY `fk_solicitudes_rechazado_por` (`rechazado_por`),
  KEY `idx_solicitudes_evento_usuario_id` (`usuario_id`),
  KEY `idx_solicitudes_evento_salon_id` (`salon_id`),
  KEY `idx_solicitudes_evento_estado` (`estado`),
  KEY `idx_solicitudes_evento_fecha` (`fecha`),
  KEY `idx_solicitudes_evento_tipo_evento` (`tipo_evento_id`),
  CONSTRAINT `fk_solicitudes_aprobado_por` FOREIGN KEY (`aprobado_por`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_solicitudes_rechazado_por` FOREIGN KEY (`rechazado_por`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_solicitudes_salon` FOREIGN KEY (`salon_id`) REFERENCES `salones` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_solicitudes_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eventos_solicitudes`
--

LOCK TABLES `eventos_solicitudes` WRITE;
/*!40000 ALTER TABLE `eventos_solicitudes` DISABLE KEYS */;
/*!40000 ALTER TABLE `eventos_solicitudes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fiscalizacion_actividades`
--

DROP TABLE IF EXISTS `fiscalizacion_actividades`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fiscalizacion_actividades` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `usuario_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `usuario_nombre` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tabla` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `accion` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `entidad_tipo` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `entidad_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `entidad_nombre` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `descripcion` text COLLATE utf8mb4_unicode_ci,
  `datos_previos` json DEFAULT NULL,
  `datos_nuevos` json DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_usuario` (`usuario_id`),
  KEY `idx_entidad` (`entidad_tipo`,`entidad_id`),
  KEY `idx_created_at` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fiscalizacion_actividades`
--

LOCK TABLES `fiscalizacion_actividades` WRITE;
/*!40000 ALTER TABLE `fiscalizacion_actividades` DISABLE KEYS */;
/*!40000 ALTER TABLE `fiscalizacion_actividades` ENABLE KEYS */;
UNLOCK TABLES;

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

--
-- Dumping data for table `fiscalizacion_casos`
--

LOCK TABLES `fiscalizacion_casos` WRITE;
/*!40000 ALTER TABLE `fiscalizacion_casos` DISABLE KEYS */;
/*!40000 ALTER TABLE `fiscalizacion_casos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fiscalizacion_comentarios_revocaciones`
--

DROP TABLE IF EXISTS `fiscalizacion_comentarios_revocaciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fiscalizacion_comentarios_revocaciones` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `revocacion_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `usuario_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `usuario_nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `usuario_rol` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `texto` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo` enum('comentario','evaluacion','decision') COLLATE utf8mb4_unicode_ci DEFAULT 'comentario',
  `fecha` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_revocacion` (`revocacion_id`),
  KEY `idx_usuario` (`usuario_id`),
  CONSTRAINT `fk_comentarios_revocacion` FOREIGN KEY (`revocacion_id`) REFERENCES `fiscalizacion_revocaciones` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_comentarios_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fiscalizacion_comentarios_revocaciones`
--

LOCK TABLES `fiscalizacion_comentarios_revocaciones` WRITE;
/*!40000 ALTER TABLE `fiscalizacion_comentarios_revocaciones` DISABLE KEYS */;
/*!40000 ALTER TABLE `fiscalizacion_comentarios_revocaciones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fiscalizacion_configuraciones`
--

DROP TABLE IF EXISTS `fiscalizacion_configuraciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fiscalizacion_configuraciones` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `clave` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor` text COLLATE utf8mb4_unicode_ci,
  `tipo_dato` enum('string','number','boolean','json') COLLATE utf8mb4_unicode_ci DEFAULT 'string',
  `categoria` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` text COLLATE utf8mb4_unicode_ci,
  `es_editable` tinyint(1) DEFAULT '1',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `clave` (`clave`),
  KEY `idx_clave` (`clave`),
  KEY `idx_categoria` (`categoria`),
  KEY `fk_configuraciones_updated_by` (`updated_by`),
  CONSTRAINT `fk_configuraciones_updated_by` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fiscalizacion_configuraciones`
--

LOCK TABLES `fiscalizacion_configuraciones` WRITE;
/*!40000 ALTER TABLE `fiscalizacion_configuraciones` DISABLE KEYS */;
INSERT INTO `fiscalizacion_configuraciones` (`id`, `clave`, `valor`, `tipo_dato`, `categoria`, `descripcion`, `es_editable`, `updated_at`, `updated_by`) VALUES ('9cc14d00-bfe8-11f0-bd5a-e92d212244f2','dias_maximo_investigacion','30','number','casos','Días máximos para completar una investigación',1,'2025-11-12 16:57:03',NULL),('9cc18ebe-bfe8-11f0-bd5a-e92d212244f2','notificar_hermano_sancion','true','boolean','notificaciones','Notificar automáticamente al hermano cuando se le aplica una sanción',1,'2025-11-12 16:57:03',NULL),('9cc19116-bfe8-11f0-bd5a-e92d212244f2','dias_revocacion_pendiente','15','number','revocaciones','Días máximos para resolver una solicitud de revocación',1,'2025-11-12 16:57:03',NULL),('9cc191fc-bfe8-11f0-bd5a-e92d212244f2','gravedad_colores','{\"leve\": \"green\", \"media\": \"yellow\", \"grave\": \"red\"}','json','ui','Colores para los niveles de gravedad',1,'2025-11-12 16:57:03',NULL);
/*!40000 ALTER TABLE `fiscalizacion_configuraciones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fiscalizacion_evidencias`
--

DROP TABLE IF EXISTS `fiscalizacion_evidencias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fiscalizacion_evidencias` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `caso_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo` enum('documento','foto','testimonio','otro') COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre_archivo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre_original` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ruta_archivo` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` text COLLATE utf8mb4_unicode_ci,
  `tipo_mime` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tamano_bytes` bigint DEFAULT NULL,
  `fecha_subida` date NOT NULL,
  `subido_por` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado` enum('pendiente','revisado','aprobado','rechazado') COLLATE utf8mb4_unicode_ci DEFAULT 'pendiente',
  `observaciones` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_caso` (`caso_id`),
  KEY `idx_tipo` (`tipo`),
  KEY `idx_estado` (`estado`),
  KEY `fk_evidencias_subido_por` (`subido_por`),
  CONSTRAINT `fk_evidencias_caso` FOREIGN KEY (`caso_id`) REFERENCES `fiscalizacion_casos` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_evidencias_subido_por` FOREIGN KEY (`subido_por`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fiscalizacion_evidencias`
--

LOCK TABLES `fiscalizacion_evidencias` WRITE;
/*!40000 ALTER TABLE `fiscalizacion_evidencias` DISABLE KEYS */;
/*!40000 ALTER TABLE `fiscalizacion_evidencias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fiscalizacion_historial_sanciones`
--

DROP TABLE IF EXISTS `fiscalizacion_historial_sanciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fiscalizacion_historial_sanciones` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hermano_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sancion_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_sancion` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha` date NOT NULL,
  `estado` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_hermano` (`hermano_id`),
  KEY `idx_fecha` (`fecha`),
  KEY `fk_historial_sancion` (`sancion_id`),
  CONSTRAINT `fk_historial_hermano` FOREIGN KEY (`hermano_id`) REFERENCES `colegiado_data` (`colegiado_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_historial_sancion` FOREIGN KEY (`sancion_id`) REFERENCES `fiscalizacion_sanciones` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fiscalizacion_historial_sanciones`
--

LOCK TABLES `fiscalizacion_historial_sanciones` WRITE;
/*!40000 ALTER TABLE `fiscalizacion_historial_sanciones` DISABLE KEYS */;
/*!40000 ALTER TABLE `fiscalizacion_historial_sanciones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fiscalizacion_notificaciones`
--

DROP TABLE IF EXISTS `fiscalizacion_notificaciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fiscalizacion_notificaciones` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `destinatario_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `titulo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mensaje` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `url_accion` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `entidad_tipo` enum('caso','sancion','revocacion') COLLATE utf8mb4_unicode_ci NOT NULL,
  `entidad_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `leido` tinyint(1) DEFAULT '0',
  `fecha_leido` datetime DEFAULT NULL,
  `prioridad` enum('baja','normal','alta','urgente') COLLATE utf8mb4_unicode_ci DEFAULT 'normal',
  `metadata` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_destinatario` (`destinatario_id`),
  KEY `idx_entidad` (`entidad_tipo`,`entidad_id`),
  KEY `idx_leido` (`leido`),
  KEY `idx_created_at` (`created_at`),
  CONSTRAINT `fk_notificaciones_destinatario` FOREIGN KEY (`destinatario_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fiscalizacion_notificaciones`
--

LOCK TABLES `fiscalizacion_notificaciones` WRITE;
/*!40000 ALTER TABLE `fiscalizacion_notificaciones` DISABLE KEYS */;
/*!40000 ALTER TABLE `fiscalizacion_notificaciones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fiscalizacion_revocaciones`
--

DROP TABLE IF EXISTS `fiscalizacion_revocaciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fiscalizacion_revocaciones` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sancion_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hermano_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `motivo` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `argumentos` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_solicitud` date NOT NULL,
  `estado` enum('pendiente','aprobada','rechazada') COLLATE utf8mb4_unicode_ci DEFAULT 'pendiente',
  `prioridad` enum('baja','media','alta') COLLATE utf8mb4_unicode_ci DEFAULT 'media',
  `evidencia_adjunta` tinyint(1) DEFAULT '0',
  `evidencia_nombre` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `decision_justificacion` text COLLATE utf8mb4_unicode_ci,
  `evaluador_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha_evaluacion` date DEFAULT NULL,
  `condiciones_aprobacion` text COLLATE utf8mb4_unicode_ci,
  `solicitante_nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `solicitante_telefono` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `solicitante_email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_sancion` (`sancion_id`),
  KEY `idx_hermano` (`hermano_id`),
  KEY `idx_estado` (`estado`),
  KEY `idx_fecha_solicitud` (`fecha_solicitud`),
  KEY `fk_revocaciones_evaluador` (`evaluador_id`),
  CONSTRAINT `fk_revocaciones_evaluador` FOREIGN KEY (`evaluador_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_revocaciones_hermano` FOREIGN KEY (`hermano_id`) REFERENCES `colegiado_data` (`colegiado_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_revocaciones_sancion` FOREIGN KEY (`sancion_id`) REFERENCES `fiscalizacion_sanciones` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fiscalizacion_revocaciones`
--

LOCK TABLES `fiscalizacion_revocaciones` WRITE;
/*!40000 ALTER TABLE `fiscalizacion_revocaciones` DISABLE KEYS */;
/*!40000 ALTER TABLE `fiscalizacion_revocaciones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fiscalizacion_sanciones`
--

DROP TABLE IF EXISTS `fiscalizacion_sanciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fiscalizacion_sanciones` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `caso_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hermano_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_sancion_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date NOT NULL,
  `duracion_dias` int NOT NULL,
  `estado` enum('vigente','completada','revocada','levantada') COLLATE utf8mb4_unicode_ci DEFAULT 'vigente',
  `observaciones` text COLLATE utf8mb4_unicode_ci,
  `condiciones_levantamiento` text COLLATE utf8mb4_unicode_ci,
  `aplicada_por` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_aplicacion` date NOT NULL,
  `notificado` tinyint(1) DEFAULT '0',
  `fecha_notificacion` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_caso` (`caso_id`),
  KEY `idx_hermano` (`hermano_id`),
  KEY `idx_tipo_sancion` (`tipo_sancion_id`),
  KEY `idx_estado` (`estado`),
  KEY `idx_fecha_fin` (`fecha_fin`),
  KEY `fk_sanciones_aplicada_por` (`aplicada_por`),
  CONSTRAINT `fk_sanciones_aplicada_por` FOREIGN KEY (`aplicada_por`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_sanciones_caso` FOREIGN KEY (`caso_id`) REFERENCES `fiscalizacion_casos` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_sanciones_hermano` FOREIGN KEY (`hermano_id`) REFERENCES `colegiado_data` (`colegiado_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_sanciones_tipo` FOREIGN KEY (`tipo_sancion_id`) REFERENCES `fiscalizacion_tipos_sancion` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fiscalizacion_sanciones`
--

LOCK TABLES `fiscalizacion_sanciones` WRITE;
/*!40000 ALTER TABLE `fiscalizacion_sanciones` DISABLE KEYS */;
/*!40000 ALTER TABLE `fiscalizacion_sanciones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fiscalizacion_seguimientos`
--

DROP TABLE IF EXISTS `fiscalizacion_seguimientos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fiscalizacion_seguimientos` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `caso_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `accion` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha` date NOT NULL,
  `usuario_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `usuario_nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_seguimiento` enum('investigacion','decision','notificacion','seguimiento','cierre') COLLATE utf8mb4_unicode_ci DEFAULT 'seguimiento',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_caso` (`caso_id`),
  KEY `idx_fecha` (`fecha`),
  KEY `idx_tipo` (`tipo_seguimiento`),
  KEY `fk_seguimientos_usuario` (`usuario_id`),
  CONSTRAINT `fk_seguimientos_caso` FOREIGN KEY (`caso_id`) REFERENCES `fiscalizacion_casos` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_seguimientos_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fiscalizacion_seguimientos`
--

LOCK TABLES `fiscalizacion_seguimientos` WRITE;
/*!40000 ALTER TABLE `fiscalizacion_seguimientos` DISABLE KEYS */;
/*!40000 ALTER TABLE `fiscalizacion_seguimientos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fiscalizacion_tipos_sancion`
--

DROP TABLE IF EXISTS `fiscalizacion_tipos_sancion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fiscalizacion_tipos_sancion` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` text COLLATE utf8mb4_unicode_ci,
  `duracion_dias` int NOT NULL,
  `gravedad_minima` enum('leve','media','grave') COLLATE utf8mb4_unicode_ci NOT NULL,
  `condiciones_base` text COLLATE utf8mb4_unicode_ci,
  `activo` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_gravedad_minima` (`gravedad_minima`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fiscalizacion_tipos_sancion`
--

LOCK TABLES `fiscalizacion_tipos_sancion` WRITE;
/*!40000 ALTER TABLE `fiscalizacion_tipos_sancion` DISABLE KEYS */;
INSERT INTO `fiscalizacion_tipos_sancion` (`id`, `nombre`, `descripcion`, `duracion_dias`, `gravedad_minima`, `condiciones_base`, `activo`, `created_at`, `updated_at`) VALUES ('9cb0a996-bfe8-11f0-bd5a-e92d212244f2','Amonestación verbal','Llamada de atención formal sin registro escrito',0,'leve','Reflexión sobre la conducta inapropiada',1,'2025-11-12 16:57:03','2025-11-12 16:57:03'),('9cb1d488-bfe8-11f0-bd5a-e92d212244f2','Amonestación escrita','Sanción formal con registro escrito en el expediente',30,'leve','Presentar carta de disculpas y compromiso de mejora',1,'2025-11-12 16:57:03','2025-11-12 16:57:03'),('9cb1f0da-bfe8-11f0-bd5a-e92d212244f2','Suspensión temporal','Suspensión de actividades por tiempo determinado',90,'media','Cumplimiento completo del período de suspensión',1,'2025-11-12 16:57:03','2025-11-12 16:57:03'),('9cb1f33c-bfe8-11f0-bd5a-e92d212244f2','Suspensión prolongada','Suspensión extendida para casos graves',180,'grave','Evaluación psicológica y presentación ante comité disciplinario',1,'2025-11-12 16:57:03','2025-11-12 16:57:03');
/*!40000 ALTER TABLE `fiscalizacion_tipos_sancion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hermano_cuota`
--

DROP TABLE IF EXISTS `hermano_cuota`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hermano_cuota` (
  `id` varchar(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hermano_id` varchar(36) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Referencia a colegiado_data',
  `ingreso_id` varchar(36) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Referencia al ingreso que generó el pago',
  `tipo_cuota` enum('ORDINARIA','EXTRAORDINARIA') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ORDINARIA',
  `monto` decimal(10,2) NOT NULL DEFAULT '0.00',
  `fecha_pago` date NOT NULL,
  `created_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_hermano` (`hermano_id`),
  KEY `idx_ingreso` (`ingreso_id`),
  KEY `idx_fecha_pago` (`fecha_pago`),
  CONSTRAINT `hermano_cuota_ibfk_1` FOREIGN KEY (`ingreso_id`) REFERENCES `ingreso` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hermano_cuota`
--

LOCK TABLES `hermano_cuota` WRITE;
/*!40000 ALTER TABLE `hermano_cuota` DISABLE KEYS */;
/*!40000 ALTER TABLE `hermano_cuota` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ingreso`
--

DROP TABLE IF EXISTS `ingreso`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ingreso` (
  `id` varchar(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_documento_id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `serie` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Serie del documento (ej: 001)',
  `numero` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Número correlativo del documento',
  `fecha_emision` datetime NOT NULL,
  `tipo_receptor` enum('hermano','grupo','publico') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'hermano' COMMENT 'Tipo de receptor del ingreso',
  `receptor_id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `receptor_tipo_documento` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Tipo de documento del receptor público',
  `receptor_numero_documento` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Número de documento del receptor',
  `receptor_nombre` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Nombre completo del receptor',
  `metodo_pago_id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tipo_pago` enum('CONTADO','CREDITO') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'CONTADO',
  `tipo_operacion` enum('VENTA','DONACION','CUOTA','APORTE') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'CUOTA',
  `moneda` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PEN' COMMENT 'PEN, USD, EUR',
  `tipo_cambio_compra` decimal(10,3) DEFAULT '0.000',
  `tipo_cambio_venta` decimal(10,3) DEFAULT '0.000',
  `subtotal` decimal(10,2) NOT NULL DEFAULT '0.00',
  `igv` decimal(10,2) NOT NULL DEFAULT '0.00',
  `total` decimal(10,2) NOT NULL DEFAULT '0.00',
  `observaciones` text COLLATE utf8mb4_unicode_ci,
  `estado` enum('ACTIVO','ANULADO') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ACTIVO',
  `anulado_motivo` text COLLATE utf8mb4_unicode_ci,
  `anulado_fecha` datetime DEFAULT NULL,
  `anulado_por` varchar(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_tipo_documento` (`tipo_documento_id`),
  KEY `idx_fecha_emision` (`fecha_emision`),
  KEY `idx_receptor` (`receptor_id`),
  KEY `idx_serie_numero` (`serie`,`numero`),
  KEY `idx_estado` (`estado`),
  KEY `fk_ingreso_metodo_pago` (`metodo_pago_id`),
  KEY `idx_tipo_operacion` (`tipo_operacion`),
  CONSTRAINT `fk_ingreso_metodo_pago` FOREIGN KEY (`metodo_pago_id`) REFERENCES `metodo_pago` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_ingreso_tipo_documento` FOREIGN KEY (`tipo_documento_id`) REFERENCES `tipo_documento_ingreso` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ingreso`
--

LOCK TABLES `ingreso` WRITE;
/*!40000 ALTER TABLE `ingreso` DISABLE KEYS */;
/*!40000 ALTER TABLE `ingreso` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ingreso_detalle`
--

DROP TABLE IF EXISTS `ingreso_detalle`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ingreso_detalle` (
  `id` varchar(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ingreso_id` varchar(36) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Referencia a ingreso',
  `concepto_id` varchar(36) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Referencia a concepto',
  `concepto_nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Nombre del concepto al momento de la venta',
  `cantidad` int NOT NULL DEFAULT '1',
  `precio_unitario` decimal(10,2) NOT NULL DEFAULT '0.00',
  `descuento` decimal(10,2) NOT NULL DEFAULT '0.00',
  `total` decimal(10,2) NOT NULL DEFAULT '0.00',
  `observacion` text COLLATE utf8mb4_unicode_ci,
  `created_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_ingreso` (`ingreso_id`),
  KEY `idx_concepto` (`concepto_id`),
  KEY `idx_ingreso_concepto` (`ingreso_id`,`concepto_id`),
  CONSTRAINT `fk_detalle_ingreso` FOREIGN KEY (`ingreso_id`) REFERENCES `ingreso` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ingreso_detalle`
--

LOCK TABLES `ingreso_detalle` WRITE;
/*!40000 ALTER TABLE `ingreso_detalle` DISABLE KEYS */;
/*!40000 ALTER TABLE `ingreso_detalle` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ingreso_detalle_hermano`
--

DROP TABLE IF EXISTS `ingreso_detalle_hermano`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ingreso_detalle_hermano` (
  `id` varchar(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `detalle_id` varchar(36) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Referencia a ingreso_detalle',
  `hermano_id` varchar(36) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Referencia a colegiado_data',
  `created_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_detalle` (`detalle_id`),
  KEY `idx_hermano` (`hermano_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ingreso_detalle_hermano`
--

LOCK TABLES `ingreso_detalle_hermano` WRITE;
/*!40000 ALTER TABLE `ingreso_detalle_hermano` DISABLE KEYS */;
/*!40000 ALTER TABLE `ingreso_detalle_hermano` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ingreso_solicitudes_aprobacion`
--

DROP TABLE IF EXISTS `ingreso_solicitudes_aprobacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ingreso_solicitudes_aprobacion` (
  `id` char(36) NOT NULL,
  `tipo` enum('individual','grupo') NOT NULL,
  `hermano_id` char(36) DEFAULT NULL,
  `hermano_nombre` varchar(255) DEFAULT NULL,
  `hermano_documento` varchar(20) DEFAULT NULL,
  `hermano_estado` varchar(50) DEFAULT NULL,
  `cuadrilla_id` char(36) DEFAULT NULL,
  `categoria_id` char(36) DEFAULT NULL,
  `hermanos_data` json DEFAULT NULL,
  `justificacion` text NOT NULL,
  `datos_documento` json NOT NULL,
  `estado` enum('pendiente','aprobada','rechazada') DEFAULT 'pendiente',
  `solicitante_id` char(36) NOT NULL,
  `aprobador_id` char(36) DEFAULT NULL,
  `fecha_solicitud` datetime NOT NULL,
  `fecha_aprobacion` datetime DEFAULT NULL,
  `fecha_rechazo` datetime DEFAULT NULL,
  `motivo_rechazo` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_estado` (`estado`),
  KEY `idx_fecha_solicitud` (`fecha_solicitud`),
  KEY `idx_solicitante` (`solicitante_id`),
  KEY `idx_hermano` (`hermano_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ingreso_solicitudes_aprobacion`
--

LOCK TABLES `ingreso_solicitudes_aprobacion` WRITE;
/*!40000 ALTER TABLE `ingreso_solicitudes_aprobacion` DISABLE KEYS */;
/*!40000 ALTER TABLE `ingreso_solicitudes_aprobacion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventario`
--

DROP TABLE IF EXISTS `inventario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventario` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `codigo` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `tipo_inventario_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `categoria_inventario_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `unidad_medida_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ubicacion_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `stock_minimo` decimal(10,2) DEFAULT '0.00',
  `stock_maximo` decimal(10,2) DEFAULT '0.00',
  `stock_actual` decimal(10,2) DEFAULT '0.00',
  `precio_unitario` decimal(10,2) DEFAULT '0.00',
  `observaciones` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `estado` enum('ACTIVO','INACTIVO') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'ACTIVO',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`),
  KEY `unidad_medida_id` (`unidad_medida_id`),
  KEY `idx_codigo` (`codigo`),
  KEY `idx_tipo` (`tipo_inventario_id`),
  KEY `idx_categoria` (`categoria_inventario_id`),
  KEY `idx_ubicacion` (`ubicacion_id`),
  KEY `idx_estado` (`estado`),
  CONSTRAINT `inventario_ibfk_1` FOREIGN KEY (`tipo_inventario_id`) REFERENCES `inventario_tipos` (`id`) ON DELETE SET NULL,
  CONSTRAINT `inventario_ibfk_2` FOREIGN KEY (`categoria_inventario_id`) REFERENCES `inventario_categorias` (`id`) ON DELETE SET NULL,
  CONSTRAINT `inventario_ibfk_3` FOREIGN KEY (`unidad_medida_id`) REFERENCES `inventario_unidades_medida` (`id`) ON DELETE SET NULL,
  CONSTRAINT `inventario_ibfk_4` FOREIGN KEY (`ubicacion_id`) REFERENCES `inventario_ubicaciones` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventario`
--

LOCK TABLES `inventario` WRITE;
/*!40000 ALTER TABLE `inventario` DISABLE KEYS */;
/*!40000 ALTER TABLE `inventario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventario_categorias`
--

DROP TABLE IF EXISTS `inventario_categorias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventario_categorias` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `codigo` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `tipo_inventario_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estado` enum('ACTIVO','INACTIVO') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'ACTIVO',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`),
  KEY `idx_codigo` (`codigo`),
  KEY `idx_tipo` (`tipo_inventario_id`),
  KEY `idx_estado` (`estado`),
  CONSTRAINT `inventario_categorias_ibfk_1` FOREIGN KEY (`tipo_inventario_id`) REFERENCES `inventario_tipos` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventario_categorias`
--

LOCK TABLES `inventario_categorias` WRITE;
/*!40000 ALTER TABLE `inventario_categorias` DISABLE KEYS */;
INSERT INTO `inventario_categorias` (`id`, `codigo`, `nombre`, `descripcion`, `tipo_inventario_id`, `estado`, `created_at`, `updated_at`) VALUES ('171c85e6-9c7c-11f0-ab8b-61762f892312','CAT001','Electrónica','Productos electrónicos de inventario','c6c5ea84-9c7a-11f0-ab8b-61762f892312','ACTIVO','2025-09-28 15:02:02','2025-09-28 15:02:02'),('171cf170-9c7c-11f0-ab8b-61762f892312','CAT002','Herramientas Manuales','Herramientas manuales de trabajo','c6c6b234-9c7a-11f0-ab8b-61762f892312','ACTIVO','2025-09-28 15:02:02','2025-09-28 15:02:02'),('44dbfcb4-9c90-11f0-ab8b-61762f892312','ELEC','Electrónicos','Productos electrónicos',NULL,'ACTIVO','2025-09-28 17:26:29','2025-09-28 17:26:29'),('44dd240e-9c90-11f0-ab8b-61762f892312','ROPA','Ropa','Prendas de vestir',NULL,'ACTIVO','2025-09-28 17:26:29','2025-09-28 17:26:29'),('44dd33a4-9c90-11f0-ab8b-61762f892312','OFIC','Oficina','Materiales de oficina','550e8400-e29b-41d4-a716-446655440002','ACTIVO','2025-09-28 17:26:29','2025-09-28 17:26:29'),('44dd35f2-9c90-11f0-ab8b-61762f892312','LIMP','Limpieza','Productos de limpieza','550e8400-e29b-41d4-a716-446655440002','ACTIVO','2025-09-28 17:26:29','2025-09-28 17:26:29'),('596d3a7a-9c7d-11f0-ab8b-61762f892312','CAT003','Insumos','Categoría para insumos médicos y materiales',NULL,'INACTIVO','2025-09-28 15:11:03','2025-09-28 15:11:03');
/*!40000 ALTER TABLE `inventario_categorias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventario_movimientos`
--

DROP TABLE IF EXISTS `inventario_movimientos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventario_movimientos` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `inventario_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_movimiento_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cantidad` decimal(10,2) NOT NULL,
  `precio_unitario` decimal(10,2) DEFAULT '0.00',
  `total` decimal(10,2) GENERATED ALWAYS AS ((`cantidad` * `precio_unitario`)) STORED,
  `stock_anterior` decimal(10,2) NOT NULL,
  `stock_nuevo` decimal(10,2) NOT NULL,
  `motivo` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `documento_referencia` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `usuario_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha_movimiento` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `estado` enum('pendiente','aprobado','rechazado','completado') COLLATE utf8mb4_unicode_ci DEFAULT 'completado',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `aprobado_por` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha_aprobacion` datetime DEFAULT NULL,
  `orden_compra` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Si está asociado a una orden',
  `egreso_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Si está asociado a un egreso',
  PRIMARY KEY (`id`),
  KEY `idx_inventario` (`inventario_id`),
  KEY `idx_tipo_movimiento` (`tipo_movimiento_id`),
  KEY `idx_fecha` (`fecha_movimiento`),
  KEY `idx_usuario` (`usuario_id`),
  KEY `idx_estado` (`estado`),
  KEY `idx_inventario_fecha` (`inventario_id`,`fecha_movimiento`),
  CONSTRAINT `fk_inventario_movimientos_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `inventario_movimientos_ibfk_1` FOREIGN KEY (`inventario_id`) REFERENCES `inventario` (`id`) ON DELETE CASCADE,
  CONSTRAINT `inventario_movimientos_ibfk_2` FOREIGN KEY (`tipo_movimiento_id`) REFERENCES `inventario_tipos_movimiento` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventario_movimientos`
--

LOCK TABLES `inventario_movimientos` WRITE;
/*!40000 ALTER TABLE `inventario_movimientos` DISABLE KEYS */;
/*!40000 ALTER TABLE `inventario_movimientos` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_actualizar_stock_inventario` AFTER INSERT ON `inventario_movimientos` FOR EACH ROW BEGIN
    UPDATE inventario
    SET stock_actual = NEW.stock_nuevo
    WHERE id = NEW.inventario_id;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `inventario_tipos`
--

DROP TABLE IF EXISTS `inventario_tipos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventario_tipos` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `codigo` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `estado` enum('ACTIVO','INACTIVO') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'ACTIVO',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`),
  KEY `idx_codigo` (`codigo`),
  KEY `idx_estado` (`estado`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventario_tipos`
--

LOCK TABLES `inventario_tipos` WRITE;
/*!40000 ALTER TABLE `inventario_tipos` DISABLE KEYS */;
INSERT INTO `inventario_tipos` (`id`, `codigo`, `nombre`, `descripcion`, `estado`, `created_at`, `updated_at`) VALUES ('07d92f68-ef12-4403-8fd5-8ff539043bd9','prod011','Producto 01','descripción del producto','ACTIVO','2025-09-28 14:22:01','2025-09-28 14:22:01'),('26d21be2-1197-45c1-85b8-0eabe66598c0','product001','Producto 01','Descripción del producto','ACTIVO','2025-09-28 14:20:58','2025-09-28 14:20:58'),('53e3830b-b2fa-4928-b657-44cfd2ca0d35','product003','producto 03','Descripción del producto 03 - editado','ACTIVO','2025-09-28 15:00:28','2025-09-28 15:00:47'),('550e8400-e29b-41d4-a716-446655440001','PROD','Productos','Productos para venta','ACTIVO','2025-09-28 14:59:32','2025-09-28 14:59:32'),('550e8400-e29b-41d4-a716-446655440002','MAT','Materiales','Materiales de oficina','ACTIVO','2025-09-28 14:59:32','2025-09-28 14:59:32'),('c6c5ea84-9c7a-11f0-ab8b-61762f892312','TIPO001','Producto','Productos generales de inventario','ACTIVO','2025-09-28 14:52:38','2025-09-28 14:52:38'),('c6c6b234-9c7a-11f0-ab8b-61762f892312','TIPO002','Herramienta','Herramientas y equipos de trabajo','ACTIVO','2025-09-28 14:52:38','2025-09-28 14:52:38'),('c6c6b6a8-9c7a-11f0-ab8b-61762f892312','TIPO003','Material','Materiales de oficina y otros','INACTIVO','2025-09-28 14:52:38','2025-09-28 14:52:38');
/*!40000 ALTER TABLE `inventario_tipos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventario_tipos_movimiento`
--

DROP TABLE IF EXISTS `inventario_tipos_movimiento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventario_tipos_movimiento` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `codigo` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `afecta_stock` enum('ENTRADA','SALIDA','NEUTRO') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'NEUTRO',
  `requiere_autorizacion` tinyint(1) DEFAULT '0',
  `estado` enum('ACTIVO','INACTIVO') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'ACTIVO',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`),
  KEY `idx_codigo` (`codigo`),
  KEY `idx_afecta_stock` (`afecta_stock`),
  KEY `idx_estado` (`estado`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventario_tipos_movimiento`
--

LOCK TABLES `inventario_tipos_movimiento` WRITE;
/*!40000 ALTER TABLE `inventario_tipos_movimiento` DISABLE KEYS */;
INSERT INTO `inventario_tipos_movimiento` (`id`, `codigo`, `nombre`, `descripcion`, `afecta_stock`, `requiere_autorizacion`, `estado`, `created_at`, `updated_at`) VALUES ('aae8a6dc-9c7d-11f0-ab8b-61762f892312','MOV001','Ingreso','Ingreso de productos al inventario','ENTRADA',0,'ACTIVO','2025-09-28 15:13:20','2025-09-28 15:13:20'),('aae9f078-9c7d-11f0-ab8b-61762f892312','MOV002','Salida','Salida de productos del inventario','SALIDA',1,'ACTIVO','2025-09-28 15:13:20','2025-09-28 15:13:20');
/*!40000 ALTER TABLE `inventario_tipos_movimiento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventario_ubicaciones`
--

DROP TABLE IF EXISTS `inventario_ubicaciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventario_ubicaciones` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `codigo` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `direccion` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `responsable` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estado` enum('ACTIVO','INACTIVO') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'ACTIVO',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`),
  KEY `idx_codigo` (`codigo`),
  KEY `idx_estado` (`estado`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventario_ubicaciones`
--

LOCK TABLES `inventario_ubicaciones` WRITE;
/*!40000 ALTER TABLE `inventario_ubicaciones` DISABLE KEYS */;
INSERT INTO `inventario_ubicaciones` (`id`, `codigo`, `nombre`, `descripcion`, `direccion`, `responsable`, `estado`, `created_at`, `updated_at`) VALUES ('04d80c69-bd13-4104-a214-7eac8855a4c4','BOD002','Bodega Sur','Bodega ubicada en el sector sur',NULL,NULL,'INACTIVO','2025-09-28 20:30:48','2025-09-28 20:30:48'),('44d35e77-2fd3-429e-8bd4-9649d13966df','DEP001','Depósito Central','Depósito central de materiales',NULL,NULL,'ACTIVO','2025-09-28 20:30:48','2025-09-28 20:30:48'),('53b51e74-4c57-4806-a007-814b358d3ceb','BOD001','Bodega Norte','Bodega ubicada en el sector norte',NULL,NULL,'ACTIVO','2025-09-28 20:30:48','2025-09-28 20:30:48'),('61152e91-9963-4dbb-b4cd-dd6542e62816','ALM002','Almacén Secundario','Almacén secundario para productos especiales',NULL,NULL,'ACTIVO','2025-09-28 20:30:48','2025-09-28 20:30:48'),('94dd4e69-71ff-48ff-a6ce-55db0d48fc73','ALM001','Almacén Principal','Almacén principal de la empresa',NULL,NULL,'ACTIVO','2025-09-28 20:30:48','2025-09-28 20:30:48');
/*!40000 ALTER TABLE `inventario_ubicaciones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventario_unidades_medida`
--

DROP TABLE IF EXISTS `inventario_unidades_medida`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventario_unidades_medida` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `codigo` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `abreviatura` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `estado` enum('ACTIVO','INACTIVO') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'ACTIVO',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`),
  KEY `idx_codigo` (`codigo`),
  KEY `idx_estado` (`estado`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventario_unidades_medida`
--

LOCK TABLES `inventario_unidades_medida` WRITE;
/*!40000 ALTER TABLE `inventario_unidades_medida` DISABLE KEYS */;
INSERT INTO `inventario_unidades_medida` (`id`, `codigo`, `nombre`, `abreviatura`, `descripcion`, `estado`, `created_at`, `updated_at`) VALUES ('834bb12a-9c80-11f0-ab8b-61762f892312','UM001','Kilogramo','kg','Unidad de medida para peso','ACTIVO','2025-09-28 15:33:42','2025-09-28 15:33:42'),('834c9c34-9c80-11f0-ab8b-61762f892312','UM002','Metro','m','Unidad de medida para longitud','INACTIVO','2025-09-28 15:33:42','2025-09-28 15:33:42');
/*!40000 ALTER TABLE `inventario_unidades_medida` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `metodo_pago`
--

DROP TABLE IF EXISTS `metodo_pago`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `metodo_pago` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `codigo` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `activo` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `metodo_pago`
--

LOCK TABLES `metodo_pago` WRITE;
/*!40000 ALTER TABLE `metodo_pago` DISABLE KEYS */;
INSERT INTO `metodo_pago` (`id`, `codigo`, `nombre`, `activo`) VALUES ('18def9bc-91e2-11f0-b02c-b54d640e1a59','1','Pago Efectivo',1),('18df1b04-91e2-11f0-b02c-b54d640e1a59','2','Dep. Caja Arequipa',1),('18df1c1c-91e2-11f0-b02c-b54d640e1a59','3','Trans. Caja Arequipa',1),('18df1c62-91e2-11f0-b02c-b54d640e1a59','4','Dep. BCP',1),('18df1c94-91e2-11f0-b02c-b54d640e1a59','5','Trans. BCP',1);
/*!40000 ALTER TABLE `metodo_pago` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notificaciones`
--

DROP TABLE IF EXISTS `notificaciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notificaciones` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `destinatario_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `destinatario_email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tipo` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'solicitud_egreso, evento_proximo, documento_pendiente, etc.',
  `titulo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mensaje` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `url_accion` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `leido` tinyint(1) DEFAULT '0',
  `fecha_leido` datetime DEFAULT NULL,
  `prioridad` enum('baja','normal','alta','urgente') COLLATE utf8mb4_unicode_ci DEFAULT 'normal',
  `metadata` json DEFAULT NULL COMMENT 'Datos adicionales específicos del tipo',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_destinatario` (`destinatario_id`),
  KEY `idx_leido` (`leido`),
  KEY `idx_tipo` (`tipo`),
  KEY `idx_prioridad` (`prioridad`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notificaciones`
--

LOCK TABLES `notificaciones` WRITE;
/*!40000 ALTER TABLE `notificaciones` DISABLE KEYS */;
/*!40000 ALTER TABLE `notificaciones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pago_egreso`
--

DROP TABLE IF EXISTS `pago_egreso`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pago_egreso` (
  `idpago` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `idegreso` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha` date NOT NULL,
  `monto` decimal(10,2) NOT NULL,
  `moneda` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `metodo_pago` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `comprobante_numero` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `comprobante_archivo` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `referencia_bancaria` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `observaciones` text COLLATE utf8mb4_unicode_ci,
  `registrado_por` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`idpago`),
  KEY `idegreso` (`idegreso`),
  CONSTRAINT `pago_egreso_ibfk_1` FOREIGN KEY (`idegreso`) REFERENCES `egreso` (`idegreso`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pago_egreso`
--

LOCK TABLES `pago_egreso` WRITE;
/*!40000 ALTER TABLE `pago_egreso` DISABLE KEYS */;
/*!40000 ALTER TABLE `pago_egreso` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_actualizar_saldo_egreso` AFTER INSERT ON `pago_egreso` FOR EACH ROW BEGIN
    UPDATE egreso 
    SET saldo = total - (
        SELECT COALESCE(SUM(monto), 0) 
        FROM pago_egreso 
        WHERE idegreso = NEW.idegreso
    )
    WHERE idegreso = NEW.idegreso;
    
    -- Si el saldo es 0, marcar como pagado
    UPDATE egreso 
    SET estado = 'pagado'
    WHERE idegreso = NEW.idegreso 
      AND saldo <= 0;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `proveedor`
--

DROP TABLE IF EXISTS `proveedor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `proveedor` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_documento` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero_documento` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `razon_social` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre_comercial` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `direccion` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telefono` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `correo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proveedor`
--

LOCK TABLES `proveedor` WRITE;
/*!40000 ALTER TABLE `proveedor` DISABLE KEYS */;
/*!40000 ALTER TABLE `proveedor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `requerimientos`
--

DROP TABLE IF EXISTS `requerimientos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `requerimientos` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `solicitante` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_codigo` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_nombre` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_solicitud` date NOT NULL,
  `estado` enum('Pendiente','En Proceso','Aprobado','Rechazado') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Pendiente',
  `observaciones` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `requerimientos`
--

LOCK TABLES `requerimientos` WRITE;
/*!40000 ALTER TABLE `requerimientos` DISABLE KEYS */;
/*!40000 ALTER TABLE `requerimientos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `requerimientos_tipos`
--

DROP TABLE IF EXISTS `requerimientos_tipos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `requerimientos_tipos` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `codigo` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado` enum('Activo','Inactivo') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Activo',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `requerimientos_tipos`
--

LOCK TABLES `requerimientos_tipos` WRITE;
/*!40000 ALTER TABLE `requerimientos_tipos` DISABLE KEYS */;
INSERT INTO `requerimientos_tipos` (`id`, `codigo`, `nombre`, `estado`, `created_at`, `updated_at`) VALUES ('f94d9b4e-9e1b-11f0-8b43-2f0fbe8a7bca','REQ-001','Solicitud de equipo de oficina','Activo','2025-09-30 16:39:03','2025-09-30 16:39:03'),('f94de41e-9e1b-11f0-8b43-2f0fbe8a7bca','REQ-002','Revisión de documentos archivados','Activo','2025-09-30 16:39:03','2025-09-30 16:39:03'),('f94de4aa-9e1b-11f0-8b43-2f0fbe8a7bca','REQ-003','Aprobación de proyectos internos','Activo','2025-09-30 16:39:03','2025-09-30 16:39:03'),('f94de4f0-9e1b-11f0-8b43-2f0fbe8a7bca','REQ-004','Solicitud de ampliación de plazo','Inactivo','2025-09-30 16:39:03','2025-09-30 16:39:03');
/*!40000 ALTER TABLE `requerimientos_tipos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `permissions` json NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `description` text COLLATE utf8mb4_unicode_ci,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` (`id`, `name`, `permissions`, `created_at`, `description`, `updated_at`) VALUES ('4616670e-af64-11f0-bc4c-ba6cee652db4','Superadministrador','[\"*\", \"gestionar_usuarios\", \"asignar_roles\", \"ver_dashboard\", \"ver_hermanos\", \"crear_hermanos\", \"editar_hermanos\", \"eliminar_hermanos\", \"ver_secretaria\", \"crear_secretaria\", \"editar_secretaria\", \"eliminar_secretaria\", \"ver_eventos\", \"crear_eventos\", \"editar_eventos\", \"eliminar_eventos\", \"ver_asistencias\", \"registrar_asistencias\", \"ver_certificados\", \"generar_certificados\", \"ver_egresos\", \"crear_egresos\", \"editar_egresos\", \"eliminar_egresos\", \"ver_ingresos\", \"crear_ingresos\", \"editar_ingresos\", \"eliminar_ingresos\", \"ver_inventario\", \"crear_inventario\", \"editar_inventario\", \"eliminar_inventario\", \"aprobar_movimientos\", \"ver_reportes\", \"generar_reportes\", \"configuracion\"]','2025-10-22 16:29:25','Acceso completo al sistema. Puede gestionar usuarios, asignar roles y acceder a todos los módulos.','2025-10-22 16:29:25'),('461749a8-af64-11f0-bc4c-ba6cee652db4','Mayordomo','[\"ver_dashboard\", \"ver_hermanos\", \"crear_hermanos\", \"editar_hermanos\", \"eliminar_hermanos\", \"ver_secretaria\", \"crear_secretaria\", \"editar_secretaria\", \"ver_eventos\", \"crear_eventos\", \"editar_eventos\", \"eliminar_eventos\", \"ver_asistencias\", \"registrar_asistencias\", \"ver_certificados\", \"generar_certificados\", \"ver_egresos\", \"crear_egresos\", \"editar_egresos\", \"ver_ingresos\", \"crear_ingresos\", \"editar_ingresos\", \"ver_inventario\", \"crear_inventario\", \"editar_inventario\", \"aprobar_movimientos\", \"ver_reportes\", \"generar_reportes\", \"configuracion\"]','2025-10-22 16:29:25','Acceso completo a todos los módulos excepto gestión de usuarios. Puede ver, crear, editar y eliminar en todos los módulos operativos.','2025-10-22 16:29:25'),('461770b8-af64-11f0-bc4c-ba6cee652db4','Secretaria','[\"ver_dashboard\", \"ver_hermanos\", \"crear_hermanos\", \"editar_hermanos\", \"ver_secretaria\", \"crear_secretaria\", \"editar_secretaria\", \"ver_eventos\", \"crear_eventos\", \"editar_eventos\", \"ver_asistencias\", \"registrar_asistencias\", \"ver_certificados\", \"generar_certificados\"]','2025-10-22 16:29:25','Acceso a módulos de hermanos, secretaría, eventos, asistencias y certificados. Puede registrar y gestionar información de hermanos y eventos.','2025-10-22 16:29:25'),('46177536-af64-11f0-bc4c-ba6cee652db4','Tesorero','[\"ver_dashboard\", \"ver_egresos\", \"crear_egresos\", \"editar_egresos\", \"eliminar_egresos\", \"ver_ingresos\", \"crear_ingresos\", \"editar_ingresos\", \"eliminar_ingresos\", \"ver_inventario\", \"crear_inventario\", \"editar_inventario\", \"aprobar_movimientos\", \"ver_reportes\", \"generar_reportes\"]','2025-10-22 16:29:25','Acceso exclusivo a módulos financieros: tesorería (egresos/ingresos) e inventario. Puede gestionar finanzas, aprobar movimientos y generar reportes financieros.','2025-10-22 16:29:25'),('550e8400-e29b-41d4-a716-446655440001','admin','{\"user\": true, \"admin\": true, \"moderator\": true}','2025-08-30 20:46:49',NULL,'2025-10-22 16:18:49'),('550e8400-e29b-41d4-a716-446655440002','moderator','{\"user\": true, \"moderator\": true}','2025-08-30 20:46:49',NULL,'2025-10-22 16:18:49'),('550e8400-e29b-41d4-a716-446655440003','user','{\"user\": true}','2025-08-30 20:46:49',NULL,'2025-10-22 16:18:49'),('550e8400-e50b-41d4-a716-446655440003','Solicitante','{\"user\": true}','2025-08-30 20:46:49',NULL,'2025-10-22 16:18:49'),('550e8400-e89b-41d4-a716-446655440003','Hermano','{\"user\": true}','2025-08-30 20:46:49',NULL,'2025-10-22 16:18:49'),('c9617e6c-c0af-11f0-ac12-4f6f3feeeedb','Fiscalizador','[\"ver_dashboard\", \"ver_hermanos\", \"crear_hermanos\", \"editar_hermanos\", \"ver_secretaria\", \"crear_secretaria\", \"editar_secretaria\", \"ver_eventos\", \"crear_eventos\", \"editar_eventos\", \"ver_asistencias\", \"registrar_asistencias\", \"ver_certificados\", \"generar_certificados\", \"ver_egresos\", \"crear_egresos\", \"editar_egresos\", \"ver_ingresos\", \"crear_ingresos\", \"editar_ingresos\", \"ver_inventario\", \"crear_inventario\", \"editar_inventario\", \"ver_reportes\", \"generar_reportes\", \"ver_fiscalizacion\", \"crear_fiscalizacion\", \"editar_fiscalizacion\", \"eliminar_fiscalizacion\", \"gestionar_casos\", \"ver_estadisticas_fiscalizacion\"]','2025-11-13 16:42:47','Acceso a módulos de secretaría, tesorería, fiscalización y hermandad. Puede gestionar casos de fiscalización, ver información financiera y administrar datos de hermanos.','2025-11-13 16:42:47');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `salones`
--

DROP TABLE IF EXISTS `salones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `salones` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `codigo` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` text COLLATE utf8mb4_unicode_ci,
  `capacidad` int NOT NULL DEFAULT '0',
  `ubicacion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `caracteristicas` json DEFAULT NULL COMMENT 'proyector, sonido, sillas, etc.',
  `costo_alquiler` decimal(10,2) DEFAULT '0.00',
  `disponible` tinyint(1) DEFAULT '1',
  `requiere_aprobacion` tinyint(1) DEFAULT '0',
  `imagen` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `estado` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT 'disponible',
  `equipamiento` json DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`),
  KEY `idx_disponible` (`disponible`),
  KEY `idx_codigo` (`codigo`),
  KEY `idx_salones_nombre` (`nombre`),
  KEY `idx_salones_estado` (`estado`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `salones`
--

LOCK TABLES `salones` WRITE;
/*!40000 ALTER TABLE `salones` DISABLE KEYS */;
INSERT INTO `salones` (`id`, `codigo`, `nombre`, `descripcion`, `capacidad`, `ubicacion`, `caracteristicas`, `costo_alquiler`, `disponible`, `requiere_aprobacion`, `imagen`, `created_at`, `updated_at`, `estado`, `equipamiento`) VALUES ('258dc58b-dc0e-4528-bfb4-54cb4df9fe59','SR-596','Salon Reuniones','Dscripcion',50,'Cerca Iglesia',NULL,0.00,1,0,NULL,'2025-11-19 00:17:56','2025-11-19 00:18:51','ocupado','[]'),('a523223a-af66-11f0-bc4c-ba6cee652db4','CAP-SM','Capilla del Señor de los Milagros','Capilla lateral para eventos íntimos',50,NULL,NULL,0.00,1,0,NULL,'2025-10-22 16:46:24','2025-11-11 14:24:10','ocupado','[\"sonido\"]');
/*!40000 ALTER TABLE `salones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `salones_reservas`
--

DROP TABLE IF EXISTS `salones_reservas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `salones_reservas` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `salon_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `evento_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `solicitante_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `solicitante_nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_inicio` datetime NOT NULL,
  `fecha_fin` datetime NOT NULL,
  `motivo` text COLLATE utf8mb4_unicode_ci,
  `estado` enum('pendiente','aprobada','rechazada','cancelada','completada') COLLATE utf8mb4_unicode_ci DEFAULT 'pendiente',
  `aprobado_por` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha_aprobacion` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_salon` (`salon_id`),
  KEY `idx_fecha_inicio` (`fecha_inicio`),
  KEY `idx_estado` (`estado`),
  CONSTRAINT `salones_reservas_ibfk_1` FOREIGN KEY (`salon_id`) REFERENCES `salones` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `salones_reservas`
--

LOCK TABLES `salones_reservas` WRITE;
/*!40000 ALTER TABLE `salones_reservas` DISABLE KEYS */;
/*!40000 ALTER TABLE `salones_reservas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `secretaria_campos_documentos`
--

DROP TABLE IF EXISTS `secretaria_campos_documentos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `secretaria_campos_documentos` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT (uuid()),
  `campo_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `documento_tipo_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `requerido_override` tinyint(1) DEFAULT NULL COMMENT 'Sobrescribe el requerido del campo base (NULL = usa el del campo)',
  `orden` int DEFAULT '0' COMMENT 'Orden de visualización en el documento',
  `seccion` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Agrupación visual: "Datos Personales", "Información Laboral", etc.',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_campo_documento` (`campo_id`,`documento_tipo_id`),
  KEY `idx_documento_tipo` (`documento_tipo_id`),
  KEY `idx_campo` (`campo_id`),
  KEY `idx_orden` (`orden`),
  CONSTRAINT `secretaria_campos_documentos_ibfk_1` FOREIGN KEY (`campo_id`) REFERENCES `secretaria_campos_personalizados` (`id`) ON DELETE CASCADE,
  CONSTRAINT `secretaria_campos_documentos_ibfk_2` FOREIGN KEY (`documento_tipo_id`) REFERENCES `secretaria_documentos_tipos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Asignación de campos personalizados a tipos de documento';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `secretaria_campos_documentos`
--

LOCK TABLES `secretaria_campos_documentos` WRITE;
/*!40000 ALTER TABLE `secretaria_campos_documentos` DISABLE KEYS */;
/*!40000 ALTER TABLE `secretaria_campos_documentos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `secretaria_campos_personalizados`
--

DROP TABLE IF EXISTS `secretaria_campos_personalizados`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `secretaria_campos_personalizados` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT (uuid()),
  `codigo` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Código único del campo (ej: nombre_completo)',
  `nombre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Nombre interno del campo',
  `label` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Etiqueta visible para el usuario',
  `tipo` enum('text','number','currency','date','datetime','select','textarea','email','phone','file') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'text',
  `requerido` tinyint(1) DEFAULT '0' COMMENT '1 = campo obligatorio',
  `opciones` json DEFAULT NULL COMMENT 'Array de opciones para campos tipo select: ["opcion1", "opcion2"]',
  `validacion` json DEFAULT NULL COMMENT 'Reglas de validación: {"minLength": 5, "maxLength": 100, "pattern": "regex"}',
  `valor_default` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Valor por defecto del campo',
  `placeholder` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Texto de ayuda en el input',
  `descripcion` text COLLATE utf8mb4_unicode_ci COMMENT 'Descripción del propósito del campo',
  `orden_display` int DEFAULT '0' COMMENT 'Orden de visualización',
  `activo` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`),
  KEY `idx_codigo` (`codigo`),
  KEY `idx_activo` (`activo`),
  KEY `idx_tipo` (`tipo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Definición de campos personalizados reutilizables';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `secretaria_campos_personalizados`
--

LOCK TABLES `secretaria_campos_personalizados` WRITE;
/*!40000 ALTER TABLE `secretaria_campos_personalizados` DISABLE KEYS */;
INSERT INTO `secretaria_campos_personalizados` (`id`, `codigo`, `nombre`, `label`, `tipo`, `requerido`, `opciones`, `validacion`, `valor_default`, `placeholder`, `descripcion`, `orden_display`, `activo`, `created_at`, `updated_at`) VALUES ('b8f9f5f8-b291-11f0-8a3f-de0a99e09859','nombre_completo','nombre_completo','Nombre Completo','text',1,NULL,NULL,NULL,NULL,'Nombre completo del solicitante',1,1,'2025-10-26 17:32:19','2025-10-26 17:32:19'),('b8f9fec2-b291-11f0-8a3f-de0a99e09859','dni','dni','DNI','number',1,NULL,NULL,NULL,NULL,'Documento Nacional de Identidad',2,1,'2025-10-26 17:32:19','2025-10-26 17:32:19'),('b8fa016a-b291-11f0-8a3f-de0a99e09859','fecha_nacimiento','fecha_nacimiento','Fecha de Nacimiento','date',1,NULL,NULL,NULL,NULL,'Fecha de nacimiento del solicitante',3,1,'2025-10-26 17:32:19','2025-10-26 17:32:19'),('b8fa035e-b291-11f0-8a3f-de0a99e09859','direccion','direccion','Dirección','textarea',0,NULL,NULL,NULL,NULL,'Dirección de residencia',4,1,'2025-10-26 17:32:19','2025-10-26 17:32:19'),('b8fa0520-b291-11f0-8a3f-de0a99e09859','telefono','telefono','Teléfono','phone',1,NULL,NULL,NULL,NULL,'Número de teléfono de contacto',5,1,'2025-10-26 17:32:19','2025-10-26 17:32:19'),('b8fa06d8-b291-11f0-8a3f-de0a99e09859','email','email','Email','email',1,NULL,NULL,NULL,NULL,'Correo electrónico',6,1,'2025-10-26 17:32:19','2025-10-26 17:32:19'),('b8fa0908-b291-11f0-8a3f-de0a99e09859','descripcion_producto','descripcion','Descripción','textarea',1,NULL,NULL,NULL,NULL,'Descripción del producto o servicio',10,1,'2025-10-26 17:32:19','2025-10-26 17:32:19'),('b8fa0ab6-b291-11f0-8a3f-de0a99e09859','justificacion','justificacion','Justificación','textarea',1,NULL,NULL,NULL,NULL,'Justificación de la compra',11,1,'2025-10-26 17:32:19','2025-10-26 17:32:19'),('b8fa0d40-b291-11f0-8a3f-de0a99e09859','presupuesto_estimado','presupuesto','Presupuesto Estimado','currency',1,NULL,NULL,NULL,NULL,'Monto estimado de la compra',12,1,'2025-10-26 17:32:19','2025-10-26 17:32:19'),('b8fa0f16-b291-11f0-8a3f-de0a99e09859','urgencia','urgencia','Nivel de Urgencia','select',1,'[\"Baja\", \"Media\", \"Alta\", \"Urgente\"]',NULL,NULL,NULL,'Nivel de prioridad de la compra',13,1,'2025-10-26 17:32:19','2025-10-26 17:32:19'),('b8fa10ce-b291-11f0-8a3f-de0a99e09859','nombre_evento','eventName','Nombre del Evento','text',1,NULL,NULL,NULL,NULL,'Nombre del evento o actividad',20,1,'2025-10-26 17:32:19','2025-10-26 17:32:19'),('b8fa1286-b291-11f0-8a3f-de0a99e09859','fecha_evento','eventDate','Fecha del Evento','date',1,NULL,NULL,NULL,NULL,'Fecha programada del evento',21,1,'2025-10-26 17:32:19','2025-10-26 17:32:19'),('b8fa1452-b291-11f0-8a3f-de0a99e09859','lugar_evento','lugar','Lugar','text',1,NULL,NULL,NULL,NULL,'Lugar donde se realizará el evento',22,1,'2025-10-26 17:32:19','2025-10-26 17:32:19'),('b8fa1614-b291-11f0-8a3f-de0a99e09859','numero_asistentes','asistentes','Número de Asistentes','number',0,NULL,NULL,NULL,NULL,'Cantidad estimada de asistentes',23,1,'2025-10-26 17:32:19','2025-10-26 17:32:19'),('b8fa1858-b291-11f0-8a3f-de0a99e09859','periodo','periodo','Período','text',1,NULL,NULL,NULL,NULL,'Período de la cuota',30,1,'2025-10-26 17:32:19','2025-10-26 17:32:19'),('b8fa1a2e-b291-11f0-8a3f-de0a99e09859','monto_cuota','monto','Monto','currency',1,NULL,NULL,NULL,NULL,'Monto de la cuota',31,1,'2025-10-26 17:32:19','2025-10-26 17:32:19');
/*!40000 ALTER TABLE `secretaria_campos_personalizados` ENABLE KEYS */;
UNLOCK TABLES;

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

--
-- Dumping data for table `secretaria_documentos`
--

LOCK TABLES `secretaria_documentos` WRITE;
/*!40000 ALTER TABLE `secretaria_documentos` DISABLE KEYS */;
/*!40000 ALTER TABLE `secretaria_documentos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `secretaria_documentos_adjuntos`
--

DROP TABLE IF EXISTS `secretaria_documentos_adjuntos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `secretaria_documentos_adjuntos` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `documento_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre_archivo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre_original` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ruta_archivo` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_mime` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tamano_bytes` bigint DEFAULT NULL,
  `es_requerido` tinyint(1) DEFAULT '0',
  `uploaded_by` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_documento` (`documento_id`),
  KEY `idx_documento_adjuntos` (`documento_id`),
  CONSTRAINT `secretaria_documentos_adjuntos_ibfk_1` FOREIGN KEY (`documento_id`) REFERENCES `secretaria_documentos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `secretaria_documentos_adjuntos`
--

LOCK TABLES `secretaria_documentos_adjuntos` WRITE;
/*!40000 ALTER TABLE `secretaria_documentos_adjuntos` DISABLE KEYS */;
/*!40000 ALTER TABLE `secretaria_documentos_adjuntos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `secretaria_documentos_anexos`
--

DROP TABLE IF EXISTS `secretaria_documentos_anexos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `secretaria_documentos_anexos` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT (uuid()),
  `documento_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `anexo_tipo_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `paso_orden` int NOT NULL,
  `nombre_archivo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre_original` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ruta_archivo` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_mime` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tamano_bytes` bigint DEFAULT NULL,
  `estado_actual` enum('pendiente','subido','revisado','observado','aprobado','rechazado','corregido') COLLATE utf8mb4_unicode_ci DEFAULT 'pendiente',
  `uploaded_by` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `observaciones` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_documento_id` (`documento_id`),
  KEY `idx_anexo_tipo_id` (`anexo_tipo_id`),
  KEY `idx_uploaded_by` (`uploaded_by`),
  KEY `idx_estado_actual` (`estado_actual`),
  CONSTRAINT `fk_anexos_documento` FOREIGN KEY (`documento_id`) REFERENCES `secretaria_documentos` (`id`),
  CONSTRAINT `fk_anexos_tipo` FOREIGN KEY (`anexo_tipo_id`) REFERENCES `secretaria_documentos_tipos_anexos` (`id`),
  CONSTRAINT `fk_anexos_uploaded_by` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `secretaria_documentos_anexos`
--

LOCK TABLES `secretaria_documentos_anexos` WRITE;
/*!40000 ALTER TABLE `secretaria_documentos_anexos` DISABLE KEYS */;
/*!40000 ALTER TABLE `secretaria_documentos_anexos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `secretaria_documentos_anexos_estados`
--

DROP TABLE IF EXISTS `secretaria_documentos_anexos_estados`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `secretaria_documentos_anexos_estados` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT (uuid()),
  `anexo_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado` enum('pendiente','subido','revisado','observado','aprobado','rechazado','corregido') COLLATE utf8mb4_unicode_ci DEFAULT 'pendiente',
  `observaciones` text COLLATE utf8mb4_unicode_ci,
  `usuario_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `usuario_nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_cambio` datetime DEFAULT CURRENT_TIMESTAMP,
  `metadata` json DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `anexo_id` (`anexo_id`),
  KEY `usuario_id` (`usuario_id`),
  CONSTRAINT `secretaria_documentos_anexos_estados_ibfk_1` FOREIGN KEY (`anexo_id`) REFERENCES `secretaria_documentos_anexos` (`id`),
  CONSTRAINT `secretaria_documentos_anexos_estados_ibfk_2` FOREIGN KEY (`usuario_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `secretaria_documentos_anexos_estados`
--

LOCK TABLES `secretaria_documentos_anexos_estados` WRITE;
/*!40000 ALTER TABLE `secretaria_documentos_anexos_estados` DISABLE KEYS */;
/*!40000 ALTER TABLE `secretaria_documentos_anexos_estados` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `secretaria_documentos_aprobaciones`
--

DROP TABLE IF EXISTS `secretaria_documentos_aprobaciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `secretaria_documentos_aprobaciones` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `documento_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `paso_numero` int NOT NULL,
  `aprobador_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `aprobador_nombre` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `aprobador_cargo` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `accion` enum('aprobar','rechazar','observar') COLLATE utf8mb4_unicode_ci NOT NULL,
  `motivo` text COLLATE utf8mb4_unicode_ci,
  `recomendaciones` text COLLATE utf8mb4_unicode_ci,
  `fecha_accion` datetime NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_documento` (`documento_id`),
  KEY `idx_aprobador` (`aprobador_id`),
  KEY `idx_accion` (`accion`),
  KEY `idx_fecha` (`fecha_accion`),
  CONSTRAINT `secretaria_documentos_aprobaciones_ibfk_1` FOREIGN KEY (`documento_id`) REFERENCES `secretaria_documentos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `secretaria_documentos_aprobaciones`
--

LOCK TABLES `secretaria_documentos_aprobaciones` WRITE;
/*!40000 ALTER TABLE `secretaria_documentos_aprobaciones` DISABLE KEYS */;
/*!40000 ALTER TABLE `secretaria_documentos_aprobaciones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `secretaria_documentos_campos`
--

DROP TABLE IF EXISTS `secretaria_documentos_campos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `secretaria_documentos_campos` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `documento_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `campo_nombre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `campo_label` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `campo_tipo` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'text, number, date, select, textarea, etc',
  `campo_valor` text COLLATE utf8mb4_unicode_ci,
  `campo_orden` int DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_documento` (`documento_id`),
  KEY `idx_campo_nombre` (`campo_nombre`),
  CONSTRAINT `secretaria_documentos_campos_ibfk_1` FOREIGN KEY (`documento_id`) REFERENCES `secretaria_documentos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `secretaria_documentos_campos`
--

LOCK TABLES `secretaria_documentos_campos` WRITE;
/*!40000 ALTER TABLE `secretaria_documentos_campos` DISABLE KEYS */;
/*!40000 ALTER TABLE `secretaria_documentos_campos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `secretaria_documentos_comentarios`
--

DROP TABLE IF EXISTS `secretaria_documentos_comentarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `secretaria_documentos_comentarios` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `documento_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `paso_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `usuario_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `usuario_nombre` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `texto` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'comentario',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_comentarios_documento` (`documento_id`),
  KEY `fk_comentarios_paso` (`paso_id`),
  CONSTRAINT `fk_comentarios_documento` FOREIGN KEY (`documento_id`) REFERENCES `secretaria_documentos` (`id`),
  CONSTRAINT `fk_comentarios_paso` FOREIGN KEY (`paso_id`) REFERENCES `secretaria_documentos_pasos` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `secretaria_documentos_comentarios`
--

LOCK TABLES `secretaria_documentos_comentarios` WRITE;
/*!40000 ALTER TABLE `secretaria_documentos_comentarios` DISABLE KEYS */;
/*!40000 ALTER TABLE `secretaria_documentos_comentarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `secretaria_documentos_firmas`
--

DROP TABLE IF EXISTS `secretaria_documentos_firmas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `secretaria_documentos_firmas` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `documento_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `paso_numero` int NOT NULL,
  `firmante_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `firmante_nombre` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `firmante_cargo` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `firma_imagen` text COLLATE utf8mb4_unicode_ci COMMENT 'Base64 o ruta de imagen de firma',
  `firma_hash` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `certificado_valido` tinyint(1) DEFAULT '1',
  `ip_address` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `comentarios` text COLLATE utf8mb4_unicode_ci,
  `fecha_firma` datetime NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_documento` (`documento_id`),
  KEY `idx_firmante` (`firmante_id`),
  KEY `idx_fecha` (`fecha_firma`),
  CONSTRAINT `secretaria_documentos_firmas_ibfk_1` FOREIGN KEY (`documento_id`) REFERENCES `secretaria_documentos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `secretaria_documentos_firmas`
--

LOCK TABLES `secretaria_documentos_firmas` WRITE;
/*!40000 ALTER TABLE `secretaria_documentos_firmas` DISABLE KEYS */;
/*!40000 ALTER TABLE `secretaria_documentos_firmas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `secretaria_documentos_historial`
--

DROP TABLE IF EXISTS `secretaria_documentos_historial`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `secretaria_documentos_historial` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `documento_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `accion` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'creado, aprobado, rechazado, firmado, observado, etc',
  `accion_tipo` enum('documento','paso','anexo','comentario') COLLATE utf8mb4_unicode_ci DEFAULT 'documento',
  `paso_numero` int DEFAULT NULL,
  `paso_nombre` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `anexo_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estado_anterior` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estado_nuevo` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `usuario_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `usuario_nombre` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `comentarios` text COLLATE utf8mb4_unicode_ci,
  `ip_address` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_documento` (`documento_id`),
  KEY `idx_accion` (`accion`),
  KEY `idx_usuario` (`usuario_id`),
  KEY `idx_fecha` (`created_at`),
  KEY `idx_documento_fecha` (`documento_id`,`created_at` DESC),
  CONSTRAINT `secretaria_documentos_historial_ibfk_1` FOREIGN KEY (`documento_id`) REFERENCES `secretaria_documentos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `secretaria_documentos_historial`
--

LOCK TABLES `secretaria_documentos_historial` WRITE;
/*!40000 ALTER TABLE `secretaria_documentos_historial` DISABLE KEYS */;
/*!40000 ALTER TABLE `secretaria_documentos_historial` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `secretaria_documentos_notificaciones`
--

DROP TABLE IF EXISTS `secretaria_documentos_notificaciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `secretaria_documentos_notificaciones` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `documento_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `destinatario_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `destinatario_email` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tipo` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'asignacion, aprobacion, rechazo, vencimiento, etc',
  `asunto` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mensaje` text COLLATE utf8mb4_unicode_ci,
  `leido` tinyint(1) DEFAULT '0',
  `enviado` tinyint(1) DEFAULT '0',
  `fecha_leido` datetime DEFAULT NULL,
  `fecha_envio` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_documento` (`documento_id`),
  KEY `idx_destinatario` (`destinatario_id`),
  KEY `idx_leido` (`leido`),
  KEY `idx_tipo` (`tipo`),
  CONSTRAINT `fk_destinatario_user` FOREIGN KEY (`destinatario_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `secretaria_documentos_notificaciones_ibfk_1` FOREIGN KEY (`documento_id`) REFERENCES `secretaria_documentos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `secretaria_documentos_notificaciones`
--

LOCK TABLES `secretaria_documentos_notificaciones` WRITE;
/*!40000 ALTER TABLE `secretaria_documentos_notificaciones` DISABLE KEYS */;
/*!40000 ALTER TABLE `secretaria_documentos_notificaciones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `secretaria_documentos_pasos`
--

DROP TABLE IF EXISTS `secretaria_documentos_pasos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `secretaria_documentos_pasos` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `documento_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `codigo` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `orden` int NOT NULL,
  `nombre` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `rol_responsable` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `dias_estimados` int DEFAULT '1',
  `requiere_firma` tinyint DEFAULT '0',
  `permite_delegacion` tinyint DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `estado` enum('borrador','en_revision','aprobado','denegado','completado','cancelado','observado','corregido') COLLATE utf8mb4_unicode_ci DEFAULT 'borrador',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_documento_orden` (`documento_id`,`orden`),
  UNIQUE KEY `uk_documento_codigo` (`documento_id`,`codigo`),
  KEY `idx_documento_id` (`documento_id`),
  KEY `idx_rol_responsable` (`rol_responsable`),
  KEY `idx_orden` (`orden`),
  KEY `idx_codigo` (`codigo`),
  CONSTRAINT `secretaria_documentos_pasos_ibfk_1` FOREIGN KEY (`documento_id`) REFERENCES `secretaria_documentos` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `secretaria_documentos_pasos`
--

LOCK TABLES `secretaria_documentos_pasos` WRITE;
/*!40000 ALTER TABLE `secretaria_documentos_pasos` DISABLE KEYS */;
/*!40000 ALTER TABLE `secretaria_documentos_pasos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `secretaria_documentos_tipos`
--

DROP TABLE IF EXISTS `secretaria_documentos_tipos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `secretaria_documentos_tipos` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `codigo` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `flujo_tipo_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Tipo de flujo asociado a este documento',
  `nombre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `icono` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Emoji o clase de icono',
  `descripcion` text COLLATE utf8mb4_unicode_ci,
  `color` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT 'blue',
  `requiere_firma` tinyint(1) DEFAULT '0',
  `requiere_aprobacion` tinyint(1) DEFAULT '0',
  `dias_vigencia` int DEFAULT NULL COMMENT 'NULL = sin vencimiento',
  `activo` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`),
  KEY `idx_codigo` (`codigo`),
  KEY `idx_activo` (`activo`),
  KEY `idx_flujo_tipo` (`flujo_tipo_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `secretaria_documentos_tipos`
--

LOCK TABLES `secretaria_documentos_tipos` WRITE;
/*!40000 ALTER TABLE `secretaria_documentos_tipos` DISABLE KEYS */;
INSERT INTO `secretaria_documentos_tipos` (`id`, `codigo`, `flujo_tipo_id`, `nombre`, `icono`, `descripcion`, `color`, `requiere_firma`, `requiere_aprobacion`, `dias_vigencia`, `activo`, `created_at`, `updated_at`) VALUES ('e4549b82-ade0-11f0-96c0-11e135665fa9','SOL-COMP',NULL,'Solicitud de Compra',NULL,'Documento para solicitar la adquisición de bienes o servicios','green',1,1,30,1,'2025-10-20 18:16:26','2025-10-20 18:16:26'),('e4549f7e-ade0-11f0-96c0-11e135665fa9','ORD-SERV',NULL,'Orden de Servicio',NULL,'Autorización para la prestación de un servicio','blue',1,1,15,1,'2025-10-20 18:16:26','2025-10-20 18:16:26'),('e454a0dc-ade0-11f0-96c0-11e135665fa9','acta_de_reunión','e4532e64-ade0-11f0-96c0-11e135665fa9','Acta de Reunión','📄','Registro de acuerdos y decisiones de reuniones','purple',0,1,NULL,1,'2025-10-20 18:16:26','2025-10-29 06:56:26'),('e454a21c-ade0-11f0-96c0-11e135665fa9','SOL-PERM',NULL,'Solicitud de Permiso',NULL,'Solicitud de autorización para eventos o actividades','orange',1,1,7,1,'2025-10-20 18:16:26','2025-10-20 18:16:26'),('e454a30c-ade0-11f0-96c0-11e135665fa9','INF-GAST',NULL,'Informe de Gastos',NULL,'Reporte detallado de gastos realizados','red',1,1,60,1,'2025-10-20 18:16:26','2025-10-29 08:43:35'),('e454a3e8-ade0-11f0-96c0-11e135665fa9','MEM',NULL,'Memorándum',NULL,'Comunicación interna oficial','gray',0,0,NULL,1,'2025-10-20 18:16:26','2025-10-20 18:16:26');
/*!40000 ALTER TABLE `secretaria_documentos_tipos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `secretaria_documentos_tipos_anexos`
--

DROP TABLE IF EXISTS `secretaria_documentos_tipos_anexos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `secretaria_documentos_tipos_anexos` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT (uuid()),
  `documento_tipo_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `paso_orden` int DEFAULT NULL,
  `codigo` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Código único del anexo (ej: dni_frontal)',
  `nombre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Nombre del anexo',
  `descripcion` text COLLATE utf8mb4_unicode_ci COMMENT 'Descripción del anexo requerido',
  `obligatorio` tinyint(1) DEFAULT '1' COMMENT '1 = anexo obligatorio',
  `paso_obligatorio` tinyint DEFAULT '1',
  `rol_responsable_upload` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rol_responsable_revision` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estado_default` enum('pendiente','subido','revisado','aprobado','rechazado') COLLATE utf8mb4_unicode_ci DEFAULT 'pendiente',
  `tipo_archivo` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Extensiones permitidas separadas por coma: pdf,jpg,png,docx',
  `tamano_maximo` int DEFAULT NULL COMMENT 'Tamaño máximo en KB',
  `orden` int DEFAULT '0' COMMENT 'Orden de visualización',
  `validar_contenido` tinyint(1) DEFAULT '0' COMMENT '1 = aplicar validación de contenido (OCR, etc)',
  `activo` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_documento_codigo` (`documento_tipo_id`,`codigo`),
  KEY `idx_documento_tipo` (`documento_tipo_id`),
  KEY `idx_obligatorio` (`obligatorio`),
  KEY `idx_activo` (`activo`),
  KEY `idx_anexos_paso_orden` (`documento_tipo_id`,`paso_orden`),
  CONSTRAINT `secretaria_documentos_tipos_anexos_ibfk_1` FOREIGN KEY (`documento_tipo_id`) REFERENCES `secretaria_documentos_tipos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Anexos requeridos por tipo de documento';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `secretaria_documentos_tipos_anexos`
--

LOCK TABLES `secretaria_documentos_tipos_anexos` WRITE;
/*!40000 ALTER TABLE `secretaria_documentos_tipos_anexos` DISABLE KEYS */;
INSERT INTO `secretaria_documentos_tipos_anexos` (`id`, `documento_tipo_id`, `paso_orden`, `codigo`, `nombre`, `descripcion`, `obligatorio`, `paso_obligatorio`, `rol_responsable_upload`, `rol_responsable_revision`, `estado_default`, `tipo_archivo`, `tamano_maximo`, `orden`, `validar_contenido`, `activo`, `created_at`, `updated_at`) VALUES ('221cf6fc-62b4-4ff6-8ab3-0667feaa423b','e454a0dc-ade0-11f0-96c0-11e135665fa9',1,'bj','bj','bjk',0,1,NULL,NULL,'pendiente',NULL,NULL,999,0,1,'2025-11-04 21:50:14','2025-11-04 21:50:14'),('7ef18228-068d-4f39-8615-cc149400cf09','e454a0dc-ade0-11f0-96c0-11e135665fa9',2,'qwe','qwe','vdsvs',0,1,NULL,NULL,'pendiente',NULL,NULL,999,0,1,'2025-11-05 02:07:13','2025-11-05 02:07:13'),('f5d37cea-8553-476b-9350-54995f561b57','e454a0dc-ade0-11f0-96c0-11e135665fa9',2,'dsadsa','dsadsa','asdsa',0,1,NULL,NULL,'pendiente',NULL,NULL,999,0,1,'2025-11-21 15:33:54','2025-11-21 15:33:54');
/*!40000 ALTER TABLE `secretaria_documentos_tipos_anexos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `secretaria_estadisticas`
--

DROP TABLE IF EXISTS `secretaria_estadisticas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `secretaria_estadisticas` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha` date NOT NULL,
  `total_documentos` int DEFAULT '0',
  `documentos_borrador` int DEFAULT '0',
  `documentos_proceso` int DEFAULT '0',
  `documentos_pendientes` int DEFAULT '0',
  `documentos_completados` int DEFAULT '0',
  `documentos_rechazados` int DEFAULT '0',
  `tiempo_promedio_dias` decimal(5,2) DEFAULT '0.00',
  `documentos_urgentes` int DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_fecha` (`fecha`),
  KEY `idx_fecha_desc` (`fecha` DESC)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `secretaria_estadisticas`
--

LOCK TABLES `secretaria_estadisticas` WRITE;
/*!40000 ALTER TABLE `secretaria_estadisticas` DISABLE KEYS */;
/*!40000 ALTER TABLE `secretaria_estadisticas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `secretaria_eventos`
--

DROP TABLE IF EXISTS `secretaria_eventos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `secretaria_eventos` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `documento_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre_evento` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_evento` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha_evento` date NOT NULL,
  `hora_inicio` time DEFAULT NULL,
  `hora_fin` time DEFAULT NULL,
  `lugar_sede` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `asistentes_esperados` int DEFAULT '0',
  `presupuesto` decimal(12,2) DEFAULT '0.00',
  `coordinador` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `requerimientos_especiales` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `documento_id` (`documento_id`),
  KEY `idx_fecha_evento` (`fecha_evento`),
  CONSTRAINT `secretaria_eventos_ibfk_1` FOREIGN KEY (`documento_id`) REFERENCES `secretaria_documentos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `secretaria_eventos`
--

LOCK TABLES `secretaria_eventos` WRITE;
/*!40000 ALTER TABLE `secretaria_eventos` DISABLE KEYS */;
/*!40000 ALTER TABLE `secretaria_eventos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `secretaria_flujos_aprobadores`
--

DROP TABLE IF EXISTS `secretaria_flujos_aprobadores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `secretaria_flujos_aprobadores` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT (uuid()),
  `flujo_tipo_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rol_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rol_nombre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Nombre del rol para denormalización',
  `orden` int NOT NULL COMMENT 'Orden de aprobación (1, 2, 3...)',
  `requerido` tinyint(1) DEFAULT '1' COMMENT '1 = aprobación obligatoria',
  `puede_delegar` tinyint(1) DEFAULT '0' COMMENT '1 = puede delegar a otro usuario con el mismo rol',
  `dias_maximo` int DEFAULT NULL COMMENT 'Días máximos para aprobar',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `paso_orden` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_flujo_rol_orden` (`flujo_tipo_id`,`rol_id`,`orden`),
  KEY `idx_flujo_tipo` (`flujo_tipo_id`),
  KEY `idx_rol` (`rol_id`),
  CONSTRAINT `secretaria_flujos_aprobadores_ibfk_1` FOREIGN KEY (`flujo_tipo_id`) REFERENCES `secretaria_flujos_tipos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `secretaria_flujos_aprobadores_ibfk_2` FOREIGN KEY (`rol_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Roles aprobadores por tipo de flujo';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `secretaria_flujos_aprobadores`
--

LOCK TABLES `secretaria_flujos_aprobadores` WRITE;
/*!40000 ALTER TABLE `secretaria_flujos_aprobadores` DISABLE KEYS */;
/*!40000 ALTER TABLE `secretaria_flujos_aprobadores` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `secretaria_flujos_pasos`
--

DROP TABLE IF EXISTS `secretaria_flujos_pasos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `secretaria_flujos_pasos` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `flujo_tipo_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `orden` int NOT NULL,
  `nombre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` text COLLATE utf8mb4_unicode_ci,
  `rol_responsable` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `accion_requerida` text COLLATE utf8mb4_unicode_ci,
  `dias_estimados` int DEFAULT '1',
  `permite_delegacion` tinyint(1) DEFAULT '0',
  `requiere_firma` tinyint(1) DEFAULT '0',
  `activo` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_flujo_orden` (`flujo_tipo_id`,`orden`),
  KEY `idx_rol` (`rol_responsable`),
  CONSTRAINT `secretaria_flujos_pasos_ibfk_1` FOREIGN KEY (`flujo_tipo_id`) REFERENCES `secretaria_flujos_tipos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `secretaria_flujos_pasos`
--

LOCK TABLES `secretaria_flujos_pasos` WRITE;
/*!40000 ALTER TABLE `secretaria_flujos_pasos` DISABLE KEYS */;
/*!40000 ALTER TABLE `secretaria_flujos_pasos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `secretaria_flujos_tipos`
--

DROP TABLE IF EXISTS `secretaria_flujos_tipos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `secretaria_flujos_tipos` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `codigo` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` text COLLATE utf8mb4_unicode_ci,
  `icono` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT 'pi pi-file',
  `color` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT 'blue',
  `orden_display` int DEFAULT '0',
  `activo` tinyint(1) DEFAULT '1',
  `pasos_cantidad` int DEFAULT '3',
  `requiere_aprobacion` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`),
  KEY `idx_codigo` (`codigo`),
  KEY `idx_activo` (`activo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `secretaria_flujos_tipos`
--

LOCK TABLES `secretaria_flujos_tipos` WRITE;
/*!40000 ALTER TABLE `secretaria_flujos_tipos` DISABLE KEYS */;
INSERT INTO `secretaria_flujos_tipos` (`id`, `codigo`, `nombre`, `descripcion`, `icono`, `color`, `orden_display`, `activo`, `pasos_cantidad`, `requiere_aprobacion`, `created_at`, `updated_at`) VALUES ('e4532e64-ade0-11f0-96c0-11e135665fa9','EVT','Eventos y Festividades','Planificación y organización de eventos institucionales','📄','purple',2,1,6,1,'2025-10-20 18:16:26','2025-12-03 13:54:21'),('e45348b8-ade0-11f0-96c0-11e135665fa9','ING-HERM','Ingreso de Hermanos','Proceso de registro e ingreso de nuevos hermanos','📄','blue',3,1,4,1,'2025-10-20 18:16:26','2025-12-03 13:54:21'),('e4534c14-ade0-11f0-96c0-11e135665fa9','CTRL-CUOTA','Control de Cuotas','Gestión de cuotas y pagos','📄','orange',4,1,3,1,'2025-10-20 18:16:26','2025-12-03 13:54:21'),('e4535826-ade0-11f0-96c0-11e135665fa9','SOL-INT','Solicitudes Internas','Solicitudes administrativas diversas','📄','indigo',5,1,3,1,'2025-10-20 18:16:26','2025-12-03 14:25:25');
/*!40000 ALTER TABLE `secretaria_flujos_tipos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `secretaria_ingresos_hermanos`
--

DROP TABLE IF EXISTS `secretaria_ingresos_hermanos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `secretaria_ingresos_hermanos` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `documento_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `colegiado_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nombre_completo` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `dni` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  `email` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telefono` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `direccion` text COLLATE utf8mb4_unicode_ci,
  `profesion` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hermano_patrocinador` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `motivaciones` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `documento_id` (`documento_id`),
  KEY `idx_dni` (`dni`),
  KEY `idx_colegiado` (`colegiado_id`),
  CONSTRAINT `secretaria_ingresos_hermanos_ibfk_1` FOREIGN KEY (`documento_id`) REFERENCES `secretaria_documentos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `secretaria_ingresos_hermanos`
--

LOCK TABLES `secretaria_ingresos_hermanos` WRITE;
/*!40000 ALTER TABLE `secretaria_ingresos_hermanos` DISABLE KEYS */;
/*!40000 ALTER TABLE `secretaria_ingresos_hermanos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `secretaria_requerimientos_compra`
--

DROP TABLE IF EXISTS `secretaria_requerimientos_compra`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `secretaria_requerimientos_compra` (
  `id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `documento_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `departamento` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cantidad` int DEFAULT '1',
  `presupuesto_estimado` decimal(12,2) DEFAULT '0.00',
  `justificacion` text COLLATE utf8mb4_unicode_ci,
  `lugar_entrega` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `documento_id` (`documento_id`),
  CONSTRAINT `secretaria_requerimientos_compra_ibfk_1` FOREIGN KEY (`documento_id`) REFERENCES `secretaria_documentos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `secretaria_requerimientos_compra`
--

LOCK TABLES `secretaria_requerimientos_compra` WRITE;
/*!40000 ALTER TABLE `secretaria_requerimientos_compra` DISABLE KEYS */;
/*!40000 ALTER TABLE `secretaria_requerimientos_compra` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sucursal`
--

DROP TABLE IF EXISTS `sucursal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sucursal` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `idsunat` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `idlocal` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sucursal`
--

LOCK TABLES `sucursal` WRITE;
/*!40000 ALTER TABLE `sucursal` DISABLE KEYS */;
/*!40000 ALTER TABLE `sucursal` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tipo_documento_egreso`
--

DROP TABLE IF EXISTS `tipo_documento_egreso`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tipo_documento_egreso` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `codigo_egreso` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre_tipo` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tipo_documento_egreso`
--

LOCK TABLES `tipo_documento_egreso` WRITE;
/*!40000 ALTER TABLE `tipo_documento_egreso` DISABLE KEYS */;
INSERT INTO `tipo_documento_egreso` (`id`, `codigo_egreso`, `nombre_tipo`, `estado`, `created_at`, `updated_at`) VALUES ('24714d0b-8c85-4492-a2a9-6c6e5f8b312e','00','Planilla de movilidad',1,'2025-10-10 20:33:38','2025-10-10 20:33:38'),('25714d0b-8c75-4493-a2a9-6c6e5f8b312a','FAC','Factura',1,'2025-10-10 20:33:38','2025-10-10 20:33:38'),('26714d0b-8c65-4494-a2a9-6c6e5f8b312b','RH','Recibo por Honorarios',1,'2025-10-10 20:33:38','2025-10-10 20:33:38'),('27714d0b-8c55-4495-a2a9-6c6e5f8b312d','BV','Boleta de venta',1,'2025-10-10 20:33:38','2025-10-10 22:06:30'),('28714d0b-8c45-4495-a2a9-6c6e5f8b312a','TICKET','Ticket de máquina',1,'2025-10-10 20:33:38','2025-10-10 20:33:38'),('29714d0b-8c25-4497-a2a9-6c6e5f8b312a','14','Recibos de servicios públicos',1,'2025-10-10 20:33:38','2025-10-10 20:33:38'),('30714d0b-8c15-4498-a2a9-6c6e5f8b312e','16','Boletos de viaje',1,'2025-10-10 20:33:38','2025-10-10 20:33:38'),('b93fb871-ffcc-45a6-8ede-7ad8bde0b852','99','Recibo de egresos',1,'2025-10-10 22:08:41','2025-10-10 22:08:41');
/*!40000 ALTER TABLE `tipo_documento_egreso` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tipo_documento_ingreso`
--

DROP TABLE IF EXISTS `tipo_documento_ingreso`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tipo_documento_ingreso` (
  `id` varchar(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `codigo` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` text COLLATE utf8mb4_unicode_ci,
  `activo` tinyint(1) DEFAULT '1',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`),
  KEY `idx_codigo` (`codigo`),
  KEY `idx_activo` (`activo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tipo_documento_ingreso`
--

LOCK TABLES `tipo_documento_ingreso` WRITE;
/*!40000 ALTER TABLE `tipo_documento_ingreso` DISABLE KEYS */;
INSERT INTO `tipo_documento_ingreso` (`id`, `codigo`, `nombre`, `descripcion`, `activo`, `created_at`, `updated_at`) VALUES ('29d2043b-9e9c-41c2-9104-7f5f10ec4cdf','BV','Boleta','Boleta de Venta',1,'2025-10-16 10:25:22','2025-10-21 21:05:44'),('7d18fcce-aaa2-11f0-9162-2e52115ea318','FACT','Factura','Factura electrónica',1,'2025-10-16 10:12:10','2025-12-03 05:46:29'),('7d18fea4-aaa2-11f0-9162-2e52115ea318','TICKET','Ticket','Ticket de caja',1,'2025-10-16 10:12:10','2025-10-21 21:17:24'),('7d190034-aaa2-11f0-9162-2e52115ea318','DON','Donación','Comprobante de donación',1,'2025-10-16 10:12:10','2025-10-16 10:12:10');
/*!40000 ALTER TABLE `tipo_documento_ingreso` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_sessions`
--

DROP TABLE IF EXISTS `user_sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_sessions` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token_hash` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expires_at` timestamp NOT NULL,
  `remember_me` tinyint DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_token_hash` (`token_hash`),
  KEY `idx_expires_at` (`expires_at`),
  KEY `idx_remember_me` (`remember_me`),
  CONSTRAINT `user_sessions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_sessions`
--

LOCK TABLES `user_sessions` WRITE;
/*!40000 ALTER TABLE `user_sessions` DISABLE KEYS */;
INSERT INTO `user_sessions` (`id`, `user_id`, `token_hash`, `expires_at`, `remember_me`, `created_at`, `ip_address`, `user_agent`) VALUES ('00f88f34-7e4f-40b8-9bbb-d15558918ad3','1295a33f-1b98-4990-be28-59898ce3c7d6','$2a$10$UJIWOLaOyDiQj6f68xvYL.5sAQxwk0gnJTM8dXszOy82oTGbHWdDW','2025-12-04 17:16:52',0,'2025-12-03 17:16:52','127.0.0.1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36'),('aabe231b-8ffc-4b1b-af68-a11499526a47','db953881-3c86-4328-9829-3ac6bdbfbfa8','$2a$10$b4FWoS8PIb8ld8T4SWZr0ebAlQlgDpmK1u5uBlvFXE48Rn3wEfxY.','2025-12-04 11:21:14',0,'2025-12-03 11:21:14','127.0.0.1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15');
/*!40000 ALTER TABLE `user_sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `pic_user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `active` tinyint DEFAULT '1',
  `email_verified` tinyint DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `role_id` varchar(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`),
  KEY `idx_username` (`username`),
  KEY `idx_email` (`email`),
  KEY `role_id` (`role_id`),
  CONSTRAINT `users_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` (`id`, `username`, `email`, `password`, `name`, `pic_user`, `active`, `email_verified`, `created_at`, `updated_at`, `role_id`) VALUES ('00000000-0000-0000-0000-000000000001','admin','admin@hsmaqp.pe','$2b$10$DefaultPasswordHashHere','Administrador',NULL,1,1,'2025-12-03 18:06:43','2025-12-03 18:06:43','4616670e-af64-11f0-bc4c-ba6cee652db4'),('1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','aticona@roomstudio.pe','$2b$12$fUt6azQchgDN6DwPyLU0aOBv7omZcBJCCH78wXZeyDhkB4V4YSCZW','Arturo Ticona Apaco','/uploads/avatars/avatar_1295a33f-1b98-4990-be28-59898ce3c7d6_7ba63f78-8c26-4d9e-9dce-cd4f2f500235.webp',1,1,'2025-08-30 21:17:06','2025-10-22 19:08:50','4616670e-af64-11f0-bc4c-ba6cee652db4'),('db953881-3c86-4328-9829-3ac6bdbfbfa8','diego','diego@gmail.com','$2b$10$fEAfvFpJINknu.kVcQQZaeqXdqLQIJcqSp69nMhhCrYbjWKqnPDla','Diego',NULL,1,0,'2025-12-03 11:16:04','2025-12-03 11:16:04','46177536-af64-11f0-bc4c-ba6cee652db4');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users_roles`
--

DROP TABLE IF EXISTS `users_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users_roles` (
  `usuario_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rol_id` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`usuario_id`,`rol_id`),
  KEY `rol_id` (`rol_id`),
  CONSTRAINT `users_roles_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `users_roles_ibfk_2` FOREIGN KEY (`rol_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users_roles`
--

LOCK TABLES `users_roles` WRITE;
/*!40000 ALTER TABLE `users_roles` DISABLE KEYS */;
/*!40000 ALTER TABLE `users_roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `venta`
--

DROP TABLE IF EXISTS `venta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `venta` (
  `idventa` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `idcliente` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `idlocal` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estadopago` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `exportacion` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `txtSERIE` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `txtNUMERO` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `txtID_TIPO_DOCUMENTO` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `txtID_MONEDA` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `referencia` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `txtSUB_TOTAL` decimal(10,2) NOT NULL,
  `exonerado` decimal(10,2) NOT NULL,
  `txtIGV` decimal(10,2) NOT NULL,
  `txtFECHA_DOCUMENTO` date NOT NULL,
  `tipo_pago` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `txtTOTAL` decimal(10,2) NOT NULL,
  `inafecta` decimal(10,2) NOT NULL,
  `guia` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tipoguia` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `iddetraccion` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `detraccion` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tipocambio` decimal(10,2) DEFAULT NULL,
  `retencion` decimal(10,2) DEFAULT NULL,
  `percepcion` decimal(10,2) DEFAULT NULL,
  `gratuita` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `descuento` decimal(10,2) DEFAULT NULL,
  `presupuesto` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `docmodifica_tipo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `docmodifica` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modifica_motivo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modifica_motivod` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estado` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `hash_cpe` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hash_cdr` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mensaje` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `id_beneficiado` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `metodo_pago` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `codigo_metodo_pago` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`idventa`),
  KEY `idcliente` (`idcliente`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `venta`
--

LOCK TABLES `venta` WRITE;
/*!40000 ALTER TABLE `venta` DISABLE KEYS */;
/*!40000 ALTER TABLE `venta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `venta_detalle`
--

DROP TABLE IF EXISTS `venta_detalle`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `venta_detalle` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `idventa` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `unidadmedida` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `txtCANTIDAD_ARTICULO` int NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `tipo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `igv` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `descuento` decimal(10,2) NOT NULL,
  `importe` decimal(10,2) NOT NULL,
  `placa` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nombreproducto` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `codigoproducto` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `observaciones` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idventa` (`idventa`),
  CONSTRAINT `venta_detalle_ibfk_1` FOREIGN KEY (`idventa`) REFERENCES `venta` (`idventa`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `venta_detalle`
--

LOCK TABLES `venta_detalle` WRITE;
/*!40000 ALTER TABLE `venta_detalle` DISABLE KEYS */;
/*!40000 ALTER TABLE `venta_detalle` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'hsmaqp'
--

--
-- Dumping routines for database 'hsmaqp'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-03 23:38:46
