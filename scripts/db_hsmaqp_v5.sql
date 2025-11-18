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
INSERT INTO `audit_logs` VALUES ('0374999c-c7c6-4872-867d-cacbf167e976','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-09-16 01:53:26'),('04ba59a9-9070-419c-8577-58a6136720e1','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','127.0.0.1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-16 15:17:08'),('0521d6f1-880a-4ba3-b550-f9c106abcae5','COLEGIADO_CREATE',NULL,'gllosa@roomstudio.pe','127.0.0.1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0','colegiados','727f7799-cb28-4cbf-9858-ee4d843f60e5','create','{\"nombres\": \"Gianella\", \"apellidos\": \"Llosa\"}','LOW',1,'Colegiado created successfully','2025-09-16 23:28:23'),('08de25ea-6754-4b56-b586-e2d6ea2db796','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-06 01:12:16'),('0bae4bb4-1afa-4e04-ad10-8134a774ea3b','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-08 21:46:51'),('0bf1c107-1350-4747-9f95-e20f21196425','COLEGIADO_CREATE',NULL,'321','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"codigo\", \"value\": \"321\", \"available\": true}','LOW',1,'Validation check for codigo','2025-10-09 10:13:22'),('0de35419-37f0-4f5b-9de0-35edf13e1ae9','COLEGIADO_CREATE',NULL,'38491732','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"dni\", \"value\": \"38491732\", \"available\": true}','LOW',1,'Validation check for dni','2025-10-10 17:32:53'),('10c4c5db-0e42-4480-8905-8f06b5b1607a','COLEGIADO_CREATE',NULL,'38497485','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"dni\", \"value\": \"38497485\", \"available\": true}','LOW',1,'Validation check for dni','2025-10-09 11:28:44'),('11b856f8-9e8e-469e-a190-62889d86d3f8','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-13 06:17:17'),('13949800-d0ed-4221-a545-5f26ea05aae8','COLEGIADO_CREATE',NULL,'28372381','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"dni\", \"value\": \"28372381\", \"available\": true}','LOW',1,'Validation check for dni','2025-10-09 03:21:14'),('16a1e2d6-4b07-463c-8cba-4c2957195e1b','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-09-27 11:52:44'),('1a04c5e4-8596-40e3-913b-b6debc9a2cf8','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-09-30 15:22:31'),('1baef77d-8402-4879-b830-f9c9d75aebdf','COLEGIADO_CREATE',NULL,'juan@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"email\", \"value\": \"juan@roomstudio.pe\", \"available\": true}','LOW',1,'Validation check for email','2025-10-10 17:36:32'),('1ce15d4e-a520-4d2a-91b8-a3b46918a2f6','LOGIN_FAILED',NULL,'unknown','::1','curl/8.7.1',NULL,NULL,'Intento de login fallido',NULL,'MEDIUM',0,'Datos de entrada inválidos: username: Invalid input: expected string, received undefined','2025-09-16 13:52:33'),('1d455839-793d-4060-ad69-31cac6ea1d8b','COLEGIADO_CREATE',NULL,'juan@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"email\", \"value\": \"juan@roomstudio.pe\", \"available\": true}','LOW',1,'Validation check for email','2025-10-09 11:28:31'),('2165ec48-c084-409b-a3a6-cb8cb6afd295','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-07 17:58:33'),('2595884a-b426-4db4-bee9-9817371033c2','COLEGIADO_CREATE',NULL,'juan@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"email\", \"value\": \"juan@roomstudio.pe\", \"available\": true}','LOW',1,'Validation check for email','2025-10-09 11:22:37'),('27500535-3d80-4436-a0a2-e6fca12613c1','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-12 23:03:29'),('283ad1e3-3b5f-4639-8351-6e9d47654384','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-09-30 20:57:02'),('2c7958d0-8e8c-41bc-8835-a4c34037ab71','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-10 12:31:47'),('2f1cb9ec-a046-4ccc-bdac-fb092775d758','COLEGIADO_CREATE',NULL,'juan@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"email\", \"value\": \"juan@roomstudio.pe\", \"available\": true}','LOW',1,'Validation check for email','2025-10-09 10:13:19'),('312b5d6f-5126-4c60-b237-d91a3eb72506','COLEGIADO_CREATE',NULL,'juan@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"email\", \"value\": \"juan@roomstudio.pe\", \"available\": true}','LOW',1,'Validation check for email','2025-10-09 02:54:49'),('33bfb4aa-d9d1-412e-93f4-934b07f41188','COLEGIADO_CREATE',NULL,'38412','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"codigo\", \"value\": \"38412\", \"available\": true}','LOW',1,'Validation check for codigo','2025-10-09 10:19:37'),('3e52dd1d-5d0b-4cf2-a82a-48e1d66be3d7','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-12 22:55:20'),('41f39f30-3153-479e-a500-3d474d12d70e','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Trae/1.100.3 Chrome/132.0.6834.210 Electron/34.5.1 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-09-28 14:22:40'),('48b2a23f-f123-4ee7-8e12-a7f927b78544','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-12 23:39:10'),('49568867-d495-4a97-9775-c293d9c8c63a','COLEGIADO_CREATE',NULL,'kvilca@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0','colegiados','281634e9-f9f1-404e-84b9-68a24cc207b7','create','{\"nombres\": \"Karina\", \"apellidos\": \"Vilca\"}','LOW',1,'Colegiado created successfully','2025-09-16 02:38:13'),('4f99dafe-e3b3-4515-97f1-cd0d6b0a1770','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-12 22:53:58'),('510ae971-5480-4591-8589-0d6ecb99491d','COLEGIADO_CREATE',NULL,'nuevo.hermano@hsma.com','::1','curl/8.7.1','colegiados','unknown','create','{\"error\": \"Bind parameters must not contain undefined. To pass SQL NULL specify JS null\"}','LOW',0,'Failed to create colegiado','2025-10-02 15:44:23'),('511d916e-fb2c-456a-98d7-61b4e38a153b','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','127.0.0.1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-14 21:58:42'),('546b2171-7af6-441f-85b8-ca96d4b7c5e1','COLEGIADO_CREATE',NULL,'28372831','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"dni\", \"value\": \"28372831\", \"available\": true}','LOW',1,'Validation check for dni','2025-10-09 10:19:43'),('55409dae-0f42-4a86-933e-fb651e675e95','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-02 15:32:33'),('555a3494-0e12-4ac8-939f-314fc238d14d','COLEGIADO_CREATE',NULL,'432','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"codigo\", \"value\": \"432\", \"available\": true}','LOW',1,'Validation check for codigo','2025-10-09 10:13:53'),('56cca920-2094-48ab-bc16-a60e69946612','COLEGIADO_CREATE',NULL,'juan@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','unknown','create','{\"errors\": [\"dni: DNI debe tener exactamente 8 dígitos\", \"codigo: Código de hermano es requerido\"]}','LOW',0,'Validation failed','2025-10-09 11:24:03'),('5879e364-c660-4e71-a7c2-2a996790df60','COLEGIADO_CREATE',NULL,'juan@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"email\", \"value\": \"juan@roomstudio.pe\", \"available\": true}','LOW',1,'Validation check for email','2025-10-09 10:19:35'),('5a182c47-6f2e-426d-ae15-7f0d7745ef8f','LOGIN_FAILED','b10ac315-f8b7-48c9-b00c-26bb82324a1f','test','::1','curl/8.7.1',NULL,NULL,'Intento de login fallido',NULL,'MEDIUM',0,'Contraseña incorrecta','2025-09-16 13:53:23'),('60af5d2d-689d-4937-b8f5-0d5fc088063b','LOGIN_FAILED',NULL,'admin','::1','curl/8.7.1',NULL,NULL,'Intento de login fallido',NULL,'MEDIUM',0,'Usuario no encontrado','2025-09-16 13:52:50'),('6391ee10-acf1-417f-9b4a-11f9ba63147d','COLEGIADO_CREATE',NULL,'juan@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"email\", \"value\": \"juan@roomstudio.pe\", \"available\": true}','LOW',1,'Validation check for email','2025-10-09 10:13:51'),('66d43211-4168-4e2b-ac90-d68ce49570b5','COLEGIADO_CREATE',NULL,'aticona@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0','colegiados','unknown','create','{\"errors\": [\"nombres: Nombre debe tener al menos 2 caracteres\", \"apellidos: Nombre debe tener al menos 2 caracteres\", \"dni: DNI debe tener exactamente 8 dígitos\", \"telefono: Teléfono debe tener un formato válido\", \"celular: Teléfono debe tener un formato válido\", \"sexo: Invalid option: expected one of \\\"M\\\"|\\\"F\\\"|\\\"Otro\\\"\", \"fecha_nacimiento: Fecha debe tener formato YYYY-MM-DD\"]}','LOW',0,'Validation failed','2025-10-02 15:33:45'),('6929b604-07a8-4826-9f3a-428bc57dd029','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Trae/1.100.3 Chrome/132.0.6834.210 Electron/34.5.1 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-09-28 14:57:33'),('6aa14b4f-903d-40eb-be5f-0574fe8333c1','COLEGIADO_CREATE',NULL,'123','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"codigo\", \"value\": \"123\", \"available\": true}','LOW',1,'Validation check for codigo','2025-10-09 03:21:03'),('6bbd1e69-2700-460d-b93d-6d2883a36717','COLEGIADO_CREATE',NULL,'472','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"codigo\", \"value\": \"472\", \"available\": true}','LOW',1,'Validation check for codigo','2025-10-09 02:54:52'),('6c582ad9-2d23-440b-b004-e968aed6f88f','COLEGIADO_CREATE',NULL,'48189087','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"dni\", \"value\": \"48189087\", \"available\": true}','LOW',1,'Validation check for dni','2025-10-09 03:21:11'),('6d38972d-77e4-47dd-97b9-8a38f2f2c2fd','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-12 23:22:51'),('74b0d90b-5d9f-4133-b1cb-91e635543b7f','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-12 18:23:18'),('74dc8c87-e1f3-4ea7-a303-d32aeff7c822','COLEGIADO_CREATE',NULL,'aticona@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0','colegiados','unknown','create','{\"errors\": [\"nombres: Nombre debe tener al menos 2 caracteres\", \"apellidos: Nombre debe tener al menos 2 caracteres\", \"dni: DNI debe tener exactamente 8 dígitos\", \"telefono: Teléfono debe tener un formato válido\", \"celular: Teléfono debe tener un formato válido\", \"fecha_nacimiento: Fecha debe tener formato YYYY-MM-DD\"]}','LOW',0,'Validation failed','2025-10-06 11:48:23'),('7b2cf316-e660-4ce8-a728-055d4965f3f4','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-10 23:44:41'),('7bfdfdd9-3583-4217-bd8b-72c93f209194','COLEGIADO_CREATE',NULL,'juan@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"email\", \"value\": \"juan@roomstudio.pe\", \"available\": true}','LOW',1,'Validation check for email','2025-10-09 03:21:02'),('80455b1b-15be-4cb3-9f02-9e317b89eb76','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-09-29 04:16:02'),('809bd80b-e2f4-4ea5-b869-e6b692777b36','COLEGIADO_CREATE',NULL,'aticona@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"email\", \"value\": \"aticona@roomstudio.pe\", \"available\": false}','LOW',1,'Validation check for email','2025-10-08 17:22:07'),('8527e1f1-fd9a-4ed0-9dff-8db4c45eae03','COLEGIADO_CREATE',NULL,'juan@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','unknown','create','{\"errors\": [\"dni: DNI debe tener exactamente 8 dígitos\", \"codigo: Código de hermano es requerido\", \"telefono: Teléfono debe tener un formato válido\", \"celular: Teléfono debe tener un formato válido\"]}','LOW',0,'Validation failed','2025-10-09 11:02:44'),('8e390c1a-6fde-4786-88ef-603ec7e542ad','COLEGIADO_CREATE',NULL,'aticona@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"email\", \"value\": \"aticona@roomstudio.pe\", \"available\": false}','LOW',1,'Validation check for email','2025-10-09 10:13:13'),('934f1de2-a028-4cbb-8bee-c1fe3309a2f0','LOGIN_FAILED','0142f3e0-1ec8-4092-af52-1e8e45b781fd','brimar','::1','curl/8.7.1',NULL,NULL,'Intento de login fallido',NULL,'MEDIUM',0,'Contraseña incorrecta','2025-09-16 13:54:26'),('941b431f-4c7b-4bfa-91e2-3c7452b9f6af','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-10 23:34:12'),('97efaf2c-def2-4037-97c3-7bec84162233','COLEGIADO_CREATE',NULL,'144','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"codigo\", \"value\": \"144\", \"available\": true}','LOW',1,'Validation check for codigo','2025-10-08 17:22:12'),('991cd0b7-5314-445b-a135-687adb295e34','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-09-30 01:03:59'),('a13c0322-532e-43fa-b4de-eba919bd51d0','COLEGIADO_CREATE',NULL,'28312311','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"dni\", \"value\": \"28312311\", \"available\": true}','LOW',1,'Validation check for dni','2025-10-09 10:14:02'),('a1d3eb61-7793-4d1d-b2de-9f8e218dacd0','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-09-21 00:08:43'),('a70166c1-c20b-4b41-b200-addc4e385663','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Trae/1.100.3 Chrome/132.0.6834.210 Electron/34.5.1 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-10 15:11:23'),('a90e218b-d276-41b3-9610-49684c9ca745','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Trae/1.100.3 Chrome/132.0.6834.210 Electron/34.5.1 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-09-30 11:57:47'),('ab627268-8c67-42f2-a73e-fe3104495f20','COLEGIADO_CREATE',NULL,'83412','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"codigo\", \"value\": \"83412\", \"available\": true}','LOW',1,'Validation check for codigo','2025-10-09 11:28:32'),('af8da055-0697-47e9-89bf-a49f5c4a76d3','COLEGIADO_CREATE',NULL,'gllosa@roomstudio.pe','127.0.0.1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0','colegiados','unknown','create','{\"errors\": [\"nombres: Nombre debe tener al menos 2 caracteres\", \"apellidos: Nombre debe tener al menos 2 caracteres\", \"dni: DNI debe tener exactamente 8 dígitos\", \"telefono: Teléfono debe tener un formato válido\", \"celular: Teléfono debe tener un formato válido\", \"sexo: Invalid option: expected one of \\\"M\\\"|\\\"F\\\"|\\\"Otro\\\"\", \"fecha_nacimiento: Fecha debe tener formato YYYY-MM-DD\"]}','LOW',0,'Validation failed','2025-09-16 23:26:42'),('b1d4fc3b-1437-43b2-a44e-37a748f9debf','COLEGIADO_CREATE',NULL,'juan@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"email\", \"value\": \"juan@roomstudio.pe\", \"available\": true}','LOW',1,'Validation check for email','2025-10-10 17:32:37'),('b47bc449-2cd4-4137-8193-7a28749854ad','COLEGIADO_CREATE',NULL,'juan@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','unknown','create','{\"errors\": [\"dni: DNI debe tener exactamente 8 dígitos\", \"codigo: Código de hermano es requerido\"]}','LOW',0,'Validation failed','2025-10-09 11:27:52'),('b7b14be8-66cd-486c-ba46-1f23685eea5c','COLEGIADO_CREATE',NULL,'12093871','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"dni\", \"value\": \"12093871\", \"available\": true}','LOW',1,'Validation check for dni','2025-10-10 17:36:41'),('ba15f1ee-0c89-41fc-be76-735895a896d5','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-13 19:14:50'),('baf43ab8-85d5-4c88-b28d-1a332f643f94','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-13 07:03:09'),('bd8431d7-ca89-439a-acdd-9cb41481421f','COLEGIADO_CREATE',NULL,'384','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"codigo\", \"value\": \"384\", \"available\": true}','LOW',1,'Validation check for codigo','2025-10-10 17:36:34'),('c1182f1e-01d7-47b1-b432-cfb51e101fd7','COLEGIADO_CREATE',NULL,NULL,'::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','unknown','create','{\"errors\": [\"email: Invalid input: expected string, received undefined\", \"nombres: Invalid input: expected string, received undefined\", \"apellidos: Invalid input: expected string, received undefined\", \"dni: Invalid input: expected string, received undefined\", \"codigo: Invalid input: expected string, received undefined\"]}','LOW',0,'Validation failed','2025-10-09 10:21:04'),('c17ae893-4b74-4302-a8ec-c801ef9c2f91','COLEGIADO_CREATE',NULL,'23438283','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"dni\", \"value\": \"23438283\", \"available\": true}','LOW',1,'Validation check for dni','2025-10-09 02:55:05'),('c3a312a4-67bd-40cf-8509-d98e315ea63e','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-10 23:39:44'),('c59a9e93-b0d1-4e1c-b991-8a800f148085','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-12 23:38:29'),('c7a838c8-944f-4502-8e18-58c781ed32d2','COLEGIADO_CREATE',NULL,'542','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"codigo\", \"value\": \"542\", \"available\": true}','LOW',1,'Validation check for codigo','2025-10-09 11:22:39'),('cd610b01-38a9-423b-9ee2-7ae4db6327d4','COLEGIADO_CREATE',NULL,'nuevo.hermano3@hsma.com','::1','curl/8.7.1','colegiados','ae5a48f4-b94e-4deb-bf6e-6a1e5dc6e6c2','create','{\"nombres\": \"Ana María\", \"apellidos\": \"Torres Vega\"}','LOW',1,'Colegiado created successfully','2025-10-02 15:45:13'),('ceff5fea-4446-4ee2-ae46-372f845ca46a','COLEGIADO_CREATE',NULL,'38497238','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"dni\", \"value\": \"38497238\", \"available\": true}','LOW',1,'Validation check for dni','2025-10-09 11:28:40'),('d444f8d6-60a7-4bda-9392-eedd2bf4dc0e','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-13 17:59:28'),('da8578b1-2928-482e-8bc5-f7f02b23354f','LOGIN_FAILED','b10ac315-f8b7-48c9-b00c-26bb82324a1f','test','::1','curl/8.7.1',NULL,NULL,'Intento de login fallido',NULL,'MEDIUM',0,'Contraseña incorrecta','2025-09-16 14:46:12'),('db0605e6-9297-4c06-8fab-4ce640e96afe','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','127.0.0.1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-09-24 12:11:19'),('ddf8ac06-8196-4485-83ff-e00950dc49d2','COLEGIADO_CREATE',NULL,'juan@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','unknown','create','{\"errors\": [\"dni: DNI debe tener exactamente 8 dígitos\", \"codigo: Código de hermano es requerido\"]}','LOW',0,'Validation failed','2025-10-09 11:24:19'),('de76fbf1-dd47-45fd-b424-567e569d55cd','COLEGIADO_CREATE',NULL,'juan@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','unknown','create','{\"errors\": [\"dni: DNI debe tener exactamente 8 dígitos\", \"codigo: Código de hermano es requerido\"]}','LOW',0,'Validation failed','2025-10-09 11:29:43'),('df45c44e-41dd-4506-9567-776878afc516','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','127.0.0.1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-16 01:56:36'),('e83212b1-34be-4b06-a627-6efc0a390d5f','COLEGIADO_CREATE',NULL,'nuevo.hermano2@hsma.com','::1','curl/8.7.1','colegiados','unknown','create','{\"error\": \"Bind parameters must not contain undefined. To pass SQL NULL specify JS null\"}','LOW',0,'Failed to create colegiado','2025-10-02 15:44:52'),('ea799c70-5c0e-460a-bd6b-6966afd57233','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Trae/1.100.3 Chrome/132.0.6834.210 Electron/34.5.1 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-09-20 22:33:17'),('ec1b1449-bbe0-4699-ac99-9ead111438d9','COLEGIADO_CREATE',NULL,'juan@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','unknown','create','{\"errors\": [\"dni: DNI debe tener exactamente 8 dígitos\", \"codigo: Código de hermano es requerido\", \"telefono: Teléfono debe tener un formato válido\", \"celular: Teléfono debe tener un formato válido\"]}','LOW',0,'Validation failed','2025-10-09 11:03:21'),('ee6eb262-64ba-404f-aa57-a3063da4ae62','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-09-28 14:14:44'),('ef779bb7-e532-4ab6-97dc-052c28c71515','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-13 07:23:45'),('f001a8f2-8f84-4f84-93e5-ce393723d329','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-10-13 01:11:40'),('f2cf6ebd-d212-47d0-b476-07930f62e96e','COLEGIADO_CREATE',NULL,'39483212','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"dni\", \"value\": \"39483212\", \"available\": true}','LOW',1,'Validation check for dni','2025-10-09 11:22:46'),('f5046135-0eae-4ab1-b905-d86a55dd4f7d','LOGIN_FAILED','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Trae/1.100.3 Chrome/132.0.6834.210 Electron/34.5.1 Safari/537.36',NULL,NULL,'Intento de login fallido',NULL,'MEDIUM',0,'Contraseña incorrecta','2025-09-30 11:57:41'),('fa84cf1d-ae45-450f-be13-1a26b7540e03','COLEGIADO_CREATE',NULL,'1231','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','validation','validate','{\"field\": \"codigo\", \"value\": \"1231\", \"available\": true}','LOW',1,'Validation check for codigo','2025-10-10 17:32:38'),('fd9d6208-1c52-491f-afee-9077e3809ab6','COLEGIADO_CREATE',NULL,'aticona@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0','colegiados','d8a08308-ea57-4763-824d-80858198680e','create','{\"nombres\": \"Arturo\", \"apellidos\": \"Ticona\"}','LOW',1,'Colegiado created successfully','2025-09-16 02:09:00'),('fe46227c-b21c-44b2-beb5-7803ea600518','COLEGIADO_CREATE',NULL,'juan@roomstudio.pe','::1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0','colegiados','a31255c7-cf57-413f-aa98-a4e160b6ed91','create','{\"nombres\": \"Juan\", \"apellidos\": \"Rodriguez\"}','LOW',1,'Colegiado created successfully','2025-10-10 17:38:09'),('ff0b742d-e048-4963-bf80-d49fb4a260ec','LOGIN','1295a33f-1b98-4990-be28-59898ce3c7d6','aticona@roomstudio.pe','127.0.0.1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0',NULL,NULL,'Usuario inició sesión exitosamente',NULL,'LOW',1,'Login exitoso','2025-09-16 23:26:28');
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
  PRIMARY KEY (`id`),
  KEY `asignado_por` (`asignado_por`),
  KEY `idx_colegiado_activa` (`colegiado_id`,`activa`),
  KEY `idx_categoria_activa` (`categoria_id`,`activa`),
  KEY `idx_fecha_asignacion` (`fecha_asignacion`),
  KEY `idx_cuadrilla_activa` (`cuadrilla_id`,`activa`),
  KEY `idx_instrumento_activo` (`instrumento_id`,`activa`),
  CONSTRAINT `fk_asignaciones_categoria` FOREIGN KEY (`categoria_id`) REFERENCES `colegiado_categorias` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_asignaciones_colegiado` FOREIGN KEY (`colegiado_id`) REFERENCES `colegiado_data` (`colegiado_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_colegiado_asignaciones_data` FOREIGN KEY (`colegiado_id`) REFERENCES `colegiado_data` (`colegiado_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `colegiado_asignaciones`
