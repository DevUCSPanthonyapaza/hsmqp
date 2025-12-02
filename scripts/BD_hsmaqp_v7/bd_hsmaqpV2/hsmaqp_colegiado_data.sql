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
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-02 18:28:33
