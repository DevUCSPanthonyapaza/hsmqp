mysqldump: [Warning] Using a password on the command line interface can be insecure.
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
INSERT INTO `actividades_log` VALUES ('0f6aa4a8-b1cc-11f0-9015-029f1794a372',NULL,NULL,'egresos','cambio_estado','egreso','fca9d905-ef8b-4ecd-af20-04ec1a2392d6',NULL,'Cambio de estado de pendiente a pagado','{\"estado\": \"pendiente\"}','{\"estado\": \"pagado\"}',NULL,NULL,'2025-10-25 17:57:23'),('2a782f08-b1a5-11f0-8166-141942013e34',NULL,NULL,'egresos','cambio_estado','egreso','e23b2260-104e-45ad-9e3a-6b1cfbe0581c',NULL,'Cambio de estado de pendiente a pagado','{\"estado\": \"pendiente\"}','{\"estado\": \"pagado\"}',NULL,NULL,'2025-10-25 13:18:58'),('34ef46aa-b1ce-11f0-9015-029f1794a372',NULL,NULL,'egresos','cambio_estado','egreso','b1d6d2ac-e3e0-48b7-82b3-be24ec684297',NULL,'Cambio de estado de pendiente a pagado','{\"estado\": \"pendiente\"}','{\"estado\": \"pagado\"}',NULL,NULL,'2025-10-25 18:12:45'),('3b580420-b25d-11f0-9015-029f1794a372','1295a33f-1b98-4990-be28-59898ce3c7d6','Arturo Ticona Apaco','egreso_solicitudes','aprobacion','solicitud_egreso','d5776a82-5053-4329-ad0a-03042dac8785','Solicitud SOL-2025-0006','Solicitud de egreso aprobada. Monto: 4000.00',NULL,NULL,'127.0.0.1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36','2025-10-26 11:16:34'),('4e7bfc72-b1a5-11f0-8166-141942013e34',NULL,NULL,'egresos','cambio_estado','egreso','7fd851f8-7e6a-4053-8fb7-0be020ac3d05',NULL,'Cambio de estado de pendiente a pagado','{\"estado\": \"pendiente\"}','{\"estado\": \"pagado\"}',NULL,NULL,'2025-10-25 13:19:59'),('6151e17e-b1cb-11f0-9015-029f1794a372',NULL,NULL,'egresos','cambio_estado','egreso','cef3af78-f3f0-4ffb-9dd5-c6b928bc29bb',NULL,'Cambio de estado de pendiente a pagado','{\"estado\": \"pendiente\"}','{\"estado\": \"pagado\"}',NULL,NULL,'2025-10-25 17:52:31'),('69b7c4ee-b1ff-11f0-9015-029f1794a372',NULL,NULL,'egresos','cambio_estado','egreso','1d4f5494-90b9-4597-ad14-1f947eeede9d',NULL,'Cambio de estado de pendiente a pagado','{\"estado\": \"pendiente\"}','{\"estado\": \"pagado\"}',NULL,NULL,'2025-10-26 00:04:59'),('735bd81e-b1a5-11f0-8166-141942013e34',NULL,NULL,'egresos','cambio_estado','egreso','588a0591-7e3a-4f57-b632-485e658db357',NULL,'Cambio de estado de pendiente a pagado','{\"estado\": \"pendiente\"}','{\"estado\": \"pagado\"}',NULL,NULL,'2025-10-25 13:21:01'),('856a94dc-b1ff-11f0-9015-029f1794a372',NULL,NULL,'egresos','cambio_estado','egreso','24076588-dec0-4738-8056-f2f1059298ae',NULL,'Cambio de estado de pendiente a pagado','{\"estado\": \"pendiente\"}','{\"estado\": \"pagado\"}',NULL,NULL,'2025-10-26 00:05:46'),('8d1125ee-b1ae-11f0-8166-141942013e34',NULL,NULL,'egresos','cambio_estado','egreso','b4b64f83-0c9e-4c2d-8aec-3bf7cb507b55',NULL,'Cambio de estado de pendiente a pagado','{\"estado\": \"pendiente\"}','{\"estado\": \"pagado\"}',NULL,NULL,'2025-10-25 14:26:09'),('9a290a2c-b1a8-11f0-8166-141942013e34',NULL,NULL,'egresos','cambio_estado','egreso','99459f44-b68a-4782-b063-018ef3560f5d',NULL,'Cambio de estado de pendiente a pagado','{\"estado\": \"pendiente\"}','{\"estado\": \"pagado\"}',NULL,NULL,'2025-10-25 13:43:34'),('aa3c89a6-b244-11f0-9015-029f1794a372','1295a33f-1b98-4990-be28-59898ce3c7d6','Arturo Ticona Apaco','egreso_solicitudes','rechazo','solicitud_egreso','c4594a12-5b66-4dcf-b42f-c3cad6276e22','Solicitud SOL-2025-0002','Solicitud rechazada. Motivo: njknjk',NULL,NULL,'127.0.0.1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36','2025-10-26 08:20:43'),('aee7b83a-b1ff-11f0-9015-029f1794a372',NULL,NULL,'egresos','cambio_estado','egreso','ee0f773f-630a-4735-ba3d-df63fbef084f',NULL,'Cambio de estado de pendiente a pagado','{\"estado\": \"pendiente\"}','{\"estado\": \"pagado\"}',NULL,NULL,'2025-10-26 00:06:55'),('c40e8830-b1a8-11f0-8166-141942013e34',NULL,NULL,'egresos','cambio_estado','egreso','2f0240c1-a682-40ba-b18e-5e67bd0257fc',NULL,'Cambio de estado de pendiente a pagado','{\"estado\": \"pendiente\"}','{\"estado\": \"pagado\"}',NULL,NULL,'2025-10-25 13:44:45'),('d5aa91bc-b1dd-11f0-9015-029f1794a372',NULL,NULL,'egresos','cambio_estado','egreso','4e58acc5-9e7d-47f4-b02b-62a0fbe67b1b',NULL,'Cambio de estado de pendiente a pagado','{\"estado\": \"pendiente\"}','{\"estado\": \"pagado\"}',NULL,NULL,'2025-10-25 20:04:37'),('e83b4544-b190-11f0-8166-141942013e34',NULL,NULL,'egresos','cambio_estado','egreso','b736eab3-e256-4ef0-8318-d6a75c5892f7',NULL,'Cambio de estado de pendiente a pagado','{\"estado\": \"pendiente\"}','{\"estado\": \"pagado\"}',NULL,NULL,'2025-10-25 10:53:57'),('fbb42d0e-b21f-11f0-9015-029f1794a372','1295a33f-1b98-4990-be28-59898ce3c7d6','Arturo Ticona Apaco','egreso_solicitudes','aprobacion','solicitud_egreso','e23da70d-f698-4851-bf63-1c62f191f652','Solicitud SOL-2025-0005','Solicitud de egreso aprobada. Monto: 1220.00',NULL,NULL,'127.0.0.1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36','2025-10-26 03:58:08');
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
INSERT INTO `audit_logs` VALUES ('0374999c-c7c6-4872-867d-cacbf167e976','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-09-16 01:53:26'),('04ba59a9-9070-419c-8577-58a6136720e1','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','127.0.0.1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-16 15:17:08'),('0521d6f1-880a-4ba3-b550-f9c106abcae5','COLEGIADO_CREATE',NULL,'gllosa@roomstudio.pe','127.0.0.1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0','colegiados','727f7799-cb28-4cbf-9858-ee4d843f60e5','create','{\"nombres\": \"Gianella\", \"apellidos\": \"Llosa\"}','LOW',1,'Colegiado created successfully','2025-09-16 23:28:23'),('08de25ea-6754-4b56-b586-e2d6ea2db796','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-06 01:12:16'),('0bae4bb4-1afa-4e04-ad10-8134a774ea3b','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-08 21:46:51'),('0bf1c107-1350-4747-9f95-e20f21196425','COLEGIADO_CREATE',NULL,'321','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"codigo\", \"value\": \"321\", \"available\": true}','LOW',1,'Validation check for codigo','2025-10-09 10:13:22'),('0cb6a707-0a9f-456c-86e8-759e691ad2f5','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','127.0.0.1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-19 04:29:23'),('0de35419-37f0-4f5b-9de0-35edf13e1ae9','COLEGIADO_CREATE',NULL,'38491732','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"dni\", \"value\": \"38491732\", \"available\": true}','LOW',1,'Validation check for dni','2025-10-10 17:32:53'),('10c4c5db-0e42-4480-8905-8f06b5b1607a','COLEGIADO_CREATE',NULL,'38497485','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"dni\", \"value\": \"38497485\", \"available\": true}','LOW',1,'Validation check for dni','2025-10-09 11:28:44'),('11b856f8-9e8e-469e-a190-62889d86d3f8','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-13 06:17:17'),('13949800-d0ed-4221-a545-5f26ea05aae8','COLEGIADO_CREATE',NULL,'28372381','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"dni\", \"value\": \"28372381\", \"available\": true}','LOW',1,'Validation check for dni','2025-10-09 03:21:14'),('16a1e2d6-4b07-463c-8cba-4c2957195e1b','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-09-27 11:52:44'),('1a04c5e4-8596-40e3-913b-b6debc9a2cf8','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-09-30 15:22:31'),('1baef77d-8402-4879-b830-f9c9d75aebdf','COLEGIADO_CREATE',NULL,'juan@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"email\", \"value\": \"juan@roomstudio.pe\", \"available\": true}','LOW',1,'Validation check for email','2025-10-10 17:36:32'),('1ce15d4e-a520-4d2a-91b8-a3b46918a2f6','LOGIN_FAILED',NULL,'unknown','::1','curl/8.7.1',NULL,NULL,'Intento de login fallido',NULL,'MEDIUM',0,'Datos de entrada inválidos: username: Invalid input: expected string, received undefined','2025-09-16 13:52:33'),('1d455839-793d-4060-ad69-31cac6ea1d8b','COLEGIADO_CREATE',NULL,'juan@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"email\", \"value\": \"juan@roomstudio.pe\", \"available\": true}','LOW',1,'Validation check for email','2025-10-09 11:28:31'),('1d8c1799-c3c0-49ee-9466-2d5b557d76b2','LOGIN_FAILED','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','unknown','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Intento de login fallido',NULL,'MEDIUM',0,'Contraseña incorrecta','2025-10-27 07:45:33'),('1e765181-10e2-48b8-a027-33f49606b77a','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','127.0.0.1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-20 14:09:57'),('2165ec48-c084-409b-a3a6-cb8cb6afd295','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-07 17:58:33'),('2595884a-b426-4db4-bee9-9817371033c2','COLEGIADO_CREATE',NULL,'juan@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"email\", \"value\": \"juan@roomstudio.pe\", \"available\": true}','LOW',1,'Validation check for email','2025-10-09 11:22:37'),('27500535-3d80-4436-a0a2-e6fca12613c1','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-12 23:03:29'),('283ad1e3-3b5f-4639-8351-6e9d47654384','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-09-30 20:57:02'),('2c7958d0-8e8c-41bc-8835-a4c34037ab71','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-10 12:31:47'),('2f1cb9ec-a046-4ccc-bdac-fb092775d758','COLEGIADO_CREATE',NULL,'juan@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"email\", \"value\": \"juan@roomstudio.pe\", \"available\": true}','LOW',1,'Validation check for email','2025-10-09 10:13:19'),('312b5d6f-5126-4c60-b237-d91a3eb72506','COLEGIADO_CREATE',NULL,'juan@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"email\", \"value\": \"juan@roomstudio.pe\", \"available\": true}','LOW',1,'Validation check for email','2025-10-09 02:54:49'),('33bfb4aa-d9d1-412e-93f4-934b07f41188','COLEGIADO_CREATE',NULL,'38412','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"codigo\", \"value\": \"38412\", \"available\": true}','LOW',1,'Validation check for codigo','2025-10-09 10:19:37'),('3e52dd1d-5d0b-4cf2-a82a-48e1d66be3d7','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-12 22:55:20'),('3ede616d-8da0-4425-95a6-02eefcfd0a41','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','unknown','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-11-18 16:44:27'),('41f39f30-3153-479e-a500-3d474d12d70e','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Trae/1.100.3 Chrome/132.0.6834.210 Electron/34.5.1 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-09-28 14:22:40'),('48b2a23f-f123-4ee7-8e12-a7f927b78544','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-12 23:39:10'),('49568867-d495-4a97-9775-c293d9c8c63a','COLEGIADO_CREATE',NULL,'kvilca@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0','colegiados','281634e9-f9f1-404e-84b9-68a24cc207b7','create','{\"nombres\": \"Karina\", \"apellidos\": \"Vilca\"}','LOW',1,'Colegiado created successfully','2025-09-16 02:38:13'),('4c30d43f-abe5-4ec7-9ee9-b07aac855672','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','127.0.0.1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-21 15:39:52'),('4f99dafe-e3b3-4515-97f1-cd0d6b0a1770','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-12 22:53:58'),('510ae971-5480-4591-8589-0d6ecb99491d','COLEGIADO_CREATE',NULL,'nuevo.hermano@hsma.com','::1','curl/8.7.1','colegiados','unknown','create','{\"error\": \"Bind parameters must not contain undefined. To pass SQL NULL specify JS null\"}','LOW',0,'Failed to create colegiado','2025-10-02 15:44:23'),('511d916e-fb2c-456a-98d7-61b4e38a153b','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','127.0.0.1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-14 21:58:42'),('546b2171-7af6-441f-85b8-ca96d4b7c5e1','COLEGIADO_CREATE',NULL,'28372831','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"dni\", \"value\": \"28372831\", \"available\": true}','LOW',1,'Validation check for dni','2025-10-09 10:19:43'),('55409dae-0f42-4a86-933e-fb651e675e95','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-02 15:32:33'),('555a3494-0e12-4ac8-939f-314fc238d14d','COLEGIADO_CREATE',NULL,'432','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"codigo\", \"value\": \"432\", \"available\": true}','LOW',1,'Validation check for codigo','2025-10-09 10:13:53'),('56cca920-2094-48ab-bc16-a60e69946612','COLEGIADO_CREATE',NULL,'juan@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','unknown','create','{\"errors\": [\"dni: DNI debe tener exactamente 8 dígitos\", \"codigo: Código de hermano es requerido\"]}','LOW',0,'Validation failed','2025-10-09 11:24:03'),('5879e364-c660-4e71-a7c2-2a996790df60','COLEGIADO_CREATE',NULL,'juan@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"email\", \"value\": \"juan@roomstudio.pe\", \"available\": true}','LOW',1,'Validation check for email','2025-10-09 10:19:35'),('5a182c47-6f2e-426d-ae15-7f0d7745ef8f','LOGIN_FAILED','b10ac315-f8b7-48c9-b00c-26bb82324a1f','test','::1','curl/8.7.1',NULL,NULL,'Intento de login fallido',NULL,'MEDIUM',0,'Contraseña incorrecta','2025-09-16 13:53:23'),('5fd04bc7-e7b0-42ab-842e-ecd17d9c73e8','LOGIN_FAILED','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','unknown','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Intento de login fallido',NULL,'MEDIUM',0,'Contraseña incorrecta','2025-10-27 07:45:42'),('60af5d2d-689d-4937-b8f5-0d5fc088063b','LOGIN_FAILED',NULL,'admin','::1','curl/8.7.1',NULL,NULL,'Intento de login fallido',NULL,'MEDIUM',0,'Usuario no encontrado','2025-09-16 13:52:50'),('624696be-bfe1-407e-a64b-cdddb7b6d910','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','unknown','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-11-10 11:27:59'),('6391ee10-acf1-417f-9b4a-11f9ba63147d','COLEGIADO_CREATE',NULL,'juan@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"email\", \"value\": \"juan@roomstudio.pe\", \"available\": true}','LOW',1,'Validation check for email','2025-10-09 10:13:51'),('66d43211-4168-4e2b-ac90-d68ce49570b5','COLEGIADO_CREATE',NULL,'aticona@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0','colegiados','unknown','create','{\"errors\": [\"nombres: Nombre debe tener al menos 2 caracteres\", \"apellidos: Nombre debe tener al menos 2 caracteres\", \"dni: DNI debe tener exactamente 8 dígitos\", \"telefono: Teléfono debe tener un formato válido\", \"celular: Teléfono debe tener un formato válido\", \"sexo: Invalid option: expected one of \\\"M\\\"|\\\"F\\\"|\\\"Otro\\\"\", \"fecha_nacimiento: Fecha debe tener formato YYYY-MM-DD\"]}','LOW',0,'Validation failed','2025-10-02 15:33:45'),('6929b604-07a8-4826-9f3a-428bc57dd029','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Trae/1.100.3 Chrome/132.0.6834.210 Electron/34.5.1 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-09-28 14:57:33'),('6aa14b4f-903d-40eb-be5f-0574fe8333c1','COLEGIADO_CREATE',NULL,'123','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"codigo\", \"value\": \"123\", \"available\": true}','LOW',1,'Validation check for codigo','2025-10-09 03:21:03'),('6bbd1e69-2700-460d-b93d-6d2883a36717','COLEGIADO_CREATE',NULL,'472','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"codigo\", \"value\": \"472\", \"available\": true}','LOW',1,'Validation check for codigo','2025-10-09 02:54:52'),('6c582ad9-2d23-440b-b004-e968aed6f88f','COLEGIADO_CREATE',NULL,'48189087','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"dni\", \"value\": \"48189087\", \"available\": true}','LOW',1,'Validation check for dni','2025-10-09 03:21:11'),('6d38972d-77e4-47dd-97b9-8a38f2f2c2fd','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-12 23:22:51'),('6ec56769-e71f-40f0-819a-8bf839c32ca5','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','unknown','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-27 02:51:49'),('74b0d90b-5d9f-4133-b1cb-91e635543b7f','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-12 18:23:18'),('74dc8c87-e1f3-4ea7-a303-d32aeff7c822','COLEGIADO_CREATE',NULL,'aticona@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0','colegiados','unknown','create','{\"errors\": [\"nombres: Nombre debe tener al menos 2 caracteres\", \"apellidos: Nombre debe tener al menos 2 caracteres\", \"dni: DNI debe tener exactamente 8 dígitos\", \"telefono: Teléfono debe tener un formato válido\", \"celular: Teléfono debe tener un formato válido\", \"fecha_nacimiento: Fecha debe tener formato YYYY-MM-DD\"]}','LOW',0,'Validation failed','2025-10-06 11:48:23'),('7b2cf316-e660-4ce8-a728-055d4965f3f4','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-10 23:44:41'),('7bfdfdd9-3583-4217-bd8b-72c93f209194','COLEGIADO_CREATE',NULL,'juan@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"email\", \"value\": \"juan@roomstudio.pe\", \"available\": true}','LOW',1,'Validation check for email','2025-10-09 03:21:02'),('80455b1b-15be-4cb3-9f02-9e317b89eb76','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-09-29 04:16:02'),('809bd80b-e2f4-4ea5-b869-e6b692777b36','COLEGIADO_CREATE',NULL,'aticona@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"email\", \"value\": \"aticona@roomstudio.pe\", \"available\": false}','LOW',1,'Validation check for email','2025-10-08 17:22:07'),('82e62636-943a-4c0c-8b5b-cb53cd39ab98','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','127.0.0.1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-18 00:00:37'),('8527e1f1-fd9a-4ed0-9dff-8db4c45eae03','COLEGIADO_CREATE',NULL,'juan@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','unknown','create','{\"errors\": [\"dni: DNI debe tener exactamente 8 dígitos\", \"codigo: Código de hermano es requerido\", \"telefono: Teléfono debe tener un formato válido\", \"celular: Teléfono debe tener un formato válido\"]}','LOW',0,'Validation failed','2025-10-09 11:02:44'),('8e390c1a-6fde-4786-88ef-603ec7e542ad','COLEGIADO_CREATE',NULL,'aticona@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"email\", \"value\": \"aticona@roomstudio.pe\", \"available\": false}','LOW',1,'Validation check for email','2025-10-09 10:13:13'),('925c14ec-01ac-41ed-b22a-e973c3bab77d','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','unknown','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-11-13 15:32:34'),('934f1de2-a028-4cbb-8bee-c1fe3309a2f0','LOGIN_FAILED','0142f3e0-1ec8-4092-af52-1e8e45b781fd','brimar','::1','curl/8.7.1',NULL,NULL,'Intento de login fallido',NULL,'MEDIUM',0,'Contraseña incorrecta','2025-09-16 13:54:26'),('93d0e4ba-d18f-43c3-8cb1-fdc67156e1b1','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','unknown','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-11-17 15:56:37'),('941b431f-4c7b-4bfa-91e2-3c7452b9f6af','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-10 23:34:12'),('97efaf2c-def2-4037-97c3-7bec84162233','COLEGIADO_CREATE',NULL,'144','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"codigo\", \"value\": \"144\", \"available\": true}','LOW',1,'Validation check for codigo','2025-10-08 17:22:12'),('991cd0b7-5314-445b-a135-687adb295e34','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-09-30 01:03:59'),('a13c0322-532e-43fa-b4de-eba919bd51d0','COLEGIADO_CREATE',NULL,'28312311','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"dni\", \"value\": \"28312311\", \"available\": true}','LOW',1,'Validation check for dni','2025-10-09 10:14:02'),('a1d3eb61-7793-4d1d-b2de-9f8e218dacd0','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-09-21 00:08:43'),('a70166c1-c20b-4b41-b200-addc4e385663','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Trae/1.100.3 Chrome/132.0.6834.210 Electron/34.5.1 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-10 15:11:23'),('a90e218b-d276-41b3-9610-49684c9ca745','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Trae/1.100.3 Chrome/132.0.6834.210 Electron/34.5.1 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-09-30 11:57:47'),('aaf33f50-bca5-4899-a1c8-ffef8e8fb2d8','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','unknown','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-25 23:10:50'),('ab627268-8c67-42f2-a73e-fe3104495f20','COLEGIADO_CREATE',NULL,'83412','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"codigo\", \"value\": \"83412\", \"available\": true}','LOW',1,'Validation check for codigo','2025-10-09 11:28:32'),('af8da055-0697-47e9-89bf-a49f5c4a76d3','COLEGIADO_CREATE',NULL,'gllosa@roomstudio.pe','127.0.0.1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0','colegiados','unknown','create','{\"errors\": [\"nombres: Nombre debe tener al menos 2 caracteres\", \"apellidos: Nombre debe tener al menos 2 caracteres\", \"dni: DNI debe tener exactamente 8 dígitos\", \"telefono: Teléfono debe tener un formato válido\", \"celular: Teléfono debe tener un formato válido\", \"sexo: Invalid option: expected one of \\\"M\\\"|\\\"F\\\"|\\\"Otro\\\"\", \"fecha_nacimiento: Fecha debe tener formato YYYY-MM-DD\"]}','LOW',0,'Validation failed','2025-09-16 23:26:42'),('b1d4fc3b-1437-43b2-a44e-37a748f9debf','COLEGIADO_CREATE',NULL,'juan@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"email\", \"value\": \"juan@roomstudio.pe\", \"available\": true}','LOW',1,'Validation check for email','2025-10-10 17:32:37'),('b47bc449-2cd4-4137-8193-7a28749854ad','COLEGIADO_CREATE',NULL,'juan@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','unknown','create','{\"errors\": [\"dni: DNI debe tener exactamente 8 dígitos\", \"codigo: Código de hermano es requerido\"]}','LOW',0,'Validation failed','2025-10-09 11:27:52'),('b6160f80-4028-4d29-9fe3-e1f4dae33e43','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','unknown','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-23 18:47:19'),('b7b14be8-66cd-486c-ba46-1f23685eea5c','COLEGIADO_CREATE',NULL,'12093871','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"dni\", \"value\": \"12093871\", \"available\": true}','LOW',1,'Validation check for dni','2025-10-10 17:36:41'),('ba15f1ee-0c89-41fc-be76-735895a896d5','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-13 19:14:50'),('baf43ab8-85d5-4c88-b28d-1a332f643f94','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-13 07:03:09'),('bd8431d7-ca89-439a-acdd-9cb41481421f','COLEGIADO_CREATE',NULL,'384','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"codigo\", \"value\": \"384\", \"available\": true}','LOW',1,'Validation check for codigo','2025-10-10 17:36:34'),('c1182f1e-01d7-47b1-b432-cfb51e101fd7','COLEGIADO_CREATE',NULL,NULL,'::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','unknown','create','{\"errors\": [\"email: Invalid input: expected string, received undefined\", \"nombres: Invalid input: expected string, received undefined\", \"apellidos: Invalid input: expected string, received undefined\", \"dni: Invalid input: expected string, received undefined\", \"codigo: Invalid input: expected string, received undefined\"]}','LOW',0,'Validation failed','2025-10-09 10:21:04'),('c17ae893-4b74-4302-a8ec-c801ef9c2f91','COLEGIADO_CREATE',NULL,'23438283','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"dni\", \"value\": \"23438283\", \"available\": true}','LOW',1,'Validation check for dni','2025-10-09 02:55:05'),('c3a312a4-67bd-40cf-8509-d98e315ea63e','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-10 23:39:44'),('c41cb00e-8b14-4034-bba1-805143d0f5de','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','unknown','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-30 07:24:17'),('c59a9e93-b0d1-4e1c-b991-8a800f148085','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-12 23:38:29'),('c7a838c8-944f-4502-8e18-58c781ed32d2','COLEGIADO_CREATE',NULL,'542','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"codigo\", \"value\": \"542\", \"available\": true}','LOW',1,'Validation check for codigo','2025-10-09 11:22:39'),('c84f8694-f23e-4d3c-aaeb-6b832b501aa7','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','unknown','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-28 20:57:36'),('cc2d1da5-6afa-457f-9dc6-36c0feff1c4f','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','unknown','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-11-11 11:31:49'),('cd610b01-38a9-423b-9ee2-7ae4db6327d4','COLEGIADO_CREATE',NULL,'nuevo.hermano3@hsma.com','::1','curl/8.7.1','colegiados','ae5a48f4-b94e-4deb-bf6e-6a1e5dc6e6c2','create','{\"nombres\": \"Ana María\", \"apellidos\": \"Torres Vega\"}','LOW',1,'Colegiado created successfully','2025-10-02 15:45:13'),('ceff5fea-4446-4ee2-ae46-372f845ca46a','COLEGIADO_CREATE',NULL,'38497238','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"dni\", \"value\": \"38497238\", \"available\": true}','LOW',1,'Validation check for dni','2025-10-09 11:28:40'),('d3092a18-b929-43d4-a9d4-f13ea45e28e9','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','unknown','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-11-03 08:04:54'),('d444f8d6-60a7-4bda-9392-eedd2bf4dc0e','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-13 17:59:28'),('d74992dc-72b2-4739-8136-40b37b28cb71','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','unknown','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-24 20:58:13'),('d7ebe74f-a2c5-4679-b8b0-5668846ed682','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','unknown','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-27 07:48:32'),('da8578b1-2928-482e-8bc5-f7f02b23354f','LOGIN_FAILED','b10ac315-f8b7-48c9-b00c-26bb82324a1f','test','::1','curl/8.7.1',NULL,NULL,'Intento de login fallido',NULL,'MEDIUM',0,'Contraseña incorrecta','2025-09-16 14:46:12'),('db0605e6-9297-4c06-8fab-4ce640e96afe','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','127.0.0.1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-09-24 12:11:19'),('ddf8ac06-8196-4485-83ff-e00950dc49d2','COLEGIADO_CREATE',NULL,'juan@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','unknown','create','{\"errors\": [\"dni: DNI debe tener exactamente 8 dígitos\", \"codigo: Código de hermano es requerido\"]}','LOW',0,'Validation failed','2025-10-09 11:24:19'),('de76fbf1-dd47-45fd-b424-567e569d55cd','COLEGIADO_CREATE',NULL,'juan@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','unknown','create','{\"errors\": [\"dni: DNI debe tener exactamente 8 dígitos\", \"codigo: Código de hermano es requerido\"]}','LOW',0,'Validation failed','2025-10-09 11:29:43'),('df45c44e-41dd-4506-9567-776878afc516','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','127.0.0.1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-16 01:56:36'),('e11b4c21-5642-4ae0-adc1-029397535416','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','unknown','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-11-18 20:56:45'),('e83212b1-34be-4b06-a627-6efc0a390d5f','COLEGIADO_CREATE',NULL,'nuevo.hermano2@hsma.com','::1','curl/8.7.1','colegiados','unknown','create','{\"error\": \"Bind parameters must not contain undefined. To pass SQL NULL specify JS null\"}','LOW',0,'Failed to create colegiado','2025-10-02 15:44:52'),('ea799c70-5c0e-460a-bd6b-6966afd57233','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Trae/1.100.3 Chrome/132.0.6834.210 Electron/34.5.1 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-09-20 22:33:17'),('ec1b1449-bbe0-4699-ac99-9ead111438d9','COLEGIADO_CREATE',NULL,'juan@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','unknown','create','{\"errors\": [\"dni: DNI debe tener exactamente 8 dígitos\", \"codigo: Código de hermano es requerido\", \"telefono: Teléfono debe tener un formato válido\", \"celular: Teléfono debe tener un formato válido\"]}','LOW',0,'Validation failed','2025-10-09 11:03:21'),('ee6eb262-64ba-404f-aa57-a3063da4ae62','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-09-28 14:14:44'),('ef779bb7-e532-4ab6-97dc-052c28c71515','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-13 07:23:45'),('efb4eed2-929b-459d-8218-1a6a873f2936','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','127.0.0.1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-22 19:09:05'),('f001a8f2-8f84-4f84-93e5-ce393723d329','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-13 01:11:40'),('f2cf6ebd-d212-47d0-b476-07930f62e96e','COLEGIADO_CREATE',NULL,'39483212','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"dni\", \"value\": \"39483212\", \"available\": true}','LOW',1,'Validation check for dni','2025-10-09 11:22:46'),('f5046135-0eae-4ab1-b905-d86a55dd4f7d','LOGIN_FAILED','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Trae/1.100.3 Chrome/132.0.6834.210 Electron/34.5.1 Safari/537.36',NULL,NULL,'Intento de login fallido',NULL,'MEDIUM',0,'Contraseña incorrecta','2025-09-30 11:57:41'),('f7b5aad3-383b-48bc-bf92-82848ed184b7','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','unknown','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-11-14 15:41:10'),('fa84cf1d-ae45-450f-be13-1a26b7540e03','COLEGIADO_CREATE',NULL,'1231','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"codigo\", \"value\": \"1231\", \"available\": true}','LOW',1,'Validation check for codigo','2025-10-10 17:32:38'),('fc419aa0-c3b4-4e2b-bedf-7a84e94df77a','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','unknown','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-11-12 13:31:49'),('fd9d6208-1c52-491f-afee-9077e3809ab6','COLEGIADO_CREATE',NULL,'aticona@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0','colegiados','d8a08308-ea57-4763-824d-80858198680e','create','{\"nombres\": \"Arturo\", \"apellidos\": \"Ticona\"}','LOW',1,'Colegiado created successfully','2025-09-16 02:09:00'),('fe46227c-b21c-44b2-beb5-7803ea600518','COLEGIADO_CREATE',NULL,'juan@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','a31255c7-cf57-413f-aa98-a4e160b6ed91','create','{\"nombres\": \"Juan\", \"apellidos\": \"Rodriguez\"}','LOW',1,'Colegiado created successfully','2025-10-10 17:38:09'),('ff0b742d-e048-4963-bf80-d49fb4a260ec','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona@roomstudio.pe','127.0.0.1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-09-16 23:26:28');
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
INSERT INTO `caja_ventapago` VALUES ('0b1c2d3e-4f5a-4b6c-7d8e-9f0a1b2c3d4e','2b3c4d5e-6f7a-4b8c-9d0e-1f2a3b4c5d6e','2025-09-14',500.00,0.00,'EFECTIVO',NULL,NULL),('1c2d3e4f-5a6b-4c7d-8e9f-0a1b2c3d4e5f','3c4d5e6f-7a8b-4c9d-0e1f-2a3b4c5d6e7f','2025-09-13',177.00,0.00,'EFECTIVO',NULL,NULL),('1cc29294-9bdc-4b36-88fc-a30cc0bdfe50','5f987f6b-4382-4719-be36-aca9b1cd08f4','2025-09-05',590.00,0.00,'EFECTIVO',NULL,NULL),('2d3e4f5a-6b7c-4d8e-9f0a-1b2c3d4e5f6a','4d5e6f7a-8b9c-4d0e-1f2a-3b4c5d6e7f8a','2025-09-12',15.00,0.00,'EFECTIVO',NULL,NULL),('3e4f5a6b-7c8d-4e9f-0a1b-2c3d4e5f6a7b','5e6f7a8b-9c0d-4e1f-2a3b-4c5d6e7f8a9b','2025-09-11',295.00,0.00,'EFECTIVO',NULL,NULL),('4f5a6b7c-8d9e-4f0a-1b2c-3d4e5f6a7b8c','6f7a8b9c-0d1e-4f2a-3b4c-5d6e7f8a9b0c','2025-09-10',74.00,0.00,'EFECTIVO',NULL,NULL),('5a6b7c8d-9e0f-4a1b-2c3d-4e5f6a7b8c9d','7a8b9c0d-1e2f-4a3b-5c6d-7e8f9a0b1c2d','2025-09-09',590.00,0.00,'EFECTIVO',NULL,NULL),('61b300e2-5884-4854-8eb9-6cf865c3c335','8bcc326a-75d7-4002-bfe0-20c96d258936','2025-09-15',295.00,0.00,'EFECTIVO',NULL,NULL),('698612d0-e035-48fc-b755-0473844580a8','bd728a1c-af9d-47ff-a7c6-3d44a1c39f2b','2025-09-11',15.00,0.00,'EFECTIVO',NULL,NULL),('6b7c8d9e-0f1a-4b2c-3d4e-5f6a7b8c9d0e','8b9c0d1e-2f3a-4b5c-6d7e-8f9a0b1c2d3e','2025-09-08',29.50,0.00,'EFECTIVO',NULL,NULL),('87c4e0c9-bde0-47be-adfa-aa5470272f09','359398bd-952c-42a6-b1aa-441ab3a01143','2025-09-06',26.80,0.00,'EFECTIVO',NULL,NULL),('98c90da9-2177-4b99-a009-5a02a6dbba96','bdc28f2b-a488-4913-aea1-ba0a78d7a1f5','2025-09-14',150.00,0.00,'EFECTIVO',NULL,NULL),('9a0b1c2d-3e4f-4a5b-6c7d-8e9f0a1b2c3d','1a2b3c4d-5e6f-4a7b-8c9d-0e1f2a3b4c5d','2025-09-15',44.50,0.00,'EFECTIVO',NULL,NULL),('a745114d-a27c-46fd-a39b-f7a04057ee0e','be393be0-c4f1-409e-8469-f321b59d3300','2025-09-10',500.00,0.00,'EFECTIVO',NULL,NULL),('b647d023-706a-4245-805a-415ad6f46014','2745c10d-85ce-42ba-80a9-538f9922dda6','2025-09-16',209.00,0.00,'EFECTIVO',NULL,NULL),('c4cf5599-27c3-4e2d-a784-98b015b711de','bae8b3b3-7f86-47fd-bc9c-7c4686e05280','2025-09-09',500.00,0.00,'EFECTIVO',NULL,NULL),('d60737a8-18ce-42d3-be4d-bd141a271097','ce389675-f4e3-480e-946c-16842160f3ce','2025-09-07',29.50,0.00,'EFECTIVO',NULL,NULL),('e1c7e266-2149-42c5-8071-5525c8108049','23714d0b-8c85-4492-a2a9-6c6e5f8b312e','2025-09-13',29.50,0.00,'EFECTIVO',NULL,NULL),('eb7a88dc-8c55-4765-82c8-30e13227676a','807b77ba-c8d1-42c8-85ac-a198af11ef49','2025-09-08',68.10,0.00,'EFECTIVO',NULL,NULL),('f9497fac-c67a-488f-b85f-3b0954a4c968','cabccf52-3301-4af6-b3a5-5a92ff75dcd7','2025-09-12',41.30,0.00,'EFECTIVO',NULL,NULL);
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
INSERT INTO `cliente` VALUES ('0b09b91e-a164-43fe-9451-2c504cdc161b','JURIDICO','RUC','20999900001','Consultora Ambiental EcoPlan S.A.C.','EcoPlan','Jr. Ayacucho 300, Moquegua',NULL,NULL,NULL,'2025-09-16 10:00:00',NULL),('215e4136-7acb-443d-bce5-98a517b27a56','NATURAL','CODIGO','778','Cosme Saúl Rengifo Delgado',NULL,'Coop. Ulrich Neisser  G-15',NULL,'cosmerengifo@hotmail.com','','2025-09-15 19:07:08','2025-09-15 19:07:08'),('2741e0c0-3a8d-4a15-8a88-a3cf2a1aec38','JURIDICO','RUC','20812345678','Tecnología Innovadora S.A.C.','TecnoInnova','Av. Javier Prado 999, San Isidro',NULL,NULL,NULL,'2025-09-16 10:00:00',NULL),('676e31f5-59e3-4e9b-8742-15300c56ecc6','NATURAL','CODIGO','793','Zarella Rocio Esquivias Collantes',NULL,'Arequipa','993455399',NULL,NULL,'2025-09-16 10:00:00',NULL),('727f7799-cb28-4cbf-9858-ee4d843f60e5','NATURAL','CODIGO','1414','Gianella Llosa',NULL,'Quinta las casuarinas','987654321','gllosa@roomstudio.pe',NULL,'2025-09-30 17:18:26','2025-09-30 17:18:26'),('72e3def8-7dbf-4ecf-9eb5-18ef557fc3f1','JURIDICO','RUC','20999000112','Panadería El Trigo de Oro E.I.R.L.','Trigo de Oro','Jr. Lima 120, Puno',NULL,NULL,NULL,'2025-09-16 10:00:00',NULL),('740d99f6-4316-4c0c-892b-64735384de90','NATURAL','CODIGO','778','Cosme Saúl Rengifo Delgado',NULL,'Arequipa',NULL,NULL,NULL,'2025-09-16 10:00:00',NULL),('765372c2-40e1-4dd0-8669-b090b86f2f4b','NATURAL','DNI','87654321','Maria Lopez',NULL,NULL,'912345678',NULL,NULL,'2025-09-16 10:00:00',NULL),('836571fe-b447-4c12-8393-90dc3079e0ba','JURIDICO','RUC','20888999001','Industrias Alimenticias San Jorge S.A.','San Jorge','Av. Ferrocarril 333, Huancayo',NULL,NULL,NULL,'2025-09-16 10:00:00',NULL),('8d12f6c2-3b9d-4a2e-94de-7b5c9e2d12f4','JURIDICO','RUC','20789123456','Agroexportadora Valle Verde S.A.C.','Valle Verde Export','Carretera Piura–Catacaos Km 5, Catacaos',NULL,NULL,'215e4136-7acb-443d-bce5-98a517b27a56','2025-09-15 19:24:30','2025-09-15 19:24:30'),('8ff818f5-9843-4471-8a82-07e8540baa0b','NATURAL','CODIGO','790','Jesus Antonio Zuñiga Rodriguez',NULL,'Arequipa',NULL,NULL,NULL,'2025-09-16 10:00:00',NULL),('9f7e052d-26a3-4cf0-a294-f8f610c84ba0','NATURAL','CODIGO','24','Juan Samuel Beltran Gomez',NULL,NULL,NULL,'jbeltran@gmail.com','','2025-09-15 18:22:46','2025-09-15 18:22:46'),('a1b2c3d4-e5f6-4a7b-8c9d-0e1f2a3b4c5d','NATURAL','CODIGO','795','Dina Milagros Monroy Concha',NULL,'Arequipa','9345477',NULL,NULL,'2025-09-16 12:00:00',NULL),('a7b8c9d0-e1f2-4a3b-5c6d-7e8f9a0b1c2d','JURIDICO','RUC','20789123456','Agroexportadora Valle Verde S.A.C.','Valle Verde Export','Carretera Piura–Catacaos Km 5, Catacaos',NULL,NULL,NULL,'2025-09-16 12:00:00',NULL),('ab5a90a6-d6d5-47f8-8923-646b61003c14','NATURAL','CODIGO','752','Lizbeth Margot Ocharan Escobedo',NULL,'COOP. 19 E11A','958878060','lizocharane@yahoo.es','','2025-09-15 18:38:29','2025-09-15 18:38:29'),('b1635a12-c71b-47ad-9d86-6d47bbe42bbd','NATURAL','CODIGO','787','Wilfredo Benito Albarracin Montenegro',NULL,'Urb. San Jose  B-3B DPTD 2','(054) 272276','walbarra@gmail.com','','2025-09-15 18:54:46','2025-09-15 18:54:46'),('b1b9bdb7-3ca2-44a8-a4ab-e5fc85c95d4a','NATURAL','DNI','38156789','jessica guevara',NULL,'los gatos saltarines','987123456','jessicaguevara@gmail.com',NULL,'2025-10-10 13:57:01','2025-10-10 13:57:01'),('b2c3d4e5-f6a7-4b8c-9d0e-1f2a3b4c5d6e','NATURAL','CODIGO','780','Carmen Rosa Delgado Bedoya',NULL,'Arequipa','982536620',NULL,NULL,'2025-09-16 12:00:00',NULL),('b331a6fd-a3f6-4cbb-bedf-cf0e867a953b','NATURAL','DNI','12345678','Juan Perez',NULL,NULL,'987654321',NULL,NULL,'2025-09-16 10:00:00',NULL),('b6f7afa4-9dc7-4cf6-8559-d65eacb47806','NATURAL','DNI','12389012','Mijail Guevara',NULL,'Av los gatitos navideños','987456321','mijail@gmail.com',NULL,'2025-10-10 13:53:48','2025-10-10 13:53:48'),('b8c9d0e1-f2a3-4b5c-6d7e-8f9a0b1c2d3e','JURIDICO','RUC','20555666778','Hoteles del Pacífico S.A.C.','Pacífico Inn','Av. Bolognesi 654, Tacna',NULL,NULL,NULL,'2025-09-16 12:00:00',NULL),('bb91f2b7-b868-472e-9ab3-3a89a865eff8','JURIDICO','RUC','20678912345','Servicios Globales del Sur S.A.','GlobalSur','Av. Cultura 890, Wanchaq',NULL,NULL,NULL,'2025-09-16 10:00:00',NULL),('c3d4e5f6-a7b8-4c9d-0e1f-2a3b4c5d6e7f','NATURAL','DNI','98765432','Ana Torres',NULL,NULL,'923456789',NULL,NULL,'2025-09-16 12:00:00',NULL),('c49a0f13-c094-40e6-bffe-012f5d19156b','NATURAL','CODIGO','754','Leoncio Fernando Medina Pinto',NULL,'Urbanización La Pradera 1 Mz A - Lote 5','959288259','fernandomedinapinto@gmail.com','','2025-09-15 17:45:19','2025-09-15 17:45:19'),('d4e5f6a7-b8c9-4d0e-1f2a-3b4c5d6e7f8a','NATURAL','DNI','76543210','Pedro Gomez',NULL,NULL,'901234567',NULL,NULL,'2025-09-16 12:00:00',NULL),('d7aa1762-a98f-44ca-a9c5-50623a255413','NATURAL','CODIGO','4321','pepe perez',NULL,'av los gatitos','987654321','perez@gmail.com',NULL,'2025-09-30 19:07:06','2025-09-30 19:07:06'),('e5f6a7b8-c9d0-4e1f-2a3b-4c5d6e7f8a9b','JURIDICO','RUC','20333444556','Clínica Vida y Salud S.A.C.','Vida Salud','Av. Ejercito 670, Yanahuara',NULL,NULL,NULL,'2025-09-16 12:00:00',NULL),('f6a7b8c9-d0e1-4f2a-3b4c-5d6e7f8a9b0c','JURIDICO','RUC','20444555667','Supermercados El Sol S.A.','SolMarket','Av. Grau 1500, Piura',NULL,NULL,NULL,'2025-09-16 12:00:00',NULL);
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
INSERT INTO `colegiado_asignaciones` VALUES ('014e9d50-0d51-4413-bdca-02539ac93bd6','dbbee3a4-a043-4ed1-ba1e-58d0c549ea19','91d4d480-9f8a-11f0-b51d-c142075dbea1','bd505754-a80b-11f0-9e2b-74f46f4c300d',NULL,'Cargador','2025-10-23',NULL,1,'Asignación automática desde registro',NULL,'2025-10-24 03:20:44','2025-10-24 03:20:44','70561e18-a9d0-11f0-8610-010f4b4a9301'),('07af7819-a994-4bbc-bf08-8b5d9574479d','4b518159-3f22-4d73-8e29-3973e9285965','91d4d480-9f8a-11f0-b51d-c142075dbea1',NULL,NULL,NULL,'2025-10-17',NULL,1,NULL,NULL,'2025-10-17 13:58:25','2025-10-17 13:58:25',NULL),('0b9368bb-1f18-4c74-b368-9dd504c13a85','dc7544b3-eae4-4ad2-82ad-8414c3207984','91d4d246-9f8a-11f0-b51d-c142075dbea1',NULL,NULL,NULL,'2025-10-30',NULL,1,'Asignación automática desde registro',NULL,'2025-10-30 22:14:06','2025-10-30 22:14:06','70561e18-a9d0-11f0-8610-010f4b4a9301'),('111','550e8400-e29b-41d4-a716-446655440001','91d4d124-9f8a-11f0-b51d-c142075dbea1',NULL,NULL,NULL,'2025-10-16',NULL,1,NULL,NULL,'2025-10-16 17:52:30','2025-10-16 17:52:30',NULL),('123','550e8400-e29b-41d4-a716-446655440002','91d4d480-9f8a-11f0-b51d-c142075dbea1','bd4fba56-a80b-11f0-9e2b-74f46f4c300d',NULL,NULL,'2025-10-16',NULL,1,NULL,NULL,'2025-10-16 17:57:51','2025-10-16 17:57:51',NULL),('171abc16-8e23-40e0-8ad9-7546464ff856','26ce5c28-dee2-474c-9477-425dd763fb57','91d49286-9f8a-11f0-b51d-c142075dbea1',NULL,NULL,NULL,'2025-10-23',NULL,1,'Asignación automática desde registro',NULL,'2025-10-23 06:02:29','2025-10-23 06:02:29',NULL),('1c5a9803-2a1d-4fdb-a24b-24cf1cf0ee6c','71b4ea37-6b87-4461-a669-3ab0d5fcd539','91d4d480-9f8a-11f0-b51d-c142075dbea1','1',NULL,'Delegado','2025-10-17',NULL,1,NULL,NULL,'2025-10-17 13:32:28','2025-10-17 13:32:28',NULL),('211cacdc-cd76-4781-9dc3-9897b0ea5c1c','474cd66f-5314-415f-a136-23cd9cd02a59','91d4d480-9f8a-11f0-b51d-c142075dbea1',NULL,NULL,NULL,'2025-10-17',NULL,1,NULL,NULL,'2025-10-17 09:55:55','2025-10-17 09:55:55',NULL),('27e2db9a-01ae-4818-ad1b-d570b777e937','64880074-52b4-4a0b-9226-9bdba3a6a16e','91d4d480-9f8a-11f0-b51d-c142075dbea1',NULL,NULL,NULL,'2025-10-17',NULL,1,NULL,NULL,'2025-10-17 13:17:15','2025-10-17 13:17:15',NULL),('3054079a-dff6-47fe-9126-b8095ce25038','481d1bdc-c0b8-11f0-ac12-4f6f3feeeedb','91d4d584-9f8a-11f0-b51d-c142075dbea1','bd4fba56-a80b-11f0-9e2b-74f46f4c300d',NULL,NULL,'2025-11-18',NULL,1,NULL,NULL,'2025-11-18 17:15:07','2025-11-18 21:29:35',NULL),('43d5fd60-7535-47ef-8fbe-244eafa3dad2','46ddc479-1749-47c3-98fc-9b0a8fa35ec0','91d4d124-9f8a-11f0-b51d-c142075dbea1',NULL,NULL,NULL,'2025-10-17',NULL,1,NULL,NULL,'2025-10-17 11:03:21','2025-10-17 11:03:21',NULL),('4dc2692c-9f46-40c4-9b5f-f6b7348593b1','59eed646-fd6d-4c8b-b8ab-ca16fadeb47f','91d4d480-9f8a-11f0-b51d-c142075dbea1',NULL,NULL,NULL,'2025-10-17',NULL,1,NULL,NULL,'2025-10-17 13:15:32','2025-10-17 13:15:32',NULL),('53364740-bd56-43d3-8e60-f2568b66573d','481d1bdc-c0b8-11f0-ac12-4f6f3feeeedb','91d4d246-9f8a-11f0-b51d-c142075dbea1',NULL,NULL,NULL,'2025-11-18',NULL,0,NULL,NULL,'2025-11-18 17:23:37','2025-11-18 17:27:39',NULL),('5dc7a028-788d-48a0-a271-d2cfc9a076b2','9297916f-ccd0-442a-a4f7-514780ed4b71','91d4d480-9f8a-11f0-b51d-c142075dbea1','bd4fba56-a80b-11f0-9e2b-74f46f4c300d',NULL,'Cargador','2025-10-23',NULL,1,'Asignación automática desde registro',NULL,'2025-10-23 05:39:15','2025-10-23 05:39:15','70561e18-a9d0-11f0-8610-010f4b4a9301'),('5fe1c2b0-e62b-4a1f-ba82-28a0ea83026b','ea0f8e19-9fc8-4440-9a44-d76162c22b2e','91d4d124-9f8a-11f0-b51d-c142075dbea1',NULL,NULL,NULL,'2025-10-17',NULL,1,NULL,NULL,'2025-10-17 07:53:29','2025-10-17 07:53:29',NULL),('619bf02e-db09-47ee-bf94-43e81beeeac2','1e5e0e1e-4c7d-4b9d-8304-e063ca95be8d','91d4d124-9f8a-11f0-b51d-c142075dbea1',NULL,NULL,NULL,'2025-11-18',NULL,1,NULL,NULL,'2025-11-18 21:17:15','2025-11-18 21:17:15',NULL),('6f84a9f5-6834-42d5-acfc-fe9f5661e100','0950c1a0-949a-4999-bd97-f4f8b2cfd792','91d4d124-9f8a-11f0-b51d-c142075dbea1',NULL,NULL,NULL,'2025-11-18',NULL,1,NULL,NULL,'2025-11-18 22:21:32','2025-11-18 22:21:32',NULL),('84d3b847-50f4-42f1-84e7-bd2d8d1ec759','eb3b14e4-a3b1-4ece-9d13-d6103dc8ff3b','91d4d480-9f8a-11f0-b51d-c142075dbea1',NULL,NULL,NULL,'2025-10-17',NULL,1,NULL,NULL,'2025-10-17 13:25:14','2025-10-17 13:25:14',NULL),('85ace140-3924-4060-bfed-42056e53b633','b948555e-788b-4717-b424-436baebd16aa','91d4d480-9f8a-11f0-b51d-c142075dbea1',NULL,NULL,NULL,'2025-10-17',NULL,1,NULL,NULL,'2025-10-17 09:55:02','2025-10-17 09:55:02',NULL),('92e9fd32-7e89-455c-bd3e-bed2587902c9','9ee549e2-64e9-4be8-8606-24ebd5b75ab7','91d4d480-9f8a-11f0-b51d-c142075dbea1',NULL,NULL,NULL,'2025-10-17',NULL,1,NULL,NULL,'2025-10-17 09:55:30','2025-10-17 09:55:30',NULL),('b126343a-d959-4fa7-ba96-e26ee69654a9','5b797398-40e5-44ba-bc03-e9788771fc2a','91d4d124-9f8a-11f0-b51d-c142075dbea1',NULL,NULL,NULL,'2025-10-22',NULL,1,'Asignación automática desde registro',NULL,'2025-10-23 04:22:05','2025-10-23 04:22:05',NULL),('b17d5c3e-dba2-4965-bb6f-b1da6ac85d36','720c6744-e846-4a94-9d2d-c3076ebd25ec','91d4d480-9f8a-11f0-b51d-c142075dbea1','bd4fba56-a80b-11f0-9e2b-74f46f4c300d',NULL,'Cargador','2025-10-23',NULL,1,'Asignación automática desde registro',NULL,'2025-10-24 02:48:22','2025-10-24 02:48:22','7056462c-a9d0-11f0-8610-010f4b4a9301'),('c692ae42-ba6d-4c37-8ea9-96183154d27e','9297916f-ccd0-442a-a4f7-514780ed4b71','91d4d124-9f8a-11f0-b51d-c142075dbea1',NULL,NULL,NULL,'2025-10-23',NULL,1,'Asignación automática desde registro',NULL,'2025-10-23 05:39:15','2025-10-23 05:39:15',NULL),('cc2051af-12f0-4e33-835b-8fd6124445b9','dc7544b3-eae4-4ad2-82ad-8414c3207984','91d4cddc-9f8a-11f0-b51d-c142075dbea1',NULL,NULL,NULL,'2025-10-30',NULL,1,'Asignación automática desde registro',NULL,'2025-10-30 22:14:06','2025-10-30 22:14:06','70561e18-a9d0-11f0-8610-010f4b4a9301'),('d6934de3-9cd8-467a-aa9e-7413d2381ad9','4e8bd871-0ba9-48b7-8a18-682a5a7c3cc5','91d49286-9f8a-11f0-b51d-c142075dbea1',NULL,NULL,NULL,'2025-10-17',NULL,1,NULL,NULL,'2025-10-17 09:35:37','2025-10-17 09:35:37',NULL),('e5fc4666-da01-4f7f-a0cc-ea8125294966','71b4ea37-6b87-4461-a669-3ab0d5fcd539','91d4d480-9f8a-11f0-b51d-c142075dbea1',NULL,NULL,NULL,'2025-10-17',NULL,1,NULL,NULL,'2025-10-17 13:32:28','2025-10-17 13:32:28',NULL),('fa05c050-fee9-4e55-ba61-346be6d4d33a','5b797398-40e5-44ba-bc03-e9788771fc2a','91d4cddc-9f8a-11f0-b51d-c142075dbea1',NULL,NULL,NULL,'2025-10-22',NULL,1,'Asignación automática desde registro',NULL,'2025-10-23 04:22:06','2025-10-23 04:22:06',NULL);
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
INSERT INTO `colegiado_auth` VALUES ('06b889f7-ed84-4fbe-bede-681efa43b572','sdasdsa','.9.b163ae69@noemail.local','hashed_password',1,'hermano',0,'2025-10-16 01:57:25','2025-10-16 02:07:34'),('0d480b7f-6509-4189-bb6f-4bf47063d26c','.7','.7.1fe4429a@noemail.local','hashed_password',1,'hermano',0,'2025-10-15 17:13:11','2025-10-15 17:13:11'),('11dd8cca-f7b8-4c45-9652-123e51488b76','.3','.3.27bed2e2@noemail.local','hashed_password',1,'hermano',0,'2025-10-15 01:50:09','2025-10-15 01:50:09'),('1e5e0e1e-4c7d-4b9d-8304-e063ca95be8d','zesquivias','zarella_esquivia@yahoo.com','9e620e4537688830b2b312c279dde852b2b3c3d3d5f47e639d477a5b3c3d3d3',1,'550e8400-e29b-41d4-a716-446655440003',0,'2025-09-13 03:18:52','2025-09-13 03:18:52'),('215e4136-7acb-443d-bce5-98a517b27a56','crengifo','cosmerengifo@hotmail.com','2276c3f45743383973583b0fa2ca98cf41fb067ab16daf017966465d95cdfd87',1,'550e8400-e29b-41d4-a716-446655440003',0,'2025-09-13 03:12:16','2025-09-13 03:12:16'),('240d7b1b-992d-4163-8509-070ef7a32ca9','jzuñiga','jzuniga@gmail.com','e6d47c83a57d7f81d2b312c279dde852b2b3c3d3d5f47e639d477a5b3c3d3d3',1,'550e8400-e29b-41d4-a716-446655440003',0,'2025-09-13 03:15:25','2025-09-13 03:15:25'),('281634e9-f9f1-404e-84b9-68a24cc207b7','kvilca','kvilca@roomstudio.pe','$2a$12$lN8kBVi8uvJjuyQaG7z3/.52mPvEL1n1yE1x5VOjRZkPMxB4r5THC',1,'550e8400-e29b-41d4-a716-446655440003',0,'2025-09-16 02:38:12','2025-09-16 02:38:12'),('295b0330-a642-4827-a097-a76e663d1cc3','fsuarez','fyesenia@hotmail.com','6120e9e79575f4beb2b312c279dde852b2b3c3d3d5f47e639d477a5b3c3d3d3',1,'550e8400-e29b-41d4-a716-446655440003',0,'2025-09-13 02:57:39','2025-09-13 02:57:39'),('2984ca71-a420-48a9-a961-66f50d9028c4','.5','.5.726f6181@noemail.local','hashed_password',1,'hermano',0,'2025-10-15 05:22:45','2025-10-15 05:22:45'),('2a237112-bb09-4415-a280-ab06c7b707cf','oramos','oramosh10@hotmail.com','29d951b25695ff7d2b0876ada40b0d21fcf61e74d9d93d477a5b3c3d3d3d3d3',1,'550e8400-e29b-41d4-a716-446655440003',0,'2025-09-13 03:18:52','2025-09-13 03:18:52'),('2ade226f-131e-401c-b5d1-6daafc19b9ac','áugarte','a_ugarte@hotmail.com','583fe7a5c76d4c75b2b312c279dde852b2b3c3d3d5f47e639d477a5b3c3d3d3',1,'550e8400-e29b-41d4-a716-446655440003',0,'2025-09-13 03:18:52','2025-09-13 03:18:52'),('317144e5-b3ba-45bf-b442-87fc497b6824','jalarcon','jmam23@hotmail.com','7b5fe638bc12cfb340981f9678d6ec2a7f398a9a8469853d8bdf76bac24fd825',1,'550e8400-e29b-41d4-a716-446655440003',0,'2025-09-13 03:14:51','2025-09-13 03:14:51'),('31a8201f-7e96-427f-bac4-48fae462c8dc','mgarcía','nuevo.hermano@hsma.com','$2a$12$2mjty.uXpuQPYFvdrZPJnOSByReefGgwXn/ngPDZrkVuCZElUiO1C',1,'550e8400-e29b-41d4-a716-446655440003',0,'2025-10-02 15:44:23','2025-10-02 15:44:23'),('39dc6be9-8aeb-488b-af2b-9649b46691c4','.','','hashed_password',1,'hermano',0,'2025-10-13 16:59:11','2025-10-13 16:59:11'),('3b74f6fb-34a0-426b-8fb5-0be9891eacec','dmonroy','milysu29_7@hotmail.com','c6c4daca5b652830d5bf917ba99d864d1870834c299716b9d989a944dad84e3e',1,'550e8400-e29b-41d4-a716-446655440003',0,'2025-09-13 03:18:52','2025-09-13 03:18:52'),('3dc29303-605a-47fc-a1b3-06340b02d55a','as.dsa','as.dsa.815456d8@noemail.local','hashed_password',1,'hermano',0,'2025-10-15 05:21:47','2025-10-15 05:21:47'),('428105db-3d2b-49fd-ae13-b50e4b20cd92','jcahuana','jcahuanas@hotmail.com','809a0fcefefe483e95f0f14143776073f96e2e620d67e034e2d121b7d3de3f1d',1,'550e8400-e29b-41d4-a716-446655440003',0,'2025-09-13 03:14:51','2025-09-13 03:14:51'),('4cd29944-68d3-4ef8-8ac0-a2afa7979129','.1','.1.3a8892da@noemail.local','hashed_password',1,'hermano',0,'2025-10-13 17:16:47','2025-10-13 17:16:47'),('61307705-a882-449f-bc9c-642bb9cb53ba','.8','.8.222c8af9@noemail.local','hashed_password',1,'hermano',0,'2025-10-15 19:12:03','2025-10-15 19:12:03'),('6771bf7b-53ce-4f4b-abf7-e514ea2f40fb','cdelgado','crdb23@hotmail.com','a022dacbfa1876c1b2b312c279dde852b2b3c3d3d5f47e639d477a5b3c3d3d3',1,'550e8400-e29b-41d4-a716-446655440003',0,'2025-09-13 03:14:51','2025-09-13 03:14:51'),('6f80be93-cfd9-4ae1-8d85-1bdfee466f62','jcutire','jhonycutire@hotmail.com','62d9d800a60a34144047d0e25aef4385639dcb4d29fc3edcebf4acef8f18e23b',1,'550e8400-e29b-41d4-a716-446655440003',0,'2025-09-13 02:57:39','2025-09-13 02:57:39'),('724efabb-5135-4c72-98ba-b90b9be5d958','clujan','clujanh@hotmail.com','56b77e4fb72d54eeac448f30c7f7c593469456c9683d8f6af61129f7a29a0a0f',1,'550e8400-e29b-41d4-a716-446655440003',0,'2025-09-13 03:11:28','2025-09-13 03:11:28'),('727f7799-cb28-4cbf-9858-ee4d843f60e5','gllosa','gllosa@roomstudio.pe','$2a$12$rJx4He.lEeUH5SdU7pxukee4w6n2iq2CZ1yoYqa1gL55267KrYXlO',1,'550e8400-e29b-41d4-a716-446655440003',0,'2025-09-16 23:28:23','2025-09-16 23:28:23'),('7c204fde-f30a-445c-939b-2a088b14e6a9','rmayta','romas_68@hotmail.com','30c3b0516cdfd18a634dc3440913446d9e3946d650f3aeb2dde64dc7b60d8572',1,'550e8400-e29b-41d4-a716-446655440003',0,'2025-09-13 03:15:26','2025-09-13 03:15:26'),('868df85c-b603-43da-8ce6-20786fdfbb4a','schirinos','schirinosm@gmail.com','3c92eb2b74417af708f7035fc1c12b49adf05be76b9359d2f176b0a9a0bcad0b',1,'550e8400-e29b-41d4-a716-446655440003',0,'2025-09-13 03:14:51','2025-09-13 03:14:51'),('889f3d4c-675a-4cdc-a1ff-a3f349f4ea9e','wmidolo','wmidoloramos@gmail.com','44d4a2e331d13bca3d7267fe645d0bd7b1c8b8852298ef1cc2f580a784d52633',1,'550e8400-e29b-41d4-a716-446655440003',0,'2025-09-13 03:00:32','2025-09-13 03:00:32'),('90901de7-0348-4d34-8ff7-095ef1e232e6','mcandia','mcandia2801@gmail.com','8044860226471afd29271d17cba34d54a6792c84a2d22d4e58b7eed85f20ad55',1,'550e8400-e29b-41d4-a716-446655440003',0,'2025-09-13 03:14:51','2025-09-13 03:14:51'),('9b4e893c-2c14-463c-a10b-53a2a4512552','.2','.2.475f988a@noemail.local','hashed_password',1,'hermano',0,'2025-10-13 17:21:46','2025-10-13 17:21:46'),('9bf8b400-53f3-49a6-a5dc-ed7eb79bf7d2','eitucayasi','betty271010@hotmail.com','f799ddb083222a962a99b7059094b33b1d0537e74cff458d9bb72ae435d7acbe',1,'550e8400-e29b-41d4-a716-446655440003',0,'2025-09-13 03:18:52','2025-09-13 03:18:52'),('9da952fd-e01c-4f5d-bd95-eef3ea8a1bd9','mquispe','majoquivi@gmail.com','93109adc08a6ee0d3d0537e74cff458d9bb72ae435d7acbe',1,'550e8400-e29b-41d4-a716-446655440003',0,'2025-09-13 03:14:51','2025-09-13 03:14:51'),('9f7e052d-26a3-4cf0-a294-f8f610c84ba0','jbeltran','jbeltran@gmail.com','2cb2781e5d7d7f3d2b0876ada40b0d21fcf61e74d9d93d477a5b3c3d3d3d3d3',1,'550e8400-e29b-41d4-a716-446655440003',0,'2025-09-13 02:57:39','2025-09-13 03:05:37'),('a13862c6-b863-4388-acf3-dd2f091dc149','.4','.4.e080373e@noemail.local','hashed_password',1,'hermano',0,'2025-10-15 04:24:12','2025-10-15 04:24:12'),('a31255c7-cf57-413f-aa98-a4e160b6ed91','jrodriguez','juan@roomstudio.pe','$2a$12$bKQTMM8kIiHvBkhti0Vpt.W8TzUJQm8TEOuAn2RAnF2rO89CvBpja',1,'550e8400-e29b-41d4-a716-446655440003',0,'2025-10-10 17:38:08','2025-10-10 17:38:08'),('a972399f-a4bd-468e-961d-9ae0b7e864b5','equispe','namaste_daniel@hotmail.com','e5781978aa628d69490adbb97386a9f30d08204c6d525e4667ccf58388bbc2ec',1,'550e8400-e29b-41d4-a716-446655440003',0,'2025-09-13 03:14:51','2025-09-13 03:14:51'),('aabca595-9d3c-4521-99b1-fb249247ab00','mlaines','carlolainesm@hotmail.com','fb6353cdcae0c3a531f312a2b11cc83465b6afe8925d bbbaa8bbfdf61909c321',1,'550e8400-e29b-41d4-a716-446655440003',0,'2025-09-13 03:14:51','2025-09-13 03:14:51'),('aad1c590-d517-4f9c-ad3c-24bcd49e461d','asdasdasd.asdasd','asdasdasd.asdasd.4eb3c016@noemail.local','hashed_password',1,'hermano',0,'2025-10-16 02:09:43','2025-10-16 02:09:43'),('ab5a90a6-d6d5-47f8-8923-646b61003c14','locharan','lizocharane@yahoo.es','12b05a8feba9c9c1b2b312c279dde852b2b3c3d3d5f47e639d477a5b3c3d3d3',1,'550e8400-e29b-41d4-a716-446655440003',0,'2025-09-13 02:57:39','2025-09-13 02:57:39'),('ae5a48f4-b94e-4deb-bf6e-6a1e5dc6e6c2','atorres','nuevo.hermano3@hsma.com','$2a$12$8TkQTysDe9tmmI/lEfED2e7nX5n08SnnDUb.lrmV9SJwzhV0DQRBW',1,'550e8400-e29b-41d4-a716-446655440003',0,'2025-10-02 15:45:13','2025-10-02 15:45:13'),('b1635a12-c71b-47ad-9d86-6d47bbe42bbd','walbarracin','walbarra@gmail.com','afa435004e9941f3b2b312c279dde852b2b3c3d3d5f47e639d477a5b3c3d3d3',1,'550e8400-e29b-41d4-a716-446655440003',0,'2025-09-13 03:14:51','2025-09-13 03:14:51'),('bae59c09-7117-495b-a6c4-41f435c58a64','crivera','cprch@yahoo.com','f1ce364d59d026d3d2efbbd4872917ae43a149394d0595dd72578d27311a7d7c',1,'550e8400-e29b-41d4-a716-446655440003',0,'2025-09-13 03:14:51','2025-09-13 03:14:51'),('c49a0f13-c094-40e6-bffe-012f5d19156b','lmedina','fernandomedinapinto@gmail.com','325ed7721ff7452849f724c90e54b5614ca0d5a68f1b3185e5e368a5fc7424d2',1,'550e8400-e29b-41d4-a716-446655440003',0,'2025-09-13 03:00:32','2025-09-13 03:00:32'),('cb2560c6-f63f-40b8-8a52-928045ac196e','.10','.10.a86dcda4@noemail.local','hashed_password',1,'hermano',0,'2025-10-16 01:58:04','2025-10-16 01:58:04'),('d7aa1762-a98f-44ca-a9c5-50623a255413','pperez','perez@gmail.com','$2a$12$zzIGCu0TTlSn2Aw912Jgge8q1FtLVQfFX/uJYIApkRlwewXI4hCG2',1,'550e8400-e29b-41d4-a716-446655440003',0,'2025-09-11 21:59:37','2025-09-11 21:59:37'),('d8a08308-ea57-4763-824d-80858198680e','aticona','aticona@roomstudio.pe','$2a$12$CFgwcNeb6j1dLgvLf6ZHeeEnjMKczWY/qtHiwU7N7seJStdop31sq',1,'550e8400-e29b-41d4-a716-446655440003',0,'2025-09-16 02:09:00','2025-09-16 02:09:00'),('e8d2d27e-e938-4f41-bceb-1c54f25058d6','irodriguez','ingridadm2008@gmail.com','5a3c0764f56a1fe4b2b312c279dde852b2b3c3d3d5f47e639d477a5b3c3d3d3',1,'550e8400-e29b-41d4-a716-446655440003',0,'2025-09-13 03:18:52','2025-09-13 03:18:52'),('ec2e29c4-3dee-4ddc-9272-b8ffebcbf802','.6','.6.3a3b8de4@noemail.local','hashed_password',1,'hermano',0,'2025-10-15 17:03:42','2025-10-15 17:03:42'),('f1095405-aaac-4800-84cf-e478e94786e7','cmendoza','nuevo.hermano2@hsma.com','$2a$12$bFbyEX7TV1.IqviDn2OP6.6ScF8yrs6S0C4l92ctI0qN1lo4USOUu',1,'550e8400-e29b-41d4-a716-446655440003',0,'2025-10-02 15:44:52','2025-10-02 15:44:52'),('f6a72ef6-302f-4403-b5d8-cc41606eb162','apinto','noemail@example.com','6095a3e5d8bc91fc0bff893d9158be77b8b8a9f0e218e2eee83af09d2c2617a1',1,'550e8400-e29b-41d4-a716-446655440003',0,'2025-09-13 03:05:54','2025-09-13 03:05:54'),('fa532329-87a5-4305-931c-5d8e011ecff9','mbenavides','marice_be@yahoo.com','32019d7b10cd8402b4a243a5079d4a96495e40ef04d2d5d052e9f5173b2e0057',1,'550e8400-e29b-41d4-a716-446655440003',0,'2025-09-13 03:18:52','2025-09-13 03:18:52'),('fa929600-6f54-49a3-8a4d-529c135d1fb9','ccallo','notiene@gmail.com','6e9f16bf8f782b9e2dd39c7b6abecf3560a8801365c5145cf3f6a1c239ad96ca',1,'550e8400-e29b-41d4-a716-446655440003',0,'2025-09-13 03:14:51','2025-09-13 03:14:51'),('fca5840b-601e-4a5a-adb6-ebd26668ea61','lcuno','lcuno@gmail.com','bb93103de45e3bdaba1b92687bc199be8b513a6a58242f43405e59d8b340f275',1,'550e8400-e29b-41d4-a716-446655440003',0,'2025-09-13 03:18:52','2025-09-13 03:18:52'),('fdf9b8df-9431-4fbf-9a95-f7aa744ca74c','dsad.asdasdsa','33333333@gmail.com','hashed_password',1,'hermano',0,'2025-10-14 22:01:57','2025-10-14 22:01:57'),('ffbdaa13-1334-4a76-aa22-55a81216c87a','.9','.9.8ec484ff@noemail.local','hashed_password',1,'hermano',0,'2025-10-16 02:16:16','2025-10-16 02:16:16');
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
INSERT INTO `colegiado_categorias` VALUES ('34987c84-59b0-42d8-adfa-6a5ce4d016a7','Metales',NULL,NULL,1,0,0,'ESPECIALIZACION_INSTRUMENTO',1,'bd4e9d92-a80b-11f0-9e2b-74f46f4c300d',0,1,'2025-10-13 17:06:13','2025-10-15 13:23:53'),('52eff2d8-aaaf-11f0-9162-2e52115ea318','CLIENTE','Cliente','Personas externas que realizan compras o donaciones a la hermandad',1,0,0,'CLIENTE',1,NULL,0,1,'2025-10-16 16:44:03','2025-10-16 16:44:03'),('91d49286-9f8a-11f0-b51d-c142075dbea1','Aspirantes','Hermano Aspirante','Categoría base obligatoria para todos los hermanos',1,1,0,'PRINCIPAL',1,NULL,2,1,'2025-10-02 12:23:14','2025-10-16 14:15:09'),('91d4cddc-9f8a-11f0-b51d-c142075dbea1','Niños/Jóvenes','Niño/Joven','Categoría especial sin obligaciones de pago (menores de 18)',0,1,0,'PRINCIPAL',1,NULL,0,1,'2025-10-02 12:23:14','2025-10-16 14:15:09'),('91d4d124-9f8a-11f0-b51d-c142075dbea1','Hermanos Activos','Hermano Activo','Hermanos con plenos derechos y obligaciones',1,1,0,'PRINCIPAL',2,NULL,1,1,'2025-10-02 12:23:14','2025-10-16 14:15:09'),('91d4d246-9f8a-11f0-b51d-c142075dbea1','Cuadrillas Cantoras','Hermana Cantora','Hermanos dedicados al canto durante las procesiones',1,0,1,'PRINCIPAL',3,NULL,10,1,'2025-10-02 12:23:14','2025-10-16 14:15:09'),('91d4d372-9f8a-11f0-b51d-c142075dbea1','Cuadrillas Saumadoras','Hermano Saumador','Hermanos encargados del sahumerio',1,0,1,'PRINCIPAL',3,NULL,11,1,'2025-10-02 12:23:14','2025-10-16 14:15:09'),('91d4d480-9f8a-11f0-b51d-c142075dbea1','Cuadrillas Cargadores','Hermano Cargador','Hermanos cargadores organizados en cuadrillas numeradas',1,0,1,'PRINCIPAL',3,NULL,12,1,'2025-10-02 12:23:14','2025-10-16 14:15:09'),('91d4d584-9f8a-11f0-b51d-c142075dbea1','Cuadrillas Banda','Hermano Banda','Hermanos músicos de la banda de la hermandad',1,0,1,'PRINCIPAL',3,NULL,13,1,'2025-10-02 12:23:14','2025-10-16 14:15:09'),('91d4d700-9f8a-11f0-b51d-c142075dbea1','Cuadrillas Custodios','Hermano Custodio','Hermanos encargados de la custodia y seguridad',1,0,1,'PRINCIPAL',3,NULL,14,1,'2025-10-02 12:23:14','2025-10-16 14:15:09'),('91d4d818-9f8a-11f0-b51d-c142075dbea1','Cuadrillas Descalzas','Hermano Descalzo','Hermanos que participan descalzos en las procesiones',1,0,1,'PRINCIPAL',3,NULL,15,1,'2025-10-02 12:23:14','2025-10-16 14:15:09'),('91d4d8fe-9f8a-11f0-b51d-c142075dbea1','Tesorero',NULL,'Cargo administrativo - Tesorero de la hermandad',1,0,1,'ROL_CARGO',4,NULL,20,1,'2025-10-02 12:23:14','2025-10-17 12:09:40'),('91d4d9da-9f8a-11f0-b51d-c142075dbea1','Secretario',NULL,'Cargo administrativo - Secretario de la hermandad',1,0,1,'ROL_CARGO',4,NULL,21,1,'2025-10-02 12:23:14','2025-10-17 12:09:40'),('91d4dac0-9f8a-11f0-b51d-c142075dbea1','Vocal',NULL,'Cargo administrativo - Vocal de la hermandad',1,0,1,'ROL_CARGO',4,NULL,22,1,'2025-10-02 12:23:14','2025-10-17 12:09:40'),('bd4e667e-a80b-11f0-9e2b-74f46f4c300d','maderas',NULL,'Instrumentos de Viento Madera de la Banda',1,0,1,'ESPECIALIZACION_INSTRUMENTO',4,'91d4d584-9f8a-11f0-b51d-c142075dbea1',1,1,'2025-10-13 08:08:02','2025-10-13 15:20:19'),('bd4e9d92-a80b-11f0-9e2b-74f46f4c300d','bronce',NULL,'Instrumentos de Viento Metal de la Banda',1,0,1,'ESPECIALIZACION_INSTRUMENTO',4,'91d4d584-9f8a-11f0-b51d-c142075dbea1',2,1,'2025-10-13 08:08:02','2025-10-13 15:20:19'),('bd4ea008-a80b-11f0-9e2b-74f46f4c300d','percusion',NULL,'Instrumentos de Percusión de la Banda',1,0,1,'ESPECIALIZACION_INSTRUMENTO',4,'91d4d584-9f8a-11f0-b51d-c142075dbea1',3,1,'2025-10-13 08:08:02','2025-10-13 15:20:19');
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
INSERT INTO `colegiado_colegiacion` VALUES ('d7aa1762-a98f-44ca-a9c5-50623a255413','2025-09-11','54321','2025-09-11','1234'),('295b0330-a642-4827-a097-a76e663d1cc3','2010-04-27','21','2021-01-01',NULL),('9f7e052d-26a3-4cf0-a294-f8f610c84ba0','2010-04-27','24','2021-01-01',NULL),('ab5a90a6-d6d5-47f8-8923-646b61003c14','2007-03-12','752','1986-11-05',NULL),('6f80be93-cfd9-4ae1-8d85-1bdfee466f62','2007-03-12','753','2003-07-23',NULL),('c49a0f13-c094-40e6-bffe-012f5d19156b','2007-03-12','754','2003-01-23',NULL),('889f3d4c-675a-4cdc-a1ff-a3f349f4ea9e','2002-10-02','755','1999-01-28',NULL),('f6a72ef6-302f-4403-b5d8-cc41606eb162','2007-03-12','776','2004-01-29',NULL),('724efabb-5135-4c72-98ba-b90b9be5d958','2007-03-12','777','2003-10-30',NULL),('215e4136-7acb-443d-bce5-98a517b27a56','2007-03-12','778','2003-01-23',NULL),('bae59c09-7117-495b-a6c4-41f435c58a64','2007-03-12','779','1995-11-16',NULL),('6771bf7b-53ce-4f4b-abf7-e514ea2f40fb','2007-03-12','780','2004-01-29',NULL),('aabca595-9d3c-4521-99b1-fb249247ab00','2007-03-12','781','2002-06-20',NULL),('428105db-3d2b-49fd-ae13-b50e4b20cd92','2007-03-12','782','2005-01-07',NULL),('9da952fd-e01c-4f5d-bd95-eef3ea8a1bd9','2007-03-12','783','2000-01-13',NULL),('fa929600-6f54-49a3-8a4d-529c135d1fb9','2007-03-12','784','2006-12-29',NULL),('90901de7-0348-4d34-8ff7-095ef1e232e6','2007-03-12','785','1995-07-13',NULL),('a972399f-a4bd-468e-961d-9ae0b7e864b5','2007-03-12','786','2003-11-13',NULL),('b1635a12-c71b-47ad-9d86-6d47bbe42bbd','2007-03-12','787','1993-06-24',NULL),('317144e5-b3ba-45bf-b442-87fc497b6824','2007-03-12','788','2001-09-06',NULL),('868df85c-b603-43da-8ce6-20786fdfbb4a','2007-03-12','789','2003-09-04',NULL),('240d7b1b-992d-4163-8509-070ef7a32ca9','2007-03-12','790','2003-09-04',NULL),('7c204fde-f30a-445c-939b-2a088b14e6a9','2007-03-12','791','1995-11-02',NULL),('fca5840b-601e-4a5a-adb6-ebd26668ea61','2007-03-12','792','2004-10-15',NULL),('1e5e0e1e-4c7d-4b9d-8304-e063ca95be8d','2007-03-12','793','2004-01-29',NULL),('2a237112-bb09-4415-a280-ab06c7b707cf','2007-03-12','794','1998-09-02',NULL),('3b74f6fb-34a0-426b-8fb5-0be9891eacec','2007-03-12','795','2006-10-19',NULL),('fa532329-87a5-4305-931c-5d8e011ecff9','2007-03-12','796','2006-10-19',NULL),('9bf8b400-53f3-49a6-a5dc-ed7eb79bf7d2','2007-03-12','797','2006-03-17',NULL),('2ade226f-131e-401c-b5d1-6daafc19b9ac','2007-03-12','798','2000-10-05',NULL),('e8d2d27e-e938-4f41-bceb-1c54f25058d6','2007-03-12','799','2002-06-14',NULL),('d8a08308-ea57-4763-824d-80858198680e','2025-09-15','666','2025-09-15','999'),('281634e9-f9f1-404e-84b9-68a24cc207b7','2025-09-15','444','2025-09-15','444'),('727f7799-cb28-4cbf-9858-ee4d843f60e5','2025-09-16','1414','2025-09-16','1414');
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
INSERT INTO `colegiado_cuadrillas` VALUES ('bd4fba56-a80b-11f0-9e2b-74f46f4c300d',1,'Cuadrilla 1','Cuadrilla de Cargadores número 1','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd505754-a80b-11f0-9e2b-74f46f4c300d',2,'Cuadrilla 2','Cuadrilla de Cargadores número 2','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd505b3c-a80b-11f0-9e2b-74f46f4c300d',3,'Cuadrilla 3','Cuadrilla de Cargadores número 3','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd505d6c-a80b-11f0-9e2b-74f46f4c300d',4,'Cuadrilla 4','Cuadrilla de Cargadores número 4','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd505e98-a80b-11f0-9e2b-74f46f4c300d',5,'Cuadrilla 5','Cuadrilla de Cargadores número 5','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd505fc4-a80b-11f0-9e2b-74f46f4c300d',6,'Cuadrilla 6','Cuadrilla de Cargadores número 6','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd50610e-a80b-11f0-9e2b-74f46f4c300d',7,'Cuadrilla 7','Cuadrilla de Cargadores número 7','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd5061f4-a80b-11f0-9e2b-74f46f4c300d',8,'Cuadrilla 8','Cuadrilla de Cargadores número 8','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd506352-a80b-11f0-9e2b-74f46f4c300d',9,'Cuadrilla 9','Cuadrilla de Cargadores número 9','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd50644c-a80b-11f0-9e2b-74f46f4c300d',10,'Cuadrilla 10','Cuadrilla de Cargadores número 10','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd5065aa-a80b-11f0-9e2b-74f46f4c300d',11,'Cuadrilla 11','Cuadrilla de Cargadores número 11','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd5066a4-a80b-11f0-9e2b-74f46f4c300d',12,'Cuadrilla 12','Cuadrilla de Cargadores número 12','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd506776-a80b-11f0-9e2b-74f46f4c300d',13,'Cuadrilla 13','Cuadrilla de Cargadores número 13','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd50682a-a80b-11f0-9e2b-74f46f4c300d',14,'Cuadrilla 14','Cuadrilla de Cargadores número 14','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd506924-a80b-11f0-9e2b-74f46f4c300d',15,'Cuadrilla 15','Cuadrilla de Cargadores número 15','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd506a64-a80b-11f0-9e2b-74f46f4c300d',16,'Cuadrilla 16','Cuadrilla de Cargadores número 16','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd506b2c-a80b-11f0-9e2b-74f46f4c300d',17,'Cuadrilla 17','Cuadrilla de Cargadores número 17','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd506c26-a80b-11f0-9e2b-74f46f4c300d',18,'Cuadrilla 18','Cuadrilla de Cargadores número 18','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd506d34-a80b-11f0-9e2b-74f46f4c300d',19,'Cuadrilla 19','Cuadrilla de Cargadores número 19','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd506e06-a80b-11f0-9e2b-74f46f4c300d',20,'Cuadrilla 20','Cuadrilla de Cargadores número 20','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd506f00-a80b-11f0-9e2b-74f46f4c300d',21,'Cuadrilla 21','Cuadrilla de Cargadores número 21','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd506ff0-a80b-11f0-9e2b-74f46f4c300d',22,'Cuadrilla 22','Cuadrilla de Cargadores número 22','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd5070ae-a80b-11f0-9e2b-74f46f4c300d',23,'Cuadrilla 23','Cuadrilla de Cargadores número 23','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd5071ee-a80b-11f0-9e2b-74f46f4c300d',24,'Cuadrilla 24','Cuadrilla de Cargadores número 24','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd5072de-a80b-11f0-9e2b-74f46f4c300d',25,'Cuadrilla 25','Cuadrilla de Cargadores número 25','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd50739c-a80b-11f0-9e2b-74f46f4c300d',26,'Cuadrilla 26','Cuadrilla de Cargadores número 26','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd5074d2-a80b-11f0-9e2b-74f46f4c300d',27,'Cuadrilla 27','Cuadrilla de Cargadores número 27','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd5075f4-a80b-11f0-9e2b-74f46f4c300d',28,'Cuadrilla 28','Cuadrilla de Cargadores número 28','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd5076c6-a80b-11f0-9e2b-74f46f4c300d',29,'Cuadrilla 29','Cuadrilla de Cargadores número 29','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd5077c0-a80b-11f0-9e2b-74f46f4c300d',30,'Cuadrilla 30','Cuadrilla de Cargadores número 30','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd5078ec-a80b-11f0-9e2b-74f46f4c300d',31,'Cuadrilla 31','Cuadrilla de Cargadores número 31','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd5079be-a80b-11f0-9e2b-74f46f4c300d',32,'Cuadrilla 32','Cuadrilla de Cargadores número 32','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd507ab8-a80b-11f0-9e2b-74f46f4c300d',33,'Cuadrilla 33','Cuadrilla de Cargadores número 33','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd507be4-a80b-11f0-9e2b-74f46f4c300d',34,'Cuadrilla 34','Cuadrilla de Cargadores número 34','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd507ca2-a80b-11f0-9e2b-74f46f4c300d',35,'Cuadrilla 35','Cuadrilla de Cargadores número 35','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd507de2-a80b-11f0-9e2b-74f46f4c300d',36,'Cuadrilla 36','Cuadrilla de Cargadores número 36','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02'),('bd507f0e-a80b-11f0-9e2b-74f46f4c300d',37,'Cuadrilla 37','Cuadrilla de Cargadores número 37','91d4d480-9f8a-11f0-b51d-c142075dbea1',1,'2025-10-13 08:08:02','2025-10-13 08:08:02');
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
INSERT INTO `colegiado_data` VALUES ('06b889f7-ed84-4fbe-bede-681efa43b572',NULL,NULL,'12311211',NULL,'','',NULL,NULL,'',NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,0,NULL,'2025-10-16 01:57:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('0950c1a0-949a-4999-bd97-f4f8b2cfd792','/uploads/fotos/FOTO_PERFIL_0950c1a0-949a-4999-bd97-f4f8b2cfd792.jpg',NULL,'23432321','HSM-23432321-A','PRUEBA FOTO','PRUEBA DOCUMENTOS',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,0,'70561e18-a9d0-11f0-8610-010f4b4a9301','2025-10-23 15:32:45',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,'2025-10-23',0,0,NULL,NULL,'No especificado','No especificado',NULL,0,0,0,0,'HABILITADO',NULL,'2025-11-18 22:21:32',NULL,'activo',NULL,0.00,NULL,NULL),('09dbc2e8-08cb-419c-895e-ed4834c55300',NULL,NULL,'34534532','HSM-34534532-A','','',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-23 03:47:01',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-23',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-23 03:47:01',NULL,'activo',NULL,0.00,NULL,NULL),('0d480b7f-6509-4189-bb6f-4bf47063d26c',NULL,NULL,'11111222',NULL,'','',NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,0,NULL,'2025-10-15 17:13:11',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('0f103f7c-c0b8-11f0-ac12-4f6f3feeeedb',NULL,NULL,'12354678','HSM-12354678-A','Arturo','Ticona Apaco',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,0,NULL,'2025-11-13 17:42:00',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-11-13 17:42:00',NULL,'activo',NULL,0.00,NULL,'1295a33f-1b98-4990-be28-59898ce3c7d6'),('11dd8cca-f7b8-4c45-9652-123e51488b76',NULL,NULL,'33333322','HSM-33333322-A','','',NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-15 01:50:09',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('16165fc4-7d44-4e7b-8de2-aa5d39b7a90c',NULL,NULL,'12341111','HSM-12341111-A','','',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-16 11:19:21',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-16',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('1e5e0e1e-4c7d-4b9d-8304-e063ca95be8d',NULL,NULL,'40975628','793','Zarella Rocio','Esquivias Collantes','F','1998-06-16','Arequipa','AREQUIPA',NULL,NULL,'O+','Soltero',NULL,NULL,'253093','993455399',0,NULL,0,'7056471c-a9d0-11f0-8610-010f4b4a9301','2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,'No especificado','No especificado',NULL,0,0,0,0,'70561e18-a9d0-11f0-8610-010f4b4a9301',NULL,'2025-11-18 21:17:15',NULL,'activo',NULL,0.00,NULL,NULL),('215e4136-7acb-443d-bce5-98a517b27a56',NULL,NULL,'40359062','778','Cosme Saúl','Rengifo Delgado','M','1979-09-16','Arequipa','AREQUIPA',NULL,NULL,'O+','Soltero','H40359062',NULL,NULL,NULL,0,NULL,0,'7056471c-a9d0-11f0-8610-010f4b4a9301','2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('240d7b1b-992d-4163-8509-070ef7a32ca9',NULL,NULL,'43329614','790','Jesus Antonio','Zuñiga Rodriguez','M','1958-06-13','Arequipa','AREQUIPA',NULL,NULL,'O+','Casado','B044656',NULL,'204776',NULL,0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('26ce5c28-dee2-474c-9477-425dd763fb57',NULL,NULL,'34523423','HSM-34523423-A','GENERAR FOTOCHECK','PRUEBA VER FOTOCECK',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-23 06:02:29',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-23',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-23 06:02:29',NULL,'activo',NULL,0.00,NULL,NULL),('281634e9-f9f1-404e-84b9-68a24cc207b7',NULL,NULL,'48189076','444','Karina','Vilca','F','1998-06-24',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'999999999','999999999',0,NULL,0,'7056462c-a9d0-11f0-8610-010f4b4a9301','2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('28b27666-c0b8-11f0-ac12-4f6f3feeeedb',NULL,NULL,'11423344','HSM-11423344-A','Martin','Tin',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'999888777',NULL,0,NULL,0,NULL,'2025-11-13 17:42:43',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'martin@gmail.com',NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-11-13 17:42:43',NULL,'activo',NULL,0.00,NULL,'9b9a7824-9659-475a-95a0-4fd33fc7af59'),('295b0330-a642-4827-a097-a76e663d1cc3',NULL,NULL,'40449194','21','Faviola Yesenia','Suarez Cruz','F','1980-02-20','Arequipa','Arequipa',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'963708885',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('2984ca71-a420-48a9-a961-66f50d9028c4',NULL,NULL,'77777777',NULL,'','',NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,0,NULL,'2025-10-15 05:22:45',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('2a237112-bb09-4415-a280-ab06c7b707cf',NULL,NULL,'29214319','794','Oscar Nicolas Eugenio','Ramos Herrera','M','1957-01-10','Arequipa','AREQUIPA',NULL,NULL,NULL,'Casado','HA0042462','AFP','(054) 444272','958633253',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('2ade226f-131e-401c-b5d1-6daafc19b9ac',NULL,NULL,'29658506','798','Ángel Roland','Ugarte Concha','M','1975-05-20','Arequipa','AREQUIPA',NULL,NULL,'O+','Soltero','H29658506',NULL,'(054) 283832','959296415',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('2dd2bfb5-079c-4841-8fe0-2ae433f3517c',NULL,NULL,'69868779','HSM-69868779-A','CUADRILLA BANDA','CUARILLA 4 CARGADOR',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-22 18:12:38',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-22',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-22 18:12:38',NULL,'activo',NULL,0.00,NULL,NULL),('317144e5-b3ba-45bf-b442-87fc497b6824',NULL,NULL,'29722010','788','Juan Manuel','Alarcon Mansilla','M','1977-09-30','Arequipa','AREQUIPA',NULL,NULL,NULL,'Soltero','H29722010',NULL,'(054) 220378','959221110',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('31a8201f-7e96-427f-bac4-48fae462c8dc',NULL,NULL,'87654321','TEST002','María Elena','García Rodríguez','F',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'987654322',NULL,0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('350c68af-326d-42b4-a401-62db9d7034f9',NULL,NULL,'45653423','HSM-45653423-A','','',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-23 06:03:43',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-23',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-23 06:03:43',NULL,'activo',NULL,0.00,NULL,NULL),('3686d464-b918-455d-ba75-e8025fefc035',NULL,NULL,'sdsa',NULL,'12321','Sin Apellido',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,0,NULL,'2025-10-28 16:27:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-28 16:27:25',NULL,'activo',NULL,0.00,NULL,NULL),('380a75a5-6d38-4e5a-bc7c-7970dd511a2a',NULL,NULL,'45634543','HSM-45634543-A','','',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-23 04:10:55',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-23',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-23 04:10:55',NULL,'activo',NULL,0.00,NULL,NULL),('3b74f6fb-34a0-426b-8fb5-0be9891eacec',NULL,NULL,'41447616','795','Dina Milagros','Monroy Concha','F','1982-07-29','Arequipa','AREQUIPA',NULL,NULL,'O+','Soltero',NULL,NULL,'(054) 227532','9345477',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('3fba36e2-1752-4d74-bbdb-497a95a4141f',NULL,NULL,'11231123','HSM-11231123-A','DASDASDAS','112112123',NULL,'2011-11-11','SDAS','','','','B+','Matrimonio Civil',NULL,NULL,'','',0,NULL,0,NULL,'2025-10-16 10:34:53',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',2,'DASDAS','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-16',0,0,NULL,'','','122 211 11','',0,1,0,0,'HABILITADO',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('428105db-3d2b-49fd-ae13-b50e4b20cd92',NULL,NULL,'29657873','782','John Herbert','Cahuana Sanchez','M','1971-10-20','Arequipa','AREQUIPA',NULL,NULL,'O+','Soltero',NULL,NULL,NULL,'932588882',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('46ddc479-1749-47c3-98fc-9b0a8fa35ec0','/uploads/fotos/FOTO_PERFIL_46ddc479-1749-47c3-98fc-9b0a8fa35ec0.jpg',NULL,'43242223','HSM-43242223-A','','WER33ETRE',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-17 11:03:21',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-17',0,0,NULL,'','','','',1,0,0,0,'HABILITADO',NULL,'2025-10-17 11:03:21',NULL,'activo',NULL,0.00,NULL,NULL),('474cd66f-5314-415f-a136-23cd9cd02a59',NULL,NULL,'12423432','HSM-12423432-A','','FSDFDSFADSSA',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-17 09:55:55',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-17',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-17 10:53:59',NULL,'activo',NULL,0.00,NULL,NULL),('481d1bdc-c0b8-11f0-ac12-4f6f3feeeedb','/uploads/fotos/FOTO_PERFIL_481d1bdc-c0b8-11f0-ac12-4f6f3feeeedb.jpg',NULL,'55687788','HSM-55687788-A','Diego','EQWEWQ',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'999111222',NULL,0,NULL,0,'70561e18-a9d0-11f0-8610-010f4b4a9301','2025-11-13 17:43:36',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,'No especificado','No especificado',NULL,0,0,0,0,'70561e18-a9d0-11f0-8610-010f4b4a9301',NULL,'2025-11-18 21:29:35',NULL,'activo',NULL,0.00,NULL,'d47500e4-5ed9-4a36-828a-4d3a4c245c90'),('4b518159-3f22-4d73-8e29-3973e9285965',NULL,NULL,'23512312','HSM-23512312-A','','',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-17 13:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-17',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-17 13:58:25',NULL,'activo',NULL,0.00,NULL,NULL),('4e8bd871-0ba9-48b7-8a18-682a5a7c3cc5',NULL,NULL,'12312312','HSM-12312312-A','','SDASDSAD',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-17 09:35:37',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-17',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-17 09:35:37',NULL,'activo',NULL,0.00,NULL,NULL),('550e8400-e29b-41d4-a716-446655440001',NULL,NULL,'12349999','H001','Juan Carlos','Pérez Rodríguez','M',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'987654321',0,NULL,0,NULL,'2025-10-16 17:43:23',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2024-01-15',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('550e8400-e29b-41d4-a716-446655440002',NULL,NULL,'87654555','H002','Miguel Ángel','García Torres','M',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'912345678',0,NULL,0,NULL,'2025-10-16 17:44:07',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2024-02-20',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('59eed646-fd6d-4c8b-b8ab-ca16fadeb47f',NULL,NULL,'98799799','HSM-98799799-A','','',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-17 13:15:32',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-17',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-17 13:15:32',NULL,'activo',NULL,0.00,NULL,NULL),('5b797398-40e5-44ba-bc03-e9788771fc2a',NULL,NULL,'23254565','HSM-23254565-A','','',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-23 04:22:05',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-23',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-23 04:22:05',NULL,'activo',NULL,0.00,NULL,NULL),('61307705-a882-449f-bc9c-642bb9cb53ba',NULL,NULL,'11111111',NULL,'','',NULL,'2010-10-10','',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,0,NULL,'2025-10-15 19:12:03',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('64880074-52b4-4a0b-9226-9bdba3a6a16e',NULL,NULL,'82342323','HSM-82342323-A','','',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-17 13:17:15',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-17',0,0,NULL,'','','','',1,0,0,0,'HABILITADO',NULL,'2025-10-17 13:17:15',NULL,'activo',NULL,0.00,NULL,NULL),('66cc4244-eb6d-4333-b282-66e5d2c528ca',NULL,NULL,'22222222','HSM-22222222-A','ASDASDAS','DSADSAD',NULL,'2010-10-10','dasdsa','Apurímac','Andahuaylas','ASDASD','A+','Matrimonio Religioso',NULL,NULL,'12 12 12','222 221 111',0,NULL,0,NULL,'2025-10-16 04:18:05',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'dsa@com.pe',2,'asdas','Arquitecto','wdasdas',0,0,NULL,0,NULL,'[\"bautizo\", \"primera_comunion\", \"confirmacion\"]',NULL,0,'','','reservado','[\"liturgia\"]','[\"otras\"]','dasd','2025-10-16',1,1,'dasd','asdas','asdas','980 000 00','dasda',1,1,1,1,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('6771bf7b-53ce-4f4b-abf7-e514ea2f40fb',NULL,NULL,'40833334','780','Carmen Rosa','Delgado Bedoya','F','1981-03-06','Arequipa','AREQUIPA',NULL,NULL,'O+','Soltero',NULL,NULL,NULL,'982536620',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('6e972d83-580c-486a-888f-6e31d847514c','/uploads/fotos/FOTO_PERFIL_6e972d83-580c-486a-888f-6e31d847514c.jpg',NULL,'12111222','HSM-12111222-A','ASDASD','DSAD',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-16 11:30:05',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-16',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('6f80be93-cfd9-4ae1-8d85-1bdfee466f62',NULL,NULL,'9667864','753','Jhony Nelson','Cutire Meza','M','1962-03-11','Arequipa','LIMA',NULL,NULL,NULL,'Divorciado','N09667864',NULL,'(054) 7814474','90286444/ 99404474',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('71b4ea37-6b87-4461-a669-3ab0d5fcd539','/uploads/fotos/FOTO_PERFIL_71b4ea37-6b87-4461-a669-3ab0d5fcd539.jpg',NULL,'44312312','HSM-44312312-A','ASDASDAS','ASDASD',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-17 13:32:28',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-17',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-17 13:32:28',NULL,'activo',NULL,0.00,NULL,NULL),('720c6744-e846-4a94-9d2d-c3076ebd25ec',NULL,NULL,'89995435','HSM-89995435-A','SUSPENDIDO','PRUEBA CARGADOR',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-24 02:48:22',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-24',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-24 02:48:22',NULL,'activo',NULL,0.00,NULL,NULL),('724efabb-5135-4c72-98ba-b90b9be5d958',NULL,NULL,'41189511','777','Carlo Francesco','Lujan Hurtado','M','1984-12-22','Arequipa','AREQUIPA',NULL,NULL,'B+','Soltero','H41189511',NULL,'(054) 283858',NULL,0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('727f7799-cb28-4cbf-9858-ee4d843f60e5',NULL,NULL,'78189086','1414','Gianella','Llosa','F','2000-12-14',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'987654321','987654321',0,NULL,0,'70561e18-a9d0-11f0-8610-010f4b4a9301','2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('7407265c-a3ee-4483-a99f-5e434d010290',NULL,NULL,'34543523','HSM-34543523-A','','',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-23 06:03:10',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-23',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-23 06:03:10',NULL,'activo',NULL,0.00,NULL,NULL),('7c204fde-f30a-445c-939b-2a088b14e6a9',NULL,NULL,'29278948','791','Rodolfo Rolando','Mayta Huanca','M','1968-10-20','Arequipa','AREQUIPA',NULL,NULL,'RH+','Soltero',NULL,NULL,'(054) 274668','9940254',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('868df85c-b603-43da-8ce6-20786fdfbb4a',NULL,NULL,'8719983','789','Susana Del Rosario','Chirinos Merino','F','1959-04-17','Lima','Lima',NULL,NULL,'O+','Casado',NULL,NULL,'204776','996499379',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('889f3d4c-675a-4cdc-a1ff-a3f349f4ea9e',NULL,NULL,'29645810','755','Wilfredo Roman','Midolo Ramos','M','1974-11-16','Arequipa','AREQUIPA',NULL,NULL,'O+','Casado','HA0003455','ONP',NULL,'958577677',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('90901de7-0348-4d34-8ff7-095ef1e232e6',NULL,NULL,'29536863','785','Marlon','Candia Huarachi','M','1969-01-28','Arequipa','AREQUIPA',NULL,NULL,NULL,'Soltero',NULL,NULL,NULL,'941466528',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('9297916f-ccd0-442a-a4f7-514780ed4b71','/uploads/fotos/FOTO_PERFIL_9297916f-ccd0-442a-a4f7-514780ed4b71.jpg',NULL,'53523423','HSM-53523423-A','ANTECEDENTE','PRUEBA BAUTIZO',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-23 05:39:14',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[\"bautizo\"]',NULL,0,'','','','[]','[]',NULL,'2025-10-23',0,0,NULL,'','','','',0,1,0,0,'HABILITADO',NULL,'2025-10-23 15:48:31',NULL,'activo',NULL,0.00,NULL,NULL),('9b4e893c-2c14-463c-a10b-53a2a4512552',NULL,NULL,'12121212','HSM-12121212-A','','',NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-13 17:21:46',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('9bb6991e-dd0b-46e9-a49a-5d3bfd457624',NULL,NULL,'43454543','HSM-43454543-A','','',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-23 04:09:21',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-23',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-23 04:09:21',NULL,'activo',NULL,0.00,NULL,NULL),('9bf8b400-53f3-49a6-a5dc-ed7eb79bf7d2',NULL,NULL,'29722788','797','Elsa Betty','Itucayasi Velasquez','F','1969-10-27','Arequipa',NULL,NULL,NULL,'O+','Soltero',NULL,NULL,'(054) 461842','9313277',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('9da952fd-e01c-4f5d-bd95-eef3ea8a1bd9',NULL,NULL,'4406609','783','Mario Jose','Quispe Viza','M','1964-05-04','Moquegua',NULL,NULL,NULL,NULL,'Soltero',NULL,'ONP',NULL,'953750036',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('9ee549e2-64e9-4be8-8606-24ebd5b75ab7',NULL,NULL,'12321311','HSM-12321311-A','','ASDSAD',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-17 09:55:30',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-17',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-17 11:01:28',NULL,'activo',NULL,0.00,NULL,NULL),('9f7e052d-26a3-4cf0-a294-f8f610c84ba0',NULL,NULL,'40771124','24','Juan Samuel','Beltran Gomez','M','2021-08-30',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('a31255c7-cf57-413f-aa98-a4e160b6ed91','/uploads/fotos_perfil/a31255c7-cf57-413f-aa98-a4e160b6ed91_1760117888934.jpg',NULL,'12093871','384','Juan','Rodriguez','M','2001-02-23',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,0,'70561e18-a9d0-11f0-8610-010f4b4a9301','2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('a7c294e0-330c-4c34-895d-119c5e72b049',NULL,NULL,'34234231','HSM-34234231-A','','',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-23 03:50:28',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-23',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-23 03:50:28',NULL,'activo',NULL,0.00,NULL,NULL),('a972399f-a4bd-468e-961d-9ae0b7e864b5',NULL,NULL,'29665632','786','Esteban Daniel','Quispe Obregon','M','1976-01-04','Arequipa','AREQUIPA',NULL,NULL,'O+','Casado',NULL,NULL,NULL,'958609967',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('a9a09611-f378-4b00-9ef8-873bd368e7d2',NULL,NULL,'34534234','HSM-34534234-A','PRUEBA HERMANO NIÑO','PREUB HERMANO ACTIVO',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-23 03:40:44',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-23',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-23 03:40:44',NULL,'activo',NULL,0.00,NULL,NULL),('aabca595-9d3c-4521-99b1-fb249247ab00',NULL,NULL,'29733905','781','Mario Carlo','Laines Morales','M','1977-03-03','Arequipa','AREQUIPA',NULL,NULL,'O+','Soltero','H29733905',NULL,'(054) 254305',NULL,0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('aad1c590-d517-4f9c-ad3c-24bcd49e461d',NULL,NULL,'12312111',NULL,'ASDASDASD','ASDASD',NULL,NULL,'asdsa',NULL,NULL,'SACHACA',NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,0,NULL,'2025-10-16 02:09:43',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('ab5a90a6-d6d5-47f8-8923-646b61003c14',NULL,NULL,'29676626','752','Lizbeth Margot','Ocharan Escobedo','F','1950-10-17','AREQUIPA','AREQUIPA',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'958878060',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('ae5a48f4-b94e-4deb-bf6e-6a1e5dc6e6c2',NULL,NULL,'55667788','TEST004','Ana María','Torres Vega','F',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'987654324',NULL,0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('ae6802df-d5e4-4981-991c-0c77fc00b77b',NULL,NULL,'22111111','HSM-22111111-A','','',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-16 11:20:03',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-16',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('b1635a12-c71b-47ad-9d86-6d47bbe42bbd',NULL,NULL,'4431042','787','Wilfredo Benito','Albarracin Montenegro','M','1971-08-23','Tacna','AREQUIPA',NULL,NULL,NULL,'Casado',NULL,NULL,'(054) 272276','959384724',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('b211be68-3bb5-46ad-b51a-3d9cacf2a68e',NULL,NULL,'23423432','HSM-23423432-A','','',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-23 03:11:46',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-23',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-23 03:11:46',NULL,'activo',NULL,0.00,NULL,NULL),('b369d099-6799-4d8b-bbd4-94be69dae026','/uploads/fotos/FOTO_PERFIL_b369d099-6799-4d8b-bbd4-94be69dae026.jpg',NULL,'12121215','HSM-12121215-A','','',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-16 11:03:21',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-16',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('b948555e-788b-4717-b424-436baebd16aa',NULL,NULL,'11232111','HSM-11232111-A','','',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-17 09:55:02',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-17',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-17 09:55:02',NULL,'activo',NULL,0.00,NULL,NULL),('bae59c09-7117-495b-a6c4-41f435c58a64',NULL,NULL,'29606350','779','Claudia Patricia','Rivera Chavez','F','1973-01-27','Arequipa','AREQUIPA',NULL,NULL,'O+','Soltero',NULL,NULL,'(054) 426800','948482169',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('c26a7b4a-ef5b-4060-adcc-b14d1736cfdf','/uploads/fotos/FOTO_PERFIL_c26a7b4a-ef5b-4060-adcc-b14d1736cfdf.jpg',NULL,'12312311','HSM-12312311-A','ASDAS','EDSAD',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-16 15:27:50',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-16',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('c49a0f13-c094-40e6-bffe-012f5d19156b',NULL,NULL,'29459634','754','Leoncio Fernando','Medina Pinto','M','1960-12-06','Arequipa','AREQUIPA',NULL,NULL,'O+',NULL,NULL,NULL,NULL,'959288259',0,NULL,0,'70561e18-a9d0-11f0-8610-010f4b4a9301','2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('d30b2de7-8edc-40ef-8574-0b254c016ac8',NULL,NULL,'34534423','HSM-34534423-A','PRUEBA HERMANO BANDA','PRUEBA HERMANO ACTIVO',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-22 18:34:56',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-22',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-22 18:34:56',NULL,'activo',NULL,0.00,NULL,NULL),('d7aa1762-a98f-44ca-a9c5-50623a255413',NULL,NULL,'12345678','4321','pepe','perez','M','2000-09-11',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'987654321','987654321',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('d8a08308-ea57-4763-824d-80858198680e',NULL,NULL,'48189086','666','Arturo','Ticona','M','1993-11-29',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'921326312','921326312',0,NULL,0,'70561e18-a9d0-11f0-8610-010f4b4a9301','2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('dbbee3a4-a043-4ed1-ba1e-58d0c549ea19',NULL,NULL,'34523422','HSM-34523422-A','CUADRILLA 2','PRUEBA 2 CARGADOR',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-24 03:20:43',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-24',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-24 03:20:43',NULL,'activo',NULL,0.00,NULL,NULL),('dc7544b3-eae4-4ad2-82ad-8414c3207984','/uploads/fotos/FOTO_PERFIL_dc7544b3-eae4-4ad2-82ad-8414c3207984.jpg',NULL,'31232132','HSM-31232132-A','DSAD','DASDAS',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-30 22:14:06',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-30',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-30 22:18:46',NULL,'activo',NULL,0.00,NULL,NULL),('e1677130-6878-4160-a381-7530aed58730',NULL,NULL,'23312312','HSM-23312312-A','','',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-23 04:14:00',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-23',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-23 04:14:00',NULL,'activo',NULL,0.00,NULL,NULL),('e8d2d27e-e938-4f41-bceb-1c54f25058d6',NULL,NULL,'29738863','799','Ingrid Rossana','Rodriguez Chokewanca','F','1978-08-13','PUNO','AREQUIPA',NULL,NULL,'B+','Soltero',NULL,NULL,'(054) 436620','930459887',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('ea0f8e19-9fc8-4440-9a44-d76162c22b2e','/uploads/fotos/FOTO_PERFIL_ea0f8e19-9fc8-4440-9a44-d76162c22b2e.jpg',NULL,'12121234','HSM-12121234-A','ASDSADAS','DSADAS',NULL,'2000-10-10','sadsa','Arequipa','Camaná','DSADSA','AB+','Soltero',NULL,NULL,'12 12 12','121 212 121',0,NULL,0,NULL,'2025-10-17 07:53:29',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'asd',NULL,NULL,NULL,NULL,'',2,'sdasd','Médico','asdsad',1,1,'asd',1,'asdsa','[\"bautizo\"]',NULL,1,'asda','asdasd','reservado','[\"formacion\"]','[\"otras\"]','dsad','2025-10-17',0,0,NULL,'sadsa','asdas','121 212 121','121adsad',1,0,0,0,'HABILITADO',NULL,'2025-10-17 07:53:29',NULL,'activo',NULL,0.00,NULL,NULL),('eb3b14e4-a3b1-4ece-9d13-d6103dc8ff3b',NULL,NULL,'24312312','HSM-24312312-A','DASDSA','SADAS',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-17 13:25:14',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-17',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-17 13:25:14',NULL,'activo',NULL,0.00,NULL,NULL),('ec2e29c4-3dee-4ddc-9272-b8ffebcbf802',NULL,NULL,'12121213',NULL,'','',NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,0,NULL,'2025-10-15 17:03:42',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('f1095405-aaac-4800-84cf-e478e94786e7',NULL,NULL,'11223344','TEST003','Carlos Alberto','Mendoza Silva','M',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'987654323',NULL,0,NULL,0,'7056462c-a9d0-11f0-8610-010f4b4a9301','2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('f481b355-49a2-4ef0-9321-5352a028549f',NULL,NULL,'67856877','HSM-67856877-A','HERMANO ASPIRANTE','HERMANO ACTIVO',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-22 18:25:54',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-22',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-22 18:25:54',NULL,'activo',NULL,0.00,NULL,NULL),('f5f30dc6-c0b7-11f0-ac12-4f6f3feeeedb',NULL,NULL,'87654231','HSM-87654321-A','Brisa','Corrales',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,0,NULL,'2025-11-13 17:41:18',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-11-13 17:41:18',NULL,'activo',NULL,0.00,NULL,'0142f3e0-1ec8-4092-af52-1e8e45b781fd'),('f6a72ef6-302f-4403-b5d8-cc41606eb162',NULL,NULL,'40705855','776','Alfredo Alejandro','Pinto Otazu','M','1980-04-10','Arequipa','AREQUIPA',NULL,NULL,'O+','Casado',NULL,NULL,NULL,NULL,0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('f9070ddf-81e0-4f1f-b2bf-be56dc3e25e4',NULL,NULL,'13214112','HSM-13214112-A','','',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-17 12:10:20',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-17',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-17 12:10:20',NULL,'activo',NULL,0.00,NULL,NULL),('fa532329-87a5-4305-931c-5d8e011ecff9',NULL,NULL,'42110834','796','Maria Cecilia','Benavides Carpio','F','1983-01-09','Arequipa','AREQUIPA',NULL,NULL,'O+','Soltero',NULL,NULL,'(054) 252565','9305291',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('fa929600-6f54-49a3-8a4d-529c135d1fb9',NULL,NULL,'29696432','784','Carmen Lourdes','Callo Colque','F','1964-06-15','Arequipa','AREQUIPA',NULL,NULL,'O+','Soltero',NULL,NULL,NULL,'965009720',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('fca5840b-601e-4a5a-adb6-ebd26668ea61',NULL,NULL,'29474450','792','Luis Guido','Cuno Gonzales','M','1965-12-13','Arequipa','AREQUIPA',NULL,NULL,NULL,'Soltero','H29474450',NULL,NULL,'910916178',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('fdf9b8df-9431-4fbf-9a95-f7aa744ca74c',NULL,NULL,'33333333','HSM-33333333-A','dsad','asdasdsa',NULL,'2000-12-12','America sda',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-14 22:01:57',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL),('ff4e2aa9-606b-4712-81d2-cb9ab37130c2',NULL,NULL,'23432432','HSM-23432432-A','','',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-23 04:20:50',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-23',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-23 04:20:50',NULL,'activo',NULL,0.00,NULL,NULL),('ffbdaa13-1334-4a76-aa22-55a81216c87a',NULL,NULL,'12121211',NULL,'','',NULL,NULL,'',NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,0,NULL,'2025-10-16 02:16:16',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44',NULL,'activo',NULL,0.00,NULL,NULL);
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
INSERT INTO `colegiado_documentos` VALUES ('0a40eef9-1e89-4d5b-8dd2-e2d34437cb7c','dbbee3a4-a043-4ed1-ba1e-58d0c549ea19','ficha_registro','FICHA_REGISTRO_0a40eef9-1e89-4d5b-8dd2-e2d34437cb7c.png','uploads/documentos/FICHA_REGISTRO_0a40eef9-1e89-4d5b-8dd2-e2d34437cb7c.png',590859,'image/png',0,'2025-10-24 03:20:43','2025-10-24 03:20:43','pendiente',NULL),('0ad17477-ef67-48d1-aca5-3a031756902b','9bb6991e-dd0b-46e9-a49a-5d3bfd457624','ficha_registro','FICHA_REGISTRO_0ad17477-ef67-48d1-aca5-3a031756902b.png','uploads/documentos/FICHA_REGISTRO_0ad17477-ef67-48d1-aca5-3a031756902b.png',918489,'image/png',0,'2025-10-23 04:09:21','2025-10-23 04:09:21','pendiente',NULL),('0bbbeea5-5506-4d2d-af7f-d66f360a39c0','0950c1a0-949a-4999-bd97-f4f8b2cfd792','antecedentes_penales','ANTEC_PENALES_0bbbeea5-5506-4d2d-af7f-d66f360a39c0.png','uploads/documentos/ANTEC_PENALES_0bbbeea5-5506-4d2d-af7f-d66f360a39c0.png',588905,'image/png',0,'2025-10-23 15:32:45','2025-10-23 15:32:45','pendiente',NULL),('11e31e94-63fe-4a04-a05b-31ea9b75f94f','e1677130-6878-4160-a381-7530aed58730','ficha_registro','FICHA_REGISTRO_11e31e94-63fe-4a04-a05b-31ea9b75f94f.png','uploads/documentos/FICHA_REGISTRO_11e31e94-63fe-4a04-a05b-31ea9b75f94f.png',272344,'image/png',0,'2025-10-23 04:14:00','2025-10-23 04:14:00','pendiente',NULL),('152d1e76-300f-4023-beb5-e741f48ca258','1e5e0e1e-4c7d-4b9d-8304-e063ca95be8d','ficha_registro','FICHA_REGISTRO_152d1e76-300f-4023-beb5-e741f48ca258.pdf','uploads/documentos/FICHA_REGISTRO_152d1e76-300f-4023-beb5-e741f48ca258.pdf',2112281,'application/pdf',0,'2025-11-18 21:16:28','2025-11-18 21:16:28','pendiente',NULL),('1cb6900c-5b09-471c-801a-4e906703b859','2dd2bfb5-079c-4841-8fe0-2ae433f3517c','ficha_registro','FICHA_REGISTRO_1cb6900c-5b09-471c-801a-4e906703b859.png','uploads/documentos/FICHA_REGISTRO_1cb6900c-5b09-471c-801a-4e906703b859.png',200285,'image/png',0,'2025-10-22 18:12:38','2025-10-22 18:12:38','pendiente',NULL),('1f2b763f-ce61-4c5c-b4b5-386c2a597808','350c68af-326d-42b4-a401-62db9d7034f9','ficha_registro','FICHA_REGISTRO_1f2b763f-ce61-4c5c-b4b5-386c2a597808.png','uploads/documentos/FICHA_REGISTRO_1f2b763f-ce61-4c5c-b4b5-386c2a597808.png',217596,'image/png',0,'2025-10-23 06:03:43','2025-10-23 06:03:43','pendiente',NULL),('290ba097-0116-44b0-af12-6dab9b6d1d6f','eb3b14e4-a3b1-4ece-9d13-d6103dc8ff3b','ficha_registro','FICHA_REGISTRO_290ba097-0116-44b0-af12-6dab9b6d1d6f.pdf','uploads/documentos/FICHA_REGISTRO_290ba097-0116-44b0-af12-6dab9b6d1d6f.pdf',414935,'application/pdf',0,'2025-10-17 13:25:14','2025-10-17 13:25:14','pendiente',NULL),('294c5f19-6bac-4170-b01b-db4552ee0258','fdf9b8df-9431-4fbf-9a95-f7aa744ca74c','bautizo','fotocheck_776 (3).png','uploads/documentos/294c5f19-6bac-4170-b01b-db4552ee0258_fotocheck_776 (3).png',75401,'image/png',0,'2025-10-14 22:01:57','2025-10-14 22:01:57','pendiente',NULL),('2a458d7c-5eed-41b2-b730-5a832845a0f5','b211be68-3bb5-46ad-b51a-3d9cacf2a68e','ficha_registro','FICHA_REGISTRO_2a458d7c-5eed-41b2-b730-5a832845a0f5.png','uploads/documentos/FICHA_REGISTRO_2a458d7c-5eed-41b2-b730-5a832845a0f5.png',234347,'image/png',0,'2025-10-23 03:11:46','2025-10-23 03:11:46','pendiente',NULL),('2fa1ac12-3371-48df-9cc7-9552c5bed12b','481d1bdc-c0b8-11f0-ac12-4f6f3feeeedb','antecedentes_penales','ANTEC_PENALES_2fa1ac12-3371-48df-9cc7-9552c5bed12b.pdf','uploads/documentos/ANTEC_PENALES_2fa1ac12-3371-48df-9cc7-9552c5bed12b.pdf',1266,'application/pdf',0,'2025-11-18 10:35:11','2025-11-18 10:35:11','pendiente',NULL),('30e2828d-03cd-4b7c-b303-4b8d94b517bc','c26a7b4a-ef5b-4060-adcc-b14d1736cfdf','ficha_registro','FICHA_REGISTRO_30e2828d-03cd-4b7c-b303-4b8d94b517bc.png','uploads/documentos/FICHA_REGISTRO_30e2828d-03cd-4b7c-b303-4b8d94b517bc.png',184257,'image/png',0,'2025-10-16 15:27:50','2025-10-16 15:27:50','pendiente',NULL),('31740818-8a55-49f7-a331-0e2b42d1dc69','720c6744-e846-4a94-9d2d-c3076ebd25ec','ficha_registro','FICHA_REGISTRO_31740818-8a55-49f7-a331-0e2b42d1dc69.png','uploads/documentos/FICHA_REGISTRO_31740818-8a55-49f7-a331-0e2b42d1dc69.png',590859,'image/png',0,'2025-10-24 02:48:22','2025-10-24 02:48:22','pendiente',NULL),('34a26678-454c-4eca-b072-1e2ce034aca5','9ee549e2-64e9-4be8-8606-24ebd5b75ab7','ficha_registro','FICHA_REGISTRO_34a26678-454c-4eca-b072-1e2ce034aca5.jpeg','uploads/documentos/FICHA_REGISTRO_34a26678-454c-4eca-b072-1e2ce034aca5.jpeg',185777,'image/jpeg',0,'2025-10-17 09:55:30','2025-10-17 09:55:30','pendiente',NULL),('34c528e9-5a5e-4590-8257-dc9fa79d0c9b','ae6802df-d5e4-4981-991c-0c77fc00b77b','ficha_registro','FICHA_REGISTRO_34c528e9-5a5e-4590-8257-dc9fa79d0c9b.png','uploads/documentos/FICHA_REGISTRO_34c528e9-5a5e-4590-8257-dc9fa79d0c9b.png',253597,'image/png',0,'2025-10-16 11:20:03','2025-10-16 11:20:03','pendiente',NULL),('38e24b93-036b-41fa-902c-aaf1bd53f32d','a7c294e0-330c-4c34-895d-119c5e72b049','ficha_registro','FICHA_REGISTRO_38e24b93-036b-41fa-902c-aaf1bd53f32d.png','uploads/documentos/FICHA_REGISTRO_38e24b93-036b-41fa-902c-aaf1bd53f32d.png',234347,'image/png',0,'2025-10-23 03:50:28','2025-10-23 03:50:28','pendiente',NULL),('39ab9f9f-14cd-461d-9ea0-d8adf09c0e16','59eed646-fd6d-4c8b-b8ab-ca16fadeb47f','ficha_registro','FICHA_REGISTRO_39ab9f9f-14cd-461d-9ea0-d8adf09c0e16.png','uploads/documentos/FICHA_REGISTRO_39ab9f9f-14cd-461d-9ea0-d8adf09c0e16.png',359639,'image/png',0,'2025-10-17 13:15:32','2025-10-17 13:15:32','pendiente',NULL),('3a3be80b-ced2-41ce-9a01-0d047ce8a8af','4b518159-3f22-4d73-8e29-3973e9285965','ficha_registro','FICHA_REGISTRO_3a3be80b-ced2-41ce-9a01-0d047ce8a8af.pdf','uploads/documentos/FICHA_REGISTRO_3a3be80b-ced2-41ce-9a01-0d047ce8a8af.pdf',786910,'application/pdf',0,'2025-10-17 13:58:25','2025-10-17 13:58:25','pendiente',NULL),('47d1886d-2206-4e41-9d40-6ee555ec2346','4e8bd871-0ba9-48b7-8a18-682a5a7c3cc5','ficha_registro','FICHA_REGISTRO_47d1886d-2206-4e41-9d40-6ee555ec2346.jpeg','uploads/documentos/FICHA_REGISTRO_47d1886d-2206-4e41-9d40-6ee555ec2346.jpeg',185777,'image/jpeg',0,'2025-10-17 09:35:37','2025-10-17 09:35:37','pendiente',NULL),('4808e5e4-b4a6-4e63-9da0-d0b6bd156a7a','fdf9b8df-9431-4fbf-9a95-f7aa744ca74c','primera_comunion','qr_12121212.png','uploads/documentos/4808e5e4-b4a6-4e63-9da0-d0b6bd156a7a_qr_12121212.png',2444,'image/png',0,'2025-10-14 22:01:57','2025-10-14 22:01:57','pendiente',NULL),('4850cad7-1c2a-4222-affb-3ef30fec33ce','26ce5c28-dee2-474c-9477-425dd763fb57','ficha_registro','FICHA_REGISTRO_4850cad7-1c2a-4222-affb-3ef30fec33ce.png','uploads/documentos/FICHA_REGISTRO_4850cad7-1c2a-4222-affb-3ef30fec33ce.png',234347,'image/png',0,'2025-10-23 06:02:29','2025-10-23 06:02:29','pendiente',NULL),('532b9483-c6e4-415f-a5f6-ee4f42996b04','a9a09611-f378-4b00-9ef8-873bd368e7d2','ficha_registro','FICHA_REGISTRO_532b9483-c6e4-415f-a5f6-ee4f42996b04.png','uploads/documentos/FICHA_REGISTRO_532b9483-c6e4-415f-a5f6-ee4f42996b04.png',918489,'image/png',0,'2025-10-23 03:40:44','2025-10-23 03:40:44','pendiente',NULL),('57a1d916-fcd1-4996-ac52-fb1ac9eb67e2','3fba36e2-1752-4d74-bbdb-497a95a4141f','antecedentes_judiciales','Captura de pantalla 2025-09-14 a la(s) 1.25.19 p. m..png','uploads/documentos/57a1d916-fcd1-4996-ac52-fb1ac9eb67e2_Captura de pantalla 2025-09-14 a la(s) 1.25.19 p. m..png',276277,'image/png',0,'2025-10-16 10:34:53','2025-10-16 10:34:53','pendiente',NULL),('58825392-8738-4db8-b5b5-e7b5d1136b93','a31255c7-cf57-413f-aa98-a4e160b6ed91','penales','test_upload.txt','uploads/documentos/58825392-8738-4db8-b5b5-e7b5d1136b93_test_upload.txt',18,'text/plain',0,'2025-10-14 12:07:01','2025-10-14 12:07:01','pendiente',NULL),('58c65e71-9b54-4d1c-b261-36ca61edc7a1','f481b355-49a2-4ef0-9321-5352a028549f','ficha_registro','FICHA_REGISTRO_58c65e71-9b54-4d1c-b261-36ca61edc7a1.png','uploads/documentos/FICHA_REGISTRO_58c65e71-9b54-4d1c-b261-36ca61edc7a1.png',918489,'image/png',0,'2025-10-22 18:25:54','2025-10-22 18:25:54','pendiente',NULL),('5b724fc2-f7bd-445e-9628-7e45d36e3f29','ec2e29c4-3dee-4ddc-9272-b8ffebcbf802','bautizo','Captura de pantalla 2025-10-15 a la(s) 11.26.34 a. m..png','uploads/documentos/5b724fc2-f7bd-445e-9628-7e45d36e3f29_Captura de pantalla 2025-10-15 a la(s) 11.26.34 a. m..png',203017,'image/png',0,'2025-10-15 17:03:42','2025-10-15 17:03:42','pendiente',NULL),('645f36f8-4181-4ba2-9322-6225f5d925b9','481d1bdc-c0b8-11f0-ac12-4f6f3feeeedb','antecedentes_judiciales','ANTEC_JUDICIALES_645f36f8-4181-4ba2-9322-6225f5d925b9.pdf','uploads/documentos/ANTEC_JUDICIALES_645f36f8-4181-4ba2-9322-6225f5d925b9.pdf',452333,'application/pdf',0,'2025-11-18 15:29:07','2025-11-18 15:29:07','pendiente',NULL),('6d5b6d8f-f885-44b0-bf6e-791b02e78457','61307705-a882-449f-bc9c-642bb9cb53ba','antecedentes_penales','Captura de pantalla 2025-10-15 a la(s) 11.15.56 a. m..png','uploads/documentos/6d5b6d8f-f885-44b0-bf6e-791b02e78457_Captura de pantalla 2025-10-15 a la(s) 11.15.56 a. m..png',347679,'image/png',0,'2025-10-15 19:12:03','2025-10-15 19:12:03','pendiente',NULL),('6f0eaed5-92d2-4615-b1d9-1e094bcccf97','66cc4244-eb6d-4333-b282-66e5d2c528ca','confirmacion','jtaer-18-00088.pdf','uploads/documentos/6f0eaed5-92d2-4615-b1d9-1e094bcccf97_jtaer-18-00088.pdf',1972637,'application/pdf',0,'2025-10-16 04:18:05','2025-10-16 04:18:05','pendiente',NULL),('717f897d-0b36-42f9-b96d-9afc907f5233','61307705-a882-449f-bc9c-642bb9cb53ba','bautizo','Captura de pantalla 2025-10-15 a la(s) 9.40.26 a. m..png','uploads/documentos/717f897d-0b36-42f9-b96d-9afc907f5233_Captura de pantalla 2025-10-15 a la(s) 9.40.26 a. m..png',175561,'image/png',0,'2025-10-15 19:12:03','2025-10-15 19:12:03','pendiente',NULL),('7505c5e7-33f2-4506-9ce9-88b6bfa896eb','481d1bdc-c0b8-11f0-ac12-4f6f3feeeedb','bautizo','BAUTIZO_7505c5e7-33f2-4506-9ce9-88b6bfa896eb.pdf','uploads/documentos/BAUTIZO_7505c5e7-33f2-4506-9ce9-88b6bfa896eb.pdf',2112281,'application/pdf',0,'2025-11-18 10:35:11','2025-11-18 10:35:11','pendiente',NULL),('7891e73b-8095-48fe-b09d-0d7eeeea072f','71b4ea37-6b87-4461-a669-3ab0d5fcd539','ficha_registro','FICHA_REGISTRO_7891e73b-8095-48fe-b09d-0d7eeeea072f.jpeg','uploads/documentos/FICHA_REGISTRO_7891e73b-8095-48fe-b09d-0d7eeeea072f.jpeg',185777,'image/jpeg',0,'2025-10-17 13:32:28','2025-10-17 13:32:28','pendiente',NULL),('7a250cbf-0969-48c6-822a-4b2cf84b3f62','9297916f-ccd0-442a-a4f7-514780ed4b71','bautizo','BAUTIZO_7a250cbf-0969-48c6-822a-4b2cf84b3f62.png','uploads/documentos/BAUTIZO_7a250cbf-0969-48c6-822a-4b2cf84b3f62.png',234347,'image/png',0,'2025-10-23 05:39:14','2025-10-23 05:39:14','pendiente',NULL),('845fe3da-9aba-4e6e-b746-fb0dac2ff4c3','ff4e2aa9-606b-4712-81d2-cb9ab37130c2','ficha_registro','FICHA_REGISTRO_845fe3da-9aba-4e6e-b746-fb0dac2ff4c3.png','uploads/documentos/FICHA_REGISTRO_845fe3da-9aba-4e6e-b746-fb0dac2ff4c3.png',203861,'image/png',0,'2025-10-23 04:20:50','2025-10-23 04:20:50','pendiente',NULL),('8468139e-d264-4625-96d8-45864304fb34','66cc4244-eb6d-4333-b282-66e5d2c528ca','bautizo','ohanian1990.pdf','uploads/documentos/8468139e-d264-4625-96d8-45864304fb34_ohanian1990.pdf',2112281,'application/pdf',0,'2025-10-16 04:18:05','2025-10-16 04:18:05','pendiente',NULL),('870f7e21-8b19-40d5-ad04-05f81f1c328d','f9070ddf-81e0-4f1f-b2bf-be56dc3e25e4','ficha_registro','FICHA_REGISTRO_870f7e21-8b19-40d5-ad04-05f81f1c328d.pdf','uploads/documentos/FICHA_REGISTRO_870f7e21-8b19-40d5-ad04-05f81f1c328d.pdf',414935,'application/pdf',0,'2025-10-17 12:10:20','2025-10-17 12:10:20','pendiente',NULL),('8ffe31fd-4fd2-4aa4-b578-b7e07fd68e6e','481d1bdc-c0b8-11f0-ac12-4f6f3feeeedb','ficha_registro','FICHA_REGISTRO_8ffe31fd-4fd2-4aa4-b578-b7e07fd68e6e.pdf','uploads/documentos/FICHA_REGISTRO_8ffe31fd-4fd2-4aa4-b578-b7e07fd68e6e.pdf',3940690,'application/pdf',0,'2025-11-18 10:32:37','2025-11-18 10:32:37','pendiente',NULL),('92f1c28b-dc36-4a3b-8505-6df60eaaee10','09dbc2e8-08cb-419c-895e-ed4834c55300','ficha_registro','FICHA_REGISTRO_92f1c28b-dc36-4a3b-8505-6df60eaaee10.png','uploads/documentos/FICHA_REGISTRO_92f1c28b-dc36-4a3b-8505-6df60eaaee10.png',272344,'image/png',0,'2025-10-23 03:47:01','2025-10-23 03:47:01','pendiente',NULL),('94d19467-0c6f-4762-a499-1eeaa110fb8b','ea0f8e19-9fc8-4440-9a44-d76162c22b2e','ficha_registro','FICHA_REGISTRO_94d19467-0c6f-4762-a499-1eeaa110fb8b.png','uploads/documentos/FICHA_REGISTRO_94d19467-0c6f-4762-a499-1eeaa110fb8b.png',144878,'image/png',0,'2025-10-17 07:53:29','2025-10-17 07:53:29','pendiente',NULL),('95c6a3c6-0d0b-47df-9901-725cd79adb9e','474cd66f-5314-415f-a136-23cd9cd02a59','ficha_registro','FICHA_REGISTRO_95c6a3c6-0d0b-47df-9901-725cd79adb9e.pdf','uploads/documentos/FICHA_REGISTRO_95c6a3c6-0d0b-47df-9901-725cd79adb9e.pdf',414935,'application/pdf',0,'2025-10-17 09:55:55','2025-10-17 09:55:55','pendiente',NULL),('97371a33-6d22-434c-893d-f84f169fafcf','d30b2de7-8edc-40ef-8574-0b254c016ac8','ficha_registro','FICHA_REGISTRO_97371a33-6d22-434c-893d-f84f169fafcf.png','uploads/documentos/FICHA_REGISTRO_97371a33-6d22-434c-893d-f84f169fafcf.png',588905,'image/png',0,'2025-10-22 18:34:56','2025-10-22 18:34:56','pendiente',NULL),('9744d2ad-225a-410f-bb7b-2aa88b636faf','ea0f8e19-9fc8-4440-9a44-d76162c22b2e','antecedentes_penales','ANTEC_PENALES_9744d2ad-225a-410f-bb7b-2aa88b636faf.png','uploads/documentos/ANTEC_PENALES_9744d2ad-225a-410f-bb7b-2aa88b636faf.png',130240,'image/png',0,'2025-10-17 07:53:29','2025-10-17 07:53:29','pendiente',NULL),('981e8e4b-fcbd-479c-a1aa-c20a8d54417e','0950c1a0-949a-4999-bd97-f4f8b2cfd792','bautizo','BAUTIZO_981e8e4b-fcbd-479c-a1aa-c20a8d54417e.png','uploads/documentos/BAUTIZO_981e8e4b-fcbd-479c-a1aa-c20a8d54417e.png',203017,'image/png',0,'2025-10-23 15:32:45','2025-10-23 15:32:45','pendiente',NULL),('9c236f6d-abc5-4d6a-9e08-97f9a5f0c7de','b369d099-6799-4d8b-bbd4-94be69dae026','ficha_registro','FICHA_REGISTRO_9c236f6d-abc5-4d6a-9e08-97f9a5f0c7de.png','uploads/documentos/FICHA_REGISTRO_9c236f6d-abc5-4d6a-9e08-97f9a5f0c7de.png',184257,'image/png',0,'2025-10-16 11:03:21','2025-10-16 11:03:21','pendiente',NULL),('9d52d795-159f-4536-8277-0c675c2562a3','61307705-a882-449f-bc9c-642bb9cb53ba','qr','qr_11111111.png','uploads/documentos/9d52d795-159f-4536-8277-0c675c2562a3_qr_11111111.png',2447,'image/png',0,'2025-10-15 19:12:31','2025-10-15 19:12:31','pendiente',NULL),('abe4b91c-a4ba-439f-a4b7-89f06342e2ce','481d1bdc-c0b8-11f0-ac12-4f6f3feeeedb','primera_comunion','COMUNION_abe4b91c-a4ba-439f-a4b7-89f06342e2ce.pdf','uploads/documentos/COMUNION_abe4b91c-a4ba-439f-a4b7-89f06342e2ce.pdf',1329825,'application/pdf',0,'2025-11-18 15:29:08','2025-11-18 15:29:08','pendiente',NULL),('acc733ed-3e68-48d1-9575-3f2149adc3b1','66cc4244-eb6d-4333-b282-66e5d2c528ca','antecedentes_penales','ohanian1990.pdf','uploads/documentos/acc733ed-3e68-48d1-9575-3f2149adc3b1_ohanian1990.pdf',2112281,'application/pdf',0,'2025-10-16 04:18:05','2025-10-16 04:18:05','pendiente',NULL),('ae4672fb-1698-44c9-b3a6-175f84694e1c','64880074-52b4-4a0b-9226-9bdba3a6a16e','antecedentes_penales','ANTEC_PENALES_ae4672fb-1698-44c9-b3a6-175f84694e1c.pdf','uploads/documentos/ANTEC_PENALES_ae4672fb-1698-44c9-b3a6-175f84694e1c.pdf',1972637,'application/pdf',0,'2025-10-17 13:17:15','2025-10-17 13:17:15','pendiente',NULL),('b1da3034-52d3-480a-ab44-a308346e840e','5b797398-40e5-44ba-bc03-e9788771fc2a','ficha_registro','FICHA_REGISTRO_b1da3034-52d3-480a-ab44-a308346e840e.png','uploads/documentos/FICHA_REGISTRO_b1da3034-52d3-480a-ab44-a308346e840e.png',234347,'image/png',0,'2025-10-23 04:22:05','2025-10-23 04:22:05','pendiente',NULL),('b4be1f7e-06c2-49e2-9d61-75c422c1cecf','46ddc479-1749-47c3-98fc-9b0a8fa35ec0','antecedentes_penales','ANTEC_PENALES_b4be1f7e-06c2-49e2-9d61-75c422c1cecf.pdf','uploads/documentos/ANTEC_PENALES_b4be1f7e-06c2-49e2-9d61-75c422c1cecf.pdf',414935,'application/pdf',0,'2025-10-17 11:03:21','2025-10-17 11:03:21','pendiente',NULL),('bb11ef7d-1e68-43e8-a361-b6ee6a648a6b','380a75a5-6d38-4e5a-bc7c-7970dd511a2a','ficha_registro','FICHA_REGISTRO_bb11ef7d-1e68-43e8-a361-b6ee6a648a6b.png','uploads/documentos/FICHA_REGISTRO_bb11ef7d-1e68-43e8-a361-b6ee6a648a6b.png',234347,'image/png',0,'2025-10-23 04:10:55','2025-10-23 04:10:55','pendiente',NULL),('bd633b7a-86c0-42b1-a06e-cf7f7cded4d1','0950c1a0-949a-4999-bd97-f4f8b2cfd792','ficha_registro','FICHA_REGISTRO_bd633b7a-86c0-42b1-a06e-cf7f7cded4d1.png','uploads/documentos/FICHA_REGISTRO_bd633b7a-86c0-42b1-a06e-cf7f7cded4d1.png',573000,'image/png',0,'2025-10-23 15:32:45','2025-10-23 15:32:45','pendiente',NULL),('c053621b-0067-42e9-9bbd-49977bddb75d','46ddc479-1749-47c3-98fc-9b0a8fa35ec0','ficha_registro','FICHA_REGISTRO_c053621b-0067-42e9-9bbd-49977bddb75d.jpeg','uploads/documentos/FICHA_REGISTRO_c053621b-0067-42e9-9bbd-49977bddb75d.jpeg',185777,'image/jpeg',0,'2025-10-17 11:03:21','2025-10-17 11:03:21','pendiente',NULL),('c0d20635-b4a8-4ebb-b0c3-ee283a7e6fb2','ec2e29c4-3dee-4ddc-9272-b8ffebcbf802','antecedentes_penales','Captura de pantalla 2025-10-15 a la(s) 9.22.17 a. m..png','uploads/documentos/c0d20635-b4a8-4ebb-b0c3-ee283a7e6fb2_Captura de pantalla 2025-10-15 a la(s) 9.22.17 a. m..png',126667,'image/png',0,'2025-10-15 17:03:42','2025-10-15 17:03:42','pendiente',NULL),('c18c85a2-a0ca-493a-a018-19aa9d0b7428','dc7544b3-eae4-4ad2-82ad-8414c3207984','ficha_registro','FICHA_REGISTRO_c18c85a2-a0ca-493a-a018-19aa9d0b7428.png','uploads/documentos/FICHA_REGISTRO_c18c85a2-a0ca-493a-a018-19aa9d0b7428.png',1975688,'image/png',0,'2025-10-30 22:14:06','2025-10-30 22:14:06','pendiente',NULL),('c356e81e-1051-4736-9408-59da4d689f19','aad1c590-d517-4f9c-ad3c-24bcd49e461d','bautizo','wiedmann2020.pdf','uploads/documentos/c356e81e-1051-4736-9408-59da4d689f19_wiedmann2020.pdf',414935,'application/pdf',0,'2025-10-16 02:09:43','2025-10-16 02:09:43','pendiente',NULL),('c432a9a7-82fa-4411-adc2-3b35db3594e4','ea0f8e19-9fc8-4440-9a44-d76162c22b2e','qr','qr_12121234.png','uploads/documentos/c432a9a7-82fa-4411-adc2-3b35db3594e4_qr_12121234.png',2463,'image/png',0,'2025-10-17 09:04:43','2025-10-17 09:04:43','pendiente',NULL),('c7cf1a40-55ef-4b19-bcb0-02368d91e22f','7407265c-a3ee-4483-a99f-5e434d010290','ficha_registro','FICHA_REGISTRO_c7cf1a40-55ef-4b19-bcb0-02368d91e22f.png','uploads/documentos/FICHA_REGISTRO_c7cf1a40-55ef-4b19-bcb0-02368d91e22f.png',536301,'image/png',0,'2025-10-23 06:03:10','2025-10-23 06:03:10','pendiente',NULL),('ce5a59f7-ada1-43ba-882c-ad91904da0b8','66cc4244-eb6d-4333-b282-66e5d2c528ca','antecedentes_judiciales','WhatsApp Image 2025-10-10 at 4.17.33 PM.jpeg','uploads/documentos/ce5a59f7-ada1-43ba-882c-ad91904da0b8_WhatsApp Image 2025-10-10 at 4.17.33 PM.jpeg',60406,'image/jpeg',0,'2025-10-16 04:18:05','2025-10-16 04:18:05','pendiente',NULL),('d1afd0d2-ea39-489d-b71a-5e9450321d31','9297916f-ccd0-442a-a4f7-514780ed4b71','antecedentes_judiciales','ANTEC_JUDICIALES_d1afd0d2-ea39-489d-b71a-5e9450321d31.png','uploads/documentos/ANTEC_JUDICIALES_d1afd0d2-ea39-489d-b71a-5e9450321d31.png',620193,'image/png',0,'2025-10-23 05:39:14','2025-10-23 05:39:14','pendiente',NULL),('d2eeb0c5-2e04-493b-bb10-ea3a06e5ffbb','66cc4244-eb6d-4333-b282-66e5d2c528ca','antecedentes_policiales','WhatsApp Image 2025-10-10 at 4.17.33 PM.jpeg','uploads/documentos/d2eeb0c5-2e04-493b-bb10-ea3a06e5ffbb_WhatsApp Image 2025-10-10 at 4.17.33 PM.jpeg',60406,'image/jpeg',0,'2025-10-16 04:18:05','2025-10-16 04:18:05','pendiente',NULL),('d33ee4ef-52a9-4fdc-ac86-5fc0a7a01b2d','64880074-52b4-4a0b-9226-9bdba3a6a16e','ficha_registro','FICHA_REGISTRO_d33ee4ef-52a9-4fdc-ac86-5fc0a7a01b2d.pdf','uploads/documentos/FICHA_REGISTRO_d33ee4ef-52a9-4fdc-ac86-5fc0a7a01b2d.pdf',1972637,'application/pdf',0,'2025-10-17 13:17:15','2025-10-17 13:17:15','pendiente',NULL),('d3949137-363f-434f-939a-2bef7353fae3','16165fc4-7d44-4e7b-8de2-aa5d39b7a90c','ficha_registro','FICHA_REGISTRO_d3949137-363f-434f-939a-2bef7353fae3.png','uploads/documentos/FICHA_REGISTRO_d3949137-363f-434f-939a-2bef7353fae3.png',429736,'image/png',0,'2025-10-16 11:19:21','2025-10-16 11:19:21','pendiente',NULL),('d87b1055-64e8-49f0-b235-389c2acadd13','0d480b7f-6509-4189-bb6f-4bf47063d26c','antecedentes_penales','Captura de pantalla 2025-10-14 a la(s) 11.51.52 p. m..png','uploads/documentos/d87b1055-64e8-49f0-b235-389c2acadd13_Captura de pantalla 2025-10-14 a la(s) 11.51.52 p. m..png',222686,'image/png',0,'2025-10-15 17:13:11','2025-10-15 17:13:11','pendiente',NULL),('d8e01684-ee90-4945-8d12-a282969494bb','a31255c7-cf57-413f-aa98-a4e160b6ed91','qr','test_upload.txt','uploads/documentos/d8e01684-ee90-4945-8d12-a282969494bb_test_upload.txt',18,'text/plain',0,'2025-10-14 12:12:58','2025-10-14 12:12:58','pendiente',NULL),('d930bd76-0814-4c2e-8a88-ba305af6f9fa','9297916f-ccd0-442a-a4f7-514780ed4b71','ficha_registro','FICHA_REGISTRO_d930bd76-0814-4c2e-8a88-ba305af6f9fa.png','uploads/documentos/FICHA_REGISTRO_d930bd76-0814-4c2e-8a88-ba305af6f9fa.png',255544,'image/png',0,'2025-10-23 05:39:15','2025-10-23 05:39:15','pendiente',NULL),('de84cbe2-0afb-4a8f-9664-3928a9f49752','b948555e-788b-4717-b424-436baebd16aa','ficha_registro','FICHA_REGISTRO_de84cbe2-0afb-4a8f-9664-3928a9f49752.pdf','uploads/documentos/FICHA_REGISTRO_de84cbe2-0afb-4a8f-9664-3928a9f49752.pdf',1972637,'application/pdf',0,'2025-10-17 09:55:02','2025-10-17 09:55:02','pendiente',NULL),('df39c88c-4722-43a3-b95b-9701037384cf','6e972d83-580c-486a-888f-6e31d847514c','ficha_registro','FICHA_REGISTRO_df39c88c-4722-43a3-b95b-9701037384cf.png','uploads/documentos/FICHA_REGISTRO_df39c88c-4722-43a3-b95b-9701037384cf.png',276277,'image/png',0,'2025-10-16 11:30:05','2025-10-16 11:30:05','pendiente',NULL),('df8a5b19-0a6f-4e5f-b865-1ca3d8357575','ea0f8e19-9fc8-4440-9a44-d76162c22b2e','bautizo','BAUTIZO_df8a5b19-0a6f-4e5f-b865-1ca3d8357575.png','uploads/documentos/BAUTIZO_df8a5b19-0a6f-4e5f-b865-1ca3d8357575.png',130240,'image/png',0,'2025-10-17 07:53:29','2025-10-17 07:53:29','pendiente',NULL),('e45e7bd7-5d0e-47cd-b270-0556cef0e51f','aad1c590-d517-4f9c-ad3c-24bcd49e461d','antecedentes_policiales','scan.pdf','uploads/documentos/e45e7bd7-5d0e-47cd-b270-0556cef0e51f_scan.pdf',8759291,'application/pdf',0,'2025-10-16 02:09:43','2025-10-16 02:09:43','pendiente',NULL),('f3ea59d2-e50c-4249-a565-6bc7e2e4107d','fdf9b8df-9431-4fbf-9a95-f7aa744ca74c','antecedentes_penales','WhatsApp Image 2025-10-10 at 4.17.33 PM.jpeg','uploads/documentos/f3ea59d2-e50c-4249-a565-6bc7e2e4107d_WhatsApp Image 2025-10-10 at 4.17.33 PM.jpeg',60406,'image/jpeg',0,'2025-10-14 22:01:57','2025-10-14 22:01:57','pendiente',NULL),('fe91c5f1-8738-472f-8c4b-d6086e080c63','66cc4244-eb6d-4333-b282-66e5d2c528ca','primera_comunion','HSMA - CONTRATO DE DESARROLLO DE SISTEMA ADMINISTRATIVO.pdf','uploads/documentos/fe91c5f1-8738-472f-8c4b-d6086e080c63_HSMA - CONTRATO DE DESARROLLO DE SISTEMA ADMINISTRATIVO.pdf',1164174,'application/pdf',0,'2025-10-16 04:18:05','2025-10-16 04:18:05','pendiente',NULL);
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
INSERT INTO `colegiado_estado` VALUES ('1e5e0e1e-4c7d-4b9d-8304-e063ca95be8d','2025-09-12','2021-05-27','793','1',0,0,0,0,0,'2025-09-12 22:18:52'),('215e4136-7acb-443d-bce5-98a517b27a56','2025-09-12','2021-05-27','778','1',0,0,0,0,0,'2025-09-12 22:14:51'),('240d7b1b-992d-4163-8509-070ef7a32ca9','2025-09-12','2021-05-27','790','1',0,0,0,0,0,'2025-09-12 22:15:26'),('281634e9-f9f1-404e-84b9-68a24cc207b7','2025-09-15','2025-09-15','444','1',0,0,0,0,0,'2025-09-15 21:38:13'),('295b0330-a642-4827-a097-a76e663d1cc3','2025-09-12','2021-05-27','21','1',0,0,0,0,0,'2025-09-12 21:57:39'),('2a237112-bb09-4415-a280-ab06c7b707cf','2025-09-12','2021-05-27','794','1',0,0,0,0,0,'2025-09-12 22:18:52'),('2ade226f-131e-401c-b5d1-6daafc19b9ac','2025-09-12','2021-05-27','798','1',0,0,0,0,0,'2025-09-12 22:18:52'),('317144e5-b3ba-45bf-b442-87fc497b6824','2025-09-12','2021-05-27','788','1',0,0,0,0,0,'2025-09-12 22:14:51'),('3b74f6fb-34a0-426b-8fb5-0be9891eacec','2025-09-12','2021-05-27','795','1',0,0,0,0,0,'2025-09-12 22:18:52'),('428105db-3d2b-49fd-ae13-b50e4b20cd92','2025-09-12','2021-05-27','782','1',0,0,0,0,0,'2025-09-12 22:14:51'),('6771bf7b-53ce-4f4b-abf7-e514ea2f40fb','2025-09-12','2021-05-27','780','1',0,0,0,0,0,'2025-09-12 22:14:51'),('6f80be93-cfd9-4ae1-8d85-1bdfee466f62','2025-09-12','2021-05-27','753','1',0,0,0,0,0,'2025-09-12 22:00:32'),('724efabb-5135-4c72-98ba-b90b9be5d958','2025-09-12','2021-05-27','777','1',0,0,0,0,0,'2025-09-12 22:12:16'),('727f7799-cb28-4cbf-9858-ee4d843f60e5','2025-09-16','2025-09-16','1414','1',0,0,0,0,0,'2025-09-16 18:28:23'),('7c204fde-f30a-445c-939b-2a088b14e6a9','2025-09-12','2021-05-27','791','1',0,0,0,0,0,'2025-09-12 22:18:26'),('868df85c-b603-43da-8ce6-20786fdfbb4a','2025-09-12','2021-05-27','789','1',0,0,0,0,0,'2025-09-12 22:14:51'),('889f3d4c-675a-4cdc-a1ff-a3f349f4ea9e','2025-09-12','2021-05-27','755','1',0,0,0,0,0,'2025-09-12 22:03:49'),('90901de7-0348-4d34-8ff7-095ef1e232e6','2025-09-12','2021-05-27','785','1',0,0,0,0,0,'2025-09-12 22:14:51'),('9bf8b400-53f3-49a6-a5dc-ed7eb79bf7d2','2025-09-12','2021-05-27','797','1',0,0,0,0,0,'2025-09-12 22:18:52'),('9da952fd-e01c-4f5d-bd95-eef3ea8a1bd9','2025-09-12','2021-05-27','783','1',0,0,0,0,0,'2025-09-12 22:14:51'),('9f7e052d-26a3-4cf0-a294-f8f610c84ba0','2025-09-12','2021-05-27','24','1',0,0,0,0,0,'2025-09-12 21:57:39'),('a31255c7-cf57-413f-aa98-a4e160b6ed91','2025-10-10','2025-10-10','384','1',0,0,0,0,0,'2025-10-10 12:38:08'),('a972399f-a4bd-468e-961d-9ae0b7e864b5','2025-09-12','2021-05-27','786','1',0,0,0,0,0,'2025-09-12 22:14:51'),('aabca595-9d3c-4521-99b1-fb249247ab00','2025-09-12','2021-05-27','781','1',0,0,0,0,0,'2025-09-12 22:14:51'),('ab5a90a6-d6d5-47f8-8923-646b61003c14','2025-09-12','2021-05-27','752','1',0,0,0,0,0,'2025-09-12 21:57:39'),('ae5a48f4-b94e-4deb-bf6e-6a1e5dc6e6c2','2025-10-02','2025-10-02','TEST004','1',0,0,0,0,0,'2025-10-02 10:45:13'),('b1635a12-c71b-47ad-9d86-6d47bbe42bbd','2025-09-12','2021-05-27','787','1',0,0,0,0,0,'2025-09-12 22:14:51'),('bae59c09-7117-495b-a6c4-41f435c58a64','2025-09-12','2021-05-27','779','1',0,0,0,0,0,'2025-09-12 22:14:51'),('c49a0f13-c094-40e6-bffe-012f5d19156b','2025-09-12','2021-05-27','754','1',1,0,0,0,0,'2025-09-12 22:00:32'),('d7aa1762-a98f-44ca-a9c5-50623a255413','2025-09-11','2025-09-11','4321','1',0,0,0,0,0,'2025-09-11 16:59:37'),('d8a08308-ea57-4763-824d-80858198680e','2025-09-15','2025-09-15','666','1',0,0,0,0,0,'2025-09-15 21:09:00'),('e8d2d27e-e938-4f41-bceb-1c54f25058d6','2025-09-12','2021-05-27','799','1',0,0,0,0,0,'2025-09-12 22:20:37'),('f6a72ef6-302f-4403-b5d8-cc41606eb162','2025-09-12','2021-05-27','776','1',0,0,0,0,0,'2025-09-12 22:06:41'),('fa532329-87a5-4305-931c-5d8e011ecff9','2025-09-12','2021-05-27','796','1',0,0,0,0,0,'2025-09-12 22:18:52'),('fa929600-6f54-49a3-8a4d-529c135d1fb9','2025-09-12','2021-05-27','784','1',0,0,0,0,0,'2025-09-12 22:14:51'),('fca5840b-601e-4a5a-adb6-ebd26668ea61','2025-09-12','2021-05-27','792','1',0,0,0,0,0,'2025-09-12 22:18:52');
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
INSERT INTO `colegiado_estados` VALUES ('a164c554-a9d0-11f0-8610-010f4b4a9301','1e5e0e1e-4c7d-4b9d-8304-e063ca95be8d','705647b2-a9d0-11f0-8610-010f4b4a9301','2024-06-15',NULL,'Inactividad prolongada',NULL,NULL,NULL,'2025-10-15 14:09:57','2025-10-15 14:09:57'),('a164cc16-a9d0-11f0-8610-010f4b4a9301','215e4136-7acb-443d-bce5-98a517b27a56','7056471c-a9d0-11f0-8610-010f4b4a9301','2024-12-01',NULL,'Cambio de residencia a otra ciudad',NULL,NULL,NULL,'2025-10-15 14:09:57','2025-10-15 14:09:57'),('a164cf04-a9d0-11f0-8610-010f4b4a9301','281634e9-f9f1-404e-84b9-68a24cc207b7','7056462c-a9d0-11f0-8610-010f4b4a9301','2025-09-20',NULL,'Falta de pago de cuotas',NULL,NULL,NULL,'2025-10-15 14:09:57','2025-10-15 14:09:57'),('a164d620-a9d0-11f0-8610-010f4b4a9301','727f7799-cb28-4cbf-9858-ee4d843f60e5','70561e18-a9d0-11f0-8610-010f4b4a9301','2025-09-16',NULL,'Hermana activa',NULL,NULL,NULL,'2025-10-15 14:09:57','2025-10-15 14:09:57'),('a164d954-a9d0-11f0-8610-010f4b4a9301','a31255c7-cf57-413f-aa98-a4e160b6ed91','70561e18-a9d0-11f0-8610-010f4b4a9301','2025-10-10',NULL,'Nuevo hermano activo',NULL,NULL,NULL,'2025-10-15 14:09:57','2025-10-15 14:09:57'),('a164dea4-a9d0-11f0-8610-010f4b4a9301','c49a0f13-c094-40e6-bffe-012f5d19156b','70561e18-a9d0-11f0-8610-010f4b4a9301','2025-01-01',NULL,'Hermano vitalicio activo',NULL,NULL,NULL,'2025-10-15 14:09:57','2025-10-15 14:09:57'),('a164e14c-a9d0-11f0-8610-010f4b4a9301','d8a08308-ea57-4763-824d-80858198680e','70561e18-a9d0-11f0-8610-010f4b4a9301','2025-09-15',NULL,'Hermano activo con todas las obligaciones al día',NULL,NULL,NULL,'2025-10-15 14:09:57','2025-10-15 14:09:57');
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
INSERT INTO `colegiado_estudios` VALUES ('295b0330-a642-4827-a097-a76e663d1cc3','superior','LICENCIADA EN ADMINISTRACIÓN','LICENCIADA EN ADMINISTRACIÓN',NULL,NULL,NULL),('9f7e052d-26a3-4cf0-a294-f8f610c84ba0','superior','LICENCIADO EN ADMINISTRACIÓN','LICENCIADO EN ADMINISTRACIÓN',NULL,NULL,NULL),('ab5a90a6-d6d5-47f8-8923-646b61003c14','superior','LICENCIADA EN ADMINISTRACIÓN DE EMPRESAS','LICENCIADA EN ADMINISTRACIÓN DE EMPRESAS',NULL,'UNIVERSIDAD CATÓLICA DE SANTA MARÍA',NULL),('6f80be93-cfd9-4ae1-8d85-1bdfee466f62','superior','LICENCIADO EN ADMINISTRACIÓN','LICENCIADO EN ADMINISTRACIÓN',NULL,'UNIVERSIDAD NACIONAL JOSÉ FAUSTINO SÁNCHEZ CARRIÓN',NULL),('c49a0f13-c094-40e6-bffe-012f5d19156b','superior','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS',NULL,'UNIVERSIDAD CATÓLICA DE SANTA MARÍA',NULL),('889f3d4c-675a-4cdc-a1ff-a3f349f4ea9e','superior','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS',NULL,'UNIVERSIDAD CATÓLICA DE SANTA MARÍA',NULL),('f6a72ef6-302f-4403-b5d8-cc41606eb162','superior','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS',NULL,'UNIVERSIDAD CATÓLICA DE SANTA MARÍA',NULL),('f6a72ef6-302f-4403-b5d8-cc41606eb162','superior','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS',NULL,'UNIVERSIDAD CATÓLICA DE SANTA MARÍA',NULL),('f6a72ef6-302f-4403-b5d8-cc41606eb162','superior','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS',NULL,'UNIVERSIDAD CATÓLICA DE SANTA MARÍA',NULL),('f6a72ef6-302f-4403-b5d8-cc41606eb162','superior','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS',NULL,'UNIVERSIDAD CATÓLICA DE SANTA MARÍA',NULL),('f6a72ef6-302f-4403-b5d8-cc41606eb162','superior','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS',NULL,'UNIVERSIDAD CATÓLICA DE SANTA MARÍA',NULL),('724efabb-5135-4c72-98ba-b90b9be5d958','superior','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS',NULL,'UNIVERSIDAD CATÓLICA DE SANTA MARÍA',NULL),('215e4136-7acb-443d-bce5-98a517b27a56','superior','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS',NULL,'UNIVERSIDAD CATÓLICA DE SANTA MARÍA',NULL),('bae59c09-7117-495b-a6c4-41f435c58a64','superior','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS',NULL,'UNIVERSIDAD CATÓLICA DE SANTA MARÍA',NULL),('6771bf7b-53ce-4f4b-abf7-e514ea2f40fb','superior','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS',NULL,'UNIVERSIDAD CATÓLICA DE SANTA MARÍA',NULL),('aabca595-9d3c-4521-99b1-fb249247ab00','superior','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS',NULL,'UNIVERSIDAD CATÓLICA DE SANTA MARÍA',NULL),('428105db-3d2b-49fd-ae13-b50e4b20cd92','superior','LICENCIADO EN ADMINISTRACIÓN','LICENCIADO EN ADMINISTRACIÓN',NULL,'UNIVERSIDAD NACIONAL DE SAN AGUSTÍN DE AREQUIPA',NULL),('9da952fd-e01c-4f5d-bd95-eef3ea8a1bd9','superior','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS',NULL,'UNIVERSIDAD CATÓLICA DE SANTA MARÍA',NULL),('fa929600-6f54-49a3-8a4d-529c135d1fb9','superior','LICENCIADA EN ADMINISTRACIÓN','LICENCIADA EN ADMINISTRACIÓN',NULL,'UNIVERSIDAD NACIONAL DE SAN AGUSTÍN DE AREQUIPA',NULL),('90901de7-0348-4d34-8ff7-095ef1e232e6','superior','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS',NULL,'UNIVERSIDAD CATÓLICA DE SANTA MARÍA',NULL),('a972399f-a4bd-468e-961d-9ae0b7e864b5','superior','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS',NULL,'UNIVERSIDAD CATÓLICA DE SANTA MARÍA',NULL),('b1635a12-c71b-47ad-9d86-6d47bbe42bbd','superior','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS',NULL,'UNIVERSIDAD CATÓLICA DE SANTA MARÍA',NULL),('317144e5-b3ba-45bf-b442-87fc497b6824','superior','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS',NULL,'UNIVERSIDAD CATÓLICA DE SANTA MARÍA',NULL),('868df85c-b603-43da-8ce6-20786fdfbb4a','superior','LICENCIADA EN ADMINISTRACIÓN DE EMPRESAS','LICENCIADA EN ADMINISTRACIÓN DE EMPRESAS','PLANEAMIENTO','UNIVERSIDAD CATÓLICA DE SANTA MARÍA',NULL),('240d7b1b-992d-4163-8509-070ef7a32ca9','superior','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS',NULL,'UNIVERSIDAD CATÓLICA LOS ÁNGELES DE CHIMBOTE',NULL),('7c204fde-f30a-445c-939b-2a088b14e6a9','superior','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS',NULL,'UNIVERSIDAD CATÓLICA DE SANTA MARÍA',NULL),('fca5840b-601e-4a5a-adb6-ebd26668ea61','superior','LICENCIADA EN ADMINISTRACIÓN','LICENCIADA EN ADMINISTRACIÓN',NULL,'UNIVERSIDAD NACIONAL DE SAN AGUSTÍN DE AREQUIPA',NULL),('1e5e0e1e-4c7d-4b9d-8304-e063ca95be8d','superior','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS','MARKETING','UNIVERSIDAD CATÓLICA DE SANTA MARÍA',NULL),('2a237112-bb09-4415-a280-ab06c7b707cf','superior','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS','ASISTENTE ADMINISTRATIVO','UNIVERSIDAD CATÓLICA DE SANTA MARÍA',NULL),('3b74f6fb-34a0-426b-8fb5-0be9891eacec','superior','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS',NULL,'UNIVERSIDAD CATÓLICA DE SANTA MARÍA',NULL),('fa532329-87a5-4305-931c-5d8e011ecff9','superior','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS',NULL,'UNIVERSIDAD CATÓLICA DE SANTA MARÍA',NULL),('9bf8b400-53f3-49a6-a5dc-ed7eb79bf7d2','superior','LICENCIADA EN ADMINISTRACIÓN','LICENCIADA EN ADMINISTRACIÓN',NULL,'UNIVERSIDAD NACIONAL DE SAN AGUSTÍN DE AREQUIPA',NULL),('2ade226f-131e-401c-b5d1-6daafc19b9ac','superior','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS','LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS','MARKETING','UNIVERSIDAD CATÓLICA DE SANTA MARÍA',NULL),('e8d2d27e-e938-4f41-bceb-1c54f25058d6','superior','LICENCIADA EN ADMINISTRACIÓN','LICENCIADA EN ADMINISTRACIÓN',NULL,'UNIVERSIDAD NACIONAL DE SAN AGUSTÍN DE AREQUIPA',NULL);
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
INSERT INTO `colegiado_familia` VALUES ('1e5e0e1e-4c7d-4b9d-8304-e063ca95be8d','pareja','Carlos Alberto','Perez Gomez','12345678','M','A+','1980-05-15'),('1e5e0e1e-4c7d-4b9d-8304-e063ca95be8d','hijo','Lucia Rocio','Esquivias Perez','87654321','F','O+','2010-03-22'),('1e5e0e1e-4c7d-4b9d-8304-e063ca95be8d','hijo','Mateo Andres','Esquivias Perez','87654322','M','O+','2013-09-10'),('215e4136-7acb-443d-bce5-98a517b27a56','hijo','Sofia Elena','Rengifo Lopez','23456789','F','O+','2005-11-10'),('215e4136-7acb-443d-bce5-98a517b27a56','referencia','Juan Carlos','Delgado Torres','23456790','M','B+','1975-06-20'),('240d7b1b-992d-4163-8509-070ef7a32ca9','pareja','Maria Teresa','Rodriguez Vargas','34567890','F','O+','1960-09-17'),('240d7b1b-992d-4163-8509-070ef7a32ca9','hijo','Antonio Luis','Zuñiga Rodriguez','45678901','M','O+','1990-07-30'),('240d7b1b-992d-4163-8509-070ef7a32ca9','hijo','Clara Maria','Zuñiga Rodriguez','45678902','F','O+','1993-02-14'),('281634e9-f9f1-404e-84b9-68a24cc207b7','referencia','Ana Maria','Vilca Torres','56789012','F','B+','1995-12-05'),('295b0330-a642-4827-a097-a76e663d1cc3','hijo','Diego Armando','Suarez Lopez','67890123','M','A+','2008-04-18'),('295b0330-a642-4827-a097-a76e663d1cc3','pareja','Elena Rosa','Cruz Vargas','67890124','F','O+','1982-03-25'),('2a237112-bb09-4415-a280-ab06c7b707cf','pareja','Carmen Rosa','Herrera Vargas','78901234','F','O+','1959-02-14'),('2a237112-bb09-4415-a280-ab06c7b707cf','hijo','Oscar Javier','Ramos Herrera','78901235','M','O+','1985-07-19'),('2ade226f-131e-401c-b5d1-6daafc19b9ac','referencia','Pedro Juan','Ugarte Lopez','89012345','M','O+','1978-08-25'),('3b74f6fb-34a0-426b-8fb5-0be9891eacec','hijo','Camila Dina','Monroy Perez','90123456','F','O+','2012-06-19'),('3b74f6fb-34a0-426b-8fb5-0be9891eacec','hijo','Gabriel Luis','Monroy Perez','90123457','M','O+','2015-10-03'),('3b74f6fb-34a0-426b-8fb5-0be9891eacec','referencia','Laura Elena','Concha Gomez','90123458','F','A+','1980-11-11');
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
INSERT INTO `colegiado_instrumentos` VALUES ('1713b7e8-4dbc-44cc-9a7e-40e7c64f57f9','madera 4','Percusión','bd4ea008-a80b-11f0-9e2b-74f46f4c300d','dasdsa',1,'2025-10-13 16:10:13','2025-10-13 16:10:13'),('5f941b64-9ac0-4ddb-9c73-4bc100bb93ed','per2','Percusión','bd4ea008-a80b-11f0-9e2b-74f46f4c300d','',1,'2025-10-16 14:05:28','2025-10-16 14:05:28'),('62672148-ddf3-4efa-8756-60715046cdd4','InstrumentoPrueba3','Metales','91d49286-9f8a-11f0-b51d-c142075dbea1','',1,'2025-10-13 03:23:05','2025-10-13 03:23:05'),('64073a6e-19f4-4138-981d-a4ac79f4014c','sda','Metales','34987c84-59b0-42d8-adfa-6a5ce4d016a7','sad',1,'2025-10-13 17:06:13','2025-10-13 17:06:13'),('65d7f165-f2fc-4ff7-936f-4d8a8e7a24f9','Metal 1','Metales','91d4d584-9f8a-11f0-b51d-c142075dbea1','',1,'2025-10-13 03:34:36','2025-10-13 03:34:36'),('84c315be-e693-4fa3-a6b3-6dc54695718f','Madera 1','Maderas','91d4d584-9f8a-11f0-b51d-c142075dbea1','',1,'2025-10-13 03:35:03','2025-10-13 03:35:03'),('94f60110-8f8c-4091-be2c-e493d8337897','InstrumentoDesdeComp','Metales','91d4d584-9f8a-11f0-b51d-c142075dbea1','',1,'2025-10-13 03:27:36','2025-10-13 03:27:36'),('a980c6c0-9152-4011-a731-a96c987e8536','zxc','Percusión','bd4ea008-a80b-11f0-9e2b-74f46f4c300d','cxz',1,'2025-10-13 14:50:42','2025-10-13 14:50:42'),('cccbffa9-b792-42d3-8a91-d82c42f8a220','dsadasdas','Maderas','bd4e667e-a80b-11f0-9e2b-74f46f4c300d','asdsadsa',1,'2025-10-13 16:09:55','2025-10-13 16:09:55'),('eb672ed3-1ad9-4b4a-a2b4-77d41b679ba0','qwer','Percusión','bd4ea008-a80b-11f0-9e2b-74f46f4c300d','qwe qw',1,'2025-10-13 17:06:34','2025-10-13 17:06:34');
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
INSERT INTO `colegiado_residencia` VALUES ('d7aa1762-a98f-44ca-a9c5-50623a255413','av los gatitos','cerca de mi casa','Arequipa','Arequipa','Cercado'),('295b0330-a642-4827-a097-a76e663d1cc3','Urb. las praderas de Sachaca F-2','No Indico','Arequipa',NULL,'Sachaca'),('ab5a90a6-d6d5-47f8-8923-646b61003c14','COOP. 19 E11A',NULL,'AREQUIPA',NULL,'PAUCARPATA'),('6f80be93-cfd9-4ae1-8d85-1bdfee466f62','Urbanizacion Martinete N° 02 ',NULL,'LIMA',NULL,'Lima'),('c49a0f13-c094-40e6-bffe-012f5d19156b','Urbanización La Pradera 1 Mz A - Lote 5',NULL,'AREQUIPA',NULL,'Socabaya'),('889f3d4c-675a-4cdc-a1ff-a3f349f4ea9e','Av.Republica N° 511',NULL,'AREQUIPA',NULL,'Mariano Melgar'),('f6a72ef6-302f-4403-b5d8-cc41606eb162','Coop.19 D- 13 Porongoche  ',NULL,'AREQUIPA',NULL,'Paucarpata'),('f6a72ef6-302f-4403-b5d8-cc41606eb162','Coop.19 D- 13 Porongoche  ',NULL,'AREQUIPA',NULL,'Paucarpata'),('f6a72ef6-302f-4403-b5d8-cc41606eb162','Coop.19 D- 13 Porongoche  ',NULL,'AREQUIPA',NULL,'Paucarpata'),('f6a72ef6-302f-4403-b5d8-cc41606eb162','Coop.19 D- 13 Porongoche  ',NULL,'AREQUIPA',NULL,'Paucarpata'),('f6a72ef6-302f-4403-b5d8-cc41606eb162','Coop.19 D- 13 Porongoche  ',NULL,'AREQUIPA',NULL,'Paucarpata'),('724efabb-5135-4c72-98ba-b90b9be5d958','urb. Aproviord A-1 ASVEA',NULL,'AREQUIPA',NULL,'Arequipa'),('215e4136-7acb-443d-bce5-98a517b27a56','Coop. Ulrich Neisser  G-15',NULL,'AREQUIPA',NULL,'Paucarpata'),('bae59c09-7117-495b-a6c4-41f435c58a64','Residencial Villa Medica, Torre 5 Dpto. 1202.',NULL,'AREQUIPA',NULL,'J. L. B. Y R.'),('6771bf7b-53ce-4f4b-abf7-e514ea2f40fb','Urb. Michell F3',NULL,'AREQUIPA',NULL,'Cerro Colorado'),('aabca595-9d3c-4521-99b1-fb249247ab00','Urb.  Piedra Santa II Q-3',NULL,'AREQUIPA',NULL,'Yanahuara'),('428105db-3d2b-49fd-ae13-b50e4b20cd92','Av. Los Angeles N° 118  Chilpilina',NULL,'AREQUIPA',NULL,'Jacobo Hunter'),('9da952fd-e01c-4f5d-bd95-eef3ea8a1bd9','Calle Callao N° 212',NULL,NULL,NULL,'Mariscal Nieto'),('fa929600-6f54-49a3-8a4d-529c135d1fb9','Av. Arequipa N° 1310',NULL,'AREQUIPA',NULL,'Alto Selva Alegre'),('90901de7-0348-4d34-8ff7-095ef1e232e6','Urb. Cabaña Maria B-12',NULL,'AREQUIPA',NULL,'Arequipa'),('a972399f-a4bd-468e-961d-9ae0b7e864b5','Av. Venezuela N° 312 - Urb. La Negrita',NULL,'AREQUIPA',NULL,'Arequipa'),('b1635a12-c71b-47ad-9d86-6d47bbe42bbd','Urb. San Jose  B-3B DPTD 2',NULL,'AREQUIPA',NULL,'Yanahuara'),('317144e5-b3ba-45bf-b442-87fc497b6824','Cabaña María G-7',NULL,'AREQUIPA',NULL,'Arequipa'),('868df85c-b603-43da-8ce6-20786fdfbb4a','Av. Salaverry 2490 Block 23 Dpto 504 (Residencial Salaverry)','No Indico','Lima',NULL,'Jesús María'),('240d7b1b-992d-4163-8509-070ef7a32ca9','Villa militar  oficiales calle  base sur  43 miraflores ',NULL,'AREQUIPA',NULL,'Miraflores'),('7c204fde-f30a-445c-939b-2a088b14e6a9','pampita zeballos 211 interior 6  o G yanahuara','TIENE FRACCIONAMIENTO PENDIENTE','AREQUIPA',NULL,'Yanahuara'),('fca5840b-601e-4a5a-adb6-ebd26668ea61','Cartajena N° 412',NULL,'AREQUIPA',NULL,'Jacobo Hunter'),('1e5e0e1e-4c7d-4b9d-8304-e063ca95be8d','Calle Juana Espinoza N° 307 Dpto 101 - Umacollo / Av. Principal N° 465 dpto 505',NULL,'AREQUIPA',NULL,'Yanahuara / Surquillo'),('2a237112-bb09-4415-a280-ab06c7b707cf','Urb. Victor Andres Belaunde  Mz. W Lte. 22 Cmte. 15  Zona A  ',NULL,'AREQUIPA',NULL,'Cerro Colorado'),('3b74f6fb-34a0-426b-8fb5-0be9891eacec','cabaña maria  k- 8 cercado',NULL,'AREQUIPA',NULL,'Arequipa'),('fa532329-87a5-4305-931c-5d8e011ecff9','calle fernandini  148  tahuaycani  - sachaca',NULL,'AREQUIPA',NULL,'Sachaca'),('9bf8b400-53f3-49a6-a5dc-ed7eb79bf7d2','Jr. Los Robles S/N AAHH Santa Rosa Puerto Maldonado',NULL,NULL,NULL,'Puerto Maldonado'),('2ade226f-131e-401c-b5d1-6daafc19b9ac','urb. Las orquodeac  b- 17 -4  asvea ',NULL,'AREQUIPA',NULL,'CERADO'),('e8d2d27e-e938-4f41-bceb-1c54f25058d6','urb.  La palizada  F - 3 socabaya ',NULL,'AREQUIPA',NULL,'Socabaya'),('d8a08308-ea57-4763-824d-80858198680e','Av los gatitos','cerca de mi casa','arequipa','arequipa','cercado'),('281634e9-f9f1-404e-84b9-68a24cc207b7','Av los gatos','el sol','Arequipa','Arequipa','Cercado'),('727f7799-cb28-4cbf-9858-ee4d843f60e5','Quinta las casuarinas','Av metropolitana','Arequipa','Arequipa','Yanahuara'),('ae5a48f4-b94e-4deb-bf6e-6a1e5dc6e6c2','Calle Nueva 321',NULL,'Lima','Lima','La Molina'),('a31255c7-cf57-413f-aa98-a4e160b6ed91','laksj dl','kja slkdjal','lkjd lasjkl','lkjd alksjl','lkjkj asc');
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
INSERT INTO `colegiado_trabajo` VALUES ('ab5a90a6-d6d5-47f8-8923-646b61003c14','Empresa de Transportes KARMAR E.I.R.L.','privado','Apoderado',NULL,NULL,NULL,NULL),('6f80be93-cfd9-4ae1-8d85-1bdfee466f62','Organización de Lucha Contra la Pobreza','independiente','Jefe de Proyectos ',NULL,NULL,NULL,NULL),('c49a0f13-c094-40e6-bffe-012f5d19156b','Instituto Superior Pedro P Díaz','publico','Jefe del Área de Producción',NULL,NULL,NULL,NULL),('889f3d4c-675a-4cdc-a1ff-a3f349f4ea9e','Universidad Nacional de San Agustin y Universidad Catolica Santa Mar�a','publico','Docente',NULL,NULL,NULL,NULL),('724efabb-5135-4c72-98ba-b90b9be5d958','U.C.P. BackUs & Johnston','privado','Asistente de RR.PP',NULL,NULL,NULL,NULL),('215e4136-7acb-443d-bce5-98a517b27a56','Cosme Rengifa Vilca','privado','Administrador',NULL,NULL,NULL,NULL),('bae59c09-7117-495b-a6c4-41f435c58a64','Universidad Nacional de San Agustin','publico','Docente Universitaria',NULL,NULL,NULL,NULL),('6771bf7b-53ce-4f4b-abf7-e514ea2f40fb','Universidad Catolica de Santa María','privado','Personal Administrativo',NULL,NULL,NULL,NULL),('aabca595-9d3c-4521-99b1-fb249247ab00','Autoridad Autonoma de Majes','privado','Logostica',NULL,NULL,NULL,NULL),('428105db-3d2b-49fd-ae13-b50e4b20cd92','ADRA PERU','independiente','Jefe de Proyectos ',NULL,NULL,NULL,NULL),('9da952fd-e01c-4f5d-bd95-eef3ea8a1bd9','MINISTERIO PUBLICO','publico','ESPECIALISTA ADMINISTRATIVO AREA DE ADMINISTRACION',NULL,NULL,NULL,NULL),('90901de7-0348-4d34-8ff7-095ef1e232e6','Programa Nacional de Asistencia Solidaria Pensi�n 65','publico','Jefe de Unidad Territorial.',NULL,NULL,NULL,NULL),('a972399f-a4bd-468e-961d-9ae0b7e864b5','SUNARP - AREQUIPA','publico','Gestor',NULL,NULL,NULL,NULL),('b1635a12-c71b-47ad-9d86-6d47bbe42bbd','SUNAT','publico','Jefe de Division',NULL,NULL,NULL,NULL),('317144e5-b3ba-45bf-b442-87fc497b6824','SEDAPAR','publico','Tecnico',NULL,NULL,NULL,NULL),('868df85c-b603-43da-8ce6-20786fdfbb4a','Hospital Santa Rosa','privado','Especialista Administrativo (Servidor Profesional D)',NULL,NULL,NULL,NULL),('240d7b1b-992d-4163-8509-070ef7a32ca9','Cuartel de Tingo','publico','Comandante',NULL,NULL,NULL,NULL),('7c204fde-f30a-445c-939b-2a088b14e6a9','REGION DE SALUD','publico','ADMINISTRADOR',NULL,NULL,NULL,NULL),('fca5840b-601e-4a5a-adb6-ebd26668ea61','INVERCAL E.I.R.L.','privado','Administrador',NULL,NULL,NULL,NULL),('1e5e0e1e-4c7d-4b9d-8304-e063ca95be8d','Seguro Social Essalud','privado','Profesional',NULL,NULL,NULL,NULL),('2a237112-bb09-4415-a280-ab06c7b707cf','Banco de  Comercio','publico','Asistente Administrativo',NULL,NULL,NULL,NULL),('fa532329-87a5-4305-931c-5d8e011ecff9','SANDOVAL S.A','independiente','COORDINADORA DE CUENTA',NULL,NULL,NULL,NULL),('9bf8b400-53f3-49a6-a5dc-ed7eb79bf7d2','Hospital Santa Rosa de Puerto Maldonado','independiente',NULL,NULL,NULL,NULL,NULL),('2ade226f-131e-401c-b5d1-6daafc19b9ac','UCSM','independiente','DOCENTE',NULL,NULL,NULL,NULL),('e8d2d27e-e938-4f41-bceb-1c54f25058d6','E.P.S.  SedaJuliaca S.A.','publico','TESORERA',NULL,NULL,NULL,NULL);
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
INSERT INTO `concepto_egreso` VALUES ('8858bdac-d0be-40da-8e9e-fc6c5c99f8da','123','prueba de registro','SERVICIOS_PUBLICOS',1,'2025-10-10 17:24:26','2025-10-10 17:24:26');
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
INSERT INTO `conceptos` VALUES ('01cf6271-b1d4-4cac-90bc-b872ce32990d','02','Cuotas Ordinarias',15.00,0,'CUOTA',1,'2025-09-13 16:35:43','2025-09-13 16:35:43'),('1156c596-29ec-46a8-b844-0ac5bc3b0867','090007','Solapero',35.00,1,'PRODUCTO',1,'2025-09-15 15:00:14','2025-09-15 15:00:14'),('23d80ae4-92f4-4583-98af-e26e8cca75ae','04','Seminario - Curso',150.00,0,'OTRO',1,'2025-09-13 17:03:39','2025-09-13 17:03:39'),('29a2fa96-023d-41e6-a18e-be7220ccb9d6','090001','Cert. Habilitación',25.00,1,'OTRO',1,'2025-09-15 14:54:44','2025-09-15 14:54:44'),('426f2f03-be2d-4fca-a4e9-4f37e1a631a7','03','Colegiatura',500.00,0,'OTRO',1,'2025-09-13 17:03:06','2025-09-13 17:03:06'),('4c0c0df5-0ef8-4e83-b596-f1b326f4c982','090006','Medalla',50.00,1,'PRODUCTO',1,'2025-09-15 14:59:51','2025-09-15 14:59:51'),('6e123124-32f2-4bc7-877c-bc87ea8ac1f6','090002','Const. Colegiatura',10.00,1,'OTRO',1,'2025-09-15 14:58:43','2025-09-15 14:58:43'),('7623a865-cfe4-41d2-9639-2077483a537d','090008','Cambio de Diploma',45.00,1,'PRODUCTO',1,'2025-09-15 15:00:42','2025-09-15 15:00:42'),('cdb2ffb5-826b-449b-95b4-04f5279c3bf6','090005','Duplicado de Carnet',25.00,1,'PRODUCTO',1,'2025-09-15 14:59:32','2025-09-15 14:59:32');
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
INSERT INTO `configuracion_sistema` VALUES ('552221ca-aedd-11f0-bdea-19277bf14894','sistema.nombre','Sistema HSMA','string','general','Nombre del sistema',1,'2025-10-22 00:23:28',NULL),('5522267a-aedd-11f0-bdea-19277bf14894','sistema.version','1.0.0','string','general','Versión actual',1,'2025-10-22 00:23:28',NULL),('5522285a-aedd-11f0-bdea-19277bf14894','egresos.requiere_aprobacion_mayordomo','true','boolean','egresos','Toda solicitud de egreso debe ser aprobada por mayordomo',1,'2025-10-22 00:23:28',NULL),('552229ae-aedd-11f0-bdea-19277bf14894','egresos.monto_max_sin_aprobacion','500','number','egresos','Monto máximo en soles sin necesidad de aprobación',1,'2025-10-22 00:23:28',NULL),('55222aa8-aedd-11f0-bdea-19277bf14894','eventos.dias_min_anticipacion','7','number','eventos','Días mínimos para crear evento',1,'2025-10-22 00:23:28',NULL),('55222b98-aedd-11f0-bdea-19277bf14894','inventario.alerta_stock_minimo','true','boolean','inventario','Enviar alertas cuando stock llegue al mínimo',1,'2025-10-22 00:23:28',NULL),('55222c7e-aedd-11f0-bdea-19277bf14894','correos.smtp_enabled','false','boolean','correos','Habilitar envío de correos',1,'2025-10-22 00:23:28',NULL),('55222d64-aedd-11f0-bdea-19277bf14894','notificaciones.enabled','true','boolean','notificaciones','Habilitar notificaciones internas',1,'2025-10-22 00:23:28',NULL);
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
INSERT INTO `configuracion_sistema_secretaria` VALUES ('aa6d04c6-b291-11f0-8a3f-de0a99e09859','notifications.email','true','boolean','Enviar notificaciones por correo electrónico','notifications',1,0,1,'2025-10-26 17:31:54',NULL),('aa6da548-b291-11f0-8a3f-de0a99e09859','notifications.reminders','true','boolean','Enviar recordatorios de tareas pendientes','notifications',1,0,2,'2025-10-26 17:31:54',NULL),('aa6dab1a-b291-11f0-8a3f-de0a99e09859','notifications.delays','true','boolean','Notificar sobre procesos atrasados','notifications',1,0,3,'2025-10-26 17:31:54',NULL),('aa6dae12-b291-11f0-8a3f-de0a99e09859','notifications.approval_requests','true','boolean','Notificar solicitudes de aprobación','notifications',1,0,4,'2025-10-26 17:31:54',NULL),('b8f7f99c-b291-11f0-8a3f-de0a99e09859','timeLimits.maxStepTime','7','integer','Tiempo máximo por paso en días','timeLimits',1,0,1,'2025-10-26 17:32:19',NULL),('b8f80144-b291-11f0-8a3f-de0a99e09859','timeLimits.reminderBeforeDue','2','integer','Días antes del vencimiento para enviar recordatorio','timeLimits',1,0,2,'2025-10-26 17:32:19',NULL),('b8f803ce-b291-11f0-8a3f-de0a99e09859','timeLimits.criticalThreshold','1','integer','Días antes del vencimiento considerado crítico','timeLimits',1,0,3,'2025-10-26 17:32:19',NULL),('b8f85b4e-b291-11f0-8a3f-de0a99e09859','reports.autoGenerate','true','boolean','Generar reportes automáticamente','reports',1,0,1,'2025-10-26 17:32:19',NULL),('b8f86242-b291-11f0-8a3f-de0a99e09859','reports.frequency','semanal','string','Frecuencia de generación: diario, semanal, mensual','reports',1,0,2,'2025-10-26 17:32:19',NULL),('b8f864ea-b291-11f0-8a3f-de0a99e09859','reports.schedule','09:00','string','Hora de generación de reportes','reports',1,0,3,'2025-10-26 17:32:19',NULL),('b8f866fc-b291-11f0-8a3f-de0a99e09859','reports.recipients','[]','json','Lista de emails para envío de reportes','reports',1,0,4,'2025-10-26 17:32:19',NULL),('b8f8b724-b291-11f0-8a3f-de0a99e09859','security.requireSignature','true','boolean','Requerir firma digital en documentos','security',1,1,1,'2025-10-26 17:32:19',NULL),('b8f8bf6c-b291-11f0-8a3f-de0a99e09859','security.maxFileSize','10240','integer','Tamaño máximo de archivo en KB','security',1,0,2,'2025-10-26 17:32:19',NULL),('b8f8c264-b291-11f0-8a3f-de0a99e09859','security.allowedFileTypes','[\"pdf\",\"jpg\",\"jpeg\",\"png\",\"docx\",\"xlsx\"]','json','Tipos de archivo permitidos','security',1,0,3,'2025-10-26 17:32:19',NULL);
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
INSERT INTO `correlativos` VALUES ('1','Prefijo Principal','HSM','prefijo','Prefijo general para códigos o documentos (Hermandad del Señor de los Milagros).',1,'2025-10-13 01:03:00'),('2','Sufijo Correlativo A','A','sufijo','Sufijo A para correlativos.',1,'2025-10-13 01:03:00'),('56d51fed-bcef-431c-85bc-793fd59fcd12','AKP','AKP','prefijo',NULL,1,'2025-10-14 22:17:38'),('654b959e-0e0d-4bc4-848b-48ca59a9ebf5','EF','EF','prefijo',NULL,1,'2025-10-13 05:51:25'),('6811cf9d-7519-4b30-885a-d360c0e7323f','C','C','sufijo',NULL,1,'2025-10-14 22:17:49'),('8dc78d99-650c-4e00-b8cc-55aaa33bbfd5','GOD','GOD','prefijo',NULL,1,'2025-10-13 03:32:43'),('af1cb49e-1fe6-40e3-b468-33311c3cb016','B','B','sufijo',NULL,1,'2025-10-13 04:03:04'),('b0e8e43f-5a60-4f99-9c33-a93e13dca8f9','GOD','GOD','prefijo',NULL,1,'2025-10-13 04:02:59'),('c3375dd0-71ec-45c0-b11d-5fb3b7adcce8','TESTPF','TESTPF','prefijo',NULL,1,'2025-10-13 03:21:21'),('fbf11794-bc9b-4113-924b-a7e62743d599','C','C','sufijo',NULL,1,'2025-10-13 05:51:31');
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
INSERT INTO `detalle_egreso` VALUES ('09535361-f63b-4465-b14e-6d0a2f8f737b','64e6eab4-2677-4779-a963-7a5e1d7f77ba','1asdas',2.00,210.00,75.60,420.00,495.60),('0f44ea20-1f2d-4bb4-a9a4-a256349d871d','ec244df8-415c-486d-91dd-719791b9d7b3','dsadas',1.00,120.00,21.60,120.00,141.60),('135fac51-029d-47b4-a961-8b8f35d4ad10','ed1b62e6-ec2c-478a-a95d-1c2835abba56','dsadsa',1.00,8.00,0.00,8.00,8.00),('1c9c9aaa-a3b5-46d3-9728-db1135db3fbb','7fecdd7c-766d-4226-b36b-6821b3d1c380','cxcxz',1.00,120.00,21.60,120.00,141.60),('20e388b1-c808-4c3b-ac3e-9be3222750d2','7fd851f8-7e6a-4053-8fb7-0be020ac3d05','sadsa',1.00,0.02,0.00,0.02,0.02),('3557ff75-18f4-43fa-9455-0cd8e7b28a60','56de8b6f-4a1a-40b3-bfc6-9845a955321b','dasdsadsa',1.00,200.00,36.00,200.00,236.00),('40e78e00-dddc-452a-9623-500b6a4d1c11','1d4f5494-90b9-4597-ad14-1f947eeede9d','dsad',1.00,110.00,19.80,110.00,129.80),('4e284f10-1737-40f5-aa20-0726f7953810','cef3af78-f3f0-4ffb-9dd5-c6b928bc29bb','dsad',1.00,120.00,21.60,120.00,141.60),('57c1be9d-fff7-4d91-98b1-9424d0020971','e23b2260-104e-45ad-9e3a-6b1cfbe0581c','sadsa',1.00,0.02,0.00,0.02,0.02),('5cb8db18-525f-41c1-95d0-7fd93bee5f4f','eaaa48cb-b13d-4ffa-9c90-cc47ab082951','dasdsaadsad',4.00,10.00,7.20,40.00,47.20),('82345b20-e394-43fb-8dff-9699bbf7f511','24076588-dec0-4738-8056-f2f1059298ae','asd',1.00,20.00,3.60,20.00,23.60),('859e33ab-1af7-442e-bf5a-adc0818f2923','99459f44-b68a-4782-b063-018ef3560f5d','asd',1.00,0.01,0.00,0.01,0.01),('931069e8-feb2-4dea-b66d-ecaaed02a20e','4db85782-08a0-44d8-abe1-eba8fe7127eb','dasdsaadsad',4.00,0.03,0.02,0.12,0.14),('a0ffc3de-fe8c-497b-8bf3-f9d69edaa043','b1d6d2ac-e3e0-48b7-82b3-be24ec684297','sadas',1.00,806.00,145.08,806.00,951.08),('a540b95d-041f-4335-afac-d4ce100e34ea','588a0591-7e3a-4f57-b632-485e658db357','asd',1.00,0.01,0.00,0.01,0.01),('ac5839e6-db4f-4f09-b5de-47c9c1717fa6','ed1b62e6-ec2c-478a-a95d-1c2835abba56','sdas',1.00,900.00,0.00,900.00,900.00),('bdfbb24e-c50d-4d9f-a8c4-ea6649fe363f','b736eab3-e256-4ef0-8318-d6a75c5892f7','assad',1.00,10.00,1.80,10.00,11.80),('c4786647-2247-4071-9e6d-2853e54246d5','4e58acc5-9e7d-47f4-b02b-62a0fbe67b1b','asdasdsa',1.00,100.00,18.00,100.00,118.00),('cb65b0cb-9153-4cea-b4d9-1dfac11ce44f','fe74d12e-2ecc-4480-85d5-cdfb418f5534','dghxghch',1.00,60.00,10.80,60.00,70.80),('d0f0efdf-d5a9-4ff0-97e1-0dcaf46ca7c7','2f0240c1-a682-40ba-b18e-5e67bd0257fc','asd',1.00,0.01,0.00,0.01,0.01),('d111-aaaa-1111-aaaa-1111aaaa1111','aaaa1111-aaaa-1111-aaaa-111111111111','Laptop Lenovo ThinkPad',2.00,2500.00,900.00,5000.00,5900.00),('d222-bbbb-2222-bbbb-2222bbbb2222','bbbb2222-bbbb-2222-bbbb-222222222222','Cuadernos A4',100.00,8.00,144.00,800.00,944.00),('d333-cccc-3333-cccc-3333cccc3333','cccc3333-cccc-3333-cccc-333333333333','Servicio de consultoría en TI',1.00,1200.00,216.00,1200.00,1416.00),('ef95ae5f-e75f-405a-a7ff-822f3fc2fe4a','b4b64f83-0c9e-4c2d-8aec-3bf7cb507b55','sda',1.00,120.00,21.60,120.00,141.60),('f1440b0e-cb3c-4b68-9755-6df07d0135f1','fca9d905-ef8b-4ecd-af20-04ec1a2392d6','asdsa',1.00,120.00,21.60,120.00,141.60),('f60ee6c0-b4db-49cf-b124-ff121501a880','ee0f773f-630a-4735-ba3d-df63fbef084f','sdasdsa',1.00,130.00,23.40,130.00,153.40);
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
INSERT INTO `documentos_emitidos` VALUES ('f94cb4ae-9e1b-11f0-8b43-2f0fbe8a7bca','DOC-EMT-001','2025-09-21','Gerencia de Finanzas','Carta de autorización de pago','OFICIO-002','Carta de respuesta','http://example.com/autorizacion_pago.pdf','Firmado','Enviado para firma','2025-09-30 16:39:03','2025-09-30 16:39:03'),('f94cd150-9e1b-11f0-8b43-2f0fbe8a7bca','DOC-EMT-002','2025-09-20','Departamento Legal','Memorando de procedimiento interno','OFICIO-004','Memorando interno','http://example.com/memorando_procedimiento.pdf','Enviado','Enviado para revisión interna','2025-09-30 16:39:03','2025-09-30 16:39:03');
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
INSERT INTO `documentos_recibidos` VALUES ('f94c0810-9e1b-11f0-8b43-2f0fbe8a7bca','DOC-RCV-001','2025-09-25','Ministerio de Salud','Solicitud de información sobre vacunas','OFICIO-001','Oficio de solicitud','http://example.com/solicitud_vacunas.pdf','Pendiente','A la espera de respuesta por parte de la unidad correspondiente','2025-09-30 16:39:03','2025-09-30 16:39:03'),('f94c54aa-9e1b-11f0-8b43-2f0fbe8a7bca','DOC-RCV-002','2025-09-24','Municipalidad de Lima','Informe de actividades del mes','OFICIO-003','Informe de actividad','http://example.com/informe_actividades.pdf','En Revisión','Requiere validación por parte del área administrativa','2025-09-30 16:39:03','2025-09-30 16:39:03'),('f94c5568-9e1b-11f0-8b43-2f0fbe8a7bca','DOC-RCV-003','2025-09-22','Proveedor de Materiales S.A.','Certificado de entrega de materiales','OFICIO-005','Certificado de recibo','http://example.com/certificado_entrega.pdf','Atendido','Se ha verificado la entrega según lo solicitado','2025-09-30 16:39:03','2025-09-30 16:39:03');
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
INSERT INTO `documentos_tipos` VALUES ('1b039f8f-dd5f-4d7b-b57b-4da85cd9db90','oficio123','Oficios','Emitido','Activo','2025-09-30 15:30:47','2025-09-30 15:30:47'),('f947386c-9e1b-11f0-8b43-2f0fbe8a7bca','OFICIO-001','Oficio de solicitud','Recibido','Activo','2025-09-30 16:39:03','2025-09-30 16:39:03'),('f949e120-9e1b-11f0-8b43-2f0fbe8a7bca','OFICIO-002','Carta de respuesta','Emitido','Activo','2025-09-30 16:39:03','2025-09-30 16:39:03'),('f949e27e-9e1b-11f0-8b43-2f0fbe8a7bca','OFICIO-003','Informe de actividad','Emitido','Activo','2025-09-30 16:39:03','2025-09-30 16:39:03'),('f949e2e2-9e1b-11f0-8b43-2f0fbe8a7bca','OFICIO-004','Memorando interno','Emitido','Inactivo','2025-09-30 16:39:03','2025-09-30 16:39:03'),('f949e332-9e1b-11f0-8b43-2f0fbe8a7bca','OFICIO-005','Certificado de recibo','Recibido','Activo','2025-09-30 16:39:03','2025-09-30 16:39:03');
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
INSERT INTO `egreso` VALUES ('1d4f5494-90b9-4597-ad14-1f947eeede9d','11111111-1111-1111-1111-111111111111','factura','F001','000008','2025-10-26',NULL,NULL,NULL,110.00,19.80,129.80,'PEN','pagado','Corriente','551d2f94-aedd-11f0-bdea-19277bf14894',NULL,NULL,0.00,'2025-10-26 00:04:59','2025-10-26 00:04:59'),('24076588-dec0-4738-8056-f2f1059298ae','22222222-2222-2222-2222-222222222222','factura','F001','000009','2025-10-26',NULL,NULL,NULL,20.00,3.60,23.60,'PEN','pagado','Corriente','551d2f94-aedd-11f0-bdea-19277bf14894',NULL,NULL,0.00,'2025-10-26 00:05:46','2025-10-26 00:05:46'),('2f0240c1-a682-40ba-b18e-5e67bd0257fc','22222222-2222-2222-2222-222222222222','boleta','B001','000002','2025-10-25',NULL,NULL,NULL,0.01,0.00,0.01,'PEN','pagado','Corriente','551d2f94-aedd-11f0-bdea-19277bf14894',NULL,NULL,0.00,'2025-10-25 13:44:44','2025-10-25 13:44:45'),('4db85782-08a0-44d8-abe1-eba8fe7127eb','33333333-3333-3333-3333-333333333333','recibo','F001','000001','2025-10-25',NULL,NULL,NULL,0.12,0.02,0.14,'PEN','pendiente',NULL,NULL,NULL,NULL,0.02,'2025-10-25 09:00:03','2025-10-25 09:00:03'),('4e58acc5-9e7d-47f4-b02b-62a0fbe67b1b','11111111-1111-1111-1111-111111111111','factura','F001','000007','2025-10-25',NULL,NULL,NULL,100.00,18.00,118.00,'PEN','pagado','Extraordinario','551de312-aedd-11f0-bdea-19277bf14894',NULL,NULL,0.00,'2025-10-25 20:04:37','2025-10-25 20:04:37'),('56de8b6f-4a1a-40b3-bfc6-9845a955321b','22222222-2222-2222-2222-222222222222','recibo','F002','01','2025-10-25',NULL,NULL,NULL,200.00,36.00,236.00,'PEN','pendiente',NULL,NULL,NULL,NULL,36.00,'2025-10-25 09:30:50','2025-10-25 09:30:50'),('588a0591-7e3a-4f57-b632-485e658db357','22222222-2222-2222-2222-222222222222','factura','F001','000002','2025-10-25',NULL,NULL,NULL,0.01,0.00,0.01,'PEN','pagado','Corriente','551d2f94-aedd-11f0-bdea-19277bf14894',NULL,NULL,0.00,'2025-10-25 13:21:01','2025-10-25 13:21:01'),('64e6eab4-2677-4779-a963-7a5e1d7f77ba','426f2f03-be2d-4fca-a4e9-4f37e1a631a7','boleta','B001','000003','2025-10-25',NULL,NULL,NULL,420.00,75.60,495.60,'PEN','pendiente','Corriente','551d2f94-aedd-11f0-bdea-19277bf14894',NULL,NULL,75.60,'2025-10-25 13:59:12','2025-10-25 13:59:13'),('7fd851f8-7e6a-4053-8fb7-0be020ac3d05','22222222-2222-2222-2222-222222222222','ticket','T001','000004','2025-10-25',NULL,NULL,NULL,0.02,0.00,0.02,'PEN','pagado','Corriente','551dde26-aedd-11f0-bdea-19277bf14894',NULL,NULL,0.00,'2025-10-25 13:19:59','2025-10-25 13:19:59'),('7fecdd7c-766d-4226-b36b-6821b3d1c380','22222222-2222-2222-2222-222222222222','recibo','F001','00021','2025-10-25',NULL,NULL,NULL,120.00,21.60,141.60,'PEN','pendiente',NULL,NULL,NULL,NULL,21.60,'2025-10-25 09:39:54','2025-10-25 09:39:54'),('99459f44-b68a-4782-b063-018ef3560f5d','22222222-2222-2222-2222-222222222222','boleta','B001','000001','2025-10-25',NULL,NULL,NULL,0.01,0.00,0.01,'PEN','pagado','Corriente','551d2f94-aedd-11f0-bdea-19277bf14894',NULL,NULL,0.00,'2025-10-25 13:43:34','2025-10-25 13:43:34'),('aaaa1111-aaaa-1111-aaaa-111111111111','11111111-1111-1111-1111-111111111111','FA','F001','000123','2025-09-01',NULL,'OC-2025-001','Compra de laptops',5000.00,900.00,5900.00,'PEN','pendiente',NULL,NULL,NULL,NULL,0.00,'2025-10-22 00:13:28','2025-10-22 00:13:28'),('b1d6d2ac-e3e0-48b7-82b3-be24ec684297','426f2f03-be2d-4fca-a4e9-4f37e1a631a7','factura','F001','000006','2025-10-25',NULL,NULL,NULL,806.00,145.08,951.08,'PEN','pagado','Capital','551de1a0-aedd-11f0-bdea-19277bf14894',NULL,NULL,0.00,'2025-10-25 18:12:45','2025-10-25 18:12:45'),('b4b64f83-0c9e-4c2d-8aec-3bf7cb507b55','22222222-2222-2222-2222-222222222222','factura','F001','000003','2025-10-25',NULL,NULL,NULL,120.00,21.60,141.60,'PEN','pagado','Corriente','551d2f94-aedd-11f0-bdea-19277bf14894',NULL,NULL,0.00,'2025-10-25 14:26:09','2025-10-25 14:26:09'),('b736eab3-e256-4ef0-8318-d6a75c5892f7','22222222-2222-2222-2222-222222222222','factura','F001','000001','2025-10-25',NULL,NULL,NULL,10.00,1.80,11.80,'PEN','pagado','Corriente','551d2f94-aedd-11f0-bdea-19277bf14894',NULL,NULL,0.00,'2025-10-25 10:53:57','2025-10-25 10:53:57'),('bbbb2222-bbbb-2222-bbbb-222222222222','22222222-2222-2222-2222-222222222222','BV','B001','000456','2025-09-05',NULL,NULL,'Compra de útiles escolares',800.00,144.00,944.00,'PEN','pendiente',NULL,NULL,NULL,NULL,0.00,'2025-10-22 00:13:28','2025-10-22 00:13:28'),('cccc3333-cccc-3333-cccc-333333333333','33333333-3333-3333-3333-333333333333','FA','F002','000789','2025-09-10',NULL,'OC-2025-002','Servicios de consultoría',1200.00,216.00,1416.00,'USD','pendiente',NULL,NULL,NULL,NULL,0.00,'2025-10-22 00:13:28','2025-10-22 00:13:28'),('cef3af78-f3f0-4ffb-9dd5-c6b928bc29bb','426f2f03-be2d-4fca-a4e9-4f37e1a631a7','factura','F001','000004','2025-10-25',NULL,NULL,'sdas',120.00,21.60,141.60,'PEN','pagado','Corriente','551d2f94-aedd-11f0-bdea-19277bf14894',NULL,NULL,0.00,'2025-10-25 17:52:31','2025-10-25 17:52:31'),('e23b2260-104e-45ad-9e3a-6b1cfbe0581c','22222222-2222-2222-2222-222222222222','ticket','T001','000003','2025-10-25',NULL,NULL,NULL,0.02,0.00,0.02,'PEN','pagado','Corriente','551d2f94-aedd-11f0-bdea-19277bf14894',NULL,NULL,0.00,'2025-10-25 13:18:58','2025-10-25 13:18:58'),('eaaa48cb-b13d-4ffa-9c90-cc47ab082951','33333333-3333-3333-3333-333333333333','recibo','F001','002','2025-10-25',NULL,NULL,NULL,40.00,7.20,47.20,'PEN','pendiente',NULL,NULL,NULL,NULL,7.20,'2025-10-25 09:28:40','2025-10-25 09:28:40'),('ec244df8-415c-486d-91dd-719791b9d7b3','22222222-2222-2222-2222-222222222222','ticket','T001','000002','2025-10-25',NULL,NULL,NULL,120.00,21.60,141.60,'PEN','pendiente','Corriente','551d2f94-aedd-11f0-bdea-19277bf14894',NULL,NULL,21.60,'2025-10-25 13:18:08','2025-10-25 13:18:08'),('ed1b62e6-ec2c-478a-a95d-1c2835abba56','33333333-3333-3333-3333-333333333333','ticket','T001','000001','2025-10-25',NULL,NULL,' mnj, k ',908.00,163.44,1071.44,'PEN','pendiente','Corriente','551d2f94-aedd-11f0-bdea-19277bf14894',NULL,NULL,251.44,'2025-10-25 11:38:24','2025-10-26 10:02:43'),('ee0f773f-630a-4735-ba3d-df63fbef084f','22222222-2222-2222-2222-222222222222','factura','F001','000010','2025-10-26',NULL,NULL,NULL,130.00,23.40,153.40,'PEN','pagado','Extraordinario','551de312-aedd-11f0-bdea-19277bf14894',NULL,NULL,0.00,'2025-10-26 00:06:55','2025-10-26 00:06:55'),('fca9d905-ef8b-4ecd-af20-04ec1a2392d6','426f2f03-be2d-4fca-a4e9-4f37e1a631a7','factura','F001','000005','2025-10-25',NULL,NULL,NULL,120.00,21.60,141.60,'PEN','pagado','Corriente','551d2f94-aedd-11f0-bdea-19277bf14894',NULL,NULL,0.00,'2025-10-25 17:57:23','2025-10-25 17:57:23'),('fe74d12e-2ecc-4480-85d5-cdfb418f5534','33333333-3333-3333-3333-333333333333','ticket','T001','000005','2025-10-31',NULL,NULL,NULL,60.00,10.80,70.80,'PEN','pendiente','Corriente','551d2f94-aedd-11f0-bdea-19277bf14894',NULL,NULL,10.80,'2025-10-31 02:08:10','2025-10-31 02:08:10');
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
            id, modulo, accion, entidad_tipo, entidad_id, 
            descripcion, datos_previos, datos_nuevos, created_at
        ) VALUES (
            UUID(), 
            'egresos', 
            'cambio_estado', 
            'egreso', 
            NEW.idegreso,
            CONCAT('Cambio de estado de ', OLD.estado, ' a ', NEW.estado),
            JSON_OBJECT('estado', OLD.estado),
            JSON_OBJECT('estado', NEW.estado),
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
INSERT INTO `egreso_categorias` VALUES ('551d2f94-aedd-11f0-bdea-19277bf14894','COR-001','Servicios Básicos','Corriente',NULL,'blue',0,0.00,1,'2025-10-22 00:23:28','2025-10-22 00:23:28'),('551dda2a-aedd-11f0-bdea-19277bf14894','COR-002','Mantenimiento','Corriente',NULL,'blue',1,0.00,1,'2025-10-22 00:23:28','2025-10-22 00:23:28'),('551dde26-aedd-11f0-bdea-19277bf14894','COR-003','Suministros Oficina','Corriente',NULL,'blue',0,0.00,1,'2025-10-22 00:23:28','2025-10-22 00:23:28'),('551ddfd4-aedd-11f0-bdea-19277bf14894','CAP-001','Infraestructura','Capital',NULL,'green',1,0.00,1,'2025-10-22 00:23:28','2025-10-22 00:23:28'),('551de1a0-aedd-11f0-bdea-19277bf14894','CAP-002','Equipamiento','Capital',NULL,'green',1,0.00,1,'2025-10-22 00:23:28','2025-10-22 00:23:28'),('551de312-aedd-11f0-bdea-19277bf14894','EXT-001','Eventos Especiales','Extraordinario',NULL,'yellow',1,0.00,1,'2025-10-22 00:23:28','2025-10-22 00:23:28'),('551de466-aedd-11f0-bdea-19277bf14894','EXT-002','Emergencias','Extraordinario',NULL,'yellow',1,0.00,1,'2025-10-22 00:23:28','2025-10-22 00:23:28'),('551de5b0-aedd-11f0-bdea-19277bf14894','FOR-001','Capacitación Hermanos','Formación',NULL,'purple',1,0.00,1,'2025-10-22 00:23:28','2025-10-22 00:23:28'),('551de7cc-aedd-11f0-bdea-19277bf14894','COM-001','Material Comunicación','Comunicación',NULL,'red',0,0.00,1,'2025-10-22 00:23:28','2025-10-22 00:23:28'),('551de8b2-aedd-11f0-bdea-19277bf14894','FES-001','Procesiones','Festividades',NULL,'orange',1,0.00,1,'2025-10-22 00:23:28','2025-10-22 00:23:28');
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
INSERT INTO `egreso_solicitudes` VALUES ('0092226b-e9ce-4cee-8442-0dfdb93298c0','SOL-2025-0003','1295a33f-1b98-4990-be28-59898ce3c7d6','Arturo Ticona Apaco','22222222-2222-2222-2222-222222222222','Distribuidora de Útiles SAC','Capital','Equipamiento',NULL,'asdsa',12.00,0.00,'PEN',1.000,NULL,NULL,'normal','media',NULL,NULL,'transferencia',1,'borrador',1,NULL,NULL,NULL,NULL,NULL,NULL,'2025-10-25 15:28:36','2025-10-25 17:02:13',NULL),('72045382-41cb-4271-a2b8-4350f3a4cc77','SOL-2025-0004','1295a33f-1b98-4990-be28-59898ce3c7d6','Arturo Ticona Apaco','22222222-2222-2222-2222-222222222222','Distribuidora de Útiles SAC','Formacion','Eventos Especiales',NULL,'weqweqw',20.00,0.00,'PEN',1.000,'asdasdsa',NULL,'normal','media',NULL,NULL,'transferencia',1,'borrador',2,NULL,NULL,NULL,NULL,NULL,NULL,'2025-10-25 15:42:04','2025-10-26 08:23:22',NULL),('a03ac24e-aee1-11f0-bdea-19277bf14894','SOL-2025-TEST01','1295a33f-1b98-4990-be28-59898ce3c7d6','Usuario de Prueba',NULL,NULL,'Corriente','Servicios',NULL,'Solicitud de prueba para servicios generales',500.00,0.00,'PEN',1.000,NULL,NULL,'normal','media',NULL,NULL,'transferencia',1,'pendiente',1,NULL,NULL,NULL,NULL,NULL,NULL,'2025-10-22 00:54:12','2025-10-22 00:54:12',NULL),('c4594a12-5b66-4dcf-b42f-c3cad6276e22','SOL-2025-0002','1295a33f-1b98-4990-be28-59898ce3c7d6','Arturo Ticona Apaco','426f2f03-be2d-4fca-a4e9-4f37e1a631a7','Arturo Ticona','Capital','Infraestructura',NULL,'sadsad',12.00,0.00,'PEN',1.000,'dsabdjaskndjkasdsa',NULL,'normal','media','2025-11-01',NULL,'transferencia',1,'rechazado',2,NULL,NULL,'1295a33f-1b98-4990-be28-59898ce3c7d6','2025-10-26 03:20:43','njknjk',NULL,'2025-10-25 15:09:03','2025-10-26 08:20:43',NULL),('d5776a82-5053-4329-ad0a-03042dac8785','SOL-2025-0006','1295a33f-1b98-4990-be28-59898ce3c7d6','Arturo Ticona Apaco','22222222-2222-2222-2222-222222222222','Distribuidora de Útiles SAC','Capital','Infraestructura',NULL,'mkl',4000.00,0.00,'PEN',1.000,'bnjknjk',NULL,'alta','media','2025-11-02',NULL,'transferencia',1,'aprobado',3,'1295a33f-1b98-4990-be28-59898ce3c7d6','2025-10-26 06:16:34',NULL,NULL,NULL,NULL,'2025-10-26 08:26:12','2025-10-26 11:16:34','1295a33f-1b98-4990-be28-59898ce3c7d6'),('e23da70d-f698-4851-bf63-1c62f191f652','SOL-2025-0005','1295a33f-1b98-4990-be28-59898ce3c7d6','Arturo Ticona Apaco','33333333-3333-3333-3333-333333333333','Juan Pérez','Capital','Material Comunicación',NULL,'dsadsa',1220.00,0.00,'PEN',1.000,'dsadas',NULL,'normal','media','2025-10-25',NULL,'transferencia',1,'aprobado',3,'1295a33f-1b98-4990-be28-59898ce3c7d6','2025-10-25 22:58:08',NULL,NULL,NULL,NULL,'2025-10-25 20:25:30','2025-10-26 03:58:08','1295a33f-1b98-4990-be28-59898ce3c7d6');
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
INSERT INTO `egreso_solicitudes_documentos` VALUES ('31746c0e-b1b9-11f0-8166-141942013e34','72045382-41cb-4271-a2b8-4350f3a4cc77','Captura de pantalla 2025-10-23 a la(s) 1.48.44 p. m..png','/uploads/solicitudes/cd204868-801e-46aa-b73c-fdb519339547.png','image/png',993561,NULL,'2025-10-25 15:42:20'),('cb1e97a4-b1e0-11f0-9015-029f1794a372','e23da70d-f698-4851-bf63-1c62f191f652','Captura de pantalla 2025-10-25 a la(s) 6.59.48 a. m..png','/uploads/solicitudes/de3b8968-70b3-49a2-be9c-bb807e8f6c8c.png','image/png',297795,NULL,'2025-10-25 20:25:48'),('dc07156a-b1b7-11f0-8166-141942013e34','c4594a12-5b66-4dcf-b42f-c3cad6276e22','Captura de pantalla 2025-10-24 a la(s) 12.06.01 a. m..png','/uploads/solicitudes/6140a8bf-fc67-49f4-9f65-a3ebe7601358.png','image/png',205825,NULL,'2025-10-25 15:32:47');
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
INSERT INTO `empresa` VALUES ('0b1c2d3e-4f5a-6b7c-8d9e-0f1a2b3c4d5e','20999900001','Consultora Ambiental EcoPlan S.A.C.','Sociedad Anónima Cerrada','EcoPlan','HABIDO','ACTIVO','2021-08-09','Moquegua','Mariscal Nieto','Moquegua','Jr. Ayacucho 300, Moquegua','2025-09-15 10:00:00'),('0d1e2f3a-4b5c-6d7e-8f9a-0b1c2d3e4f5a','20888999001','Industrias Alimenticias San Jorge S.A.','Sociedad Anónima','San Jorge','HABIDO','ACTIVO','2012-11-27','Junín','Huancayo','El Tambo','Av. Ferrocarril 333, Huancayo','2025-09-15 10:00:00'),('123e4567-e89b-12d3-a456-426614174000','20678912345','Servicios Globales del Sur S.A.','Sociedad Anónima','GlobalSur','HABIDO','ACTIVO','2018-11-10','Cusco','Cusco','Wanchaq','Av. Cultura 890, Wanchaq','2025-09-15 09:30:00'),('1a2b3c4d-5e6f-7a8b-9c0d-1e2f3a4b5c6d','20812345678','Tecnología Innovadora S.A.C.','Sociedad Anónima Cerrada','TecnoInnova','HABIDO','ACTIVO','2017-04-12','Lima','Lima','San Isidro','Av. Javier Prado 999, San Isidro','2025-09-15 10:00:00'),('1e2f3a4b-5c6d-7e8f-9a0b-1c2d3e4f5a6b','20999000112','Panadería El Trigo de Oro E.I.R.L.','Empresa Individual de Responsabilidad Limitada','Trigo de Oro','HABIDO','ACTIVO','2015-09-01','Puno','Puno','Puno','Jr. Lima 120, Puno','2025-09-15 10:00:00'),('2b3c4d5e-6f7a-8b9c-0d1e-2f3a4b5c6d7e','20923456789','Editorial Los Andes S.A.','Sociedad Anónima','Ediciones Andes','HABIDO','ACTIVO','2013-09-25','Cusco','Cusco','San Blas','Calle Hatunrumiyoc 321, Cusco','2025-09-15 10:00:00'),('2f3a4b5c-6d7e-8f9a-0b1c-2d3e4f5a6b7c','20111122223','Academia Preuniversitaria Alfa S.A.C.','Sociedad Anónima Cerrada','Alfa Pre','NO HABIDO','BAJA DEFINITIVA','2017-03-10','Huánuco','Huánuco','Amarilis','Jr. Huallayco 450, Huánuco','2025-09-15 10:00:00'),('3a4b5c6d-7e8f-9a0b-1c2d-3e4f5a6b7c8d','20222233334','Servicios Contables Integrales S.R.L.','Sociedad de Responsabilidad Limitada','ServiCont','HABIDO','ACTIVO','2010-04-04','San Martín','Moyobamba','Moyobamba','Jr. Callao 230, Moyobamba','2025-09-15 10:00:00'),('3c4d5e6f-7a8b-9c0d-1e2f-3a4b5c6d7e8f','20111222334','Transporte Rápido E.I.R.L.','Empresa Individual de Responsabilidad Limitada','Rápido Express','HABIDO','ACTIVO','2019-06-07','Lambayeque','Chiclayo','José Leonardo Ortiz','Av. Bolognesi 450, Chiclayo','2025-09-15 10:00:00'),('4b5c6d7e-8f9a-0b1c-2d3e-4f5a6b7c8d9e','20333344445','Ferretería El Martillo S.A.C.','Sociedad Anónima Cerrada','FerreMartillo','HABIDO','ACTIVO','2018-02-08','Ancash','Huaraz','Independencia','Av. Luzuriaga 100, Huaraz','2025-09-15 10:00:00'),('4d5e6f7a-8b9c-0d1e-2f3a-4b5c6d7e8f9a','20222333445','Consultora Empresarial del Norte S.R.L.','Sociedad de Responsabilidad Limitada','CEN Consultores','NO HABIDO','SUSPENDIDO','2016-02-14','La Libertad','Trujillo','Trujillo','Jr. Independencia 120, Trujillo','2025-09-15 10:00:00'),('550e8400-e29b-41d4-a716-446655440000','20123456789','Comercial Andina S.A.C.','Sociedad Anónima Cerrada','Andina Market','HABIDO','ACTIVO','2010-05-15','Lima','Lima','Miraflores','Av. Larco 123, Miraflores','2025-09-15 09:30:00'),('5c6d7e8f-9a0b-1c2d-3e4f-5a6b7c8d9e0f','20444455556','Boutique Fashion Lima S.A.C.','Sociedad Anónima Cerrada','Fashion Lima','HABIDO','ACTIVO','2016-12-01','Lima','Lima','San Borja','Av. San Luis 230, San Borja','2025-09-15 10:00:00'),('5e6f7a8b-9c0d-1e2f-3a4b-5c6d7e8f9a0b','20333444556','Clínica Vida y Salud S.A.C.','Sociedad Anónima Cerrada','Vida Salud','HABIDO','ACTIVO','2011-08-30','Arequipa','Arequipa','Yanahuara','Av. Ejercito 670, Yanahuara','2025-09-15 10:00:00'),('6d7e8f9a-0b1c-2d3e-4f5a-6b7c8d9e0f1a','20555566667','Restaurante El Buen Sabor S.A.C.','Sociedad Anónima Cerrada','Buen Sabor','HABIDO','ACTIVO','2019-09-15','Ica','Ica','Ica','Av. San Martín 560, Ica','2025-09-15 10:00:00'),('6f7a8b9c-0d1e-2f3a-4b5c-6d7e8f9a0b1c','20444555667','Supermercados El Sol S.A.','Sociedad Anónima','SolMarket','HABIDO','ACTIVO','2009-10-20','Piura','Piura','Piura','Av. Grau 1500, Piura','2025-09-15 10:00:00'),('6f9619ff-8b86-d011-b42d-00cf4fc964ff','20567891234','Inversiones Pacífico E.I.R.L.','Empresa Individual de Responsabilidad Limitada','Pacífico Inversiones','HABIDO','ACTIVO','2015-03-22','Arequipa','Arequipa','Cayma','Calle Los Pinos 450, Cayma','2025-09-15 09:30:00'),('7a8b9c0d-1e2f-3a4b-5c6d-7e8f9a0b1c2d','20555666778','Hoteles del Pacífico S.A.C.','Sociedad Anónima Cerrada','Pacífico Inn','HABIDO','ACTIVO','2014-01-05','Tacna','Tacna','Tacna','Av. Bolognesi 654, Tacna','2025-09-15 10:00:00'),('7e8f9a0b-1c2d-3e4f-5a6b-7c8d9e0f1a2b','20666677778','Agroindustrial Los Olivos S.A.C.','Sociedad Anónima Cerrada','Los Olivos Agro','HABIDO','ACTIVO','2014-07-20','Ucayali','Coronel Portillo','Pucallpa','Carretera Federico Basadre Km 8, Pucallpa','2025-09-15 10:00:00'),('8b9c0d1e-2f3a-4b5c-6d7e-8f9a0b1c2d3e','20666777889','Distribuidora Norteña S.R.L.','Sociedad de Responsabilidad Limitada','Disnor','HABIDO','ACTIVO','2020-07-11','Cajamarca','Cajamarca','Cajamarca','Jr. 2 de Mayo 567, Cajamarca','2025-09-15 10:00:00'),('8d12f6c2-3b9d-4a2e-94de-7b5c9e2d12f4','20789123456','Agroexportadora Valle Verde S.A.C.','Sociedad Anónima Cerrada','Valle Verde Export','NO HABIDO','SUSPENDIDO','2020-01-18','Piura','Piura','Catacaos','Carretera Piura–Catacaos Km 5, Catacaos','2025-09-15 09:30:00'),('8f9a0b1c-2d3e-4f5a-6b7c-8d9e0f1a2b3c','20777788889','Consultora Digital Andes S.A.C.','Sociedad Anónima Cerrada','Andes Digital','NO HABIDO','SUSPENDIDO','2017-11-11','Ayacucho','Huamanga','Ayacucho','Jr. 28 de Julio 180, Ayacucho','2025-09-15 10:00:00'),('9a0b1c2d-3e4f-5a6b-7c8d-9e0f1a2b3c4d','20888899990','Servicios Médicos Integral Salud S.A.','Sociedad Anónima','Integral Salud','HABIDO','ACTIVO','2012-06-02','Madre de Dios','Tambopata','Puerto Maldonado','Av. León Velarde 420, Puerto Maldonado','2025-09-15 10:00:00'),('9c0d1e2f-3a4b-5c6d-7e8f-9a0b1c2d3e4f','20777888990','Agencia de Viajes Mundo Tours S.A.C.','Sociedad Anónima Cerrada','Mundo Tours','HABIDO','ACTIVO','2018-05-18','Loreto','Maynas','Iquitos','Calle Prospero 120, Iquitos','2025-09-15 10:00:00'),('9f8c7b6a-5432-4d1e-9876-1234567890ab','20456789123','Constructora AndePerú S.R.L.','Sociedad de Responsabilidad Limitada','AndePerú','HABIDO','ACTIVO','2012-07-05','La Libertad','Trujillo','Victor Larco Herrera','Av. Mansiche 234, Trujillo','2025-09-15 09:30:00');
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
INSERT INTO `estados` VALUES ('70561e18-a9d0-11f0-8610-010f4b4a9301','HABILITADO','Habilitado','Hermano activo con todos los derechos y obligaciones','HABILITADO',1,0,1,1,'2025-10-15 14:08:35','2025-10-16 10:23:29'),('70564406-a9d0-11f0-8610-010f4b4a9301','LICENCIA','En Licencia','Hermano con licencia temporal por motivos justificados','LICENCIA',0,1,2,1,'2025-10-15 14:08:35','2025-10-15 14:08:35'),('7056462c-a9d0-11f0-8610-010f4b4a9301','SUSPENDIDO','Suspendido','Hermano suspendido temporalmente por incumplimiento','SUSPENDIDO',0,1,3,1,'2025-10-15 14:08:35','2025-10-15 14:08:35'),('7056471c-a9d0-11f0-8610-010f4b4a9301','SEPARADO','Separado','Hermano separado temporalmente de la hermandad','SEPARADO',0,1,4,1,'2025-10-15 14:08:35','2025-10-15 14:08:35'),('705647b2-a9d0-11f0-8610-010f4b4a9301','INACTIVO','Inactivo','Hermano inactivo por falta de participación','SEPARADO',0,0,5,1,'2025-10-15 14:08:35','2025-10-15 14:08:35'),('7056483e-a9d0-11f0-8610-010f4b4a9301','EXPULSADO','Expulsado','Hermano expulsado permanentemente de la hermandad','EXPULSADO',0,1,6,1,'2025-10-15 14:08:35','2025-10-15 14:08:35'),('705648d4-a9d0-11f0-8610-010f4b4a9301','FALLECIDO','Fallecido','Hermano fallecido','FALLECIDO',0,0,7,1,'2025-10-15 14:08:35','2025-10-15 14:08:35'),('705649c4-a9d0-11f0-8610-010f4b4a9301','RETIRADO','Retirado','Hermano que se retiró voluntariamente','RETIRADO',0,0,8,1,'2025-10-15 14:08:35','2025-10-15 14:08:35');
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
INSERT INTO `evento_tipo` VALUES ('3cef2bf0-b58d-11f0-a149-aa11557a668d','CONF','Conferencia','ACTIVO','Conferencias y charlas','2025-10-30 12:37:46','2025-10-30 12:37:46','blue',NULL,0,7,0),('3cef3172-b58d-11f0-a149-aa11557a668d','REUN','Reunión','ACTIVO','Reuniones generales','2025-10-30 12:37:46','2025-10-30 12:37:46','blue',NULL,0,7,0),('3cef33de-b58d-11f0-a149-aa11557a668d','EUC','Celebración Eucarística','ACTIVO','Misas y celebraciones eucarísticas','2025-10-30 12:37:46','2025-10-30 12:37:46','blue',NULL,0,7,0),('3cef353c-b58d-11f0-a149-aa11557a668d','PROC','Procesión','ACTIVO','Procesiones religiosas','2025-10-30 12:37:46','2025-10-30 12:37:46','blue',NULL,0,7,0),('3cef3686-b58d-11f0-a149-aa11557a668d','ENS','Ensayo','ACTIVO','Ensayos de coro o grupos','2025-10-30 12:37:46','2025-10-30 12:37:46','blue',NULL,0,7,0),('3cef37b2-b58d-11f0-a149-aa11557a668d','JUNTA','Junta Directiva','ACTIVO','Reuniones de junta directiva','2025-10-30 12:37:46','2025-10-30 12:37:46','blue',NULL,0,7,0);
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
INSERT INTO `eventos` VALUES ('049e7465-399c-429e-bfe7-04be68949623','EUC','Celebración Eucarística','qwewqe','asdsamomomolñññ','2025-11-14',NULL,'10:00:00','15:00:00','1295a33f-1b98-4990-be28-59898ce3c7d6',0,0,100,NULL,'programado','2025-11-12 00:40:52','2025-11-12 00:40:52',0,NULL,0.00,'a52328ac-af66-11f0-bc4c-ba6cee652db4'),('0987958f-83b9-45c1-8bd1-984ee2a3ff16','REUN','Reunión','dzczx','asczxc','2025-11-14','a52328ac-af66-11f0-bc4c-ba6cee652db4','08:00:00','13:00:00','d47500e4-5ed9-4a36-828a-4d3a4c245c90',1,1,50,NULL,'programado','2025-11-11 10:24:32','2025-11-11 10:24:32',0,NULL,0.00,NULL),('0e511ef7-4f59-4db5-b64b-be7177d37419','ENS','Ensayo','sdfdsdf','dsadsadas','2025-11-14',NULL,'04:00:00',NULL,NULL,0,1,12,NULL,'programado','2025-11-11 16:52:18','2025-11-11 16:52:18',0,NULL,0.00,NULL),('1d9f9f4b-1633-4238-9a99-5d75ffd985b5','JUNTA','Junta Directiva','zxcxz','czxcxz','2025-11-14','a523223a-af66-11f0-bc4c-ba6cee652db4','00:12:00','15:33:00','0142f3e0-1ec8-4092-af52-1e8e45b781fd',1,1,NULL,NULL,'programado','2025-11-10 11:30:23','2025-11-10 11:30:23',0,NULL,0.00,NULL),('324e599f-2983-40b7-a257-321fc14b9a76','JUNTA','Junta Directiva','dasdsazxc','sdasdas','2025-11-12','55216780-aedd-11f0-bdea-19277bf14894','00:00:00',NULL,NULL,0,1,300,NULL,'programado','2025-11-11 13:53:13','2025-11-11 13:53:13',0,NULL,0.00,NULL),('3d2ad816-337f-4b51-b236-1e80cb978cf0','CONF','Conferencia','asd','dsad','2025-10-30','a523223a-af66-11f0-bc4c-ba6cee652db4','00:12:00','12:12:00','1295a33f-1b98-4990-be28-59898ce3c7d6',1,1,12,NULL,'programado','2025-10-30 17:12:07','2025-10-30 17:12:07',0,NULL,0.00,NULL),('73ca5446-6f0a-468e-8567-26916b2b0188','EUC','Celebración Eucarística','eeter','sdfds','2025-11-14','a52328ac-af66-11f0-bc4c-ba6cee652db4','17:00:00','20:00:00','d47500e4-5ed9-4a36-828a-4d3a4c245c90',1,1,100,NULL,'programado','2025-11-11 10:23:14','2025-11-11 10:23:14',0,NULL,0.00,NULL),('82d82b0e-1806-4e2a-a168-8a41eb38cf17','CONF','Conferencia','dsadsa','dsadsa','2025-11-15','55216780-aedd-11f0-bdea-19277bf14894','09:00:00',NULL,NULL,0,1,300,NULL,'programado','2025-11-11 11:34:48','2025-11-11 11:34:48',0,NULL,0.00,NULL),('83d69155-36bd-42a8-b6b9-0036d2ec45d2','EUC','Celebración Eucarística','dasdas','xczcxz','2025-11-11','55216780-aedd-11f0-bdea-19277bf14894','09:00:00','17:00:00','d47500e4-5ed9-4a36-828a-4d3a4c245c90',1,1,200,NULL,'programado','2025-11-11 10:20:51','2025-11-11 10:20:51',0,NULL,0.00,NULL),('9825f077-7853-42df-b92b-ad0f8f10d010','ENS','Ensayo','dasdsa','dsadsa','2025-11-20','55216780-aedd-11f0-bdea-19277bf14894','08:00:00','15:00:00','d47500e4-5ed9-4a36-828a-4d3a4c245c90',1,1,300,NULL,'programado','2025-11-18 16:54:12','2025-11-18 22:34:04',1,NULL,0.00,NULL),('bb40f03e-e04a-4427-983f-e53196794c59','CONF','Conferencia','ddas','asdas','2025-11-01','55216780-aedd-11f0-bdea-19277bf14894','00:12:00','12:12:00','1295a33f-1b98-4990-be28-59898ce3c7d6',1,1,123,NULL,'programado','2025-10-30 18:17:08','2025-10-30 18:17:08',0,NULL,0.00,NULL),('bfd9b931-6a02-4fa8-bbaa-dcb9251bb87d','REUN','Reunión','ytyrtych','dasdsa','2025-11-15','a5231d1c-af66-11f0-bc4c-ba6cee652db4','09:00:00',NULL,NULL,0,1,80,NULL,'programado','2025-11-11 11:29:59','2025-11-11 11:29:59',0,NULL,0.00,NULL),('d6326bcd-d6bc-4629-825c-f9fa646d3df4','REUN','Reunión','asdsa','zcxzcxz','2025-11-12','a523223a-af66-11f0-bc4c-ba6cee652db4','00:00:00','17:00:00','d47500e4-5ed9-4a36-828a-4d3a4c245c90',1,1,50,NULL,'programado','2025-11-11 14:24:10','2025-11-11 14:24:10',0,NULL,0.00,NULL),('e9489e59-1298-40a1-b6e4-6b1712c3a498','PROC','Procesión','mkmlk','dsadsa','2025-11-11','55216780-aedd-11f0-bdea-19277bf14894','08:00:00','20:00:00','0142f3e0-1ec8-4092-af52-1e8e45b781fd',1,1,300,NULL,'programado','2025-11-11 10:22:13','2025-11-11 10:22:13',0,NULL,0.00,NULL),('f77386ad-9fcd-40ac-9db4-fda19a0dbfe5','ENS','Ensayo','bjkbjk','bjkjbk','2025-10-30','a52328ac-af66-11f0-bc4c-ba6cee652db4','09:00:00','10:00:00','0142f3e0-1ec8-4092-af52-1e8e45b781fd',1,1,89,NULL,'programado','2025-10-30 18:19:41','2025-10-30 18:19:41',0,NULL,0.00,NULL),('faa9f970-60c4-4dad-b8a5-a2a440e90732','EUC','Celebración Eucarística','xvxc','dsadsa','2025-11-13','a52328ac-af66-11f0-bc4c-ba6cee652db4','08:00:00',NULL,NULL,0,1,120,NULL,'programado','2025-11-11 11:23:13','2025-11-11 11:23:13',0,NULL,0.00,NULL);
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
INSERT INTO `eventos_asistencias` VALUES ('a65551ce-bee2-11f0-bd5a-e92d212244f2','1d9f9f4b-1633-4238-9a99-5d75ffd985b5','0950c1a0-949a-4999-bd97-f4f8b2cfd792',1,'manual','2025-11-11 09:41:51',NULL,'2025-11-11 09:41:51','2025-11-11 09:41:51'),('f509a17b-b552-4283-b4c8-e986f90dab24','9825f077-7853-42df-b92b-ad0f8f10d010','0950c1a0-949a-4999-bd97-f4f8b2cfd792',1,'qr','2025-11-18 22:34:04',NULL,'2025-11-18 22:34:04','2025-11-18 22:34:04');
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
INSERT INTO `eventos_configuracion_documentos` VALUES ('c4e3385a-be5f-11f0-bd5a-e92d212244f2','TUNICA_MORADA','Túnica morada oficial','Túnica morada oficial de la hermandad','requisito',1,1,'2025-11-10 18:04:58','2025-11-10 18:04:58'),('c4e35e48-be5f-11f0-bd5a-e92d212244f2','CREDENCIAL','Credencial de hermano','Credencial vigente de identificación','requisito',1,1,'2025-11-10 18:04:58','2025-11-10 18:04:58'),('c4e382ba-be5f-11f0-bd5a-e92d212244f2','MASCARILLA','Mascarilla (opcional)','Mascarilla de protección','requisito',0,1,'2025-11-10 18:04:58','2025-11-10 18:04:58'),('c4e385a8-be5f-11f0-bd5a-e92d212244f2','AGUA','Agua para hidratación','Botella de agua personal','requisito',0,1,'2025-11-10 18:04:58','2025-11-10 18:04:58');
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
INSERT INTO `eventos_solicitudes` VALUES ('6d218f41-78ac-4aea-803c-11652d440c6f','ieopqwieopqw','dsamxcvxcnm, zkclnzklnaksldasl','2025-11-13','13:00:00','17:00:00','7e46b578-c0c0-4308-b45d-22f73008c322','1295a33f-1b98-4990-be28-59898ce3c7d6',NULL,0,0,NULL,'mmcznxcklasjdklas','pendiente',NULL,NULL,NULL,NULL,NULL,NULL,'2025-11-11 18:31:02','2025-11-11 23:32:09'),('7e1dadc7-b570-4843-80cb-1740ebf6adef','vbnvbvnbn','asdasdas','2025-11-13','09:00:00','15:00:00','55216780-aedd-11f0-bdea-19277bf14894','1295a33f-1b98-4990-be28-59898ce3c7d6','JUNTA',0,0,50,'dsad','rechazado',NULL,'1295a33f-1b98-4990-be28-59898ce3c7d6',NULL,'jbkbmbn',NULL,'2025-11-12 00:45:37','2025-11-11 23:42:02','2025-11-12 00:45:37'),('babf903c-6dff-4562-ae70-67046dfb0930','qwewqe','asdsamomomolñññ','2025-11-14','10:00:00','15:00:00','a52328ac-af66-11f0-bc4c-ba6cee652db4','1295a33f-1b98-4990-be28-59898ce3c7d6','EUC',0,0,100,'sdasd','aprobado','1295a33f-1b98-4990-be28-59898ce3c7d6',NULL,'049e7465-399c-429e-bfe7-04be68949623',NULL,'2025-11-12 00:40:52',NULL,'2025-11-12 00:09:10','2025-11-12 00:40:52'),('bb987214-8608-46e2-be6e-144b7655ba71','asdasdsadas','dsadasdsad','2025-11-12','10:00:00','14:00:00','55216780-aedd-11f0-bdea-19277bf14894','1295a33f-1b98-4990-be28-59898ce3c7d6',NULL,0,0,NULL,'dsadsa','pendiente',NULL,NULL,NULL,NULL,NULL,NULL,'2025-11-11 18:22:58','2025-11-11 18:22:58'),('fbe83585-20f9-425d-b7c1-a9dd9652d8ec','mckxzmcpasop','sadmoapdmopaas','2025-11-13','09:00:00','22:00:00','55216780-aedd-11f0-bdea-19277bf14894','1295a33f-1b98-4990-be28-59898ce3c7d6',NULL,0,0,NULL,'dmkmasldmsañ','pendiente',NULL,NULL,NULL,NULL,NULL,NULL,'2025-11-11 18:28:37','2025-11-11 18:28:37');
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
INSERT INTO `fiscalizacion_actividades` VALUES ('22cf07c3-d6aa-4bb3-a37a-6ca8b05ae77d','9b9a7824-9659-475a-95a0-4fd33fc7af59','Martin Tin','fiscalizacion_seguimientos','CREATE','seguimiento','1aacffed-9f72-41dd-9ad0-d9e9a94da615','dsadsa','Nuevo seguimiento agregado al caso',NULL,NULL,NULL,NULL,'2025-11-14 03:54:41'),('7b72492d-8a06-4eaf-854d-e48fe4a337ca','1295a33f-1b98-4990-be28-59898ce3c7d6','Evaluador','fiscalizacion_revocaciones','UPDATE','revocacion','b634ddfa-cb41-4a2d-b490-562c61b171ad','Revocación aprobada','Revocación aprobada',NULL,NULL,NULL,NULL,'2025-11-17 17:10:53'),('acd28e17-a802-481f-accb-0d4efd41337b','1295a33f-1b98-4990-be28-59898ce3c7d6','Evaluador','fiscalizacion_revocaciones','UPDATE','revocacion','cd6f21fa-3b53-44c4-b05d-13ea1534f852','Revocación rechazada','Revocación rechazada',NULL,NULL,NULL,NULL,'2025-11-17 17:08:51'),('af254a5a-c119-11f0-ac12-4f6f3feeeedb','system','Sistema','fiscalizacion_evidencias','DELETE','evidencia','721495a7-b8f7-4d58-b188-28cf93903bbf','Captura de pantalla 2025-11-13 a la(s) 1.28.50 p. m._1763096352491.png','Evidencia eliminada',NULL,NULL,NULL,NULL,'2025-11-14 05:20:50'),('b1047194-c113-11f0-ac12-4f6f3feeeedb','system','Sistema','fiscalizacion_evidencias','DELETE','evidencia','39f76206-ca72-46a3-936b-496a28b44979','lien2015_1763092445840.pdf','Evidencia eliminada',NULL,NULL,NULL,NULL,'2025-11-14 04:37:56'),('b190132e-c119-11f0-ac12-4f6f3feeeedb','system','Sistema','fiscalizacion_evidencias','DELETE','evidencia','7a8429af-c51a-4184-bcb4-53c1fb720532','Captura de pantalla 2025-11-13 a la(s) 1.28.50 p. m._1763091999480.png','Evidencia eliminada',NULL,NULL,NULL,NULL,'2025-11-14 05:20:54'),('ba35fe50-2946-4465-bb66-900bb7b70957','3fba36e2-1752-4d74-bbdb-497a95a4141f','Carlos Rodríguez','fiscalizacion_revocaciones','CREATE','revocacion','b634ddfa-cb41-4a2d-b490-562c61b171ad','Revocación para sanción o1wbob8ye','Nueva solicitud de revocación creada',NULL,NULL,NULL,NULL,'2025-11-17 17:10:42'),('c7qwifup0','1295a33f-1b98-4990-be28-59898ce3c7d6','Fiscalizador','fiscalizacion_casos','CREATE','caso','5c52f4srq','dsadsa','Nuevo caso de fiscalización creado',NULL,NULL,NULL,NULL,'2025-11-13 15:49:38'),('e9hx1xs8u','1295a33f-1b98-4990-be28-59898ce3c7d6','Fiscalizador','fiscalizacion_sanciones','CREATE','sancion','o1wbob8ye','Sanción aplicada','Sanción aplicada al caso',NULL,NULL,NULL,NULL,'2025-11-14 15:55:13'),('f97908fc-8c8e-4e44-9570-c7eddb922cd0','3fba36e2-1752-4d74-bbdb-497a95a4141f','Carlos Rodríguez','fiscalizacion_revocaciones','CREATE','revocacion','cd6f21fa-3b53-44c4-b05d-13ea1534f852','Revocación para sanción o1wbob8ye','Nueva solicitud de revocación creada',NULL,NULL,NULL,NULL,'2025-11-17 16:18:07'),('goh4wlgyf','1295a33f-1b98-4990-be28-59898ce3c7d6','Fiscalizador','fiscalizacion_casos','CREATE','caso','49690ff9-0f0c-44cf-a9db-25bee272fa93','xczxcxz','Nuevo caso de fiscalización creado',NULL,NULL,NULL,NULL,'2025-11-13 16:15:29'),('npm7ubk2c','1295a33f-1b98-4990-be28-59898ce3c7d6','Fiscalizador','fiscalizacion_casos','CREATE','caso','djdvdwuwa','dsadsa','Nuevo caso de fiscalización creado',NULL,NULL,NULL,NULL,'2025-11-13 15:40:58'),('wnbwvy2ns','1295a33f-1b98-4990-be28-59898ce3c7d6','Fiscalizador','fiscalizacion_casos','CREATE','caso','45h89hvyq','dasdsa','Nuevo caso de fiscalización creado',NULL,NULL,NULL,NULL,'2025-11-13 15:48:33');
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
  `estado` enum('investigacion','sancionado','resuelto','archivado') COLLATE utf8mb4_unicode_ci DEFAULT 'investigacion',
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
INSERT INTO `fiscalizacion_casos` VALUES ('45h89hvyq','dasdsa','dasd','9297916f-ccd0-442a-a4f7-514780ed4b71','1295a33f-1b98-4990-be28-59898ce3c7d6','1295a33f-1b98-4990-be28-59898ce3c7d6','2025-11-13','2025-11-13','','investigacion','leve','','',0,'2025-11-13 15:48:33','2025-11-13 15:48:33','1295a33f-1b98-4990-be28-59898ce3c7d6'),('49690ff9-0f0c-44cf-a9db-25bee272fa93','xczxcxz','dsadsad','3fba36e2-1752-4d74-bbdb-497a95a4141f','1295a33f-1b98-4990-be28-59898ce3c7d6','1295a33f-1b98-4990-be28-59898ce3c7d6','2025-11-13','2025-11-13','','investigacion','leve','','',1,'2025-11-13 16:15:29','2025-11-14 15:55:13','1295a33f-1b98-4990-be28-59898ce3c7d6'),('5c52f4srq','dsadsa','dasd','9297916f-ccd0-442a-a4f7-514780ed4b71','1295a33f-1b98-4990-be28-59898ce3c7d6','1295a33f-1b98-4990-be28-59898ce3c7d6','2025-11-13','2025-11-13','','investigacion','grave','','',0,'2025-11-13 15:49:38','2025-11-13 15:49:38','1295a33f-1b98-4990-be28-59898ce3c7d6'),('djdvdwuwa','dsadsa','dsadsa','9297916f-ccd0-442a-a4f7-514780ed4b71','1295a33f-1b98-4990-be28-59898ce3c7d6','1295a33f-1b98-4990-be28-59898ce3c7d6','2025-11-13','2025-11-13','','investigacion','leve','','',0,'2025-11-13 15:40:57','2025-11-13 15:40:57','1295a33f-1b98-4990-be28-59898ce3c7d6');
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
INSERT INTO `fiscalizacion_configuraciones` VALUES ('9cc14d00-bfe8-11f0-bd5a-e92d212244f2','dias_maximo_investigacion','30','number','casos','Días máximos para completar una investigación',1,'2025-11-12 16:57:03',NULL),('9cc18ebe-bfe8-11f0-bd5a-e92d212244f2','notificar_hermano_sancion','true','boolean','notificaciones','Notificar automáticamente al hermano cuando se le aplica una sanción',1,'2025-11-12 16:57:03',NULL),('9cc19116-bfe8-11f0-bd5a-e92d212244f2','dias_revocacion_pendiente','15','number','revocaciones','Días máximos para resolver una solicitud de revocación',1,'2025-11-12 16:57:03',NULL),('9cc191fc-bfe8-11f0-bd5a-e92d212244f2','gravedad_colores','{\"leve\": \"green\", \"media\": \"yellow\", \"grave\": \"red\"}','json','ui','Colores para los niveles de gravedad',1,'2025-11-12 16:57:03',NULL);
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
INSERT INTO `fiscalizacion_evidencias` VALUES ('8b2efeaf-67b7-4403-95e5-f7faa7d5d9e5','49690ff9-0f0c-44cf-a9db-25bee272fa93','documento','Captura de pantalla 2025-11-13 a la(s) 7.18.45 a. m._1763097673007.png','Captura de pantalla 2025-11-13 a la(s) 7.18.45 a. m..png','/uploads/fiscalizacion/49690ff9-0f0c-44cf-a9db-25bee272fa93/Captura de pantalla 2025-11-13 a la(s) 7.18.45 a. m._1763097673007.png',' mbjkbjk','image/png',302618,'2025-11-14','9b9a7824-9659-475a-95a0-4fd33fc7af59','pendiente',NULL,'2025-11-14 05:21:13','2025-11-14 05:21:13'),('d4439a7f-9909-498e-9ef2-5651531a855f','49690ff9-0f0c-44cf-a9db-25bee272fa93','documento','ohanian1990 (1)_1763097629021.pdf','ohanian1990 (1).pdf','/uploads/fiscalizacion/49690ff9-0f0c-44cf-a9db-25bee272fa93/ohanian1990 (1)_1763097629021.pdf','bmbm','application/pdf',2112281,'2025-11-14','9b9a7824-9659-475a-95a0-4fd33fc7af59','pendiente',NULL,'2025-11-14 05:20:29','2025-11-14 05:20:29');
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
INSERT INTO `fiscalizacion_historial_sanciones` VALUES ('dc3b2457-5f35-4c2f-b1f4-81c78c5ae8e7','3fba36e2-1752-4d74-bbdb-497a95a4141f','o1wbob8ye','Amonestación verbal','2025-11-17','revocada','2025-11-17 17:10:53'),('ib44n8qrd','3fba36e2-1752-4d74-bbdb-497a95a4141f','o1wbob8ye','Amonestación verbal','2025-11-14','vigente','2025-11-14 15:55:13');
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
INSERT INTO `fiscalizacion_notificaciones` VALUES ('1225f7da-3c28-4e13-a108-f5e7e35714ba','1295a33f-1b98-4990-be28-59898ce3c7d6','informacion','Nueva Evidencia','Se ha agregado nueva evidencia al caso por Martin Tin',NULL,'caso','49690ff9-0f0c-44cf-a9db-25bee272fa93',0,NULL,'normal',NULL,'2025-11-14 03:54:07'),('1546e26c-d770-4d4e-ac7e-17562060cd2d','1295a33f-1b98-4990-be28-59898ce3c7d6','informacion','Nueva Evidencia','Se ha agregado nueva evidencia al caso por Martin Tin',NULL,'caso','49690ff9-0f0c-44cf-a9db-25bee272fa93',0,NULL,'normal',NULL,'2025-11-14 05:20:30'),('328b5e94-286a-47e0-b48a-aa17694a989d','1295a33f-1b98-4990-be28-59898ce3c7d6','informacion','Nuevo Seguimiento','Se ha agregado nuevo seguimiento al caso por Martin Tin: dsadsa',NULL,'caso','49690ff9-0f0c-44cf-a9db-25bee272fa93',0,NULL,'normal',NULL,'2025-11-14 03:54:41'),('4c03ba2e-3afe-476e-89ca-cf95dcdb10d2','1295a33f-1b98-4990-be28-59898ce3c7d6','informacion','Nueva Evidencia','Se ha agregado nueva evidencia al caso por Martin Tin',NULL,'caso','49690ff9-0f0c-44cf-a9db-25bee272fa93',0,NULL,'normal',NULL,'2025-11-14 05:21:14'),('58cdf270-bff9-4c27-bf72-a493027942fc','1295a33f-1b98-4990-be28-59898ce3c7d6','informacion','Evidencia Eliminada','Se ha eliminado una evidencia del caso por Martin Tin',NULL,'caso','49690ff9-0f0c-44cf-a9db-25bee272fa93',0,NULL,'normal',NULL,'2025-11-14 05:20:55'),('60fd3e2f-b974-49f9-b78c-f6ee6d441835','1295a33f-1b98-4990-be28-59898ce3c7d6','informacion','Evidencia Eliminada','Se ha eliminado una evidencia del caso por Martin Tin',NULL,'caso','49690ff9-0f0c-44cf-a9db-25bee272fa93',0,NULL,'normal',NULL,'2025-11-14 05:20:51'),('612101c3-cfaa-47cf-9556-895556e92b1f','9b9a7824-9659-475a-95a0-4fd33fc7af59','informacion','sadsa','dasd',NULL,'caso','49690ff9-0f0c-44cf-a9db-25bee272fa93',0,NULL,'normal',NULL,'2025-11-14 15:11:55'),('77995e06-9b13-432b-8461-ced1b11e2c79','1295a33f-1b98-4990-be28-59898ce3c7d6','informacion','Nueva Evidencia','Se ha agregado nueva evidencia al caso por Martin Tin',NULL,'caso','49690ff9-0f0c-44cf-a9db-25bee272fa93',0,NULL,'normal',NULL,'2025-11-14 04:59:14'),('917433cb-6fd5-4a9a-8b26-0f1aaeaf2716','1295a33f-1b98-4990-be28-59898ce3c7d6','informacion','Nueva Evidencia','Se ha agregado nueva evidencia al caso por Martin Tin',NULL,'caso','49690ff9-0f0c-44cf-a9db-25bee272fa93',0,NULL,'normal',NULL,'2025-11-14 03:46:41'),('b48329eb-efd8-4418-8559-870e65c31284','1295a33f-1b98-4990-be28-59898ce3c7d6','informacion','Evidencia Eliminada','Se ha eliminado una evidencia del caso por Martin Tin',NULL,'caso','49690ff9-0f0c-44cf-a9db-25bee272fa93',0,NULL,'normal',NULL,'2025-11-14 04:37:58');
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
INSERT INTO `fiscalizacion_revocaciones` VALUES ('b634ddfa-cb41-4a2d-b490-562c61b171ad','o1wbob8ye','3fba36e2-1752-4d74-bbdb-497a95a4141f','dsadsa','dasdsa','2025-11-17','aprobada','media',0,'','dsadsa','1295a33f-1b98-4990-be28-59898ce3c7d6','2025-11-17','dasdsa','Carlos Rodríguez','','','2025-11-17 17:10:42','2025-11-17 17:10:53'),('cd6f21fa-3b53-44c4-b05d-13ea1534f852','o1wbob8ye','3fba36e2-1752-4d74-bbdb-497a95a4141f','jknjknjk','jknjknjkk','2025-11-17','rechazada','media',0,'','dsadsa','1295a33f-1b98-4990-be28-59898ce3c7d6','2025-11-17','','Carlos Rodríguez','','','2025-11-17 16:18:07','2025-11-17 17:08:51');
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
INSERT INTO `fiscalizacion_sanciones` VALUES ('o1wbob8ye','49690ff9-0f0c-44cf-a9db-25bee272fa93','3fba36e2-1752-4d74-bbdb-497a95a4141f','9cb0a996-bfe8-11f0-bd5a-e92d212244f2','dasdsa','2025-11-14','2025-11-18',4,'revocada','dsad','asd','1295a33f-1b98-4990-be28-59898ce3c7d6','2025-11-14',0,NULL,'2025-11-14 15:55:13','2025-11-17 17:10:53');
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
INSERT INTO `fiscalizacion_seguimientos` VALUES ('1aacffed-9f72-41dd-9ad0-d9e9a94da615','49690ff9-0f0c-44cf-a9db-25bee272fa93','dsadsa','dasdsa','2025-11-14','9b9a7824-9659-475a-95a0-4fd33fc7af59','Martin Tin','seguimiento','2025-11-14 03:54:41');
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
INSERT INTO `fiscalizacion_tipos_sancion` VALUES ('9cb0a996-bfe8-11f0-bd5a-e92d212244f2','Amonestación verbal','Llamada de atención formal sin registro escrito',0,'leve','Reflexión sobre la conducta inapropiada',1,'2025-11-12 16:57:03','2025-11-12 16:57:03'),('9cb1d488-bfe8-11f0-bd5a-e92d212244f2','Amonestación escrita','Sanción formal con registro escrito en el expediente',30,'leve','Presentar carta de disculpas y compromiso de mejora',1,'2025-11-12 16:57:03','2025-11-12 16:57:03'),('9cb1f0da-bfe8-11f0-bd5a-e92d212244f2','Suspensión temporal','Suspensión de actividades por tiempo determinado',90,'media','Cumplimiento completo del período de suspensión',1,'2025-11-12 16:57:03','2025-11-12 16:57:03'),('9cb1f33c-bfe8-11f0-bd5a-e92d212244f2','Suspensión prolongada','Suspensión extendida para casos graves',180,'grave','Evaluación psicológica y presentación ante comité disciplinario',1,'2025-11-12 16:57:03','2025-11-12 16:57:03');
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
INSERT INTO `hermano_cuota` VALUES ('02246ffe-721e-4d7d-b750-851f60ce2581','dbbee3a4-a043-4ed1-ba1e-58d0c549ea19','461c2c07-016e-48c7-a66d-c1821bd90ea9','ORDINARIA',25.00,'2025-10-31','2025-10-31 00:19:43'),('05230e3f-81b4-418d-9053-9d885ce473aa','06b889f7-ed84-4fbe-bede-681efa43b572','73b88ed5-8cad-4be5-b7bb-494284688f42','ORDINARIA',15.00,'2025-10-17','2025-10-17 13:03:15'),('0837e5ed-835f-42aa-a3cb-a3c06a2c62ed','550e8400-e29b-41d4-a716-446655440002','9b9e176d-9c29-452c-af5c-f4ce45c9a232','ORDINARIA',11.80,'2025-10-17','2025-10-17 12:41:18'),('09d3a1be-4993-432a-8073-556ba58a27ff','9297916f-ccd0-442a-a4f7-514780ed4b71','e64728c8-c52c-47a6-8dcb-cef658b24f18','ORDINARIA',45.00,'2025-10-28','2025-10-28 14:26:05'),('0b983351-8e67-4786-918d-6466820839c4','dbbee3a4-a043-4ed1-ba1e-58d0c549ea19','b92cf6f9-0cd1-4a98-baaf-2fdf8cd5a443','ORDINARIA',12.00,'2025-10-30','2025-10-30 23:26:33'),('1c718458-b00f-4c2b-a973-456cfd7d3f29','dbbee3a4-a043-4ed1-ba1e-58d0c549ea19','9983b1a8-7394-41a4-ab17-8499dcd0f213','ORDINARIA',25.00,'2025-10-27','2025-10-27 23:38:40'),('201579f3-5098-4bd1-a2b5-ee38bbc6fd03','aad1c590-d517-4f9c-ad3c-24bcd49e461d','7c60e761-ffdc-4543-8080-28a189e0388d','ORDINARIA',500.00,'2025-10-23','2025-10-23 16:15:00'),('21f7bcf3-1014-4294-b865-0a22c0c08330','9297916f-ccd0-442a-a4f7-514780ed4b71','5acf22cb-c616-428f-8e5d-400ca63873ff','ORDINARIA',60.00,'2025-10-31','2025-10-31 01:49:31'),('2625684b-9eb6-4071-a64d-f25636fc543a','0d480b7f-6509-4189-bb6f-4bf47063d26c','dddf8727-c9dd-400a-96d6-8af6aeb0b0db','ORDINARIA',53.10,'2025-10-20','2025-10-23 16:17:48'),('28af31fa-9cab-487f-818a-423b663063de','dbbee3a4-a043-4ed1-ba1e-58d0c549ea19','997b2a77-6541-4ef3-accb-9e257e0929dc','ORDINARIA',34.00,'2025-10-27','2025-10-27 08:53:26'),('29df8801-05ff-4310-9fdb-a8f9bf513e61','dbbee3a4-a043-4ed1-ba1e-58d0c549ea19','698c6602-f69b-4711-a948-e926c6d9826e','ORDINARIA',12.00,'2025-10-27','2025-10-27 09:49:33'),('372f0ef0-041a-40f3-bbd9-d7fcf2baeefe','ffbdaa13-1334-4a76-aa22-55a81216c87a','c16cc160-9e31-4936-8eff-b4cf7ebb3bac','ORDINARIA',500.00,'2025-10-16','2025-10-16 23:17:02'),('3f51a995-dee5-4a16-86b4-8b1248fb83e4','06b889f7-ed84-4fbe-bede-681efa43b572','3fe5e2d8-6a31-4b4a-86c0-db1c63858770','ORDINARIA',10.00,'2025-10-18','2025-10-18 00:04:54'),('3f5caac7-092f-4eec-83a7-10977e7c52ca','9297916f-ccd0-442a-a4f7-514780ed4b71','acbe8439-2ec8-4fff-8d54-e6465cdab6be','ORDINARIA',12.00,'2025-10-27','2025-10-27 09:27:22'),('3f88b7d7-3d06-4bbb-b2a6-546855978f1f','9297916f-ccd0-442a-a4f7-514780ed4b71','17f8fe58-c660-4d3e-bc5f-cba48ec802c6','ORDINARIA',24.00,'2025-10-31','2025-10-31 00:16:36'),('428b50c6-77cc-4528-a2b5-94c370abc8fd','ffbdaa13-1334-4a76-aa22-55a81216c87a','44121a0c-4db3-43f2-8471-0923fe6bfb0c','ORDINARIA',53.10,'2025-10-16','2025-10-16 21:02:46'),('44fd2c17-44a9-42f0-b876-2dc63d7c800c','06b889f7-ed84-4fbe-bede-681efa43b572','2fb08e41-3536-4e3d-90b9-c86a88949fad','ORDINARIA',15.00,'2025-10-17','2025-10-17 03:43:17'),('4c5cb075-1712-4c34-8767-b1f7795f548f','ffbdaa13-1334-4a76-aa22-55a81216c87a','28a15cae-0c5d-430a-899f-c2d817083b7f','ORDINARIA',29.50,'2025-10-16','2025-10-16 23:13:58'),('52aa856c-9cf7-46ce-a15f-c17ae22591b9','dbbee3a4-a043-4ed1-ba1e-58d0c549ea19','564c79b2-a136-4ec2-ab63-950adc2df9ff','ORDINARIA',500.00,'2025-10-31','2025-10-31 00:17:29'),('540c9628-ebf7-4711-b719-4409a30500ba','9297916f-ccd0-442a-a4f7-514780ed4b71','997b2a77-6541-4ef3-accb-9e257e0929dc','ORDINARIA',34.00,'2025-10-27','2025-10-27 08:53:26'),('5a7b75ce-64cc-473d-9b98-e409cad93a06','9297916f-ccd0-442a-a4f7-514780ed4b71','658a5d1c-c6de-4ba4-b1f2-f2baf6b46557','ORDINARIA',60.00,'2025-10-31','2025-10-31 01:53:24'),('5cc6ed7e-a40e-4bc9-b3be-0b40da59f21b','9297916f-ccd0-442a-a4f7-514780ed4b71','41af1ed7-7b7a-419e-a4a1-360259f9f623','ORDINARIA',12.00,'2025-10-31','2025-10-31 00:36:17'),('602390bf-7fef-4288-b0e2-f9db56ae8f6d','9297916f-ccd0-442a-a4f7-514780ed4b71','40261601-6017-45de-b91b-0ee7648a8a61','ORDINARIA',22.00,'2025-10-27','2025-10-27 09:16:28'),('63f61751-4c56-4b72-bab7-126ec74cc19b','dbbee3a4-a043-4ed1-ba1e-58d0c549ea19','658a5d1c-c6de-4ba4-b1f2-f2baf6b46557','ORDINARIA',60.00,'2025-10-31','2025-10-31 01:53:24'),('6889b8d6-7a11-46b2-8601-dd808dcbc6d1','9297916f-ccd0-442a-a4f7-514780ed4b71','698c6602-f69b-4711-a948-e926c6d9826e','ORDINARIA',12.00,'2025-10-27','2025-10-27 09:49:33'),('7561fdb1-a4a9-448a-9467-39011347217d','dbbee3a4-a043-4ed1-ba1e-58d0c549ea19','5acf22cb-c616-428f-8e5d-400ca63873ff','ORDINARIA',60.00,'2025-10-31','2025-10-31 01:49:31'),('7bd010c3-05f2-4e3a-8104-d4c431b3d774','dbbee3a4-a043-4ed1-ba1e-58d0c549ea19','4843a903-b6cf-4fea-a5bb-598db70af212','ORDINARIA',23.00,'2025-10-31','2025-10-31 00:20:23'),('837b58ab-d720-4c5a-85bb-a8afd9a49fd5','9297916f-ccd0-442a-a4f7-514780ed4b71','a608e30a-29b5-44da-9c74-fbdcbc8c3083','ORDINARIA',12.00,'2025-10-27','2025-10-27 10:08:23'),('8ca0110c-ef60-4ace-90bd-4409d819c7a1','06b889f7-ed84-4fbe-bede-681efa43b572','0f9109aa-9ebf-49ac-ac1b-345ca1414131','ORDINARIA',500.00,'2025-10-17','2025-10-17 13:23:55'),('8dff2bea-9e81-464b-a794-8fcd2723d8c9','06b889f7-ed84-4fbe-bede-681efa43b572','73eb9802-a2ff-4321-b3a6-51559ba32b46','ORDINARIA',500.00,'2025-10-17','2025-10-17 13:05:10'),('8ed11b24-f8bd-4e29-845b-53c36086eaae','9297916f-ccd0-442a-a4f7-514780ed4b71','9983b1a8-7394-41a4-ab17-8499dcd0f213','ORDINARIA',25.00,'2025-10-27','2025-10-27 23:38:40'),('91262524-afb5-4f54-bff5-8cd55de5a055','06b889f7-ed84-4fbe-bede-681efa43b572','c793fbcc-3fd7-4693-b763-30112ac52e34','ORDINARIA',29.50,'2025-10-16','2025-10-16 19:17:37'),('935b7a2c-0523-48e5-bee6-3e88b12c51ec','06b889f7-ed84-4fbe-bede-681efa43b572','24699373-8607-48fa-8191-df2e387d3913','ORDINARIA',500.00,'2025-10-17','2025-10-17 03:19:11'),('96b64b2c-483c-4fe0-be8d-3447cfa16806','dbbee3a4-a043-4ed1-ba1e-58d0c549ea19','41af1ed7-7b7a-419e-a4a1-360259f9f623','ORDINARIA',12.00,'2025-10-31','2025-10-31 00:36:17'),('9b36f4af-663d-4ae1-8af5-614b820193d9','9297916f-ccd0-442a-a4f7-514780ed4b71','76809c7d-12df-4c31-af6b-284e11103a40','ORDINARIA',20.00,'2025-10-30','2025-10-31 00:00:05'),('9edd9d0f-bcc7-48d2-a308-0f37cf74ae07','9297916f-ccd0-442a-a4f7-514780ed4b71','cc16afb4-cad3-48ea-98fa-4e7803f9bf82','ORDINARIA',15.00,'2025-10-30','2025-10-30 23:09:08'),('a22201e5-4806-4868-bf4b-27d3edd2394b','dbbee3a4-a043-4ed1-ba1e-58d0c549ea19','17f8fe58-c660-4d3e-bc5f-cba48ec802c6','ORDINARIA',24.00,'2025-10-31','2025-10-31 00:16:36'),('a2b7d40e-aed3-43d7-868c-1145f92e4751','9297916f-ccd0-442a-a4f7-514780ed4b71','78966880-f341-4cb5-922a-114e0067a6cb','ORDINARIA',60.00,'2025-10-30','2025-10-30 23:13:09'),('a57b607e-2206-468e-b95b-7b02268c0f08','06b889f7-ed84-4fbe-bede-681efa43b572','c0077852-2bdc-4a5e-ac78-bea8b639a2eb','ORDINARIA',29.50,'2025-10-16','2025-10-16 19:15:06'),('a681a92b-a14b-4ed6-8568-d9d3aab26a23','dbbee3a4-a043-4ed1-ba1e-58d0c549ea19','a608e30a-29b5-44da-9c74-fbdcbc8c3083','ORDINARIA',12.00,'2025-10-27','2025-10-27 10:08:23'),('a69f742b-a637-407f-baa4-62a3ab9d9e0b','06b889f7-ed84-4fbe-bede-681efa43b572','0c5c1220-fe0a-4790-b6ef-95896281e40b','ORDINARIA',11.80,'2025-10-17','2025-10-17 14:01:37'),('ac0dc9a3-4669-47d5-9643-c2b17d44a4b9','9297916f-ccd0-442a-a4f7-514780ed4b71','e15da3e6-5b0d-4bf0-8e49-fae11ec8545f','ORDINARIA',500.00,'2025-10-27','2025-10-27 09:30:16'),('b0ea9930-5b95-4d70-8241-c0d8fd601e18','dbbee3a4-a043-4ed1-ba1e-58d0c549ea19','e64728c8-c52c-47a6-8dcb-cef658b24f18','ORDINARIA',45.00,'2025-10-28','2025-10-28 14:26:05'),('b9b6d877-b40a-4a2b-9283-558d1e687a09','9297916f-ccd0-442a-a4f7-514780ed4b71','b92cf6f9-0cd1-4a98-baaf-2fdf8cd5a443','ORDINARIA',12.00,'2025-10-30','2025-10-30 23:26:33'),('b9caae0f-8c05-4cd3-9627-9274886a2761','06b889f7-ed84-4fbe-bede-681efa43b572','7a7fc925-2674-46b4-bfc5-64724d472b1e','ORDINARIA',500.00,'2025-10-17','2025-10-17 13:23:09'),('ba03a51f-a719-4121-87a7-3209ef9ba8f6','dbbee3a4-a043-4ed1-ba1e-58d0c549ea19','df021c83-20f8-43d3-8fc3-73183f449929','ORDINARIA',10.00,'2025-10-31','2025-10-31 00:23:46'),('bdf216f9-93d3-47bd-9e5e-c08a36c4d534','06b889f7-ed84-4fbe-bede-681efa43b572','6dd09e13-a454-4c78-998a-09314f99ce05','ORDINARIA',29.50,'2025-10-16','2025-10-16 19:15:31'),('c3d76482-a613-4750-be57-908be459776d','06b889f7-ed84-4fbe-bede-681efa43b572','2783e273-efaa-4538-8d6f-1eeef5c4446b','ORDINARIA',500.00,'2025-10-17','2025-10-17 12:20:42'),('c9ff4ee3-f28c-4b2c-a379-7b248eff8c72','06b889f7-ed84-4fbe-bede-681efa43b572','badc234c-5f18-4e98-8b0e-0c3249c41acf','ORDINARIA',29.50,'2025-10-17','2025-10-17 12:12:24'),('d2f2f837-01d4-4fbb-af9e-b7af11e5c204','dbbee3a4-a043-4ed1-ba1e-58d0c549ea19','acbe8439-2ec8-4fff-8d54-e6465cdab6be','ORDINARIA',12.00,'2025-10-27','2025-10-27 09:27:22'),('d66a4f55-5fde-4732-b33e-bec2d85f33e3','dbbee3a4-a043-4ed1-ba1e-58d0c549ea19','76809c7d-12df-4c31-af6b-284e11103a40','ORDINARIA',20.00,'2025-10-30','2025-10-31 00:00:05'),('d7e43121-90fe-4a6d-ae07-6e6ffd424abe','06b889f7-ed84-4fbe-bede-681efa43b572','0c78d63f-6ba9-4e80-9add-dc18191a2e47','ORDINARIA',53.10,'2025-10-21','2025-10-21 11:32:58'),('d9bc2528-f9cd-4e05-83b6-f033fb793a7a','dbbee3a4-a043-4ed1-ba1e-58d0c549ea19','2689b518-3d48-46ca-ac8d-296aec186d46','ORDINARIA',60.00,'2025-10-30','2025-10-30 23:38:02'),('dc3cf01a-ff75-4cdb-9810-d11a44e1e9b8','ffbdaa13-1334-4a76-aa22-55a81216c87a','96b9c208-a9b5-461b-b74f-a30bb8a676ec','ORDINARIA',500.00,'2025-10-17','2025-10-17 03:49:38'),('e5a3f43e-26c6-46e1-af9a-ca1f8dce8045','d7aa1762-a98f-44ca-a9c5-50623a255413','1a6f3a8d-7e7a-4ca3-8d0f-2a994f7bbce4','ORDINARIA',500.00,'2025-10-23','2025-10-23 16:16:34'),('e5bcbec1-e1e6-4c53-88a9-3156654feded','9297916f-ccd0-442a-a4f7-514780ed4b71','2689b518-3d48-46ca-ac8d-296aec186d46','ORDINARIA',60.00,'2025-10-30','2025-10-30 23:38:02'),('e632a285-bbe0-412a-b448-0ab90655f2cb','dbbee3a4-a043-4ed1-ba1e-58d0c549ea19','78966880-f341-4cb5-922a-114e0067a6cb','ORDINARIA',60.00,'2025-10-30','2025-10-30 23:13:09'),('ea5a424b-e386-47e4-b0d3-feafa54197e3','06b889f7-ed84-4fbe-bede-681efa43b572','925c6942-bdfe-461c-a760-e083f8fe7fc8','ORDINARIA',29.50,'2025-10-16','2025-10-16 19:13:06'),('eeaf0529-a3a9-4c40-bb79-d55f4a4d40e9','06b889f7-ed84-4fbe-bede-681efa43b572','7348804c-055d-4442-a1e4-c12568695f44','ORDINARIA',500.00,'2025-10-16','2025-10-16 19:30:01'),('f1e24ece-6878-4dc2-b0bf-d4fc04db3326','9297916f-ccd0-442a-a4f7-514780ed4b71','4843a903-b6cf-4fea-a5bb-598db70af212','ORDINARIA',23.00,'2025-10-31','2025-10-31 00:20:23'),('fa39b4e2-588a-400e-b73d-bd5fb9517b73','550e8400-e29b-41d4-a716-446655440002','fa1cb279-1355-4616-9f31-ae0d964e5f25','ORDINARIA',11.80,'2025-10-17','2025-10-17 12:14:31'),('fb1e87b1-cef2-44a9-9a31-edff2a69b5d9','dbbee3a4-a043-4ed1-ba1e-58d0c549ea19','40261601-6017-45de-b91b-0ee7648a8a61','ORDINARIA',22.00,'2025-10-27','2025-10-27 09:16:28'),('fcaa598b-05b8-4074-bacf-d8ae40f1e858','06b889f7-ed84-4fbe-bede-681efa43b572','6db139a7-ef11-41a9-a32f-5d12e43a2724','ORDINARIA',53.10,'2025-10-17','2025-10-17 03:33:18'),('feae5fa9-4545-45a4-9a33-410196ea8c26','9297916f-ccd0-442a-a4f7-514780ed4b71','df021c83-20f8-43d3-8fc3-73183f449929','ORDINARIA',10.00,'2025-10-31','2025-10-31 00:23:46'),('ff0f924d-943d-4122-ab3e-02250a1d59ad','dbbee3a4-a043-4ed1-ba1e-58d0c549ea19','08a872f2-3b17-4dbe-bf0b-2cd5bda925d5','ORDINARIA',45.00,'2025-11-12','2025-11-12 14:09:49');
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
INSERT INTO `ingreso` VALUES ('08a872f2-3b17-4dbe-bf0b-2cd5bda925d5','7d1901c4-aaa2-11f0-9162-2e52115ea318','001','0000016','2025-11-12 00:00:00','hermano',NULL,'DNI','34523422','CUADRILLA 2 PRUEBA 2 CARGADOR','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,45.00,0.00,45.00,NULL,'ACTIVO',NULL,NULL,NULL,'2025-11-12 14:09:49','2025-11-12 14:09:49'),('0c5c1220-fe0a-4790-b6ef-95896281e40b','7d18fcce-aaa2-11f0-9162-2e52115ea318','002','0000006','2025-10-17 00:00:00','hermano','06b889f7-ed84-4fbe-bede-681efa43b572','DNI','12311211',' ','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,10.00,1.80,11.80,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-17 14:01:37','2025-10-17 14:01:37'),('0c78d63f-6ba9-4e80-9add-dc18191a2e47','29d2043b-9e9c-41c2-9104-7f5f10ec4cdf','002','0000006','2025-10-31 00:00:00','hermano','06b889f7-ed84-4fbe-bede-681efa43b572','DNI','12311211',' ','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,1.000,45.00,8.10,53.10,'','ACTIVO',NULL,NULL,NULL,'2025-10-21 11:32:58','2025-10-22 01:35:34'),('0f9109aa-9ebf-49ac-ac1b-345ca1414131','7d190034-aaa2-11f0-9162-2e52115ea318','001','0000002','2025-10-17 00:00:00','hermano','06b889f7-ed84-4fbe-bede-681efa43b572','DNI','12311211',' ','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,500.00,0.00,500.00,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-17 13:23:55','2025-10-17 13:23:55'),('17f8fe58-c660-4d3e-bc5f-cba48ec802c6','7d1901c4-aaa2-11f0-9162-2e52115ea318','001','0000014','2025-10-31 00:00:00','grupo',NULL,'DNI',NULL,'Grupo de 2 hermanos (Categoría)','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,48.00,0.00,48.00,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-31 00:16:36','2025-10-31 00:16:36'),('1a6f3a8d-7e7a-4ca3-8d0f-2a994f7bbce4','29d2043b-9e9c-41c2-9104-7f5f10ec4cdf','002','0000008','2025-10-23 00:00:00','hermano','d7aa1762-a98f-44ca-a9c5-50623a255413','DNI','12345678','pepe perez','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,500.00,0.00,500.00,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-23 16:16:34','2025-10-23 16:16:34'),('24699373-8607-48fa-8191-df2e387d3913','7d18fcce-aaa2-11f0-9162-2e52115ea318','002','0000004','2025-10-17 00:00:00','hermano','06b889f7-ed84-4fbe-bede-681efa43b572','DNI','12311211',' ','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,500.00,0.00,500.00,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-17 03:19:11','2025-10-17 03:19:11'),('2689b518-3d48-46ca-ac8d-296aec186d46','7d18fea4-aaa2-11f0-9162-2e52115ea318','001','0000007','2025-10-30 00:00:00','grupo',NULL,'DNI',NULL,'Grupo de 2 hermanos (Categoría)','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,120.00,0.00,120.00,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-30 23:38:02','2025-10-30 23:38:02'),('2783e273-efaa-4538-8d6f-1eeef5c4446b','7d1901c4-aaa2-11f0-9162-2e52115ea318','001','0000001','2025-10-17 00:00:00','hermano','06b889f7-ed84-4fbe-bede-681efa43b572','DNI','12311211',' ','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','USD',2.200,2.500,500.00,0.00,500.00,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-17 12:20:42','2025-10-17 12:20:42'),('28a15cae-0c5d-430a-899f-c2d817083b7f','7d18fcce-aaa2-11f0-9162-2e52115ea318','002','0000003','2025-10-16 00:00:00','hermano','ffbdaa13-1334-4a76-aa22-55a81216c87a','DNI','12121211',' ','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,25.00,4.50,29.50,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-16 23:13:58','2025-10-16 23:13:58'),('2fb08e41-3536-4e3d-90b9-c86a88949fad','29d2043b-9e9c-41c2-9104-7f5f10ec4cdf','002','0000004','2025-10-17 00:00:00','hermano','06b889f7-ed84-4fbe-bede-681efa43b572','DNI','12311211',' ','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,15.00,0.00,15.00,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-17 03:43:17','2025-10-17 03:43:17'),('3fe5e2d8-6a31-4b4a-86c0-db1c63858770','7d18fea4-aaa2-11f0-9162-2e52115ea318','001','0000004','2025-10-18 00:00:00','hermano','06b889f7-ed84-4fbe-bede-681efa43b572','DNI','12311211',' ','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','USD',3.200,3.200,10.00,0.00,10.00,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-18 00:04:54','2025-10-18 00:04:54'),('40261601-6017-45de-b91b-0ee7648a8a61','7d1901c4-aaa2-11f0-9162-2e52115ea318','001','0000005','2025-10-27 00:00:00','grupo',NULL,'DNI',NULL,'Grupo de 2 hermanos (Categoría)','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,44.00,0.00,44.00,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-27 09:16:28','2025-10-27 09:16:28'),('41af1ed7-7b7a-419e-a4a1-360259f9f623','7d1901c4-aaa2-11f0-9162-2e52115ea318','001','0000015','2025-10-31 00:00:00','grupo',NULL,'DNI',NULL,'Grupo de 2 hermanos (Categoría)','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,24.00,0.00,24.00,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-31 00:36:17','2025-10-31 00:36:17'),('44121a0c-4db3-43f2-8471-0923fe6bfb0c','7d18fcce-aaa2-11f0-9162-2e52115ea318','001','0000002','2025-10-16 00:00:00','hermano','ffbdaa13-1334-4a76-aa22-55a81216c87a','DNI','12121211',' ','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,45.00,8.10,53.10,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-16 21:02:46','2025-10-16 21:02:46'),('461c2c07-016e-48c7-a66d-c1821bd90ea9','7d190034-aaa2-11f0-9162-2e52115ea318','001','0000003','2025-10-31 00:00:00','hermano',NULL,'DNI','34523422','CUADRILLA 2 PRUEBA 2 CARGADOR','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,25.00,0.00,25.00,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-31 00:19:43','2025-10-31 00:19:43'),('4843a903-b6cf-4fea-a5bb-598db70af212','7d18fcce-aaa2-11f0-9162-2e52115ea318','002','0000007','2025-10-31 00:00:00','grupo',NULL,'DNI',NULL,'Grupo de 2 hermanos (Categoría)','18df1b04-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,46.00,0.00,46.00,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-31 00:20:23','2025-10-31 00:20:23'),('564c79b2-a136-4ec2-ab63-950adc2df9ff','29d2043b-9e9c-41c2-9104-7f5f10ec4cdf','002','0000010','2025-10-31 00:00:00','hermano',NULL,'DNI','34523422','CUADRILLA 2 PRUEBA 2 CARGADOR','18df1b04-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,500.00,0.00,500.00,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-31 00:17:29','2025-10-31 00:17:29'),('5acf22cb-c616-428f-8e5d-400ca63873ff','7d18fea4-aaa2-11f0-9162-2e52115ea318','001','0000009','2025-10-31 00:00:00','grupo',NULL,'DNI',NULL,'Grupo de 2 hermanos (Categoría)','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','USD',3.200,3.200,120.00,0.00,120.00,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-31 01:49:31','2025-10-31 01:49:31'),('5f80def6-63f1-41b4-bd72-969575a31263','7d1901c4-aaa2-11f0-9162-2e52115ea318','001','0000011','2025-10-28 00:00:00','publico','3686d464-b918-455d-ba75-e8025fefc035','DNI','12321','sdsa','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,10.00,0.00,10.00,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-28 16:27:25','2025-10-28 16:27:25'),('658a5d1c-c6de-4ba4-b1f2-f2baf6b46557','7d18fea4-aaa2-11f0-9162-2e52115ea318','001','0000010','2025-10-31 00:00:00','grupo',NULL,'DNI',NULL,'Grupo de 2 hermanos (Categoría)','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','USD',3.200,3.200,120.00,0.00,120.00,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-31 01:53:24','2025-10-31 01:53:24'),('698c6602-f69b-4711-a948-e926c6d9826e','7d1901c4-aaa2-11f0-9162-2e52115ea318','001','0000008','2025-10-27 00:00:00','grupo',NULL,'DNI','2321','Grupo de 2 hermanos (Categoría)','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','USD',3.120,3.120,24.00,0.00,24.00,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-27 09:49:33','2025-10-27 09:49:33'),('6db139a7-ef11-41a9-a32f-5d12e43a2724','29d2043b-9e9c-41c2-9104-7f5f10ec4cdf','002','0000003','2025-10-17 00:00:00','hermano','06b889f7-ed84-4fbe-bede-681efa43b572','DNI','12311211',' ','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,45.00,8.10,53.10,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-17 03:33:18','2025-10-17 03:33:18'),('6dd09e13-a454-4c78-998a-09314f99ce05','7d18fcce-aaa2-11f0-9162-2e52115ea318','001','0000001','2025-10-16 00:00:00','hermano','06b889f7-ed84-4fbe-bede-681efa43b572','DNI','12311211',' ','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,25.00,4.50,29.50,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-16 19:15:31','2025-10-16 19:15:31'),('7348804c-055d-4442-a1e4-c12568695f44','7d18fea4-aaa2-11f0-9162-2e52115ea318','001','0000001','2025-10-16 00:00:00','hermano','06b889f7-ed84-4fbe-bede-681efa43b572','DNI','12311211',' ','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,500.00,0.00,500.00,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-16 19:30:01','2025-10-16 19:30:01'),('73b88ed5-8cad-4be5-b7bb-494284688f42','7d1901c4-aaa2-11f0-9162-2e52115ea318','001','0000003','2025-10-17 00:00:00','hermano','06b889f7-ed84-4fbe-bede-681efa43b572','DNI','12311211',' ','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,15.00,0.00,15.00,'c<zx<z','ACTIVO',NULL,NULL,NULL,'2025-10-17 13:03:15','2025-10-17 13:03:15'),('73eb9802-a2ff-4321-b3a6-51559ba32b46','7d18fea4-aaa2-11f0-9162-2e52115ea318','001','0000003','2025-10-17 00:00:00','hermano','06b889f7-ed84-4fbe-bede-681efa43b572','DNI','12311211',' ','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','USD',3.200,3.200,500.00,0.00,500.00,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-17 13:05:10','2025-10-17 13:05:10'),('76809c7d-12df-4c31-af6b-284e11103a40','7d18fea4-aaa2-11f0-9162-2e52115ea318','001','0000008','2025-10-30 00:00:00','grupo',NULL,'DNI',NULL,'Grupo de 2 hermanos (Categoría)','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,40.00,0.00,40.00,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-31 00:00:05','2025-10-31 00:00:05'),('78966880-f341-4cb5-922a-114e0067a6cb','7d18fea4-aaa2-11f0-9162-2e52115ea318','001','0000006','2025-10-30 00:00:00','grupo',NULL,'DNI',NULL,'Grupo de 2 hermanos (Categoría)','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,120.00,0.00,120.00,'dsadas','ACTIVO',NULL,NULL,NULL,'2025-10-30 23:13:09','2025-10-30 23:13:09'),('7a7fc925-2674-46b4-bfc5-64724d472b1e','7d190034-aaa2-11f0-9162-2e52115ea318','001','0000001','2025-10-17 00:00:00','hermano','06b889f7-ed84-4fbe-bede-681efa43b572','DNI','12311211',' ','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,500.00,0.00,500.00,'dsadas','ACTIVO',NULL,NULL,NULL,'2025-10-17 13:23:09','2025-10-17 13:23:09'),('7c60e761-ffdc-4543-8080-28a189e0388d','29d2043b-9e9c-41c2-9104-7f5f10ec4cdf','002','0000007','2025-10-23 00:00:00','hermano','aad1c590-d517-4f9c-ad3c-24bcd49e461d','DNI','12312111','ASDASDASD ASDASD','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,500.00,0.00,500.00,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-23 16:15:00','2025-10-23 16:15:00'),('925c6942-bdfe-461c-a760-e083f8fe7fc8','29d2043b-9e9c-41c2-9104-7f5f10ec4cdf','001','0000001','2025-10-16 00:00:00','hermano','06b889f7-ed84-4fbe-bede-681efa43b572','DNI','12311211',' ','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,25.00,4.50,29.50,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-16 19:13:06','2025-10-16 19:13:06'),('96b9c208-a9b5-461b-b74f-a30bb8a676ec','29d2043b-9e9c-41c2-9104-7f5f10ec4cdf','002','0000005','2025-10-17 00:00:00','hermano','ffbdaa13-1334-4a76-aa22-55a81216c87a','DNI','12121211',' ','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,500.00,0.00,500.00,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-17 03:49:38','2025-10-17 03:49:38'),('997b2a77-6541-4ef3-accb-9e257e0929dc','7d1901c4-aaa2-11f0-9162-2e52115ea318','001','0000004','2025-10-27 00:00:00','grupo',NULL,'DNI',NULL,'Grupo de 2 hermanos (Categoría)','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,68.00,0.00,68.00,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-27 08:53:26','2025-10-27 08:53:26'),('9983b1a8-7394-41a4-ab17-8499dcd0f213','7d1901c4-aaa2-11f0-9162-2e52115ea318','001','0000010','2025-10-27 00:00:00','grupo',NULL,'DNI',NULL,'Grupo de 2 hermanos (Categoría)','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,50.00,0.00,50.00,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-27 23:38:40','2025-10-27 23:38:40'),('9b9e176d-9c29-452c-af5c-f4ce45c9a232','7d1901c4-aaa2-11f0-9162-2e52115ea318','001','0000002','2025-10-17 00:00:00','grupo',NULL,'DNI',NULL,'Grupo de 1 hermanos','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,10.00,1.80,11.80,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-17 12:41:18','2025-10-17 12:41:18'),('a608e30a-29b5-44da-9c74-fbdcbc8c3083','7d1901c4-aaa2-11f0-9162-2e52115ea318','001','0000009','2025-10-27 00:00:00','grupo',NULL,'DNI','21321321','Grupo de 2 hermanos (Categoría)','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','USD',3.100,3.200,24.00,0.00,24.00,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-27 10:08:23','2025-10-27 10:08:23'),('acbe8439-2ec8-4fff-8d54-e6465cdab6be','7d1901c4-aaa2-11f0-9162-2e52115ea318','001','0000006','2025-10-27 00:00:00','grupo',NULL,'DNI',NULL,'Grupo de 2 hermanos (Categoría)','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','USD',3.120,3.120,24.00,0.00,24.00,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-27 09:27:22','2025-10-27 09:27:22'),('b92cf6f9-0cd1-4a98-baaf-2fdf8cd5a443','7d1901c4-aaa2-11f0-9162-2e52115ea318','001','0000013','2025-10-30 00:00:00','grupo',NULL,'DNI',NULL,'Grupo de 2 hermanos (Categoría)','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,24.00,0.00,24.00,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-30 23:26:33','2025-10-30 23:26:33'),('badc234c-5f18-4e98-8b0e-0c3249c41acf','7d18fea4-aaa2-11f0-9162-2e52115ea318','001','0000002','2025-10-17 00:00:00','hermano','06b889f7-ed84-4fbe-bede-681efa43b572','DNI','12311211',' ','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,25.00,4.50,29.50,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-17 12:12:24','2025-10-17 12:12:24'),('c0077852-2bdc-4a5e-ac78-bea8b639a2eb','29d2043b-9e9c-41c2-9104-7f5f10ec4cdf','001','0000001','2025-10-16 00:00:00','hermano','06b889f7-ed84-4fbe-bede-681efa43b572','DNI','12311211',' ','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,25.00,4.50,29.50,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-16 19:15:06','2025-10-16 19:15:06'),('c16cc160-9e31-4936-8eff-b4cf7ebb3bac','29d2043b-9e9c-41c2-9104-7f5f10ec4cdf','002','0000002','2025-10-16 00:00:00','hermano','ffbdaa13-1334-4a76-aa22-55a81216c87a','DNI','12121211',' ','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,500.00,0.00,500.00,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-16 23:17:02','2025-10-16 23:17:02'),('c793fbcc-3fd7-4693-b763-30112ac52e34','7d18fcce-aaa2-11f0-9162-2e52115ea318','001','0000001','2025-10-16 00:00:00','hermano','06b889f7-ed84-4fbe-bede-681efa43b572','DNI','12311211',' ','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,25.00,4.50,29.50,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-16 19:17:37','2025-10-16 19:17:37'),('cc16afb4-cad3-48ea-98fa-4e7803f9bf82','7d1901c4-aaa2-11f0-9162-2e52115ea318','001','0000012','2025-10-30 00:00:00','grupo',NULL,'DNI',NULL,'Grupo de 1 hermanos (Cuadrilla)','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,15.00,0.00,15.00,'dsadas','ACTIVO',NULL,NULL,NULL,'2025-10-30 23:09:08','2025-10-30 23:09:08'),('dddf8727-c9dd-400a-96d6-8af6aeb0b0db','29d2043b-9e9c-41c2-9104-7f5f10ec4cdf','002','0000009','2025-10-20 00:00:00','hermano','0d480b7f-6509-4189-bb6f-4bf47063d26c','DNI','11111222',' ','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,45.00,8.10,53.10,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-23 16:17:48','2025-10-23 16:17:48'),('df021c83-20f8-43d3-8fc3-73183f449929','7d190034-aaa2-11f0-9162-2e52115ea318','001','0000004','2025-10-31 00:00:00','grupo',NULL,'DNI',NULL,'Grupo de 2 hermanos (Categoría)','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,20.00,0.00,20.00,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-31 00:23:46','2025-10-31 00:23:46'),('e15da3e6-5b0d-4bf0-8e49-fae11ec8545f','7d1901c4-aaa2-11f0-9162-2e52115ea318','001','0000007','2025-10-27 00:00:00','hermano',NULL,'DNI','53523423','ANTECEDENTE PRUEBA BAUTIZO','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','USD',3.120,3.120,500.00,0.00,500.00,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-27 09:30:16','2025-10-27 09:30:16'),('e64728c8-c52c-47a6-8dcb-cef658b24f18','7d18fea4-aaa2-11f0-9162-2e52115ea318','001','0000005','2025-10-28 00:00:00','grupo',NULL,'DNI','34523422','Grupo de 2 hermanos (Categoría)','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,90.00,0.00,90.00,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-28 14:26:05','2025-10-28 14:26:05'),('fa1cb279-1355-4616-9f31-ae0d964e5f25','7d18fcce-aaa2-11f0-9162-2e52115ea318','002','0000005','2025-10-17 00:00:00','grupo',NULL,'DNI',NULL,'Grupo de 1 hermanos','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,10.00,1.80,11.80,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-17 12:14:31','2025-10-17 12:14:31');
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
INSERT INTO `ingreso_detalle` VALUES ('00e3b870-56d4-48ae-8a8e-5449781cd506','17f8fe58-c660-4d3e-bc5f-cba48ec802c6','6e123124-32f2-4bc7-877c-bc87ea8ac1f6','Const. Colegiatura',1,24.00,0.00,24.00,'Concepto general aplicado','2025-10-31 00:16:36'),('014a49c8-38d0-4fdc-84a0-e184346e05f6','76809c7d-12df-4c31-af6b-284e11103a40','6e123124-32f2-4bc7-877c-bc87ea8ac1f6','Const. Colegiatura',1,20.00,0.00,20.00,'Concepto general aplicado','2025-10-31 00:00:05'),('053eaa69-c00a-422d-93d3-36719a260c07','6dd09e13-a454-4c78-998a-09314f99ce05','29a2fa96-023d-41e6-a18e-be7220ccb9d6','Cert. Habilitación',1,25.00,0.00,25.00,NULL,'2025-10-16 19:15:31'),('064bf273-e946-4781-99f8-419ce6cf2969','4843a903-b6cf-4fea-a5bb-598db70af212','01cf6271-b1d4-4cac-90bc-b872ce32990d','Cuotas Ordinarias',1,23.00,0.00,23.00,'Concepto general aplicado','2025-10-31 00:20:23'),('0b7fe24c-018b-4ecb-9d85-342377ca6c0f','b92cf6f9-0cd1-4a98-baaf-2fdf8cd5a443','6e123124-32f2-4bc7-877c-bc87ea8ac1f6','Const. Colegiatura',1,12.00,0.00,12.00,'Concepto general aplicado','2025-10-30 23:26:33'),('0c0c3b37-b4e6-421c-8958-d96d0b50fcab','40261601-6017-45de-b91b-0ee7648a8a61','29a2fa96-023d-41e6-a18e-be7220ccb9d6','Cert. Habilitación',1,22.00,0.00,22.00,'Concepto general aplicado','2025-10-27 09:16:28'),('0dc15c79-8c42-4dd7-ab59-e75d2f91a763','c0077852-2bdc-4a5e-ac78-bea8b639a2eb','29a2fa96-023d-41e6-a18e-be7220ccb9d6','Cert. Habilitación',1,25.00,0.00,25.00,NULL,'2025-10-16 19:15:06'),('103594a1-b73a-45f9-8011-c9bdf348ca25','df021c83-20f8-43d3-8fc3-73183f449929','01cf6271-b1d4-4cac-90bc-b872ce32990d','Cuotas Ordinarias',1,10.00,0.00,10.00,'Concepto general aplicado','2025-10-31 00:23:46'),('1086ce93-7ef0-4247-835e-e5669fbde666','cc16afb4-cad3-48ea-98fa-4e7803f9bf82','01cf6271-b1d4-4cac-90bc-b872ce32990d','Cuotas Ordinarias',1,15.00,0.00,15.00,NULL,'2025-10-30 23:09:08'),('15144077-9bda-4c8f-9b42-310a3401b515','41af1ed7-7b7a-419e-a4a1-360259f9f623','426f2f03-be2d-4fca-a4e9-4f37e1a631a7','Colegiatura',1,12.00,0.00,12.00,'Concepto general aplicado','2025-10-31 00:36:17'),('15a5061b-5a75-4754-bc5e-2da72c21ebf3','badc234c-5f18-4e98-8b0e-0c3249c41acf','29a2fa96-023d-41e6-a18e-be7220ccb9d6','Cert. Habilitación',1,25.00,0.00,25.00,NULL,'2025-10-17 12:12:24'),('189d4785-3614-461a-96fa-89c229f45723','9983b1a8-7394-41a4-ab17-8499dcd0f213','29a2fa96-023d-41e6-a18e-be7220ccb9d6','Cert. Habilitación',1,25.00,0.00,25.00,NULL,'2025-10-27 23:38:40'),('2681ce3b-82f0-4c96-971b-ad64b0e5e300','698c6602-f69b-4711-a948-e926c6d9826e','6e123124-32f2-4bc7-877c-bc87ea8ac1f6','Const. Colegiatura',1,12.00,0.00,12.00,'Concepto general aplicado','2025-10-27 09:49:33'),('2a9f2ba0-3c38-4fed-9e65-08cd4ae27e26','997b2a77-6541-4ef3-accb-9e257e0929dc','01cf6271-b1d4-4cac-90bc-b872ce32990d','Cuotas Ordinarias',1,34.00,0.00,34.00,'Concepto general aplicado','2025-10-27 08:53:26'),('2b16c685-ce30-4762-ab30-49669f405dde','658a5d1c-c6de-4ba4-b1f2-f2baf6b46557','01cf6271-b1d4-4cac-90bc-b872ce32990d','Cuotas Ordinarias',1,60.00,0.00,60.00,'Concepto general aplicado','2025-10-31 01:53:24'),('2c7d26a9-f141-4180-9bc6-ceb5f56407b0','4843a903-b6cf-4fea-a5bb-598db70af212','01cf6271-b1d4-4cac-90bc-b872ce32990d','Cuotas Ordinarias',1,23.00,0.00,23.00,'Concepto general aplicado','2025-10-31 00:20:23'),('337035aa-c059-4cfb-a052-d87945f19a69','997b2a77-6541-4ef3-accb-9e257e0929dc','01cf6271-b1d4-4cac-90bc-b872ce32990d','Cuotas Ordinarias',1,34.00,0.00,34.00,'Concepto general aplicado','2025-10-27 08:53:26'),('357f8907-9280-42af-8067-ab1333ac5ac6','dddf8727-c9dd-400a-96d6-8af6aeb0b0db','7623a865-cfe4-41d2-9639-2077483a537d','Cambio de Diploma',1,45.00,0.00,45.00,NULL,'2025-10-23 16:17:48'),('3a4f9355-c1c1-490b-9a44-3f1defd0990b','c793fbcc-3fd7-4693-b763-30112ac52e34','29a2fa96-023d-41e6-a18e-be7220ccb9d6','Cert. Habilitación',1,25.00,0.00,25.00,NULL,'2025-10-16 19:17:37'),('3d624599-e32a-4613-9c47-0f1fc76b76b5','3fe5e2d8-6a31-4b4a-86c0-db1c63858770','6e123124-32f2-4bc7-877c-bc87ea8ac1f6','Const. Colegiatura',1,10.00,0.00,10.00,NULL,'2025-10-18 00:04:54'),('3fe7d550-04f2-46ad-a622-9dc009e9d82e','6db139a7-ef11-41a9-a32f-5d12e43a2724','7623a865-cfe4-41d2-9639-2077483a537d','Cambio de Diploma',1,45.00,0.00,45.00,NULL,'2025-10-17 03:33:18'),('3fef4359-00ac-4949-b30b-0b6754a17c34','5f80def6-63f1-41b4-bd72-969575a31263','6e123124-32f2-4bc7-877c-bc87ea8ac1f6','',1,10.00,0.00,10.00,NULL,'2025-10-28 16:27:25'),('401196ee-ca59-49b5-8659-176dd38688a2','2783e273-efaa-4538-8d6f-1eeef5c4446b','426f2f03-be2d-4fca-a4e9-4f37e1a631a7','Colegiatura',1,500.00,0.00,500.00,NULL,'2025-10-17 12:20:42'),('41306f4f-460f-44ad-9255-8e0123b5a37c','41af1ed7-7b7a-419e-a4a1-360259f9f623','426f2f03-be2d-4fca-a4e9-4f37e1a631a7','Colegiatura',1,12.00,0.00,12.00,'Concepto general aplicado','2025-10-31 00:36:17'),('41d1fa56-c8e4-4a0b-95b0-6e32bb5b6896','698c6602-f69b-4711-a948-e926c6d9826e','6e123124-32f2-4bc7-877c-bc87ea8ac1f6','Const. Colegiatura',1,12.00,0.00,12.00,'Concepto general aplicado','2025-10-27 09:49:33'),('4343ce4a-d96d-478f-994f-6e12cd9cba02','7348804c-055d-4442-a1e4-c12568695f44','426f2f03-be2d-4fca-a4e9-4f37e1a631a7','Colegiatura',1,500.00,0.00,500.00,NULL,'2025-10-16 19:30:01'),('451604b8-af50-45d0-9665-f94837fa57a4','28a15cae-0c5d-430a-899f-c2d817083b7f','29a2fa96-023d-41e6-a18e-be7220ccb9d6','Cert. Habilitación',1,25.00,0.00,25.00,NULL,'2025-10-16 23:13:58'),('4d88fbf7-89f1-4525-87c8-7e706d2cdcef','e15da3e6-5b0d-4bf0-8e49-fae11ec8545f','426f2f03-be2d-4fca-a4e9-4f37e1a631a7','Colegiatura',1,12.00,0.00,12.00,'Concepto general aplicado','2025-10-27 09:30:16'),('507dd4bc-3a40-41b8-87be-3e5d5ab36918','564c79b2-a136-4ec2-ab63-950adc2df9ff','426f2f03-be2d-4fca-a4e9-4f37e1a631a7','Colegiatura',1,500.00,0.00,500.00,NULL,'2025-10-31 00:17:29'),('528ff14b-49bd-4083-aa2d-1d761f58570b','0c78d63f-6ba9-4e80-9add-dc18191a2e47','7623a865-cfe4-41d2-9639-2077483a537d','Cambio de Diploma',1,45.00,0.00,45.00,NULL,'2025-10-21 11:32:58'),('589cf88a-ae76-4bae-a337-a53ce37a493c','acbe8439-2ec8-4fff-8d54-e6465cdab6be','6e123124-32f2-4bc7-877c-bc87ea8ac1f6','Const. Colegiatura',1,12.00,0.00,12.00,'Concepto general aplicado','2025-10-27 09:27:22'),('5c01a157-6991-4e8e-96ab-7f54105f82b0','40261601-6017-45de-b91b-0ee7648a8a61','29a2fa96-023d-41e6-a18e-be7220ccb9d6','Cert. Habilitación',1,22.00,0.00,22.00,'Concepto general aplicado','2025-10-27 09:16:28'),('6269bf3e-0a1b-41bc-9589-38c785886ccc','78966880-f341-4cb5-922a-114e0067a6cb','01cf6271-b1d4-4cac-90bc-b872ce32990d','Cuotas Ordinarias',1,60.00,0.00,60.00,'Concepto general aplicado','2025-10-30 23:13:09'),('629a71f4-894f-4ade-a73a-239b211a94eb','df021c83-20f8-43d3-8fc3-73183f449929','01cf6271-b1d4-4cac-90bc-b872ce32990d','Cuotas Ordinarias',1,10.00,0.00,10.00,'Concepto general aplicado','2025-10-31 00:23:46'),('7629b66e-17f3-462d-b726-9638bb95d7f7','e64728c8-c52c-47a6-8dcb-cef658b24f18','7623a865-cfe4-41d2-9639-2077483a537d','Cambio de Diploma',1,45.00,0.00,45.00,NULL,'2025-10-28 14:26:05'),('794fbcbc-dcb7-4204-9ee0-b6df303e51ac','73b88ed5-8cad-4be5-b7bb-494284688f42','01cf6271-b1d4-4cac-90bc-b872ce32990d','Cuotas Ordinarias',1,15.00,0.00,15.00,NULL,'2025-10-17 13:03:15'),('87274dcd-a464-464e-a576-bc4a06f06ff5','96b9c208-a9b5-461b-b74f-a30bb8a676ec','426f2f03-be2d-4fca-a4e9-4f37e1a631a7','Colegiatura',1,500.00,0.00,500.00,NULL,'2025-10-17 03:49:38'),('8776da57-a204-46d5-a71a-bba865cd64d5','acbe8439-2ec8-4fff-8d54-e6465cdab6be','6e123124-32f2-4bc7-877c-bc87ea8ac1f6','Const. Colegiatura',1,12.00,0.00,12.00,'Concepto general aplicado','2025-10-27 09:27:22'),('8feb1cec-ddf5-44fa-9516-3c423516e400','76809c7d-12df-4c31-af6b-284e11103a40','6e123124-32f2-4bc7-877c-bc87ea8ac1f6','Const. Colegiatura',1,20.00,0.00,20.00,'Concepto general aplicado','2025-10-31 00:00:05'),('99c59ae9-611a-43c0-84d1-3dff0400011e','08a872f2-3b17-4dbe-bf0b-2cd5bda925d5','7623a865-cfe4-41d2-9639-2077483a537d','Cambio de Diploma',1,45.00,0.00,45.00,NULL,'2025-11-12 14:09:49'),('9c98c1f4-a433-4153-801f-15442a4c094b','2fb08e41-3536-4e3d-90b9-c86a88949fad','01cf6271-b1d4-4cac-90bc-b872ce32990d','Cuotas Ordinarias',1,15.00,0.00,15.00,NULL,'2025-10-17 03:43:17'),('a2348fa8-afe7-4874-ab97-655421db7ee2','0f9109aa-9ebf-49ac-ac1b-345ca1414131','426f2f03-be2d-4fca-a4e9-4f37e1a631a7','Colegiatura',1,500.00,0.00,500.00,NULL,'2025-10-17 13:23:55'),('a6ccb65d-4bc6-4ce8-af9c-3cdc06a33f75','17f8fe58-c660-4d3e-bc5f-cba48ec802c6','6e123124-32f2-4bc7-877c-bc87ea8ac1f6','Const. Colegiatura',1,24.00,0.00,24.00,'Concepto general aplicado','2025-10-31 00:16:36'),('bb6049e9-8d73-419e-a7ba-c018d04a5259','b92cf6f9-0cd1-4a98-baaf-2fdf8cd5a443','6e123124-32f2-4bc7-877c-bc87ea8ac1f6','Const. Colegiatura',1,12.00,0.00,12.00,'Concepto general aplicado','2025-10-30 23:26:33'),('be3103ce-5657-4c8c-90f9-3a68101b0c1a','44121a0c-4db3-43f2-8471-0923fe6bfb0c','7623a865-cfe4-41d2-9639-2077483a537d','Cambio de Diploma',1,45.00,0.00,45.00,NULL,'2025-10-16 21:02:46'),('be3b0bdd-5a73-484b-9b90-c12659a43381','1a6f3a8d-7e7a-4ca3-8d0f-2a994f7bbce4','426f2f03-be2d-4fca-a4e9-4f37e1a631a7','Colegiatura',1,500.00,0.00,500.00,NULL,'2025-10-23 16:16:34'),('bfba2297-a2e7-491f-b815-982975381bd7','24699373-8607-48fa-8191-df2e387d3913','426f2f03-be2d-4fca-a4e9-4f37e1a631a7','Colegiatura',1,500.00,0.00,500.00,NULL,'2025-10-17 03:19:11'),('c85cdaf6-de4f-42b6-a5f6-8cc49371f0da','2689b518-3d48-46ca-ac8d-296aec186d46','01cf6271-b1d4-4cac-90bc-b872ce32990d','Cuotas Ordinarias',1,60.00,0.00,60.00,'Concepto general aplicado','2025-10-30 23:38:02'),('cccc8a6d-d110-42e2-8f68-488ca0b49955','7a7fc925-2674-46b4-bfc5-64724d472b1e','426f2f03-be2d-4fca-a4e9-4f37e1a631a7','Colegiatura',1,500.00,0.00,500.00,NULL,'2025-10-17 13:23:09'),('d3244cba-c9eb-448a-bfce-f3cbdd60c566','a608e30a-29b5-44da-9c74-fbdcbc8c3083','426f2f03-be2d-4fca-a4e9-4f37e1a631a7','Colegiatura',1,12.00,0.00,12.00,'Concepto general aplicado','2025-10-27 10:08:23'),('d4412e63-7414-4f6a-a6a9-030284b23e9e','7c60e761-ffdc-4543-8080-28a189e0388d','426f2f03-be2d-4fca-a4e9-4f37e1a631a7','Colegiatura',1,500.00,0.00,500.00,NULL,'2025-10-23 16:15:00'),('df81474c-a462-443d-a0ff-ba12ca19ef3a','5acf22cb-c616-428f-8e5d-400ca63873ff','01cf6271-b1d4-4cac-90bc-b872ce32990d','Cuotas Ordinarias',1,60.00,0.00,60.00,'Concepto general aplicado','2025-10-31 01:49:31'),('dfca1613-9711-4476-9253-080ecfb80dc8','925c6942-bdfe-461c-a760-e083f8fe7fc8','29a2fa96-023d-41e6-a18e-be7220ccb9d6','Cert. Habilitación',1,25.00,0.00,25.00,NULL,'2025-10-16 19:13:06'),('e04d2be8-c3b4-4c12-86ad-63e40ed42e10','2689b518-3d48-46ca-ac8d-296aec186d46','01cf6271-b1d4-4cac-90bc-b872ce32990d','Cuotas Ordinarias',1,60.00,0.00,60.00,'Concepto general aplicado','2025-10-30 23:38:02'),('e2486cbd-d83c-44ad-acf1-f8561c58008f','5acf22cb-c616-428f-8e5d-400ca63873ff','01cf6271-b1d4-4cac-90bc-b872ce32990d','Cuotas Ordinarias',1,60.00,0.00,60.00,'Concepto general aplicado','2025-10-31 01:49:31'),('e2a9124a-ac5b-4723-993f-41284d87fe6a','9983b1a8-7394-41a4-ab17-8499dcd0f213','29a2fa96-023d-41e6-a18e-be7220ccb9d6','Cert. Habilitación',1,25.00,0.00,25.00,NULL,'2025-10-27 23:38:40'),('e7259925-e5e6-4092-889c-27f4e93f88e1','461c2c07-016e-48c7-a66d-c1821bd90ea9','29a2fa96-023d-41e6-a18e-be7220ccb9d6','Cert. Habilitación',1,25.00,0.00,25.00,NULL,'2025-10-31 00:19:43'),('e775c10e-0a48-46db-9544-af4cf1dabec7','a608e30a-29b5-44da-9c74-fbdcbc8c3083','426f2f03-be2d-4fca-a4e9-4f37e1a631a7','Colegiatura',1,12.00,0.00,12.00,'Concepto general aplicado','2025-10-27 10:08:23'),('e79b24a7-d989-451e-8cb7-1209dc0100ce','0c5c1220-fe0a-4790-b6ef-95896281e40b','6e123124-32f2-4bc7-877c-bc87ea8ac1f6','Const. Colegiatura',1,10.00,0.00,10.00,NULL,'2025-10-17 14:01:37'),('e8f504e6-5259-4199-ad45-ae6711b31a81','658a5d1c-c6de-4ba4-b1f2-f2baf6b46557','01cf6271-b1d4-4cac-90bc-b872ce32990d','Cuotas Ordinarias',1,60.00,0.00,60.00,'Concepto general aplicado','2025-10-31 01:53:24'),('ea01b2e9-e6a6-43ba-b3d7-871c681e7eb7','c16cc160-9e31-4936-8eff-b4cf7ebb3bac','426f2f03-be2d-4fca-a4e9-4f37e1a631a7','Colegiatura',1,500.00,0.00,500.00,NULL,'2025-10-16 23:17:02'),('ebcb8641-4c03-4811-9270-18fc84b8c560','73eb9802-a2ff-4321-b3a6-51559ba32b46','426f2f03-be2d-4fca-a4e9-4f37e1a631a7','Colegiatura',1,500.00,0.00,500.00,NULL,'2025-10-17 13:05:10'),('eedc6f26-1a5b-45d5-a807-60cadb78bd9b','9b9e176d-9c29-452c-af5c-f4ce45c9a232','6e123124-32f2-4bc7-877c-bc87ea8ac1f6','Const. Colegiatura',1,10.00,0.00,10.00,NULL,'2025-10-17 12:41:18'),('f08599a4-6803-4579-bfa9-8059d6411efe','fa1cb279-1355-4616-9f31-ae0d964e5f25','6e123124-32f2-4bc7-877c-bc87ea8ac1f6','Const. Colegiatura',1,10.00,0.00,10.00,NULL,'2025-10-17 12:14:31'),('f6f1e716-4945-4256-8263-b627d666e7ae','78966880-f341-4cb5-922a-114e0067a6cb','01cf6271-b1d4-4cac-90bc-b872ce32990d','Cuotas Ordinarias',1,60.00,0.00,60.00,'Concepto general aplicado','2025-10-30 23:13:09'),('fb74d9b7-45b4-41c9-a52a-2d04d4396cbd','e64728c8-c52c-47a6-8dcb-cef658b24f18','7623a865-cfe4-41d2-9639-2077483a537d','Cambio de Diploma',1,45.00,0.00,45.00,NULL,'2025-10-28 14:26:05');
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
INSERT INTO `ingreso_detalle_hermano` VALUES ('003ffe37-c8e8-43fc-8384-39982909f053','a6ccb65d-4bc6-4ce8-af9c-3cdc06a33f75','dbbee3a4-a043-4ed1-ba1e-58d0c549ea19','2025-10-31 00:16:36'),('14871094-0147-4541-b7ab-3ff8065e1ff5','e2486cbd-d83c-44ad-acf1-f8561c58008f','9297916f-ccd0-442a-a4f7-514780ed4b71','2025-10-31 01:49:31'),('23d47c9a-f74c-44e5-80f3-fd28cd30e029','7629b66e-17f3-462d-b726-9638bb95d7f7','9297916f-ccd0-442a-a4f7-514780ed4b71','2025-10-28 14:26:05'),('2ed004a6-46e5-4b04-b9ef-55f6192dca9f','8feb1cec-ddf5-44fa-9516-3c423516e400','dbbee3a4-a043-4ed1-ba1e-58d0c549ea19','2025-10-31 00:00:05'),('30dccd1e-6184-4a2f-8820-2fa60c280e54','2b16c685-ce30-4762-ab30-49669f405dde','9297916f-ccd0-442a-a4f7-514780ed4b71','2025-10-31 01:53:24'),('35c0020b-755d-4823-be98-bcc8a789654e','5c01a157-6991-4e8e-96ab-7f54105f82b0','dbbee3a4-a043-4ed1-ba1e-58d0c549ea19','2025-10-27 09:16:28'),('365111a3-d33c-4288-9f97-d24e621a6036','0c0c3b37-b4e6-421c-8958-d96d0b50fcab','9297916f-ccd0-442a-a4f7-514780ed4b71','2025-10-27 09:16:28'),('495b35bf-9c41-41eb-88e5-840f8a21d954','c85cdaf6-de4f-42b6-a5f6-8cc49371f0da','dbbee3a4-a043-4ed1-ba1e-58d0c549ea19','2025-10-30 23:38:02'),('5c0aa975-103f-437c-a9c5-1aa2abd5a5cb','99c59ae9-611a-43c0-84d1-3dff0400011e','dbbee3a4-a043-4ed1-ba1e-58d0c549ea19','2025-11-12 14:09:49'),('5e061e5e-cdf2-4570-a6ee-6dc0aa513e29','3fef4359-00ac-4949-b30b-0b6754a17c34','','2025-10-28 16:27:25'),('5e556f2f-8330-4225-aef6-b25d13161cc7','e7259925-e5e6-4092-889c-27f4e93f88e1','dbbee3a4-a043-4ed1-ba1e-58d0c549ea19','2025-10-31 00:19:43'),('68442eda-90b2-4ab3-a0af-3b3ec345d9cc','00e3b870-56d4-48ae-8a8e-5449781cd506','9297916f-ccd0-442a-a4f7-514780ed4b71','2025-10-31 00:16:36'),('6ed3ea7e-90a5-40b8-8e5f-eeed4a2f28c1','e04d2be8-c3b4-4c12-86ad-63e40ed42e10','9297916f-ccd0-442a-a4f7-514780ed4b71','2025-10-30 23:38:02'),('71492d36-ae7a-4bb1-9a86-bfa7d5d1e048','507dd4bc-3a40-41b8-87be-3e5d5ab36918','dbbee3a4-a043-4ed1-ba1e-58d0c549ea19','2025-10-31 00:17:29'),('7a0f529b-1295-4fbf-9c27-0ef8e279bc63','1086ce93-7ef0-4247-835e-e5669fbde666','9297916f-ccd0-442a-a4f7-514780ed4b71','2025-10-30 23:09:08'),('7c7bab09-8d99-4dfc-aa75-45ab9bb17867','064bf273-e946-4781-99f8-419ce6cf2969','dbbee3a4-a043-4ed1-ba1e-58d0c549ea19','2025-10-31 00:20:23'),('7e7fd792-2dbd-46ba-b129-f9716aaa0990','15144077-9bda-4c8f-9b42-310a3401b515','9297916f-ccd0-442a-a4f7-514780ed4b71','2025-10-31 00:36:17'),('83b720ff-8805-4a48-92cb-8f7f1d149806','2a9f2ba0-3c38-4fed-9e65-08cd4ae27e26','dbbee3a4-a043-4ed1-ba1e-58d0c549ea19','2025-10-27 08:53:26'),('853ad1e4-9ad8-4bf7-8d96-3ad5ecf47a61','df81474c-a462-443d-a0ff-ba12ca19ef3a','dbbee3a4-a043-4ed1-ba1e-58d0c549ea19','2025-10-31 01:49:31'),('8697fc5b-8e97-49ee-b670-dbc211f4c314','2c7d26a9-f141-4180-9bc6-ceb5f56407b0','9297916f-ccd0-442a-a4f7-514780ed4b71','2025-10-31 00:20:23'),('872bf01e-ef61-46d7-bd29-d79bfb8b2be3','f6f1e716-4945-4256-8263-b627d666e7ae','9297916f-ccd0-442a-a4f7-514780ed4b71','2025-10-30 23:13:09'),('97e7bc5e-f125-4caa-aa32-cde90939adfd','e2a9124a-ac5b-4723-993f-41284d87fe6a','9297916f-ccd0-442a-a4f7-514780ed4b71','2025-10-27 23:38:40'),('acc6bc7c-3471-42c7-abc1-5d4bb0ad2699','337035aa-c059-4cfb-a052-d87945f19a69','9297916f-ccd0-442a-a4f7-514780ed4b71','2025-10-27 08:53:26'),('b15e1456-71ff-4f31-80f8-3be61a3292b4','589cf88a-ae76-4bae-a337-a53ce37a493c','9297916f-ccd0-442a-a4f7-514780ed4b71','2025-10-27 09:27:22'),('b1f04da7-52d1-4683-92f2-5d5ca49ce19a','41306f4f-460f-44ad-9255-8e0123b5a37c','dbbee3a4-a043-4ed1-ba1e-58d0c549ea19','2025-10-31 00:36:17'),('b1f8a0c3-a962-4d01-8c05-2a313749bf20','189d4785-3614-461a-96fa-89c229f45723','dbbee3a4-a043-4ed1-ba1e-58d0c549ea19','2025-10-27 23:38:40'),('b2df54e6-468a-4570-9fb0-a80cc1f23f2d','41d1fa56-c8e4-4a0b-95b0-6e32bb5b6896','9297916f-ccd0-442a-a4f7-514780ed4b71','2025-10-27 09:49:33'),('b2ea175a-6f40-434b-a657-df291e833229','0b7fe24c-018b-4ecb-9d85-342377ca6c0f','9297916f-ccd0-442a-a4f7-514780ed4b71','2025-10-30 23:26:33'),('ccf74f9d-1feb-4140-bd35-f74249572199','6269bf3e-0a1b-41bc-9589-38c785886ccc','dbbee3a4-a043-4ed1-ba1e-58d0c549ea19','2025-10-30 23:13:09'),('d1f88d9b-e94d-4a52-9387-7c53d29445f1','8776da57-a204-46d5-a71a-bba865cd64d5','dbbee3a4-a043-4ed1-ba1e-58d0c549ea19','2025-10-27 09:27:22'),('d488b17c-1375-438b-b25d-482c9e35d78d','2681ce3b-82f0-4c96-971b-ad64b0e5e300','dbbee3a4-a043-4ed1-ba1e-58d0c549ea19','2025-10-27 09:49:33'),('d90b0c04-e094-448e-91eb-7de5334c4fd3','629a71f4-894f-4ade-a73a-239b211a94eb','9297916f-ccd0-442a-a4f7-514780ed4b71','2025-10-31 00:23:46'),('e6d223f5-708b-4b96-9dd2-75aa687be37d','e775c10e-0a48-46db-9544-af4cf1dabec7','9297916f-ccd0-442a-a4f7-514780ed4b71','2025-10-27 10:08:23'),('ed25c731-c012-41df-92a2-bc95719fe362','fb74d9b7-45b4-41c9-a52a-2d04d4396cbd','dbbee3a4-a043-4ed1-ba1e-58d0c549ea19','2025-10-28 14:26:05'),('ef1d8dd1-cbe4-4c47-899c-e1c848433a32','bb6049e9-8d73-419e-a7ba-c018d04a5259','dbbee3a4-a043-4ed1-ba1e-58d0c549ea19','2025-10-30 23:26:33'),('f4663662-97c3-4a0f-91ae-16551c4a2ba6','014a49c8-38d0-4fdc-84a0-e184346e05f6','9297916f-ccd0-442a-a4f7-514780ed4b71','2025-10-31 00:00:05'),('f4caf2ac-ffe3-4a42-9b4d-3b6187244840','e8f504e6-5259-4199-ad45-ae6711b31a81','dbbee3a4-a043-4ed1-ba1e-58d0c549ea19','2025-10-31 01:53:24'),('f50000a9-f69a-406f-a2c3-9f14b2d3f0b5','4d88fbf7-89f1-4525-87c8-7e706d2cdcef','9297916f-ccd0-442a-a4f7-514780ed4b71','2025-10-27 09:30:16'),('f7d65a9f-3e6e-40e2-838e-61df3a409670','103594a1-b73a-45f9-8011-c9bdf348ca25','dbbee3a4-a043-4ed1-ba1e-58d0c549ea19','2025-10-31 00:23:46'),('fc995470-f3a6-48cb-887e-52800fec15ee','d3244cba-c9eb-448a-bfce-f3cbdd60c566','dbbee3a4-a043-4ed1-ba1e-58d0c549ea19','2025-10-27 10:08:23');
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ingreso_solicitudes_aprobacion`
--

LOCK TABLES `ingreso_solicitudes_aprobacion` WRITE;
/*!40000 ALTER TABLE `ingreso_solicitudes_aprobacion` DISABLE KEYS */;
INSERT INTO `ingreso_solicitudes_aprobacion` VALUES ('5cd9bf81-5d1e-44ea-8ef6-8c209f4d19a9','individual','727f7799-cb28-4cbf-9858-ee4d843f60e5','Gianella Llosa','78189086',NULL,NULL,NULL,NULL,'dsadsa','{\"serie\": \"\", \"numero\": \"\", \"tipo_documento_id\": \"\"}','pendiente','usuario_actual',NULL,'2025-10-27 09:05:20',NULL,NULL,NULL,'2025-10-27 14:05:20','2025-10-27 09:05:20'),('ab7550f4-4bad-437a-af2f-efae8b4f79f3','individual','720c6744-e846-4a94-9d2d-c3076ebd25ec','SUSPENDIDO PRUEBA CARGADOR','89995435','SUSPENDIDO',NULL,NULL,NULL,'dasdsa','{\"serie\": \"001\", \"numero\": \"0000004\", \"tipo_documento_id\": \"7d1901c4-aaa2-11f0-9162-2e52115ea318\"}','pendiente','usuario_actual',NULL,'2025-10-26 01:16:24',NULL,NULL,NULL,'2025-10-26 06:16:24','2025-10-26 01:16:24'),('c47e0fdf-2099-4fee-ac79-b0fe86d4c517','individual','06b889f7-ed84-4fbe-bede-681efa43b572',' ','12311211',NULL,NULL,NULL,NULL,'kfmsdkfkdslfmkdsl','{\"serie\": \"\", \"numero\": \"\", \"tipo_documento_id\": \"\"}','pendiente','usuario_actual',NULL,'2025-10-31 01:46:33',NULL,NULL,NULL,'2025-10-31 06:46:33','2025-10-31 01:46:33'),('d9c15f56-1975-4b9e-a0a7-1e2f05f013e7','individual','a9a09611-f378-4b00-9ef8-873bd368e7d2','PRUEBA HERMANO NIÑO PREUB HERMANO ACTIVO','34534234',NULL,NULL,NULL,NULL,'asdsads','{\"serie\": \"\", \"numero\": \"\", \"tipo_documento_id\": \"\"}','pendiente','usuario_actual',NULL,'2025-10-27 09:02:45',NULL,NULL,NULL,'2025-10-27 14:02:45','2025-10-27 09:02:45'),('fc9988a1-1d17-47ea-807a-43030d508364','individual','ffbdaa13-1334-4a76-aa22-55a81216c87a',' ','12121211',NULL,NULL,NULL,NULL,'dsadsa','{\"serie\": \"\", \"numero\": \"\", \"tipo_documento_id\": \"\"}','pendiente','usuario_actual',NULL,'2025-10-27 09:03:22',NULL,NULL,NULL,'2025-10-27 14:03:22','2025-10-27 09:03:22');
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
INSERT INTO `inventario` VALUES ('44df265a-9c90-11f0-ab8b-61762f892312','PROD001','Laptop HP','Laptop HP Pavilion 15',NULL,'44dbfcb4-9c90-11f0-ab8b-61762f892312',NULL,NULL,5.00,50.00,25.00,2500.00,NULL,'ACTIVO','2025-09-28 17:26:29','2025-09-28 17:26:29'),('44df5d28-9c90-11f0-ab8b-61762f892312','PROD002','Mouse Inalámbrico','Mouse inalámbrico Logitech',NULL,'44dbfcb4-9c90-11f0-ab8b-61762f892312',NULL,NULL,10.00,100.00,45.00,35.00,NULL,'ACTIVO','2025-09-28 17:26:29','2025-09-28 17:26:29'),('44df5ec2-9c90-11f0-ab8b-61762f892312','PROD003','Camisa Polo','Camisa polo de algodón',NULL,'44dd240e-9c90-11f0-ab8b-61762f892312',NULL,NULL,20.00,200.00,150.00,45.00,NULL,'ACTIVO','2025-09-28 17:26:29','2025-09-28 17:26:29'),('747f58f8-722c-460d-9229-7f7a7efdaa67','BIEN-289800','dasdsa','dasd','07d92f68-ef12-4403-8fd5-8ff539043bd9','44dbfcb4-9c90-11f0-ab8b-61762f892312','834bb12a-9c80-11f0-ab8b-61762f892312','04d80c69-bd13-4104-a214-7eac8855a4c4',1.00,5.00,3.00,10.00,'asdas','ACTIVO','2025-11-17 21:35:06','2025-11-18 14:07:25'),('9e83c129-90f0-41ad-ab85-bf2d8d0d6f6f','TEST002','Producto de Prueba 212','dasdasdas','c6c6b6a8-9c7a-11f0-ab8b-61762f892312','44dbfcb4-9c90-11f0-ab8b-61762f892312','834bb12a-9c80-11f0-ab8b-61762f892312','44d35e77-2fd3-429e-8bd4-9649d13966df',5.00,100.00,50.00,25.50,'dsad','ACTIVO','2025-09-28 21:55:34','2025-11-18 03:51:07'),('ca943ce6-9c85-11f0-ab8b-61762f892312','INV001','Smartphone Samsung','Smartphone modelo Galaxy','c6c5ea84-9c7a-11f0-ab8b-61762f892312','171c85e6-9c7c-11f0-ab8b-61762f892312','834bb12a-9c80-11f0-ab8b-61762f892312',NULL,10.00,100.00,50.00,500.00,'Producto en buen estado','ACTIVO','2025-09-28 16:11:29','2025-11-17 23:29:16'),('ca957520-9c85-11f0-ab8b-61762f892312','INV002','Martillo','Martillo de acero para construcción','c6c6b234-9c7a-11f0-ab8b-61762f892312','171cf170-9c7c-11f0-ab8b-61762f892312','834c9c34-9c80-11f0-ab8b-61762f892312',NULL,5.00,30.00,15.00,20.00,'Herramienta de calidad','INACTIVO','2025-09-28 16:11:29','2025-09-28 16:11:29'),('dc3e44ac-7600-48b7-a3fe-5b9c3cba699f','BIEN-116205','cxzcxz1232','dsad','c6c6b234-9c7a-11f0-ab8b-61762f892312','44dbfcb4-9c90-11f0-ab8b-61762f892312','834bb12a-9c80-11f0-ab8b-61762f892312','04d80c69-bd13-4104-a214-7eac8855a4c4',1.00,5.00,3.00,10.00,'sdasd','ACTIVO','2025-11-17 22:22:13','2025-11-18 15:35:37');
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
INSERT INTO `inventario_categorias` VALUES ('171c85e6-9c7c-11f0-ab8b-61762f892312','CAT001','Electrónica','Productos electrónicos de inventario','c6c5ea84-9c7a-11f0-ab8b-61762f892312','ACTIVO','2025-09-28 15:02:02','2025-09-28 15:02:02'),('171cf170-9c7c-11f0-ab8b-61762f892312','CAT002','Herramientas Manuales','Herramientas manuales de trabajo','c6c6b234-9c7a-11f0-ab8b-61762f892312','ACTIVO','2025-09-28 15:02:02','2025-09-28 15:02:02'),('44dbfcb4-9c90-11f0-ab8b-61762f892312','ELEC','Electrónicos','Productos electrónicos',NULL,'ACTIVO','2025-09-28 17:26:29','2025-09-28 17:26:29'),('44dd240e-9c90-11f0-ab8b-61762f892312','ROPA','Ropa','Prendas de vestir',NULL,'ACTIVO','2025-09-28 17:26:29','2025-09-28 17:26:29'),('44dd33a4-9c90-11f0-ab8b-61762f892312','OFIC','Oficina','Materiales de oficina','550e8400-e29b-41d4-a716-446655440002','ACTIVO','2025-09-28 17:26:29','2025-09-28 17:26:29'),('44dd35f2-9c90-11f0-ab8b-61762f892312','LIMP','Limpieza','Productos de limpieza','550e8400-e29b-41d4-a716-446655440002','ACTIVO','2025-09-28 17:26:29','2025-09-28 17:26:29'),('596d3a7a-9c7d-11f0-ab8b-61762f892312','CAT003','Insumos','Categoría para insumos médicos y materiales',NULL,'INACTIVO','2025-09-28 15:11:03','2025-09-28 15:11:03');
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
INSERT INTO `inventario_movimientos` (`id`, `inventario_id`, `tipo_movimiento_id`, `cantidad`, `precio_unitario`, `stock_anterior`, `stock_nuevo`, `motivo`, `documento_referencia`, `usuario_id`, `fecha_movimiento`, `estado`, `created_at`, `aprobado_por`, `fecha_aprobacion`, `orden_compra`, `egreso_id`) VALUES ('4a74eb18-5f2b-4bf5-9d8c-7c2d91d5ff9c','dc3e44ac-7600-48b7-a3fe-5b9c3cba699f','aae8a6dc-9c7d-11f0-ab8b-61762f892312',2.00,0.00,3.00,5.00,'Ingreso de stock',NULL,'1295a33f-1b98-4990-be28-59898ce3c7d6','2025-11-18 14:46:51','completado','2025-11-18 14:46:51',NULL,NULL,NULL,NULL),('738e4178-9c8d-11f0-ab8b-61762f892312','ca943ce6-9c85-11f0-ab8b-61762f892312','aae8a6dc-9c7d-11f0-ab8b-61762f892312',20.00,500.00,50.00,70.00,'Ingreso de stock','FAC12345',NULL,'2025-09-28 17:06:19','completado','2025-09-28 17:06:19',NULL,NULL,NULL,NULL),('738eb7f2-9c8d-11f0-ab8b-61762f892312','ca957520-9c85-11f0-ab8b-61762f892312','aae9f078-9c7d-11f0-ab8b-61762f892312',10.00,20.00,15.00,5.00,'Salida por venta','VTA67890',NULL,'2025-09-28 17:06:19','completado','2025-09-28 17:06:19',NULL,NULL,NULL,NULL),('93201a0d-5b11-4b1c-9ef6-eab8b1e18543','747f58f8-722c-460d-9229-7f7a7efdaa67','aae8a6dc-9c7d-11f0-ab8b-61762f892312',2.00,0.00,1.00,3.00,NULL,NULL,'1295a33f-1b98-4990-be28-59898ce3c7d6','2025-11-18 14:07:24','completado','2025-11-18 14:07:24',NULL,NULL,NULL,NULL),('c41c8d1f-3fe9-4257-8806-91e118ccac1b','dc3e44ac-7600-48b7-a3fe-5b9c3cba699f','aae9f078-9c7d-11f0-ab8b-61762f892312',2.00,0.00,5.00,3.00,'Salida de stock',NULL,'1295a33f-1b98-4990-be28-59898ce3c7d6','2025-11-18 15:35:37','completado','2025-11-18 15:35:37',NULL,NULL,NULL,NULL),('d58cf909-5061-47e9-9889-a2c9f1884cfb','dc3e44ac-7600-48b7-a3fe-5b9c3cba699f','aae8a6dc-9c7d-11f0-ab8b-61762f892312',2.00,0.00,1.00,3.00,NULL,NULL,'1295a33f-1b98-4990-be28-59898ce3c7d6','2025-11-18 14:05:40','completado','2025-11-18 14:05:40',NULL,NULL,NULL,NULL);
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
INSERT INTO `inventario_tipos` VALUES ('07d92f68-ef12-4403-8fd5-8ff539043bd9','prod011','Producto 01','descripción del producto','ACTIVO','2025-09-28 14:22:01','2025-09-28 14:22:01'),('26d21be2-1197-45c1-85b8-0eabe66598c0','product001','Producto 01','Descripción del producto','ACTIVO','2025-09-28 14:20:58','2025-09-28 14:20:58'),('53e3830b-b2fa-4928-b657-44cfd2ca0d35','product003','producto 03','Descripción del producto 03 - editado','ACTIVO','2025-09-28 15:00:28','2025-09-28 15:00:47'),('550e8400-e29b-41d4-a716-446655440001','PROD','Productos','Productos para venta','ACTIVO','2025-09-28 14:59:32','2025-09-28 14:59:32'),('550e8400-e29b-41d4-a716-446655440002','MAT','Materiales','Materiales de oficina','ACTIVO','2025-09-28 14:59:32','2025-09-28 14:59:32'),('c6c5ea84-9c7a-11f0-ab8b-61762f892312','TIPO001','Producto','Productos generales de inventario','ACTIVO','2025-09-28 14:52:38','2025-09-28 14:52:38'),('c6c6b234-9c7a-11f0-ab8b-61762f892312','TIPO002','Herramienta','Herramientas y equipos de trabajo','ACTIVO','2025-09-28 14:52:38','2025-09-28 14:52:38'),('c6c6b6a8-9c7a-11f0-ab8b-61762f892312','TIPO003','Material','Materiales de oficina y otros','INACTIVO','2025-09-28 14:52:38','2025-09-28 14:52:38');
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
INSERT INTO `inventario_tipos_movimiento` VALUES ('aae8a6dc-9c7d-11f0-ab8b-61762f892312','MOV001','Ingreso','Ingreso de productos al inventario','ENTRADA',0,'ACTIVO','2025-09-28 15:13:20','2025-09-28 15:13:20'),('aae9f078-9c7d-11f0-ab8b-61762f892312','MOV002','Salida','Salida de productos del inventario','SALIDA',1,'ACTIVO','2025-09-28 15:13:20','2025-09-28 15:13:20');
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
INSERT INTO `inventario_ubicaciones` VALUES ('04d80c69-bd13-4104-a214-7eac8855a4c4','BOD002','Bodega Sur','Bodega ubicada en el sector sur',NULL,NULL,'INACTIVO','2025-09-28 20:30:48','2025-09-28 20:30:48'),('44d35e77-2fd3-429e-8bd4-9649d13966df','DEP001','Depósito Central','Depósito central de materiales',NULL,NULL,'ACTIVO','2025-09-28 20:30:48','2025-09-28 20:30:48'),('53b51e74-4c57-4806-a007-814b358d3ceb','BOD001','Bodega Norte','Bodega ubicada en el sector norte',NULL,NULL,'ACTIVO','2025-09-28 20:30:48','2025-09-28 20:30:48'),('61152e91-9963-4dbb-b4cd-dd6542e62816','ALM002','Almacén Secundario','Almacén secundario para productos especiales',NULL,NULL,'ACTIVO','2025-09-28 20:30:48','2025-09-28 20:30:48'),('94dd4e69-71ff-48ff-a6ce-55db0d48fc73','ALM001','Almacén Principal','Almacén principal de la empresa',NULL,NULL,'ACTIVO','2025-09-28 20:30:48','2025-09-28 20:30:48');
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
INSERT INTO `inventario_unidades_medida` VALUES ('834bb12a-9c80-11f0-ab8b-61762f892312','UM001','Kilogramo','kg','Unidad de medida para peso','ACTIVO','2025-09-28 15:33:42','2025-09-28 15:33:42'),('834c9c34-9c80-11f0-ab8b-61762f892312','UM002','Metro','m','Unidad de medida para longitud','INACTIVO','2025-09-28 15:33:42','2025-09-28 15:33:42');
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
INSERT INTO `metodo_pago` VALUES ('18def9bc-91e2-11f0-b02c-b54d640e1a59','1','Pago Efectivo',1),('18df1b04-91e2-11f0-b02c-b54d640e1a59','2','Dep. Caja Arequipa',1),('18df1c1c-91e2-11f0-b02c-b54d640e1a59','3','Trans. Caja Arequipa',1),('18df1c62-91e2-11f0-b02c-b54d640e1a59','4','Dep. BCP',1),('18df1c94-91e2-11f0-b02c-b54d640e1a59','5','Trans. BCP',1);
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
INSERT INTO `notificaciones` VALUES ('1a50f51c-edaf-4c23-85d5-e16fa2481a74','0142f3e0-1ec8-4092-af52-1e8e45b781fd','','documento_iniciado','Proceso Iniciado','El documento \"Nuevo bvcbvc\" ha sido iniciado y está listo para revisión','',0,NULL,'normal','{\"accion\": \"revisar_documento\", \"documento_id\": \"12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7\"}','2025-11-05 16:49:35'),('249b9443-5ea2-45ff-b2a0-17d89ca46ad0','0142f3e0-1ec8-4092-af52-1e8e45b781fd','','requiere_aprobacion','Aprobación Solicitada','La secretaría ha solicitado aprobación del paso: Aprobación Final en el documento \"Nuevo bvcbvc\"','',0,NULL,'normal','{\"accion\": \"aprobar_paso\", \"paso_id\": \"b2c3d4e5-f6g7-8901-bcde-f23456789012\", \"documento_id\": \"12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7\"}','2025-11-10 06:07:34'),('27da0365-e823-4b34-a3eb-42167ec0eb62','0142f3e0-1ec8-4092-af52-1e8e45b781fd','','archivamiento_solicitado','Archivamiento Solicitado','La secretaría ha solicitado el archivamiento del documento \"Nuevo bvcbvc\". Comentario: sdasdsa','',0,NULL,'normal','{\"accion\": \"ver_documento\", \"documento_id\": \"12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7\"}','2025-11-10 16:24:48'),('2be1eede-bf80-4609-a76e-86d2c23beedf','0142f3e0-1ec8-4092-af52-1e8e45b781fd','','documento_iniciado','Proceso Iniciado','El documento \"Nuevo bvcbvc\" ha sido iniciado y está listo para revisión','',0,NULL,'normal','{\"accion\": \"revisar_documento\", \"documento_id\": \"12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7\"}','2025-11-05 16:47:41'),('394c142e-0060-428d-ab5c-2b6ebd6ce78f','0142f3e0-1ec8-4092-af52-1e8e45b781fd','','documento_iniciado','Proceso Iniciado','El documento \"Nuevo bvcbvc\" ha sido iniciado y está listo para revisión','',0,NULL,'normal','{\"accion\": \"revisar_documento\", \"documento_id\": \"12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7\"}','2025-11-05 17:32:10'),('3b2f6eaf-1b7c-467f-8a37-e1fd58239e2e','0142f3e0-1ec8-4092-af52-1e8e45b781fd','','documento_iniciado','Proceso Iniciado','El documento \"Nuevo bvcbvc\" ha sido iniciado y está listo para revisión','',0,NULL,'normal','{\"accion\": \"revisar_documento\", \"documento_id\": \"12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7\"}','2025-11-05 16:35:02'),('3b69540a-b25d-11f0-9015-029f1794a372','1295a33f-1b98-4990-be28-59898ce3c7d6',NULL,'exito','Solicitud Aprobada','Tu solicitud SOL-2025-0006 ha sido aprobada','/finanzas/egresos/solicitudes/d5776a82-5053-4329-ad0a-03042dac8785',0,NULL,'normal',NULL,'2025-10-26 11:16:34'),('431329c3-693d-49c9-a0fc-feb71051f349','0142f3e0-1ec8-4092-af52-1e8e45b781fd','','documento_iniciado','Proceso Iniciado','El documento \"Nuevo bvcbvc\" ha sido iniciado y está listo para revisión','',0,NULL,'normal','{\"accion\": \"revisar_documento\", \"documento_id\": \"12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7\"}','2025-11-05 17:10:17'),('45f998f6-0d11-43fb-8c47-dc90d82c43f0','0142f3e0-1ec8-4092-af52-1e8e45b781fd','','documento_iniciado','Proceso Iniciado','El documento \"Nuevo bvcbvc\" ha sido iniciado y está listo para revisión','',0,NULL,'normal','{\"accion\": \"revisar_documento\", \"documento_id\": \"12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7\"}','2025-11-05 16:40:38'),('a746ffa2-f39a-4611-abd4-76aa6da5f121','0142f3e0-1ec8-4092-af52-1e8e45b781fd','','documento_iniciado','Proceso Iniciado','El documento \"Nuevo bvcbvc\" ha sido iniciado y está listo para revisión','',0,NULL,'normal','{\"accion\": \"revisar_documento\", \"documento_id\": \"12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7\"}','2025-11-05 17:16:32'),('aa3f1478-b244-11f0-9015-029f1794a372','1295a33f-1b98-4990-be28-59898ce3c7d6',NULL,'error','Solicitud Rechazada','Tu solicitud SOL-2025-0002 ha sido rechazada: njknjk','/finanzas/egresos/solicitudes/c4594a12-5b66-4dcf-b42f-c3cad6276e22',0,NULL,'normal',NULL,'2025-10-26 08:20:43'),('b7068709-9766-411f-a9dc-b50918151c61','0142f3e0-1ec8-4092-af52-1e8e45b781fd','','documento_iniciado','Proceso Iniciado','El documento \"Nuevo bvcbvc\" ha sido iniciado y está listo para revisión','',0,NULL,'normal','{\"accion\": \"revisar_documento\", \"documento_id\": \"12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7\"}','2025-11-05 16:56:25'),('c4b68482-c93b-4fa9-a650-b77ccb2a5190','0142f3e0-1ec8-4092-af52-1e8e45b781fd','','documento_iniciado','Proceso Iniciado','El documento \"Nuevo bvcbvc\" ha sido iniciado y está listo para revisión','',0,NULL,'normal','{\"accion\": \"revisar_documento\", \"documento_id\": \"12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7\"}','2025-11-05 16:54:41'),('ead92e6e-1818-4594-85a3-f4ab1dd505ba','0142f3e0-1ec8-4092-af52-1e8e45b781fd','','documento_iniciado','Proceso Iniciado','El documento \"Nuevo bvcbvc\" ha sido iniciado y está listo para revisión','',0,NULL,'normal','{\"accion\": \"revisar_documento\", \"documento_id\": \"12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7\"}','2025-11-05 17:39:53'),('f54f16f5-6282-417c-93ac-34d0925bbfb7','0142f3e0-1ec8-4092-af52-1e8e45b781fd','','documento_iniciado','Proceso Iniciado','El documento \"Nuevo bvcbvc\" ha sido iniciado y está listo para revisión','',0,NULL,'normal','{\"accion\": \"revisar_documento\", \"documento_id\": \"12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7\"}','2025-11-05 16:28:20'),('fbc6ba8c-b21f-11f0-9015-029f1794a372','1295a33f-1b98-4990-be28-59898ce3c7d6',NULL,'exito','Solicitud Aprobada','Tu solicitud SOL-2025-0005 ha sido aprobada','/finanzas/egresos/solicitudes/e23da70d-f698-4851-bf63-1c62f191f652',0,NULL,'normal',NULL,'2025-10-26 03:58:08');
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
INSERT INTO `pago_egreso` VALUES ('0996ca38-ab0e-4516-980c-bcb6b920932f','7fd851f8-7e6a-4053-8fb7-0be020ac3d05','2025-10-25',0.02,'PEN','transferencia',NULL,NULL,NULL,NULL,NULL,'2025-10-25 13:19:59','2025-10-25 13:19:59'),('106a595a-f669-4794-a491-53ba44179f83','4e58acc5-9e7d-47f4-b02b-62a0fbe67b1b','2025-10-25',118.00,'PEN','transferencia',NULL,NULL,NULL,NULL,NULL,'2025-10-25 20:04:37','2025-10-25 20:04:37'),('34217879-36de-4e17-a2ed-e0f8243fa743','4db85782-08a0-44d8-abe1-eba8fe7127eb','2025-10-25',0.12,'PEN','transferencia',NULL,NULL,NULL,NULL,NULL,'2025-10-25 09:00:03','2025-10-25 09:00:03'),('3bcf06cc-1586-4e12-abaa-353ddf7ec113','ee0f773f-630a-4735-ba3d-df63fbef084f','2025-10-26',153.40,'PEN','transferencia',NULL,NULL,NULL,NULL,NULL,'2025-10-26 00:06:55','2025-10-26 00:06:55'),('4887e612-382f-49ad-9cd3-57c6da80332c','b1d6d2ac-e3e0-48b7-82b3-be24ec684297','2025-10-25',951.08,'PEN','transferencia',NULL,NULL,NULL,NULL,NULL,'2025-10-25 18:12:45','2025-10-25 18:12:45'),('5744002a-9c5a-4efc-99f4-4d2a26d8276a','2f0240c1-a682-40ba-b18e-5e67bd0257fc','2025-10-25',0.01,'PEN','transferencia',NULL,NULL,NULL,NULL,NULL,'2025-10-25 13:44:45','2025-10-25 13:44:45'),('6c9b7e52-5be9-42a3-8603-7cc37b66803f','1d4f5494-90b9-4597-ad14-1f947eeede9d','2025-10-26',129.80,'PEN','transferencia',NULL,NULL,NULL,NULL,NULL,'2025-10-26 00:04:59','2025-10-26 00:04:59'),('6d829f46-3474-48b8-b6c8-2d53db12ae0c','56de8b6f-4a1a-40b3-bfc6-9845a955321b','2025-10-25',200.00,'PEN','transferencia',NULL,NULL,NULL,NULL,NULL,'2025-10-25 09:30:50','2025-10-25 09:30:50'),('7108a7ad-7eb7-4db0-8e7a-f56eebb0fbfc','fca9d905-ef8b-4ecd-af20-04ec1a2392d6','2025-10-25',141.60,'PEN','transferencia',NULL,NULL,NULL,NULL,NULL,'2025-10-25 17:57:23','2025-10-25 17:57:23'),('758087d0-6320-47cb-9926-4f2b924c68f0','588a0591-7e3a-4f57-b632-485e658db357','2025-10-25',0.01,'PEN','transferencia',NULL,NULL,NULL,NULL,NULL,'2025-10-25 13:21:01','2025-10-25 13:21:01'),('79d6353e-97e6-431f-acdc-aab63bdc8c77','7fecdd7c-766d-4226-b36b-6821b3d1c380','2025-10-25',120.00,'PEN','transferencia',NULL,NULL,NULL,NULL,NULL,'2025-10-25 09:39:54','2025-10-25 09:39:54'),('88bd9097-ddfd-4497-a893-01a4b8f3caac','24076588-dec0-4738-8056-f2f1059298ae','2025-10-26',23.60,'PEN','transferencia',NULL,NULL,NULL,NULL,NULL,'2025-10-26 00:05:46','2025-10-26 00:05:46'),('8b191b66-2ace-49c0-bb09-a40e41865570','ec244df8-415c-486d-91dd-719791b9d7b3','2025-10-25',120.00,'PEN','transferencia',NULL,NULL,NULL,NULL,NULL,'2025-10-25 13:18:08','2025-10-25 13:18:08'),('8e42b926-7f3b-4e9c-9c8b-ba1b70a62a5c','b736eab3-e256-4ef0-8318-d6a75c5892f7','2025-10-25',11.80,'PEN','transferencia',NULL,NULL,NULL,NULL,NULL,'2025-10-25 10:53:57','2025-10-25 10:53:57'),('9a3d291c-30ee-4385-8d98-7aa40ab3e610','eaaa48cb-b13d-4ffa-9c90-cc47ab082951','2025-10-25',40.00,'PEN','transferencia',NULL,NULL,NULL,NULL,NULL,'2025-10-25 09:28:40','2025-10-25 09:28:40'),('a628b023-b83a-4572-bd2a-0a430c7b41bd','e23b2260-104e-45ad-9e3a-6b1cfbe0581c','2025-10-25',0.02,'PEN','transferencia',NULL,NULL,NULL,NULL,NULL,'2025-10-25 13:18:58','2025-10-25 13:18:58'),('b15ca9dc-1ae6-4d9d-a0a8-e2ac34445fe2','ed1b62e6-ec2c-478a-a95d-1c2835abba56','2025-10-26',500.00,'PEN','efectivo',NULL,NULL,NULL,NULL,NULL,'2025-10-26 10:01:07','2025-10-26 10:01:07'),('b5c689de-9286-4e46-987a-5cee3c1c8736','99459f44-b68a-4782-b063-018ef3560f5d','2025-10-25',0.01,'PEN','transferencia',NULL,NULL,NULL,NULL,NULL,'2025-10-25 13:43:34','2025-10-25 13:43:34'),('e67a602a-a191-4f35-90eb-9a9a2b45095b','fe74d12e-2ecc-4480-85d5-cdfb418f5534','2025-10-31',60.00,'PEN','transferencia',NULL,NULL,NULL,NULL,NULL,'2025-10-31 02:08:10','2025-10-31 02:08:10'),('ef84e511-9e51-4bc7-b13b-141469ef2fe2','cef3af78-f3f0-4ffb-9dd5-c6b928bc29bb','2025-10-25',141.60,'PEN','transferencia',NULL,NULL,NULL,NULL,NULL,'2025-10-25 17:52:31','2025-10-25 17:52:31'),('f2458919-f879-4a7a-abd3-85a9b773a04b','64e6eab4-2677-4779-a963-7a5e1d7f77ba','2025-10-25',420.00,'PEN','transferencia',NULL,NULL,NULL,NULL,NULL,'2025-10-25 13:59:13','2025-10-25 13:59:13'),('f4647ad6-7564-49ba-8799-2d6b7bdb59fe','b4b64f83-0c9e-4c2d-8aec-3bf7cb507b55','2025-10-25',141.60,'PEN','transferencia',NULL,NULL,NULL,NULL,NULL,'2025-10-25 14:26:09','2025-10-25 14:26:09'),('f6d7cd0b-f116-4ff2-ab6a-7946b7a7d366','ed1b62e6-ec2c-478a-a95d-1c2835abba56','2025-10-25',120.00,'PEN','transferencia',NULL,NULL,NULL,NULL,NULL,'2025-10-25 11:38:24','2025-10-25 11:38:24'),('f7543e0d-df34-4337-9326-2d3503dbb5e3','ed1b62e6-ec2c-478a-a95d-1c2835abba56','2025-10-26',200.00,'PEN','transferencia',NULL,NULL,NULL,NULL,NULL,'2025-10-26 10:02:43','2025-10-26 10:02:43'),('paaa-1111-aaaa-1111-aaaa1111aaaa','aaaa1111-aaaa-1111-aaaa-111111111111','2025-09-02',5900.00,'PEN','Transferencia Bancaria',NULL,NULL,NULL,NULL,NULL,'2025-10-22 00:14:02','2025-10-22 00:14:02'),('pbbb-2222-bbbb-2222-bbbb2222bbbb','bbbb2222-bbbb-2222-bbbb-222222222222','2025-09-06',944.00,'PEN','Efectivo',NULL,NULL,NULL,NULL,NULL,'2025-10-22 00:14:02','2025-10-22 00:14:02'),('pccc-3333-cccc-3333-cccc3333cccc','cccc3333-cccc-3333-cccc-333333333333','2025-09-11',1416.00,'USD','Tarjeta de Crédito',NULL,NULL,NULL,NULL,NULL,'2025-10-22 00:14:02','2025-10-22 00:14:02');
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
INSERT INTO `proveedor` VALUES ('11111111-1111-1111-1111-111111111111','RUC','20123456789','Proveedor de Tecnología SAC','TechPerú','Av. Principal 123 - Lima','012345678','contacto@techperu.com'),('22222222-2222-2222-2222-222222222222','RUC','20456789123','Distribuidora de Útiles SAC','UtilMarket','Jr. Comercio 456 - Arequipa','054987654','ventas@utilmarket.com'),('33333333-3333-3333-3333-333333333333','DNI','87654321','Juan Pérez',NULL,'Calle Los Laureles 789 - Cusco','084765432','juanperez@gmail.com'),('426f2f03-be2d-4fca-a4e9-4f37e1a631a7','RUC','10481890867','Arturo Ticona','Room Estudio Creativo','Av los gatitos','921326312','aticona@roomstudio.pe');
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
INSERT INTO `requerimientos` VALUES ('f953bfb0-9e1b-11f0-8b43-2f0fbe8a7bca','f658cdb1-94f7-4531-a9ed-0a34dfe51e3b','REQ-001','Solicitud de equipo de oficina','Se solicita la compra de una impresora para el departamento','2025-09-25','Pendiente','Pendiente aprobación por parte de la gerencia','2025-09-30 16:39:03','2025-09-30 16:39:03'),('f953d004-9e1b-11f0-8b43-2f0fbe8a7bca','f658cdb1-94f7-4531-a9ed-0a34dfe51e3b','REQ-002','Revisión de documentos archivados','Revisión de documentos antiguos para actualización','2025-09-24','En Proceso','Requiere organización por parte del área de archivo','2025-09-30 16:39:03','2025-09-30 16:39:03');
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
INSERT INTO `requerimientos_tipos` VALUES ('f94d9b4e-9e1b-11f0-8b43-2f0fbe8a7bca','REQ-001','Solicitud de equipo de oficina','Activo','2025-09-30 16:39:03','2025-09-30 16:39:03'),('f94de41e-9e1b-11f0-8b43-2f0fbe8a7bca','REQ-002','Revisión de documentos archivados','Activo','2025-09-30 16:39:03','2025-09-30 16:39:03'),('f94de4aa-9e1b-11f0-8b43-2f0fbe8a7bca','REQ-003','Aprobación de proyectos internos','Activo','2025-09-30 16:39:03','2025-09-30 16:39:03'),('f94de4f0-9e1b-11f0-8b43-2f0fbe8a7bca','REQ-004','Solicitud de ampliación de plazo','Inactivo','2025-09-30 16:39:03','2025-09-30 16:39:03');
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
INSERT INTO `roles` VALUES ('4616670e-af64-11f0-bc4c-ba6cee652db4','Superadministrador','[\"*\", \"gestionar_usuarios\", \"asignar_roles\", \"ver_dashboard\", \"ver_hermanos\", \"crear_hermanos\", \"editar_hermanos\", \"eliminar_hermanos\", \"ver_secretaria\", \"crear_secretaria\", \"editar_secretaria\", \"eliminar_secretaria\", \"ver_eventos\", \"crear_eventos\", \"editar_eventos\", \"eliminar_eventos\", \"ver_asistencias\", \"registrar_asistencias\", \"ver_certificados\", \"generar_certificados\", \"ver_egresos\", \"crear_egresos\", \"editar_egresos\", \"eliminar_egresos\", \"ver_ingresos\", \"crear_ingresos\", \"editar_ingresos\", \"eliminar_ingresos\", \"ver_inventario\", \"crear_inventario\", \"editar_inventario\", \"eliminar_inventario\", \"aprobar_movimientos\", \"ver_reportes\", \"generar_reportes\", \"configuracion\"]','2025-10-22 16:29:25','Acceso completo al sistema. Puede gestionar usuarios, asignar roles y acceder a todos los módulos.','2025-10-22 16:29:25'),('461749a8-af64-11f0-bc4c-ba6cee652db4','Mayordomo','[\"ver_dashboard\", \"ver_hermanos\", \"crear_hermanos\", \"editar_hermanos\", \"eliminar_hermanos\", \"ver_secretaria\", \"crear_secretaria\", \"editar_secretaria\", \"ver_eventos\", \"crear_eventos\", \"editar_eventos\", \"eliminar_eventos\", \"ver_asistencias\", \"registrar_asistencias\", \"ver_certificados\", \"generar_certificados\", \"ver_egresos\", \"crear_egresos\", \"editar_egresos\", \"ver_ingresos\", \"crear_ingresos\", \"editar_ingresos\", \"ver_inventario\", \"crear_inventario\", \"editar_inventario\", \"aprobar_movimientos\", \"ver_reportes\", \"generar_reportes\", \"configuracion\"]','2025-10-22 16:29:25','Acceso completo a todos los módulos excepto gestión de usuarios. Puede ver, crear, editar y eliminar en todos los módulos operativos.','2025-10-22 16:29:25'),('461770b8-af64-11f0-bc4c-ba6cee652db4','Secretaria','[\"ver_dashboard\", \"ver_hermanos\", \"crear_hermanos\", \"editar_hermanos\", \"ver_secretaria\", \"crear_secretaria\", \"editar_secretaria\", \"ver_eventos\", \"crear_eventos\", \"editar_eventos\", \"ver_asistencias\", \"registrar_asistencias\", \"ver_certificados\", \"generar_certificados\"]','2025-10-22 16:29:25','Acceso a módulos de hermanos, secretaría, eventos, asistencias y certificados. Puede registrar y gestionar información de hermanos y eventos.','2025-10-22 16:29:25'),('46177536-af64-11f0-bc4c-ba6cee652db4','Tesorero','[\"ver_dashboard\", \"ver_egresos\", \"crear_egresos\", \"editar_egresos\", \"eliminar_egresos\", \"ver_ingresos\", \"crear_ingresos\", \"editar_ingresos\", \"eliminar_ingresos\", \"ver_inventario\", \"crear_inventario\", \"editar_inventario\", \"aprobar_movimientos\", \"ver_reportes\", \"generar_reportes\"]','2025-10-22 16:29:25','Acceso exclusivo a módulos financieros: tesorería (egresos/ingresos) e inventario. Puede gestionar finanzas, aprobar movimientos y generar reportes financieros.','2025-10-22 16:29:25'),('550e8400-e29b-41d4-a716-446655440001','admin','{\"user\": true, \"admin\": true, \"moderator\": true}','2025-08-30 20:46:49',NULL,'2025-10-22 16:18:49'),('550e8400-e29b-41d4-a716-446655440002','moderator','{\"user\": true, \"moderator\": true}','2025-08-30 20:46:49',NULL,'2025-10-22 16:18:49'),('550e8400-e29b-41d4-a716-446655440003','user','{\"user\": true}','2025-08-30 20:46:49',NULL,'2025-10-22 16:18:49'),('550e8400-e50b-41d4-a716-446655440003','Solicitante','{\"user\": true}','2025-08-30 20:46:49',NULL,'2025-10-22 16:18:49'),('550e8400-e89b-41d4-a716-446655440003','Hermano','{\"user\": true}','2025-08-30 20:46:49',NULL,'2025-10-22 16:18:49'),('c9617e6c-c0af-11f0-ac12-4f6f3feeeedb','Fiscalizador','[\"ver_dashboard\", \"ver_hermanos\", \"crear_hermanos\", \"editar_hermanos\", \"ver_secretaria\", \"crear_secretaria\", \"editar_secretaria\", \"ver_eventos\", \"crear_eventos\", \"editar_eventos\", \"ver_asistencias\", \"registrar_asistencias\", \"ver_certificados\", \"generar_certificados\", \"ver_egresos\", \"crear_egresos\", \"editar_egresos\", \"ver_ingresos\", \"crear_ingresos\", \"editar_ingresos\", \"ver_inventario\", \"crear_inventario\", \"editar_inventario\", \"ver_reportes\", \"generar_reportes\", \"ver_fiscalizacion\", \"crear_fiscalizacion\", \"editar_fiscalizacion\", \"eliminar_fiscalizacion\", \"gestionar_casos\", \"ver_estadisticas_fiscalizacion\"]','2025-11-13 16:42:47','Acceso a módulos de secretaría, tesorería, fiscalización y hermandad. Puede gestionar casos de fiscalización, ver información financiera y administrar datos de hermanos.','2025-11-13 16:42:47');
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
INSERT INTO `salones` VALUES ('','','Iglesia San Agustín','Templo principal - Capacidad: 200 personas',200,NULL,NULL,0.00,1,0,NULL,'2025-10-30 12:37:55','2025-10-30 12:37:55','disponible','[\"proyector\", \"sistema_audio\", \"sillas\"]'),('55216780-aedd-11f0-bdea-19277bf14894','AUD-001','Auditorio V2','dsadsa',300,NULL,NULL,0.00,1,0,NULL,'2025-10-22 00:23:28','2025-11-18 16:54:13','ocupado',NULL),('7e46b578-c0c0-4308-b45d-22f73008c322','CA-830','casdas asd','asdasdsa',12,'por ahi',NULL,0.00,1,0,NULL,'2025-11-11 16:29:21','2025-11-11 16:29:21','disponible','[\"sonido\"]'),('a522e6bc-af66-11f0-bc4c-ba6cee652db4','IGL-SA','Iglesia San Agustín','Templo principal de la hermandad',200,NULL,NULL,0.00,1,0,NULL,'2025-10-22 16:46:24','2025-10-22 16:46:24','disponible','[\"proyector\", \"sonido\", \"wifi\", \"aire_acondicionado\"]'),('a5231d1c-af66-11f0-bc4c-ba6cee652db4','SAL-SM','Salón Santa Mónica','Salón multiusos para reuniones y eventos',80,NULL,NULL,0.00,1,0,NULL,'2025-10-22 16:46:24','2025-10-22 16:46:24','disponible','[\"proyector\", \"wifi\", \"pizarra\"]'),('a523223a-af66-11f0-bc4c-ba6cee652db4','CAP-SM','Capilla del Señor de los Milagros','Capilla lateral para eventos íntimos',50,NULL,NULL,0.00,1,0,NULL,'2025-10-22 16:46:24','2025-11-11 14:24:10','ocupado','[\"sonido\"]'),('a52328ac-af66-11f0-bc4c-ba6cee652db4','AUD-PRI','Auditorio v3','Sala de conferencias con capacidad para presentaciones',120,NULL,NULL,0.00,1,0,NULL,'2025-10-22 16:46:24','2025-11-11 14:54:58','disponible','[\"proyector\", \"sonido\", \"wifi\", \"aire_acondicionado\", \"microfono\"]');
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
INSERT INTO `salones_reservas` VALUES ('03a2ea50-7a27-4e08-a7ca-7f7b9947f91d','a523223a-af66-11f0-bc4c-ba6cee652db4','d6326bcd-d6bc-4629-825c-f9fa646d3df4','d47500e4-5ed9-4a36-828a-4d3a4c245c90','diego','2025-11-12 00:00:00','2025-11-12 17:00:00','Reserva automática para evento: asdsa','aprobada',NULL,NULL,'2025-11-11 14:24:10','2025-11-11 14:24:10'),('748c8df7-39c8-4dd9-b876-4eab818e4766','55216780-aedd-11f0-bdea-19277bf14894','9825f077-7853-42df-b92b-ad0f8f10d010','d47500e4-5ed9-4a36-828a-4d3a4c245c90','diego','2025-11-20 08:00:00','2025-11-20 15:00:00','Reserva automática para evento: dasdsa','aprobada',NULL,NULL,'2025-11-18 16:54:13','2025-11-18 16:54:13');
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
INSERT INTO `secretaria_campos_documentos` VALUES ('09c05395-95dd-4739-a799-767cea1b358b','b8fa1614-b291-11f0-8a3f-de0a99e09859','e454a30c-ade0-11f0-96c0-11e135665fa9',0,2,'general','2025-10-29 08:43:35'),('6d342b9e-94bc-45a6-a294-6fa5cc4066b8','b8fa1614-b291-11f0-8a3f-de0a99e09859','e454a0dc-ade0-11f0-96c0-11e135665fa9',NULL,1,NULL,'2025-10-29 06:56:26'),('872c3c0e-567c-45fa-906e-7f46d8cf78e4','b8fa1614-b291-11f0-8a3f-de0a99e09859','8f43c8d2-c28d-489d-8604-397d8b8a9d34',0,1,'general','2025-10-29 08:52:42'),('b4079610-1cba-47d7-8e04-65f80e7ad19c','b8f9fec2-b291-11f0-8a3f-de0a99e09859','e454a0dc-ade0-11f0-96c0-11e135665fa9',NULL,2,NULL,'2025-10-29 06:56:26'),('e620a40c-94b9-4490-a31f-2cb6d9fc91f6','b8fa0908-b291-11f0-8a3f-de0a99e09859','e454a30c-ade0-11f0-96c0-11e135665fa9',0,1,'general','2025-10-29 08:43:35'),('f6f3d429-54e0-41a9-a085-6ec5ff08cc4f','b8fa035e-b291-11f0-8a3f-de0a99e09859','e454a0dc-ade0-11f0-96c0-11e135665fa9',NULL,3,NULL,'2025-10-29 06:56:26');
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
INSERT INTO `secretaria_campos_personalizados` VALUES ('b8f9f5f8-b291-11f0-8a3f-de0a99e09859','nombre_completo','nombre_completo','Nombre Completo','text',1,NULL,NULL,NULL,NULL,'Nombre completo del solicitante',1,1,'2025-10-26 17:32:19','2025-10-26 17:32:19'),('b8f9fec2-b291-11f0-8a3f-de0a99e09859','dni','dni','DNI','number',1,NULL,NULL,NULL,NULL,'Documento Nacional de Identidad',2,1,'2025-10-26 17:32:19','2025-10-26 17:32:19'),('b8fa016a-b291-11f0-8a3f-de0a99e09859','fecha_nacimiento','fecha_nacimiento','Fecha de Nacimiento','date',1,NULL,NULL,NULL,NULL,'Fecha de nacimiento del solicitante',3,1,'2025-10-26 17:32:19','2025-10-26 17:32:19'),('b8fa035e-b291-11f0-8a3f-de0a99e09859','direccion','direccion','Dirección','textarea',0,NULL,NULL,NULL,NULL,'Dirección de residencia',4,1,'2025-10-26 17:32:19','2025-10-26 17:32:19'),('b8fa0520-b291-11f0-8a3f-de0a99e09859','telefono','telefono','Teléfono','phone',1,NULL,NULL,NULL,NULL,'Número de teléfono de contacto',5,1,'2025-10-26 17:32:19','2025-10-26 17:32:19'),('b8fa06d8-b291-11f0-8a3f-de0a99e09859','email','email','Email','email',1,NULL,NULL,NULL,NULL,'Correo electrónico',6,1,'2025-10-26 17:32:19','2025-10-26 17:32:19'),('b8fa0908-b291-11f0-8a3f-de0a99e09859','descripcion_producto','descripcion','Descripción','textarea',1,NULL,NULL,NULL,NULL,'Descripción del producto o servicio',10,1,'2025-10-26 17:32:19','2025-10-26 17:32:19'),('b8fa0ab6-b291-11f0-8a3f-de0a99e09859','justificacion','justificacion','Justificación','textarea',1,NULL,NULL,NULL,NULL,'Justificación de la compra',11,1,'2025-10-26 17:32:19','2025-10-26 17:32:19'),('b8fa0d40-b291-11f0-8a3f-de0a99e09859','presupuesto_estimado','presupuesto','Presupuesto Estimado','currency',1,NULL,NULL,NULL,NULL,'Monto estimado de la compra',12,1,'2025-10-26 17:32:19','2025-10-26 17:32:19'),('b8fa0f16-b291-11f0-8a3f-de0a99e09859','urgencia','urgencia','Nivel de Urgencia','select',1,'[\"Baja\", \"Media\", \"Alta\", \"Urgente\"]',NULL,NULL,NULL,'Nivel de prioridad de la compra',13,1,'2025-10-26 17:32:19','2025-10-26 17:32:19'),('b8fa10ce-b291-11f0-8a3f-de0a99e09859','nombre_evento','eventName','Nombre del Evento','text',1,NULL,NULL,NULL,NULL,'Nombre del evento o actividad',20,1,'2025-10-26 17:32:19','2025-10-26 17:32:19'),('b8fa1286-b291-11f0-8a3f-de0a99e09859','fecha_evento','eventDate','Fecha del Evento','date',1,NULL,NULL,NULL,NULL,'Fecha programada del evento',21,1,'2025-10-26 17:32:19','2025-10-26 17:32:19'),('b8fa1452-b291-11f0-8a3f-de0a99e09859','lugar_evento','lugar','Lugar','text',1,NULL,NULL,NULL,NULL,'Lugar donde se realizará el evento',22,1,'2025-10-26 17:32:19','2025-10-26 17:32:19'),('b8fa1614-b291-11f0-8a3f-de0a99e09859','numero_asistentes','asistentes','Número de Asistentes','number',0,NULL,NULL,NULL,NULL,'Cantidad estimada de asistentes',23,1,'2025-10-26 17:32:19','2025-10-26 17:32:19'),('b8fa1858-b291-11f0-8a3f-de0a99e09859','periodo','periodo','Período','text',1,NULL,NULL,NULL,NULL,'Período de la cuota',30,1,'2025-10-26 17:32:19','2025-10-26 17:32:19'),('b8fa1a2e-b291-11f0-8a3f-de0a99e09859','monto_cuota','monto','Monto','currency',1,NULL,NULL,NULL,NULL,'Monto de la cuota',31,1,'2025-10-26 17:32:19','2025-10-26 17:32:19');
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
  `estado` enum('borrador','en_proceso','en_revision','aprobado','denegado','completado','cancelado','archivado') COLLATE utf8mb4_unicode_ci DEFAULT 'borrador',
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
  CONSTRAINT `fk_documento_colegiado_data` FOREIGN KEY (`solicitante_id`) REFERENCES `colegiado_data` (`colegiado_id`),
  CONSTRAINT `fk_documento_paso` FOREIGN KEY (`paso_actual_id`) REFERENCES `secretaria_flujos_pasos` (`id`),
  CONSTRAINT `fk_documento_user` FOREIGN KEY (`usuario_asignado_id`) REFERENCES `users` (`id`),
  CONSTRAINT `secretaria_documentos_ibfk_1` FOREIGN KEY (`flujo_tipo_id`) REFERENCES `secretaria_flujos_tipos` (`id`),
  CONSTRAINT `secretaria_documentos_ibfk_2` FOREIGN KEY (`documento_tipo_id`) REFERENCES `secretaria_documentos_tipos` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `secretaria_documentos`
--

LOCK TABLES `secretaria_documentos` WRITE;
/*!40000 ALTER TABLE `secretaria_documentos` DISABLE KEYS */;
INSERT INTO `secretaria_documentos` VALUES ('0a11bb2c-5150-4a37-a77b-b9e1b1c97b84','SEC-2025-000006','SEC-2025-000006','e4532e64-ade0-11f0-96c0-11e135665fa9','e454a0dc-ade0-11f0-96c0-11e135665fa9','Nuevo dsad','','cghcgh','borrador','media',NULL,0.00,'2025-10-31',NULL,NULL,NULL,'',NULL,'',NULL,'2025-10-31 02:28:42','2025-10-31 02:28:42'),('12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','SEC-2025-000002','SEC-2025-000002','e4532e64-ade0-11f0-96c0-11e135665fa9','e454a0dc-ade0-11f0-96c0-11e135665fa9','Nuevo bvcbvc','','dsad','archivado','media',NULL,100.00,'2025-10-29',NULL,'2025-11-10 11:24:48',NULL,'',NULL,'',NULL,'2025-10-29 09:42:08','2025-11-10 16:24:47'),('34c18e0a-249a-4e73-8f52-793f6b685785','SEC-2025-000001','SEC-2025-000001','e4532e64-ade0-11f0-96c0-11e135665fa9','e454a0dc-ade0-11f0-96c0-11e135665fa9','Nuevo bvcbvc','','sda','borrador','media',NULL,0.00,'2025-10-29',NULL,NULL,NULL,'',NULL,'',NULL,'2025-10-29 09:09:48','2025-10-29 09:09:48'),('68124152-4de9-4043-9103-aa83008f0f7f','SEC-2025-000003','SEC-2025-000003','e4532e64-ade0-11f0-96c0-11e135665fa9','e454a0dc-ade0-11f0-96c0-11e135665fa9','Nuevo bvcbvc','','sad','borrador','media',NULL,0.00,'2025-10-29',NULL,NULL,NULL,'',NULL,'',NULL,'2025-10-29 11:37:51','2025-10-29 11:37:51'),('7140252a-eefe-4acb-9f47-2198d7d8421a','SEC-2025-000005','SEC-2025-000005','e4532e64-ade0-11f0-96c0-11e135665fa9','e454a0dc-ade0-11f0-96c0-11e135665fa9','Nuevo Solicitudes Internas','',' jk','borrador','media',NULL,0.00,'2025-10-29',NULL,NULL,NULL,'',NULL,'',NULL,'2025-10-29 18:42:48','2025-10-29 18:42:48'),('b207ffa3-710e-4aa2-8b8b-c7f8f29492f2','SEC-2025-000007','SEC-2025-000007','e4532e64-ade0-11f0-96c0-11e135665fa9','e454a0dc-ade0-11f0-96c0-11e135665fa9','Nuevo dsad','','mmkmkmkmk','borrador','media',NULL,0.00,'2025-11-10',NULL,NULL,NULL,'',NULL,'',NULL,'2025-11-10 16:39:17','2025-11-10 16:39:17'),('d58dad5c-077c-45a8-9de6-7e09576111a1','SEC-2025-000004','SEC-2025-000004','e4532e64-ade0-11f0-96c0-11e135665fa9','e454a0dc-ade0-11f0-96c0-11e135665fa9','Nuevo dsadsa','','mlkmkl','borrador','urgente',NULL,0.00,'2025-10-29',NULL,NULL,NULL,'',NULL,'',NULL,'2025-10-29 18:40:18','2025-10-29 18:40:18');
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
INSERT INTO `secretaria_documentos_anexos` VALUES ('2062e8a5-d6da-4fbc-91e2-8a3b374abb71','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','7ef18228-068d-4f39-8615-cc149400cf09',2,'1762310333228_Co_digos_Econometri_a_-_Unidad_I.docx','Códigos Econometría - Unidad I.docx','/uploads/secretaria/anexos/1762310333228_Co_digos_Econometri_a_-_Unidad_I.docx','application/vnd.openxmlformats-officedocument.wordprocessingml.document',13176,'aprobado','1295a33f-1b98-4990-be28-59898ce3c7d6','Documento aprobado','2025-11-05 02:38:53','2025-11-10 09:53:06'),('2b65aacb-044f-4b0d-a2b8-897c1ae1fc78','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','7ef18228-068d-4f39-8615-cc149400cf09',2,'1762787423773_lien2015.pdf','lien2015.pdf','/uploads/secretaria/anexos/1762787423773_lien2015.pdf','application/pdf',1329825,'observado','0142f3e0-1ec8-4092-af52-1e8e45b781fd','dasdsa','2025-11-10 15:10:23','2025-11-10 15:10:42'),('67ebbd82-44e4-409a-b84c-3e2c725a30fb','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','221cf6fc-62b4-4ff6-8ab3-0667feaa423b',1,'1762750203291_Diccionario2024.pdf','Diccionario2024.pdf','/uploads/secretaria/anexos/1762750203291_Diccionario2024.pdf','application/pdf',3940690,'subido','0142f3e0-1ec8-4092-af52-1e8e45b781fd','','2025-11-10 04:50:03','2025-11-10 04:50:03'),('72592e3d-fde2-4949-bbf0-670662ca2c04','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','7ef18228-068d-4f39-8615-cc149400cf09',2,'1762771171501_Diccionario2024.pdf','Diccionario2024.pdf','/uploads/secretaria/anexos/1762771171501_Diccionario2024.pdf','application/pdf',3940690,'observado','0142f3e0-1ec8-4092-af52-1e8e45b781fd','dsadsa','2025-11-10 10:39:31','2025-11-10 10:39:36'),('75b30af0-1d4e-4d90-b15e-904b4cf62892','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','221cf6fc-62b4-4ff6-8ab3-0667feaa423b',1,'1762749258961_Diccionario2024.pdf','Diccionario2024.pdf','/uploads/secretaria/anexos/1762749258961_Diccionario2024.pdf','application/pdf',3940690,'observado','0142f3e0-1ec8-4092-af52-1e8e45b781fd','mmoommmkl','2025-11-10 04:34:18','2025-11-10 10:14:38'),('91dfdde0-0f05-41c9-9544-369f0b9504da','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','7ef18228-068d-4f39-8615-cc149400cf09',2,'1762770957700_Diccionario2024.pdf','Diccionario2024.pdf','/uploads/secretaria/anexos/1762770957700_Diccionario2024.pdf','application/pdf',3940690,'observado','1295a33f-1b98-4990-be28-59898ce3c7d6','sadsa','2025-11-10 10:35:57','2025-11-10 10:36:06'),('996f268b-0752-4058-80d5-acfc8a4f3c47','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','221cf6fc-62b4-4ff6-8ab3-0667feaa423b',1,'1762296926232_Co_digos_Econometri_a_-_Unidad_I.docx','Códigos Econometría - Unidad I.docx','/uploads/secretaria/anexos/1762296926232_Co_digos_Econometri_a_-_Unidad_I.docx','application/vnd.openxmlformats-officedocument.wordprocessingml.document',13176,'subido','d47500e4-5ed9-4a36-828a-4d3a4c245c90','dasd','2025-11-04 22:55:26','2025-11-04 22:55:26'),('cd9bb4f5-8b7c-4dff-a51f-b7e031d60833','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','7ef18228-068d-4f39-8615-cc149400cf09',2,'1762308449968_Co_digos_Econometri_a_-_Unidad_I.docx','Códigos Econometría - Unidad I.docx','/uploads/secretaria/anexos/1762308449968_Co_digos_Econometri_a_-_Unidad_I.docx','application/vnd.openxmlformats-officedocument.wordprocessingml.document',13176,'observado','1295a33f-1b98-4990-be28-59898ce3c7d6','mmo','2025-11-05 02:07:30','2025-11-10 10:13:29'),('e20623c6-c221-4dd3-956c-3cd218f61117','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','221cf6fc-62b4-4ff6-8ab3-0667feaa423b',1,'1762750623689_Diccionario2024.pdf','Diccionario2024.pdf','/uploads/secretaria/anexos/1762750623689_Diccionario2024.pdf','application/pdf',3940690,'subido','0142f3e0-1ec8-4092-af52-1e8e45b781fd','zxczx','2025-11-10 04:57:03','2025-11-10 04:57:03');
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
INSERT INTO `secretaria_documentos_anexos_estados` VALUES ('09e59a31-3b6c-417b-85f1-6491d9d7db8e','75b30af0-1d4e-4d90-b15e-904b4cf62892','observado','mmoommmkl','0142f3e0-1ec8-4092-af52-1e8e45b781fd','Brisa Corrales','2025-11-10 05:14:38',NULL),('20057556-6a8c-496d-ac15-f866d128e5b9','e20623c6-c221-4dd3-956c-3cd218f61117','subido','Archivo subido inicialmente','0142f3e0-1ec8-4092-af52-1e8e45b781fd','Usuario Sistema','2025-11-09 23:57:03',NULL),('31409792-bc6c-45f8-af87-3cf57fa1a81d','67ebbd82-44e4-409a-b84c-3e2c725a30fb','subido','Archivo subido inicialmente','0142f3e0-1ec8-4092-af52-1e8e45b781fd','Usuario Sistema','2025-11-09 23:50:03',NULL),('4da4ff8e-6304-4d18-b3e7-3b3b6322e336','2062e8a5-d6da-4fbc-91e2-8a3b374abb71','aprobado','Documento aprobado','0142f3e0-1ec8-4092-af52-1e8e45b781fd','Brisa Corrales','2025-11-10 04:53:06',NULL),('7aa86f17-65ca-4605-bb49-b99a50a144ee','72592e3d-fde2-4949-bbf0-670662ca2c04','subido','Archivo subido inicialmente','0142f3e0-1ec8-4092-af52-1e8e45b781fd','Usuario Sistema','2025-11-10 05:39:31',NULL),('94f0f60b-28aa-4aec-8a26-2d23eb4291ce','cd9bb4f5-8b7c-4dff-a51f-b7e031d60833','subido','Archivo subido inicialmente','1295a33f-1b98-4990-be28-59898ce3c7d6','Usuario Sistema','2025-11-04 21:07:30',NULL),('9fbf837c-c1fc-4ff6-985b-a549e4d78cd1','91dfdde0-0f05-41c9-9544-369f0b9504da','observado','sadsa','0142f3e0-1ec8-4092-af52-1e8e45b781fd','Brisa Corrales','2025-11-10 05:36:06',NULL),('a6555c41-ab52-4d42-8fda-32bc98040d52','72592e3d-fde2-4949-bbf0-670662ca2c04','observado','dsadsa','0142f3e0-1ec8-4092-af52-1e8e45b781fd','Brisa Corrales','2025-11-10 05:39:36',NULL),('abd89f77-e90f-4e3e-8f6a-188172149aab','996f268b-0752-4058-80d5-acfc8a4f3c47','subido','Archivo subido inicialmente','d47500e4-5ed9-4a36-828a-4d3a4c245c90','Usuario Sistema','2025-11-04 17:55:26',NULL),('c0ed8e8d-e9b3-417a-b7c3-6684fdb4354d','2b65aacb-044f-4b0d-a2b8-897c1ae1fc78','subido','Archivo subido inicialmente','0142f3e0-1ec8-4092-af52-1e8e45b781fd','Usuario Sistema','2025-11-10 10:10:23',NULL),('cdc464e2-79bb-4b4a-98e2-882b4ed9a587','cd9bb4f5-8b7c-4dff-a51f-b7e031d60833','observado','mmo','0142f3e0-1ec8-4092-af52-1e8e45b781fd','Brisa Corrales','2025-11-10 05:13:29',NULL),('db932e23-9685-4549-96d8-571a1c796590','2062e8a5-d6da-4fbc-91e2-8a3b374abb71','subido','Archivo subido inicialmente','1295a33f-1b98-4990-be28-59898ce3c7d6','Usuario Sistema','2025-11-04 21:38:53',NULL),('ef1b7367-f00b-4c91-af46-6e58eec1ffa9','75b30af0-1d4e-4d90-b15e-904b4cf62892','subido','Archivo subido inicialmente','0142f3e0-1ec8-4092-af52-1e8e45b781fd','Usuario Sistema','2025-11-09 23:34:19',NULL),('fe18089a-c790-4fb3-9a5f-f82df923fb19','91dfdde0-0f05-41c9-9544-369f0b9504da','subido','Archivo subido inicialmente','1295a33f-1b98-4990-be28-59898ce3c7d6','Usuario Sistema','2025-11-10 05:35:57',NULL),('fe6a41a2-fb08-476f-a6db-aabeaf5681bf','2b65aacb-044f-4b0d-a2b8-897c1ae1fc78','observado','dasdsa','0142f3e0-1ec8-4092-af52-1e8e45b781fd','Brisa Corrales','2025-11-10 10:10:42',NULL);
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
INSERT INTO `secretaria_documentos_campos` VALUES ('11315f6c-0d3d-4b6f-b6d2-11ccab42c94c','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','category','Category','text','administrativo',101,'2025-10-29 09:42:08','2025-10-29 09:42:08'),('4dde5ea6-664a-4ff4-a65e-cf957f29ac7b','0a11bb2c-5150-4a37-a77b-b9e1b1c97b84','observations','Observations','text','hj',100,'2025-10-31 02:28:42','2025-10-31 02:28:42'),('50b4fbed-89d6-4b10-aacd-b501c66517b6','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','observations','Observations','text','asd',100,'2025-10-29 09:42:08','2025-10-29 09:42:08'),('5880f757-2d91-4392-ac70-b1f6c4e02fbb','34c18e0a-249a-4e73-8f52-793f6b685785','category','Category','text','administrativo',101,'2025-10-29 09:09:49','2025-10-29 09:09:49'),('5fd4f196-1b02-4633-8626-f0e5421eb803','0a11bb2c-5150-4a37-a77b-b9e1b1c97b84','category','Category','text','administrativo',101,'2025-10-31 02:28:42','2025-10-31 02:28:42'),('893c6399-b166-478e-b1e5-7e34e9a42bff','b207ffa3-710e-4aa2-8b8b-c7f8f29492f2','category','Category','text','administrativo',101,'2025-11-10 16:39:17','2025-11-10 16:39:17'),('8c6c8eb8-0242-4017-9a2b-ea7667c94f35','d58dad5c-077c-45a8-9de6-7e09576111a1','observations','Observations','text','nkjbk',100,'2025-10-29 18:40:18','2025-10-29 18:40:18'),('99f1db93-8cfb-4fc5-add0-03235b7b6fb6','d58dad5c-077c-45a8-9de6-7e09576111a1','category','Category','text','operativo',101,'2025-10-29 18:40:18','2025-10-29 18:40:18'),('a3ea22cf-07c5-4da6-b00e-0947a728b9bd','68124152-4de9-4043-9103-aa83008f0f7f','observations','Observations','text','',100,'2025-10-29 11:37:51','2025-10-29 11:37:51'),('c01de1a5-f423-4635-9a8b-5d8c8746b1ba','68124152-4de9-4043-9103-aa83008f0f7f','category','Category','text','administrativo',101,'2025-10-29 11:37:51','2025-10-29 11:37:51'),('c38867b3-32e3-4473-a3de-16cc4e25d162','7140252a-eefe-4acb-9f47-2198d7d8421a','category','Category','text','administrativo',101,'2025-10-29 18:42:48','2025-10-29 18:42:48'),('c97a1241-e853-4212-abb2-ac8122a6a174','b207ffa3-710e-4aa2-8b8b-c7f8f29492f2','observations','Observations','text','',100,'2025-11-10 16:39:17','2025-11-10 16:39:17'),('e2706d54-a8e7-41f6-9919-be9c4cf5ee5f','34c18e0a-249a-4e73-8f52-793f6b685785','observations','Observations','text','',100,'2025-10-29 09:09:49','2025-10-29 09:09:49'),('eb34f2c1-284d-4500-bca8-0175e789ec6d','7140252a-eefe-4acb-9f47-2198d7d8421a','observations','Observations','text','',100,'2025-10-29 18:42:48','2025-10-29 18:42:48');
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
INSERT INTO `secretaria_documentos_comentarios` VALUES ('05f9a0af-5ffd-4eb1-9848-5cfbd5c48d93','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','b2c3d4e5-f6g7-8901-bcde-f23456789012','0142f3e0-1ec8-4092-af52-1e8e45b781fd','Brisa Corrales','sdadsa','observacion','2025-11-10 11:42:45'),('082b5897-c6b5-4e06-9bc4-927680bac808','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','b2c3d4e5-f6g7-8901-bcde-f23456789012','1295a33f-1b98-4990-be28-59898ce3c7d6','Arturo Ticona Apaco','dasdasdas','comentario','2025-11-05 01:57:08'),('0b592706-f885-48e0-8343-d2989a5e4c0f','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','a1b2c3d4-e5f6-7890-abcd-ef1234567890','usuario_actual_id','Usuario Actual','dsadsa','comentario_paso','2025-10-30 15:58:43'),('0cc95390-99ed-479a-bffb-0bebe7e1902f','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','b2c3d4e5-f6g7-8901-bcde-f23456789012','1295a33f-1b98-4990-be28-59898ce3c7d6','Arturo Ticona Apaco','zafsd','comentario','2025-11-05 01:58:03'),('330815da-6b56-49c7-aad6-cf9a6b328f03','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','b2c3d4e5-f6g7-8901-bcde-f23456789012','1295a33f-1b98-4990-be28-59898ce3c7d6','Arturo Ticona Apaco','bjk','comentario','2025-11-05 02:05:36'),('4960be6d-52e8-494e-906e-6bdf757403b2','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','a1b2c3d4-e5f6-7890-abcd-ef1234567890','usuario_actual_id','Usuario Actual','sad','comentario_paso','2025-11-03 09:25:40'),('4aa3761b-3e86-4ecb-af21-cb8311ef797d','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','a1b2c3d4-e5f6-7890-abcd-ef1234567890','1295a33f-1b98-4990-be28-59898ce3c7d6','Arturo Ticona Apaco','dsad','comentario','2025-11-05 01:53:33'),('7f60e1ae-cb2f-4b41-b41c-3582be3f71ea','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','b2c3d4e5-f6g7-8901-bcde-f23456789012','d47500e4-5ed9-4a36-828a-4d3a4c245c90','diego','🔄 OBSERVACIÓN LEVANTADA: lenvatando informacion','levantamiento_observacion','2025-11-10 15:09:33'),('85acfd55-826f-48c2-8536-b6ded35878a4','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','a1b2c3d4-e5f6-7890-abcd-ef1234567890','0142f3e0-1ec8-4092-af52-1e8e45b781fd','Brisa Corrales','dsadsa','comentario','2025-11-07 19:00:42'),('87f49612-b4ed-4aed-b044-01ab708a8d73','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','a1b2c3d4-e5f6-7890-abcd-ef1234567890','usuario_actual_id','Usuario Actual','fyjfgfgcfg','comentario_paso','2025-10-31 02:12:49'),('977c5a8a-38e7-403d-85ea-222d7ff2eedc','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','a1b2c3d4-e5f6-7890-abcd-ef1234567890','usuario_actual_id','Usuario Actual','asdsa','comentario_paso','2025-10-30 15:59:08'),('a1cc8a07-9e70-4623-9075-8b09b5d12cad','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','a1b2c3d4-e5f6-7890-abcd-ef1234567890','usuario_actual_id','Usuario Actual','mlmlml','comentario_paso','2025-11-03 09:08:10'),('ad775f07-71d2-4e54-96bc-90a225b99e38','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','b2c3d4e5-f6g7-8901-bcde-f23456789012','1295a33f-1b98-4990-be28-59898ce3c7d6','Arturo Ticona Apaco','ubub','comentario','2025-11-05 01:59:08'),('d02eb503-665a-4faa-b752-68be9920eaf4','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','a1b2c3d4-e5f6-7890-abcd-ef1234567890','usuario_actual_id','Usuario Actual','jnk','comentario','2025-11-04 17:35:04'),('d0ad4581-fab5-4d77-805e-f90fd3affd93','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','a1b2c3d4-e5f6-7890-abcd-ef1234567890','1295a33f-1b98-4990-be28-59898ce3c7d6','Arturo Ticona Apaco','dsada','comentario','2025-11-05 01:44:00'),('d0cfc0c8-d3f4-4a1a-9427-b5341ad771e3','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','a1b2c3d4-e5f6-7890-abcd-ef1234567890','1295a33f-1b98-4990-be28-59898ce3c7d6','Arturo Ticona Apaco','zxc','comentario','2025-11-05 01:48:53'),('dac6967e-db1d-4803-9a56-3ad90d2be03f','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','b2c3d4e5-f6g7-8901-bcde-f23456789012','1295a33f-1b98-4990-be28-59898ce3c7d6','Arturo Ticona Apaco','sadsa','comentario','2025-11-05 02:06:26'),('e313d17f-3654-4adf-bdb2-aec312578aa2','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','b2c3d4e5-f6g7-8901-bcde-f23456789012','1295a33f-1b98-4990-be28-59898ce3c7d6','Arturo Ticona Apaco','dasdasdas','comentario','2025-11-05 01:57:42'),('fb8e90d6-63fd-4b1d-a8a8-2a9f8cdaa128','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','a1b2c3d4-e5f6-7890-abcd-ef1234567890','d47500e4-5ed9-4a36-828a-4d3a4c245c90','diego','asdas','comentario','2025-11-07 19:01:20');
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
INSERT INTO `secretaria_documentos_historial` VALUES ('03f51b35-f7e9-4952-9601-f00476d6019c','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','anexo_subido','documento',2,NULL,'72592e3d-fde2-4949-bbf0-670662ca2c04',NULL,NULL,'0142f3e0-1ec8-4092-af52-1e8e45b781fd','Usuario Sistema','Anexo \"qwe\" subido',NULL,'2025-11-10 10:39:31'),('0bc3ac5b-3dc0-4dfb-b8d3-97f61a58b6e7','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','anexo_estado_cambiado','documento',2,NULL,'cd9bb4f5-8b7c-4dff-a51f-b7e031d60833','subido','observado','0142f3e0-1ec8-4092-af52-1e8e45b781fd','Brisa Corrales','Estado de anexo \"qwe\" cambiado a observado',NULL,'2025-11-10 10:13:29'),('11f9c827-ddf2-492d-af4e-1ee453a82c74','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','anexo_subido','documento',2,NULL,'91dfdde0-0f05-41c9-9544-369f0b9504da',NULL,NULL,'1295a33f-1b98-4990-be28-59898ce3c7d6','Usuario Sistema','Anexo \"qwe\" subido',NULL,'2025-11-10 10:35:57'),('1484f11b-07d6-4e0d-a6a1-cb80b84ccdcc','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','comentario_agregado','documento',1,NULL,NULL,NULL,NULL,'1295a33f-1b98-4990-be28-59898ce3c7d6','Arturo Ticona Apaco','Comentario agregado: dasdasdas...',NULL,'2025-11-05 01:57:42'),('153041fa-b4c1-45ee-ba13-02777724a758','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','actualizacion','documento',0,'',NULL,'borrador','en_proceso',NULL,'','Estado cambiado: borrador → en_proceso. Progreso actualizado: 10.00% → 10%','','2025-11-05 16:47:40'),('1817bece-c8dd-405f-9224-7985da784bc4','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','comentario_agregado','documento',1,NULL,NULL,NULL,NULL,'usuario_actual_id','Usuario Actual','Comentario agregado: sad...',NULL,'2025-11-03 09:25:40'),('19b234ed-7f78-4f0d-9288-8408e78704e8','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','comentario_agregado','documento',1,NULL,NULL,NULL,NULL,'1295a33f-1b98-4990-be28-59898ce3c7d6','Arturo Ticona Apaco','Comentario agregado: zxc...',NULL,'2025-11-05 01:48:53'),('1d0ff455-a82b-4c5f-8a33-d4759fdf49a3','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','actualizacion','documento',0,'',NULL,'borrador','en_proceso',NULL,'','Estado cambiado: borrador → en_proceso. Progreso actualizado: 10.00% → 10%','','2025-11-05 14:50:13'),('1ec87768-c8dc-4a08-8495-7bed7021aeed','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','anexo_subido','documento',1,NULL,'e20623c6-c221-4dd3-956c-3cd218f61117',NULL,NULL,'0142f3e0-1ec8-4092-af52-1e8e45b781fd','Usuario Sistema','Anexo \"bj\" subido',NULL,'2025-11-10 04:57:03'),('28aeddef-6ea4-4943-acc2-69199b7e0e29','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','actualizacion','documento',0,'',NULL,'borrador','en_proceso',NULL,'','Estado cambiado: borrador → en_proceso. Progreso actualizado: 10.00% → 10%','','2025-11-05 16:10:32'),('2c9b5e65-7f3c-4c78-91d7-3fb3ee2910c4','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','anexo_estado_cambiado','documento',2,NULL,'91dfdde0-0f05-41c9-9544-369f0b9504da','subido','observado','0142f3e0-1ec8-4092-af52-1e8e45b781fd','Brisa Corrales','Estado de anexo \"qwe\" cambiado a observado',NULL,'2025-11-10 10:36:06'),('31cbdfd4-52f6-4dc1-a8a8-b5ca0c7c9c9c','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','comentario_agregado','documento',1,NULL,NULL,NULL,NULL,'0142f3e0-1ec8-4092-af52-1e8e45b781fd','Brisa Corrales','Comentario agregado: sdadsa...',NULL,'2025-11-10 11:42:45'),('3476a125-3c1a-496a-af43-5543cb5ad2d8','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','actualizacion','documento',0,'',NULL,'borrador','en_proceso',NULL,'','Estado cambiado: borrador → en_proceso. Progreso actualizado: 10.00% → 10%','','2025-11-05 16:28:20'),('35d6cad9-6900-4b08-ac1e-b7dac1ecacd4','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','paso_actualizado','documento',2,'Aprobación Final',NULL,NULL,'corregido','d47500e4-5ed9-4a36-828a-4d3a4c245c90','diego','Observación levantada: lenvatando informacion',NULL,'2025-11-10 15:09:33'),('36162ad8-cd31-48d1-9bb0-f2e71bf725f7','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','actualizacion','documento',0,'',NULL,'borrador','en_proceso',NULL,'','Estado cambiado: borrador → en_proceso. Progreso actualizado: 10.00% → 10%','','2025-11-05 16:22:57'),('3dc62379-044e-4898-b4fa-952c474c0416','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','comentario_agregado','documento',1,NULL,NULL,NULL,NULL,'1295a33f-1b98-4990-be28-59898ce3c7d6','Arturo Ticona Apaco','Comentario agregado: dasdasdas...',NULL,'2025-11-05 01:57:08'),('3e469740-2632-43c1-bf12-8ccd851efd63','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','actualizacion','documento',0,'',NULL,'borrador','en_proceso',NULL,'','Estado cambiado: borrador → en_proceso. Progreso actualizado: 10.00% → 10%','','2025-11-05 16:49:32'),('3f0ea261-80f9-4e3e-8924-38509d93d044','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','comentario_agregado','documento',1,NULL,NULL,NULL,NULL,'0142f3e0-1ec8-4092-af52-1e8e45b781fd','Brisa Corrales','Comentario agregado: dsadsa...',NULL,'2025-11-07 19:00:42'),('3f4f23ff-50f9-4dd6-b596-a0e6bab658c1','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','actualizacion','documento',0,'',NULL,'borrador','en_proceso',NULL,'','Estado cambiado: borrador → en_proceso. Progreso actualizado: 10.00% → 10%','','2025-11-05 17:16:32'),('40692e88-b70b-47ac-94c6-1680d6ed0f97','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','anexo_subido','documento',2,NULL,'cd9bb4f5-8b7c-4dff-a51f-b7e031d60833',NULL,NULL,'1295a33f-1b98-4990-be28-59898ce3c7d6','Usuario Sistema','Anexo \"qwe\" subido',NULL,'2025-11-05 02:07:30'),('40c0bf0e-9321-4d82-845b-200b1248d39b','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','comentario_agregado','documento',1,NULL,NULL,NULL,NULL,'1295a33f-1b98-4990-be28-59898ce3c7d6','Arturo Ticona Apaco','Comentario agregado: dsada...',NULL,'2025-11-05 01:44:00'),('417bd826-1b3c-4d70-9cc8-56b2ad33866f','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','comentario_agregado','documento',1,NULL,NULL,NULL,NULL,'1295a33f-1b98-4990-be28-59898ce3c7d6','Arturo Ticona Apaco','Comentario agregado: zafsd...',NULL,'2025-11-05 01:58:03'),('4204722b-0338-4841-bc5f-4081d9ea881e','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','anexo_estado_cambiado','documento',2,NULL,'2b65aacb-044f-4b0d-a2b8-897c1ae1fc78','subido','observado','0142f3e0-1ec8-4092-af52-1e8e45b781fd','Brisa Corrales','Estado de anexo \"qwe\" cambiado a observado',NULL,'2025-11-10 15:10:42'),('44c486c5-459b-4b6e-9795-e96bfdba7b6d','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','anexo_subido','documento',1,NULL,'75b30af0-1d4e-4d90-b15e-904b4cf62892',NULL,NULL,'0142f3e0-1ec8-4092-af52-1e8e45b781fd','Usuario Sistema','Anexo \"bj\" subido',NULL,'2025-11-10 04:34:19'),('4545806a-9fb5-4bbe-8178-03582814400e','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','comentario_agregado','documento',1,NULL,NULL,NULL,NULL,'d47500e4-5ed9-4a36-828a-4d3a4c245c90','diego','Comentario agregado: 🔄 OBSERVACIÓN LEVANTADA: lenvatando informacion...',NULL,'2025-11-10 15:09:33'),('4a8ae559-b23c-4d50-8d25-ed205d59975d','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','comentario_agregado','documento',1,NULL,NULL,NULL,NULL,'usuario_actual_id','Usuario Actual','Comentario agregado: jnk...',NULL,'2025-11-04 17:35:04'),('4cd98399-17f4-495b-9fa0-acf98489044d','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','paso_actualizado','documento',2,'Aprobación Final',NULL,NULL,'aprobado','0142f3e0-1ec8-4092-af52-1e8e45b781fd','Brisa Corrales','Paso aprobado por mayordomo',NULL,'2025-11-10 15:12:03'),('4d4fe3a5-960b-4f40-a73d-39ebef2b7c6e','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','actualizacion','documento',0,'',NULL,'borrador','en_proceso',NULL,'','Estado cambiado: borrador → en_proceso. Progreso actualizado: 10.00% → 10%','','2025-11-05 14:48:14'),('505e8303-5e18-4bc9-875a-32823b9daa4e','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','actualizacion','documento',0,'',NULL,'borrador','en_proceso',NULL,'','Estado cambiado: borrador → en_proceso. Progreso actualizado: 10.00% → 10%','','2025-11-05 14:52:03'),('55413ba7-e8ed-413d-9353-123520174da9','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','actualizacion','documento',0,'',NULL,'borrador','en_proceso',NULL,'','Estado cambiado: borrador → en_proceso. Progreso actualizado: 10.00% → 10%','','2025-11-05 15:00:37'),('576f9aee-12e0-4554-a3e3-c261b9a961e1','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','comentario_agregado','documento',1,NULL,NULL,NULL,NULL,'1295a33f-1b98-4990-be28-59898ce3c7d6','Arturo Ticona Apaco','Comentario agregado: sadsa...',NULL,'2025-11-05 02:06:26'),('596c9ce8-6da0-4d16-ac67-731f2836fdcd','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','paso_actualizado','documento',2,'Aprobación Final',NULL,NULL,'observado','0142f3e0-1ec8-4092-af52-1e8e45b781fd','Brisa Corrales','sdadsa',NULL,'2025-11-10 11:42:45'),('613a7546-4999-443c-ac25-354361094447','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','comentario_agregado','documento',1,NULL,NULL,NULL,NULL,'1295a33f-1b98-4990-be28-59898ce3c7d6','Arturo Ticona Apaco','Comentario agregado: dsad...',NULL,'2025-11-05 01:53:33'),('62204b81-3f32-4afc-9b28-3f4e2a5f8987','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','actualizacion','documento',0,'',NULL,'borrador','en_proceso',NULL,'','Estado cambiado: borrador → en_proceso. Progreso actualizado: 10.00% → 10%','','2025-11-05 16:56:25'),('6dfca1a4-8483-4429-8c63-b1bf0d0da803','34c18e0a-249a-4e73-8f52-793f6b685785','creacion','documento',1,'Inicio',NULL,'','borrador',NULL,'','Documento creado','','2025-10-29 09:09:49'),('71bf9fef-cd76-4185-b378-d9b444f7cdce','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','actualizacion','documento',0,'',NULL,'borrador','en_proceso',NULL,'','Estado cambiado: borrador → en_proceso. Progreso actualizado: 0.00% → 10%','','2025-11-05 14:33:33'),('754cfd09-59ab-4277-a4c1-e7b3ed56ffdb','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','paso_actualizado','documento',1,'Revisión Inicial',NULL,NULL,'en_revision','d47500e4-5ed9-4a36-828a-4d3a4c245c90','diego','Solicitada revisión por secretaría',NULL,'2025-11-10 05:30:11'),('762ba9d8-18b4-4ca7-ba4c-fa8b4f3027ec','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','paso_actualizado','documento',1,'Revisión Inicial',NULL,NULL,'en_revision','d47500e4-5ed9-4a36-828a-4d3a4c245c90','diego','Solicitada revisión por secretaría',NULL,'2025-11-10 06:06:42'),('7711d404-358e-454a-984b-73f337e71c00','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','paso_actualizado','documento',2,'Aprobación Final',NULL,NULL,'en_revision','d47500e4-5ed9-4a36-828a-4d3a4c245c90','diego','Solicitada aprobación por secretaría',NULL,'2025-11-10 06:07:34'),('7754e6ec-1242-40e7-8f11-c1e4a53391d1','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','anexo_estado_cambiado','documento',1,NULL,'75b30af0-1d4e-4d90-b15e-904b4cf62892','subido','observado','0142f3e0-1ec8-4092-af52-1e8e45b781fd','Brisa Corrales','Estado de anexo \"bj\" cambiado a observado',NULL,'2025-11-10 10:14:38'),('80c25a99-f965-4de1-8292-66d18b9b663e','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','actualizacion','documento',0,'',NULL,'borrador','en_proceso',NULL,'','Estado cambiado: borrador → en_proceso. Progreso actualizado: 10.00% → 10%','','2025-11-05 16:54:41'),('80d7dafd-e3af-4ac9-839b-d80ff475ef66','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','paso_actualizado','documento',1,'Revisión Inicial',NULL,NULL,'en_revision','d47500e4-5ed9-4a36-828a-4d3a4c245c90','diego','Solicitada revisión por secretaría',NULL,'2025-11-10 05:36:29'),('86fa8bc4-08e7-4da6-845f-d07e0bb51fdc','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','comentario_agregado','documento',1,NULL,NULL,NULL,NULL,'d47500e4-5ed9-4a36-828a-4d3a4c245c90','diego','Comentario agregado: asdas...',NULL,'2025-11-07 19:01:20'),('875fd450-46f9-4f55-9b7d-9438e83b8815','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','actualizacion','documento',0,'',NULL,'borrador','en_proceso',NULL,'','Estado cambiado: borrador → en_proceso. Progreso actualizado: 10.00% → 10%','','2025-11-05 17:10:17'),('87ef05d3-2ab2-43e4-a123-1daed487b50f','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','anexo_subido','documento',2,NULL,'2b65aacb-044f-4b0d-a2b8-897c1ae1fc78',NULL,NULL,'0142f3e0-1ec8-4092-af52-1e8e45b781fd','Usuario Sistema','Anexo \"qwe\" subido',NULL,'2025-11-10 15:10:23'),('88034ab2-5587-469d-ba12-eafa49b1ce57','b207ffa3-710e-4aa2-8b8b-c7f8f29492f2','creacion','documento',1,'Inicio',NULL,'','borrador',NULL,'','Documento creado','','2025-11-10 16:39:17'),('898b35ff-3874-4342-b5e8-e9939c776911','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','anexo_subido','documento',1,NULL,'67ebbd82-44e4-409a-b84c-3e2c725a30fb',NULL,NULL,'0142f3e0-1ec8-4092-af52-1e8e45b781fd','Usuario Sistema','Anexo \"bj\" subido',NULL,'2025-11-10 04:50:03'),('977e5e6c-4150-4872-b289-0ef57b3a66bd','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','actualizacion','documento',0,'',NULL,'borrador','en_proceso',NULL,'','Estado cambiado: borrador → en_proceso. Progreso actualizado: 10.00% → 10%','','2025-11-05 16:35:02'),('98195b81-b54a-42d9-a078-2e964edfdd20','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','actualizacion','documento',0,'',NULL,'borrador','en_proceso',NULL,'','Estado cambiado: borrador → en_proceso. Progreso actualizado: 10.00% → 10%','','2025-11-05 16:40:38'),('a020257d-502c-4911-9acc-b48c1102d4fb','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','creacion','documento',1,'Inicio',NULL,'','borrador',NULL,'','Documento creado','','2025-10-29 09:42:08'),('a0f8c51a-a7d1-4424-974f-2fccbd3d4c9f','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','comentario_agregado','documento',1,NULL,NULL,NULL,NULL,'usuario_actual_id','Usuario Actual','Comentario agregado: fyjfgfgcfg...',NULL,'2025-10-31 02:12:49'),('a19dc143-f17d-4b80-be26-fa861794aa64','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','anexo_estado_cambiado','documento',2,NULL,'2062e8a5-d6da-4fbc-91e2-8a3b374abb71','subido','aprobado','0142f3e0-1ec8-4092-af52-1e8e45b781fd','Brisa Corrales','Estado de anexo \"qwe\" cambiado a aprobado',NULL,'2025-11-10 09:53:06'),('a53d3d69-e592-4adc-97d2-c8e5c6b8cb39','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','actualizacion','documento',0,'',NULL,'en_proceso','archivado',NULL,'','Estado cambiado: en_proceso → archivado. Progreso actualizado: 10.00% → 100%. Documento marcado como completado','','2025-11-10 16:24:47'),('ad2ae083-5532-45b7-b52d-a843be52c927','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','actualizacion','documento',0,'',NULL,'borrador','en_proceso',NULL,'','Estado cambiado: borrador → en_proceso. Progreso actualizado: 10.00% → 10%','','2025-11-05 17:32:10'),('b4e63f34-ca09-493f-9ff8-cb9939700da8','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','paso_actualizado','documento',1,'Revisión Inicial',NULL,NULL,'en_revision','d47500e4-5ed9-4a36-828a-4d3a4c245c90','diego','Solicitada revisión por secretaría',NULL,'2025-11-10 05:43:20'),('b5060fbb-1039-492a-bace-9745dcce7662','0a11bb2c-5150-4a37-a77b-b9e1b1c97b84','creacion','documento',1,'Inicio',NULL,'','borrador',NULL,'','Documento creado','','2025-10-31 02:28:42'),('ba8a6154-6e26-43e0-81a2-b3f962d45e97','d58dad5c-077c-45a8-9de6-7e09576111a1','creacion','documento',1,'Inicio',NULL,'','borrador',NULL,'','Documento creado','','2025-10-29 18:40:18'),('bab2a535-ce70-4784-8e3d-a28b385e74c4','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','actualizacion','documento',0,'',NULL,'borrador','en_proceso',NULL,'','Estado cambiado: borrador → en_proceso. Progreso actualizado: 10.00% → 10%. 3 paso(s) actualizado(s) de \'borrador\' a \'pendiente\'','','2025-11-05 17:39:53'),('bd215367-2b14-4497-abce-33f573f26b99','68124152-4de9-4043-9103-aa83008f0f7f','creacion','documento',1,'Inicio',NULL,'','borrador',NULL,'','Documento creado','','2025-10-29 11:37:51'),('c1801433-3f7f-448a-97ed-cf31993468e7','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','comentario_agregado','documento',1,NULL,NULL,NULL,NULL,'1295a33f-1b98-4990-be28-59898ce3c7d6','Arturo Ticona Apaco','Comentario agregado: bjk...',NULL,'2025-11-05 02:05:36'),('c51a1aff-2035-4baf-b926-bb397a9197cd','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','comentario_agregado','documento',1,NULL,NULL,NULL,NULL,'usuario_actual_id','Usuario Actual','Comentario agregado: asdsa...',NULL,'2025-10-30 15:59:08'),('ce7457f1-9a57-43dd-8466-a737102ba67f','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','paso_actualizado','documento',1,'Revisión Inicial',NULL,NULL,'aprobado','0142f3e0-1ec8-4092-af52-1e8e45b781fd','Brisa Corrales','Paso aprobado por mayordomo',NULL,'2025-11-10 09:50:55'),('d136d37e-da6d-4b02-8bed-eab443b33042','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','anexo_estado_cambiado','documento',2,NULL,'72592e3d-fde2-4949-bbf0-670662ca2c04','subido','observado','0142f3e0-1ec8-4092-af52-1e8e45b781fd','Brisa Corrales','Estado de anexo \"qwe\" cambiado a observado',NULL,'2025-11-10 10:39:36'),('d1429140-75e7-422d-a4a3-c4d5248d7f86','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','anexo_subido','documento',2,NULL,'2062e8a5-d6da-4fbc-91e2-8a3b374abb71',NULL,NULL,'1295a33f-1b98-4990-be28-59898ce3c7d6','Usuario Sistema','Anexo \"qwe\" subido',NULL,'2025-11-05 02:38:53'),('da486347-cce6-4b9d-b1b3-704be9a6917c','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','comentario_agregado','documento',1,NULL,NULL,NULL,NULL,'1295a33f-1b98-4990-be28-59898ce3c7d6','Arturo Ticona Apaco','Comentario agregado: ubub...',NULL,'2025-11-05 01:59:08'),('dc0f08c4-a29f-4b11-80e9-ab89ef1c1e9b','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','comentario_agregado','documento',1,NULL,NULL,NULL,NULL,'usuario_actual_id','Usuario Actual','Comentario agregado: dsadsa...',NULL,'2025-10-30 15:58:43'),('de683b02-f7e5-4585-9b56-077a3d83356e','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','anexo_subido','documento',1,NULL,'996f268b-0752-4058-80d5-acfc8a4f3c47',NULL,NULL,'d47500e4-5ed9-4a36-828a-4d3a4c245c90','Usuario Sistema','Anexo \"bj\" subido',NULL,'2025-11-04 22:55:26'),('e1e0d72a-d4d2-460d-804b-eacec555f085','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','paso_actualizado','documento',1,'Revisión Inicial',NULL,NULL,'en_revision','d47500e4-5ed9-4a36-828a-4d3a4c245c90','diego','Solicitada revisión por secretaría',NULL,'2025-11-10 05:35:37'),('e683e210-3caf-41fe-8842-231209e02dad','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','paso_actualizado','documento',1,'Revisión Inicial',NULL,NULL,'en_revision','d47500e4-5ed9-4a36-828a-4d3a4c245c90','diego','Solicitada revisión por secretaría',NULL,'2025-11-10 05:46:37'),('efef7f9f-04c2-448c-b90f-8b5474e21bc7','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','comentario_agregado','documento',1,NULL,NULL,NULL,NULL,'usuario_actual_id','Usuario Actual','Comentario agregado: mlmlml...',NULL,'2025-11-03 09:08:10'),('f0a51541-1ac3-4c0f-b461-a66e1972a04e','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','actualizacion','documento',0,'',NULL,'borrador','en_proceso',NULL,'','Estado cambiado: borrador → en_proceso. Progreso actualizado: 10.00% → 10%','','2025-11-05 16:06:53'),('f1442a79-66a4-4195-b202-e9b7aff39a99','7140252a-eefe-4acb-9f47-2198d7d8421a','creacion','documento',1,'Inicio',NULL,'','borrador',NULL,'','Documento creado','','2025-10-29 18:42:48'),('f8859f43-297d-414c-84f4-ce83c9c183d0','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','actualizacion','documento',0,'',NULL,'borrador','en_proceso',NULL,'','Estado cambiado: borrador → en_proceso. Progreso actualizado: 10.00% → 10%','','2025-11-05 14:55:15'),('ff74f197-adfb-40d6-977d-512c92e57540','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','paso_actualizado','documento',1,'Revisión Inicial',NULL,NULL,'en_revision','d47500e4-5ed9-4a36-828a-4d3a4c245c90','diego','Solicitada revisión por secretaría',NULL,'2025-11-10 05:41:18');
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
INSERT INTO `secretaria_documentos_notificaciones` VALUES ('0c48b93c-74ff-447d-bcf5-066b13ee9778','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','0142f3e0-1ec8-4092-af52-1e8e45b781fd','','documento_iniciado','Proceso Iniciado','El documento \"Nuevo bvcbvc\" ha sido iniciado y está listo para revisión',1,1,'2025-11-07 13:59:59','2025-11-05 12:10:17','2025-11-05 17:10:17'),('0d69389a-4417-4cc3-97ca-e05a5640284d','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','0142f3e0-1ec8-4092-af52-1e8e45b781fd','','documento_iniciado','Proceso Iniciado','El documento \"Nuevo bvcbvc\" ha sido iniciado y está listo para revisión',1,1,'2025-11-07 13:59:56','2025-11-05 11:54:41','2025-11-05 16:54:41'),('119cee34-0283-4de5-9ef0-a83824b7f5af','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','d47500e4-5ed9-4a36-828a-4d3a4c245c90','','documento_observado','Documento Observado','El documento \"bj\" requiere correcciones: mmoommmkl',0,1,NULL,'2025-11-10 05:14:38','2025-11-10 10:14:38'),('1eef666c-ba63-4c22-bcfc-45f0f9965e81','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','0142f3e0-1ec8-4092-af52-1e8e45b781fd','','comentario_agregado','Nuevo Comentario','Brisa Corrales ha agregado un comentario en el paso',0,1,NULL,'2025-11-07 14:00:42','2025-11-07 19:00:42'),('22cd5a25-b965-4c26-a779-e811ffa06ea1','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','d47500e4-5ed9-4a36-828a-4d3a4c245c90','','paso_observado','Paso Observado','El paso \"Aprobación Final\" ha sido observado: sdadsa',0,1,NULL,'2025-11-10 06:42:45','2025-11-10 11:42:45'),('2f307d2a-7f29-49fb-9072-2cb37aa4873a','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','0142f3e0-1ec8-4092-af52-1e8e45b781fd','','documento_iniciado','Proceso Iniciado','El documento \"Nuevo bvcbvc\" ha sido iniciado y está listo para revisión',0,1,NULL,'2025-11-05 12:16:32','2025-11-05 17:16:32'),('2fa417d8-c53b-4cba-8258-ac9c99b24208','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','d47500e4-5ed9-4a36-828a-4d3a4c245c90','','documento_observado','Documento Observado','El documento \"qwe\" requiere correcciones: dasdsa',0,1,NULL,'2025-11-10 10:10:42','2025-11-10 15:10:42'),('3b8fe842-e5b0-47de-9f6e-962a9738ed17','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','d47500e4-5ed9-4a36-828a-4d3a4c245c90','','paso_completado','Paso Aprobado','El paso \"Revisión Inicial\" ha sido aprobado en el documento \"Nuevo bvcbvc\"',0,1,NULL,'2025-11-10 04:50:55','2025-11-10 09:50:55'),('3bf3b3ee-3e33-444a-a7cb-f45577d7bbc2','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','0142f3e0-1ec8-4092-af52-1e8e45b781fd','','documento_iniciado','Proceso Iniciado','El documento \"Nuevo bvcbvc\" ha sido iniciado y está listo para revisión',1,1,'2025-11-07 13:59:57','2025-11-05 11:56:25','2025-11-05 16:56:25'),('3e39d491-9f2e-46c7-ad42-972b135b0d25','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','0142f3e0-1ec8-4092-af52-1e8e45b781fd','','requiere_aprobacion','Aprobación Solicitada','La secretaría ha solicitado aprobación del paso: Aprobación Final en el documento \"Nuevo bvcbvc\"',0,1,NULL,'2025-11-10 01:07:34','2025-11-10 06:07:34'),('4897b052-700d-4a1d-ae1f-81555335caf2','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','d47500e4-5ed9-4a36-828a-4d3a4c245c90','','paso_completado','Paso Aprobado','El paso \"Aprobación Final\" ha sido aprobado en el documento \"Nuevo bvcbvc\"',0,1,NULL,'2025-11-10 10:12:03','2025-11-10 15:12:03'),('49494acb-74d6-4701-ade1-3874d9257b64','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','0142f3e0-1ec8-4092-af52-1e8e45b781fd','','comentario_agregado','Nuevo Comentario','diego ha agregado un comentario en el paso',0,1,NULL,'2025-11-07 14:01:20','2025-11-07 19:01:20'),('4a6b1eeb-d4aa-4659-90b2-25b36f81f899','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','d47500e4-5ed9-4a36-828a-4d3a4c245c90','','documento_aprobado','Documento Aprobado','El documento \"qwe\" ha sido aprobado por el mayordomo',0,1,NULL,'2025-11-10 04:53:06','2025-11-10 09:53:06'),('5dfe8e5f-5d24-4aaa-bb9c-f74a32c3ff13','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','0142f3e0-1ec8-4092-af52-1e8e45b781fd','','requiere_revision','Revisión Solicitada','La secretaría ha solicitado revisión del paso: Revisión Inicial en el documento \"Nuevo bvcbvc\"',1,1,'2025-11-10 00:47:46','2025-11-10 00:46:37','2025-11-10 05:46:37'),('612ebf77-3bf3-4a5a-9dfd-026c441b13ff','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','0142f3e0-1ec8-4092-af52-1e8e45b781fd','','documento_iniciado','Proceso Iniciado','El documento \"Nuevo bvcbvc\" ha sido iniciado y está listo para revisión',1,1,'2025-11-07 13:59:46','2025-11-05 12:39:53','2025-11-05 17:39:53'),('736dceaa-b0b7-4634-89ec-aede4b5af7f3','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','d47500e4-5ed9-4a36-828a-4d3a4c245c90','','documento_observado','Documento Observado','El documento \"qwe\" requiere correcciones: mmo',0,1,NULL,'2025-11-10 05:13:29','2025-11-10 10:13:29'),('88079f6a-f40c-4a4e-b909-640e5898799c','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','0142f3e0-1ec8-4092-af52-1e8e45b781fd','','documento_iniciado','Proceso Iniciado','El documento \"Nuevo bvcbvc\" ha sido iniciado y está listo para revisión',1,1,'2025-11-07 13:59:55','2025-11-05 11:28:20','2025-11-05 16:28:20'),('8814e08c-66c2-4219-9705-b8f3cc8a4904','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','0142f3e0-1ec8-4092-af52-1e8e45b781fd','','observacion_levantada','Observación Levantada','La secretaría ha levantado la observación del paso: Aprobación Final en el documento \"Nuevo bvcbvc\"',0,1,NULL,'2025-11-10 10:09:33','2025-11-10 15:09:33'),('9684253c-02e8-4a5d-8172-1c27edf24a74','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','d47500e4-5ed9-4a36-828a-4d3a4c245c90','','documento_observado','Documento Observado','El documento \"dsad\" requiere correcciones: dsadsa',0,1,NULL,'2025-11-10 05:39:36','2025-11-10 10:39:36'),('9e0ace48-5421-4cb6-80a1-7e74a84a19e7','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','d47500e4-5ed9-4a36-828a-4d3a4c245c90','','documento_observado','Documento Observado','El documento \"asd\" requiere correcciones: sadsa',0,1,NULL,'2025-11-10 05:36:06','2025-11-10 10:36:06'),('a83ff89a-ef60-476b-aea5-564742fb6b26','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','0142f3e0-1ec8-4092-af52-1e8e45b781fd','','documento_iniciado','Proceso Iniciado','El documento \"Nuevo bvcbvc\" ha sido iniciado y está listo para revisión',1,1,'2025-11-07 13:59:53','2025-11-05 11:35:02','2025-11-05 16:35:02'),('b630c015-ad24-48ba-bba7-0b63cd502c26','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','0142f3e0-1ec8-4092-af52-1e8e45b781fd','','archivamiento_solicitado','Archivamiento Solicitado','La secretaría ha solicitado el archivamiento del documento \"Nuevo bvcbvc\". Comentario: sdasdsa',0,1,NULL,'2025-11-10 11:24:48','2025-11-10 16:24:48'),('be6e48c0-a9a9-4352-9805-1448e56ef4e4','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','0142f3e0-1ec8-4092-af52-1e8e45b781fd','','documento_iniciado','Proceso Iniciado','El documento \"Nuevo bvcbvc\" ha sido iniciado y está listo para revisión',1,1,'2025-11-07 13:59:50','2025-11-05 11:47:41','2025-11-05 16:47:41'),('df973350-3105-49a9-a960-130c26b89862','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','0142f3e0-1ec8-4092-af52-1e8e45b781fd','','requiere_revision','Revisión Solicitada','La secretaría ha solicitado revisión del paso: Revisión Inicial en el documento \"Nuevo bvcbvc\"',0,1,NULL,'2025-11-10 01:06:42','2025-11-10 06:06:42'),('ef430a49-28c3-4df7-ae5e-b3a0cd4e0829','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','0142f3e0-1ec8-4092-af52-1e8e45b781fd','','documento_iniciado','Proceso Iniciado','El documento \"Nuevo bvcbvc\" ha sido iniciado y está listo para revisión',1,1,'2025-11-07 13:59:52','2025-11-05 11:40:38','2025-11-05 16:40:38'),('f9c9ae48-3b19-48ca-8dba-3e221021cfe6','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','0142f3e0-1ec8-4092-af52-1e8e45b781fd','','documento_iniciado','Proceso Iniciado','El documento \"Nuevo bvcbvc\" ha sido iniciado y está listo para revisión',1,1,'2025-11-07 13:59:47','2025-11-05 12:32:10','2025-11-05 17:32:10'),('fd50327c-86e8-44c4-b58c-c6b44fcb7348','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','0142f3e0-1ec8-4092-af52-1e8e45b781fd','','documento_iniciado','Proceso Iniciado','El documento \"Nuevo bvcbvc\" ha sido iniciado y está listo para revisión',1,1,'2025-11-07 13:59:49','2025-11-05 11:49:35','2025-11-05 16:49:35');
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
INSERT INTO `secretaria_documentos_pasos` VALUES ('a1b2c3d4-e5f6-7890-abcd-ef1234567890','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','REVISION_INICIAL',1,'Revisión Inicial','Revisión inicial del documento por el área administrativa','ADMINISTRATIVO',2,0,1,'2025-10-30 06:31:45','2025-11-10 09:50:55','aprobado'),('b2c3d4e5-f6g7-8901-bcde-f23456789012','12f2ebfc-7cc3-49d0-bf06-f78f6d76c6e7','APROBACION_FINAL',2,'Aprobación Final','Aprobación final por el director del área','DIRECTOR',3,1,0,'2025-10-30 06:31:45','2025-11-10 15:12:03','aprobado'),('c3d4e5f6-g7h8-9012-cdef-345678901234','34c18e0a-249a-4e73-8f52-793f6b685785','ANALISIS_TECNICO',1,'Análisis Técnico','Análisis técnico del documento por especialistas','TECNICO',5,0,1,'2025-10-30 06:31:57','2025-10-30 06:31:57','borrador'),('d4e5f6g7-h8i9-0123-defg-456789012345','34c18e0a-249a-4e73-8f52-793f6b685785','REVISION_LEGAL',2,'Revisión Legal','Revisión de aspectos legales y normativos','LEGAL',3,0,0,'2025-10-30 06:31:57','2025-10-30 06:31:57','borrador'),('e5f6g7h8-i9j0-1234-efgh-567890123456','34c18e0a-249a-4e73-8f52-793f6b685785','APROBACION_COMITE',3,'Aprobación de Comité','Aprobación por el comité evaluador','COMITE',7,1,0,'2025-10-30 06:31:57','2025-10-30 06:31:57','borrador'),('f6g7h8i9-j0k1-2345-fghi-678901234567','34c18e0a-249a-4e73-8f52-793f6b685785','FIRMA_DIRECTOR',4,'Firma del Director','Firma final del director general','DIRECTOR_GENERAL',2,1,0,'2025-10-30 06:31:57','2025-10-30 06:31:57','borrador');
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
INSERT INTO `secretaria_documentos_tipos` VALUES ('27cde2df-e78d-42ae-bd98-443c950f8149','njinji','e4532e64-ade0-11f0-96c0-11e135665fa9','njinji','📄','j i ununun','blue',0,0,NULL,1,'2025-10-29 04:59:54','2025-10-29 04:59:54'),('2aa381ab-e63e-4121-b47a-ea23f4260d69','xzzxcz',NULL,'xzzxcz','📄','','blue',0,0,NULL,1,'2025-10-29 08:53:36','2025-10-29 08:53:36'),('4f30f565-a020-4068-b705-1542f861e8d6','qwewq','38450cad-c123-4c99-94c5-1e09dee880c4','qwewq','📄','ioml','blue',0,0,NULL,1,'2025-10-29 07:37:55','2025-10-29 07:51:57'),('8f43c8d2-c28d-489d-8604-397d8b8a9d34','asda','38450cad-c123-4c99-94c5-1e09dee880c4','asda','📄','asdas','blue',0,0,NULL,1,'2025-10-29 04:47:51','2025-10-29 08:52:42'),('d930ee35-cfca-4082-9643-93b0f5bf88ec','dasd',NULL,'dasd','📄','','blue',0,0,NULL,1,'2025-10-29 08:53:05','2025-10-29 08:53:05'),('e4549b82-ade0-11f0-96c0-11e135665fa9','SOL-COMP',NULL,'Solicitud de Compra',NULL,'Documento para solicitar la adquisición de bienes o servicios','green',1,1,30,1,'2025-10-20 18:16:26','2025-10-20 18:16:26'),('e4549f7e-ade0-11f0-96c0-11e135665fa9','ORD-SERV',NULL,'Orden de Servicio',NULL,'Autorización para la prestación de un servicio','blue',1,1,15,1,'2025-10-20 18:16:26','2025-10-20 18:16:26'),('e454a0dc-ade0-11f0-96c0-11e135665fa9','acta_de_reunión','e4532e64-ade0-11f0-96c0-11e135665fa9','Acta de Reunión','📄','Registro de acuerdos y decisiones de reuniones','purple',0,1,NULL,1,'2025-10-20 18:16:26','2025-10-29 06:56:26'),('e454a21c-ade0-11f0-96c0-11e135665fa9','SOL-PERM',NULL,'Solicitud de Permiso',NULL,'Solicitud de autorización para eventos o actividades','orange',1,1,7,1,'2025-10-20 18:16:26','2025-10-20 18:16:26'),('e454a30c-ade0-11f0-96c0-11e135665fa9','INF-GAST',NULL,'Informe de Gastos',NULL,'Reporte detallado de gastos realizados','red',1,1,60,1,'2025-10-20 18:16:26','2025-10-29 08:43:35'),('e454a3e8-ade0-11f0-96c0-11e135665fa9','MEM',NULL,'Memorándum',NULL,'Comunicación interna oficial','gray',0,0,NULL,1,'2025-10-20 18:16:26','2025-10-20 18:16:26'),('e8321ef6-940e-475e-85cc-cfd158f85eab','sdasd','e4532e64-ade0-11f0-96c0-11e135665fa9','sdasd','📄','asdas','blue',0,0,NULL,1,'2025-10-29 04:48:48','2025-10-29 07:15:23'),('eeb00327-9969-467d-8ee9-6e1804ae915f','nnkl','38450cad-c123-4c99-94c5-1e09dee880c4','nnkl','📄','bbnmbnm','blue',0,0,NULL,1,'2025-10-29 06:56:58','2025-10-29 07:25:01');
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
INSERT INTO `secretaria_documentos_tipos_anexos` VALUES ('221cf6fc-62b4-4ff6-8ab3-0667feaa423b','e454a0dc-ade0-11f0-96c0-11e135665fa9',1,'bj','bj','bjk',0,1,NULL,NULL,'pendiente',NULL,NULL,999,0,1,'2025-11-04 21:50:14','2025-11-04 21:50:14'),('23d90a65-1ca9-40b0-a22b-b05acf43e1ca','27cde2df-e78d-42ae-bd98-443c950f8149',NULL,'','','',0,1,NULL,NULL,'pendiente','pdf,jpg,png',10240,2,0,1,'2025-10-29 04:59:54','2025-10-29 04:59:54'),('53fc68d6-5922-453c-b303-9cc063a07721','27cde2df-e78d-42ae-bd98-443c950f8149',NULL,'nunu','nunu','',0,1,NULL,NULL,'pendiente','pdf,jpg,png',10240,1,0,1,'2025-10-29 04:59:54','2025-10-29 04:59:54'),('7ef18228-068d-4f39-8615-cc149400cf09','e454a0dc-ade0-11f0-96c0-11e135665fa9',2,'qwe','qwe','vdsvs',0,1,NULL,NULL,'pendiente',NULL,NULL,999,0,1,'2025-11-05 02:07:13','2025-11-05 02:07:13');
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
INSERT INTO `secretaria_flujos_aprobadores` VALUES ('27d0bb3a-c665-43b4-a1d0-417fc479da5e','d05dd944-1b30-4f6a-8fcb-b47b6827d374','461770b8-af64-11f0-bc4c-ba6cee652db4','Secretaria',1,1,0,3,'2025-10-29 05:31:42','2025-10-29 05:31:42',NULL),('749a3c74-86f7-4a67-b16a-4503f3540e82','38450cad-c123-4c99-94c5-1e09dee880c4','46177536-af64-11f0-bc4c-ba6cee652db4','Tesorero',2,1,0,3,'2025-10-29 03:46:04','2025-10-29 03:46:04',NULL),('8ebf3194-d543-4ba4-81f0-9f67c1455d78','d05dd944-1b30-4f6a-8fcb-b47b6827d374','550e8400-e50b-41d4-a716-446655440003','Solicitante',2,1,0,3,'2025-10-29 05:31:42','2025-10-29 05:31:42',NULL),('b9f41bab-fbf5-4739-8ac1-ba91d5698a50','38450cad-c123-4c99-94c5-1e09dee880c4','550e8400-e50b-41d4-a716-446655440003','Solicitante',1,1,0,3,'2025-10-29 03:46:04','2025-10-29 03:46:04',NULL),('efa8ec0c-2711-4319-9fe7-b14c2b496e91','d05dd944-1b30-4f6a-8fcb-b47b6827d374','46177536-af64-11f0-bc4c-ba6cee652db4','Tesorero',3,1,0,3,'2025-10-29 05:31:42','2025-10-29 05:31:42',NULL);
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
INSERT INTO `secretaria_flujos_pasos` VALUES ('a19dfc79-04a3-4654-a037-1d84a60c2ee7','d05dd944-1b30-4f6a-8fcb-b47b6827d374',2,'sadas','','Solicitante','revisar',3,0,0,1,'2025-10-29 05:31:41','2025-10-29 05:31:41'),('a8ef6fcc-a98a-475e-a588-7f7fcec9ef67','38450cad-c123-4c99-94c5-1e09dee880c4',2,'asdasd','','Tesorero','revisar',3,0,0,1,'2025-10-29 03:46:04','2025-10-29 03:46:04'),('c63a086e-9f37-4ba1-9af6-056ebb5d3449','d05dd944-1b30-4f6a-8fcb-b47b6827d374',3,'dasdsa','','Tesorero','revisar',3,0,0,1,'2025-10-29 05:31:41','2025-10-29 05:31:41'),('d6c1c2d8-f7c8-48a3-a980-538ca7b22821','38450cad-c123-4c99-94c5-1e09dee880c4',1,'asdas','','Solicitante','revisar',3,0,0,1,'2025-10-29 03:46:04','2025-10-29 03:46:04'),('d7178b29-ea87-4d47-9ab3-9fe90a796a05','d05dd944-1b30-4f6a-8fcb-b47b6827d374',1,'asdsa','','Secretaria','revisar',3,0,0,1,'2025-10-29 05:31:41','2025-10-29 05:31:41'),('e83cbe0e-eaa6-443f-b412-cc7e41c09c55','d05dd944-1b30-4f6a-8fcb-b47b6827d374',1,'asdsa','','Secretaria','revisar',3,0,0,0,'2025-10-29 04:35:13','2025-10-29 05:31:41');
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
INSERT INTO `secretaria_flujos_tipos` VALUES ('14649736-52cf-40ce-b2b7-3bdaca46633b','sadsa','sadsa','dasdas','📋','blue',0,0,0,0,'2025-10-28 22:33:33','2025-10-29 00:59:13'),('38450cad-c123-4c99-94c5-1e09dee880c4','dsad','dsad','asdasd','📋','blue',0,1,2,1,'2025-10-29 03:46:04','2025-10-29 03:46:04'),('3c75fb37-dad0-409c-9efc-94f9b8b3d45d','asdas','aasd','asdsa','📋','blue',0,0,0,0,'2025-10-27 05:36:07','2025-10-29 01:23:04'),('8c85812b-0772-485d-9527-444f030b3b50','fsdfsd','fsdfsd','asdasdsa','📋','blue',0,0,0,0,'2025-10-29 00:15:08','2025-10-29 00:46:27'),('a89a2a75-8933-4839-8648-5e97e8c11183','dsadsa','dsadsa','dasdsa','📋','blue',0,1,0,0,'2025-10-29 03:30:33','2025-10-29 03:30:33'),('d05dd944-1b30-4f6a-8fcb-b47b6827d374','bvcbvc','bvcbvc','bcvbcvsa','📋','blue',0,1,3,1,'2025-10-29 03:31:50','2025-10-29 05:31:41'),('e0531e17-5f42-4170-99ac-cc797225b048','asd','asd','asd','📋','blue',0,0,0,0,'2025-10-29 00:15:33','2025-10-29 01:23:12'),('e452674a-ade0-11f0-96c0-11e135665fa9','REQ-COMP','dsadsa','dasdsa','📋','green',1,1,6,1,'2025-10-20 18:16:26','2025-10-29 03:07:24'),('e4532e64-ade0-11f0-96c0-11e135665fa9','EVT','Eventos y Festividades','Planificación y organización de eventos institucionales','pi pi-calendar','purple',2,1,6,1,'2025-10-20 18:16:26','2025-10-20 18:16:26'),('e45348b8-ade0-11f0-96c0-11e135665fa9','ING-HERM','Ingreso de Hermanos','Proceso de registro e ingreso de nuevos hermanos','pi pi-users','blue',3,1,4,1,'2025-10-20 18:16:26','2025-10-20 18:16:26'),('e4534c14-ade0-11f0-96c0-11e135665fa9','CTRL-CUOTA','Control de Cuotas','Gestión de cuotas y pagos','pi pi-wallet','orange',4,1,3,1,'2025-10-20 18:16:26','2025-10-20 18:16:26'),('e4535826-ade0-11f0-96c0-11e135665fa9','SOL-INT','Solicitudes Internas','Solicitudes administrativas diversas','pi pi-file-edit','indigo',5,1,3,1,'2025-10-20 18:16:26','2025-10-20 18:16:26');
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
INSERT INTO `tipo_documento_egreso` VALUES ('24714d0b-8c85-4492-a2a9-6c6e5f8b312e','00','Planilla de movilidad',1,'2025-10-10 20:33:38','2025-10-10 20:33:38'),('25714d0b-8c75-4493-a2a9-6c6e5f8b312a','FAC','Factura',1,'2025-10-10 20:33:38','2025-10-10 20:33:38'),('26714d0b-8c65-4494-a2a9-6c6e5f8b312b','RH','Recibo por Honorarios',1,'2025-10-10 20:33:38','2025-10-10 20:33:38'),('27714d0b-8c55-4495-a2a9-6c6e5f8b312d','BV','Boleta de venta',1,'2025-10-10 20:33:38','2025-10-10 22:06:30'),('28714d0b-8c45-4495-a2a9-6c6e5f8b312a','TICKET','Ticket de máquina',1,'2025-10-10 20:33:38','2025-10-10 20:33:38'),('29714d0b-8c25-4497-a2a9-6c6e5f8b312a','14','Recibos de servicios públicos',1,'2025-10-10 20:33:38','2025-10-10 20:33:38'),('30714d0b-8c15-4498-a2a9-6c6e5f8b312e','16','Boletos de viaje',1,'2025-10-10 20:33:38','2025-10-10 20:33:38'),('b93fb871-ffcc-45a6-8ede-7ad8bde0b852','99','Recibo de egresos',1,'2025-10-10 22:08:41','2025-10-10 22:08:41');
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
INSERT INTO `tipo_documento_ingreso` VALUES ('29d2043b-9e9c-41c2-9104-7f5f10ec4cdf','BV','Boleta','Boleta de Venta',1,'2025-10-16 10:25:22','2025-10-21 21:05:44'),('7d18fcce-aaa2-11f0-9162-2e52115ea318','FACT','Factura','Factura electrónica',0,'2025-10-16 10:12:10','2025-10-21 20:11:28'),('7d18fea4-aaa2-11f0-9162-2e52115ea318','TICKET','Ticket','Ticket de caja',1,'2025-10-16 10:12:10','2025-10-21 21:17:24'),('7d190034-aaa2-11f0-9162-2e52115ea318','DON','Donación','Comprobante de donación',1,'2025-10-16 10:12:10','2025-10-16 10:12:10'),('7d1901c4-aaa2-11f0-9162-2e52115ea318','CUO','Cuota','Recibo de cuota mensual',1,'2025-10-16 10:12:10','2025-10-21 20:16:34');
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
INSERT INTO `user_sessions` VALUES ('86d8dcfc-64e8-4130-a8fa-a0b81f96b726','1295a33f-1b98-4990-be28-59898ce3c7d6','$2a$10$GhmC04FEcLeyc3GNK4.E/.CBc2tYGx4BxkAzJslA.ViUq0V7aPyHq','2025-11-19 20:56:45',0,'2025-11-18 20:56:45','unknown','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36'),('9e80b29f-8ddf-422f-a5d9-8845e69555bd','1295a33f-1b98-4990-be28-59898ce3c7d6','$2a$10$t0XXqgkKEbPQYWIn6RxO9.nB0JEiVh6uwBZ6.ODlErSoZ2A1i4MUa','2025-11-19 16:44:28',0,'2025-11-18 16:44:27','unknown','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36');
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
INSERT INTO `users` VALUES ('0142f3e0-1ec8-4092-af52-1e8e45b781fd','brimar','brimar@roomstudio.pe','$2a$12$bETEEIUJcMtM3j0QxIyUCeZfEzg74J0V3zNfL/qg7IUNvNrR91RF.','Brisa Corrales',NULL,1,0,'2025-09-03 14:44:07','2025-11-03 08:50:12','461749a8-af64-11f0-bc4c-ba6cee652db4'),('1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','aticona@roomstudio.pe','$2b$12$fUt6azQchgDN6DwPyLU0aOBv7omZcBJCCH78wXZeyDhkB4V4YSCZW','Arturo Ticona Apaco','/uploads/avatars/avatar_1295a33f-1b98-4990-be28-59898ce3c7d6_7ba63f78-8c26-4d9e-9dce-cd4f2f500235.webp',1,1,'2025-08-30 21:17:06','2025-10-22 19:08:50','4616670e-af64-11f0-bc4c-ba6cee652db4'),('9b9a7824-9659-475a-95a0-4fd33fc7af59','martin','martin@gmail.com','$2b$10$bg9duQnW4mdW./K4K0/mYOAnN.K.S8xpwhCk4ISFm1uykIKWVproq','Martin Tin',NULL,1,0,'2025-11-13 16:43:25','2025-11-13 16:43:25','c9617e6c-c0af-11f0-ac12-4f6f3feeeedb'),('d47500e4-5ed9-4a36-828a-4d3a4c245c90','diego','diego@gmail.com','$2b$10$/v2Vl8zUzIpOZtN0yCF1Uu/BlW73bsj3mrhjaPP.ISHY95qR46o4S','diego',NULL,1,0,'2025-11-03 08:47:51','2025-11-03 08:47:51','461770b8-af64-11f0-bc4c-ba6cee652db4');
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
-- Temporary view structure for view `v_eventos_proximos`
--

DROP TABLE IF EXISTS `v_eventos_proximos`;