--

LOCK TABLES `colegiado_asignaciones` WRITE;
/*!40000 ALTER TABLE `colegiado_asignaciones` DISABLE KEYS */;
INSERT INTO `colegiado_asignaciones` VALUES ('07af7819-a994-4bbc-bf08-8b5d9574479d','4b518159-3f22-4d73-8e29-3973e9285965','91d4d480-9f8a-11f0-b51d-c142075dbea1',NULL,NULL,NULL,'2025-10-17',NULL,1,NULL,NULL,'2025-10-17 13:58:25','2025-10-17 13:58:25'),('111','550e8400-e29b-41d4-a716-446655440001','91d4d124-9f8a-11f0-b51d-c142075dbea1',NULL,NULL,NULL,'2025-10-16',NULL,1,NULL,NULL,'2025-10-16 17:52:30','2025-10-16 17:52:30'),('123','550e8400-e29b-41d4-a716-446655440002','91d4d480-9f8a-11f0-b51d-c142075dbea1','bd4fba56-a80b-11f0-9e2b-74f46f4c300d',NULL,NULL,'2025-10-16',NULL,1,NULL,NULL,'2025-10-16 17:57:51','2025-10-16 17:57:51'),('1c5a9803-2a1d-4fdb-a24b-24cf1cf0ee6c','71b4ea37-6b87-4461-a669-3ab0d5fcd539','91d4d480-9f8a-11f0-b51d-c142075dbea1','1',NULL,'Delegado','2025-10-17',NULL,1,NULL,NULL,'2025-10-17 13:32:28','2025-10-17 13:32:28'),('211cacdc-cd76-4781-9dc3-9897b0ea5c1c','474cd66f-5314-415f-a136-23cd9cd02a59','91d4d480-9f8a-11f0-b51d-c142075dbea1',NULL,NULL,NULL,'2025-10-17',NULL,1,NULL,NULL,'2025-10-17 09:55:55','2025-10-17 09:55:55'),('27e2db9a-01ae-4818-ad1b-d570b777e937','64880074-52b4-4a0b-9226-9bdba3a6a16e','91d4d480-9f8a-11f0-b51d-c142075dbea1',NULL,NULL,NULL,'2025-10-17',NULL,1,NULL,NULL,'2025-10-17 13:17:15','2025-10-17 13:17:15'),('43d5fd60-7535-47ef-8fbe-244eafa3dad2','46ddc479-1749-47c3-98fc-9b0a8fa35ec0','91d4d124-9f8a-11f0-b51d-c142075dbea1',NULL,NULL,NULL,'2025-10-17',NULL,1,NULL,NULL,'2025-10-17 11:03:21','2025-10-17 11:03:21'),('4dc2692c-9f46-40c4-9b5f-f6b7348593b1','59eed646-fd6d-4c8b-b8ab-ca16fadeb47f','91d4d480-9f8a-11f0-b51d-c142075dbea1',NULL,NULL,NULL,'2025-10-17',NULL,1,NULL,NULL,'2025-10-17 13:15:32','2025-10-17 13:15:32'),('5fe1c2b0-e62b-4a1f-ba82-28a0ea83026b','ea0f8e19-9fc8-4440-9a44-d76162c22b2e','91d4d124-9f8a-11f0-b51d-c142075dbea1',NULL,NULL,NULL,'2025-10-17',NULL,1,NULL,NULL,'2025-10-17 07:53:29','2025-10-17 07:53:29'),('84d3b847-50f4-42f1-84e7-bd2d8d1ec759','eb3b14e4-a3b1-4ece-9d13-d6103dc8ff3b','91d4d480-9f8a-11f0-b51d-c142075dbea1',NULL,NULL,NULL,'2025-10-17',NULL,1,NULL,NULL,'2025-10-17 13:25:14','2025-10-17 13:25:14'),('85ace140-3924-4060-bfed-42056e53b633','b948555e-788b-4717-b424-436baebd16aa','91d4d480-9f8a-11f0-b51d-c142075dbea1',NULL,NULL,NULL,'2025-10-17',NULL,1,NULL,NULL,'2025-10-17 09:55:02','2025-10-17 09:55:02'),('92e9fd32-7e89-455c-bd3e-bed2587902c9','9ee549e2-64e9-4be8-8606-24ebd5b75ab7','91d4d480-9f8a-11f0-b51d-c142075dbea1',NULL,NULL,NULL,'2025-10-17',NULL,1,NULL,NULL,'2025-10-17 09:55:30','2025-10-17 09:55:30'),('d6934de3-9cd8-467a-aa9e-7413d2381ad9','4e8bd871-0ba9-48b7-8a18-682a5a7c3cc5','91d49286-9f8a-11f0-b51d-c142075dbea1',NULL,NULL,NULL,'2025-10-17',NULL,1,NULL,NULL,'2025-10-17 09:35:37','2025-10-17 09:35:37'),('e5fc4666-da01-4f7f-a0cc-ea8125294966','71b4ea37-6b87-4461-a669-3ab0d5fcd539','91d4d480-9f8a-11f0-b51d-c142075dbea1',NULL,NULL,NULL,'2025-10-17',NULL,1,NULL,NULL,'2025-10-17 13:32:28','2025-10-17 13:32:28');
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
  PRIMARY KEY (`colegiado_id`),
  UNIQUE KEY `dni` (`dni`),
  UNIQUE KEY `codigo` (`codigo`),
  KEY `idx_colegiado_estado` (`estado__id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `colegiado_data`
--

LOCK TABLES `colegiado_data` WRITE;
/*!40000 ALTER TABLE `colegiado_data` DISABLE KEYS */;
INSERT INTO `colegiado_data` VALUES ('06b889f7-ed84-4fbe-bede-681efa43b572',NULL,'12311211',NULL,'','',NULL,NULL,'',NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,0,NULL,'2025-10-16 01:57:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('0d480b7f-6509-4189-bb6f-4bf47063d26c',NULL,'11111222',NULL,'','',NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,0,NULL,'2025-10-15 17:13:11',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('11dd8cca-f7b8-4c45-9652-123e51488b76',NULL,'33333322','HSM-33333322-A','','',NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-15 01:50:09',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('16165fc4-7d44-4e7b-8de2-aa5d39b7a90c',NULL,'12341111','HSM-12341111-A','','',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-16 11:19:21',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-16',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-16 19:12:44'),('1e5e0e1e-4c7d-4b9d-8304-e063ca95be8d',NULL,'40975628','793','Zarella Rocio','Esquivias Collantes','F','1981-07-21','Arequipa','AREQUIPA',NULL,NULL,'O+','Soltero',NULL,NULL,'253093','993455399',0,NULL,0,'7056471c-a9d0-11f0-8610-010f4b4a9301','2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('215e4136-7acb-443d-bce5-98a517b27a56',NULL,'40359062','778','Cosme Saúl','Rengifo Delgado','M','1979-09-16','Arequipa','AREQUIPA',NULL,NULL,'O+','Soltero','H40359062',NULL,NULL,NULL,0,NULL,0,'7056471c-a9d0-11f0-8610-010f4b4a9301','2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('240d7b1b-992d-4163-8509-070ef7a32ca9',NULL,'43329614','790','Jesus Antonio','Zuñiga Rodriguez','M','1958-06-13','Arequipa','AREQUIPA',NULL,NULL,'O+','Casado','B044656',NULL,'204776',NULL,0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('281634e9-f9f1-404e-84b9-68a24cc207b7',NULL,'48189076','444','Karina','Vilca','F','1998-06-24',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'999999999','999999999',0,NULL,0,'7056462c-a9d0-11f0-8610-010f4b4a9301','2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('295b0330-a642-4827-a097-a76e663d1cc3',NULL,'40449194','21','Faviola Yesenia','Suarez Cruz','F','1980-02-20','Arequipa','Arequipa',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'963708885',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('2984ca71-a420-48a9-a961-66f50d9028c4',NULL,'77777777',NULL,'','',NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,0,NULL,'2025-10-15 05:22:45',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('2a237112-bb09-4415-a280-ab06c7b707cf',NULL,'29214319','794','Oscar Nicolas Eugenio','Ramos Herrera','M','1957-01-10','Arequipa','AREQUIPA',NULL,NULL,NULL,'Casado','HA0042462','AFP','(054) 444272','958633253',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('2ade226f-131e-401c-b5d1-6daafc19b9ac',NULL,'29658506','798','Ángel Roland','Ugarte Concha','M','1975-05-20','Arequipa','AREQUIPA',NULL,NULL,'O+','Soltero','H29658506',NULL,'(054) 283832','959296415',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('317144e5-b3ba-45bf-b442-87fc497b6824',NULL,'29722010','788','Juan Manuel','Alarcon Mansilla','M','1977-09-30','Arequipa','AREQUIPA',NULL,NULL,NULL,'Soltero','H29722010',NULL,'(054) 220378','959221110',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('31a8201f-7e96-427f-bac4-48fae462c8dc',NULL,'87654321','TEST002','María Elena','García Rodríguez','F',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'987654322',NULL,0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('3b74f6fb-34a0-426b-8fb5-0be9891eacec',NULL,'41447616','795','Dina Milagros','Monroy Concha','F','1982-07-29','Arequipa','AREQUIPA',NULL,NULL,'O+','Soltero',NULL,NULL,'(054) 227532','9345477',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('3fba36e2-1752-4d74-bbdb-497a95a4141f',NULL,'11231123','HSM-11231123-A','DASDASDAS','112112123',NULL,'2011-11-11','SDAS','','','','B+','Matrimonio Civil',NULL,NULL,'','',0,NULL,0,NULL,'2025-10-16 10:34:53',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',2,'DASDAS','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-16',0,0,NULL,'','','122 211 11','',0,1,0,0,'HABILITADO',NULL,'2025-10-16 19:12:44'),('428105db-3d2b-49fd-ae13-b50e4b20cd92',NULL,'29657873','782','John Herbert','Cahuana Sanchez','M','1971-10-20','Arequipa','AREQUIPA',NULL,NULL,'O+','Soltero',NULL,NULL,NULL,'932588882',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('46ddc479-1749-47c3-98fc-9b0a8fa35ec0','/uploads/fotos/FOTO_PERFIL_46ddc479-1749-47c3-98fc-9b0a8fa35ec0.jpg','43242223','HSM-43242223-A','','WER33ETRE',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-17 11:03:21',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-17',0,0,NULL,'','','','',1,0,0,0,'HABILITADO',NULL,'2025-10-17 11:03:21'),('474cd66f-5314-415f-a136-23cd9cd02a59',NULL,'12423432','HSM-12423432-A','','FSDFDSFADSSA',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-17 09:55:55',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-17',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-17 10:53:59'),('4b518159-3f22-4d73-8e29-3973e9285965',NULL,'23512312','HSM-23512312-A','','',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-17 13:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-17',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-17 13:58:25'),('4e8bd871-0ba9-48b7-8a18-682a5a7c3cc5',NULL,'12312312','HSM-12312312-A','','SDASDSAD',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-17 09:35:37',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-17',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-17 09:35:37'),('550e8400-e29b-41d4-a716-446655440001',NULL,'12349999','H001','Juan Carlos','Pérez Rodríguez','M',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'987654321',0,NULL,0,NULL,'2025-10-16 17:43:23',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2024-01-15',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('550e8400-e29b-41d4-a716-446655440002',NULL,'87654555','H002','Miguel Ángel','García Torres','M',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'912345678',0,NULL,0,NULL,'2025-10-16 17:44:07',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2024-02-20',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('59eed646-fd6d-4c8b-b8ab-ca16fadeb47f',NULL,'98799799','HSM-98799799-A','','',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-17 13:15:32',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-17',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-17 13:15:32'),('61307705-a882-449f-bc9c-642bb9cb53ba',NULL,'11111111',NULL,'','',NULL,'2010-10-10','',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,0,NULL,'2025-10-15 19:12:03',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('64880074-52b4-4a0b-9226-9bdba3a6a16e',NULL,'82342323','HSM-82342323-A','','',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-17 13:17:15',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-17',0,0,NULL,'','','','',1,0,0,0,'HABILITADO',NULL,'2025-10-17 13:17:15'),('66cc4244-eb6d-4333-b282-66e5d2c528ca',NULL,'22222222','HSM-22222222-A','ASDASDAS','DSADSAD',NULL,'2010-10-10','dasdsa','Apurímac','Andahuaylas','ASDASD','A+','Matrimonio Religioso',NULL,NULL,'12 12 12','222 221 111',0,NULL,0,NULL,'2025-10-16 04:18:05',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'dsa@com.pe',2,'asdas','Arquitecto','wdasdas',0,0,NULL,0,NULL,'[\"bautizo\", \"primera_comunion\", \"confirmacion\"]',NULL,0,'','','reservado','[\"liturgia\"]','[\"otras\"]','dasd','2025-10-16',1,1,'dasd','asdas','asdas','980 000 00','dasda',1,1,1,1,'activo',NULL,'2025-10-16 19:12:44'),('6771bf7b-53ce-4f4b-abf7-e514ea2f40fb',NULL,'40833334','780','Carmen Rosa','Delgado Bedoya','F','1981-03-06','Arequipa','AREQUIPA',NULL,NULL,'O+','Soltero',NULL,NULL,NULL,'982536620',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('6e972d83-580c-486a-888f-6e31d847514c','/uploads/fotos/FOTO_PERFIL_6e972d83-580c-486a-888f-6e31d847514c.jpg','12111222','HSM-12111222-A','ASDASD','DSAD',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-16 11:30:05',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-16',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-16 19:12:44'),('6f80be93-cfd9-4ae1-8d85-1bdfee466f62',NULL,'9667864','753','Jhony Nelson','Cutire Meza','M','1962-03-11','Arequipa','LIMA',NULL,NULL,NULL,'Divorciado','N09667864',NULL,'(054) 7814474','90286444/ 99404474',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('71b4ea37-6b87-4461-a669-3ab0d5fcd539','/uploads/fotos/FOTO_PERFIL_71b4ea37-6b87-4461-a669-3ab0d5fcd539.jpg','44312312','HSM-44312312-A','ASDASDAS','ASDASD',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-17 13:32:28',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-17',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-17 13:32:28'),('724efabb-5135-4c72-98ba-b90b9be5d958',NULL,'41189511','777','Carlo Francesco','Lujan Hurtado','M','1984-12-22','Arequipa','AREQUIPA',NULL,NULL,'B+','Soltero','H41189511',NULL,'(054) 283858',NULL,0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('727f7799-cb28-4cbf-9858-ee4d843f60e5',NULL,'78189086','1414','Gianella','Llosa','F','2000-12-14',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'987654321','987654321',0,NULL,0,'70561e18-a9d0-11f0-8610-010f4b4a9301','2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('7c204fde-f30a-445c-939b-2a088b14e6a9',NULL,'29278948','791','Rodolfo Rolando','Mayta Huanca','M','1968-10-20','Arequipa','AREQUIPA',NULL,NULL,'RH+','Soltero',NULL,NULL,'(054) 274668','9940254',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('868df85c-b603-43da-8ce6-20786fdfbb4a',NULL,'8719983','789','Susana Del Rosario','Chirinos Merino','F','1959-04-17','Lima','Lima',NULL,NULL,'O+','Casado',NULL,NULL,'204776','996499379',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('889f3d4c-675a-4cdc-a1ff-a3f349f4ea9e',NULL,'29645810','755','Wilfredo Roman','Midolo Ramos','M','1974-11-16','Arequipa','AREQUIPA',NULL,NULL,'O+','Casado','HA0003455','ONP',NULL,'958577677',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('90901de7-0348-4d34-8ff7-095ef1e232e6',NULL,'29536863','785','Marlon','Candia Huarachi','M','1969-01-28','Arequipa','AREQUIPA',NULL,NULL,NULL,'Soltero',NULL,NULL,NULL,'941466528',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('9b4e893c-2c14-463c-a10b-53a2a4512552',NULL,'12121212','HSM-12121212-A','','',NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-13 17:21:46',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('9bf8b400-53f3-49a6-a5dc-ed7eb79bf7d2',NULL,'29722788','797','Elsa Betty','Itucayasi Velasquez','F','1969-10-27','Arequipa',NULL,NULL,NULL,'O+','Soltero',NULL,NULL,'(054) 461842','9313277',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('9da952fd-e01c-4f5d-bd95-eef3ea8a1bd9',NULL,'4406609','783','Mario Jose','Quispe Viza','M','1964-05-04','Moquegua',NULL,NULL,NULL,NULL,'Soltero',NULL,'ONP',NULL,'953750036',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('9ee549e2-64e9-4be8-8606-24ebd5b75ab7',NULL,'12321311','HSM-12321311-A','','ASDSAD',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-17 09:55:30',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-17',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-17 11:01:28'),('9f7e052d-26a3-4cf0-a294-f8f610c84ba0',NULL,'40771124','24','Juan Samuel','Beltran Gomez','M','2021-08-30',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('a31255c7-cf57-413f-aa98-a4e160b6ed91','/uploads/fotos_perfil/a31255c7-cf57-413f-aa98-a4e160b6ed91_1760117888934.jpg','12093871','384','Juan','Rodriguez','M','2001-02-23',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,0,'70561e18-a9d0-11f0-8610-010f4b4a9301','2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('a972399f-a4bd-468e-961d-9ae0b7e864b5',NULL,'29665632','786','Esteban Daniel','Quispe Obregon','M','1976-01-04','Arequipa','AREQUIPA',NULL,NULL,'O+','Casado',NULL,NULL,NULL,'958609967',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('aabca595-9d3c-4521-99b1-fb249247ab00',NULL,'29733905','781','Mario Carlo','Laines Morales','M','1977-03-03','Arequipa','AREQUIPA',NULL,NULL,'O+','Soltero','H29733905',NULL,'(054) 254305',NULL,0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('aad1c590-d517-4f9c-ad3c-24bcd49e461d',NULL,'12312111',NULL,'ASDASDASD','ASDASD',NULL,NULL,'asdsa',NULL,NULL,'SACHACA',NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,0,NULL,'2025-10-16 02:09:43',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('ab5a90a6-d6d5-47f8-8923-646b61003c14',NULL,'29676626','752','Lizbeth Margot','Ocharan Escobedo','F','1950-10-17','AREQUIPA','AREQUIPA',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'958878060',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('ae5a48f4-b94e-4deb-bf6e-6a1e5dc6e6c2',NULL,'55667788','TEST004','Ana María','Torres Vega','F',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'987654324',NULL,0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('ae6802df-d5e4-4981-991c-0c77fc00b77b',NULL,'22111111','HSM-22111111-A','','',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-16 11:20:03',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-16',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-16 19:12:44'),('b1635a12-c71b-47ad-9d86-6d47bbe42bbd',NULL,'4431042','787','Wilfredo Benito','Albarracin Montenegro','M','1971-08-23','Tacna','AREQUIPA',NULL,NULL,NULL,'Casado',NULL,NULL,'(054) 272276','959384724',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('b369d099-6799-4d8b-bbd4-94be69dae026','/uploads/fotos/FOTO_PERFIL_b369d099-6799-4d8b-bbd4-94be69dae026.jpg','12121215','HSM-12121215-A','','',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-16 11:03:21',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-16',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-16 19:12:44'),('b948555e-788b-4717-b424-436baebd16aa',NULL,'11232111','HSM-11232111-A','','',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-17 09:55:02',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-17',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-17 09:55:02'),('bae59c09-7117-495b-a6c4-41f435c58a64',NULL,'29606350','779','Claudia Patricia','Rivera Chavez','F','1973-01-27','Arequipa','AREQUIPA',NULL,NULL,'O+','Soltero',NULL,NULL,'(054) 426800','948482169',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('c26a7b4a-ef5b-4060-adcc-b14d1736cfdf','/uploads/fotos/FOTO_PERFIL_c26a7b4a-ef5b-4060-adcc-b14d1736cfdf.jpg','12312311','HSM-12312311-A','ASDAS','EDSAD',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-16 15:27:50',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-16',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-16 19:12:44'),('c49a0f13-c094-40e6-bffe-012f5d19156b',NULL,'29459634','754','Leoncio Fernando','Medina Pinto','M','1960-12-06','Arequipa','AREQUIPA',NULL,NULL,'O+',NULL,NULL,NULL,NULL,'959288259',0,NULL,0,'70561e18-a9d0-11f0-8610-010f4b4a9301','2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('d7aa1762-a98f-44ca-a9c5-50623a255413',NULL,'12345678','4321','pepe','perez','M','2000-09-11',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'987654321','987654321',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('d8a08308-ea57-4763-824d-80858198680e',NULL,'48189086','666','Arturo','Ticona','M','1993-11-29',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'921326312','921326312',0,NULL,0,'70561e18-a9d0-11f0-8610-010f4b4a9301','2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('e8d2d27e-e938-4f41-bceb-1c54f25058d6',NULL,'29738863','799','Ingrid Rossana','Rodriguez Chokewanca','F','1978-08-13','PUNO','AREQUIPA',NULL,NULL,'B+','Soltero',NULL,NULL,'(054) 436620','930459887',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('ea0f8e19-9fc8-4440-9a44-d76162c22b2e','/uploads/fotos/FOTO_PERFIL_ea0f8e19-9fc8-4440-9a44-d76162c22b2e.jpg','12121234','HSM-12121234-A','ASDSADAS','DSADAS',NULL,'2000-10-10','sadsa','Arequipa','Camaná','DSADSA','AB+','Soltero',NULL,NULL,'12 12 12','121 212 121',0,NULL,0,NULL,'2025-10-17 07:53:29',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'asd',NULL,NULL,NULL,NULL,'',2,'sdasd','Médico','asdsad',1,1,'asd',1,'asdsa','[\"bautizo\"]',NULL,1,'asda','asdasd','reservado','[\"formacion\"]','[\"otras\"]','dsad','2025-10-17',0,0,NULL,'sadsa','asdas','121 212 121','121adsad',1,0,0,0,'HABILITADO',NULL,'2025-10-17 07:53:29'),('eb3b14e4-a3b1-4ece-9d13-d6103dc8ff3b',NULL,'24312312','HSM-24312312-A','DASDSA','SADAS',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-17 13:25:14',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-17',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-17 13:25:14'),('ec2e29c4-3dee-4ddc-9272-b8ffebcbf802',NULL,'12121213',NULL,'','',NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,0,NULL,'2025-10-15 17:03:42',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('f1095405-aaac-4800-84cf-e478e94786e7',NULL,'11223344','TEST003','Carlos Alberto','Mendoza Silva','M',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'987654323',NULL,0,NULL,0,'7056462c-a9d0-11f0-8610-010f4b4a9301','2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('f6a72ef6-302f-4403-b5d8-cc41606eb162',NULL,'40705855','776','Alfredo Alejandro','Pinto Otazu','M','1980-04-10','Arequipa','AREQUIPA',NULL,NULL,'O+','Casado',NULL,NULL,NULL,NULL,0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('f9070ddf-81e0-4f1f-b2bf-be56dc3e25e4',NULL,'13214112','HSM-13214112-A','','',NULL,NULL,'','','','',NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-17 12:10:20',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,'','','',0,0,NULL,0,NULL,'[]',NULL,0,'','','','[]','[]',NULL,'2025-10-17',0,0,NULL,'','','','',0,0,0,0,'HABILITADO',NULL,'2025-10-17 12:10:20'),('fa532329-87a5-4305-931c-5d8e011ecff9',NULL,'42110834','796','Maria Cecilia','Benavides Carpio','F','1983-01-09','Arequipa','AREQUIPA',NULL,NULL,'O+','Soltero',NULL,NULL,'(054) 252565','9305291',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('fa929600-6f54-49a3-8a4d-529c135d1fb9',NULL,'29696432','784','Carmen Lourdes','Callo Colque','F','1964-06-15','Arequipa','AREQUIPA',NULL,NULL,'O+','Soltero',NULL,NULL,NULL,'965009720',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('fca5840b-601e-4a5a-adb6-ebd26668ea61',NULL,'29474450','792','Luis Guido','Cuno Gonzales','M','1965-12-13','Arequipa','AREQUIPA',NULL,NULL,NULL,'Soltero','H29474450',NULL,NULL,'910916178',0,NULL,0,NULL,'2025-10-12 23:58:25',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('fdf9b8df-9431-4fbf-9a95-f7aa744ca74c',NULL,'33333333','HSM-33333333-A','dsad','asdasdsa',NULL,'2000-12-12','America sda',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'','',0,NULL,0,NULL,'2025-10-14 22:01:57',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44'),('ffbdaa13-1334-4a76-aa22-55a81216c87a',NULL,'12121211',NULL,'','',NULL,NULL,'',NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,0,NULL,'2025-10-16 02:16:16',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,0,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'activo',NULL,'2025-10-16 19:12:44');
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
INSERT INTO `colegiado_documentos` VALUES ('290ba097-0116-44b0-af12-6dab9b6d1d6f','eb3b14e4-a3b1-4ece-9d13-d6103dc8ff3b','ficha_registro','FICHA_REGISTRO_290ba097-0116-44b0-af12-6dab9b6d1d6f.pdf','uploads/documentos/FICHA_REGISTRO_290ba097-0116-44b0-af12-6dab9b6d1d6f.pdf',414935,'application/pdf',0,'2025-10-17 13:25:14','2025-10-17 13:25:14','pendiente',NULL),('294c5f19-6bac-4170-b01b-db4552ee0258','fdf9b8df-9431-4fbf-9a95-f7aa744ca74c','bautizo','fotocheck_776 (3).png','uploads/documentos/294c5f19-6bac-4170-b01b-db4552ee0258_fotocheck_776 (3).png',75401,'image/png',0,'2025-10-14 22:01:57','2025-10-14 22:01:57','pendiente',NULL),('30e2828d-03cd-4b7c-b303-4b8d94b517bc','c26a7b4a-ef5b-4060-adcc-b14d1736cfdf','ficha_registro','FICHA_REGISTRO_30e2828d-03cd-4b7c-b303-4b8d94b517bc.png','uploads/documentos/FICHA_REGISTRO_30e2828d-03cd-4b7c-b303-4b8d94b517bc.png',184257,'image/png',0,'2025-10-16 15:27:50','2025-10-16 15:27:50','pendiente',NULL),('34a26678-454c-4eca-b072-1e2ce034aca5','9ee549e2-64e9-4be8-8606-24ebd5b75ab7','ficha_registro','FICHA_REGISTRO_34a26678-454c-4eca-b072-1e2ce034aca5.jpeg','uploads/documentos/FICHA_REGISTRO_34a26678-454c-4eca-b072-1e2ce034aca5.jpeg',185777,'image/jpeg',0,'2025-10-17 09:55:30','2025-10-17 09:55:30','pendiente',NULL),('34c528e9-5a5e-4590-8257-dc9fa79d0c9b','ae6802df-d5e4-4981-991c-0c77fc00b77b','ficha_registro','FICHA_REGISTRO_34c528e9-5a5e-4590-8257-dc9fa79d0c9b.png','uploads/documentos/FICHA_REGISTRO_34c528e9-5a5e-4590-8257-dc9fa79d0c9b.png',253597,'image/png',0,'2025-10-16 11:20:03','2025-10-16 11:20:03','pendiente',NULL),('39ab9f9f-14cd-461d-9ea0-d8adf09c0e16','59eed646-fd6d-4c8b-b8ab-ca16fadeb47f','ficha_registro','FICHA_REGISTRO_39ab9f9f-14cd-461d-9ea0-d8adf09c0e16.png','uploads/documentos/FICHA_REGISTRO_39ab9f9f-14cd-461d-9ea0-d8adf09c0e16.png',359639,'image/png',0,'2025-10-17 13:15:32','2025-10-17 13:15:32','pendiente',NULL),('3a3be80b-ced2-41ce-9a01-0d047ce8a8af','4b518159-3f22-4d73-8e29-3973e9285965','ficha_registro','FICHA_REGISTRO_3a3be80b-ced2-41ce-9a01-0d047ce8a8af.pdf','uploads/documentos/FICHA_REGISTRO_3a3be80b-ced2-41ce-9a01-0d047ce8a8af.pdf',786910,'application/pdf',0,'2025-10-17 13:58:25','2025-10-17 13:58:25','pendiente',NULL),('47d1886d-2206-4e41-9d40-6ee555ec2346','4e8bd871-0ba9-48b7-8a18-682a5a7c3cc5','ficha_registro','FICHA_REGISTRO_47d1886d-2206-4e41-9d40-6ee555ec2346.jpeg','uploads/documentos/FICHA_REGISTRO_47d1886d-2206-4e41-9d40-6ee555ec2346.jpeg',185777,'image/jpeg',0,'2025-10-17 09:35:37','2025-10-17 09:35:37','pendiente',NULL),('4808e5e4-b4a6-4e63-9da0-d0b6bd156a7a','fdf9b8df-9431-4fbf-9a95-f7aa744ca74c','primera_comunion','qr_12121212.png','uploads/documentos/4808e5e4-b4a6-4e63-9da0-d0b6bd156a7a_qr_12121212.png',2444,'image/png',0,'2025-10-14 22:01:57','2025-10-14 22:01:57','pendiente',NULL),('57a1d916-fcd1-4996-ac52-fb1ac9eb67e2','3fba36e2-1752-4d74-bbdb-497a95a4141f','antecedentes_judiciales','Captura de pantalla 2025-09-14 a la(s) 1.25.19 p. m..png','uploads/documentos/57a1d916-fcd1-4996-ac52-fb1ac9eb67e2_Captura de pantalla 2025-09-14 a la(s) 1.25.19 p. m..png',276277,'image/png',0,'2025-10-16 10:34:53','2025-10-16 10:34:53','pendiente',NULL),('58825392-8738-4db8-b5b5-e7b5d1136b93','a31255c7-cf57-413f-aa98-a4e160b6ed91','penales','test_upload.txt','uploads/documentos/58825392-8738-4db8-b5b5-e7b5d1136b93_test_upload.txt',18,'text/plain',0,'2025-10-14 12:07:01','2025-10-14 12:07:01','pendiente',NULL),('5b724fc2-f7bd-445e-9628-7e45d36e3f29','ec2e29c4-3dee-4ddc-9272-b8ffebcbf802','bautizo','Captura de pantalla 2025-10-15 a la(s) 11.26.34 a. m..png','uploads/documentos/5b724fc2-f7bd-445e-9628-7e45d36e3f29_Captura de pantalla 2025-10-15 a la(s) 11.26.34 a. m..png',203017,'image/png',0,'2025-10-15 17:03:42','2025-10-15 17:03:42','pendiente',NULL),('6d5b6d8f-f885-44b0-bf6e-791b02e78457','61307705-a882-449f-bc9c-642bb9cb53ba','antecedentes_penales','Captura de pantalla 2025-10-15 a la(s) 11.15.56 a. m..png','uploads/documentos/6d5b6d8f-f885-44b0-bf6e-791b02e78457_Captura de pantalla 2025-10-15 a la(s) 11.15.56 a. m..png',347679,'image/png',0,'2025-10-15 19:12:03','2025-10-15 19:12:03','pendiente',NULL),('6f0eaed5-92d2-4615-b1d9-1e094bcccf97','66cc4244-eb6d-4333-b282-66e5d2c528ca','confirmacion','jtaer-18-00088.pdf','uploads/documentos/6f0eaed5-92d2-4615-b1d9-1e094bcccf97_jtaer-18-00088.pdf',1972637,'application/pdf',0,'2025-10-16 04:18:05','2025-10-16 04:18:05','pendiente',NULL),('717f897d-0b36-42f9-b96d-9afc907f5233','61307705-a882-449f-bc9c-642bb9cb53ba','bautizo','Captura de pantalla 2025-10-15 a la(s) 9.40.26 a. m..png','uploads/documentos/717f897d-0b36-42f9-b96d-9afc907f5233_Captura de pantalla 2025-10-15 a la(s) 9.40.26 a. m..png',175561,'image/png',0,'2025-10-15 19:12:03','2025-10-15 19:12:03','pendiente',NULL),('7891e73b-8095-48fe-b09d-0d7eeeea072f','71b4ea37-6b87-4461-a669-3ab0d5fcd539','ficha_registro','FICHA_REGISTRO_7891e73b-8095-48fe-b09d-0d7eeeea072f.jpeg','uploads/documentos/FICHA_REGISTRO_7891e73b-8095-48fe-b09d-0d7eeeea072f.jpeg',185777,'image/jpeg',0,'2025-10-17 13:32:28','2025-10-17 13:32:28','pendiente',NULL),('8468139e-d264-4625-96d8-45864304fb34','66cc4244-eb6d-4333-b282-66e5d2c528ca','bautizo','ohanian1990.pdf','uploads/documentos/8468139e-d264-4625-96d8-45864304fb34_ohanian1990.pdf',2112281,'application/pdf',0,'2025-10-16 04:18:05','2025-10-16 04:18:05','pendiente',NULL),('870f7e21-8b19-40d5-ad04-05f81f1c328d','f9070ddf-81e0-4f1f-b2bf-be56dc3e25e4','ficha_registro','FICHA_REGISTRO_870f7e21-8b19-40d5-ad04-05f81f1c328d.pdf','uploads/documentos/FICHA_REGISTRO_870f7e21-8b19-40d5-ad04-05f81f1c328d.pdf',414935,'application/pdf',0,'2025-10-17 12:10:20','2025-10-17 12:10:20','pendiente',NULL),('94d19467-0c6f-4762-a499-1eeaa110fb8b','ea0f8e19-9fc8-4440-9a44-d76162c22b2e','ficha_registro','FICHA_REGISTRO_94d19467-0c6f-4762-a499-1eeaa110fb8b.png','uploads/documentos/FICHA_REGISTRO_94d19467-0c6f-4762-a499-1eeaa110fb8b.png',144878,'image/png',0,'2025-10-17 07:53:29','2025-10-17 07:53:29','pendiente',NULL),('95c6a3c6-0d0b-47df-9901-725cd79adb9e','474cd66f-5314-415f-a136-23cd9cd02a59','ficha_registro','FICHA_REGISTRO_95c6a3c6-0d0b-47df-9901-725cd79adb9e.pdf','uploads/documentos/FICHA_REGISTRO_95c6a3c6-0d0b-47df-9901-725cd79adb9e.pdf',414935,'application/pdf',0,'2025-10-17 09:55:55','2025-10-17 09:55:55','pendiente',NULL),('9744d2ad-225a-410f-bb7b-2aa88b636faf','ea0f8e19-9fc8-4440-9a44-d76162c22b2e','antecedentes_penales','ANTEC_PENALES_9744d2ad-225a-410f-bb7b-2aa88b636faf.png','uploads/documentos/ANTEC_PENALES_9744d2ad-225a-410f-bb7b-2aa88b636faf.png',130240,'image/png',0,'2025-10-17 07:53:29','2025-10-17 07:53:29','pendiente',NULL),('9c236f6d-abc5-4d6a-9e08-97f9a5f0c7de','b369d099-6799-4d8b-bbd4-94be69dae026','ficha_registro','FICHA_REGISTRO_9c236f6d-abc5-4d6a-9e08-97f9a5f0c7de.png','uploads/documentos/FICHA_REGISTRO_9c236f6d-abc5-4d6a-9e08-97f9a5f0c7de.png',184257,'image/png',0,'2025-10-16 11:03:21','2025-10-16 11:03:21','pendiente',NULL),('9d52d795-159f-4536-8277-0c675c2562a3','61307705-a882-449f-bc9c-642bb9cb53ba','qr','qr_11111111.png','uploads/documentos/9d52d795-159f-4536-8277-0c675c2562a3_qr_11111111.png',2447,'image/png',0,'2025-10-15 19:12:31','2025-10-15 19:12:31','pendiente',NULL),('acc733ed-3e68-48d1-9575-3f2149adc3b1','66cc4244-eb6d-4333-b282-66e5d2c528ca','antecedentes_penales','ohanian1990.pdf','uploads/documentos/acc733ed-3e68-48d1-9575-3f2149adc3b1_ohanian1990.pdf',2112281,'application/pdf',0,'2025-10-16 04:18:05','2025-10-16 04:18:05','pendiente',NULL),('ae4672fb-1698-44c9-b3a6-175f84694e1c','64880074-52b4-4a0b-9226-9bdba3a6a16e','antecedentes_penales','ANTEC_PENALES_ae4672fb-1698-44c9-b3a6-175f84694e1c.pdf','uploads/documentos/ANTEC_PENALES_ae4672fb-1698-44c9-b3a6-175f84694e1c.pdf',1972637,'application/pdf',0,'2025-10-17 13:17:15','2025-10-17 13:17:15','pendiente',NULL),('b4be1f7e-06c2-49e2-9d61-75c422c1cecf','46ddc479-1749-47c3-98fc-9b0a8fa35ec0','antecedentes_penales','ANTEC_PENALES_b4be1f7e-06c2-49e2-9d61-75c422c1cecf.pdf','uploads/documentos/ANTEC_PENALES_b4be1f7e-06c2-49e2-9d61-75c422c1cecf.pdf',414935,'application/pdf',0,'2025-10-17 11:03:21','2025-10-17 11:03:21','pendiente',NULL),('c053621b-0067-42e9-9bbd-49977bddb75d','46ddc479-1749-47c3-98fc-9b0a8fa35ec0','ficha_registro','FICHA_REGISTRO_c053621b-0067-42e9-9bbd-49977bddb75d.jpeg','uploads/documentos/FICHA_REGISTRO_c053621b-0067-42e9-9bbd-49977bddb75d.jpeg',185777,'image/jpeg',0,'2025-10-17 11:03:21','2025-10-17 11:03:21','pendiente',NULL),('c0d20635-b4a8-4ebb-b0c3-ee283a7e6fb2','ec2e29c4-3dee-4ddc-9272-b8ffebcbf802','antecedentes_penales','Captura de pantalla 2025-10-15 a la(s) 9.22.17 a. m..png','uploads/documentos/c0d20635-b4a8-4ebb-b0c3-ee283a7e6fb2_Captura de pantalla 2025-10-15 a la(s) 9.22.17 a. m..png',126667,'image/png',0,'2025-10-15 17:03:42','2025-10-15 17:03:42','pendiente',NULL),('c356e81e-1051-4736-9408-59da4d689f19','aad1c590-d517-4f9c-ad3c-24bcd49e461d','bautizo','wiedmann2020.pdf','uploads/documentos/c356e81e-1051-4736-9408-59da4d689f19_wiedmann2020.pdf',414935,'application/pdf',0,'2025-10-16 02:09:43','2025-10-16 02:09:43','pendiente',NULL),('c432a9a7-82fa-4411-adc2-3b35db3594e4','ea0f8e19-9fc8-4440-9a44-d76162c22b2e','qr','qr_12121234.png','uploads/documentos/c432a9a7-82fa-4411-adc2-3b35db3594e4_qr_12121234.png',2463,'image/png',0,'2025-10-17 09:04:43','2025-10-17 09:04:43','pendiente',NULL),('ce5a59f7-ada1-43ba-882c-ad91904da0b8','66cc4244-eb6d-4333-b282-66e5d2c528ca','antecedentes_judiciales','WhatsApp Image 2025-10-10 at 4.17.33 PM.jpeg','uploads/documentos/ce5a59f7-ada1-43ba-882c-ad91904da0b8_WhatsApp Image 2025-10-10 at 4.17.33 PM.jpeg',60406,'image/jpeg',0,'2025-10-16 04:18:05','2025-10-16 04:18:05','pendiente',NULL),('d2eeb0c5-2e04-493b-bb10-ea3a06e5ffbb','66cc4244-eb6d-4333-b282-66e5d2c528ca','antecedentes_policiales','WhatsApp Image 2025-10-10 at 4.17.33 PM.jpeg','uploads/documentos/d2eeb0c5-2e04-493b-bb10-ea3a06e5ffbb_WhatsApp Image 2025-10-10 at 4.17.33 PM.jpeg',60406,'image/jpeg',0,'2025-10-16 04:18:05','2025-10-16 04:18:05','pendiente',NULL),('d33ee4ef-52a9-4fdc-ac86-5fc0a7a01b2d','64880074-52b4-4a0b-9226-9bdba3a6a16e','ficha_registro','FICHA_REGISTRO_d33ee4ef-52a9-4fdc-ac86-5fc0a7a01b2d.pdf','uploads/documentos/FICHA_REGISTRO_d33ee4ef-52a9-4fdc-ac86-5fc0a7a01b2d.pdf',1972637,'application/pdf',0,'2025-10-17 13:17:15','2025-10-17 13:17:15','pendiente',NULL),('d3949137-363f-434f-939a-2bef7353fae3','16165fc4-7d44-4e7b-8de2-aa5d39b7a90c','ficha_registro','FICHA_REGISTRO_d3949137-363f-434f-939a-2bef7353fae3.png','uploads/documentos/FICHA_REGISTRO_d3949137-363f-434f-939a-2bef7353fae3.png',429736,'image/png',0,'2025-10-16 11:19:21','2025-10-16 11:19:21','pendiente',NULL),('d87b1055-64e8-49f0-b235-389c2acadd13','0d480b7f-6509-4189-bb6f-4bf47063d26c','antecedentes_penales','Captura de pantalla 2025-10-14 a la(s) 11.51.52 p. m..png','uploads/documentos/d87b1055-64e8-49f0-b235-389c2acadd13_Captura de pantalla 2025-10-14 a la(s) 11.51.52 p. m..png',222686,'image/png',0,'2025-10-15 17:13:11','2025-10-15 17:13:11','pendiente',NULL),('d8e01684-ee90-4945-8d12-a282969494bb','a31255c7-cf57-413f-aa98-a4e160b6ed91','qr','test_upload.txt','uploads/documentos/d8e01684-ee90-4945-8d12-a282969494bb_test_upload.txt',18,'text/plain',0,'2025-10-14 12:12:58','2025-10-14 12:12:58','pendiente',NULL),('de84cbe2-0afb-4a8f-9664-3928a9f49752','b948555e-788b-4717-b424-436baebd16aa','ficha_registro','FICHA_REGISTRO_de84cbe2-0afb-4a8f-9664-3928a9f49752.pdf','uploads/documentos/FICHA_REGISTRO_de84cbe2-0afb-4a8f-9664-3928a9f49752.pdf',1972637,'application/pdf',0,'2025-10-17 09:55:02','2025-10-17 09:55:02','pendiente',NULL),('df39c88c-4722-43a3-b95b-9701037384cf','6e972d83-580c-486a-888f-6e31d847514c','ficha_registro','FICHA_REGISTRO_df39c88c-4722-43a3-b95b-9701037384cf.png','uploads/documentos/FICHA_REGISTRO_df39c88c-4722-43a3-b95b-9701037384cf.png',276277,'image/png',0,'2025-10-16 11:30:05','2025-10-16 11:30:05','pendiente',NULL),('df8a5b19-0a6f-4e5f-b865-1ca3d8357575','ea0f8e19-9fc8-4440-9a44-d76162c22b2e','bautizo','BAUTIZO_df8a5b19-0a6f-4e5f-b865-1ca3d8357575.png','uploads/documentos/BAUTIZO_df8a5b19-0a6f-4e5f-b865-1ca3d8357575.png',130240,'image/png',0,'2025-10-17 07:53:29','2025-10-17 07:53:29','pendiente',NULL),('e45e7bd7-5d0e-47cd-b270-0556cef0e51f','aad1c590-d517-4f9c-ad3c-24bcd49e461d','antecedentes_policiales','scan.pdf','uploads/documentos/e45e7bd7-5d0e-47cd-b270-0556cef0e51f_scan.pdf',8759291,'application/pdf',0,'2025-10-16 02:09:43','2025-10-16 02:09:43','pendiente',NULL),('f3ea59d2-e50c-4249-a565-6bc7e2e4107d','fdf9b8df-9431-4fbf-9a95-f7aa744ca74c','antecedentes_penales','WhatsApp Image 2025-10-10 at 4.17.33 PM.jpeg','uploads/documentos/f3ea59d2-e50c-4249-a565-6bc7e2e4107d_WhatsApp Image 2025-10-10 at 4.17.33 PM.jpeg',60406,'image/jpeg',0,'2025-10-14 22:01:57','2025-10-14 22:01:57','pendiente',NULL),('fe91c5f1-8738-472f-8c4b-d6086e080c63','66cc4244-eb6d-4333-b282-66e5d2c528ca','primera_comunion','HSMA - CONTRATO DE DESARROLLO DE SISTEMA ADMINISTRATIVO.pdf','uploads/documentos/fe91c5f1-8738-472f-8c4b-d6086e080c63_HSMA - CONTRATO DE DESARROLLO DE SISTEMA ADMINISTRATIVO.pdf',1164174,'application/pdf',0,'2025-10-16 04:18:05','2025-10-16 04:18:05','pendiente',NULL);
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
  `igv` decimal(10,2) NOT NULL,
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
INSERT INTO `detalle_egreso` VALUES ('d111-aaaa-1111-aaaa-1111aaaa1111','aaaa1111-aaaa-1111-aaaa-111111111111','Laptop Lenovo ThinkPad',2.00,2500.00,900.00,5000.00,5900.00),('d222-bbbb-2222-bbbb-2222bbbb2222','bbbb2222-bbbb-2222-bbbb-222222222222','Cuadernos A4',100.00,8.00,144.00,800.00,944.00),('d333-cccc-3333-cccc-3333cccc3333','cccc3333-cccc-3333-cccc-333333333333','Servicio de consultoría en TI',1.00,1200.00,216.00,1200.00,1416.00);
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
  `orden_compra` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `observaciones` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `subtotal` decimal(10,2) NOT NULL,
  `igv` decimal(10,2) NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `moneda` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`idegreso`),
  KEY `idproveedor` (`idproveedor`),
  CONSTRAINT `egreso_ibfk_1` FOREIGN KEY (`idproveedor`) REFERENCES `proveedor` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `egreso`
--

LOCK TABLES `egreso` WRITE;
/*!40000 ALTER TABLE `egreso` DISABLE KEYS */;
INSERT INTO `egreso` VALUES ('aaaa1111-aaaa-1111-aaaa-111111111111','11111111-1111-1111-1111-111111111111','FA','F001','000123','2025-09-01','OC-2025-001','Compra de laptops',5000.00,900.00,5900.00,'PEN'),('bbbb2222-bbbb-2222-bbbb-222222222222','22222222-2222-2222-2222-222222222222','BV','B001','000456','2025-09-05',NULL,'Compra de útiles escolares',800.00,144.00,944.00,'PEN'),('cccc3333-cccc-3333-cccc-333333333333','33333333-3333-3333-3333-333333333333','FA','F002','000789','2025-09-10','OC-2025-002','Servicios de consultoría',1200.00,216.00,1416.00,'USD');
/*!40000 ALTER TABLE `egreso` ENABLE KEYS */;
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
-- Table structure for table `evento`
--

DROP TABLE IF EXISTS `evento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `evento` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `codigo_tipo_evento` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_evento` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `asunto` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `fecha` date NOT NULL,
  `lugar` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `inicio` time DEFAULT NULL,
  `finalizado` time DEFAULT NULL,
  `organizado_por` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `evento`
--

LOCK TABLES `evento` WRITE;
/*!40000 ALTER TABLE `evento` DISABLE KEYS */;
INSERT INTO `evento` VALUES ('860721cd-32e3-4bd7-86a4-9d8f0ba3fcda','conf','Conferencia','Conferencia papa','descripción','2025-09-30','Iglesia san agustin','19:30:00','20:30:00','Arzobispo','2025-09-29 11:36:18','2025-09-29 11:36:18');
/*!40000 ALTER TABLE `evento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `evento_asistencia`
--

DROP TABLE IF EXISTS `evento_asistencia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `evento_asistencia` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_evento` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_hermano` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `asistencia` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_evento_hermano` (`id_evento`,`id_hermano`),
  KEY `idx_asistencias_evento` (`id_evento`),
  KEY `idx_asistencias_hermano` (`id_hermano`),
  CONSTRAINT `evento_asistencia_ibfk_1` FOREIGN KEY (`id_evento`) REFERENCES `evento` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `evento_asistencia`
--

LOCK TABLES `evento_asistencia` WRITE;
/*!40000 ALTER TABLE `evento_asistencia` DISABLE KEYS */;
/*!40000 ALTER TABLE `evento_asistencia` ENABLE KEYS */;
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
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `evento_tipo`
--

LOCK TABLES `evento_tipo` WRITE;
/*!40000 ALTER TABLE `evento_tipo` DISABLE KEYS */;
INSERT INTO `evento_tipo` VALUES ('dfcc1fff-eaa0-4a7a-a381-6464dac8a46c','conf','Conferencia','ACTIVO','Descripción de la conferencia','2025-09-29 04:22:23','2025-09-29 04:22:23');
/*!40000 ALTER TABLE `evento_tipo` ENABLE KEYS */;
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
INSERT INTO `hermano_cuota` VALUES ('05230e3f-81b4-418d-9053-9d885ce473aa','06b889f7-ed84-4fbe-bede-681efa43b572','73b88ed5-8cad-4be5-b7bb-494284688f42','ORDINARIA',15.00,'2025-10-17','2025-10-17 13:03:15'),('0837e5ed-835f-42aa-a3cb-a3c06a2c62ed','550e8400-e29b-41d4-a716-446655440002','9b9e176d-9c29-452c-af5c-f4ce45c9a232','ORDINARIA',11.80,'2025-10-17','2025-10-17 12:41:18'),('372f0ef0-041a-40f3-bbd9-d7fcf2baeefe','ffbdaa13-1334-4a76-aa22-55a81216c87a','c16cc160-9e31-4936-8eff-b4cf7ebb3bac','ORDINARIA',500.00,'2025-10-16','2025-10-16 23:17:02'),('428b50c6-77cc-4528-a2b5-94c370abc8fd','ffbdaa13-1334-4a76-aa22-55a81216c87a','44121a0c-4db3-43f2-8471-0923fe6bfb0c','ORDINARIA',53.10,'2025-10-16','2025-10-16 21:02:46'),('44fd2c17-44a9-42f0-b876-2dc63d7c800c','06b889f7-ed84-4fbe-bede-681efa43b572','2fb08e41-3536-4e3d-90b9-c86a88949fad','ORDINARIA',15.00,'2025-10-17','2025-10-17 03:43:17'),('4c5cb075-1712-4c34-8767-b1f7795f548f','ffbdaa13-1334-4a76-aa22-55a81216c87a','28a15cae-0c5d-430a-899f-c2d817083b7f','ORDINARIA',29.50,'2025-10-16','2025-10-16 23:13:58'),('8ca0110c-ef60-4ace-90bd-4409d819c7a1','06b889f7-ed84-4fbe-bede-681efa43b572','0f9109aa-9ebf-49ac-ac1b-345ca1414131','ORDINARIA',500.00,'2025-10-17','2025-10-17 13:23:55'),('8dff2bea-9e81-464b-a794-8fcd2723d8c9','06b889f7-ed84-4fbe-bede-681efa43b572','73eb9802-a2ff-4321-b3a6-51559ba32b46','ORDINARIA',500.00,'2025-10-17','2025-10-17 13:05:10'),('91262524-afb5-4f54-bff5-8cd55de5a055','06b889f7-ed84-4fbe-bede-681efa43b572','c793fbcc-3fd7-4693-b763-30112ac52e34','ORDINARIA',29.50,'2025-10-16','2025-10-16 19:17:37'),('935b7a2c-0523-48e5-bee6-3e88b12c51ec','06b889f7-ed84-4fbe-bede-681efa43b572','24699373-8607-48fa-8191-df2e387d3913','ORDINARIA',500.00,'2025-10-17','2025-10-17 03:19:11'),('a57b607e-2206-468e-b95b-7b02268c0f08','06b889f7-ed84-4fbe-bede-681efa43b572','c0077852-2bdc-4a5e-ac78-bea8b639a2eb','ORDINARIA',29.50,'2025-10-16','2025-10-16 19:15:06'),('a69f742b-a637-407f-baa4-62a3ab9d9e0b','06b889f7-ed84-4fbe-bede-681efa43b572','0c5c1220-fe0a-4790-b6ef-95896281e40b','ORDINARIA',11.80,'2025-10-17','2025-10-17 14:01:37'),('b9caae0f-8c05-4cd3-9627-9274886a2761','06b889f7-ed84-4fbe-bede-681efa43b572','7a7fc925-2674-46b4-bfc5-64724d472b1e','ORDINARIA',500.00,'2025-10-17','2025-10-17 13:23:09'),('bdf216f9-93d3-47bd-9e5e-c08a36c4d534','06b889f7-ed84-4fbe-bede-681efa43b572','6dd09e13-a454-4c78-998a-09314f99ce05','ORDINARIA',29.50,'2025-10-16','2025-10-16 19:15:31'),('c3d76482-a613-4750-be57-908be459776d','06b889f7-ed84-4fbe-bede-681efa43b572','2783e273-efaa-4538-8d6f-1eeef5c4446b','ORDINARIA',500.00,'2025-10-17','2025-10-17 12:20:42'),('c9ff4ee3-f28c-4b2c-a379-7b248eff8c72','06b889f7-ed84-4fbe-bede-681efa43b572','badc234c-5f18-4e98-8b0e-0c3249c41acf','ORDINARIA',29.50,'2025-10-17','2025-10-17 12:12:24'),('dc3cf01a-ff75-4cdb-9810-d11a44e1e9b8','ffbdaa13-1334-4a76-aa22-55a81216c87a','96b9c208-a9b5-461b-b74f-a30bb8a676ec','ORDINARIA',500.00,'2025-10-17','2025-10-17 03:49:38'),('ea5a424b-e386-47e4-b0d3-feafa54197e3','06b889f7-ed84-4fbe-bede-681efa43b572','925c6942-bdfe-461c-a760-e083f8fe7fc8','ORDINARIA',29.50,'2025-10-16','2025-10-16 19:13:06'),('eeaf0529-a3a9-4c40-bb79-d55f4a4d40e9','06b889f7-ed84-4fbe-bede-681efa43b572','7348804c-055d-4442-a1e4-c12568695f44','ORDINARIA',500.00,'2025-10-16','2025-10-16 19:30:01'),('fa39b4e2-588a-400e-b73d-bd5fb9517b73','550e8400-e29b-41d4-a716-446655440002','fa1cb279-1355-4616-9f31-ae0d964e5f25','ORDINARIA',11.80,'2025-10-17','2025-10-17 12:14:31'),('fcaa598b-05b8-4074-bacf-d8ae40f1e858','06b889f7-ed84-4fbe-bede-681efa43b572','6db139a7-ef11-41a9-a32f-5d12e43a2724','ORDINARIA',53.10,'2025-10-17','2025-10-17 03:33:18');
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
  CONSTRAINT `fk_ingreso_metodo_pago` FOREIGN KEY (`metodo_pago_id`) REFERENCES `metodo_pago` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_ingreso_tipo_documento` FOREIGN KEY (`tipo_documento_id`) REFERENCES `tipo_documento_ingreso` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ingreso`
--

LOCK TABLES `ingreso` WRITE;
/*!40000 ALTER TABLE `ingreso` DISABLE KEYS */;
INSERT INTO `ingreso` VALUES ('0c5c1220-fe0a-4790-b6ef-95896281e40b','7d18fcce-aaa2-11f0-9162-2e52115ea318','002','0000006','2025-10-17 00:00:00','hermano','06b889f7-ed84-4fbe-bede-681efa43b572','DNI','12311211',' ','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,10.00,1.80,11.80,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-17 14:01:37','2025-10-17 14:01:37'),('0f9109aa-9ebf-49ac-ac1b-345ca1414131','7d190034-aaa2-11f0-9162-2e52115ea318','001','0000002','2025-10-17 00:00:00','hermano','06b889f7-ed84-4fbe-bede-681efa43b572','DNI','12311211',' ','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,500.00,0.00,500.00,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-17 13:23:55','2025-10-17 13:23:55'),('24699373-8607-48fa-8191-df2e387d3913','7d18fcce-aaa2-11f0-9162-2e52115ea318','002','0000004','2025-10-17 00:00:00','hermano','06b889f7-ed84-4fbe-bede-681efa43b572','DNI','12311211',' ','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,500.00,0.00,500.00,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-17 03:19:11','2025-10-17 03:19:11'),('2783e273-efaa-4538-8d6f-1eeef5c4446b','7d1901c4-aaa2-11f0-9162-2e52115ea318','001','0000001','2025-10-17 00:00:00','hermano','06b889f7-ed84-4fbe-bede-681efa43b572','DNI','12311211',' ','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','USD',2.200,2.500,500.00,0.00,500.00,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-17 12:20:42','2025-10-17 12:20:42'),('28a15cae-0c5d-430a-899f-c2d817083b7f','7d18fcce-aaa2-11f0-9162-2e52115ea318','002','0000003','2025-10-16 00:00:00','hermano','ffbdaa13-1334-4a76-aa22-55a81216c87a','DNI','12121211',' ','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,25.00,4.50,29.50,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-16 23:13:58','2025-10-16 23:13:58'),('2fb08e41-3536-4e3d-90b9-c86a88949fad','29d2043b-9e9c-41c2-9104-7f5f10ec4cdf','002','0000004','2025-10-17 00:00:00','hermano','06b889f7-ed84-4fbe-bede-681efa43b572','DNI','12311211',' ','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,15.00,0.00,15.00,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-17 03:43:17','2025-10-17 03:43:17'),('44121a0c-4db3-43f2-8471-0923fe6bfb0c','7d18fcce-aaa2-11f0-9162-2e52115ea318','001','0000002','2025-10-16 00:00:00','hermano','ffbdaa13-1334-4a76-aa22-55a81216c87a','DNI','12121211',' ','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,45.00,8.10,53.10,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-16 21:02:46','2025-10-16 21:02:46'),('6db139a7-ef11-41a9-a32f-5d12e43a2724','29d2043b-9e9c-41c2-9104-7f5f10ec4cdf','002','0000003','2025-10-17 00:00:00','hermano','06b889f7-ed84-4fbe-bede-681efa43b572','DNI','12311211',' ','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,45.00,8.10,53.10,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-17 03:33:18','2025-10-17 03:33:18'),('6dd09e13-a454-4c78-998a-09314f99ce05','7d18fcce-aaa2-11f0-9162-2e52115ea318','001','0000001','2025-10-16 00:00:00','hermano','06b889f7-ed84-4fbe-bede-681efa43b572','DNI','12311211',' ','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,25.00,4.50,29.50,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-16 19:15:31','2025-10-16 19:15:31'),('7348804c-055d-4442-a1e4-c12568695f44','7d18fea4-aaa2-11f0-9162-2e52115ea318','001','0000001','2025-10-16 00:00:00','hermano','06b889f7-ed84-4fbe-bede-681efa43b572','DNI','12311211',' ','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,500.00,0.00,500.00,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-16 19:30:01','2025-10-16 19:30:01'),('73b88ed5-8cad-4be5-b7bb-494284688f42','7d1901c4-aaa2-11f0-9162-2e52115ea318','001','0000003','2025-10-17 00:00:00','hermano','06b889f7-ed84-4fbe-bede-681efa43b572','DNI','12311211',' ','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,15.00,0.00,15.00,'c<zx<z','ACTIVO',NULL,NULL,NULL,'2025-10-17 13:03:15','2025-10-17 13:03:15'),('73eb9802-a2ff-4321-b3a6-51559ba32b46','7d18fea4-aaa2-11f0-9162-2e52115ea318','001','0000003','2025-10-17 00:00:00','hermano','06b889f7-ed84-4fbe-bede-681efa43b572','DNI','12311211',' ','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','USD',3.200,3.200,500.00,0.00,500.00,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-17 13:05:10','2025-10-17 13:05:10'),('7a7fc925-2674-46b4-bfc5-64724d472b1e','7d190034-aaa2-11f0-9162-2e52115ea318','001','0000001','2025-10-17 00:00:00','hermano','06b889f7-ed84-4fbe-bede-681efa43b572','DNI','12311211',' ','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,500.00,0.00,500.00,'dsadas','ACTIVO',NULL,NULL,NULL,'2025-10-17 13:23:09','2025-10-17 13:23:09'),('925c6942-bdfe-461c-a760-e083f8fe7fc8','29d2043b-9e9c-41c2-9104-7f5f10ec4cdf','001','0000001','2025-10-16 00:00:00','hermano','06b889f7-ed84-4fbe-bede-681efa43b572','DNI','12311211',' ','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,25.00,4.50,29.50,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-16 19:13:06','2025-10-16 19:13:06'),('96b9c208-a9b5-461b-b74f-a30bb8a676ec','29d2043b-9e9c-41c2-9104-7f5f10ec4cdf','002','0000005','2025-10-17 00:00:00','hermano','ffbdaa13-1334-4a76-aa22-55a81216c87a','DNI','12121211',' ','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,500.00,0.00,500.00,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-17 03:49:38','2025-10-17 03:49:38'),('9b9e176d-9c29-452c-af5c-f4ce45c9a232','7d1901c4-aaa2-11f0-9162-2e52115ea318','001','0000002','2025-10-17 00:00:00','grupo',NULL,'DNI',NULL,'Grupo de 1 hermanos','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,10.00,1.80,11.80,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-17 12:41:18','2025-10-17 12:41:18'),('badc234c-5f18-4e98-8b0e-0c3249c41acf','7d18fea4-aaa2-11f0-9162-2e52115ea318','001','0000002','2025-10-17 00:00:00','hermano','06b889f7-ed84-4fbe-bede-681efa43b572','DNI','12311211',' ','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,25.00,4.50,29.50,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-17 12:12:24','2025-10-17 12:12:24'),('c0077852-2bdc-4a5e-ac78-bea8b639a2eb','29d2043b-9e9c-41c2-9104-7f5f10ec4cdf','001','0000001','2025-10-16 00:00:00','hermano','06b889f7-ed84-4fbe-bede-681efa43b572','DNI','12311211',' ','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,25.00,4.50,29.50,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-16 19:15:06','2025-10-16 19:15:06'),('c16cc160-9e31-4936-8eff-b4cf7ebb3bac','29d2043b-9e9c-41c2-9104-7f5f10ec4cdf','002','0000002','2025-10-16 00:00:00','hermano','ffbdaa13-1334-4a76-aa22-55a81216c87a','DNI','12121211',' ','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,500.00,0.00,500.00,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-16 23:17:02','2025-10-16 23:17:02'),('c793fbcc-3fd7-4693-b763-30112ac52e34','7d18fcce-aaa2-11f0-9162-2e52115ea318','001','0000001','2025-10-16 00:00:00','hermano','06b889f7-ed84-4fbe-bede-681efa43b572','DNI','12311211',' ','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,25.00,4.50,29.50,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-16 19:17:37','2025-10-16 19:17:37'),('fa1cb279-1355-4616-9f31-ae0d964e5f25','7d18fcce-aaa2-11f0-9162-2e52115ea318','002','0000005','2025-10-17 00:00:00','grupo',NULL,'DNI',NULL,'Grupo de 1 hermanos','18def9bc-91e2-11f0-b02c-b54d640e1a59','CONTADO','CUOTA','PEN',0.000,0.000,10.00,1.80,11.80,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-17 12:14:31','2025-10-17 12:14:31');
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
  CONSTRAINT `fk_detalle_ingreso` FOREIGN KEY (`ingreso_id`) REFERENCES `ingreso` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ingreso_detalle`
--

LOCK TABLES `ingreso_detalle` WRITE;
/*!40000 ALTER TABLE `ingreso_detalle` DISABLE KEYS */;
INSERT INTO `ingreso_detalle` VALUES ('053eaa69-c00a-422d-93d3-36719a260c07','6dd09e13-a454-4c78-998a-09314f99ce05','29a2fa96-023d-41e6-a18e-be7220ccb9d6','Cert. Habilitación',1,25.00,0.00,25.00,NULL,'2025-10-16 19:15:31'),('0dc15c79-8c42-4dd7-ab59-e75d2f91a763','c0077852-2bdc-4a5e-ac78-bea8b639a2eb','29a2fa96-023d-41e6-a18e-be7220ccb9d6','Cert. Habilitación',1,25.00,0.00,25.00,NULL,'2025-10-16 19:15:06'),('15a5061b-5a75-4754-bc5e-2da72c21ebf3','badc234c-5f18-4e98-8b0e-0c3249c41acf','29a2fa96-023d-41e6-a18e-be7220ccb9d6','Cert. Habilitación',1,25.00,0.00,25.00,NULL,'2025-10-17 12:12:24'),('3a4f9355-c1c1-490b-9a44-3f1defd0990b','c793fbcc-3fd7-4693-b763-30112ac52e34','29a2fa96-023d-41e6-a18e-be7220ccb9d6','Cert. Habilitación',1,25.00,0.00,25.00,NULL,'2025-10-16 19:17:37'),('3fe7d550-04f2-46ad-a622-9dc009e9d82e','6db139a7-ef11-41a9-a32f-5d12e43a2724','7623a865-cfe4-41d2-9639-2077483a537d','Cambio de Diploma',1,45.00,0.00,45.00,NULL,'2025-10-17 03:33:18'),('401196ee-ca59-49b5-8659-176dd38688a2','2783e273-efaa-4538-8d6f-1eeef5c4446b','426f2f03-be2d-4fca-a4e9-4f37e1a631a7','Colegiatura',1,500.00,0.00,500.00,NULL,'2025-10-17 12:20:42'),('4343ce4a-d96d-478f-994f-6e12cd9cba02','7348804c-055d-4442-a1e4-c12568695f44','426f2f03-be2d-4fca-a4e9-4f37e1a631a7','Colegiatura',1,500.00,0.00,500.00,NULL,'2025-10-16 19:30:01'),('451604b8-af50-45d0-9665-f94837fa57a4','28a15cae-0c5d-430a-899f-c2d817083b7f','29a2fa96-023d-41e6-a18e-be7220ccb9d6','Cert. Habilitación',1,25.00,0.00,25.00,NULL,'2025-10-16 23:13:58'),('794fbcbc-dcb7-4204-9ee0-b6df303e51ac','73b88ed5-8cad-4be5-b7bb-494284688f42','01cf6271-b1d4-4cac-90bc-b872ce32990d','Cuotas Ordinarias',1,15.00,0.00,15.00,NULL,'2025-10-17 13:03:15'),('87274dcd-a464-464e-a576-bc4a06f06ff5','96b9c208-a9b5-461b-b74f-a30bb8a676ec','426f2f03-be2d-4fca-a4e9-4f37e1a631a7','Colegiatura',1,500.00,0.00,500.00,NULL,'2025-10-17 03:49:38'),('9c98c1f4-a433-4153-801f-15442a4c094b','2fb08e41-3536-4e3d-90b9-c86a88949fad','01cf6271-b1d4-4cac-90bc-b872ce32990d','Cuotas Ordinarias',1,15.00,0.00,15.00,NULL,'2025-10-17 03:43:17'),('a2348fa8-afe7-4874-ab97-655421db7ee2','0f9109aa-9ebf-49ac-ac1b-345ca1414131','426f2f03-be2d-4fca-a4e9-4f37e1a631a7','Colegiatura',1,500.00,0.00,500.00,NULL,'2025-10-17 13:23:55'),('be3103ce-5657-4c8c-90f9-3a68101b0c1a','44121a0c-4db3-43f2-8471-0923fe6bfb0c','7623a865-cfe4-41d2-9639-2077483a537d','Cambio de Diploma',1,45.00,0.00,45.00,NULL,'2025-10-16 21:02:46'),('bfba2297-a2e7-491f-b815-982975381bd7','24699373-8607-48fa-8191-df2e387d3913','426f2f03-be2d-4fca-a4e9-4f37e1a631a7','Colegiatura',1,500.00,0.00,500.00,NULL,'2025-10-17 03:19:11'),('cccc8a6d-d110-42e2-8f68-488ca0b49955','7a7fc925-2674-46b4-bfc5-64724d472b1e','426f2f03-be2d-4fca-a4e9-4f37e1a631a7','Colegiatura',1,500.00,0.00,500.00,NULL,'2025-10-17 13:23:09'),('dfca1613-9711-4476-9253-080ecfb80dc8','925c6942-bdfe-461c-a760-e083f8fe7fc8','29a2fa96-023d-41e6-a18e-be7220ccb9d6','Cert. Habilitación',1,25.00,0.00,25.00,NULL,'2025-10-16 19:13:06'),('e79b24a7-d989-451e-8cb7-1209dc0100ce','0c5c1220-fe0a-4790-b6ef-95896281e40b','6e123124-32f2-4bc7-877c-bc87ea8ac1f6','Const. Colegiatura',1,10.00,0.00,10.00,NULL,'2025-10-17 14:01:37'),('ea01b2e9-e6a6-43ba-b3d7-871c681e7eb7','c16cc160-9e31-4936-8eff-b4cf7ebb3bac','426f2f03-be2d-4fca-a4e9-4f37e1a631a7','Colegiatura',1,500.00,0.00,500.00,NULL,'2025-10-16 23:17:02'),('ebcb8641-4c03-4811-9270-18fc84b8c560','73eb9802-a2ff-4321-b3a6-51559ba32b46','426f2f03-be2d-4fca-a4e9-4f37e1a631a7','Colegiatura',1,500.00,0.00,500.00,NULL,'2025-10-17 13:05:10'),('eedc6f26-1a5b-45d5-a807-60cadb78bd9b','9b9e176d-9c29-452c-af5c-f4ce45c9a232','6e123124-32f2-4bc7-877c-bc87ea8ac1f6','Const. Colegiatura',1,10.00,0.00,10.00,NULL,'2025-10-17 12:41:18'),('f08599a4-6803-4579-bfa9-8059d6411efe','fa1cb279-1355-4616-9f31-ae0d964e5f25','6e123124-32f2-4bc7-877c-bc87ea8ac1f6','Const. Colegiatura',1,10.00,0.00,10.00,NULL,'2025-10-17 12:14:31');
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
INSERT INTO `inventario` VALUES ('44df265a-9c90-11f0-ab8b-61762f892312','PROD001','Laptop HP','Laptop HP Pavilion 15',NULL,'44dbfcb4-9c90-11f0-ab8b-61762f892312',NULL,NULL,5.00,50.00,25.00,2500.00,NULL,'ACTIVO','2025-09-28 17:26:29','2025-09-28 17:26:29'),('44df5d28-9c90-11f0-ab8b-61762f892312','PROD002','Mouse Inalámbrico','Mouse inalámbrico Logitech',NULL,'44dbfcb4-9c90-11f0-ab8b-61762f892312',NULL,NULL,10.00,100.00,45.00,35.00,NULL,'ACTIVO','2025-09-28 17:26:29','2025-09-28 17:26:29'),('44df5ec2-9c90-11f0-ab8b-61762f892312','PROD003','Camisa Polo','Camisa polo de algodón',NULL,'44dd240e-9c90-11f0-ab8b-61762f892312',NULL,NULL,20.00,200.00,150.00,45.00,NULL,'ACTIVO','2025-09-28 17:26:29','2025-09-28 17:26:29'),('9e83c129-90f0-41ad-ab85-bf2d8d0d6f6f','TEST002','Producto de Prueba 2','Descripción de prueba',NULL,NULL,NULL,NULL,5.00,100.00,50.00,25.50,NULL,'ACTIVO','2025-09-28 21:55:34','2025-09-28 21:55:34'),('ca943ce6-9c85-11f0-ab8b-61762f892312','INV001','Smartphone Samsung','Smartphone modelo Galaxy','c6c5ea84-9c7a-11f0-ab8b-61762f892312','171c85e6-9c7c-11f0-ab8b-61762f892312','834bb12a-9c80-11f0-ab8b-61762f892312',NULL,10.00,100.00,50.00,500.00,'Producto en buen estado','ACTIVO','2025-09-28 16:11:29','2025-09-28 16:11:29'),('ca957520-9c85-11f0-ab8b-61762f892312','INV002','Martillo','Martillo de acero para construcción','c6c6b234-9c7a-11f0-ab8b-61762f892312','171cf170-9c7c-11f0-ab8b-61762f892312','834c9c34-9c80-11f0-ab8b-61762f892312',NULL,5.00,30.00,15.00,20.00,'Herramienta de calidad','INACTIVO','2025-09-28 16:11:29','2025-09-28 16:11:29');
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
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_inventario` (`inventario_id`),
  KEY `idx_tipo_movimiento` (`tipo_movimiento_id`),
  KEY `idx_fecha` (`fecha_movimiento`),
  KEY `idx_usuario` (`usuario_id`),
  CONSTRAINT `inventario_movimientos_ibfk_1` FOREIGN KEY (`inventario_id`) REFERENCES `inventario` (`id`) ON DELETE CASCADE,
  CONSTRAINT `inventario_movimientos_ibfk_2` FOREIGN KEY (`tipo_movimiento_id`) REFERENCES `inventario_tipos_movimiento` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventario_movimientos`
--

LOCK TABLES `inventario_movimientos` WRITE;
/*!40000 ALTER TABLE `inventario_movimientos` DISABLE KEYS */;
INSERT INTO `inventario_movimientos` (`id`, `inventario_id`, `tipo_movimiento_id`, `cantidad`, `precio_unitario`, `stock_anterior`, `stock_nuevo`, `motivo`, `documento_referencia`, `usuario_id`, `fecha_movimiento`, `created_at`) VALUES ('738e4178-9c8d-11f0-ab8b-61762f892312','ca943ce6-9c85-11f0-ab8b-61762f892312','aae8a6dc-9c7d-11f0-ab8b-61762f892312',20.00,500.00,50.00,70.00,'Ingreso de stock','FAC12345','738e7012-9c8d-11f0-ab8b-61762f892312','2025-09-28 17:06:19','2025-09-28 17:06:19'),('738eb7f2-9c8d-11f0-ab8b-61762f892312','ca957520-9c85-11f0-ab8b-61762f892312','aae9f078-9c7d-11f0-ab8b-61762f892312',10.00,20.00,15.00,5.00,'Salida por venta','VTA67890','738ebdb0-9c8d-11f0-ab8b-61762f892312','2025-09-28 17:06:19','2025-09-28 17:06:19');
/*!40000 ALTER TABLE `inventario_movimientos` ENABLE KEYS */;
UNLOCK TABLES;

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
INSERT INTO `pago_egreso` VALUES ('paaa-1111-aaaa-1111-aaaa1111aaaa','aaaa1111-aaaa-1111-aaaa-111111111111','2025-09-02',5900.00,'PEN','Transferencia Bancaria'),('pbbb-2222-bbbb-2222-bbbb2222bbbb','bbbb2222-bbbb-2222-bbbb-222222222222','2025-09-06',944.00,'PEN','Efectivo'),('pccc-3333-cccc-3333-cccc3333cccc','cccc3333-cccc-3333-cccc-333333333333','2025-09-11',1416.00,'USD','Tarjeta de Crédito');
/*!40000 ALTER TABLE `pago_egreso` ENABLE KEYS */;
UNLOCK TABLES;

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
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES ('550e8400-e29b-41d4-a716-446655440001','admin','{\"user\": true, \"admin\": true, \"moderator\": true}','2025-08-30 20:46:49'),('550e8400-e29b-41d4-a716-446655440002','moderator','{\"user\": true, \"moderator\": true}','2025-08-30 20:46:49'),('550e8400-e29b-41d4-a716-446655440003','user','{\"user\": true}','2025-08-30 20:46:49');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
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
INSERT INTO `tipo_documento_ingreso` VALUES ('29d2043b-9e9c-41c2-9104-7f5f10ec4cdf','GOKU','Boleta solo para GOKU','dsadsada',1,'2025-10-16 10:25:22','2025-10-16 10:25:22'),('7d18fcce-aaa2-11f0-9162-2e52115ea318','FAC','Factura','Factura electrónica',1,'2025-10-16 10:12:10','2025-10-16 10:12:10'),('7d18fea4-aaa2-11f0-9162-2e52115ea318','TIC','Ticket','Ticket de caja',1,'2025-10-16 10:12:10','2025-10-16 10:12:10'),('7d190034-aaa2-11f0-9162-2e52115ea318','DON','Donación','Comprobante de donación',1,'2025-10-16 10:12:10','2025-10-16 10:12:10'),('7d1901c4-aaa2-11f0-9162-2e52115ea318','CUO','Cuota','Recibo de cuota mensual',1,'2025-10-16 10:12:10','2025-10-16 10:12:10'),('7d19034a-aaa2-11f0-9162-2e52115ea318','APO','Aporte','Comprobante de aporte',1,'2025-10-16 10:12:10','2025-10-16 10:12:10');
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
INSERT INTO `user_sessions` VALUES ('7adc0153-96c1-4d48-bcfe-c8b66c4ab59e','1295a33f-1b98-4990-be28-59898ce3c7d6','$2a$10$UbGC2kSGaKFFSvV0aY9BRu8SN6JnC5RWzOSN0rU7BSSiOATlLJLki','2025-10-17 01:56:36',0,'2025-10-16 01:56:36','127.0.0.1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36'),('d2750a1d-4201-46f1-9d30-a6588e631e91','1295a33f-1b98-4990-be28-59898ce3c7d6','$2a$10$.TvtS03wIJlk5um0oqXX8.FpskwY/zuN1S2xya4FmedNwEXEKNNVi','2025-10-17 15:17:09',0,'2025-10-16 15:17:08','127.0.0.1','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36');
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
  `role_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`),
  KEY `idx_username` (`username`),
  KEY `idx_email` (`email`),
  KEY `idx_role_id` (`role_id`),
  CONSTRAINT `users_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES ('0142f3e0-1ec8-4092-af52-1e8e45b781fd','brimar','brimar@roomstudio.pe','$2a$12$bETEEIUJcMtM3j0QxIyUCeZfEzg74J0V3zNfL/qg7IUNvNrR91RF.','Brisa Corrales',NULL,1,0,'550e8400-e29b-41d4-a716-446655440003','2025-09-03 14:44:07','2025-09-12 14:13:23'),('1295a33f-1b98-4990-be28-59898ce3c7d6','aticona','aticona@roomstudio.pe','$2b$12$fUt6azQchgDN6DwPyLU0aOBv7omZcBJCCH78wXZeyDhkB4V4YSCZW','Arturo Ticona Apaco','/uploads/avatars/avatar_1295a33f-1b98-4990-be28-59898ce3c7d6_7ba63f78-8c26-4d9e-9dce-cd4f2f500235.webp',1,1,'550e8400-e29b-41d4-a716-446655440002','2025-08-30 21:17:06','2025-09-04 04:22:30'),('b10ac315-f8b7-48c9-b00c-26bb82324a1f','test','test@test.com','$2b$12$BGWisfKIooz3b/Z3yWbNJe2wyZB5Oazr0SMLcYjwv8hRAr/nwhDva','Usuario de Prueba',NULL,1,0,'550e8400-e29b-41d4-a716-446655440003','2025-08-30 21:33:04','2025-08-30 21:33:04'),('cad89434-2b10-4d53-b7a5-81b666c656a8','kvilca','kvilca@roomstudio.pe','$2b$12$.Usj7MbmgVuM6ZPOTrf/zOx4ZP9/.Xw.4CSMCfoZbfYHMBnCmE7E6','Karina Vilca',NULL,1,0,'550e8400-e29b-41d4-a716-446655440003','2025-08-30 21:19:28','2025-08-30 21:19:28');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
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
INSERT INTO `venta` VALUES ('0249b643-c265-4440-a157-e0be119d01ed','727f7799-cb28-4cbf-9858-ee4d843f60e5','1','PENDIENTE','NO','b022','543','03','PEN','b022-543',38.14,0.00,6.86,'2025-09-30','CREDITO',45.00,0.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'NO',0.00,NULL,NULL,NULL,NULL,NULL,'ACTIVO',NULL,NULL,NULL,'2025-09-30 18:28:18','2025-09-30 18:28:18',NULL,NULL,NULL),('0559ce83-cacf-452c-a5a8-1f8b5cbd871d','ab5a90a6-d6d5-47f8-8923-646b61003c14','1','PENDIENTE','NO','b053','523','03','PEN','b053-523',38.14,0.00,6.86,'2025-10-01','CONTADO',45.00,0.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0.00,NULL,NULL,NULL,NULL,NULL,'ACTIVO',NULL,NULL,NULL,'2025-09-30 19:17:33','2025-09-30 19:17:33',NULL,'Pago Efectivo','1'),('05a8baa4-57a4-47d8-a2ce-e0fc76397adc','215e4136-7acb-443d-bce5-98a517b27a56','1','PENDIENTE','NO','b002','12','03','PEN',NULL,250.00,0.00,45.00,'2025-09-16','1',295.00,0.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'SI',0.00,NULL,NULL,NULL,NULL,NULL,'ACTIVO',NULL,NULL,NULL,'2025-09-15 19:07:08','2025-09-15 19:07:08',NULL,NULL,NULL),('19c5f4a6-afd4-4cc9-889c-294a3496d703','727f7799-cb28-4cbf-9858-ee4d843f60e5','1','PENDIENTE','NO','b654','123','03','PEN','b654-123',25.42,0.00,4.58,'2025-10-01','CONTADO',30.00,0.00,NULL,NULL,NULL,NULL,1.00,NULL,NULL,'30',0.00,NULL,NULL,NULL,NULL,NULL,'ACTIVO',NULL,NULL,NULL,'2025-09-30 19:53:02','2025-09-30 19:53:02',NULL,'Pago Efectivo','1'),('19cea420-3dbf-4daa-b31e-9ca4320eb3df','d7aa1762-a98f-44ca-a9c5-50623a255413','1','PENDIENTE','NO','b022','324','03','PEN','b022-324',38.14,0.00,6.86,'2025-10-01','CONTADO',45.00,0.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0.00,NULL,NULL,NULL,NULL,NULL,'ACTIVO',NULL,NULL,NULL,'2025-09-30 19:07:07','2025-09-30 19:07:07',NULL,NULL,NULL),('1a2b3c4d-5e6f-4a7b-8c9d-0e1f2a3b4c5d','a1b2c3d4-e5f6-4a7b-8c9d-0e1f2a3b4c5d','00000000-0000-0000-0000-000000000000','PAGADO','NO','B001','00000007','03','PEN',NULL,25.00,15.00,4.50,'2025-09-15','CONTADO',44.50,0.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0.00,NULL,NULL,NULL,NULL,NULL,'COMPLETADO',NULL,NULL,NULL,'2025-09-16 12:00:00',NULL,NULL,NULL,NULL),('23714d0b-8c85-4492-a2a9-6c6e5f8b312e','b331a6fd-a3f6-4cbb-bedf-cf0e867a953b','00000000-0000-0000-0000-000000000000','PAGADO','NO','B001','00000004','03','PEN',NULL,25.00,0.00,4.50,'2025-09-13','CONTADO',29.50,0.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0.00,NULL,NULL,NULL,NULL,NULL,'COMPLETADO',NULL,NULL,NULL,'2025-09-16 11:00:00',NULL,NULL,NULL,NULL),('2745c10d-85ce-42ba-80a9-538f9922dda6','836571fe-b447-4c12-8393-90dc3079e0ba','00000000-0000-0000-0000-000000000000','PAGADO','NO','F001','00000002','01','PEN',NULL,50.00,150.00,9.00,'2025-09-16','CONTADO',209.00,0.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0.00,NULL,NULL,NULL,NULL,NULL,'COMPLETADO',NULL,NULL,NULL,'2025-09-16 11:00:00',NULL,'1e5e0e1e-4c7d-4b9d-8304-e063ca95be8d',NULL,NULL),('28197716-e4f5-484e-9863-88ced019bff4','727f7799-cb28-4cbf-9858-ee4d843f60e5','1','PENDIENTE','NO','b022','43','03','PEN','b022-43',12.71,0.00,2.29,'2025-09-30','CREDITO',15.00,0.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'NO',0.00,NULL,NULL,NULL,NULL,NULL,'ACTIVO',NULL,NULL,NULL,'2025-09-30 18:25:16','2025-09-30 18:25:16',NULL,NULL,NULL),('2b3c4d5e-6f7a-4b8c-9d0e-1f2a3b4c5d6e','b2c3d4e5-f6a7-4b8c-9d0e-1f2a3b4c5d6e','00000000-0000-0000-0000-000000000000','PAGADO','NO','B001','00000008','03','PEN',NULL,0.00,500.00,0.00,'2025-09-14','CONTADO',500.00,0.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0.00,NULL,NULL,NULL,NULL,NULL,'COMPLETADO',NULL,NULL,NULL,'2025-09-16 12:00:00',NULL,NULL,NULL,NULL),('359398bd-952c-42a6-b1aa-441ab3a01143','676e31f5-59e3-4e9b-8742-15300c56ecc6','00000000-0000-0000-0000-000000000000','PAGADO','NO','B001','00000006','03','PEN',NULL,10.00,15.00,1.80,'2025-09-06','CONTADO',26.80,0.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0.00,NULL,NULL,NULL,NULL,NULL,'COMPLETADO',NULL,NULL,NULL,'2025-09-16 11:00:00',NULL,NULL,NULL,NULL),('3988e0cd-68ba-4503-94bc-fa1338f6739c','727f7799-cb28-4cbf-9858-ee4d843f60e5','1','PENDIENTE','NO','asd','1231','03','PEN','asd-1231',423.73,0.00,76.27,'2025-10-16','CONTADO',500.00,0.00,NULL,NULL,NULL,NULL,1.00,NULL,NULL,'500',0.00,NULL,NULL,NULL,NULL,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-16 10:45:30','2025-10-16 10:45:30',NULL,'Pago Efectivo','1'),('3afcdba8-413c-4663-ad96-d0ab76b298b1','b1635a12-c71b-47ad-9d86-6d47bbe42bbd','1','PENDIENTE','NO','F001','0003','BOLETA','PEN',NULL,60.00,0.00,10.80,'2025-09-15','1',70.80,0.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'SI',0.00,NULL,NULL,NULL,NULL,NULL,'ACTIVO',NULL,NULL,NULL,'2025-09-15 18:54:46','2025-09-15 18:54:46',NULL,NULL,NULL),('3c4d5e6f-7a8b-4c9d-0e1f-2a3b4c5d6e7f','c3d4e5f6-a7b8-4c9d-0e1f-2a3b4c5d6e7f','00000000-0000-0000-0000-000000000000','PAGADO','NO','B001','00000009','03','PEN',NULL,150.00,0.00,27.00,'2025-09-13','CONTADO',177.00,0.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0.00,NULL,NULL,NULL,NULL,NULL,'COMPLETADO',NULL,NULL,NULL,'2025-09-16 12:00:00',NULL,NULL,NULL,NULL),('4d5e6f7a-8b9c-4d0e-1f2a-3b4c5d6e7f8a','d4e5f6a7-b8c9-4d0e-1f2a-3b4c5d6e7f8a','00000000-0000-0000-0000-000000000000','PAGADO','NO','B001','00000010','03','PEN',NULL,0.00,15.00,0.00,'2025-09-12','CONTADO',15.00,0.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0.00,NULL,NULL,NULL,NULL,NULL,'COMPLETADO',NULL,NULL,NULL,'2025-09-16 12:00:00',NULL,NULL,NULL,NULL),('54f09bb5-ffa3-4c72-abce-5d3a763f8539','727f7799-cb28-4cbf-9858-ee4d843f60e5','1','PENDIENTE','NO','b004','134','03','USD','b004-134',29.66,0.00,5.34,'2025-10-01','CONTADO',35.00,0.00,NULL,NULL,NULL,NULL,3.50,NULL,NULL,NULL,0.00,NULL,NULL,NULL,NULL,NULL,'ACTIVO',NULL,NULL,NULL,'2025-09-30 19:47:33','2025-09-30 19:47:33',NULL,'Pago Efectivo','1'),('550175c4-1748-40a0-ac14-02ffa8c5ab91','b1b9bdb7-3ca2-44a8-a4ab-e5fc85c95d4a','1','PENDIENTE','NO','b023','879','03','PEN','b023-879',59.32,0.00,10.68,'2025-10-10','CONTADO',70.00,0.00,NULL,NULL,NULL,NULL,1.00,NULL,NULL,'70',0.00,NULL,NULL,NULL,NULL,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-10 13:57:25','2025-10-10 13:57:25',NULL,'Pago Efectivo','1'),('5e6f7a8b-9c0d-4e1f-2a3b-4c5d6e7f8a9b','e5f6a7b8-c9d0-4e1f-2a3b-4c5d6e7f8a9b','00000000-0000-0000-0000-000000000000','PAGADO','NO','F001','00000007','01','PEN',NULL,250.00,0.00,45.00,'2025-09-11','CONTADO',295.00,0.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0.00,NULL,NULL,NULL,NULL,NULL,'COMPLETADO',NULL,NULL,NULL,'2025-09-16 12:00:00',NULL,NULL,NULL,NULL),('5f987f6b-4382-4719-be36-aca9b1cd08f4','0b09b91e-a164-43fe-9451-2c504cdc161b','00000000-0000-0000-0000-000000000000','PAGADO','NO','F001','00000006','01','PEN',NULL,500.00,0.00,90.00,'2025-09-05','CONTADO',590.00,0.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0.00,NULL,NULL,NULL,NULL,NULL,'COMPLETADO',NULL,NULL,NULL,'2025-09-16 11:00:00',NULL,NULL,NULL,NULL),('6f7a8b9c-0d1e-4f2a-3b4c-5d6e7f8a9b0c','f6a7b8c9-d0e1-4f2a-3b4c-5d6e7f8a9b0c','00000000-0000-0000-0000-000000000000','PAGADO','NO','F001','00000008','01','PEN',NULL,50.00,15.00,9.00,'2025-09-10','CONTADO',74.00,0.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0.00,NULL,NULL,NULL,NULL,NULL,'COMPLETADO',NULL,NULL,NULL,'2025-09-16 12:00:00',NULL,'6771bf7b-53ce-4f4b-abf7-e514ea2f40fb',NULL,NULL),('78205ac1-48d6-415a-9e1b-5413a2a6df70','ab5a90a6-d6d5-47f8-8923-646b61003c14','1','PENDIENTE','NO','b012','539','03','PEN','b012-539',38.14,0.00,6.86,'2025-10-01','CONTADO',45.00,0.00,NULL,NULL,NULL,NULL,1.00,NULL,NULL,'45',0.00,NULL,NULL,NULL,NULL,NULL,'ACTIVO',NULL,NULL,NULL,'2025-09-30 21:24:52','2025-09-30 21:24:52',NULL,'Pago Efectivo','1'),('7a8b9c0d-1e2f-4a3b-5c6d-7e8f9a0b1c2d','a7b8c9d0-e1f2-4a3b-5c6d-7e8f9a0b1c2d','00000000-0000-0000-0000-000000000000','PAGADO','NO','F001','00000009','01','PEN',NULL,500.00,0.00,90.00,'2025-09-09','CONTADO',590.00,0.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0.00,NULL,NULL,NULL,NULL,NULL,'COMPLETADO',NULL,NULL,NULL,'2025-09-16 12:00:00',NULL,'428105db-3d2b-49fd-ae13-b50e4b20cd92',NULL,NULL),('7d82593d-5251-49c9-8060-4e21d6de54fa','8d12f6c2-3b9d-4a2e-94de-7b5c9e2d12f4','1','PENDIENTE','NO','f002','12','01','PEN','f002-12',180.00,0.00,32.40,'2025-09-16','1',212.40,0.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'NO',0.00,NULL,NULL,NULL,NULL,NULL,'ACTIVO',NULL,NULL,NULL,'2025-09-15 19:24:30','2025-09-15 19:24:30',NULL,NULL,NULL),('807b77ba-c8d1-42c8-85ac-a198af11ef49','2741e0c0-3a8d-4a15-8a88-a3cf2a1aec38','00000000-0000-0000-0000-000000000000','PAGADO','NO','F001','00000004','01','PEN',NULL,45.00,15.00,8.10,'2025-09-08','CONTADO',68.10,0.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0.00,NULL,NULL,NULL,NULL,NULL,'COMPLETADO',NULL,NULL,NULL,'2025-09-16 11:00:00',NULL,NULL,NULL,NULL),('8b9c0d1e-2f3a-4b5c-6d7e-8f9a0b1c2d3e','b8c9d0e1-f2a3-4b5c-6d7e-8f9a0b1c2d3e','00000000-0000-0000-0000-000000000000','PAGADO','NO','F001','00000010','01','PEN',NULL,25.00,0.00,4.50,'2025-09-08','CONTADO',29.50,0.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0.00,NULL,NULL,NULL,NULL,NULL,'COMPLETADO',NULL,NULL,NULL,'2025-09-16 12:00:00',NULL,NULL,NULL,NULL),('8bcc326a-75d7-4002-bfe0-20c96d258936','0b09b91e-a164-43fe-9451-2c504cdc161b','00000000-0000-0000-0000-000000000000','PAGADO','NO','F001','00000001','01','PEN',NULL,250.00,0.00,45.00,'2025-09-15','CONTADO',295.00,0.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0.00,NULL,NULL,NULL,NULL,NULL,'COMPLETADO',NULL,NULL,NULL,'2025-09-16 11:00:00',NULL,NULL,NULL,NULL),('a07f818c-c6b0-48f2-8c54-aa300d8bd90c','727f7799-cb28-4cbf-9858-ee4d843f60e5','1','PENDIENTE','NO','BV','001','03','USD','BV-001',38.14,0.00,6.86,'2025-10-16','CONTADO',45.00,0.00,NULL,NULL,NULL,NULL,3.75,NULL,NULL,'45',0.00,NULL,NULL,NULL,NULL,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-16 05:46:05','2025-10-16 05:46:05',NULL,'Pago Efectivo','1'),('bae8b3b3-7f86-47fd-bc9c-7c4686e05280','bb91f2b7-b868-472e-9ab3-3a89a865eff8','00000000-0000-0000-0000-000000000000','PAGADO','NO','F001','00000003','01','PEN',NULL,0.00,500.00,0.00,'2025-09-09','CONTADO',500.00,0.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0.00,NULL,NULL,NULL,NULL,NULL,'COMPLETADO',NULL,NULL,NULL,'2025-09-16 11:00:00',NULL,'215e4136-7acb-443d-bce5-98a517b27a56',NULL,NULL),('bd0ba9e6-5da6-4030-b456-11cb8dd48a77','9f7e052d-26a3-4cf0-a294-f8f610c84ba0','1','PENDIENTE','NO','F001','00000001','BOLETA','PEN',NULL,75.00,0.00,13.50,'2025-09-15','1',88.50,0.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'SI',0.00,NULL,NULL,NULL,NULL,NULL,'ACTIVO',NULL,NULL,NULL,'2025-09-15 18:22:46','2025-09-15 18:22:46',NULL,NULL,NULL),('bd728a1c-af9d-47ff-a7c6-3d44a1c39f2b','740d99f6-4316-4c0c-892b-64735384de90','00000000-0000-0000-0000-000000000000','PAGADO','NO','B001','00000002','03','PEN',NULL,15.00,15.00,0.00,'2025-09-11','CONTADO',15.00,0.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0.00,NULL,NULL,NULL,NULL,NULL,'COMPLETADO',NULL,NULL,NULL,'2025-09-16 11:00:00',NULL,NULL,NULL,NULL),('bdc28f2b-a488-4913-aea1-ba0a78d7a1f5','765372c2-40e1-4dd0-8669-b090b86f2f4b','00000000-0000-0000-0000-000000000000','PAGADO','NO','B001','00000005','03','PEN',NULL,0.00,150.00,0.00,'2025-09-14','CONTADO',150.00,0.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0.00,NULL,NULL,NULL,NULL,NULL,'COMPLETADO',NULL,NULL,NULL,'2025-09-16 11:00:00',NULL,NULL,NULL,NULL),('be393be0-c4f1-409e-8469-f321b59d3300','676e31f5-59e3-4e9b-8742-15300c56ecc6','00000000-0000-0000-0000-000000000000','PAGADO','NO','B001','00000001','03','PEN',NULL,0.00,500.00,0.00,'2025-09-10','CONTADO',500.00,0.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0.00,NULL,NULL,NULL,NULL,NULL,'COMPLETADO',NULL,NULL,NULL,'2025-09-16 11:00:00',NULL,NULL,NULL,NULL),('cabccf52-3301-4af6-b3a5-5a92ff75dcd7','8ff818f5-9843-4471-8a82-07e8540baa0b','00000000-0000-0000-0000-000000000000','PAGADO','NO','B001','00000003','03','PEN',NULL,35.00,0.00,6.30,'2025-09-12','CONTADO',41.30,0.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0.00,NULL,NULL,NULL,NULL,NULL,'COMPLETADO',NULL,NULL,NULL,'2025-09-16 11:00:00',NULL,NULL,NULL,NULL),('ce389675-f4e3-480e-946c-16842160f3ce','72e3def8-7dbf-4ecf-9eb5-18ef557fc3f1','00000000-0000-0000-0000-000000000000','PAGADO','NO','F001','00000005','01','PEN',NULL,25.00,0.00,4.50,'2025-09-07','CONTADO',29.50,0.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0.00,NULL,NULL,NULL,NULL,NULL,'COMPLETADO',NULL,NULL,NULL,'2025-09-16 11:00:00',NULL,'240d7b1b-992d-4163-8509-070ef7a32ca9',NULL,NULL),('d9e91b5e-7ba6-4be4-957b-afb52130aaa4','ab5a90a6-d6d5-47f8-8923-646b61003c14','1','PENDIENTE','NO','F001','00000002','BOLETA','PEN',NULL,45.00,0.00,8.10,'2025-09-15','1',53.10,0.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'SI',0.00,NULL,NULL,NULL,NULL,NULL,'ACTIVO',NULL,NULL,NULL,'2025-09-15 18:38:29','2025-09-15 18:38:29',NULL,NULL,NULL),('fa34eebb-aaa4-4090-a872-01f43149cebd','8d12f6c2-3b9d-4a2e-94de-7b5c9e2d12f4','1','PENDIENTE','NO','f001','123','01','PEN','f001-123',127.12,0.00,22.88,'2025-10-10','CONTADO',150.00,0.00,NULL,NULL,NULL,NULL,1.00,NULL,NULL,'150',0.00,NULL,NULL,NULL,NULL,NULL,'ACTIVO',NULL,NULL,NULL,'2025-10-10 13:04:01','2025-10-10 13:04:01',NULL,'Pago Efectivo','1');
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
INSERT INTO `venta_detalle` VALUES ('01638809-8751-4dae-8e0c-e807e9b2587e','359398bd-952c-42a6-b1aa-441ab3a01143','UND',1,10.00,'OTRO',1.80,10.00,0.00,11.80,NULL,'Const. Colegiatura','090002',NULL,'2025-09-16 11:00:00',NULL),('0bad2adf-6203-4ee9-8db7-b35fb78b8ef5','19c5f4a6-afd4-4cc9-889c-294a3496d703','UND',2,15.00,'GRAVADO',4.58,25.42,0.00,30.00,NULL,'Cuotas Ordinarias','02',NULL,'2025-09-30 19:53:02','2025-09-30 19:53:02'),('0d1e2f3a-4b5c-4d6e-7f8a-9b0c1d2e3f4a','1a2b3c4d-5e6f-4a7b-8c9d-0e1f2a3b4c5d','UND',1,15.00,'CUOTA',0.00,15.00,0.00,15.00,NULL,'Cuotas Ordinarias','02',NULL,'2025-09-16 12:00:00',NULL),('0d8faabf-44a8-4875-be4e-f3e1cbf716db','bd728a1c-af9d-47ff-a7c6-3d44a1c39f2b','UND',1,15.00,'CUOTA',0.00,15.00,0.00,15.00,NULL,'Cuotas Ordinarias','02',NULL,'2025-09-16 11:00:00',NULL),('121e8f16-848d-473e-b6ef-8968b9fac198','3988e0cd-68ba-4503-94bc-fa1338f6739c','UND',1,500.00,'GRAVADO',76.27,423.73,0.00,500.00,NULL,'Colegiatura','03',NULL,'2025-10-16 10:45:30','2025-10-16 10:45:30'),('17124904-6227-4a12-9ca0-94f45ae54642','0559ce83-cacf-452c-a5a8-1f8b5cbd871d','UND',3,15.00,'GRAVADO',6.86,38.14,0.00,45.00,NULL,'Cuotas Ordinarias','02',NULL,'2025-09-30 19:17:33','2025-09-30 19:17:33'),('1b818de1-0eb5-43db-8bd2-40b26cebd0c0','550175c4-1748-40a0-ac14-02ffa8c5ab91','UND',2,35.00,'GRAVADO',10.68,59.32,0.00,70.00,NULL,'Solapero','090007',NULL,'2025-10-10 13:57:25','2025-10-10 13:57:25'),('1e2f3a4b-5c6d-4e7f-8a9b-0c1d2e3f4a5b','2b3c4d5e-6f7a-4b8c-9d0e-1f2a3b4c5d6e','UND',1,500.00,'OTRO',0.00,500.00,0.00,500.00,NULL,'Colegiatura','03',NULL,'2025-09-16 12:00:00',NULL),('2361b91e-7c06-44a4-8656-8859fa34ea1c','19cea420-3dbf-4daa-b31e-9ca4320eb3df','UND',3,15.00,'GRAVADO',6.86,38.14,0.00,45.00,NULL,'Cuotas Ordinarias','02',NULL,'2025-09-30 19:07:07','2025-09-30 19:07:07'),('2f3a4b5c-6d7e-4f8a-9b0c-1d2e3f4a5b6c','3c4d5e6f-7a8b-4c9d-0e1f-2a3b4c5d6e7f','UND',1,150.00,'OTRO',27.00,150.00,0.00,177.00,NULL,'Seminario - Curso','04',NULL,'2025-09-16 12:00:00',NULL),('36df8288-8732-4b74-89ba-d1ad20249ad2','05a8baa4-57a4-47d8-a2ce-e0fc76397adc','UND',15,15.00,'PRODUCTO',40.50,225.00,0.00,265.50,NULL,'Cuotas Ordinarias','02',NULL,'2025-09-15 19:07:08','2025-09-15 19:07:08'),('3a4b5c6d-7e8f-4a9b-0c1d-2e3f4a5b6c7d','4d5e6f7a-8b9c-4d0e-1f2a-3b4c5d6e7f8a','UND',1,15.00,'CUOTA',0.00,15.00,0.00,15.00,NULL,'Cuotas Ordinarias','02',NULL,'2025-09-16 12:00:00',NULL),('410dadc5-940f-4d26-863a-3840ae4a8529','28197716-e4f5-484e-9863-88ced019bff4','UND',1,15.00,'GRAVADO',2.29,12.71,0.00,15.00,NULL,'Cuotas Ordinarias','02',NULL,'2025-09-30 18:25:16','2025-09-30 18:25:16'),('4b5c6d7e-8f9a-4b0c-1d2e-3f4a5b6c7d8e','5e6f7a8b-9c0d-4e1f-2a3b-4c5d6e7f8a9b','UND',1,250.00,'ALQUILER',45.00,250.00,0.00,295.00,NULL,'Alquiler Campo Deportivo','999999',NULL,'2025-09-16 12:00:00',NULL),('5480986d-7d47-4039-b780-960da09d3717','54f09bb5-ffa3-4c72-abce-5d3a763f8539','UND',1,35.00,'GRAVADO',5.34,29.66,0.00,35.00,NULL,'Solapero','090007',NULL,'2025-09-30 19:47:33','2025-09-30 19:47:33'),('5c6d7e8f-9a0b-4c1d-2e3f-4a5b6c7d8e9f','6f7a8b9c-0d1e-4f2a-3b4c-5d6e7f8a9b0c','UND',1,50.00,'PRODUCTO',9.00,50.00,0.00,59.00,NULL,'Medalla','090006',NULL,'2025-09-16 12:00:00',NULL),('5c80fad2-fc33-4e8f-bcc7-c7e4717c6581','2745c10d-85ce-42ba-80a9-538f9922dda6','UND',1,50.00,'PRODUCTO',9.00,50.00,0.00,59.00,NULL,'Medalla','090006',NULL,'2025-09-16 11:00:00',NULL),('5e725336-333f-475b-8277-6411c43fe8be','bdc28f2b-a488-4913-aea1-ba0a78d7a1f5','UND',1,150.00,'OTRO',0.00,150.00,0.00,150.00,NULL,'Seminario - Curso','04',NULL,'2025-09-16 11:00:00',NULL),('613d86b1-5610-4b6c-b22e-d3a2d6a63075','d9e91b5e-7ba6-4be4-957b-afb52130aaa4','UND',3,15.00,'PRODUCTO',8.10,45.00,0.00,53.10,NULL,'Cuotas Ordinarias','02',NULL,NULL,NULL),('679d77a7-e5a0-4fce-b497-ea6b1ab5f7f6','23714d0b-8c85-4492-a2a9-6c6e5f8b312e','UND',1,25.00,'OTRO',4.50,25.00,0.00,29.50,NULL,'Cert. Habilitación','090001',NULL,'2025-09-16 11:00:00',NULL),('6d7e8f9a-0b1c-4d2e-3f4a-5b6c7d8e9f0a','6f7a8b9c-0d1e-4f2a-3b4c-5d6e7f8a9b0c','UND',1,15.00,'CUOTA',0.00,15.00,0.00,15.00,NULL,'Cuotas Ordinarias','02',NULL,'2025-09-16 12:00:00',NULL),('72399b9d-ec0d-4bec-92cd-35935fd616c0','78205ac1-48d6-415a-9e1b-5413a2a6df70','UND',3,15.00,'GRAVADO',6.86,38.14,0.00,45.00,NULL,'Cuotas Ordinarias','02',NULL,'2025-09-30 21:24:52','2025-09-30 21:24:52'),('780c2fbe-5bf4-4d6b-b875-76d708ee1583','8bcc326a-75d7-4002-bfe0-20c96d258936','UND',1,250.00,'ALQUILER',45.00,250.00,0.00,295.00,NULL,'Alquiler Campo Deportivo','999999',NULL,'2025-09-16 11:00:00',NULL),('789b5d25-fb2a-46b6-8c10-a46af4641429','cabccf52-3301-4af6-b3a5-5a92ff75dcd7','UND',1,35.00,'PRODUCTO',6.30,35.00,0.00,41.30,NULL,'Solapero','090007',NULL,'2025-09-16 11:00:00',NULL),('7e8f9a0b-1c2d-4e3f-5a6b-7c8d9e0f1a2b','7a8b9c0d-1e2f-4a3b-5c6d-7e8f9a0b1c2d','UND',2,250.00,'ALQUILER',90.00,500.00,0.00,590.00,NULL,'Alquiler Campo Deportivo','999999',NULL,'2025-09-16 12:00:00',NULL),('83892f7d-132c-4035-aa96-e96d4ab6f142','3afcdba8-413c-4663-ad96-d0ab76b298b1','UND',4,15.00,'PRODUCTO',10.80,60.00,0.00,70.80,NULL,'Cuotas Ordinarias','02',NULL,'2025-09-15 18:54:46','2025-09-15 18:54:46'),('8925568a-fea0-43b4-a3ee-a3bc059993e2','be393be0-c4f1-409e-8469-f321b59d3300','UND',1,500.00,'OTRO',0.00,500.00,0.00,500.00,NULL,'Colegiatura','03',NULL,'2025-09-16 11:00:00',NULL),('8f9a0b1c-2d3e-4f5a-6b7c-8d9e0f1a2b3c','8b9c0d1e-2f3a-4b5c-6d7e-8f9a0b1c2d3e','UND',1,25.00,'PRODUCTO',4.50,25.00,0.00,29.50,NULL,'Duplicado de Carnet','090005',NULL,'2025-09-16 12:00:00',NULL),('9c0d1e2f-3a4b-4c5d-6e7f-8a9b0c1d2e3f','1a2b3c4d-5e6f-4a7b-8c9d-0e1f2a3b4c5d','UND',1,25.00,'OTRO',4.50,25.00,0.00,29.50,NULL,'Cert. Habilitación','090001',NULL,'2025-09-16 12:00:00',NULL),('a688f096-8a7e-4c09-b3a5-58a21a4e96ef','bae8b3b3-7f86-47fd-bc9c-7c4686e05280','UND',1,500.00,'OTRO',0.00,500.00,0.00,500.00,NULL,'Colegiatura','03',NULL,'2025-09-16 11:00:00',NULL),('a6ea5fab-19b2-44f5-bfc4-8900059be023','5f987f6b-4382-4719-be36-aca9b1cd08f4','UND',2,250.00,'ALQUILER',90.00,500.00,0.00,590.00,NULL,'Alquiler Campo Deportivo','999999',NULL,'2025-09-16 11:00:00',NULL),('a7b2788a-24bd-41c4-94b1-4a66617f87df','7d82593d-5251-49c9-8060-4e21d6de54fa','UND',12,15.00,'PRODUCTO',32.40,180.00,0.00,212.40,NULL,'Cuotas Ordinarias','02',NULL,'2025-09-15 19:24:30','2025-09-15 19:24:30'),('a810a8f2-b700-4b0d-abe9-e6e1c459d87d','0249b643-c265-4440-a157-e0be119d01ed','UND',3,15.00,'GRAVADO',6.86,38.14,0.00,45.00,NULL,'Cuotas Ordinarias','02',NULL,'2025-09-30 18:28:18','2025-09-30 18:28:18'),('aca48226-84c7-4f46-bc92-e47f25c2597a','05a8baa4-57a4-47d8-a2ce-e0fc76397adc','UND',1,25.00,'PRODUCTO',4.50,25.00,0.00,29.50,NULL,'Cert. Habilitación','090001',NULL,'2025-09-15 19:07:08','2025-09-15 19:07:08'),('bdaf33fa-b5e8-481f-8d02-b4b354cd4d1b','807b77ba-c8d1-42c8-85ac-a198af11ef49','UND',1,15.00,'CUOTA',0.00,15.00,0.00,15.00,NULL,'Cuotas Ordinarias','02',NULL,'2025-09-16 11:00:00',NULL),('c3f7a3ca-6154-4d70-a097-fde451da4947','2745c10d-85ce-42ba-80a9-538f9922dda6','UND',1,150.00,'OTRO',0.00,150.00,0.00,150.00,NULL,'Seminario - Curso','04',NULL,'2025-09-16 11:00:00',NULL),('cd59166b-c246-4531-bff5-5e725cff70c3','807b77ba-c8d1-42c8-85ac-a198af11ef49','UND',1,45.00,'PRODUCTO',8.10,45.00,0.00,53.10,NULL,'Cambio de Diploma','090008',NULL,'2025-09-16 11:00:00',NULL),('e2fff4f7-49a7-4698-90fb-73f8ac4eafc2','bd0ba9e6-5da6-4030-b456-11cb8dd48a77','UND',5,15.00,'PRODUCTO',13.50,75.00,0.00,88.50,NULL,'Cuotas Ordinarias','02',NULL,NULL,NULL),('e55dcc97-4cc1-4d76-99ab-4dd1744201ba','a07f818c-c6b0-48f2-8c54-aa300d8bd90c','UND',1,45.00,'GRAVADO',6.86,38.14,0.00,45.00,NULL,'Cambio de Diploma','090008',NULL,'2025-10-16 05:46:05','2025-10-16 05:46:05'),('e87c54ba-6718-4cc8-9a27-bd9c63c585e1','ce389675-f4e3-480e-946c-16842160f3ce','UND',1,25.00,'PRODUCTO',4.50,25.00,0.00,29.50,NULL,'Duplicado de Carnet','090005',NULL,'2025-09-16 11:00:00',NULL),('ee9c3f89-f6f7-43e8-b25d-fed4be9b0b6e','fa34eebb-aaa4-4090-a872-01f43149cebd','UND',1,150.00,'GRAVADO',22.88,127.12,0.00,150.00,NULL,'Seminario - Curso','04',NULL,'2025-10-10 13:04:01','2025-10-10 13:04:01'),('f5ece48c-814a-428c-9804-cebe7232d62e','359398bd-952c-42a6-b1aa-441ab3a01143','UND',1,15.00,'CUOTA',0.00,15.00,0.00,15.00,NULL,'Cuotas Ordinarias','02',NULL,'2025-09-16 11:00:00',NULL);
/*!40000 ALTER TABLE `venta_detalle` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-17  9:12:48
