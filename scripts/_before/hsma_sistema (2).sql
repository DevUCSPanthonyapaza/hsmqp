-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:8889
-- Tiempo de generación: 06-10-2025 a las 17:43:58
-- Versión del servidor: 8.0.35
-- Versión de PHP: 8.3.9

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `hsma_sistema`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `audit_logs`
--

CREATE TABLE `audit_logs` (
  `id` varchar(36) COLLATE utf8mb4_general_ci NOT NULL,
  `event_type` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `user_id` varchar(36) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `user_email` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_general_ci,
  `resource_type` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `resource_id` varchar(36) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `action` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `details` json DEFAULT NULL,
  `severity` enum('LOW','MEDIUM','HIGH','CRITICAL') COLLATE utf8mb4_general_ci DEFAULT 'LOW',
  `success` tinyint(1) NOT NULL,
  `error_message` text COLLATE utf8mb4_general_ci,
  `timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `audit_logs`
--

INSERT INTO `audit_logs` (`id`, `event_type`, `user_id`, `user_email`, `ip_address`, `user_agent`, `resource_type`, `resource_id`, `action`, `details`, `severity`, `success`, `error_message`, `timestamp`) VALUES
('0374999c-c7c6-4872-867d-cacbf167e976', 'LOGIN', '1295a33f-1b98-4990-be28-59898ce3c7d6', 'aticona', '::1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0', NULL, NULL, 'Usuario inició sesión exitosamente', NULL, 'LOW', 1, 'Login exitoso', '2025-09-16 01:53:26');
INSERT INTO `audit_logs` (`id`, `event_type`, `user_id`, `user_email`, `ip_address`, `user_agent`, `resource_type`, `resource_id`, `action`, `details`, `severity`, `success`, `error_message`, `timestamp`) VALUES
('0521d6f1-880a-4ba3-b550-f9c106abcae5', 'COLEGIADO_CREATE', NULL, 'gllosa@roomstudio.pe', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0', 'colegiados', '727f7799-cb28-4cbf-9858-ee4d843f60e5', 'create', '{\"nombres\": \"Gianella\", \"apellidos\": \"Llosa\"}', 'LOW', 1, 'Colegiado created successfully', '2025-09-16 23:28:23');
INSERT INTO `audit_logs` (`id`, `event_type`, `user_id`, `user_email`, `ip_address`, `user_agent`, `resource_type`, `resource_id`, `action`, `details`, `severity`, `success`, `error_message`, `timestamp`) VALUES
('08de25ea-6754-4b56-b586-e2d6ea2db796', 'LOGIN', '1295a33f-1b98-4990-be28-59898ce3c7d6', 'aticona', '::1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0', NULL, NULL, 'Usuario inició sesión exitosamente', NULL, 'LOW', 1, 'Login exitoso', '2025-10-06 01:12:16');
INSERT INTO `audit_logs` (`id`, `event_type`, `user_id`, `user_email`, `ip_address`, `user_agent`, `resource_type`, `resource_id`, `action`, `details`, `severity`, `success`, `error_message`, `timestamp`) VALUES
('16a1e2d6-4b07-463c-8cba-4c2957195e1b', 'LOGIN', '1295a33f-1b98-4990-be28-59898ce3c7d6', 'aticona', '::1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0', NULL, NULL, 'Usuario inició sesión exitosamente', NULL, 'LOW', 1, 'Login exitoso', '2025-09-27 11:52:44');
INSERT INTO `audit_logs` (`id`, `event_type`, `user_id`, `user_email`, `ip_address`, `user_agent`, `resource_type`, `resource_id`, `action`, `details`, `severity`, `success`, `error_message`, `timestamp`) VALUES
('1a04c5e4-8596-40e3-913b-b6debc9a2cf8', 'LOGIN', '1295a33f-1b98-4990-be28-59898ce3c7d6', 'aticona', '::1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0', NULL, NULL, 'Usuario inició sesión exitosamente', NULL, 'LOW', 1, 'Login exitoso', '2025-09-30 15:22:31');
INSERT INTO `audit_logs` (`id`, `event_type`, `user_id`, `user_email`, `ip_address`, `user_agent`, `resource_type`, `resource_id`, `action`, `details`, `severity`, `success`, `error_message`, `timestamp`) VALUES
('1ce15d4e-a520-4d2a-91b8-a3b46918a2f6', 'LOGIN_FAILED', NULL, 'unknown', '::1', 'curl/8.7.1', NULL, NULL, 'Intento de login fallido', NULL, 'MEDIUM', 0, 'Datos de entrada inválidos: username: Invalid input: expected string, received undefined', '2025-09-16 13:52:33');
INSERT INTO `audit_logs` (`id`, `event_type`, `user_id`, `user_email`, `ip_address`, `user_agent`, `resource_type`, `resource_id`, `action`, `details`, `severity`, `success`, `error_message`, `timestamp`) VALUES
('283ad1e3-3b5f-4639-8351-6e9d47654384', 'LOGIN', '1295a33f-1b98-4990-be28-59898ce3c7d6', 'aticona', '::1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0', NULL, NULL, 'Usuario inició sesión exitosamente', NULL, 'LOW', 1, 'Login exitoso', '2025-09-30 20:57:02');
INSERT INTO `audit_logs` (`id`, `event_type`, `user_id`, `user_email`, `ip_address`, `user_agent`, `resource_type`, `resource_id`, `action`, `details`, `severity`, `success`, `error_message`, `timestamp`) VALUES
('41f39f30-3153-479e-a500-3d474d12d70e', 'LOGIN', '1295a33f-1b98-4990-be28-59898ce3c7d6', 'aticona', '::1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Trae/1.100.3 Chrome/132.0.6834.210 Electron/34.5.1 Safari/537.36', NULL, NULL, 'Usuario inició sesión exitosamente', NULL, 'LOW', 1, 'Login exitoso', '2025-09-28 14:22:40');
INSERT INTO `audit_logs` (`id`, `event_type`, `user_id`, `user_email`, `ip_address`, `user_agent`, `resource_type`, `resource_id`, `action`, `details`, `severity`, `success`, `error_message`, `timestamp`) VALUES
('49568867-d495-4a97-9775-c293d9c8c63a', 'COLEGIADO_CREATE', NULL, 'kvilca@roomstudio.pe', '::1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0', 'colegiados', '281634e9-f9f1-404e-84b9-68a24cc207b7', 'create', '{\"nombres\": \"Karina\", \"apellidos\": \"Vilca\"}', 'LOW', 1, 'Colegiado created successfully', '2025-09-16 02:38:13');
INSERT INTO `audit_logs` (`id`, `event_type`, `user_id`, `user_email`, `ip_address`, `user_agent`, `resource_type`, `resource_id`, `action`, `details`, `severity`, `success`, `error_message`, `timestamp`) VALUES
('510ae971-5480-4591-8589-0d6ecb99491d', 'COLEGIADO_CREATE', NULL, 'nuevo.hermano@hsma.com', '::1', 'curl/8.7.1', 'colegiados', 'unknown', 'create', '{\"error\": \"Bind parameters must not contain undefined. To pass SQL NULL specify JS null\"}', 'LOW', 0, 'Failed to create colegiado', '2025-10-02 15:44:23');
INSERT INTO `audit_logs` (`id`, `event_type`, `user_id`, `user_email`, `ip_address`, `user_agent`, `resource_type`, `resource_id`, `action`, `details`, `severity`, `success`, `error_message`, `timestamp`) VALUES
('55409dae-0f42-4a86-933e-fb651e675e95', 'LOGIN', '1295a33f-1b98-4990-be28-59898ce3c7d6', 'aticona', '::1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0', NULL, NULL, 'Usuario inició sesión exitosamente', NULL, 'LOW', 1, 'Login exitoso', '2025-10-02 15:32:33');
INSERT INTO `audit_logs` (`id`, `event_type`, `user_id`, `user_email`, `ip_address`, `user_agent`, `resource_type`, `resource_id`, `action`, `details`, `severity`, `success`, `error_message`, `timestamp`) VALUES
('5a182c47-6f2e-426d-ae15-7f0d7745ef8f', 'LOGIN_FAILED', 'b10ac315-f8b7-48c9-b00c-26bb82324a1f', 'test', '::1', 'curl/8.7.1', NULL, NULL, 'Intento de login fallido', NULL, 'MEDIUM', 0, 'Contraseña incorrecta', '2025-09-16 13:53:23');
INSERT INTO `audit_logs` (`id`, `event_type`, `user_id`, `user_email`, `ip_address`, `user_agent`, `resource_type`, `resource_id`, `action`, `details`, `severity`, `success`, `error_message`, `timestamp`) VALUES
('60af5d2d-689d-4937-b8f5-0d5fc088063b', 'LOGIN_FAILED', NULL, 'admin', '::1', 'curl/8.7.1', NULL, NULL, 'Intento de login fallido', NULL, 'MEDIUM', 0, 'Usuario no encontrado', '2025-09-16 13:52:50');
INSERT INTO `audit_logs` (`id`, `event_type`, `user_id`, `user_email`, `ip_address`, `user_agent`, `resource_type`, `resource_id`, `action`, `details`, `severity`, `success`, `error_message`, `timestamp`) VALUES
('66d43211-4168-4e2b-ac90-d68ce49570b5', 'COLEGIADO_CREATE', NULL, 'aticona@roomstudio.pe', '::1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0', 'colegiados', 'unknown', 'create', '{\"errors\": [\"nombres: Nombre debe tener al menos 2 caracteres\", \"apellidos: Nombre debe tener al menos 2 caracteres\", \"dni: DNI debe tener exactamente 8 dígitos\", \"telefono: Teléfono debe tener un formato válido\", \"celular: Teléfono debe tener un formato válido\", \"sexo: Invalid option: expected one of \\\"M\\\"|\\\"F\\\"|\\\"Otro\\\"\", \"fecha_nacimiento: Fecha debe tener formato YYYY-MM-DD\"]}', 'LOW', 0, 'Validation failed', '2025-10-02 15:33:45');
INSERT INTO `audit_logs` (`id`, `event_type`, `user_id`, `user_email`, `ip_address`, `user_agent`, `resource_type`, `resource_id`, `action`, `details`, `severity`, `success`, `error_message`, `timestamp`) VALUES
('6929b604-07a8-4826-9f3a-428bc57dd029', 'LOGIN', '1295a33f-1b98-4990-be28-59898ce3c7d6', 'aticona', '::1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Trae/1.100.3 Chrome/132.0.6834.210 Electron/34.5.1 Safari/537.36', NULL, NULL, 'Usuario inició sesión exitosamente', NULL, 'LOW', 1, 'Login exitoso', '2025-09-28 14:57:33');
INSERT INTO `audit_logs` (`id`, `event_type`, `user_id`, `user_email`, `ip_address`, `user_agent`, `resource_type`, `resource_id`, `action`, `details`, `severity`, `success`, `error_message`, `timestamp`) VALUES
('74dc8c87-e1f3-4ea7-a303-d32aeff7c822', 'COLEGIADO_CREATE', NULL, 'aticona@roomstudio.pe', '::1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0', 'colegiados', 'unknown', 'create', '{\"errors\": [\"nombres: Nombre debe tener al menos 2 caracteres\", \"apellidos: Nombre debe tener al menos 2 caracteres\", \"dni: DNI debe tener exactamente 8 dígitos\", \"telefono: Teléfono debe tener un formato válido\", \"celular: Teléfono debe tener un formato válido\", \"fecha_nacimiento: Fecha debe tener formato YYYY-MM-DD\"]}', 'LOW', 0, 'Validation failed', '2025-10-06 11:48:23');
INSERT INTO `audit_logs` (`id`, `event_type`, `user_id`, `user_email`, `ip_address`, `user_agent`, `resource_type`, `resource_id`, `action`, `details`, `severity`, `success`, `error_message`, `timestamp`) VALUES
('80455b1b-15be-4cb3-9f02-9e317b89eb76', 'LOGIN', '1295a33f-1b98-4990-be28-59898ce3c7d6', 'aticona', '::1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0', NULL, NULL, 'Usuario inició sesión exitosamente', NULL, 'LOW', 1, 'Login exitoso', '2025-09-29 04:16:02');
INSERT INTO `audit_logs` (`id`, `event_type`, `user_id`, `user_email`, `ip_address`, `user_agent`, `resource_type`, `resource_id`, `action`, `details`, `severity`, `success`, `error_message`, `timestamp`) VALUES
('934f1de2-a028-4cbb-8bee-c1fe3309a2f0', 'LOGIN_FAILED', '0142f3e0-1ec8-4092-af52-1e8e45b781fd', 'brimar', '::1', 'curl/8.7.1', NULL, NULL, 'Intento de login fallido', NULL, 'MEDIUM', 0, 'Contraseña incorrecta', '2025-09-16 13:54:26');
INSERT INTO `audit_logs` (`id`, `event_type`, `user_id`, `user_email`, `ip_address`, `user_agent`, `resource_type`, `resource_id`, `action`, `details`, `severity`, `success`, `error_message`, `timestamp`) VALUES
('991cd0b7-5314-445b-a135-687adb295e34', 'LOGIN', '1295a33f-1b98-4990-be28-59898ce3c7d6', 'aticona', '::1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0', NULL, NULL, 'Usuario inició sesión exitosamente', NULL, 'LOW', 1, 'Login exitoso', '2025-09-30 01:03:59');
INSERT INTO `audit_logs` (`id`, `event_type`, `user_id`, `user_email`, `ip_address`, `user_agent`, `resource_type`, `resource_id`, `action`, `details`, `severity`, `success`, `error_message`, `timestamp`) VALUES
('a1d3eb61-7793-4d1d-b2de-9f8e218dacd0', 'LOGIN', '1295a33f-1b98-4990-be28-59898ce3c7d6', 'aticona', '::1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0', NULL, NULL, 'Usuario inició sesión exitosamente', NULL, 'LOW', 1, 'Login exitoso', '2025-09-21 00:08:43');
INSERT INTO `audit_logs` (`id`, `event_type`, `user_id`, `user_email`, `ip_address`, `user_agent`, `resource_type`, `resource_id`, `action`, `details`, `severity`, `success`, `error_message`, `timestamp`) VALUES
('a90e218b-d276-41b3-9610-49684c9ca745', 'LOGIN', '1295a33f-1b98-4990-be28-59898ce3c7d6', 'aticona', '::1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Trae/1.100.3 Chrome/132.0.6834.210 Electron/34.5.1 Safari/537.36', NULL, NULL, 'Usuario inició sesión exitosamente', NULL, 'LOW', 1, 'Login exitoso', '2025-09-30 11:57:47');
INSERT INTO `audit_logs` (`id`, `event_type`, `user_id`, `user_email`, `ip_address`, `user_agent`, `resource_type`, `resource_id`, `action`, `details`, `severity`, `success`, `error_message`, `timestamp`) VALUES
('af8da055-0697-47e9-89bf-a49f5c4a76d3', 'COLEGIADO_CREATE', NULL, 'gllosa@roomstudio.pe', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0', 'colegiados', 'unknown', 'create', '{\"errors\": [\"nombres: Nombre debe tener al menos 2 caracteres\", \"apellidos: Nombre debe tener al menos 2 caracteres\", \"dni: DNI debe tener exactamente 8 dígitos\", \"telefono: Teléfono debe tener un formato válido\", \"celular: Teléfono debe tener un formato válido\", \"sexo: Invalid option: expected one of \\\"M\\\"|\\\"F\\\"|\\\"Otro\\\"\", \"fecha_nacimiento: Fecha debe tener formato YYYY-MM-DD\"]}', 'LOW', 0, 'Validation failed', '2025-09-16 23:26:42');
INSERT INTO `audit_logs` (`id`, `event_type`, `user_id`, `user_email`, `ip_address`, `user_agent`, `resource_type`, `resource_id`, `action`, `details`, `severity`, `success`, `error_message`, `timestamp`) VALUES
('cd610b01-38a9-423b-9ee2-7ae4db6327d4', 'COLEGIADO_CREATE', NULL, 'nuevo.hermano3@hsma.com', '::1', 'curl/8.7.1', 'colegiados', 'ae5a48f4-b94e-4deb-bf6e-6a1e5dc6e6c2', 'create', '{\"nombres\": \"Ana María\", \"apellidos\": \"Torres Vega\"}', 'LOW', 1, 'Colegiado created successfully', '2025-10-02 15:45:13');
INSERT INTO `audit_logs` (`id`, `event_type`, `user_id`, `user_email`, `ip_address`, `user_agent`, `resource_type`, `resource_id`, `action`, `details`, `severity`, `success`, `error_message`, `timestamp`) VALUES
('da8578b1-2928-482e-8bc5-f7f02b23354f', 'LOGIN_FAILED', 'b10ac315-f8b7-48c9-b00c-26bb82324a1f', 'test', '::1', 'curl/8.7.1', NULL, NULL, 'Intento de login fallido', NULL, 'MEDIUM', 0, 'Contraseña incorrecta', '2025-09-16 14:46:12');
INSERT INTO `audit_logs` (`id`, `event_type`, `user_id`, `user_email`, `ip_address`, `user_agent`, `resource_type`, `resource_id`, `action`, `details`, `severity`, `success`, `error_message`, `timestamp`) VALUES
('db0605e6-9297-4c06-8fab-4ce640e96afe', 'LOGIN', '1295a33f-1b98-4990-be28-59898ce3c7d6', 'aticona', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0', NULL, NULL, 'Usuario inició sesión exitosamente', NULL, 'LOW', 1, 'Login exitoso', '2025-09-24 12:11:19');
INSERT INTO `audit_logs` (`id`, `event_type`, `user_id`, `user_email`, `ip_address`, `user_agent`, `resource_type`, `resource_id`, `action`, `details`, `severity`, `success`, `error_message`, `timestamp`) VALUES
('e83212b1-34be-4b06-a627-6efc0a390d5f', 'COLEGIADO_CREATE', NULL, 'nuevo.hermano2@hsma.com', '::1', 'curl/8.7.1', 'colegiados', 'unknown', 'create', '{\"error\": \"Bind parameters must not contain undefined. To pass SQL NULL specify JS null\"}', 'LOW', 0, 'Failed to create colegiado', '2025-10-02 15:44:52');
INSERT INTO `audit_logs` (`id`, `event_type`, `user_id`, `user_email`, `ip_address`, `user_agent`, `resource_type`, `resource_id`, `action`, `details`, `severity`, `success`, `error_message`, `timestamp`) VALUES
('ea799c70-5c0e-460a-bd6b-6966afd57233', 'LOGIN', '1295a33f-1b98-4990-be28-59898ce3c7d6', 'aticona', '::1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Trae/1.100.3 Chrome/132.0.6834.210 Electron/34.5.1 Safari/537.36', NULL, NULL, 'Usuario inició sesión exitosamente', NULL, 'LOW', 1, 'Login exitoso', '2025-09-20 22:33:17');
INSERT INTO `audit_logs` (`id`, `event_type`, `user_id`, `user_email`, `ip_address`, `user_agent`, `resource_type`, `resource_id`, `action`, `details`, `severity`, `success`, `error_message`, `timestamp`) VALUES
('ee6eb262-64ba-404f-aa57-a3063da4ae62', 'LOGIN', '1295a33f-1b98-4990-be28-59898ce3c7d6', 'aticona', '::1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0', NULL, NULL, 'Usuario inició sesión exitosamente', NULL, 'LOW', 1, 'Login exitoso', '2025-09-28 14:14:44');
INSERT INTO `audit_logs` (`id`, `event_type`, `user_id`, `user_email`, `ip_address`, `user_agent`, `resource_type`, `resource_id`, `action`, `details`, `severity`, `success`, `error_message`, `timestamp`) VALUES
('f5046135-0eae-4ab1-b905-d86a55dd4f7d', 'LOGIN_FAILED', '1295a33f-1b98-4990-be28-59898ce3c7d6', 'aticona', '::1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Trae/1.100.3 Chrome/132.0.6834.210 Electron/34.5.1 Safari/537.36', NULL, NULL, 'Intento de login fallido', NULL, 'MEDIUM', 0, 'Contraseña incorrecta', '2025-09-30 11:57:41');
INSERT INTO `audit_logs` (`id`, `event_type`, `user_id`, `user_email`, `ip_address`, `user_agent`, `resource_type`, `resource_id`, `action`, `details`, `severity`, `success`, `error_message`, `timestamp`) VALUES
('fd9d6208-1c52-491f-afee-9077e3809ab6', 'COLEGIADO_CREATE', NULL, 'aticona@roomstudio.pe', '::1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0', 'colegiados', 'd8a08308-ea57-4763-824d-80858198680e', 'create', '{\"nombres\": \"Arturo\", \"apellidos\": \"Ticona\"}', 'LOW', 1, 'Colegiado created successfully', '2025-09-16 02:09:00');
INSERT INTO `audit_logs` (`id`, `event_type`, `user_id`, `user_email`, `ip_address`, `user_agent`, `resource_type`, `resource_id`, `action`, `details`, `severity`, `success`, `error_message`, `timestamp`) VALUES
('ff0b742d-e048-4963-bf80-d49fb4a260ec', 'LOGIN', '1295a33f-1b98-4990-be28-59898ce3c7d6', 'aticona@roomstudio.pe', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0', NULL, NULL, 'Usuario inició sesión exitosamente', NULL, 'LOW', 1, 'Login exitoso', '2025-09-16 23:26:28');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `caja_ventapago`
--

CREATE TABLE `caja_ventapago` (
  `idcaja` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `idventa` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `fecha_pago` date NOT NULL,
  `montosoles` decimal(10,2) NOT NULL,
  `montodolares` decimal(10,2) NOT NULL,
  `tipo_pago` varchar(45) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `referencia` varchar(150) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `observaciones` varchar(150) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `caja_ventapago`
--

INSERT INTO `caja_ventapago` (`idcaja`, `idventa`, `fecha_pago`, `montosoles`, `montodolares`, `tipo_pago`, `referencia`, `observaciones`) VALUES
('0b1c2d3e-4f5a-4b6c-7d8e-9f0a1b2c3d4e', '2b3c4d5e-6f7a-4b8c-9d0e-1f2a3b4c5d6e', '2025-09-14', 500.00, 0.00, 'EFECTIVO', NULL, NULL);
INSERT INTO `caja_ventapago` (`idcaja`, `idventa`, `fecha_pago`, `montosoles`, `montodolares`, `tipo_pago`, `referencia`, `observaciones`) VALUES
('1c2d3e4f-5a6b-4c7d-8e9f-0a1b2c3d4e5f', '3c4d5e6f-7a8b-4c9d-0e1f-2a3b4c5d6e7f', '2025-09-13', 177.00, 0.00, 'EFECTIVO', NULL, NULL);
INSERT INTO `caja_ventapago` (`idcaja`, `idventa`, `fecha_pago`, `montosoles`, `montodolares`, `tipo_pago`, `referencia`, `observaciones`) VALUES
('1cc29294-9bdc-4b36-88fc-a30cc0bdfe50', '5f987f6b-4382-4719-be36-aca9b1cd08f4', '2025-09-05', 590.00, 0.00, 'EFECTIVO', NULL, NULL);
INSERT INTO `caja_ventapago` (`idcaja`, `idventa`, `fecha_pago`, `montosoles`, `montodolares`, `tipo_pago`, `referencia`, `observaciones`) VALUES
('2d3e4f5a-6b7c-4d8e-9f0a-1b2c3d4e5f6a', '4d5e6f7a-8b9c-4d0e-1f2a-3b4c5d6e7f8a', '2025-09-12', 15.00, 0.00, 'EFECTIVO', NULL, NULL);
INSERT INTO `caja_ventapago` (`idcaja`, `idventa`, `fecha_pago`, `montosoles`, `montodolares`, `tipo_pago`, `referencia`, `observaciones`) VALUES
('3e4f5a6b-7c8d-4e9f-0a1b-2c3d4e5f6a7b', '5e6f7a8b-9c0d-4e1f-2a3b-4c5d6e7f8a9b', '2025-09-11', 295.00, 0.00, 'EFECTIVO', NULL, NULL);
INSERT INTO `caja_ventapago` (`idcaja`, `idventa`, `fecha_pago`, `montosoles`, `montodolares`, `tipo_pago`, `referencia`, `observaciones`) VALUES
('4f5a6b7c-8d9e-4f0a-1b2c-3d4e5f6a7b8c', '6f7a8b9c-0d1e-4f2a-3b4c-5d6e7f8a9b0c', '2025-09-10', 74.00, 0.00, 'EFECTIVO', NULL, NULL);
INSERT INTO `caja_ventapago` (`idcaja`, `idventa`, `fecha_pago`, `montosoles`, `montodolares`, `tipo_pago`, `referencia`, `observaciones`) VALUES
('5a6b7c8d-9e0f-4a1b-2c3d-4e5f6a7b8c9d', '7a8b9c0d-1e2f-4a3b-5c6d-7e8f9a0b1c2d', '2025-09-09', 590.00, 0.00, 'EFECTIVO', NULL, NULL);
INSERT INTO `caja_ventapago` (`idcaja`, `idventa`, `fecha_pago`, `montosoles`, `montodolares`, `tipo_pago`, `referencia`, `observaciones`) VALUES
('61b300e2-5884-4854-8eb9-6cf865c3c335', '8bcc326a-75d7-4002-bfe0-20c96d258936', '2025-09-15', 295.00, 0.00, 'EFECTIVO', NULL, NULL);
INSERT INTO `caja_ventapago` (`idcaja`, `idventa`, `fecha_pago`, `montosoles`, `montodolares`, `tipo_pago`, `referencia`, `observaciones`) VALUES
('698612d0-e035-48fc-b755-0473844580a8', 'bd728a1c-af9d-47ff-a7c6-3d44a1c39f2b', '2025-09-11', 15.00, 0.00, 'EFECTIVO', NULL, NULL);
INSERT INTO `caja_ventapago` (`idcaja`, `idventa`, `fecha_pago`, `montosoles`, `montodolares`, `tipo_pago`, `referencia`, `observaciones`) VALUES
('6b7c8d9e-0f1a-4b2c-3d4e-5f6a7b8c9d0e', '8b9c0d1e-2f3a-4b5c-6d7e-8f9a0b1c2d3e', '2025-09-08', 29.50, 0.00, 'EFECTIVO', NULL, NULL);
INSERT INTO `caja_ventapago` (`idcaja`, `idventa`, `fecha_pago`, `montosoles`, `montodolares`, `tipo_pago`, `referencia`, `observaciones`) VALUES
('87c4e0c9-bde0-47be-adfa-aa5470272f09', '359398bd-952c-42a6-b1aa-441ab3a01143', '2025-09-06', 26.80, 0.00, 'EFECTIVO', NULL, NULL);
INSERT INTO `caja_ventapago` (`idcaja`, `idventa`, `fecha_pago`, `montosoles`, `montodolares`, `tipo_pago`, `referencia`, `observaciones`) VALUES
('98c90da9-2177-4b99-a009-5a02a6dbba96', 'bdc28f2b-a488-4913-aea1-ba0a78d7a1f5', '2025-09-14', 150.00, 0.00, 'EFECTIVO', NULL, NULL);
INSERT INTO `caja_ventapago` (`idcaja`, `idventa`, `fecha_pago`, `montosoles`, `montodolares`, `tipo_pago`, `referencia`, `observaciones`) VALUES
('9a0b1c2d-3e4f-4a5b-6c7d-8e9f0a1b2c3d', '1a2b3c4d-5e6f-4a7b-8c9d-0e1f2a3b4c5d', '2025-09-15', 44.50, 0.00, 'EFECTIVO', NULL, NULL);
INSERT INTO `caja_ventapago` (`idcaja`, `idventa`, `fecha_pago`, `montosoles`, `montodolares`, `tipo_pago`, `referencia`, `observaciones`) VALUES
('a745114d-a27c-46fd-a39b-f7a04057ee0e', 'be393be0-c4f1-409e-8469-f321b59d3300', '2025-09-10', 500.00, 0.00, 'EFECTIVO', NULL, NULL);
INSERT INTO `caja_ventapago` (`idcaja`, `idventa`, `fecha_pago`, `montosoles`, `montodolares`, `tipo_pago`, `referencia`, `observaciones`) VALUES
('b647d023-706a-4245-805a-415ad6f46014', '2745c10d-85ce-42ba-80a9-538f9922dda6', '2025-09-16', 209.00, 0.00, 'EFECTIVO', NULL, NULL);
INSERT INTO `caja_ventapago` (`idcaja`, `idventa`, `fecha_pago`, `montosoles`, `montodolares`, `tipo_pago`, `referencia`, `observaciones`) VALUES
('c4cf5599-27c3-4e2d-a784-98b015b711de', 'bae8b3b3-7f86-47fd-bc9c-7c4686e05280', '2025-09-09', 500.00, 0.00, 'EFECTIVO', NULL, NULL);
INSERT INTO `caja_ventapago` (`idcaja`, `idventa`, `fecha_pago`, `montosoles`, `montodolares`, `tipo_pago`, `referencia`, `observaciones`) VALUES
('d60737a8-18ce-42d3-be4d-bd141a271097', 'ce389675-f4e3-480e-946c-16842160f3ce', '2025-09-07', 29.50, 0.00, 'EFECTIVO', NULL, NULL);
INSERT INTO `caja_ventapago` (`idcaja`, `idventa`, `fecha_pago`, `montosoles`, `montodolares`, `tipo_pago`, `referencia`, `observaciones`) VALUES
('e1c7e266-2149-42c5-8071-5525c8108049', '23714d0b-8c85-4492-a2a9-6c6e5f8b312e', '2025-09-13', 29.50, 0.00, 'EFECTIVO', NULL, NULL);
INSERT INTO `caja_ventapago` (`idcaja`, `idventa`, `fecha_pago`, `montosoles`, `montodolares`, `tipo_pago`, `referencia`, `observaciones`) VALUES
('eb7a88dc-8c55-4765-82c8-30e13227676a', '807b77ba-c8d1-42c8-85ac-a198af11ef49', '2025-09-08', 68.10, 0.00, 'EFECTIVO', NULL, NULL);
INSERT INTO `caja_ventapago` (`idcaja`, `idventa`, `fecha_pago`, `montosoles`, `montodolares`, `tipo_pago`, `referencia`, `observaciones`) VALUES
('f9497fac-c67a-488f-b85f-3b0954a4c968', 'cabccf52-3301-4af6-b3a5-5a92ff75dcd7', '2025-09-12', 41.30, 0.00, 'EFECTIVO', NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cliente`
--

CREATE TABLE `cliente` (
  `id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `tipo_cliente` enum('NATURAL','JURIDICO') COLLATE utf8mb4_general_ci NOT NULL,
  `tipo_documento` varchar(10) COLLATE utf8mb4_general_ci NOT NULL,
  `numero_documento` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `nombre_razon_social` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `nombre_comercial` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `direccion` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `telefono` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `correo` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `id_beneficiado` char(36) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cliente`
--

INSERT INTO `cliente` (`id`, `tipo_cliente`, `tipo_documento`, `numero_documento`, `nombre_razon_social`, `nombre_comercial`, `direccion`, `telefono`, `correo`, `id_beneficiado`, `created_at`, `updated_at`) VALUES
('0b09b91e-a164-43fe-9451-2c504cdc161b', 'JURIDICO', 'RUC', '20999900001', 'Consultora Ambiental EcoPlan S.A.C.', 'EcoPlan', 'Jr. Ayacucho 300, Moquegua', NULL, NULL, NULL, '2025-09-16 10:00:00', NULL);
INSERT INTO `cliente` (`id`, `tipo_cliente`, `tipo_documento`, `numero_documento`, `nombre_razon_social`, `nombre_comercial`, `direccion`, `telefono`, `correo`, `id_beneficiado`, `created_at`, `updated_at`) VALUES
('215e4136-7acb-443d-bce5-98a517b27a56', 'NATURAL', 'CODIGO', '778', 'Cosme Saúl Rengifo Delgado', NULL, 'Coop. Ulrich Neisser  G-15', NULL, 'cosmerengifo@hotmail.com', '', '2025-09-15 19:07:08', '2025-09-15 19:07:08');
INSERT INTO `cliente` (`id`, `tipo_cliente`, `tipo_documento`, `numero_documento`, `nombre_razon_social`, `nombre_comercial`, `direccion`, `telefono`, `correo`, `id_beneficiado`, `created_at`, `updated_at`) VALUES
('2741e0c0-3a8d-4a15-8a88-a3cf2a1aec38', 'JURIDICO', 'RUC', '20812345678', 'Tecnología Innovadora S.A.C.', 'TecnoInnova', 'Av. Javier Prado 999, San Isidro', NULL, NULL, NULL, '2025-09-16 10:00:00', NULL);
INSERT INTO `cliente` (`id`, `tipo_cliente`, `tipo_documento`, `numero_documento`, `nombre_razon_social`, `nombre_comercial`, `direccion`, `telefono`, `correo`, `id_beneficiado`, `created_at`, `updated_at`) VALUES
('676e31f5-59e3-4e9b-8742-15300c56ecc6', 'NATURAL', 'CODIGO', '793', 'Zarella Rocio Esquivias Collantes', NULL, 'Arequipa', '993455399', NULL, NULL, '2025-09-16 10:00:00', NULL);
INSERT INTO `cliente` (`id`, `tipo_cliente`, `tipo_documento`, `numero_documento`, `nombre_razon_social`, `nombre_comercial`, `direccion`, `telefono`, `correo`, `id_beneficiado`, `created_at`, `updated_at`) VALUES
('727f7799-cb28-4cbf-9858-ee4d843f60e5', 'NATURAL', 'CODIGO', '1414', 'Gianella Llosa', NULL, 'Quinta las casuarinas', '987654321', 'gllosa@roomstudio.pe', NULL, '2025-09-30 17:18:26', '2025-09-30 17:18:26');
INSERT INTO `cliente` (`id`, `tipo_cliente`, `tipo_documento`, `numero_documento`, `nombre_razon_social`, `nombre_comercial`, `direccion`, `telefono`, `correo`, `id_beneficiado`, `created_at`, `updated_at`) VALUES
('72e3def8-7dbf-4ecf-9eb5-18ef557fc3f1', 'JURIDICO', 'RUC', '20999000112', 'Panadería El Trigo de Oro E.I.R.L.', 'Trigo de Oro', 'Jr. Lima 120, Puno', NULL, NULL, NULL, '2025-09-16 10:00:00', NULL);
INSERT INTO `cliente` (`id`, `tipo_cliente`, `tipo_documento`, `numero_documento`, `nombre_razon_social`, `nombre_comercial`, `direccion`, `telefono`, `correo`, `id_beneficiado`, `created_at`, `updated_at`) VALUES
('740d99f6-4316-4c0c-892b-64735384de90', 'NATURAL', 'CODIGO', '778', 'Cosme Saúl Rengifo Delgado', NULL, 'Arequipa', NULL, NULL, NULL, '2025-09-16 10:00:00', NULL);
INSERT INTO `cliente` (`id`, `tipo_cliente`, `tipo_documento`, `numero_documento`, `nombre_razon_social`, `nombre_comercial`, `direccion`, `telefono`, `correo`, `id_beneficiado`, `created_at`, `updated_at`) VALUES
('765372c2-40e1-4dd0-8669-b090b86f2f4b', 'NATURAL', 'DNI', '87654321', 'Maria Lopez', NULL, NULL, '912345678', NULL, NULL, '2025-09-16 10:00:00', NULL);
INSERT INTO `cliente` (`id`, `tipo_cliente`, `tipo_documento`, `numero_documento`, `nombre_razon_social`, `nombre_comercial`, `direccion`, `telefono`, `correo`, `id_beneficiado`, `created_at`, `updated_at`) VALUES
('836571fe-b447-4c12-8393-90dc3079e0ba', 'JURIDICO', 'RUC', '20888999001', 'Industrias Alimenticias San Jorge S.A.', 'San Jorge', 'Av. Ferrocarril 333, Huancayo', NULL, NULL, NULL, '2025-09-16 10:00:00', NULL);
INSERT INTO `cliente` (`id`, `tipo_cliente`, `tipo_documento`, `numero_documento`, `nombre_razon_social`, `nombre_comercial`, `direccion`, `telefono`, `correo`, `id_beneficiado`, `created_at`, `updated_at`) VALUES
('8d12f6c2-3b9d-4a2e-94de-7b5c9e2d12f4', 'JURIDICO', 'RUC', '20789123456', 'Agroexportadora Valle Verde S.A.C.', 'Valle Verde Export', 'Carretera Piura–Catacaos Km 5, Catacaos', NULL, NULL, '215e4136-7acb-443d-bce5-98a517b27a56', '2025-09-15 19:24:30', '2025-09-15 19:24:30');
INSERT INTO `cliente` (`id`, `tipo_cliente`, `tipo_documento`, `numero_documento`, `nombre_razon_social`, `nombre_comercial`, `direccion`, `telefono`, `correo`, `id_beneficiado`, `created_at`, `updated_at`) VALUES
('8ff818f5-9843-4471-8a82-07e8540baa0b', 'NATURAL', 'CODIGO', '790', 'Jesus Antonio Zuñiga Rodriguez', NULL, 'Arequipa', NULL, NULL, NULL, '2025-09-16 10:00:00', NULL);
INSERT INTO `cliente` (`id`, `tipo_cliente`, `tipo_documento`, `numero_documento`, `nombre_razon_social`, `nombre_comercial`, `direccion`, `telefono`, `correo`, `id_beneficiado`, `created_at`, `updated_at`) VALUES
('9f7e052d-26a3-4cf0-a294-f8f610c84ba0', 'NATURAL', 'CODIGO', '24', 'Juan Samuel Beltran Gomez', NULL, NULL, NULL, 'jbeltran@gmail.com', '', '2025-09-15 18:22:46', '2025-09-15 18:22:46');
INSERT INTO `cliente` (`id`, `tipo_cliente`, `tipo_documento`, `numero_documento`, `nombre_razon_social`, `nombre_comercial`, `direccion`, `telefono`, `correo`, `id_beneficiado`, `created_at`, `updated_at`) VALUES
('a1b2c3d4-e5f6-4a7b-8c9d-0e1f2a3b4c5d', 'NATURAL', 'CODIGO', '795', 'Dina Milagros Monroy Concha', NULL, 'Arequipa', '9345477', NULL, NULL, '2025-09-16 12:00:00', NULL);
INSERT INTO `cliente` (`id`, `tipo_cliente`, `tipo_documento`, `numero_documento`, `nombre_razon_social`, `nombre_comercial`, `direccion`, `telefono`, `correo`, `id_beneficiado`, `created_at`, `updated_at`) VALUES
('a7b8c9d0-e1f2-4a3b-5c6d-7e8f9a0b1c2d', 'JURIDICO', 'RUC', '20789123456', 'Agroexportadora Valle Verde S.A.C.', 'Valle Verde Export', 'Carretera Piura–Catacaos Km 5, Catacaos', NULL, NULL, NULL, '2025-09-16 12:00:00', NULL);
INSERT INTO `cliente` (`id`, `tipo_cliente`, `tipo_documento`, `numero_documento`, `nombre_razon_social`, `nombre_comercial`, `direccion`, `telefono`, `correo`, `id_beneficiado`, `created_at`, `updated_at`) VALUES
('ab5a90a6-d6d5-47f8-8923-646b61003c14', 'NATURAL', 'CODIGO', '752', 'Lizbeth Margot Ocharan Escobedo', NULL, 'COOP. 19 E11A', '958878060', 'lizocharane@yahoo.es', '', '2025-09-15 18:38:29', '2025-09-15 18:38:29');
INSERT INTO `cliente` (`id`, `tipo_cliente`, `tipo_documento`, `numero_documento`, `nombre_razon_social`, `nombre_comercial`, `direccion`, `telefono`, `correo`, `id_beneficiado`, `created_at`, `updated_at`) VALUES
('b1635a12-c71b-47ad-9d86-6d47bbe42bbd', 'NATURAL', 'CODIGO', '787', 'Wilfredo Benito Albarracin Montenegro', NULL, 'Urb. San Jose  B-3B DPTD 2', '(054) 272276', 'walbarra@gmail.com', '', '2025-09-15 18:54:46', '2025-09-15 18:54:46');
INSERT INTO `cliente` (`id`, `tipo_cliente`, `tipo_documento`, `numero_documento`, `nombre_razon_social`, `nombre_comercial`, `direccion`, `telefono`, `correo`, `id_beneficiado`, `created_at`, `updated_at`) VALUES
('b2c3d4e5-f6a7-4b8c-9d0e-1f2a3b4c5d6e', 'NATURAL', 'CODIGO', '780', 'Carmen Rosa Delgado Bedoya', NULL, 'Arequipa', '982536620', NULL, NULL, '2025-09-16 12:00:00', NULL);
INSERT INTO `cliente` (`id`, `tipo_cliente`, `tipo_documento`, `numero_documento`, `nombre_razon_social`, `nombre_comercial`, `direccion`, `telefono`, `correo`, `id_beneficiado`, `created_at`, `updated_at`) VALUES
('b331a6fd-a3f6-4cbb-bedf-cf0e867a953b', 'NATURAL', 'DNI', '12345678', 'Juan Perez', NULL, NULL, '987654321', NULL, NULL, '2025-09-16 10:00:00', NULL);
INSERT INTO `cliente` (`id`, `tipo_cliente`, `tipo_documento`, `numero_documento`, `nombre_razon_social`, `nombre_comercial`, `direccion`, `telefono`, `correo`, `id_beneficiado`, `created_at`, `updated_at`) VALUES
('b8c9d0e1-f2a3-4b5c-6d7e-8f9a0b1c2d3e', 'JURIDICO', 'RUC', '20555666778', 'Hoteles del Pacífico S.A.C.', 'Pacífico Inn', 'Av. Bolognesi 654, Tacna', NULL, NULL, NULL, '2025-09-16 12:00:00', NULL);
INSERT INTO `cliente` (`id`, `tipo_cliente`, `tipo_documento`, `numero_documento`, `nombre_razon_social`, `nombre_comercial`, `direccion`, `telefono`, `correo`, `id_beneficiado`, `created_at`, `updated_at`) VALUES
('bb91f2b7-b868-472e-9ab3-3a89a865eff8', 'JURIDICO', 'RUC', '20678912345', 'Servicios Globales del Sur S.A.', 'GlobalSur', 'Av. Cultura 890, Wanchaq', NULL, NULL, NULL, '2025-09-16 10:00:00', NULL);
INSERT INTO `cliente` (`id`, `tipo_cliente`, `tipo_documento`, `numero_documento`, `nombre_razon_social`, `nombre_comercial`, `direccion`, `telefono`, `correo`, `id_beneficiado`, `created_at`, `updated_at`) VALUES
('c3d4e5f6-a7b8-4c9d-0e1f-2a3b4c5d6e7f', 'NATURAL', 'DNI', '98765432', 'Ana Torres', NULL, NULL, '923456789', NULL, NULL, '2025-09-16 12:00:00', NULL);
INSERT INTO `cliente` (`id`, `tipo_cliente`, `tipo_documento`, `numero_documento`, `nombre_razon_social`, `nombre_comercial`, `direccion`, `telefono`, `correo`, `id_beneficiado`, `created_at`, `updated_at`) VALUES
('c49a0f13-c094-40e6-bffe-012f5d19156b', 'NATURAL', 'CODIGO', '754', 'Leoncio Fernando Medina Pinto', NULL, 'Urbanización La Pradera 1 Mz A - Lote 5', '959288259', 'fernandomedinapinto@gmail.com', '', '2025-09-15 17:45:19', '2025-09-15 17:45:19');
INSERT INTO `cliente` (`id`, `tipo_cliente`, `tipo_documento`, `numero_documento`, `nombre_razon_social`, `nombre_comercial`, `direccion`, `telefono`, `correo`, `id_beneficiado`, `created_at`, `updated_at`) VALUES
('d4e5f6a7-b8c9-4d0e-1f2a-3b4c5d6e7f8a', 'NATURAL', 'DNI', '76543210', 'Pedro Gomez', NULL, NULL, '901234567', NULL, NULL, '2025-09-16 12:00:00', NULL);
INSERT INTO `cliente` (`id`, `tipo_cliente`, `tipo_documento`, `numero_documento`, `nombre_razon_social`, `nombre_comercial`, `direccion`, `telefono`, `correo`, `id_beneficiado`, `created_at`, `updated_at`) VALUES
('d7aa1762-a98f-44ca-a9c5-50623a255413', 'NATURAL', 'CODIGO', '4321', 'pepe perez', NULL, 'av los gatitos', '987654321', 'perez@gmail.com', NULL, '2025-09-30 19:07:06', '2025-09-30 19:07:06');
INSERT INTO `cliente` (`id`, `tipo_cliente`, `tipo_documento`, `numero_documento`, `nombre_razon_social`, `nombre_comercial`, `direccion`, `telefono`, `correo`, `id_beneficiado`, `created_at`, `updated_at`) VALUES
('e5f6a7b8-c9d0-4e1f-2a3b-4c5d6e7f8a9b', 'JURIDICO', 'RUC', '20333444556', 'Clínica Vida y Salud S.A.C.', 'Vida Salud', 'Av. Ejercito 670, Yanahuara', NULL, NULL, NULL, '2025-09-16 12:00:00', NULL);
INSERT INTO `cliente` (`id`, `tipo_cliente`, `tipo_documento`, `numero_documento`, `nombre_razon_social`, `nombre_comercial`, `direccion`, `telefono`, `correo`, `id_beneficiado`, `created_at`, `updated_at`) VALUES
('f6a7b8c9-d0e1-4f2a-3b4c-5d6e7f8a9b0c', 'JURIDICO', 'RUC', '20444555667', 'Supermercados El Sol S.A.', 'SolMarket', 'Av. Grau 1500, Piura', NULL, NULL, NULL, '2025-09-16 12:00:00', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `colegiado_asignaciones`
--

CREATE TABLE `colegiado_asignaciones` (
  `id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `colegiado_id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `categoria_id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `cuadrilla_id` char(36) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `instrumento_id` char(36) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `rol_especifico` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `fecha_asignacion` date NOT NULL,
  `fecha_fin` date DEFAULT NULL,
  `activa` tinyint DEFAULT '1',
  `observaciones` text COLLATE utf8mb4_general_ci,
  `asignado_por` char(36) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `colegiado_auth`
--

CREATE TABLE `colegiado_auth` (
  `id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `username` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `email` varchar(150) COLLATE utf8mb4_general_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `active` tinyint DEFAULT '1',
  `role_id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `email_verified` tinyint DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `update_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `colegiado_auth`
--

INSERT INTO `colegiado_auth` (`id`, `username`, `email`, `password`, `active`, `role_id`, `email_verified`, `created_at`, `update_at`) VALUES
('1e5e0e1e-4c7d-4b9d-8304-e063ca95be8d', 'zesquivias', 'zarella_esquivia@yahoo.com', '9e620e4537688830b2b312c279dde852b2b3c3d3d5f47e639d477a5b3c3d3d3', 1, '550e8400-e29b-41d4-a716-446655440003', 0, '2025-09-13 03:18:52', '2025-09-13 03:18:52');
INSERT INTO `colegiado_auth` (`id`, `username`, `email`, `password`, `active`, `role_id`, `email_verified`, `created_at`, `update_at`) VALUES
('215e4136-7acb-443d-bce5-98a517b27a56', 'crengifo', 'cosmerengifo@hotmail.com', '2276c3f45743383973583b0fa2ca98cf41fb067ab16daf017966465d95cdfd87', 1, '550e8400-e29b-41d4-a716-446655440003', 0, '2025-09-13 03:12:16', '2025-09-13 03:12:16');
INSERT INTO `colegiado_auth` (`id`, `username`, `email`, `password`, `active`, `role_id`, `email_verified`, `created_at`, `update_at`) VALUES
('240d7b1b-992d-4163-8509-070ef7a32ca9', 'jzuñiga', 'jzuniga@gmail.com', 'e6d47c83a57d7f81d2b312c279dde852b2b3c3d3d5f47e639d477a5b3c3d3d3', 1, '550e8400-e29b-41d4-a716-446655440003', 0, '2025-09-13 03:15:25', '2025-09-13 03:15:25');
INSERT INTO `colegiado_auth` (`id`, `username`, `email`, `password`, `active`, `role_id`, `email_verified`, `created_at`, `update_at`) VALUES
('281634e9-f9f1-404e-84b9-68a24cc207b7', 'kvilca', 'kvilca@roomstudio.pe', '$2a$12$lN8kBVi8uvJjuyQaG7z3/.52mPvEL1n1yE1x5VOjRZkPMxB4r5THC', 1, '550e8400-e29b-41d4-a716-446655440003', 0, '2025-09-16 02:38:12', '2025-09-16 02:38:12');
INSERT INTO `colegiado_auth` (`id`, `username`, `email`, `password`, `active`, `role_id`, `email_verified`, `created_at`, `update_at`) VALUES
('295b0330-a642-4827-a097-a76e663d1cc3', 'fsuarez', 'fyesenia@hotmail.com', '6120e9e79575f4beb2b312c279dde852b2b3c3d3d5f47e639d477a5b3c3d3d3', 1, '550e8400-e29b-41d4-a716-446655440003', 0, '2025-09-13 02:57:39', '2025-09-13 02:57:39');
INSERT INTO `colegiado_auth` (`id`, `username`, `email`, `password`, `active`, `role_id`, `email_verified`, `created_at`, `update_at`) VALUES
('2a237112-bb09-4415-a280-ab06c7b707cf', 'oramos', 'oramosh10@hotmail.com', '29d951b25695ff7d2b0876ada40b0d21fcf61e74d9d93d477a5b3c3d3d3d3d3', 1, '550e8400-e29b-41d4-a716-446655440003', 0, '2025-09-13 03:18:52', '2025-09-13 03:18:52');
INSERT INTO `colegiado_auth` (`id`, `username`, `email`, `password`, `active`, `role_id`, `email_verified`, `created_at`, `update_at`) VALUES
('2ade226f-131e-401c-b5d1-6daafc19b9ac', 'áugarte', 'a_ugarte@hotmail.com', '583fe7a5c76d4c75b2b312c279dde852b2b3c3d3d5f47e639d477a5b3c3d3d3', 1, '550e8400-e29b-41d4-a716-446655440003', 0, '2025-09-13 03:18:52', '2025-09-13 03:18:52');
INSERT INTO `colegiado_auth` (`id`, `username`, `email`, `password`, `active`, `role_id`, `email_verified`, `created_at`, `update_at`) VALUES
('317144e5-b3ba-45bf-b442-87fc497b6824', 'jalarcon', 'jmam23@hotmail.com', '7b5fe638bc12cfb340981f9678d6ec2a7f398a9a8469853d8bdf76bac24fd825', 1, '550e8400-e29b-41d4-a716-446655440003', 0, '2025-09-13 03:14:51', '2025-09-13 03:14:51');
INSERT INTO `colegiado_auth` (`id`, `username`, `email`, `password`, `active`, `role_id`, `email_verified`, `created_at`, `update_at`) VALUES
('31a8201f-7e96-427f-bac4-48fae462c8dc', 'mgarcía', 'nuevo.hermano@hsma.com', '$2a$12$2mjty.uXpuQPYFvdrZPJnOSByReefGgwXn/ngPDZrkVuCZElUiO1C', 1, '550e8400-e29b-41d4-a716-446655440003', 0, '2025-10-02 15:44:23', '2025-10-02 15:44:23');
INSERT INTO `colegiado_auth` (`id`, `username`, `email`, `password`, `active`, `role_id`, `email_verified`, `created_at`, `update_at`) VALUES
('3b74f6fb-34a0-426b-8fb5-0be9891eacec', 'dmonroy', 'milysu29_7@hotmail.com', 'c6c4daca5b652830d5bf917ba99d864d1870834c299716b9d989a944dad84e3e', 1, '550e8400-e29b-41d4-a716-446655440003', 0, '2025-09-13 03:18:52', '2025-09-13 03:18:52');
INSERT INTO `colegiado_auth` (`id`, `username`, `email`, `password`, `active`, `role_id`, `email_verified`, `created_at`, `update_at`) VALUES
('428105db-3d2b-49fd-ae13-b50e4b20cd92', 'jcahuana', 'jcahuanas@hotmail.com', '809a0fcefefe483e95f0f14143776073f96e2e620d67e034e2d121b7d3de3f1d', 1, '550e8400-e29b-41d4-a716-446655440003', 0, '2025-09-13 03:14:51', '2025-09-13 03:14:51');
INSERT INTO `colegiado_auth` (`id`, `username`, `email`, `password`, `active`, `role_id`, `email_verified`, `created_at`, `update_at`) VALUES
('6771bf7b-53ce-4f4b-abf7-e514ea2f40fb', 'cdelgado', 'crdb23@hotmail.com', 'a022dacbfa1876c1b2b312c279dde852b2b3c3d3d5f47e639d477a5b3c3d3d3', 1, '550e8400-e29b-41d4-a716-446655440003', 0, '2025-09-13 03:14:51', '2025-09-13 03:14:51');
INSERT INTO `colegiado_auth` (`id`, `username`, `email`, `password`, `active`, `role_id`, `email_verified`, `created_at`, `update_at`) VALUES
('6f80be93-cfd9-4ae1-8d85-1bdfee466f62', 'jcutire', 'jhonycutire@hotmail.com', '62d9d800a60a34144047d0e25aef4385639dcb4d29fc3edcebf4acef8f18e23b', 1, '550e8400-e29b-41d4-a716-446655440003', 0, '2025-09-13 02:57:39', '2025-09-13 02:57:39');
INSERT INTO `colegiado_auth` (`id`, `username`, `email`, `password`, `active`, `role_id`, `email_verified`, `created_at`, `update_at`) VALUES
('724efabb-5135-4c72-98ba-b90b9be5d958', 'clujan', 'clujanh@hotmail.com', '56b77e4fb72d54eeac448f30c7f7c593469456c9683d8f6af61129f7a29a0a0f', 1, '550e8400-e29b-41d4-a716-446655440003', 0, '2025-09-13 03:11:28', '2025-09-13 03:11:28');
INSERT INTO `colegiado_auth` (`id`, `username`, `email`, `password`, `active`, `role_id`, `email_verified`, `created_at`, `update_at`) VALUES
('727f7799-cb28-4cbf-9858-ee4d843f60e5', 'gllosa', 'gllosa@roomstudio.pe', '$2a$12$rJx4He.lEeUH5SdU7pxukee4w6n2iq2CZ1yoYqa1gL55267KrYXlO', 1, '550e8400-e29b-41d4-a716-446655440003', 0, '2025-09-16 23:28:23', '2025-09-16 23:28:23');
INSERT INTO `colegiado_auth` (`id`, `username`, `email`, `password`, `active`, `role_id`, `email_verified`, `created_at`, `update_at`) VALUES
('7c204fde-f30a-445c-939b-2a088b14e6a9', 'rmayta', 'romas_68@hotmail.com', '30c3b0516cdfd18a634dc3440913446d9e3946d650f3aeb2dde64dc7b60d8572', 1, '550e8400-e29b-41d4-a716-446655440003', 0, '2025-09-13 03:15:26', '2025-09-13 03:15:26');
INSERT INTO `colegiado_auth` (`id`, `username`, `email`, `password`, `active`, `role_id`, `email_verified`, `created_at`, `update_at`) VALUES
('868df85c-b603-43da-8ce6-20786fdfbb4a', 'schirinos', 'schirinosm@gmail.com', '3c92eb2b74417af708f7035fc1c12b49adf05be76b9359d2f176b0a9a0bcad0b', 1, '550e8400-e29b-41d4-a716-446655440003', 0, '2025-09-13 03:14:51', '2025-09-13 03:14:51');
INSERT INTO `colegiado_auth` (`id`, `username`, `email`, `password`, `active`, `role_id`, `email_verified`, `created_at`, `update_at`) VALUES
('889f3d4c-675a-4cdc-a1ff-a3f349f4ea9e', 'wmidolo', 'wmidoloramos@gmail.com', '44d4a2e331d13bca3d7267fe645d0bd7b1c8b8852298ef1cc2f580a784d52633', 1, '550e8400-e29b-41d4-a716-446655440003', 0, '2025-09-13 03:00:32', '2025-09-13 03:00:32');
INSERT INTO `colegiado_auth` (`id`, `username`, `email`, `password`, `active`, `role_id`, `email_verified`, `created_at`, `update_at`) VALUES
('90901de7-0348-4d34-8ff7-095ef1e232e6', 'mcandia', 'mcandia2801@gmail.com', '8044860226471afd29271d17cba34d54a6792c84a2d22d4e58b7eed85f20ad55', 1, '550e8400-e29b-41d4-a716-446655440003', 0, '2025-09-13 03:14:51', '2025-09-13 03:14:51');
INSERT INTO `colegiado_auth` (`id`, `username`, `email`, `password`, `active`, `role_id`, `email_verified`, `created_at`, `update_at`) VALUES
('9bf8b400-53f3-49a6-a5dc-ed7eb79bf7d2', 'eitucayasi', 'betty271010@hotmail.com', 'f799ddb083222a962a99b7059094b33b1d0537e74cff458d9bb72ae435d7acbe', 1, '550e8400-e29b-41d4-a716-446655440003', 0, '2025-09-13 03:18:52', '2025-09-13 03:18:52');
INSERT INTO `colegiado_auth` (`id`, `username`, `email`, `password`, `active`, `role_id`, `email_verified`, `created_at`, `update_at`) VALUES
('9da952fd-e01c-4f5d-bd95-eef3ea8a1bd9', 'mquispe', 'majoquivi@gmail.com', '93109adc08a6ee0d3d0537e74cff458d9bb72ae435d7acbe', 1, '550e8400-e29b-41d4-a716-446655440003', 0, '2025-09-13 03:14:51', '2025-09-13 03:14:51');
INSERT INTO `colegiado_auth` (`id`, `username`, `email`, `password`, `active`, `role_id`, `email_verified`, `created_at`, `update_at`) VALUES
('9f7e052d-26a3-4cf0-a294-f8f610c84ba0', 'jbeltran', 'jbeltran@gmail.com', '2cb2781e5d7d7f3d2b0876ada40b0d21fcf61e74d9d93d477a5b3c3d3d3d3d3', 1, '550e8400-e29b-41d4-a716-446655440003', 0, '2025-09-13 02:57:39', '2025-09-13 03:05:37');
INSERT INTO `colegiado_auth` (`id`, `username`, `email`, `password`, `active`, `role_id`, `email_verified`, `created_at`, `update_at`) VALUES
('a972399f-a4bd-468e-961d-9ae0b7e864b5', 'equispe', 'namaste_daniel@hotmail.com', 'e5781978aa628d69490adbb97386a9f30d08204c6d525e4667ccf58388bbc2ec', 1, '550e8400-e29b-41d4-a716-446655440003', 0, '2025-09-13 03:14:51', '2025-09-13 03:14:51');
INSERT INTO `colegiado_auth` (`id`, `username`, `email`, `password`, `active`, `role_id`, `email_verified`, `created_at`, `update_at`) VALUES
('aabca595-9d3c-4521-99b1-fb249247ab00', 'mlaines', 'carlolainesm@hotmail.com', 'fb6353cdcae0c3a531f312a2b11cc83465b6afe8925d bbbaa8bbfdf61909c321', 1, '550e8400-e29b-41d4-a716-446655440003', 0, '2025-09-13 03:14:51', '2025-09-13 03:14:51');
INSERT INTO `colegiado_auth` (`id`, `username`, `email`, `password`, `active`, `role_id`, `email_verified`, `created_at`, `update_at`) VALUES
('ab5a90a6-d6d5-47f8-8923-646b61003c14', 'locharan', 'lizocharane@yahoo.es', '12b05a8feba9c9c1b2b312c279dde852b2b3c3d3d5f47e639d477a5b3c3d3d3', 1, '550e8400-e29b-41d4-a716-446655440003', 0, '2025-09-13 02:57:39', '2025-09-13 02:57:39');
INSERT INTO `colegiado_auth` (`id`, `username`, `email`, `password`, `active`, `role_id`, `email_verified`, `created_at`, `update_at`) VALUES
('ae5a48f4-b94e-4deb-bf6e-6a1e5dc6e6c2', 'atorres', 'nuevo.hermano3@hsma.com', '$2a$12$8TkQTysDe9tmmI/lEfED2e7nX5n08SnnDUb.lrmV9SJwzhV0DQRBW', 1, '550e8400-e29b-41d4-a716-446655440003', 0, '2025-10-02 15:45:13', '2025-10-02 15:45:13');
INSERT INTO `colegiado_auth` (`id`, `username`, `email`, `password`, `active`, `role_id`, `email_verified`, `created_at`, `update_at`) VALUES
('b1635a12-c71b-47ad-9d86-6d47bbe42bbd', 'walbarracin', 'walbarra@gmail.com', 'afa435004e9941f3b2b312c279dde852b2b3c3d3d5f47e639d477a5b3c3d3d3', 1, '550e8400-e29b-41d4-a716-446655440003', 0, '2025-09-13 03:14:51', '2025-09-13 03:14:51');
INSERT INTO `colegiado_auth` (`id`, `username`, `email`, `password`, `active`, `role_id`, `email_verified`, `created_at`, `update_at`) VALUES
('bae59c09-7117-495b-a6c4-41f435c58a64', 'crivera', 'cprch@yahoo.com', 'f1ce364d59d026d3d2efbbd4872917ae43a149394d0595dd72578d27311a7d7c', 1, '550e8400-e29b-41d4-a716-446655440003', 0, '2025-09-13 03:14:51', '2025-09-13 03:14:51');
INSERT INTO `colegiado_auth` (`id`, `username`, `email`, `password`, `active`, `role_id`, `email_verified`, `created_at`, `update_at`) VALUES
('c49a0f13-c094-40e6-bffe-012f5d19156b', 'lmedina', 'fernandomedinapinto@gmail.com', '325ed7721ff7452849f724c90e54b5614ca0d5a68f1b3185e5e368a5fc7424d2', 1, '550e8400-e29b-41d4-a716-446655440003', 0, '2025-09-13 03:00:32', '2025-09-13 03:00:32');
INSERT INTO `colegiado_auth` (`id`, `username`, `email`, `password`, `active`, `role_id`, `email_verified`, `created_at`, `update_at`) VALUES
('d7aa1762-a98f-44ca-a9c5-50623a255413', 'pperez', 'perez@gmail.com', '$2a$12$zzIGCu0TTlSn2Aw912Jgge8q1FtLVQfFX/uJYIApkRlwewXI4hCG2', 1, '550e8400-e29b-41d4-a716-446655440003', 0, '2025-09-11 21:59:37', '2025-09-11 21:59:37');
INSERT INTO `colegiado_auth` (`id`, `username`, `email`, `password`, `active`, `role_id`, `email_verified`, `created_at`, `update_at`) VALUES
('d8a08308-ea57-4763-824d-80858198680e', 'aticona', 'aticona@roomstudio.pe', '$2a$12$CFgwcNeb6j1dLgvLf6ZHeeEnjMKczWY/qtHiwU7N7seJStdop31sq', 1, '550e8400-e29b-41d4-a716-446655440003', 0, '2025-09-16 02:09:00', '2025-09-16 02:09:00');
INSERT INTO `colegiado_auth` (`id`, `username`, `email`, `password`, `active`, `role_id`, `email_verified`, `created_at`, `update_at`) VALUES
('e8d2d27e-e938-4f41-bceb-1c54f25058d6', 'irodriguez', 'ingridadm2008@gmail.com', '5a3c0764f56a1fe4b2b312c279dde852b2b3c3d3d5f47e639d477a5b3c3d3d3', 1, '550e8400-e29b-41d4-a716-446655440003', 0, '2025-09-13 03:18:52', '2025-09-13 03:18:52');
INSERT INTO `colegiado_auth` (`id`, `username`, `email`, `password`, `active`, `role_id`, `email_verified`, `created_at`, `update_at`) VALUES
('f1095405-aaac-4800-84cf-e478e94786e7', 'cmendoza', 'nuevo.hermano2@hsma.com', '$2a$12$bFbyEX7TV1.IqviDn2OP6.6ScF8yrs6S0C4l92ctI0qN1lo4USOUu', 1, '550e8400-e29b-41d4-a716-446655440003', 0, '2025-10-02 15:44:52', '2025-10-02 15:44:52');
INSERT INTO `colegiado_auth` (`id`, `username`, `email`, `password`, `active`, `role_id`, `email_verified`, `created_at`, `update_at`) VALUES
('f6a72ef6-302f-4403-b5d8-cc41606eb162', 'apinto', 'noemail@example.com', '6095a3e5d8bc91fc0bff893d9158be77b8b8a9f0e218e2eee83af09d2c2617a1', 1, '550e8400-e29b-41d4-a716-446655440003', 0, '2025-09-13 03:05:54', '2025-09-13 03:05:54');
INSERT INTO `colegiado_auth` (`id`, `username`, `email`, `password`, `active`, `role_id`, `email_verified`, `created_at`, `update_at`) VALUES
('fa532329-87a5-4305-931c-5d8e011ecff9', 'mbenavides', 'marice_be@yahoo.com', '32019d7b10cd8402b4a243a5079d4a96495e40ef04d2d5d052e9f5173b2e0057', 1, '550e8400-e29b-41d4-a716-446655440003', 0, '2025-09-13 03:18:52', '2025-09-13 03:18:52');
INSERT INTO `colegiado_auth` (`id`, `username`, `email`, `password`, `active`, `role_id`, `email_verified`, `created_at`, `update_at`) VALUES
('fa929600-6f54-49a3-8a4d-529c135d1fb9', 'ccallo', 'notiene@gmail.com', '6e9f16bf8f782b9e2dd39c7b6abecf3560a8801365c5145cf3f6a1c239ad96ca', 1, '550e8400-e29b-41d4-a716-446655440003', 0, '2025-09-13 03:14:51', '2025-09-13 03:14:51');
INSERT INTO `colegiado_auth` (`id`, `username`, `email`, `password`, `active`, `role_id`, `email_verified`, `created_at`, `update_at`) VALUES
('fca5840b-601e-4a5a-adb6-ebd26668ea61', 'lcuno', 'lcuno@gmail.com', 'bb93103de45e3bdaba1b92687bc199be8b513a6a58242f43405e59d8b340f275', 1, '550e8400-e29b-41d4-a716-446655440003', 0, '2025-09-13 03:18:52', '2025-09-13 03:18:52');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `colegiado_categorias`
--

CREATE TABLE `colegiado_categorias` (
  `id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `nombre` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `descripcion` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `requiere_pago` tinyint DEFAULT '1',
  `es_categoria_base` tinyint DEFAULT '0',
  `es_especializacion` tinyint DEFAULT '0',
  `nivel_jerarquia` int DEFAULT '1',
  `categoria_padre_id` char(36) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `orden_display` int DEFAULT '0',
  `activa` tinyint DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `colegiado_categorias`
--

INSERT INTO `colegiado_categorias` (`id`, `nombre`, `descripcion`, `requiere_pago`, `es_categoria_base`, `es_especializacion`, `nivel_jerarquia`, `categoria_padre_id`, `orden_display`, `activa`, `created_at`, `updated_at`) VALUES
('91d49286-9f8a-11f0-b51d-c142075dbea1', 'aspirantes', 'Categoría base obligatoria para todos los hermanos', 1, 1, 0, 1, NULL, 1, 1, '2025-10-02 12:23:14', '2025-10-02 12:23:14');
INSERT INTO `colegiado_categorias` (`id`, `nombre`, `descripcion`, `requiere_pago`, `es_categoria_base`, `es_especializacion`, `nivel_jerarquia`, `categoria_padre_id`, `orden_display`, `activa`, `created_at`, `updated_at`) VALUES
('91d4cddc-9f8a-11f0-b51d-c142075dbea1', 'niños/jóvenes', 'Categoría especial sin obligaciones de pago (menores de 18)', 0, 0, 0, 0, NULL, 0, 1, '2025-10-02 12:23:14', '2025-10-02 12:23:14');
INSERT INTO `colegiado_categorias` (`id`, `nombre`, `descripcion`, `requiere_pago`, `es_categoria_base`, `es_especializacion`, `nivel_jerarquia`, `categoria_padre_id`, `orden_display`, `activa`, `created_at`, `updated_at`) VALUES
('91d4d124-9f8a-11f0-b51d-c142075dbea1', 'hermanos activos', 'Hermanos con plenos derechos y obligaciones', 1, 0, 0, 2, NULL, 2, 1, '2025-10-02 12:23:14', '2025-10-02 12:23:14');
INSERT INTO `colegiado_categorias` (`id`, `nombre`, `descripcion`, `requiere_pago`, `es_categoria_base`, `es_especializacion`, `nivel_jerarquia`, `categoria_padre_id`, `orden_display`, `activa`, `created_at`, `updated_at`) VALUES
('91d4d246-9f8a-11f0-b51d-c142075dbea1', 'cuadrillas cantoras', 'Hermanos dedicados al canto durante las procesiones', 1, 0, 1, 3, NULL, 10, 1, '2025-10-02 12:23:14', '2025-10-02 12:23:14');
INSERT INTO `colegiado_categorias` (`id`, `nombre`, `descripcion`, `requiere_pago`, `es_categoria_base`, `es_especializacion`, `nivel_jerarquia`, `categoria_padre_id`, `orden_display`, `activa`, `created_at`, `updated_at`) VALUES
('91d4d372-9f8a-11f0-b51d-c142075dbea1', 'cuadrillas saumadoras', 'Hermanos encargados del sahumerio', 1, 0, 1, 3, NULL, 11, 1, '2025-10-02 12:23:14', '2025-10-02 12:23:14');
INSERT INTO `colegiado_categorias` (`id`, `nombre`, `descripcion`, `requiere_pago`, `es_categoria_base`, `es_especializacion`, `nivel_jerarquia`, `categoria_padre_id`, `orden_display`, `activa`, `created_at`, `updated_at`) VALUES
('91d4d480-9f8a-11f0-b51d-c142075dbea1', 'cuadrillas cargadores', 'Hermanos cargadores organizados en cuadrillas numeradas', 1, 0, 1, 3, NULL, 12, 1, '2025-10-02 12:23:14', '2025-10-02 12:23:14');
INSERT INTO `colegiado_categorias` (`id`, `nombre`, `descripcion`, `requiere_pago`, `es_categoria_base`, `es_especializacion`, `nivel_jerarquia`, `categoria_padre_id`, `orden_display`, `activa`, `created_at`, `updated_at`) VALUES
('91d4d584-9f8a-11f0-b51d-c142075dbea1', 'cuadrillas banda', 'Hermanos músicos de la banda de la hermandad', 1, 0, 1, 3, NULL, 13, 1, '2025-10-02 12:23:14', '2025-10-02 12:23:14');
INSERT INTO `colegiado_categorias` (`id`, `nombre`, `descripcion`, `requiere_pago`, `es_categoria_base`, `es_especializacion`, `nivel_jerarquia`, `categoria_padre_id`, `orden_display`, `activa`, `created_at`, `updated_at`) VALUES
('91d4d700-9f8a-11f0-b51d-c142075dbea1', 'cuadrillas custodios', 'Hermanos encargados de la custodia y seguridad', 1, 0, 1, 3, NULL, 14, 1, '2025-10-02 12:23:14', '2025-10-02 12:23:14');
INSERT INTO `colegiado_categorias` (`id`, `nombre`, `descripcion`, `requiere_pago`, `es_categoria_base`, `es_especializacion`, `nivel_jerarquia`, `categoria_padre_id`, `orden_display`, `activa`, `created_at`, `updated_at`) VALUES
('91d4d818-9f8a-11f0-b51d-c142075dbea1', 'cuadrillas descalzas', 'Hermanos que participan descalzos en las procesiones', 1, 0, 1, 3, NULL, 15, 1, '2025-10-02 12:23:14', '2025-10-02 12:23:14');
INSERT INTO `colegiado_categorias` (`id`, `nombre`, `descripcion`, `requiere_pago`, `es_categoria_base`, `es_especializacion`, `nivel_jerarquia`, `categoria_padre_id`, `orden_display`, `activa`, `created_at`, `updated_at`) VALUES
('91d4d8fe-9f8a-11f0-b51d-c142075dbea1', 'tesorero', 'Cargo administrativo - Tesorero de la hermandad', 1, 0, 1, 4, NULL, 20, 1, '2025-10-02 12:23:14', '2025-10-02 12:23:14');
INSERT INTO `colegiado_categorias` (`id`, `nombre`, `descripcion`, `requiere_pago`, `es_categoria_base`, `es_especializacion`, `nivel_jerarquia`, `categoria_padre_id`, `orden_display`, `activa`, `created_at`, `updated_at`) VALUES
('91d4d9da-9f8a-11f0-b51d-c142075dbea1', 'secretario', 'Cargo administrativo - Secretario de la hermandad', 1, 0, 1, 4, NULL, 21, 1, '2025-10-02 12:23:14', '2025-10-02 12:23:14');
INSERT INTO `colegiado_categorias` (`id`, `nombre`, `descripcion`, `requiere_pago`, `es_categoria_base`, `es_especializacion`, `nivel_jerarquia`, `categoria_padre_id`, `orden_display`, `activa`, `created_at`, `updated_at`) VALUES
('91d4dac0-9f8a-11f0-b51d-c142075dbea1', 'vocal', 'Cargo administrativo - Vocal de la hermandad', 1, 0, 1, 4, NULL, 22, 1, '2025-10-02 12:23:14', '2025-10-02 12:23:14');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `colegiado_colegiacion`
--

CREATE TABLE `colegiado_colegiacion` (
  `colegiado_id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `fecha_colegiacion` date NOT NULL,
  `codigo_colegiacion` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `fecha_colegiatura_regional` date DEFAULT NULL,
  `codigo_colegiatura_regional` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `colegiado_colegiacion`
--

INSERT INTO `colegiado_colegiacion` (`colegiado_id`, `fecha_colegiacion`, `codigo_colegiacion`, `fecha_colegiatura_regional`, `codigo_colegiatura_regional`) VALUES
('d7aa1762-a98f-44ca-a9c5-50623a255413', '2025-09-11', '54321', '2025-09-11', '1234');
INSERT INTO `colegiado_colegiacion` (`colegiado_id`, `fecha_colegiacion`, `codigo_colegiacion`, `fecha_colegiatura_regional`, `codigo_colegiatura_regional`) VALUES
('295b0330-a642-4827-a097-a76e663d1cc3', '2010-04-27', '21', '2021-01-01', NULL);
INSERT INTO `colegiado_colegiacion` (`colegiado_id`, `fecha_colegiacion`, `codigo_colegiacion`, `fecha_colegiatura_regional`, `codigo_colegiatura_regional`) VALUES
('9f7e052d-26a3-4cf0-a294-f8f610c84ba0', '2010-04-27', '24', '2021-01-01', NULL);
INSERT INTO `colegiado_colegiacion` (`colegiado_id`, `fecha_colegiacion`, `codigo_colegiacion`, `fecha_colegiatura_regional`, `codigo_colegiatura_regional`) VALUES
('ab5a90a6-d6d5-47f8-8923-646b61003c14', '2007-03-12', '752', '1986-11-05', NULL);
INSERT INTO `colegiado_colegiacion` (`colegiado_id`, `fecha_colegiacion`, `codigo_colegiacion`, `fecha_colegiatura_regional`, `codigo_colegiatura_regional`) VALUES
('6f80be93-cfd9-4ae1-8d85-1bdfee466f62', '2007-03-12', '753', '2003-07-23', NULL);
INSERT INTO `colegiado_colegiacion` (`colegiado_id`, `fecha_colegiacion`, `codigo_colegiacion`, `fecha_colegiatura_regional`, `codigo_colegiatura_regional`) VALUES
('c49a0f13-c094-40e6-bffe-012f5d19156b', '2007-03-12', '754', '2003-01-23', NULL);
INSERT INTO `colegiado_colegiacion` (`colegiado_id`, `fecha_colegiacion`, `codigo_colegiacion`, `fecha_colegiatura_regional`, `codigo_colegiatura_regional`) VALUES
('889f3d4c-675a-4cdc-a1ff-a3f349f4ea9e', '2002-10-02', '755', '1999-01-28', NULL);
INSERT INTO `colegiado_colegiacion` (`colegiado_id`, `fecha_colegiacion`, `codigo_colegiacion`, `fecha_colegiatura_regional`, `codigo_colegiatura_regional`) VALUES
('f6a72ef6-302f-4403-b5d8-cc41606eb162', '2007-03-12', '776', '2004-01-29', NULL);
INSERT INTO `colegiado_colegiacion` (`colegiado_id`, `fecha_colegiacion`, `codigo_colegiacion`, `fecha_colegiatura_regional`, `codigo_colegiatura_regional`) VALUES
('724efabb-5135-4c72-98ba-b90b9be5d958', '2007-03-12', '777', '2003-10-30', NULL);
INSERT INTO `colegiado_colegiacion` (`colegiado_id`, `fecha_colegiacion`, `codigo_colegiacion`, `fecha_colegiatura_regional`, `codigo_colegiatura_regional`) VALUES
('215e4136-7acb-443d-bce5-98a517b27a56', '2007-03-12', '778', '2003-01-23', NULL);
INSERT INTO `colegiado_colegiacion` (`colegiado_id`, `fecha_colegiacion`, `codigo_colegiacion`, `fecha_colegiatura_regional`, `codigo_colegiatura_regional`) VALUES
('bae59c09-7117-495b-a6c4-41f435c58a64', '2007-03-12', '779', '1995-11-16', NULL);
INSERT INTO `colegiado_colegiacion` (`colegiado_id`, `fecha_colegiacion`, `codigo_colegiacion`, `fecha_colegiatura_regional`, `codigo_colegiatura_regional`) VALUES
('6771bf7b-53ce-4f4b-abf7-e514ea2f40fb', '2007-03-12', '780', '2004-01-29', NULL);
INSERT INTO `colegiado_colegiacion` (`colegiado_id`, `fecha_colegiacion`, `codigo_colegiacion`, `fecha_colegiatura_regional`, `codigo_colegiatura_regional`) VALUES
('aabca595-9d3c-4521-99b1-fb249247ab00', '2007-03-12', '781', '2002-06-20', NULL);
INSERT INTO `colegiado_colegiacion` (`colegiado_id`, `fecha_colegiacion`, `codigo_colegiacion`, `fecha_colegiatura_regional`, `codigo_colegiatura_regional`) VALUES
('428105db-3d2b-49fd-ae13-b50e4b20cd92', '2007-03-12', '782', '2005-01-07', NULL);
INSERT INTO `colegiado_colegiacion` (`colegiado_id`, `fecha_colegiacion`, `codigo_colegiacion`, `fecha_colegiatura_regional`, `codigo_colegiatura_regional`) VALUES
('9da952fd-e01c-4f5d-bd95-eef3ea8a1bd9', '2007-03-12', '783', '2000-01-13', NULL);
INSERT INTO `colegiado_colegiacion` (`colegiado_id`, `fecha_colegiacion`, `codigo_colegiacion`, `fecha_colegiatura_regional`, `codigo_colegiatura_regional`) VALUES
('fa929600-6f54-49a3-8a4d-529c135d1fb9', '2007-03-12', '784', '2006-12-29', NULL);
INSERT INTO `colegiado_colegiacion` (`colegiado_id`, `fecha_colegiacion`, `codigo_colegiacion`, `fecha_colegiatura_regional`, `codigo_colegiatura_regional`) VALUES
('90901de7-0348-4d34-8ff7-095ef1e232e6', '2007-03-12', '785', '1995-07-13', NULL);
INSERT INTO `colegiado_colegiacion` (`colegiado_id`, `fecha_colegiacion`, `codigo_colegiacion`, `fecha_colegiatura_regional`, `codigo_colegiatura_regional`) VALUES
('a972399f-a4bd-468e-961d-9ae0b7e864b5', '2007-03-12', '786', '2003-11-13', NULL);
INSERT INTO `colegiado_colegiacion` (`colegiado_id`, `fecha_colegiacion`, `codigo_colegiacion`, `fecha_colegiatura_regional`, `codigo_colegiatura_regional`) VALUES
('b1635a12-c71b-47ad-9d86-6d47bbe42bbd', '2007-03-12', '787', '1993-06-24', NULL);
INSERT INTO `colegiado_colegiacion` (`colegiado_id`, `fecha_colegiacion`, `codigo_colegiacion`, `fecha_colegiatura_regional`, `codigo_colegiatura_regional`) VALUES
('317144e5-b3ba-45bf-b442-87fc497b6824', '2007-03-12', '788', '2001-09-06', NULL);
INSERT INTO `colegiado_colegiacion` (`colegiado_id`, `fecha_colegiacion`, `codigo_colegiacion`, `fecha_colegiatura_regional`, `codigo_colegiatura_regional`) VALUES
('868df85c-b603-43da-8ce6-20786fdfbb4a', '2007-03-12', '789', '2003-09-04', NULL);
INSERT INTO `colegiado_colegiacion` (`colegiado_id`, `fecha_colegiacion`, `codigo_colegiacion`, `fecha_colegiatura_regional`, `codigo_colegiatura_regional`) VALUES
('240d7b1b-992d-4163-8509-070ef7a32ca9', '2007-03-12', '790', '2003-09-04', NULL);
INSERT INTO `colegiado_colegiacion` (`colegiado_id`, `fecha_colegiacion`, `codigo_colegiacion`, `fecha_colegiatura_regional`, `codigo_colegiatura_regional`) VALUES
('7c204fde-f30a-445c-939b-2a088b14e6a9', '2007-03-12', '791', '1995-11-02', NULL);
INSERT INTO `colegiado_colegiacion` (`colegiado_id`, `fecha_colegiacion`, `codigo_colegiacion`, `fecha_colegiatura_regional`, `codigo_colegiatura_regional`) VALUES
('fca5840b-601e-4a5a-adb6-ebd26668ea61', '2007-03-12', '792', '2004-10-15', NULL);
INSERT INTO `colegiado_colegiacion` (`colegiado_id`, `fecha_colegiacion`, `codigo_colegiacion`, `fecha_colegiatura_regional`, `codigo_colegiatura_regional`) VALUES
('1e5e0e1e-4c7d-4b9d-8304-e063ca95be8d', '2007-03-12', '793', '2004-01-29', NULL);
INSERT INTO `colegiado_colegiacion` (`colegiado_id`, `fecha_colegiacion`, `codigo_colegiacion`, `fecha_colegiatura_regional`, `codigo_colegiatura_regional`) VALUES
('2a237112-bb09-4415-a280-ab06c7b707cf', '2007-03-12', '794', '1998-09-02', NULL);
INSERT INTO `colegiado_colegiacion` (`colegiado_id`, `fecha_colegiacion`, `codigo_colegiacion`, `fecha_colegiatura_regional`, `codigo_colegiatura_regional`) VALUES
('3b74f6fb-34a0-426b-8fb5-0be9891eacec', '2007-03-12', '795', '2006-10-19', NULL);
INSERT INTO `colegiado_colegiacion` (`colegiado_id`, `fecha_colegiacion`, `codigo_colegiacion`, `fecha_colegiatura_regional`, `codigo_colegiatura_regional`) VALUES
('fa532329-87a5-4305-931c-5d8e011ecff9', '2007-03-12', '796', '2006-10-19', NULL);
INSERT INTO `colegiado_colegiacion` (`colegiado_id`, `fecha_colegiacion`, `codigo_colegiacion`, `fecha_colegiatura_regional`, `codigo_colegiatura_regional`) VALUES
('9bf8b400-53f3-49a6-a5dc-ed7eb79bf7d2', '2007-03-12', '797', '2006-03-17', NULL);
INSERT INTO `colegiado_colegiacion` (`colegiado_id`, `fecha_colegiacion`, `codigo_colegiacion`, `fecha_colegiatura_regional`, `codigo_colegiatura_regional`) VALUES
('2ade226f-131e-401c-b5d1-6daafc19b9ac', '2007-03-12', '798', '2000-10-05', NULL);
INSERT INTO `colegiado_colegiacion` (`colegiado_id`, `fecha_colegiacion`, `codigo_colegiacion`, `fecha_colegiatura_regional`, `codigo_colegiatura_regional`) VALUES
('e8d2d27e-e938-4f41-bceb-1c54f25058d6', '2007-03-12', '799', '2002-06-14', NULL);
INSERT INTO `colegiado_colegiacion` (`colegiado_id`, `fecha_colegiacion`, `codigo_colegiacion`, `fecha_colegiatura_regional`, `codigo_colegiatura_regional`) VALUES
('d8a08308-ea57-4763-824d-80858198680e', '2025-09-15', '666', '2025-09-15', '999');
INSERT INTO `colegiado_colegiacion` (`colegiado_id`, `fecha_colegiacion`, `codigo_colegiacion`, `fecha_colegiatura_regional`, `codigo_colegiatura_regional`) VALUES
('281634e9-f9f1-404e-84b9-68a24cc207b7', '2025-09-15', '444', '2025-09-15', '444');
INSERT INTO `colegiado_colegiacion` (`colegiado_id`, `fecha_colegiacion`, `codigo_colegiacion`, `fecha_colegiatura_regional`, `codigo_colegiatura_regional`) VALUES
('727f7799-cb28-4cbf-9858-ee4d843f60e5', '2025-09-16', '1414', '2025-09-16', '1414');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `colegiado_cuadrillas`
--

CREATE TABLE `colegiado_cuadrillas` (
  `id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `numero_cuadrilla` int NOT NULL,
  `nombre` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `descripcion` text COLLATE utf8mb4_general_ci,
  `categoria_id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `activa` tinyint DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `colegiado_data`
--

CREATE TABLE `colegiado_data` (
  `colegiado_id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `pic_user` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `dni` varchar(15) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `codigo` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `nombres` varchar(150) COLLATE utf8mb4_general_ci NOT NULL,
  `apellidos` varchar(150) COLLATE utf8mb4_general_ci NOT NULL,
  `sexo` enum('M','F','Otro') COLLATE utf8mb4_general_ci DEFAULT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  `lugar_nacimiento` varchar(150) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `region_nacimiento` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `provincia_nacimiento` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `distrito_nacimiento` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `grupo_sanguineo` enum('A+','A-','B+','B-','AB+','AB-','O+','O-','RH+','RH-') COLLATE utf8mb4_general_ci DEFAULT NULL,
  `estado_civil` enum('Soltero','Casado','Viudo','Divorciado','Conviviente') COLLATE utf8mb4_general_ci DEFAULT NULL,
  `licencia_conducir` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `regimen_pension` enum('ONP','AFP','Ninguno') COLLATE utf8mb4_general_ci DEFAULT NULL,
  `telefono` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `celular` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `data_update` tinyint DEFAULT '0',
  `fecha_update` datetime DEFAULT NULL,
  `grupo` int DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `colegiado_data`
--

INSERT INTO `colegiado_data` (`colegiado_id`, `pic_user`, `dni`, `codigo`, `nombres`, `apellidos`, `sexo`, `fecha_nacimiento`, `lugar_nacimiento`, `region_nacimiento`, `provincia_nacimiento`, `distrito_nacimiento`, `grupo_sanguineo`, `estado_civil`, `licencia_conducir`, `regimen_pension`, `telefono`, `celular`, `data_update`, `fecha_update`, `grupo`) VALUES
('1e5e0e1e-4c7d-4b9d-8304-e063ca95be8d', NULL, '40975628', '793', 'Zarella Rocio', 'Esquivias Collantes', 'F', '1981-07-21', 'Arequipa', 'AREQUIPA', NULL, NULL, 'O+', 'Soltero', NULL, NULL, '253093', '993455399', 0, NULL, 0);
INSERT INTO `colegiado_data` (`colegiado_id`, `pic_user`, `dni`, `codigo`, `nombres`, `apellidos`, `sexo`, `fecha_nacimiento`, `lugar_nacimiento`, `region_nacimiento`, `provincia_nacimiento`, `distrito_nacimiento`, `grupo_sanguineo`, `estado_civil`, `licencia_conducir`, `regimen_pension`, `telefono`, `celular`, `data_update`, `fecha_update`, `grupo`) VALUES
('215e4136-7acb-443d-bce5-98a517b27a56', NULL, '40359062', '778', 'Cosme Saúl', 'Rengifo Delgado', 'M', '1979-09-16', 'Arequipa', 'AREQUIPA', NULL, NULL, 'O+', 'Soltero', 'H40359062', NULL, NULL, NULL, 0, NULL, 0);
INSERT INTO `colegiado_data` (`colegiado_id`, `pic_user`, `dni`, `codigo`, `nombres`, `apellidos`, `sexo`, `fecha_nacimiento`, `lugar_nacimiento`, `region_nacimiento`, `provincia_nacimiento`, `distrito_nacimiento`, `grupo_sanguineo`, `estado_civil`, `licencia_conducir`, `regimen_pension`, `telefono`, `celular`, `data_update`, `fecha_update`, `grupo`) VALUES
('240d7b1b-992d-4163-8509-070ef7a32ca9', NULL, '43329614', '790', 'Jesus Antonio', 'Zuñiga Rodriguez', 'M', '1958-06-13', 'Arequipa', 'AREQUIPA', NULL, NULL, 'O+', 'Casado', 'B044656', NULL, '204776', NULL, 0, NULL, 0);
INSERT INTO `colegiado_data` (`colegiado_id`, `pic_user`, `dni`, `codigo`, `nombres`, `apellidos`, `sexo`, `fecha_nacimiento`, `lugar_nacimiento`, `region_nacimiento`, `provincia_nacimiento`, `distrito_nacimiento`, `grupo_sanguineo`, `estado_civil`, `licencia_conducir`, `regimen_pension`, `telefono`, `celular`, `data_update`, `fecha_update`, `grupo`) VALUES
('281634e9-f9f1-404e-84b9-68a24cc207b7', NULL, '48189076', '444', 'Karina', 'Vilca', 'F', '1998-06-24', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '999999999', '999999999', 0, NULL, 0);
INSERT INTO `colegiado_data` (`colegiado_id`, `pic_user`, `dni`, `codigo`, `nombres`, `apellidos`, `sexo`, `fecha_nacimiento`, `lugar_nacimiento`, `region_nacimiento`, `provincia_nacimiento`, `distrito_nacimiento`, `grupo_sanguineo`, `estado_civil`, `licencia_conducir`, `regimen_pension`, `telefono`, `celular`, `data_update`, `fecha_update`, `grupo`) VALUES
('295b0330-a642-4827-a097-a76e663d1cc3', NULL, '40449194', '21', 'Faviola Yesenia', 'Suarez Cruz', 'F', '1980-02-20', 'Arequipa', 'Arequipa', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '963708885', 0, NULL, 0);
INSERT INTO `colegiado_data` (`colegiado_id`, `pic_user`, `dni`, `codigo`, `nombres`, `apellidos`, `sexo`, `fecha_nacimiento`, `lugar_nacimiento`, `region_nacimiento`, `provincia_nacimiento`, `distrito_nacimiento`, `grupo_sanguineo`, `estado_civil`, `licencia_conducir`, `regimen_pension`, `telefono`, `celular`, `data_update`, `fecha_update`, `grupo`) VALUES
('2a237112-bb09-4415-a280-ab06c7b707cf', NULL, '29214319', '794', 'Oscar Nicolas Eugenio', 'Ramos Herrera', 'M', '1957-01-10', 'Arequipa', 'AREQUIPA', NULL, NULL, NULL, 'Casado', 'HA0042462', 'AFP', '(054) 444272', '958633253', 0, NULL, 0);
INSERT INTO `colegiado_data` (`colegiado_id`, `pic_user`, `dni`, `codigo`, `nombres`, `apellidos`, `sexo`, `fecha_nacimiento`, `lugar_nacimiento`, `region_nacimiento`, `provincia_nacimiento`, `distrito_nacimiento`, `grupo_sanguineo`, `estado_civil`, `licencia_conducir`, `regimen_pension`, `telefono`, `celular`, `data_update`, `fecha_update`, `grupo`) VALUES
('2ade226f-131e-401c-b5d1-6daafc19b9ac', NULL, '29658506', '798', 'Ángel Roland', 'Ugarte Concha', 'M', '1975-05-20', 'Arequipa', 'AREQUIPA', NULL, NULL, 'O+', 'Soltero', 'H29658506', NULL, '(054) 283832', '959296415', 0, NULL, 0);
INSERT INTO `colegiado_data` (`colegiado_id`, `pic_user`, `dni`, `codigo`, `nombres`, `apellidos`, `sexo`, `fecha_nacimiento`, `lugar_nacimiento`, `region_nacimiento`, `provincia_nacimiento`, `distrito_nacimiento`, `grupo_sanguineo`, `estado_civil`, `licencia_conducir`, `regimen_pension`, `telefono`, `celular`, `data_update`, `fecha_update`, `grupo`) VALUES
('317144e5-b3ba-45bf-b442-87fc497b6824', NULL, '29722010', '788', 'Juan Manuel', 'Alarcon Mansilla', 'M', '1977-09-30', 'Arequipa', 'AREQUIPA', NULL, NULL, NULL, 'Soltero', 'H29722010', NULL, '(054) 220378', '959221110', 0, NULL, 0);
INSERT INTO `colegiado_data` (`colegiado_id`, `pic_user`, `dni`, `codigo`, `nombres`, `apellidos`, `sexo`, `fecha_nacimiento`, `lugar_nacimiento`, `region_nacimiento`, `provincia_nacimiento`, `distrito_nacimiento`, `grupo_sanguineo`, `estado_civil`, `licencia_conducir`, `regimen_pension`, `telefono`, `celular`, `data_update`, `fecha_update`, `grupo`) VALUES
('31a8201f-7e96-427f-bac4-48fae462c8dc', NULL, '87654321', 'TEST002', 'María Elena', 'García Rodríguez', 'F', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '987654322', NULL, 0, NULL, 0);
INSERT INTO `colegiado_data` (`colegiado_id`, `pic_user`, `dni`, `codigo`, `nombres`, `apellidos`, `sexo`, `fecha_nacimiento`, `lugar_nacimiento`, `region_nacimiento`, `provincia_nacimiento`, `distrito_nacimiento`, `grupo_sanguineo`, `estado_civil`, `licencia_conducir`, `regimen_pension`, `telefono`, `celular`, `data_update`, `fecha_update`, `grupo`) VALUES
('3b74f6fb-34a0-426b-8fb5-0be9891eacec', NULL, '41447616', '795', 'Dina Milagros', 'Monroy Concha', 'F', '1982-07-29', 'Arequipa', 'AREQUIPA', NULL, NULL, 'O+', 'Soltero', NULL, NULL, '(054) 227532', '9345477', 0, NULL, 0);
INSERT INTO `colegiado_data` (`colegiado_id`, `pic_user`, `dni`, `codigo`, `nombres`, `apellidos`, `sexo`, `fecha_nacimiento`, `lugar_nacimiento`, `region_nacimiento`, `provincia_nacimiento`, `distrito_nacimiento`, `grupo_sanguineo`, `estado_civil`, `licencia_conducir`, `regimen_pension`, `telefono`, `celular`, `data_update`, `fecha_update`, `grupo`) VALUES
('428105db-3d2b-49fd-ae13-b50e4b20cd92', NULL, '29657873', '782', 'John Herbert', 'Cahuana Sanchez', 'M', '1971-10-20', 'Arequipa', 'AREQUIPA', NULL, NULL, 'O+', 'Soltero', NULL, NULL, NULL, '932588882', 0, NULL, 0);
INSERT INTO `colegiado_data` (`colegiado_id`, `pic_user`, `dni`, `codigo`, `nombres`, `apellidos`, `sexo`, `fecha_nacimiento`, `lugar_nacimiento`, `region_nacimiento`, `provincia_nacimiento`, `distrito_nacimiento`, `grupo_sanguineo`, `estado_civil`, `licencia_conducir`, `regimen_pension`, `telefono`, `celular`, `data_update`, `fecha_update`, `grupo`) VALUES
('6771bf7b-53ce-4f4b-abf7-e514ea2f40fb', NULL, '40833334', '780', 'Carmen Rosa', 'Delgado Bedoya', 'F', '1981-03-06', 'Arequipa', 'AREQUIPA', NULL, NULL, 'O+', 'Soltero', NULL, NULL, NULL, '982536620', 0, NULL, 0);
INSERT INTO `colegiado_data` (`colegiado_id`, `pic_user`, `dni`, `codigo`, `nombres`, `apellidos`, `sexo`, `fecha_nacimiento`, `lugar_nacimiento`, `region_nacimiento`, `provincia_nacimiento`, `distrito_nacimiento`, `grupo_sanguineo`, `estado_civil`, `licencia_conducir`, `regimen_pension`, `telefono`, `celular`, `data_update`, `fecha_update`, `grupo`) VALUES
('6f80be93-cfd9-4ae1-8d85-1bdfee466f62', NULL, '9667864', '753', 'Jhony Nelson', 'Cutire Meza', 'M', '1962-03-11', 'Arequipa', 'LIMA', NULL, NULL, NULL, 'Divorciado', 'N09667864', NULL, '(054) 7814474', '90286444/ 99404474', 0, NULL, 0);
INSERT INTO `colegiado_data` (`colegiado_id`, `pic_user`, `dni`, `codigo`, `nombres`, `apellidos`, `sexo`, `fecha_nacimiento`, `lugar_nacimiento`, `region_nacimiento`, `provincia_nacimiento`, `distrito_nacimiento`, `grupo_sanguineo`, `estado_civil`, `licencia_conducir`, `regimen_pension`, `telefono`, `celular`, `data_update`, `fecha_update`, `grupo`) VALUES
('724efabb-5135-4c72-98ba-b90b9be5d958', NULL, '41189511', '777', 'Carlo Francesco', 'Lujan Hurtado', 'M', '1984-12-22', 'Arequipa', 'AREQUIPA', NULL, NULL, 'B+', 'Soltero', 'H41189511', NULL, '(054) 283858', NULL, 0, NULL, 0);
INSERT INTO `colegiado_data` (`colegiado_id`, `pic_user`, `dni`, `codigo`, `nombres`, `apellidos`, `sexo`, `fecha_nacimiento`, `lugar_nacimiento`, `region_nacimiento`, `provincia_nacimiento`, `distrito_nacimiento`, `grupo_sanguineo`, `estado_civil`, `licencia_conducir`, `regimen_pension`, `telefono`, `celular`, `data_update`, `fecha_update`, `grupo`) VALUES
('727f7799-cb28-4cbf-9858-ee4d843f60e5', NULL, '78189086', '1414', 'Gianella', 'Llosa', 'F', '2000-12-14', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '987654321', '987654321', 0, NULL, 0);
INSERT INTO `colegiado_data` (`colegiado_id`, `pic_user`, `dni`, `codigo`, `nombres`, `apellidos`, `sexo`, `fecha_nacimiento`, `lugar_nacimiento`, `region_nacimiento`, `provincia_nacimiento`, `distrito_nacimiento`, `grupo_sanguineo`, `estado_civil`, `licencia_conducir`, `regimen_pension`, `telefono`, `celular`, `data_update`, `fecha_update`, `grupo`) VALUES
('7c204fde-f30a-445c-939b-2a088b14e6a9', NULL, '29278948', '791', 'Rodolfo Rolando', 'Mayta Huanca', 'M', '1968-10-20', 'Arequipa', 'AREQUIPA', NULL, NULL, 'RH+', 'Soltero', NULL, NULL, '(054) 274668', '9940254', 0, NULL, 0);
INSERT INTO `colegiado_data` (`colegiado_id`, `pic_user`, `dni`, `codigo`, `nombres`, `apellidos`, `sexo`, `fecha_nacimiento`, `lugar_nacimiento`, `region_nacimiento`, `provincia_nacimiento`, `distrito_nacimiento`, `grupo_sanguineo`, `estado_civil`, `licencia_conducir`, `regimen_pension`, `telefono`, `celular`, `data_update`, `fecha_update`, `grupo`) VALUES
('868df85c-b603-43da-8ce6-20786fdfbb4a', NULL, '8719983', '789', 'Susana Del Rosario', 'Chirinos Merino', 'F', '1959-04-17', 'Lima', 'Lima', NULL, NULL, 'O+', 'Casado', NULL, NULL, '204776', '996499379', 0, NULL, 0);
INSERT INTO `colegiado_data` (`colegiado_id`, `pic_user`, `dni`, `codigo`, `nombres`, `apellidos`, `sexo`, `fecha_nacimiento`, `lugar_nacimiento`, `region_nacimiento`, `provincia_nacimiento`, `distrito_nacimiento`, `grupo_sanguineo`, `estado_civil`, `licencia_conducir`, `regimen_pension`, `telefono`, `celular`, `data_update`, `fecha_update`, `grupo`) VALUES
('889f3d4c-675a-4cdc-a1ff-a3f349f4ea9e', NULL, '29645810', '755', 'Wilfredo Roman', 'Midolo Ramos', 'M', '1974-11-16', 'Arequipa', 'AREQUIPA', NULL, NULL, 'O+', 'Casado', 'HA0003455', 'ONP', NULL, '958577677', 0, NULL, 0);
INSERT INTO `colegiado_data` (`colegiado_id`, `pic_user`, `dni`, `codigo`, `nombres`, `apellidos`, `sexo`, `fecha_nacimiento`, `lugar_nacimiento`, `region_nacimiento`, `provincia_nacimiento`, `distrito_nacimiento`, `grupo_sanguineo`, `estado_civil`, `licencia_conducir`, `regimen_pension`, `telefono`, `celular`, `data_update`, `fecha_update`, `grupo`) VALUES
('90901de7-0348-4d34-8ff7-095ef1e232e6', NULL, '29536863', '785', 'Marlon', 'Candia Huarachi', 'M', '1969-01-28', 'Arequipa', 'AREQUIPA', NULL, NULL, NULL, 'Soltero', NULL, NULL, NULL, '941466528', 0, NULL, 0);
INSERT INTO `colegiado_data` (`colegiado_id`, `pic_user`, `dni`, `codigo`, `nombres`, `apellidos`, `sexo`, `fecha_nacimiento`, `lugar_nacimiento`, `region_nacimiento`, `provincia_nacimiento`, `distrito_nacimiento`, `grupo_sanguineo`, `estado_civil`, `licencia_conducir`, `regimen_pension`, `telefono`, `celular`, `data_update`, `fecha_update`, `grupo`) VALUES
('9bf8b400-53f3-49a6-a5dc-ed7eb79bf7d2', NULL, '29722788', '797', 'Elsa Betty', 'Itucayasi Velasquez', 'F', '1969-10-27', 'Arequipa', NULL, NULL, NULL, 'O+', 'Soltero', NULL, NULL, '(054) 461842', '9313277', 0, NULL, 0);
INSERT INTO `colegiado_data` (`colegiado_id`, `pic_user`, `dni`, `codigo`, `nombres`, `apellidos`, `sexo`, `fecha_nacimiento`, `lugar_nacimiento`, `region_nacimiento`, `provincia_nacimiento`, `distrito_nacimiento`, `grupo_sanguineo`, `estado_civil`, `licencia_conducir`, `regimen_pension`, `telefono`, `celular`, `data_update`, `fecha_update`, `grupo`) VALUES
('9da952fd-e01c-4f5d-bd95-eef3ea8a1bd9', NULL, '4406609', '783', 'Mario Jose', 'Quispe Viza', 'M', '1964-05-04', 'Moquegua', NULL, NULL, NULL, NULL, 'Soltero', NULL, 'ONP', NULL, '953750036', 0, NULL, 0);
INSERT INTO `colegiado_data` (`colegiado_id`, `pic_user`, `dni`, `codigo`, `nombres`, `apellidos`, `sexo`, `fecha_nacimiento`, `lugar_nacimiento`, `region_nacimiento`, `provincia_nacimiento`, `distrito_nacimiento`, `grupo_sanguineo`, `estado_civil`, `licencia_conducir`, `regimen_pension`, `telefono`, `celular`, `data_update`, `fecha_update`, `grupo`) VALUES
('9f7e052d-26a3-4cf0-a294-f8f610c84ba0', NULL, '40771124', '24', 'Juan Samuel', 'Beltran Gomez', 'M', '2021-08-30', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 0);
INSERT INTO `colegiado_data` (`colegiado_id`, `pic_user`, `dni`, `codigo`, `nombres`, `apellidos`, `sexo`, `fecha_nacimiento`, `lugar_nacimiento`, `region_nacimiento`, `provincia_nacimiento`, `distrito_nacimiento`, `grupo_sanguineo`, `estado_civil`, `licencia_conducir`, `regimen_pension`, `telefono`, `celular`, `data_update`, `fecha_update`, `grupo`) VALUES
('a972399f-a4bd-468e-961d-9ae0b7e864b5', NULL, '29665632', '786', 'Esteban Daniel', 'Quispe Obregon', 'M', '1976-01-04', 'Arequipa', 'AREQUIPA', NULL, NULL, 'O+', 'Casado', NULL, NULL, NULL, '958609967', 0, NULL, 0);
INSERT INTO `colegiado_data` (`colegiado_id`, `pic_user`, `dni`, `codigo`, `nombres`, `apellidos`, `sexo`, `fecha_nacimiento`, `lugar_nacimiento`, `region_nacimiento`, `provincia_nacimiento`, `distrito_nacimiento`, `grupo_sanguineo`, `estado_civil`, `licencia_conducir`, `regimen_pension`, `telefono`, `celular`, `data_update`, `fecha_update`, `grupo`) VALUES
('aabca595-9d3c-4521-99b1-fb249247ab00', NULL, '29733905', '781', 'Mario Carlo', 'Laines Morales', 'M', '1977-03-03', 'Arequipa', 'AREQUIPA', NULL, NULL, 'O+', 'Soltero', 'H29733905', NULL, '(054) 254305', NULL, 0, NULL, 0);
INSERT INTO `colegiado_data` (`colegiado_id`, `pic_user`, `dni`, `codigo`, `nombres`, `apellidos`, `sexo`, `fecha_nacimiento`, `lugar_nacimiento`, `region_nacimiento`, `provincia_nacimiento`, `distrito_nacimiento`, `grupo_sanguineo`, `estado_civil`, `licencia_conducir`, `regimen_pension`, `telefono`, `celular`, `data_update`, `fecha_update`, `grupo`) VALUES
('ab5a90a6-d6d5-47f8-8923-646b61003c14', NULL, '29676626', '752', 'Lizbeth Margot', 'Ocharan Escobedo', 'F', '1950-10-17', 'AREQUIPA', 'AREQUIPA', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '958878060', 0, NULL, 0);
INSERT INTO `colegiado_data` (`colegiado_id`, `pic_user`, `dni`, `codigo`, `nombres`, `apellidos`, `sexo`, `fecha_nacimiento`, `lugar_nacimiento`, `region_nacimiento`, `provincia_nacimiento`, `distrito_nacimiento`, `grupo_sanguineo`, `estado_civil`, `licencia_conducir`, `regimen_pension`, `telefono`, `celular`, `data_update`, `fecha_update`, `grupo`) VALUES
('ae5a48f4-b94e-4deb-bf6e-6a1e5dc6e6c2', NULL, '55667788', 'TEST004', 'Ana María', 'Torres Vega', 'F', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '987654324', NULL, 0, NULL, 0);
INSERT INTO `colegiado_data` (`colegiado_id`, `pic_user`, `dni`, `codigo`, `nombres`, `apellidos`, `sexo`, `fecha_nacimiento`, `lugar_nacimiento`, `region_nacimiento`, `provincia_nacimiento`, `distrito_nacimiento`, `grupo_sanguineo`, `estado_civil`, `licencia_conducir`, `regimen_pension`, `telefono`, `celular`, `data_update`, `fecha_update`, `grupo`) VALUES
('b1635a12-c71b-47ad-9d86-6d47bbe42bbd', NULL, '4431042', '787', 'Wilfredo Benito', 'Albarracin Montenegro', 'M', '1971-08-23', 'Tacna', 'AREQUIPA', NULL, NULL, NULL, 'Casado', NULL, NULL, '(054) 272276', '959384724', 0, NULL, 0);
INSERT INTO `colegiado_data` (`colegiado_id`, `pic_user`, `dni`, `codigo`, `nombres`, `apellidos`, `sexo`, `fecha_nacimiento`, `lugar_nacimiento`, `region_nacimiento`, `provincia_nacimiento`, `distrito_nacimiento`, `grupo_sanguineo`, `estado_civil`, `licencia_conducir`, `regimen_pension`, `telefono`, `celular`, `data_update`, `fecha_update`, `grupo`) VALUES
('bae59c09-7117-495b-a6c4-41f435c58a64', NULL, '29606350', '779', 'Claudia Patricia', 'Rivera Chavez', 'F', '1973-01-27', 'Arequipa', 'AREQUIPA', NULL, NULL, 'O+', 'Soltero', NULL, NULL, '(054) 426800', '948482169', 0, NULL, 0);
INSERT INTO `colegiado_data` (`colegiado_id`, `pic_user`, `dni`, `codigo`, `nombres`, `apellidos`, `sexo`, `fecha_nacimiento`, `lugar_nacimiento`, `region_nacimiento`, `provincia_nacimiento`, `distrito_nacimiento`, `grupo_sanguineo`, `estado_civil`, `licencia_conducir`, `regimen_pension`, `telefono`, `celular`, `data_update`, `fecha_update`, `grupo`) VALUES
('c49a0f13-c094-40e6-bffe-012f5d19156b', NULL, '29459634', '754', 'Leoncio Fernando', 'Medina Pinto', 'M', '1960-12-06', 'Arequipa', 'AREQUIPA', NULL, NULL, 'O+', NULL, NULL, NULL, NULL, '959288259', 0, NULL, 0);
INSERT INTO `colegiado_data` (`colegiado_id`, `pic_user`, `dni`, `codigo`, `nombres`, `apellidos`, `sexo`, `fecha_nacimiento`, `lugar_nacimiento`, `region_nacimiento`, `provincia_nacimiento`, `distrito_nacimiento`, `grupo_sanguineo`, `estado_civil`, `licencia_conducir`, `regimen_pension`, `telefono`, `celular`, `data_update`, `fecha_update`, `grupo`) VALUES
('d7aa1762-a98f-44ca-a9c5-50623a255413', NULL, '12345678', '4321', 'pepe', 'perez', 'M', '2000-09-11', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '987654321', '987654321', 0, NULL, 0);
INSERT INTO `colegiado_data` (`colegiado_id`, `pic_user`, `dni`, `codigo`, `nombres`, `apellidos`, `sexo`, `fecha_nacimiento`, `lugar_nacimiento`, `region_nacimiento`, `provincia_nacimiento`, `distrito_nacimiento`, `grupo_sanguineo`, `estado_civil`, `licencia_conducir`, `regimen_pension`, `telefono`, `celular`, `data_update`, `fecha_update`, `grupo`) VALUES
('d8a08308-ea57-4763-824d-80858198680e', NULL, '48189086', '666', 'Arturo', 'Ticona', 'M', '1993-11-29', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '921326312', '921326312', 0, NULL, 0);
INSERT INTO `colegiado_data` (`colegiado_id`, `pic_user`, `dni`, `codigo`, `nombres`, `apellidos`, `sexo`, `fecha_nacimiento`, `lugar_nacimiento`, `region_nacimiento`, `provincia_nacimiento`, `distrito_nacimiento`, `grupo_sanguineo`, `estado_civil`, `licencia_conducir`, `regimen_pension`, `telefono`, `celular`, `data_update`, `fecha_update`, `grupo`) VALUES
('e8d2d27e-e938-4f41-bceb-1c54f25058d6', NULL, '29738863', '799', 'Ingrid Rossana', 'Rodriguez Chokewanca', 'F', '1978-08-13', 'PUNO', 'AREQUIPA', NULL, NULL, 'B+', 'Soltero', NULL, NULL, '(054) 436620', '930459887', 0, NULL, 0);
INSERT INTO `colegiado_data` (`colegiado_id`, `pic_user`, `dni`, `codigo`, `nombres`, `apellidos`, `sexo`, `fecha_nacimiento`, `lugar_nacimiento`, `region_nacimiento`, `provincia_nacimiento`, `distrito_nacimiento`, `grupo_sanguineo`, `estado_civil`, `licencia_conducir`, `regimen_pension`, `telefono`, `celular`, `data_update`, `fecha_update`, `grupo`) VALUES
('f1095405-aaac-4800-84cf-e478e94786e7', NULL, '11223344', 'TEST003', 'Carlos Alberto', 'Mendoza Silva', 'M', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '987654323', NULL, 0, NULL, 0);
INSERT INTO `colegiado_data` (`colegiado_id`, `pic_user`, `dni`, `codigo`, `nombres`, `apellidos`, `sexo`, `fecha_nacimiento`, `lugar_nacimiento`, `region_nacimiento`, `provincia_nacimiento`, `distrito_nacimiento`, `grupo_sanguineo`, `estado_civil`, `licencia_conducir`, `regimen_pension`, `telefono`, `celular`, `data_update`, `fecha_update`, `grupo`) VALUES
('f6a72ef6-302f-4403-b5d8-cc41606eb162', NULL, '40705855', '776', 'Alfredo Alejandro', 'Pinto Otazu', 'M', '1980-04-10', 'Arequipa', 'AREQUIPA', NULL, NULL, 'O+', 'Casado', NULL, NULL, NULL, NULL, 0, NULL, 0);
INSERT INTO `colegiado_data` (`colegiado_id`, `pic_user`, `dni`, `codigo`, `nombres`, `apellidos`, `sexo`, `fecha_nacimiento`, `lugar_nacimiento`, `region_nacimiento`, `provincia_nacimiento`, `distrito_nacimiento`, `grupo_sanguineo`, `estado_civil`, `licencia_conducir`, `regimen_pension`, `telefono`, `celular`, `data_update`, `fecha_update`, `grupo`) VALUES
('fa532329-87a5-4305-931c-5d8e011ecff9', NULL, '42110834', '796', 'Maria Cecilia', 'Benavides Carpio', 'F', '1983-01-09', 'Arequipa', 'AREQUIPA', NULL, NULL, 'O+', 'Soltero', NULL, NULL, '(054) 252565', '9305291', 0, NULL, 0);
INSERT INTO `colegiado_data` (`colegiado_id`, `pic_user`, `dni`, `codigo`, `nombres`, `apellidos`, `sexo`, `fecha_nacimiento`, `lugar_nacimiento`, `region_nacimiento`, `provincia_nacimiento`, `distrito_nacimiento`, `grupo_sanguineo`, `estado_civil`, `licencia_conducir`, `regimen_pension`, `telefono`, `celular`, `data_update`, `fecha_update`, `grupo`) VALUES
('fa929600-6f54-49a3-8a4d-529c135d1fb9', NULL, '29696432', '784', 'Carmen Lourdes', 'Callo Colque', 'F', '1964-06-15', 'Arequipa', 'AREQUIPA', NULL, NULL, 'O+', 'Soltero', NULL, NULL, NULL, '965009720', 0, NULL, 0);
INSERT INTO `colegiado_data` (`colegiado_id`, `pic_user`, `dni`, `codigo`, `nombres`, `apellidos`, `sexo`, `fecha_nacimiento`, `lugar_nacimiento`, `region_nacimiento`, `provincia_nacimiento`, `distrito_nacimiento`, `grupo_sanguineo`, `estado_civil`, `licencia_conducir`, `regimen_pension`, `telefono`, `celular`, `data_update`, `fecha_update`, `grupo`) VALUES
('fca5840b-601e-4a5a-adb6-ebd26668ea61', NULL, '29474450', '792', 'Luis Guido', 'Cuno Gonzales', 'M', '1965-12-13', 'Arequipa', 'AREQUIPA', NULL, NULL, NULL, 'Soltero', 'H29474450', NULL, NULL, '910916178', 0, NULL, 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `colegiado_deportes`
--

CREATE TABLE `colegiado_deportes` (
  `colegiado_id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `deporte` varchar(150) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `colegiado_estado`
--

CREATE TABLE `colegiado_estado` (
  `colegiado_id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `fecha_documento` date NOT NULL,
  `ultima_fecha_pago` date NOT NULL,
  `codigo` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `concepto` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `habilitado` tinyint DEFAULT '0',
  `incorrecto` tinyint DEFAULT '0',
  `compromiso` tinyint DEFAULT '0',
  `vitalicio` tinyint DEFAULT '0',
  `fallecido` tinyint DEFAULT '0',
  `creado_en` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `colegiado_estado`
--

INSERT INTO `colegiado_estado` (`colegiado_id`, `fecha_documento`, `ultima_fecha_pago`, `codigo`, `concepto`, `habilitado`, `incorrecto`, `compromiso`, `vitalicio`, `fallecido`, `creado_en`) VALUES
('d7aa1762-a98f-44ca-a9c5-50623a255413', '2025-09-11', '2025-09-11', '4321', '1', 0, 0, 0, 0, 0, '2025-09-11 16:59:37');
INSERT INTO `colegiado_estado` (`colegiado_id`, `fecha_documento`, `ultima_fecha_pago`, `codigo`, `concepto`, `habilitado`, `incorrecto`, `compromiso`, `vitalicio`, `fallecido`, `creado_en`) VALUES
('295b0330-a642-4827-a097-a76e663d1cc3', '2025-09-12', '2021-05-27', '21', '1', 0, 0, 0, 0, 0, '2025-09-12 21:57:39');
INSERT INTO `colegiado_estado` (`colegiado_id`, `fecha_documento`, `ultima_fecha_pago`, `codigo`, `concepto`, `habilitado`, `incorrecto`, `compromiso`, `vitalicio`, `fallecido`, `creado_en`) VALUES
('9f7e052d-26a3-4cf0-a294-f8f610c84ba0', '2025-09-12', '2021-05-27', '24', '1', 0, 0, 0, 0, 0, '2025-09-12 21:57:39');
INSERT INTO `colegiado_estado` (`colegiado_id`, `fecha_documento`, `ultima_fecha_pago`, `codigo`, `concepto`, `habilitado`, `incorrecto`, `compromiso`, `vitalicio`, `fallecido`, `creado_en`) VALUES
('ab5a90a6-d6d5-47f8-8923-646b61003c14', '2025-09-12', '2021-05-27', '752', '1', 0, 0, 0, 0, 0, '2025-09-12 21:57:39');
INSERT INTO `colegiado_estado` (`colegiado_id`, `fecha_documento`, `ultima_fecha_pago`, `codigo`, `concepto`, `habilitado`, `incorrecto`, `compromiso`, `vitalicio`, `fallecido`, `creado_en`) VALUES
('6f80be93-cfd9-4ae1-8d85-1bdfee466f62', '2025-09-12', '2021-05-27', '753', '1', 0, 0, 0, 0, 0, '2025-09-12 22:00:32');
INSERT INTO `colegiado_estado` (`colegiado_id`, `fecha_documento`, `ultima_fecha_pago`, `codigo`, `concepto`, `habilitado`, `incorrecto`, `compromiso`, `vitalicio`, `fallecido`, `creado_en`) VALUES
('c49a0f13-c094-40e6-bffe-012f5d19156b', '2025-09-12', '2021-05-27', '754', '1', 0, 0, 0, 0, 0, '2025-09-12 22:00:32');
INSERT INTO `colegiado_estado` (`colegiado_id`, `fecha_documento`, `ultima_fecha_pago`, `codigo`, `concepto`, `habilitado`, `incorrecto`, `compromiso`, `vitalicio`, `fallecido`, `creado_en`) VALUES
('889f3d4c-675a-4cdc-a1ff-a3f349f4ea9e', '2025-09-12', '2021-05-27', '755', '1', 0, 0, 0, 0, 0, '2025-09-12 22:03:49');
INSERT INTO `colegiado_estado` (`colegiado_id`, `fecha_documento`, `ultima_fecha_pago`, `codigo`, `concepto`, `habilitado`, `incorrecto`, `compromiso`, `vitalicio`, `fallecido`, `creado_en`) VALUES
('f6a72ef6-302f-4403-b5d8-cc41606eb162', '2025-09-12', '2021-05-27', '776', '1', 0, 0, 0, 0, 0, '2025-09-12 22:06:41');
INSERT INTO `colegiado_estado` (`colegiado_id`, `fecha_documento`, `ultima_fecha_pago`, `codigo`, `concepto`, `habilitado`, `incorrecto`, `compromiso`, `vitalicio`, `fallecido`, `creado_en`) VALUES
('f6a72ef6-302f-4403-b5d8-cc41606eb162', '2025-09-12', '2021-05-27', '776', '1', 0, 0, 0, 0, 0, '2025-09-12 22:09:50');
INSERT INTO `colegiado_estado` (`colegiado_id`, `fecha_documento`, `ultima_fecha_pago`, `codigo`, `concepto`, `habilitado`, `incorrecto`, `compromiso`, `vitalicio`, `fallecido`, `creado_en`) VALUES
('f6a72ef6-302f-4403-b5d8-cc41606eb162', '2025-09-12', '2021-05-27', '776', '1', 0, 0, 0, 0, 0, '2025-09-12 22:10:08');
INSERT INTO `colegiado_estado` (`colegiado_id`, `fecha_documento`, `ultima_fecha_pago`, `codigo`, `concepto`, `habilitado`, `incorrecto`, `compromiso`, `vitalicio`, `fallecido`, `creado_en`) VALUES
('f6a72ef6-302f-4403-b5d8-cc41606eb162', '2025-09-12', '2021-05-27', '776', '1', 0, 0, 0, 0, 0, '2025-09-12 22:11:03');
INSERT INTO `colegiado_estado` (`colegiado_id`, `fecha_documento`, `ultima_fecha_pago`, `codigo`, `concepto`, `habilitado`, `incorrecto`, `compromiso`, `vitalicio`, `fallecido`, `creado_en`) VALUES
('f6a72ef6-302f-4403-b5d8-cc41606eb162', '2025-09-12', '2021-05-27', '776', '1', 0, 0, 0, 0, 0, '2025-09-12 22:11:28');
INSERT INTO `colegiado_estado` (`colegiado_id`, `fecha_documento`, `ultima_fecha_pago`, `codigo`, `concepto`, `habilitado`, `incorrecto`, `compromiso`, `vitalicio`, `fallecido`, `creado_en`) VALUES
('724efabb-5135-4c72-98ba-b90b9be5d958', '2025-09-12', '2021-05-27', '777', '1', 0, 0, 0, 0, 0, '2025-09-12 22:12:16');
INSERT INTO `colegiado_estado` (`colegiado_id`, `fecha_documento`, `ultima_fecha_pago`, `codigo`, `concepto`, `habilitado`, `incorrecto`, `compromiso`, `vitalicio`, `fallecido`, `creado_en`) VALUES
('215e4136-7acb-443d-bce5-98a517b27a56', '2025-09-12', '2021-05-27', '778', '1', 0, 0, 0, 0, 0, '2025-09-12 22:14:51');
INSERT INTO `colegiado_estado` (`colegiado_id`, `fecha_documento`, `ultima_fecha_pago`, `codigo`, `concepto`, `habilitado`, `incorrecto`, `compromiso`, `vitalicio`, `fallecido`, `creado_en`) VALUES
('bae59c09-7117-495b-a6c4-41f435c58a64', '2025-09-12', '2021-05-27', '779', '1', 0, 0, 0, 0, 0, '2025-09-12 22:14:51');
INSERT INTO `colegiado_estado` (`colegiado_id`, `fecha_documento`, `ultima_fecha_pago`, `codigo`, `concepto`, `habilitado`, `incorrecto`, `compromiso`, `vitalicio`, `fallecido`, `creado_en`) VALUES
('6771bf7b-53ce-4f4b-abf7-e514ea2f40fb', '2025-09-12', '2021-05-27', '780', '1', 0, 0, 0, 0, 0, '2025-09-12 22:14:51');
INSERT INTO `colegiado_estado` (`colegiado_id`, `fecha_documento`, `ultima_fecha_pago`, `codigo`, `concepto`, `habilitado`, `incorrecto`, `compromiso`, `vitalicio`, `fallecido`, `creado_en`) VALUES
('aabca595-9d3c-4521-99b1-fb249247ab00', '2025-09-12', '2021-05-27', '781', '1', 0, 0, 0, 0, 0, '2025-09-12 22:14:51');
INSERT INTO `colegiado_estado` (`colegiado_id`, `fecha_documento`, `ultima_fecha_pago`, `codigo`, `concepto`, `habilitado`, `incorrecto`, `compromiso`, `vitalicio`, `fallecido`, `creado_en`) VALUES
('428105db-3d2b-49fd-ae13-b50e4b20cd92', '2025-09-12', '2021-05-27', '782', '1', 0, 0, 0, 0, 0, '2025-09-12 22:14:51');
INSERT INTO `colegiado_estado` (`colegiado_id`, `fecha_documento`, `ultima_fecha_pago`, `codigo`, `concepto`, `habilitado`, `incorrecto`, `compromiso`, `vitalicio`, `fallecido`, `creado_en`) VALUES
('9da952fd-e01c-4f5d-bd95-eef3ea8a1bd9', '2025-09-12', '2021-05-27', '783', '1', 0, 0, 0, 0, 0, '2025-09-12 22:14:51');
INSERT INTO `colegiado_estado` (`colegiado_id`, `fecha_documento`, `ultima_fecha_pago`, `codigo`, `concepto`, `habilitado`, `incorrecto`, `compromiso`, `vitalicio`, `fallecido`, `creado_en`) VALUES
('fa929600-6f54-49a3-8a4d-529c135d1fb9', '2025-09-12', '2021-05-27', '784', '1', 0, 0, 0, 0, 0, '2025-09-12 22:14:51');
INSERT INTO `colegiado_estado` (`colegiado_id`, `fecha_documento`, `ultima_fecha_pago`, `codigo`, `concepto`, `habilitado`, `incorrecto`, `compromiso`, `vitalicio`, `fallecido`, `creado_en`) VALUES
('90901de7-0348-4d34-8ff7-095ef1e232e6', '2025-09-12', '2021-05-27', '785', '1', 0, 0, 0, 0, 0, '2025-09-12 22:14:51');
INSERT INTO `colegiado_estado` (`colegiado_id`, `fecha_documento`, `ultima_fecha_pago`, `codigo`, `concepto`, `habilitado`, `incorrecto`, `compromiso`, `vitalicio`, `fallecido`, `creado_en`) VALUES
('a972399f-a4bd-468e-961d-9ae0b7e864b5', '2025-09-12', '2021-05-27', '786', '1', 0, 0, 0, 0, 0, '2025-09-12 22:14:51');
INSERT INTO `colegiado_estado` (`colegiado_id`, `fecha_documento`, `ultima_fecha_pago`, `codigo`, `concepto`, `habilitado`, `incorrecto`, `compromiso`, `vitalicio`, `fallecido`, `creado_en`) VALUES
('b1635a12-c71b-47ad-9d86-6d47bbe42bbd', '2025-09-12', '2021-05-27', '787', '1', 0, 0, 0, 0, 0, '2025-09-12 22:14:51');
INSERT INTO `colegiado_estado` (`colegiado_id`, `fecha_documento`, `ultima_fecha_pago`, `codigo`, `concepto`, `habilitado`, `incorrecto`, `compromiso`, `vitalicio`, `fallecido`, `creado_en`) VALUES
('317144e5-b3ba-45bf-b442-87fc497b6824', '2025-09-12', '2021-05-27', '788', '1', 0, 0, 0, 0, 0, '2025-09-12 22:14:51');
INSERT INTO `colegiado_estado` (`colegiado_id`, `fecha_documento`, `ultima_fecha_pago`, `codigo`, `concepto`, `habilitado`, `incorrecto`, `compromiso`, `vitalicio`, `fallecido`, `creado_en`) VALUES
('868df85c-b603-43da-8ce6-20786fdfbb4a', '2025-09-12', '2021-05-27', '789', '1', 0, 0, 0, 0, 0, '2025-09-12 22:14:51');
INSERT INTO `colegiado_estado` (`colegiado_id`, `fecha_documento`, `ultima_fecha_pago`, `codigo`, `concepto`, `habilitado`, `incorrecto`, `compromiso`, `vitalicio`, `fallecido`, `creado_en`) VALUES
('240d7b1b-992d-4163-8509-070ef7a32ca9', '2025-09-12', '2021-05-27', '790', '1', 0, 0, 0, 0, 0, '2025-09-12 22:15:26');
INSERT INTO `colegiado_estado` (`colegiado_id`, `fecha_documento`, `ultima_fecha_pago`, `codigo`, `concepto`, `habilitado`, `incorrecto`, `compromiso`, `vitalicio`, `fallecido`, `creado_en`) VALUES
('7c204fde-f30a-445c-939b-2a088b14e6a9', '2025-09-12', '2021-05-27', '791', '1', 0, 0, 0, 0, 0, '2025-09-12 22:18:26');
INSERT INTO `colegiado_estado` (`colegiado_id`, `fecha_documento`, `ultima_fecha_pago`, `codigo`, `concepto`, `habilitado`, `incorrecto`, `compromiso`, `vitalicio`, `fallecido`, `creado_en`) VALUES
('fca5840b-601e-4a5a-adb6-ebd26668ea61', '2025-09-12', '2021-05-27', '792', '1', 0, 0, 0, 0, 0, '2025-09-12 22:18:52');
INSERT INTO `colegiado_estado` (`colegiado_id`, `fecha_documento`, `ultima_fecha_pago`, `codigo`, `concepto`, `habilitado`, `incorrecto`, `compromiso`, `vitalicio`, `fallecido`, `creado_en`) VALUES
('1e5e0e1e-4c7d-4b9d-8304-e063ca95be8d', '2025-09-12', '2021-05-27', '793', '1', 0, 0, 0, 0, 0, '2025-09-12 22:18:52');
INSERT INTO `colegiado_estado` (`colegiado_id`, `fecha_documento`, `ultima_fecha_pago`, `codigo`, `concepto`, `habilitado`, `incorrecto`, `compromiso`, `vitalicio`, `fallecido`, `creado_en`) VALUES
('2a237112-bb09-4415-a280-ab06c7b707cf', '2025-09-12', '2021-05-27', '794', '1', 0, 0, 0, 0, 0, '2025-09-12 22:18:52');
INSERT INTO `colegiado_estado` (`colegiado_id`, `fecha_documento`, `ultima_fecha_pago`, `codigo`, `concepto`, `habilitado`, `incorrecto`, `compromiso`, `vitalicio`, `fallecido`, `creado_en`) VALUES
('3b74f6fb-34a0-426b-8fb5-0be9891eacec', '2025-09-12', '2021-05-27', '795', '1', 0, 0, 0, 0, 0, '2025-09-12 22:18:52');
INSERT INTO `colegiado_estado` (`colegiado_id`, `fecha_documento`, `ultima_fecha_pago`, `codigo`, `concepto`, `habilitado`, `incorrecto`, `compromiso`, `vitalicio`, `fallecido`, `creado_en`) VALUES
('fa532329-87a5-4305-931c-5d8e011ecff9', '2025-09-12', '2021-05-27', '796', '1', 0, 0, 0, 0, 0, '2025-09-12 22:18:52');
INSERT INTO `colegiado_estado` (`colegiado_id`, `fecha_documento`, `ultima_fecha_pago`, `codigo`, `concepto`, `habilitado`, `incorrecto`, `compromiso`, `vitalicio`, `fallecido`, `creado_en`) VALUES
('9bf8b400-53f3-49a6-a5dc-ed7eb79bf7d2', '2025-09-12', '2021-05-27', '797', '1', 0, 0, 0, 0, 0, '2025-09-12 22:18:52');
INSERT INTO `colegiado_estado` (`colegiado_id`, `fecha_documento`, `ultima_fecha_pago`, `codigo`, `concepto`, `habilitado`, `incorrecto`, `compromiso`, `vitalicio`, `fallecido`, `creado_en`) VALUES
('2ade226f-131e-401c-b5d1-6daafc19b9ac', '2025-09-12', '2021-05-27', '798', '1', 0, 0, 0, 0, 0, '2025-09-12 22:18:52');
INSERT INTO `colegiado_estado` (`colegiado_id`, `fecha_documento`, `ultima_fecha_pago`, `codigo`, `concepto`, `habilitado`, `incorrecto`, `compromiso`, `vitalicio`, `fallecido`, `creado_en`) VALUES
('e8d2d27e-e938-4f41-bceb-1c54f25058d6', '2025-09-12', '2021-05-27', '799', '1', 0, 0, 0, 0, 0, '2025-09-12 22:20:37');
INSERT INTO `colegiado_estado` (`colegiado_id`, `fecha_documento`, `ultima_fecha_pago`, `codigo`, `concepto`, `habilitado`, `incorrecto`, `compromiso`, `vitalicio`, `fallecido`, `creado_en`) VALUES
('d8a08308-ea57-4763-824d-80858198680e', '2025-09-15', '2025-09-15', '666', '1', 0, 0, 0, 0, 0, '2025-09-15 21:09:00');
INSERT INTO `colegiado_estado` (`colegiado_id`, `fecha_documento`, `ultima_fecha_pago`, `codigo`, `concepto`, `habilitado`, `incorrecto`, `compromiso`, `vitalicio`, `fallecido`, `creado_en`) VALUES
('281634e9-f9f1-404e-84b9-68a24cc207b7', '2025-09-15', '2025-09-15', '444', '1', 0, 0, 0, 0, 0, '2025-09-15 21:38:13');
INSERT INTO `colegiado_estado` (`colegiado_id`, `fecha_documento`, `ultima_fecha_pago`, `codigo`, `concepto`, `habilitado`, `incorrecto`, `compromiso`, `vitalicio`, `fallecido`, `creado_en`) VALUES
('727f7799-cb28-4cbf-9858-ee4d843f60e5', '2025-09-16', '2025-09-16', '1414', '1', 0, 0, 0, 0, 0, '2025-09-16 18:28:23');
INSERT INTO `colegiado_estado` (`colegiado_id`, `fecha_documento`, `ultima_fecha_pago`, `codigo`, `concepto`, `habilitado`, `incorrecto`, `compromiso`, `vitalicio`, `fallecido`, `creado_en`) VALUES
('ae5a48f4-b94e-4deb-bf6e-6a1e5dc6e6c2', '2025-10-02', '2025-10-02', 'TEST004', '1', 0, 0, 0, 0, 0, '2025-10-02 10:45:13');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `colegiado_estudios`
--

CREATE TABLE `colegiado_estudios` (
  `colegiado_id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `tipo` enum('superior','especialidad') COLLATE utf8mb4_general_ci NOT NULL,
  `grado_academico` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `titulo_profesional` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `mencion` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `universidad` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `fecha_expedicion` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `colegiado_estudios`
--

INSERT INTO `colegiado_estudios` (`colegiado_id`, `tipo`, `grado_academico`, `titulo_profesional`, `mencion`, `universidad`, `fecha_expedicion`) VALUES
('295b0330-a642-4827-a097-a76e663d1cc3', 'superior', 'LICENCIADA EN ADMINISTRACIÓN', 'LICENCIADA EN ADMINISTRACIÓN', NULL, NULL, NULL);
INSERT INTO `colegiado_estudios` (`colegiado_id`, `tipo`, `grado_academico`, `titulo_profesional`, `mencion`, `universidad`, `fecha_expedicion`) VALUES
('9f7e052d-26a3-4cf0-a294-f8f610c84ba0', 'superior', 'LICENCIADO EN ADMINISTRACIÓN', 'LICENCIADO EN ADMINISTRACIÓN', NULL, NULL, NULL);
INSERT INTO `colegiado_estudios` (`colegiado_id`, `tipo`, `grado_academico`, `titulo_profesional`, `mencion`, `universidad`, `fecha_expedicion`) VALUES
('ab5a90a6-d6d5-47f8-8923-646b61003c14', 'superior', 'LICENCIADA EN ADMINISTRACIÓN DE EMPRESAS', 'LICENCIADA EN ADMINISTRACIÓN DE EMPRESAS', NULL, 'UNIVERSIDAD CATÓLICA DE SANTA MARÍA', NULL);
INSERT INTO `colegiado_estudios` (`colegiado_id`, `tipo`, `grado_academico`, `titulo_profesional`, `mencion`, `universidad`, `fecha_expedicion`) VALUES
('6f80be93-cfd9-4ae1-8d85-1bdfee466f62', 'superior', 'LICENCIADO EN ADMINISTRACIÓN', 'LICENCIADO EN ADMINISTRACIÓN', NULL, 'UNIVERSIDAD NACIONAL JOSÉ FAUSTINO SÁNCHEZ CARRIÓN', NULL);
INSERT INTO `colegiado_estudios` (`colegiado_id`, `tipo`, `grado_academico`, `titulo_profesional`, `mencion`, `universidad`, `fecha_expedicion`) VALUES
('c49a0f13-c094-40e6-bffe-012f5d19156b', 'superior', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', NULL, 'UNIVERSIDAD CATÓLICA DE SANTA MARÍA', NULL);
INSERT INTO `colegiado_estudios` (`colegiado_id`, `tipo`, `grado_academico`, `titulo_profesional`, `mencion`, `universidad`, `fecha_expedicion`) VALUES
('889f3d4c-675a-4cdc-a1ff-a3f349f4ea9e', 'superior', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', NULL, 'UNIVERSIDAD CATÓLICA DE SANTA MARÍA', NULL);
INSERT INTO `colegiado_estudios` (`colegiado_id`, `tipo`, `grado_academico`, `titulo_profesional`, `mencion`, `universidad`, `fecha_expedicion`) VALUES
('f6a72ef6-302f-4403-b5d8-cc41606eb162', 'superior', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', NULL, 'UNIVERSIDAD CATÓLICA DE SANTA MARÍA', NULL);
INSERT INTO `colegiado_estudios` (`colegiado_id`, `tipo`, `grado_academico`, `titulo_profesional`, `mencion`, `universidad`, `fecha_expedicion`) VALUES
('f6a72ef6-302f-4403-b5d8-cc41606eb162', 'superior', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', NULL, 'UNIVERSIDAD CATÓLICA DE SANTA MARÍA', NULL);
INSERT INTO `colegiado_estudios` (`colegiado_id`, `tipo`, `grado_academico`, `titulo_profesional`, `mencion`, `universidad`, `fecha_expedicion`) VALUES
('f6a72ef6-302f-4403-b5d8-cc41606eb162', 'superior', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', NULL, 'UNIVERSIDAD CATÓLICA DE SANTA MARÍA', NULL);
INSERT INTO `colegiado_estudios` (`colegiado_id`, `tipo`, `grado_academico`, `titulo_profesional`, `mencion`, `universidad`, `fecha_expedicion`) VALUES
('f6a72ef6-302f-4403-b5d8-cc41606eb162', 'superior', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', NULL, 'UNIVERSIDAD CATÓLICA DE SANTA MARÍA', NULL);
INSERT INTO `colegiado_estudios` (`colegiado_id`, `tipo`, `grado_academico`, `titulo_profesional`, `mencion`, `universidad`, `fecha_expedicion`) VALUES
('f6a72ef6-302f-4403-b5d8-cc41606eb162', 'superior', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', NULL, 'UNIVERSIDAD CATÓLICA DE SANTA MARÍA', NULL);
INSERT INTO `colegiado_estudios` (`colegiado_id`, `tipo`, `grado_academico`, `titulo_profesional`, `mencion`, `universidad`, `fecha_expedicion`) VALUES
('724efabb-5135-4c72-98ba-b90b9be5d958', 'superior', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', NULL, 'UNIVERSIDAD CATÓLICA DE SANTA MARÍA', NULL);
INSERT INTO `colegiado_estudios` (`colegiado_id`, `tipo`, `grado_academico`, `titulo_profesional`, `mencion`, `universidad`, `fecha_expedicion`) VALUES
('215e4136-7acb-443d-bce5-98a517b27a56', 'superior', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', NULL, 'UNIVERSIDAD CATÓLICA DE SANTA MARÍA', NULL);
INSERT INTO `colegiado_estudios` (`colegiado_id`, `tipo`, `grado_academico`, `titulo_profesional`, `mencion`, `universidad`, `fecha_expedicion`) VALUES
('bae59c09-7117-495b-a6c4-41f435c58a64', 'superior', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', NULL, 'UNIVERSIDAD CATÓLICA DE SANTA MARÍA', NULL);
INSERT INTO `colegiado_estudios` (`colegiado_id`, `tipo`, `grado_academico`, `titulo_profesional`, `mencion`, `universidad`, `fecha_expedicion`) VALUES
('6771bf7b-53ce-4f4b-abf7-e514ea2f40fb', 'superior', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', NULL, 'UNIVERSIDAD CATÓLICA DE SANTA MARÍA', NULL);
INSERT INTO `colegiado_estudios` (`colegiado_id`, `tipo`, `grado_academico`, `titulo_profesional`, `mencion`, `universidad`, `fecha_expedicion`) VALUES
('aabca595-9d3c-4521-99b1-fb249247ab00', 'superior', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', NULL, 'UNIVERSIDAD CATÓLICA DE SANTA MARÍA', NULL);
INSERT INTO `colegiado_estudios` (`colegiado_id`, `tipo`, `grado_academico`, `titulo_profesional`, `mencion`, `universidad`, `fecha_expedicion`) VALUES
('428105db-3d2b-49fd-ae13-b50e4b20cd92', 'superior', 'LICENCIADO EN ADMINISTRACIÓN', 'LICENCIADO EN ADMINISTRACIÓN', NULL, 'UNIVERSIDAD NACIONAL DE SAN AGUSTÍN DE AREQUIPA', NULL);
INSERT INTO `colegiado_estudios` (`colegiado_id`, `tipo`, `grado_academico`, `titulo_profesional`, `mencion`, `universidad`, `fecha_expedicion`) VALUES
('9da952fd-e01c-4f5d-bd95-eef3ea8a1bd9', 'superior', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', NULL, 'UNIVERSIDAD CATÓLICA DE SANTA MARÍA', NULL);
INSERT INTO `colegiado_estudios` (`colegiado_id`, `tipo`, `grado_academico`, `titulo_profesional`, `mencion`, `universidad`, `fecha_expedicion`) VALUES
('fa929600-6f54-49a3-8a4d-529c135d1fb9', 'superior', 'LICENCIADA EN ADMINISTRACIÓN', 'LICENCIADA EN ADMINISTRACIÓN', NULL, 'UNIVERSIDAD NACIONAL DE SAN AGUSTÍN DE AREQUIPA', NULL);
INSERT INTO `colegiado_estudios` (`colegiado_id`, `tipo`, `grado_academico`, `titulo_profesional`, `mencion`, `universidad`, `fecha_expedicion`) VALUES
('90901de7-0348-4d34-8ff7-095ef1e232e6', 'superior', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', NULL, 'UNIVERSIDAD CATÓLICA DE SANTA MARÍA', NULL);
INSERT INTO `colegiado_estudios` (`colegiado_id`, `tipo`, `grado_academico`, `titulo_profesional`, `mencion`, `universidad`, `fecha_expedicion`) VALUES
('a972399f-a4bd-468e-961d-9ae0b7e864b5', 'superior', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', NULL, 'UNIVERSIDAD CATÓLICA DE SANTA MARÍA', NULL);
INSERT INTO `colegiado_estudios` (`colegiado_id`, `tipo`, `grado_academico`, `titulo_profesional`, `mencion`, `universidad`, `fecha_expedicion`) VALUES
('b1635a12-c71b-47ad-9d86-6d47bbe42bbd', 'superior', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', NULL, 'UNIVERSIDAD CATÓLICA DE SANTA MARÍA', NULL);
INSERT INTO `colegiado_estudios` (`colegiado_id`, `tipo`, `grado_academico`, `titulo_profesional`, `mencion`, `universidad`, `fecha_expedicion`) VALUES
('317144e5-b3ba-45bf-b442-87fc497b6824', 'superior', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', NULL, 'UNIVERSIDAD CATÓLICA DE SANTA MARÍA', NULL);
INSERT INTO `colegiado_estudios` (`colegiado_id`, `tipo`, `grado_academico`, `titulo_profesional`, `mencion`, `universidad`, `fecha_expedicion`) VALUES
('868df85c-b603-43da-8ce6-20786fdfbb4a', 'superior', 'LICENCIADA EN ADMINISTRACIÓN DE EMPRESAS', 'LICENCIADA EN ADMINISTRACIÓN DE EMPRESAS', 'PLANEAMIENTO', 'UNIVERSIDAD CATÓLICA DE SANTA MARÍA', NULL);
INSERT INTO `colegiado_estudios` (`colegiado_id`, `tipo`, `grado_academico`, `titulo_profesional`, `mencion`, `universidad`, `fecha_expedicion`) VALUES
('240d7b1b-992d-4163-8509-070ef7a32ca9', 'superior', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', NULL, 'UNIVERSIDAD CATÓLICA LOS ÁNGELES DE CHIMBOTE', NULL);
INSERT INTO `colegiado_estudios` (`colegiado_id`, `tipo`, `grado_academico`, `titulo_profesional`, `mencion`, `universidad`, `fecha_expedicion`) VALUES
('7c204fde-f30a-445c-939b-2a088b14e6a9', 'superior', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', NULL, 'UNIVERSIDAD CATÓLICA DE SANTA MARÍA', NULL);
INSERT INTO `colegiado_estudios` (`colegiado_id`, `tipo`, `grado_academico`, `titulo_profesional`, `mencion`, `universidad`, `fecha_expedicion`) VALUES
('fca5840b-601e-4a5a-adb6-ebd26668ea61', 'superior', 'LICENCIADA EN ADMINISTRACIÓN', 'LICENCIADA EN ADMINISTRACIÓN', NULL, 'UNIVERSIDAD NACIONAL DE SAN AGUSTÍN DE AREQUIPA', NULL);
INSERT INTO `colegiado_estudios` (`colegiado_id`, `tipo`, `grado_academico`, `titulo_profesional`, `mencion`, `universidad`, `fecha_expedicion`) VALUES
('1e5e0e1e-4c7d-4b9d-8304-e063ca95be8d', 'superior', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', 'MARKETING', 'UNIVERSIDAD CATÓLICA DE SANTA MARÍA', NULL);
INSERT INTO `colegiado_estudios` (`colegiado_id`, `tipo`, `grado_academico`, `titulo_profesional`, `mencion`, `universidad`, `fecha_expedicion`) VALUES
('2a237112-bb09-4415-a280-ab06c7b707cf', 'superior', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', 'ASISTENTE ADMINISTRATIVO', 'UNIVERSIDAD CATÓLICA DE SANTA MARÍA', NULL);
INSERT INTO `colegiado_estudios` (`colegiado_id`, `tipo`, `grado_academico`, `titulo_profesional`, `mencion`, `universidad`, `fecha_expedicion`) VALUES
('3b74f6fb-34a0-426b-8fb5-0be9891eacec', 'superior', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', NULL, 'UNIVERSIDAD CATÓLICA DE SANTA MARÍA', NULL);
INSERT INTO `colegiado_estudios` (`colegiado_id`, `tipo`, `grado_academico`, `titulo_profesional`, `mencion`, `universidad`, `fecha_expedicion`) VALUES
('fa532329-87a5-4305-931c-5d8e011ecff9', 'superior', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', NULL, 'UNIVERSIDAD CATÓLICA DE SANTA MARÍA', NULL);
INSERT INTO `colegiado_estudios` (`colegiado_id`, `tipo`, `grado_academico`, `titulo_profesional`, `mencion`, `universidad`, `fecha_expedicion`) VALUES
('9bf8b400-53f3-49a6-a5dc-ed7eb79bf7d2', 'superior', 'LICENCIADA EN ADMINISTRACIÓN', 'LICENCIADA EN ADMINISTRACIÓN', NULL, 'UNIVERSIDAD NACIONAL DE SAN AGUSTÍN DE AREQUIPA', NULL);
INSERT INTO `colegiado_estudios` (`colegiado_id`, `tipo`, `grado_academico`, `titulo_profesional`, `mencion`, `universidad`, `fecha_expedicion`) VALUES
('2ade226f-131e-401c-b5d1-6daafc19b9ac', 'superior', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', 'LICENCIADO EN ADMINISTRACIÓN DE EMPRESAS', 'MARKETING', 'UNIVERSIDAD CATÓLICA DE SANTA MARÍA', NULL);
INSERT INTO `colegiado_estudios` (`colegiado_id`, `tipo`, `grado_academico`, `titulo_profesional`, `mencion`, `universidad`, `fecha_expedicion`) VALUES
('e8d2d27e-e938-4f41-bceb-1c54f25058d6', 'superior', 'LICENCIADA EN ADMINISTRACIÓN', 'LICENCIADA EN ADMINISTRACIÓN', NULL, 'UNIVERSIDAD NACIONAL DE SAN AGUSTÍN DE AREQUIPA', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `colegiado_familia`
--

CREATE TABLE `colegiado_familia` (
  `colegiado_id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `tipo` enum('pareja','hijo','referencia') COLLATE utf8mb4_general_ci NOT NULL,
  `nombres` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `apellidos` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `dni` varchar(15) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `sexo` enum('M','F') COLLATE utf8mb4_general_ci DEFAULT NULL,
  `grupo_sanguineo` enum('A+','A-','B+','B-','AB+','AB-','O+','O-') COLLATE utf8mb4_general_ci DEFAULT NULL,
  `fecha_nacimiento` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `colegiado_familia`
--

INSERT INTO `colegiado_familia` (`colegiado_id`, `tipo`, `nombres`, `apellidos`, `dni`, `sexo`, `grupo_sanguineo`, `fecha_nacimiento`) VALUES
('1e5e0e1e-4c7d-4b9d-8304-e063ca95be8d', 'pareja', 'Carlos Alberto', 'Perez Gomez', '12345678', 'M', 'A+', '1980-05-15');
INSERT INTO `colegiado_familia` (`colegiado_id`, `tipo`, `nombres`, `apellidos`, `dni`, `sexo`, `grupo_sanguineo`, `fecha_nacimiento`) VALUES
('1e5e0e1e-4c7d-4b9d-8304-e063ca95be8d', 'hijo', 'Lucia Rocio', 'Esquivias Perez', '87654321', 'F', 'O+', '2010-03-22');
INSERT INTO `colegiado_familia` (`colegiado_id`, `tipo`, `nombres`, `apellidos`, `dni`, `sexo`, `grupo_sanguineo`, `fecha_nacimiento`) VALUES
('1e5e0e1e-4c7d-4b9d-8304-e063ca95be8d', 'hijo', 'Mateo Andres', 'Esquivias Perez', '87654322', 'M', 'O+', '2013-09-10');
INSERT INTO `colegiado_familia` (`colegiado_id`, `tipo`, `nombres`, `apellidos`, `dni`, `sexo`, `grupo_sanguineo`, `fecha_nacimiento`) VALUES
('215e4136-7acb-443d-bce5-98a517b27a56', 'hijo', 'Sofia Elena', 'Rengifo Lopez', '23456789', 'F', 'O+', '2005-11-10');
INSERT INTO `colegiado_familia` (`colegiado_id`, `tipo`, `nombres`, `apellidos`, `dni`, `sexo`, `grupo_sanguineo`, `fecha_nacimiento`) VALUES
('215e4136-7acb-443d-bce5-98a517b27a56', 'referencia', 'Juan Carlos', 'Delgado Torres', '23456790', 'M', 'B+', '1975-06-20');
INSERT INTO `colegiado_familia` (`colegiado_id`, `tipo`, `nombres`, `apellidos`, `dni`, `sexo`, `grupo_sanguineo`, `fecha_nacimiento`) VALUES
('240d7b1b-992d-4163-8509-070ef7a32ca9', 'pareja', 'Maria Teresa', 'Rodriguez Vargas', '34567890', 'F', 'O+', '1960-09-17');
INSERT INTO `colegiado_familia` (`colegiado_id`, `tipo`, `nombres`, `apellidos`, `dni`, `sexo`, `grupo_sanguineo`, `fecha_nacimiento`) VALUES
('240d7b1b-992d-4163-8509-070ef7a32ca9', 'hijo', 'Antonio Luis', 'Zuñiga Rodriguez', '45678901', 'M', 'O+', '1990-07-30');
INSERT INTO `colegiado_familia` (`colegiado_id`, `tipo`, `nombres`, `apellidos`, `dni`, `sexo`, `grupo_sanguineo`, `fecha_nacimiento`) VALUES
('240d7b1b-992d-4163-8509-070ef7a32ca9', 'hijo', 'Clara Maria', 'Zuñiga Rodriguez', '45678902', 'F', 'O+', '1993-02-14');
INSERT INTO `colegiado_familia` (`colegiado_id`, `tipo`, `nombres`, `apellidos`, `dni`, `sexo`, `grupo_sanguineo`, `fecha_nacimiento`) VALUES
('281634e9-f9f1-404e-84b9-68a24cc207b7', 'referencia', 'Ana Maria', 'Vilca Torres', '56789012', 'F', 'B+', '1995-12-05');
INSERT INTO `colegiado_familia` (`colegiado_id`, `tipo`, `nombres`, `apellidos`, `dni`, `sexo`, `grupo_sanguineo`, `fecha_nacimiento`) VALUES
('295b0330-a642-4827-a097-a76e663d1cc3', 'hijo', 'Diego Armando', 'Suarez Lopez', '67890123', 'M', 'A+', '2008-04-18');
INSERT INTO `colegiado_familia` (`colegiado_id`, `tipo`, `nombres`, `apellidos`, `dni`, `sexo`, `grupo_sanguineo`, `fecha_nacimiento`) VALUES
('295b0330-a642-4827-a097-a76e663d1cc3', 'pareja', 'Elena Rosa', 'Cruz Vargas', '67890124', 'F', 'O+', '1982-03-25');
INSERT INTO `colegiado_familia` (`colegiado_id`, `tipo`, `nombres`, `apellidos`, `dni`, `sexo`, `grupo_sanguineo`, `fecha_nacimiento`) VALUES
('2a237112-bb09-4415-a280-ab06c7b707cf', 'pareja', 'Carmen Rosa', 'Herrera Vargas', '78901234', 'F', 'O+', '1959-02-14');
INSERT INTO `colegiado_familia` (`colegiado_id`, `tipo`, `nombres`, `apellidos`, `dni`, `sexo`, `grupo_sanguineo`, `fecha_nacimiento`) VALUES
('2a237112-bb09-4415-a280-ab06c7b707cf', 'hijo', 'Oscar Javier', 'Ramos Herrera', '78901235', 'M', 'O+', '1985-07-19');
INSERT INTO `colegiado_familia` (`colegiado_id`, `tipo`, `nombres`, `apellidos`, `dni`, `sexo`, `grupo_sanguineo`, `fecha_nacimiento`) VALUES
('2ade226f-131e-401c-b5d1-6daafc19b9ac', 'referencia', 'Pedro Juan', 'Ugarte Lopez', '89012345', 'M', 'O+', '1978-08-25');
INSERT INTO `colegiado_familia` (`colegiado_id`, `tipo`, `nombres`, `apellidos`, `dni`, `sexo`, `grupo_sanguineo`, `fecha_nacimiento`) VALUES
('3b74f6fb-34a0-426b-8fb5-0be9891eacec', 'hijo', 'Camila Dina', 'Monroy Perez', '90123456', 'F', 'O+', '2012-06-19');
INSERT INTO `colegiado_familia` (`colegiado_id`, `tipo`, `nombres`, `apellidos`, `dni`, `sexo`, `grupo_sanguineo`, `fecha_nacimiento`) VALUES
('3b74f6fb-34a0-426b-8fb5-0be9891eacec', 'hijo', 'Gabriel Luis', 'Monroy Perez', '90123457', 'M', 'O+', '2015-10-03');
INSERT INTO `colegiado_familia` (`colegiado_id`, `tipo`, `nombres`, `apellidos`, `dni`, `sexo`, `grupo_sanguineo`, `fecha_nacimiento`) VALUES
('3b74f6fb-34a0-426b-8fb5-0be9891eacec', 'referencia', 'Laura Elena', 'Concha Gomez', '90123458', 'F', 'A+', '1980-11-11');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `colegiado_instrumentos`
--

CREATE TABLE `colegiado_instrumentos` (
  `id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `nombre` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `tipo_instrumento` enum('Metales','Maderas','Percusión') COLLATE utf8mb4_general_ci NOT NULL,
  `categoria_id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `descripcion` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `activo` tinyint DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `colegiado_reglas_categoria`
--

CREATE TABLE `colegiado_reglas_categoria` (
  `id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `categoria_id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `edad_minima` int DEFAULT NULL,
  `tiempo_minimo_meses` int DEFAULT NULL,
  `requiere_aprobacion` tinyint DEFAULT '1',
  `maximo_asignaciones` int DEFAULT NULL,
  `activa` tinyint DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `colegiado_residencia`
--

CREATE TABLE `colegiado_residencia` (
  `colegiado_id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `direccion` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `referencia` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `region` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `provincia` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `distrito` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `colegiado_residencia`
--

INSERT INTO `colegiado_residencia` (`colegiado_id`, `direccion`, `referencia`, `region`, `provincia`, `distrito`) VALUES
('d7aa1762-a98f-44ca-a9c5-50623a255413', 'av los gatitos', 'cerca de mi casa', 'Arequipa', 'Arequipa', 'Cercado');
INSERT INTO `colegiado_residencia` (`colegiado_id`, `direccion`, `referencia`, `region`, `provincia`, `distrito`) VALUES
('295b0330-a642-4827-a097-a76e663d1cc3', 'Urb. las praderas de Sachaca F-2', 'No Indico', 'Arequipa', NULL, 'Sachaca');
INSERT INTO `colegiado_residencia` (`colegiado_id`, `direccion`, `referencia`, `region`, `provincia`, `distrito`) VALUES
('ab5a90a6-d6d5-47f8-8923-646b61003c14', 'COOP. 19 E11A', NULL, 'AREQUIPA', NULL, 'PAUCARPATA');
INSERT INTO `colegiado_residencia` (`colegiado_id`, `direccion`, `referencia`, `region`, `provincia`, `distrito`) VALUES
('6f80be93-cfd9-4ae1-8d85-1bdfee466f62', 'Urbanizacion Martinete N° 02 ', NULL, 'LIMA', NULL, 'Lima');
INSERT INTO `colegiado_residencia` (`colegiado_id`, `direccion`, `referencia`, `region`, `provincia`, `distrito`) VALUES
('c49a0f13-c094-40e6-bffe-012f5d19156b', 'Urbanización La Pradera 1 Mz A - Lote 5', NULL, 'AREQUIPA', NULL, 'Socabaya');
INSERT INTO `colegiado_residencia` (`colegiado_id`, `direccion`, `referencia`, `region`, `provincia`, `distrito`) VALUES
('889f3d4c-675a-4cdc-a1ff-a3f349f4ea9e', 'Av.Republica N° 511', NULL, 'AREQUIPA', NULL, 'Mariano Melgar');
INSERT INTO `colegiado_residencia` (`colegiado_id`, `direccion`, `referencia`, `region`, `provincia`, `distrito`) VALUES
('f6a72ef6-302f-4403-b5d8-cc41606eb162', 'Coop.19 D- 13 Porongoche  ', NULL, 'AREQUIPA', NULL, 'Paucarpata');
INSERT INTO `colegiado_residencia` (`colegiado_id`, `direccion`, `referencia`, `region`, `provincia`, `distrito`) VALUES
('f6a72ef6-302f-4403-b5d8-cc41606eb162', 'Coop.19 D- 13 Porongoche  ', NULL, 'AREQUIPA', NULL, 'Paucarpata');
INSERT INTO `colegiado_residencia` (`colegiado_id`, `direccion`, `referencia`, `region`, `provincia`, `distrito`) VALUES
('f6a72ef6-302f-4403-b5d8-cc41606eb162', 'Coop.19 D- 13 Porongoche  ', NULL, 'AREQUIPA', NULL, 'Paucarpata');
INSERT INTO `colegiado_residencia` (`colegiado_id`, `direccion`, `referencia`, `region`, `provincia`, `distrito`) VALUES
('f6a72ef6-302f-4403-b5d8-cc41606eb162', 'Coop.19 D- 13 Porongoche  ', NULL, 'AREQUIPA', NULL, 'Paucarpata');
INSERT INTO `colegiado_residencia` (`colegiado_id`, `direccion`, `referencia`, `region`, `provincia`, `distrito`) VALUES
('f6a72ef6-302f-4403-b5d8-cc41606eb162', 'Coop.19 D- 13 Porongoche  ', NULL, 'AREQUIPA', NULL, 'Paucarpata');
INSERT INTO `colegiado_residencia` (`colegiado_id`, `direccion`, `referencia`, `region`, `provincia`, `distrito`) VALUES
('724efabb-5135-4c72-98ba-b90b9be5d958', 'urb. Aproviord A-1 ASVEA', NULL, 'AREQUIPA', NULL, 'Arequipa');
INSERT INTO `colegiado_residencia` (`colegiado_id`, `direccion`, `referencia`, `region`, `provincia`, `distrito`) VALUES
('215e4136-7acb-443d-bce5-98a517b27a56', 'Coop. Ulrich Neisser  G-15', NULL, 'AREQUIPA', NULL, 'Paucarpata');
INSERT INTO `colegiado_residencia` (`colegiado_id`, `direccion`, `referencia`, `region`, `provincia`, `distrito`) VALUES
('bae59c09-7117-495b-a6c4-41f435c58a64', 'Residencial Villa Medica, Torre 5 Dpto. 1202.', NULL, 'AREQUIPA', NULL, 'J. L. B. Y R.');
INSERT INTO `colegiado_residencia` (`colegiado_id`, `direccion`, `referencia`, `region`, `provincia`, `distrito`) VALUES
('6771bf7b-53ce-4f4b-abf7-e514ea2f40fb', 'Urb. Michell F3', NULL, 'AREQUIPA', NULL, 'Cerro Colorado');
INSERT INTO `colegiado_residencia` (`colegiado_id`, `direccion`, `referencia`, `region`, `provincia`, `distrito`) VALUES
('aabca595-9d3c-4521-99b1-fb249247ab00', 'Urb.  Piedra Santa II Q-3', NULL, 'AREQUIPA', NULL, 'Yanahuara');
INSERT INTO `colegiado_residencia` (`colegiado_id`, `direccion`, `referencia`, `region`, `provincia`, `distrito`) VALUES
('428105db-3d2b-49fd-ae13-b50e4b20cd92', 'Av. Los Angeles N° 118  Chilpilina', NULL, 'AREQUIPA', NULL, 'Jacobo Hunter');
INSERT INTO `colegiado_residencia` (`colegiado_id`, `direccion`, `referencia`, `region`, `provincia`, `distrito`) VALUES
('9da952fd-e01c-4f5d-bd95-eef3ea8a1bd9', 'Calle Callao N° 212', NULL, NULL, NULL, 'Mariscal Nieto');
INSERT INTO `colegiado_residencia` (`colegiado_id`, `direccion`, `referencia`, `region`, `provincia`, `distrito`) VALUES
('fa929600-6f54-49a3-8a4d-529c135d1fb9', 'Av. Arequipa N° 1310', NULL, 'AREQUIPA', NULL, 'Alto Selva Alegre');
INSERT INTO `colegiado_residencia` (`colegiado_id`, `direccion`, `referencia`, `region`, `provincia`, `distrito`) VALUES
('90901de7-0348-4d34-8ff7-095ef1e232e6', 'Urb. Cabaña Maria B-12', NULL, 'AREQUIPA', NULL, 'Arequipa');
INSERT INTO `colegiado_residencia` (`colegiado_id`, `direccion`, `referencia`, `region`, `provincia`, `distrito`) VALUES
('a972399f-a4bd-468e-961d-9ae0b7e864b5', 'Av. Venezuela N° 312 - Urb. La Negrita', NULL, 'AREQUIPA', NULL, 'Arequipa');
INSERT INTO `colegiado_residencia` (`colegiado_id`, `direccion`, `referencia`, `region`, `provincia`, `distrito`) VALUES
('b1635a12-c71b-47ad-9d86-6d47bbe42bbd', 'Urb. San Jose  B-3B DPTD 2', NULL, 'AREQUIPA', NULL, 'Yanahuara');
INSERT INTO `colegiado_residencia` (`colegiado_id`, `direccion`, `referencia`, `region`, `provincia`, `distrito`) VALUES
('317144e5-b3ba-45bf-b442-87fc497b6824', 'Cabaña María G-7', NULL, 'AREQUIPA', NULL, 'Arequipa');
INSERT INTO `colegiado_residencia` (`colegiado_id`, `direccion`, `referencia`, `region`, `provincia`, `distrito`) VALUES
('868df85c-b603-43da-8ce6-20786fdfbb4a', 'Av. Salaverry 2490 Block 23 Dpto 504 (Residencial Salaverry)', 'No Indico', 'Lima', NULL, 'Jesús María');
INSERT INTO `colegiado_residencia` (`colegiado_id`, `direccion`, `referencia`, `region`, `provincia`, `distrito`) VALUES
('240d7b1b-992d-4163-8509-070ef7a32ca9', 'Villa militar  oficiales calle  base sur  43 miraflores ', NULL, 'AREQUIPA', NULL, 'Miraflores');
INSERT INTO `colegiado_residencia` (`colegiado_id`, `direccion`, `referencia`, `region`, `provincia`, `distrito`) VALUES
('7c204fde-f30a-445c-939b-2a088b14e6a9', 'pampita zeballos 211 interior 6  o G yanahuara', 'TIENE FRACCIONAMIENTO PENDIENTE', 'AREQUIPA', NULL, 'Yanahuara');
INSERT INTO `colegiado_residencia` (`colegiado_id`, `direccion`, `referencia`, `region`, `provincia`, `distrito`) VALUES
('fca5840b-601e-4a5a-adb6-ebd26668ea61', 'Cartajena N° 412', NULL, 'AREQUIPA', NULL, 'Jacobo Hunter');
INSERT INTO `colegiado_residencia` (`colegiado_id`, `direccion`, `referencia`, `region`, `provincia`, `distrito`) VALUES
('1e5e0e1e-4c7d-4b9d-8304-e063ca95be8d', 'Calle Juana Espinoza N° 307 Dpto 101 - Umacollo / Av. Principal N° 465 dpto 505', NULL, 'AREQUIPA', NULL, 'Yanahuara / Surquillo');
INSERT INTO `colegiado_residencia` (`colegiado_id`, `direccion`, `referencia`, `region`, `provincia`, `distrito`) VALUES
('2a237112-bb09-4415-a280-ab06c7b707cf', 'Urb. Victor Andres Belaunde  Mz. W Lte. 22 Cmte. 15  Zona A  ', NULL, 'AREQUIPA', NULL, 'Cerro Colorado');
INSERT INTO `colegiado_residencia` (`colegiado_id`, `direccion`, `referencia`, `region`, `provincia`, `distrito`) VALUES
('3b74f6fb-34a0-426b-8fb5-0be9891eacec', 'cabaña maria  k- 8 cercado', NULL, 'AREQUIPA', NULL, 'Arequipa');
INSERT INTO `colegiado_residencia` (`colegiado_id`, `direccion`, `referencia`, `region`, `provincia`, `distrito`) VALUES
('fa532329-87a5-4305-931c-5d8e011ecff9', 'calle fernandini  148  tahuaycani  - sachaca', NULL, 'AREQUIPA', NULL, 'Sachaca');
INSERT INTO `colegiado_residencia` (`colegiado_id`, `direccion`, `referencia`, `region`, `provincia`, `distrito`) VALUES
('9bf8b400-53f3-49a6-a5dc-ed7eb79bf7d2', 'Jr. Los Robles S/N AAHH Santa Rosa Puerto Maldonado', NULL, NULL, NULL, 'Puerto Maldonado');
INSERT INTO `colegiado_residencia` (`colegiado_id`, `direccion`, `referencia`, `region`, `provincia`, `distrito`) VALUES
('2ade226f-131e-401c-b5d1-6daafc19b9ac', 'urb. Las orquodeac  b- 17 -4  asvea ', NULL, 'AREQUIPA', NULL, 'CERADO');
INSERT INTO `colegiado_residencia` (`colegiado_id`, `direccion`, `referencia`, `region`, `provincia`, `distrito`) VALUES
('e8d2d27e-e938-4f41-bceb-1c54f25058d6', 'urb.  La palizada  F - 3 socabaya ', NULL, 'AREQUIPA', NULL, 'Socabaya');
INSERT INTO `colegiado_residencia` (`colegiado_id`, `direccion`, `referencia`, `region`, `provincia`, `distrito`) VALUES
('d8a08308-ea57-4763-824d-80858198680e', 'Av los gatitos', 'cerca de mi casa', 'arequipa', 'arequipa', 'cercado');
INSERT INTO `colegiado_residencia` (`colegiado_id`, `direccion`, `referencia`, `region`, `provincia`, `distrito`) VALUES
('281634e9-f9f1-404e-84b9-68a24cc207b7', 'Av los gatos', 'el sol', 'Arequipa', 'Arequipa', 'Cercado');
INSERT INTO `colegiado_residencia` (`colegiado_id`, `direccion`, `referencia`, `region`, `provincia`, `distrito`) VALUES
('727f7799-cb28-4cbf-9858-ee4d843f60e5', 'Quinta las casuarinas', 'Av metropolitana', 'Arequipa', 'Arequipa', 'Yanahuara');
INSERT INTO `colegiado_residencia` (`colegiado_id`, `direccion`, `referencia`, `region`, `provincia`, `distrito`) VALUES
('ae5a48f4-b94e-4deb-bf6e-6a1e5dc6e6c2', 'Calle Nueva 321', NULL, 'Lima', 'Lima', 'La Molina');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `colegiado_trabajo`
--

CREATE TABLE `colegiado_trabajo` (
  `colegiado_id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `centro_trabajo` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `sector` enum('publico','privado','independiente') COLLATE utf8mb4_general_ci DEFAULT NULL,
  `cargo` varchar(150) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `direccion` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `region` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `provincia` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `distrito` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `colegiado_trabajo`
--

INSERT INTO `colegiado_trabajo` (`colegiado_id`, `centro_trabajo`, `sector`, `cargo`, `direccion`, `region`, `provincia`, `distrito`) VALUES
('ab5a90a6-d6d5-47f8-8923-646b61003c14', 'Empresa de Transportes KARMAR E.I.R.L.', 'privado', 'Apoderado', NULL, NULL, NULL, NULL);
INSERT INTO `colegiado_trabajo` (`colegiado_id`, `centro_trabajo`, `sector`, `cargo`, `direccion`, `region`, `provincia`, `distrito`) VALUES
('6f80be93-cfd9-4ae1-8d85-1bdfee466f62', 'Organización de Lucha Contra la Pobreza', 'independiente', 'Jefe de Proyectos ', NULL, NULL, NULL, NULL);
INSERT INTO `colegiado_trabajo` (`colegiado_id`, `centro_trabajo`, `sector`, `cargo`, `direccion`, `region`, `provincia`, `distrito`) VALUES
('c49a0f13-c094-40e6-bffe-012f5d19156b', 'Instituto Superior Pedro P Díaz', 'publico', 'Jefe del Área de Producción', NULL, NULL, NULL, NULL);
INSERT INTO `colegiado_trabajo` (`colegiado_id`, `centro_trabajo`, `sector`, `cargo`, `direccion`, `region`, `provincia`, `distrito`) VALUES
('889f3d4c-675a-4cdc-a1ff-a3f349f4ea9e', 'Universidad Nacional de San Agustin y Universidad Catolica Santa Mar�a', 'publico', 'Docente', NULL, NULL, NULL, NULL);
INSERT INTO `colegiado_trabajo` (`colegiado_id`, `centro_trabajo`, `sector`, `cargo`, `direccion`, `region`, `provincia`, `distrito`) VALUES
('724efabb-5135-4c72-98ba-b90b9be5d958', 'U.C.P. BackUs & Johnston', 'privado', 'Asistente de RR.PP', NULL, NULL, NULL, NULL);
INSERT INTO `colegiado_trabajo` (`colegiado_id`, `centro_trabajo`, `sector`, `cargo`, `direccion`, `region`, `provincia`, `distrito`) VALUES
('215e4136-7acb-443d-bce5-98a517b27a56', 'Cosme Rengifa Vilca', 'privado', 'Administrador', NULL, NULL, NULL, NULL);
INSERT INTO `colegiado_trabajo` (`colegiado_id`, `centro_trabajo`, `sector`, `cargo`, `direccion`, `region`, `provincia`, `distrito`) VALUES
('bae59c09-7117-495b-a6c4-41f435c58a64', 'Universidad Nacional de San Agustin', 'publico', 'Docente Universitaria', NULL, NULL, NULL, NULL);
INSERT INTO `colegiado_trabajo` (`colegiado_id`, `centro_trabajo`, `sector`, `cargo`, `direccion`, `region`, `provincia`, `distrito`) VALUES
('6771bf7b-53ce-4f4b-abf7-e514ea2f40fb', 'Universidad Catolica de Santa María', 'privado', 'Personal Administrativo', NULL, NULL, NULL, NULL);
INSERT INTO `colegiado_trabajo` (`colegiado_id`, `centro_trabajo`, `sector`, `cargo`, `direccion`, `region`, `provincia`, `distrito`) VALUES
('aabca595-9d3c-4521-99b1-fb249247ab00', 'Autoridad Autonoma de Majes', 'privado', 'Logostica', NULL, NULL, NULL, NULL);
INSERT INTO `colegiado_trabajo` (`colegiado_id`, `centro_trabajo`, `sector`, `cargo`, `direccion`, `region`, `provincia`, `distrito`) VALUES
('428105db-3d2b-49fd-ae13-b50e4b20cd92', 'ADRA PERU', 'independiente', 'Jefe de Proyectos ', NULL, NULL, NULL, NULL);
INSERT INTO `colegiado_trabajo` (`colegiado_id`, `centro_trabajo`, `sector`, `cargo`, `direccion`, `region`, `provincia`, `distrito`) VALUES
('9da952fd-e01c-4f5d-bd95-eef3ea8a1bd9', 'MINISTERIO PUBLICO', 'publico', 'ESPECIALISTA ADMINISTRATIVO AREA DE ADMINISTRACION', NULL, NULL, NULL, NULL);
INSERT INTO `colegiado_trabajo` (`colegiado_id`, `centro_trabajo`, `sector`, `cargo`, `direccion`, `region`, `provincia`, `distrito`) VALUES
('90901de7-0348-4d34-8ff7-095ef1e232e6', 'Programa Nacional de Asistencia Solidaria Pensi�n 65', 'publico', 'Jefe de Unidad Territorial.', NULL, NULL, NULL, NULL);
INSERT INTO `colegiado_trabajo` (`colegiado_id`, `centro_trabajo`, `sector`, `cargo`, `direccion`, `region`, `provincia`, `distrito`) VALUES
('a972399f-a4bd-468e-961d-9ae0b7e864b5', 'SUNARP - AREQUIPA', 'publico', 'Gestor', NULL, NULL, NULL, NULL);
INSERT INTO `colegiado_trabajo` (`colegiado_id`, `centro_trabajo`, `sector`, `cargo`, `direccion`, `region`, `provincia`, `distrito`) VALUES
('b1635a12-c71b-47ad-9d86-6d47bbe42bbd', 'SUNAT', 'publico', 'Jefe de Division', NULL, NULL, NULL, NULL);
INSERT INTO `colegiado_trabajo` (`colegiado_id`, `centro_trabajo`, `sector`, `cargo`, `direccion`, `region`, `provincia`, `distrito`) VALUES
('317144e5-b3ba-45bf-b442-87fc497b6824', 'SEDAPAR', 'publico', 'Tecnico', NULL, NULL, NULL, NULL);
INSERT INTO `colegiado_trabajo` (`colegiado_id`, `centro_trabajo`, `sector`, `cargo`, `direccion`, `region`, `provincia`, `distrito`) VALUES
('868df85c-b603-43da-8ce6-20786fdfbb4a', 'Hospital Santa Rosa', 'privado', 'Especialista Administrativo (Servidor Profesional D)', NULL, NULL, NULL, NULL);
INSERT INTO `colegiado_trabajo` (`colegiado_id`, `centro_trabajo`, `sector`, `cargo`, `direccion`, `region`, `provincia`, `distrito`) VALUES
('240d7b1b-992d-4163-8509-070ef7a32ca9', 'Cuartel de Tingo', 'publico', 'Comandante', NULL, NULL, NULL, NULL);
INSERT INTO `colegiado_trabajo` (`colegiado_id`, `centro_trabajo`, `sector`, `cargo`, `direccion`, `region`, `provincia`, `distrito`) VALUES
('7c204fde-f30a-445c-939b-2a088b14e6a9', 'REGION DE SALUD', 'publico', 'ADMINISTRADOR', NULL, NULL, NULL, NULL);
INSERT INTO `colegiado_trabajo` (`colegiado_id`, `centro_trabajo`, `sector`, `cargo`, `direccion`, `region`, `provincia`, `distrito`) VALUES
('fca5840b-601e-4a5a-adb6-ebd26668ea61', 'INVERCAL E.I.R.L.', 'privado', 'Administrador', NULL, NULL, NULL, NULL);
INSERT INTO `colegiado_trabajo` (`colegiado_id`, `centro_trabajo`, `sector`, `cargo`, `direccion`, `region`, `provincia`, `distrito`) VALUES
('1e5e0e1e-4c7d-4b9d-8304-e063ca95be8d', 'Seguro Social Essalud', 'privado', 'Profesional', NULL, NULL, NULL, NULL);
INSERT INTO `colegiado_trabajo` (`colegiado_id`, `centro_trabajo`, `sector`, `cargo`, `direccion`, `region`, `provincia`, `distrito`) VALUES
('2a237112-bb09-4415-a280-ab06c7b707cf', 'Banco de  Comercio', 'publico', 'Asistente Administrativo', NULL, NULL, NULL, NULL);
INSERT INTO `colegiado_trabajo` (`colegiado_id`, `centro_trabajo`, `sector`, `cargo`, `direccion`, `region`, `provincia`, `distrito`) VALUES
('fa532329-87a5-4305-931c-5d8e011ecff9', 'SANDOVAL S.A', 'independiente', 'COORDINADORA DE CUENTA', NULL, NULL, NULL, NULL);
INSERT INTO `colegiado_trabajo` (`colegiado_id`, `centro_trabajo`, `sector`, `cargo`, `direccion`, `region`, `provincia`, `distrito`) VALUES
('9bf8b400-53f3-49a6-a5dc-ed7eb79bf7d2', 'Hospital Santa Rosa de Puerto Maldonado', 'independiente', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `colegiado_trabajo` (`colegiado_id`, `centro_trabajo`, `sector`, `cargo`, `direccion`, `region`, `provincia`, `distrito`) VALUES
('2ade226f-131e-401c-b5d1-6daafc19b9ac', 'UCSM', 'independiente', 'DOCENTE', NULL, NULL, NULL, NULL);
INSERT INTO `colegiado_trabajo` (`colegiado_id`, `centro_trabajo`, `sector`, `cargo`, `direccion`, `region`, `provincia`, `distrito`) VALUES
('e8d2d27e-e938-4f41-bceb-1c54f25058d6', 'E.P.S.  SedaJuliaca S.A.', 'publico', 'TESORERA', NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `conceptos`
--

CREATE TABLE `conceptos` (
  `id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `codigo` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `nombre` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `precio` decimal(10,2) DEFAULT '0.00',
  `afecta_igv` tinyint(1) DEFAULT '1',
  `tipo` enum('CUOTA','SERVICIO','PRODUCTO','ALQUILER','OTRO') COLLATE utf8mb4_general_ci DEFAULT 'OTRO',
  `estado` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `conceptos`
--

INSERT INTO `conceptos` (`id`, `codigo`, `nombre`, `precio`, `afecta_igv`, `tipo`, `estado`, `created_at`, `updated_at`) VALUES
('01cf6271-b1d4-4cac-90bc-b872ce32990d', '02', 'Cuotas Ordinarias', 15.00, 0, 'CUOTA', 1, '2025-09-13 16:35:43', '2025-09-13 16:35:43');
INSERT INTO `conceptos` (`id`, `codigo`, `nombre`, `precio`, `afecta_igv`, `tipo`, `estado`, `created_at`, `updated_at`) VALUES
('1156c596-29ec-46a8-b844-0ac5bc3b0867', '090007', 'Solapero', 35.00, 1, 'PRODUCTO', 1, '2025-09-15 15:00:14', '2025-09-15 15:00:14');
INSERT INTO `conceptos` (`id`, `codigo`, `nombre`, `precio`, `afecta_igv`, `tipo`, `estado`, `created_at`, `updated_at`) VALUES
('23d80ae4-92f4-4583-98af-e26e8cca75ae', '04', 'Seminario - Curso', 150.00, 0, 'OTRO', 1, '2025-09-13 17:03:39', '2025-09-13 17:03:39');
INSERT INTO `conceptos` (`id`, `codigo`, `nombre`, `precio`, `afecta_igv`, `tipo`, `estado`, `created_at`, `updated_at`) VALUES
('29a2fa96-023d-41e6-a18e-be7220ccb9d6', '090001', 'Cert. Habilitación', 25.00, 1, 'OTRO', 1, '2025-09-15 14:54:44', '2025-09-15 14:54:44');
INSERT INTO `conceptos` (`id`, `codigo`, `nombre`, `precio`, `afecta_igv`, `tipo`, `estado`, `created_at`, `updated_at`) VALUES
('426f2f03-be2d-4fca-a4e9-4f37e1a631a7', '03', 'Colegiatura', 500.00, 0, 'OTRO', 1, '2025-09-13 17:03:06', '2025-09-13 17:03:06');
INSERT INTO `conceptos` (`id`, `codigo`, `nombre`, `precio`, `afecta_igv`, `tipo`, `estado`, `created_at`, `updated_at`) VALUES
('4c0c0df5-0ef8-4e83-b596-f1b326f4c982', '090006', 'Medalla', 50.00, 1, 'PRODUCTO', 1, '2025-09-15 14:59:51', '2025-09-15 14:59:51');
INSERT INTO `conceptos` (`id`, `codigo`, `nombre`, `precio`, `afecta_igv`, `tipo`, `estado`, `created_at`, `updated_at`) VALUES
('6e123124-32f2-4bc7-877c-bc87ea8ac1f6', '090002', 'Const. Colegiatura', 10.00, 1, 'OTRO', 1, '2025-09-15 14:58:43', '2025-09-15 14:58:43');
INSERT INTO `conceptos` (`id`, `codigo`, `nombre`, `precio`, `afecta_igv`, `tipo`, `estado`, `created_at`, `updated_at`) VALUES
('7623a865-cfe4-41d2-9639-2077483a537d', '090008', 'Cambio de Diploma', 45.00, 1, 'PRODUCTO', 1, '2025-09-15 15:00:42', '2025-09-15 15:00:42');
INSERT INTO `conceptos` (`id`, `codigo`, `nombre`, `precio`, `afecta_igv`, `tipo`, `estado`, `created_at`, `updated_at`) VALUES
('b391fa38-ffab-4eb6-94b4-da8c526498eb', '999999', 'Alquiler Campo Deportivo', 250.00, 1, 'ALQUILER', 1, '2025-09-15 15:02:20', '2025-09-15 15:02:20');
INSERT INTO `conceptos` (`id`, `codigo`, `nombre`, `precio`, `afecta_igv`, `tipo`, `estado`, `created_at`, `updated_at`) VALUES
('cdb2ffb5-826b-449b-95b4-04f5279c3bf6', '090005', 'Duplicado de Carnet', 25.00, 1, 'PRODUCTO', 1, '2025-09-15 14:59:32', '2025-09-15 14:59:32');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `config`
--

CREATE TABLE `config` (
  `id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `igv` decimal(5,2) NOT NULL,
  `detraccion` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `ruc` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `nombre_comercial` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `ubigeo` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `direccion` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `departamento` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `provincia` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `distrito` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `codpais` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `razon_social` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `usuario` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `clave` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `tipo` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `firma` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `sunat` varchar(255) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_egreso`
--

CREATE TABLE `detalle_egreso` (
  `iddetalle` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `idegreso` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `descripcion` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `cantidad` decimal(10,2) NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `igv` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `total` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `detalle_egreso`
--

INSERT INTO `detalle_egreso` (`iddetalle`, `idegreso`, `descripcion`, `cantidad`, `precio`, `igv`, `subtotal`, `total`) VALUES
('d111-aaaa-1111-aaaa-1111aaaa1111', 'aaaa1111-aaaa-1111-aaaa-111111111111', 'Laptop Lenovo ThinkPad', 2.00, 2500.00, 900.00, 5000.00, 5900.00);
INSERT INTO `detalle_egreso` (`iddetalle`, `idegreso`, `descripcion`, `cantidad`, `precio`, `igv`, `subtotal`, `total`) VALUES
('d222-bbbb-2222-bbbb-2222bbbb2222', 'bbbb2222-bbbb-2222-bbbb-222222222222', 'Cuadernos A4', 100.00, 8.00, 144.00, 800.00, 944.00);
INSERT INTO `detalle_egreso` (`iddetalle`, `idegreso`, `descripcion`, `cantidad`, `precio`, `igv`, `subtotal`, `total`) VALUES
('d333-cccc-3333-cccc-3333cccc3333', 'cccc3333-cccc-3333-cccc-333333333333', 'Servicio de consultoría en TI', 1.00, 1200.00, 216.00, 1200.00, 1416.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detracciones`
--

CREATE TABLE `detracciones` (
  `id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `codigo` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `porcentaje` decimal(5,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `documentos_emitidos`
--

CREATE TABLE `documentos_emitidos` (
  `id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `nro_documento` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `fecha_emision` date NOT NULL,
  `destinatario` varchar(150) COLLATE utf8mb4_general_ci NOT NULL,
  `asunto` varchar(300) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `tipo_codigo` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `tipo_nombre` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `archivo_url` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `estado` enum('Borrador','Pendiente Firma','Firmado','Enviado','Entregado') COLLATE utf8mb4_general_ci DEFAULT 'Borrador',
  `observaciones` text COLLATE utf8mb4_general_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `documentos_emitidos`
--

INSERT INTO `documentos_emitidos` (`id`, `nro_documento`, `fecha_emision`, `destinatario`, `asunto`, `tipo_codigo`, `tipo_nombre`, `archivo_url`, `estado`, `observaciones`, `created_at`, `updated_at`) VALUES
('f94cb4ae-9e1b-11f0-8b43-2f0fbe8a7bca', 'DOC-EMT-001', '2025-09-21', 'Gerencia de Finanzas', 'Carta de autorización de pago', 'OFICIO-002', 'Carta de respuesta', 'http://example.com/autorizacion_pago.pdf', 'Firmado', 'Enviado para firma', '2025-09-30 16:39:03', '2025-09-30 16:39:03');
INSERT INTO `documentos_emitidos` (`id`, `nro_documento`, `fecha_emision`, `destinatario`, `asunto`, `tipo_codigo`, `tipo_nombre`, `archivo_url`, `estado`, `observaciones`, `created_at`, `updated_at`) VALUES
('f94cd150-9e1b-11f0-8b43-2f0fbe8a7bca', 'DOC-EMT-002', '2025-09-20', 'Departamento Legal', 'Memorando de procedimiento interno', 'OFICIO-004', 'Memorando interno', 'http://example.com/memorando_procedimiento.pdf', 'Enviado', 'Enviado para revisión interna', '2025-09-30 16:39:03', '2025-09-30 16:39:03');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `documentos_recibidos`
--

CREATE TABLE `documentos_recibidos` (
  `id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `nro_documento` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `fecha_recepcion` date NOT NULL,
  `remitente` varchar(150) COLLATE utf8mb4_general_ci NOT NULL,
  `asunto` varchar(300) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `tipo_codigo` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `tipo_nombre` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `archivo_url` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `estado` enum('Pendiente','En Revisión','Derivado','Atendido','Archivado') COLLATE utf8mb4_general_ci DEFAULT 'Pendiente',
  `observaciones` text COLLATE utf8mb4_general_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `documentos_recibidos`
--

INSERT INTO `documentos_recibidos` (`id`, `nro_documento`, `fecha_recepcion`, `remitente`, `asunto`, `tipo_codigo`, `tipo_nombre`, `archivo_url`, `estado`, `observaciones`, `created_at`, `updated_at`) VALUES
('f94c0810-9e1b-11f0-8b43-2f0fbe8a7bca', 'DOC-RCV-001', '2025-09-25', 'Ministerio de Salud', 'Solicitud de información sobre vacunas', 'OFICIO-001', 'Oficio de solicitud', 'http://example.com/solicitud_vacunas.pdf', 'Pendiente', 'A la espera de respuesta por parte de la unidad correspondiente', '2025-09-30 16:39:03', '2025-09-30 16:39:03');
INSERT INTO `documentos_recibidos` (`id`, `nro_documento`, `fecha_recepcion`, `remitente`, `asunto`, `tipo_codigo`, `tipo_nombre`, `archivo_url`, `estado`, `observaciones`, `created_at`, `updated_at`) VALUES
('f94c54aa-9e1b-11f0-8b43-2f0fbe8a7bca', 'DOC-RCV-002', '2025-09-24', 'Municipalidad de Lima', 'Informe de actividades del mes', 'OFICIO-003', 'Informe de actividad', 'http://example.com/informe_actividades.pdf', 'En Revisión', 'Requiere validación por parte del área administrativa', '2025-09-30 16:39:03', '2025-09-30 16:39:03');
INSERT INTO `documentos_recibidos` (`id`, `nro_documento`, `fecha_recepcion`, `remitente`, `asunto`, `tipo_codigo`, `tipo_nombre`, `archivo_url`, `estado`, `observaciones`, `created_at`, `updated_at`) VALUES
('f94c5568-9e1b-11f0-8b43-2f0fbe8a7bca', 'DOC-RCV-003', '2025-09-22', 'Proveedor de Materiales S.A.', 'Certificado de entrega de materiales', 'OFICIO-005', 'Certificado de recibo', 'http://example.com/certificado_entrega.pdf', 'Atendido', 'Se ha verificado la entrega según lo solicitado', '2025-09-30 16:39:03', '2025-09-30 16:39:03');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `documentos_tipos`
--

CREATE TABLE `documentos_tipos` (
  `id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `codigo` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `nombre` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `categoria` enum('Recibido','Emitido') COLLATE utf8mb4_general_ci NOT NULL,
  `estado` enum('Activo','Inactivo') COLLATE utf8mb4_general_ci DEFAULT 'Activo',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `documentos_tipos`
--

INSERT INTO `documentos_tipos` (`id`, `codigo`, `nombre`, `categoria`, `estado`, `created_at`, `updated_at`) VALUES
('1b039f8f-dd5f-4d7b-b57b-4da85cd9db90', 'oficio123', 'Oficios', 'Emitido', 'Activo', '2025-09-30 15:30:47', '2025-09-30 15:30:47');
INSERT INTO `documentos_tipos` (`id`, `codigo`, `nombre`, `categoria`, `estado`, `created_at`, `updated_at`) VALUES
('f947386c-9e1b-11f0-8b43-2f0fbe8a7bca', 'OFICIO-001', 'Oficio de solicitud', 'Recibido', 'Activo', '2025-09-30 16:39:03', '2025-09-30 16:39:03');
INSERT INTO `documentos_tipos` (`id`, `codigo`, `nombre`, `categoria`, `estado`, `created_at`, `updated_at`) VALUES
('f949e120-9e1b-11f0-8b43-2f0fbe8a7bca', 'OFICIO-002', 'Carta de respuesta', 'Emitido', 'Activo', '2025-09-30 16:39:03', '2025-09-30 16:39:03');
INSERT INTO `documentos_tipos` (`id`, `codigo`, `nombre`, `categoria`, `estado`, `created_at`, `updated_at`) VALUES
('f949e27e-9e1b-11f0-8b43-2f0fbe8a7bca', 'OFICIO-003', 'Informe de actividad', 'Emitido', 'Activo', '2025-09-30 16:39:03', '2025-09-30 16:39:03');
INSERT INTO `documentos_tipos` (`id`, `codigo`, `nombre`, `categoria`, `estado`, `created_at`, `updated_at`) VALUES
('f949e2e2-9e1b-11f0-8b43-2f0fbe8a7bca', 'OFICIO-004', 'Memorando interno', 'Emitido', 'Inactivo', '2025-09-30 16:39:03', '2025-09-30 16:39:03');
INSERT INTO `documentos_tipos` (`id`, `codigo`, `nombre`, `categoria`, `estado`, `created_at`, `updated_at`) VALUES
('f949e332-9e1b-11f0-8b43-2f0fbe8a7bca', 'OFICIO-005', 'Certificado de recibo', 'Recibido', 'Activo', '2025-09-30 16:39:03', '2025-09-30 16:39:03');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `egreso`
--

CREATE TABLE `egreso` (
  `idegreso` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `idproveedor` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `tipo_documento` varchar(10) COLLATE utf8mb4_general_ci NOT NULL,
  `serie` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `numero` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `fecha` date NOT NULL,
  `orden_compra` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `observaciones` text COLLATE utf8mb4_general_ci,
  `subtotal` decimal(10,2) NOT NULL,
  `igv` decimal(10,2) NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `moneda` varchar(3) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `egreso`
--

INSERT INTO `egreso` (`idegreso`, `idproveedor`, `tipo_documento`, `serie`, `numero`, `fecha`, `orden_compra`, `observaciones`, `subtotal`, `igv`, `total`, `moneda`) VALUES
('aaaa1111-aaaa-1111-aaaa-111111111111', '11111111-1111-1111-1111-111111111111', 'FA', 'F001', '000123', '2025-09-01', 'OC-2025-001', 'Compra de laptops', 5000.00, 900.00, 5900.00, 'PEN');
INSERT INTO `egreso` (`idegreso`, `idproveedor`, `tipo_documento`, `serie`, `numero`, `fecha`, `orden_compra`, `observaciones`, `subtotal`, `igv`, `total`, `moneda`) VALUES
('bbbb2222-bbbb-2222-bbbb-222222222222', '22222222-2222-2222-2222-222222222222', 'BV', 'B001', '000456', '2025-09-05', NULL, 'Compra de útiles escolares', 800.00, 144.00, 944.00, 'PEN');
INSERT INTO `egreso` (`idegreso`, `idproveedor`, `tipo_documento`, `serie`, `numero`, `fecha`, `orden_compra`, `observaciones`, `subtotal`, `igv`, `total`, `moneda`) VALUES
('cccc3333-cccc-3333-cccc-333333333333', '33333333-3333-3333-3333-333333333333', 'FA', 'F002', '000789', '2025-09-10', 'OC-2025-002', 'Servicios de consultoría', 1200.00, 216.00, 1416.00, 'USD');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empresa`
--

CREATE TABLE `empresa` (
  `id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `ruc` varchar(15) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `nombre` varchar(250) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `tipo_contribuyente` varchar(250) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `ncomercial` varchar(250) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `condicion` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `estado_contribuyente` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `fechai` date DEFAULT NULL,
  `departamento` varchar(150) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `provincia` varchar(150) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `distrito` varchar(150) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `domicilio_fiscal` varchar(250) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `joined` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `empresa`
--

INSERT INTO `empresa` (`id`, `ruc`, `nombre`, `tipo_contribuyente`, `ncomercial`, `condicion`, `estado_contribuyente`, `fechai`, `departamento`, `provincia`, `distrito`, `domicilio_fiscal`, `joined`) VALUES
('0b1c2d3e-4f5a-6b7c-8d9e-0f1a2b3c4d5e', '20999900001', 'Consultora Ambiental EcoPlan S.A.C.', 'Sociedad Anónima Cerrada', 'EcoPlan', 'HABIDO', 'ACTIVO', '2021-08-09', 'Moquegua', 'Mariscal Nieto', 'Moquegua', 'Jr. Ayacucho 300, Moquegua', '2025-09-15 10:00:00');
INSERT INTO `empresa` (`id`, `ruc`, `nombre`, `tipo_contribuyente`, `ncomercial`, `condicion`, `estado_contribuyente`, `fechai`, `departamento`, `provincia`, `distrito`, `domicilio_fiscal`, `joined`) VALUES
('0d1e2f3a-4b5c-6d7e-8f9a-0b1c2d3e4f5a', '20888999001', 'Industrias Alimenticias San Jorge S.A.', 'Sociedad Anónima', 'San Jorge', 'HABIDO', 'ACTIVO', '2012-11-27', 'Junín', 'Huancayo', 'El Tambo', 'Av. Ferrocarril 333, Huancayo', '2025-09-15 10:00:00');
INSERT INTO `empresa` (`id`, `ruc`, `nombre`, `tipo_contribuyente`, `ncomercial`, `condicion`, `estado_contribuyente`, `fechai`, `departamento`, `provincia`, `distrito`, `domicilio_fiscal`, `joined`) VALUES
('123e4567-e89b-12d3-a456-426614174000', '20678912345', 'Servicios Globales del Sur S.A.', 'Sociedad Anónima', 'GlobalSur', 'HABIDO', 'ACTIVO', '2018-11-10', 'Cusco', 'Cusco', 'Wanchaq', 'Av. Cultura 890, Wanchaq', '2025-09-15 09:30:00');
INSERT INTO `empresa` (`id`, `ruc`, `nombre`, `tipo_contribuyente`, `ncomercial`, `condicion`, `estado_contribuyente`, `fechai`, `departamento`, `provincia`, `distrito`, `domicilio_fiscal`, `joined`) VALUES
('1a2b3c4d-5e6f-7a8b-9c0d-1e2f3a4b5c6d', '20812345678', 'Tecnología Innovadora S.A.C.', 'Sociedad Anónima Cerrada', 'TecnoInnova', 'HABIDO', 'ACTIVO', '2017-04-12', 'Lima', 'Lima', 'San Isidro', 'Av. Javier Prado 999, San Isidro', '2025-09-15 10:00:00');
INSERT INTO `empresa` (`id`, `ruc`, `nombre`, `tipo_contribuyente`, `ncomercial`, `condicion`, `estado_contribuyente`, `fechai`, `departamento`, `provincia`, `distrito`, `domicilio_fiscal`, `joined`) VALUES
('1e2f3a4b-5c6d-7e8f-9a0b-1c2d3e4f5a6b', '20999000112', 'Panadería El Trigo de Oro E.I.R.L.', 'Empresa Individual de Responsabilidad Limitada', 'Trigo de Oro', 'HABIDO', 'ACTIVO', '2015-09-01', 'Puno', 'Puno', 'Puno', 'Jr. Lima 120, Puno', '2025-09-15 10:00:00');
INSERT INTO `empresa` (`id`, `ruc`, `nombre`, `tipo_contribuyente`, `ncomercial`, `condicion`, `estado_contribuyente`, `fechai`, `departamento`, `provincia`, `distrito`, `domicilio_fiscal`, `joined`) VALUES
('2b3c4d5e-6f7a-8b9c-0d1e-2f3a4b5c6d7e', '20923456789', 'Editorial Los Andes S.A.', 'Sociedad Anónima', 'Ediciones Andes', 'HABIDO', 'ACTIVO', '2013-09-25', 'Cusco', 'Cusco', 'San Blas', 'Calle Hatunrumiyoc 321, Cusco', '2025-09-15 10:00:00');
INSERT INTO `empresa` (`id`, `ruc`, `nombre`, `tipo_contribuyente`, `ncomercial`, `condicion`, `estado_contribuyente`, `fechai`, `departamento`, `provincia`, `distrito`, `domicilio_fiscal`, `joined`) VALUES
('2f3a4b5c-6d7e-8f9a-0b1c-2d3e4f5a6b7c', '20111122223', 'Academia Preuniversitaria Alfa S.A.C.', 'Sociedad Anónima Cerrada', 'Alfa Pre', 'NO HABIDO', 'BAJA DEFINITIVA', '2017-03-10', 'Huánuco', 'Huánuco', 'Amarilis', 'Jr. Huallayco 450, Huánuco', '2025-09-15 10:00:00');
INSERT INTO `empresa` (`id`, `ruc`, `nombre`, `tipo_contribuyente`, `ncomercial`, `condicion`, `estado_contribuyente`, `fechai`, `departamento`, `provincia`, `distrito`, `domicilio_fiscal`, `joined`) VALUES
('3a4b5c6d-7e8f-9a0b-1c2d-3e4f5a6b7c8d', '20222233334', 'Servicios Contables Integrales S.R.L.', 'Sociedad de Responsabilidad Limitada', 'ServiCont', 'HABIDO', 'ACTIVO', '2010-04-04', 'San Martín', 'Moyobamba', 'Moyobamba', 'Jr. Callao 230, Moyobamba', '2025-09-15 10:00:00');
INSERT INTO `empresa` (`id`, `ruc`, `nombre`, `tipo_contribuyente`, `ncomercial`, `condicion`, `estado_contribuyente`, `fechai`, `departamento`, `provincia`, `distrito`, `domicilio_fiscal`, `joined`) VALUES
('3c4d5e6f-7a8b-9c0d-1e2f-3a4b5c6d7e8f', '20111222334', 'Transporte Rápido E.I.R.L.', 'Empresa Individual de Responsabilidad Limitada', 'Rápido Express', 'HABIDO', 'ACTIVO', '2019-06-07', 'Lambayeque', 'Chiclayo', 'José Leonardo Ortiz', 'Av. Bolognesi 450, Chiclayo', '2025-09-15 10:00:00');
INSERT INTO `empresa` (`id`, `ruc`, `nombre`, `tipo_contribuyente`, `ncomercial`, `condicion`, `estado_contribuyente`, `fechai`, `departamento`, `provincia`, `distrito`, `domicilio_fiscal`, `joined`) VALUES
('4b5c6d7e-8f9a-0b1c-2d3e-4f5a6b7c8d9e', '20333344445', 'Ferretería El Martillo S.A.C.', 'Sociedad Anónima Cerrada', 'FerreMartillo', 'HABIDO', 'ACTIVO', '2018-02-08', 'Ancash', 'Huaraz', 'Independencia', 'Av. Luzuriaga 100, Huaraz', '2025-09-15 10:00:00');
INSERT INTO `empresa` (`id`, `ruc`, `nombre`, `tipo_contribuyente`, `ncomercial`, `condicion`, `estado_contribuyente`, `fechai`, `departamento`, `provincia`, `distrito`, `domicilio_fiscal`, `joined`) VALUES
('4d5e6f7a-8b9c-0d1e-2f3a-4b5c6d7e8f9a', '20222333445', 'Consultora Empresarial del Norte S.R.L.', 'Sociedad de Responsabilidad Limitada', 'CEN Consultores', 'NO HABIDO', 'SUSPENDIDO', '2016-02-14', 'La Libertad', 'Trujillo', 'Trujillo', 'Jr. Independencia 120, Trujillo', '2025-09-15 10:00:00');
INSERT INTO `empresa` (`id`, `ruc`, `nombre`, `tipo_contribuyente`, `ncomercial`, `condicion`, `estado_contribuyente`, `fechai`, `departamento`, `provincia`, `distrito`, `domicilio_fiscal`, `joined`) VALUES
('550e8400-e29b-41d4-a716-446655440000', '20123456789', 'Comercial Andina S.A.C.', 'Sociedad Anónima Cerrada', 'Andina Market', 'HABIDO', 'ACTIVO', '2010-05-15', 'Lima', 'Lima', 'Miraflores', 'Av. Larco 123, Miraflores', '2025-09-15 09:30:00');
INSERT INTO `empresa` (`id`, `ruc`, `nombre`, `tipo_contribuyente`, `ncomercial`, `condicion`, `estado_contribuyente`, `fechai`, `departamento`, `provincia`, `distrito`, `domicilio_fiscal`, `joined`) VALUES
('5c6d7e8f-9a0b-1c2d-3e4f-5a6b7c8d9e0f', '20444455556', 'Boutique Fashion Lima S.A.C.', 'Sociedad Anónima Cerrada', 'Fashion Lima', 'HABIDO', 'ACTIVO', '2016-12-01', 'Lima', 'Lima', 'San Borja', 'Av. San Luis 230, San Borja', '2025-09-15 10:00:00');
INSERT INTO `empresa` (`id`, `ruc`, `nombre`, `tipo_contribuyente`, `ncomercial`, `condicion`, `estado_contribuyente`, `fechai`, `departamento`, `provincia`, `distrito`, `domicilio_fiscal`, `joined`) VALUES
('5e6f7a8b-9c0d-1e2f-3a4b-5c6d7e8f9a0b', '20333444556', 'Clínica Vida y Salud S.A.C.', 'Sociedad Anónima Cerrada', 'Vida Salud', 'HABIDO', 'ACTIVO', '2011-08-30', 'Arequipa', 'Arequipa', 'Yanahuara', 'Av. Ejercito 670, Yanahuara', '2025-09-15 10:00:00');
INSERT INTO `empresa` (`id`, `ruc`, `nombre`, `tipo_contribuyente`, `ncomercial`, `condicion`, `estado_contribuyente`, `fechai`, `departamento`, `provincia`, `distrito`, `domicilio_fiscal`, `joined`) VALUES
('6d7e8f9a-0b1c-2d3e-4f5a-6b7c8d9e0f1a', '20555566667', 'Restaurante El Buen Sabor S.A.C.', 'Sociedad Anónima Cerrada', 'Buen Sabor', 'HABIDO', 'ACTIVO', '2019-09-15', 'Ica', 'Ica', 'Ica', 'Av. San Martín 560, Ica', '2025-09-15 10:00:00');
INSERT INTO `empresa` (`id`, `ruc`, `nombre`, `tipo_contribuyente`, `ncomercial`, `condicion`, `estado_contribuyente`, `fechai`, `departamento`, `provincia`, `distrito`, `domicilio_fiscal`, `joined`) VALUES
('6f7a8b9c-0d1e-2f3a-4b5c-6d7e8f9a0b1c', '20444555667', 'Supermercados El Sol S.A.', 'Sociedad Anónima', 'SolMarket', 'HABIDO', 'ACTIVO', '2009-10-20', 'Piura', 'Piura', 'Piura', 'Av. Grau 1500, Piura', '2025-09-15 10:00:00');
INSERT INTO `empresa` (`id`, `ruc`, `nombre`, `tipo_contribuyente`, `ncomercial`, `condicion`, `estado_contribuyente`, `fechai`, `departamento`, `provincia`, `distrito`, `domicilio_fiscal`, `joined`) VALUES
('6f9619ff-8b86-d011-b42d-00cf4fc964ff', '20567891234', 'Inversiones Pacífico E.I.R.L.', 'Empresa Individual de Responsabilidad Limitada', 'Pacífico Inversiones', 'HABIDO', 'ACTIVO', '2015-03-22', 'Arequipa', 'Arequipa', 'Cayma', 'Calle Los Pinos 450, Cayma', '2025-09-15 09:30:00');
INSERT INTO `empresa` (`id`, `ruc`, `nombre`, `tipo_contribuyente`, `ncomercial`, `condicion`, `estado_contribuyente`, `fechai`, `departamento`, `provincia`, `distrito`, `domicilio_fiscal`, `joined`) VALUES
('7a8b9c0d-1e2f-3a4b-5c6d-7e8f9a0b1c2d', '20555666778', 'Hoteles del Pacífico S.A.C.', 'Sociedad Anónima Cerrada', 'Pacífico Inn', 'HABIDO', 'ACTIVO', '2014-01-05', 'Tacna', 'Tacna', 'Tacna', 'Av. Bolognesi 654, Tacna', '2025-09-15 10:00:00');
INSERT INTO `empresa` (`id`, `ruc`, `nombre`, `tipo_contribuyente`, `ncomercial`, `condicion`, `estado_contribuyente`, `fechai`, `departamento`, `provincia`, `distrito`, `domicilio_fiscal`, `joined`) VALUES
('7e8f9a0b-1c2d-3e4f-5a6b-7c8d9e0f1a2b', '20666677778', 'Agroindustrial Los Olivos S.A.C.', 'Sociedad Anónima Cerrada', 'Los Olivos Agro', 'HABIDO', 'ACTIVO', '2014-07-20', 'Ucayali', 'Coronel Portillo', 'Pucallpa', 'Carretera Federico Basadre Km 8, Pucallpa', '2025-09-15 10:00:00');
INSERT INTO `empresa` (`id`, `ruc`, `nombre`, `tipo_contribuyente`, `ncomercial`, `condicion`, `estado_contribuyente`, `fechai`, `departamento`, `provincia`, `distrito`, `domicilio_fiscal`, `joined`) VALUES
('8b9c0d1e-2f3a-4b5c-6d7e-8f9a0b1c2d3e', '20666777889', 'Distribuidora Norteña S.R.L.', 'Sociedad de Responsabilidad Limitada', 'Disnor', 'HABIDO', 'ACTIVO', '2020-07-11', 'Cajamarca', 'Cajamarca', 'Cajamarca', 'Jr. 2 de Mayo 567, Cajamarca', '2025-09-15 10:00:00');
INSERT INTO `empresa` (`id`, `ruc`, `nombre`, `tipo_contribuyente`, `ncomercial`, `condicion`, `estado_contribuyente`, `fechai`, `departamento`, `provincia`, `distrito`, `domicilio_fiscal`, `joined`) VALUES
('8d12f6c2-3b9d-4a2e-94de-7b5c9e2d12f4', '20789123456', 'Agroexportadora Valle Verde S.A.C.', 'Sociedad Anónima Cerrada', 'Valle Verde Export', 'NO HABIDO', 'SUSPENDIDO', '2020-01-18', 'Piura', 'Piura', 'Catacaos', 'Carretera Piura–Catacaos Km 5, Catacaos', '2025-09-15 09:30:00');
INSERT INTO `empresa` (`id`, `ruc`, `nombre`, `tipo_contribuyente`, `ncomercial`, `condicion`, `estado_contribuyente`, `fechai`, `departamento`, `provincia`, `distrito`, `domicilio_fiscal`, `joined`) VALUES
('8f9a0b1c-2d3e-4f5a-6b7c-8d9e0f1a2b3c', '20777788889', 'Consultora Digital Andes S.A.C.', 'Sociedad Anónima Cerrada', 'Andes Digital', 'NO HABIDO', 'SUSPENDIDO', '2017-11-11', 'Ayacucho', 'Huamanga', 'Ayacucho', 'Jr. 28 de Julio 180, Ayacucho', '2025-09-15 10:00:00');
INSERT INTO `empresa` (`id`, `ruc`, `nombre`, `tipo_contribuyente`, `ncomercial`, `condicion`, `estado_contribuyente`, `fechai`, `departamento`, `provincia`, `distrito`, `domicilio_fiscal`, `joined`) VALUES
('9a0b1c2d-3e4f-5a6b-7c8d-9e0f1a2b3c4d', '20888899990', 'Servicios Médicos Integral Salud S.A.', 'Sociedad Anónima', 'Integral Salud', 'HABIDO', 'ACTIVO', '2012-06-02', 'Madre de Dios', 'Tambopata', 'Puerto Maldonado', 'Av. León Velarde 420, Puerto Maldonado', '2025-09-15 10:00:00');
INSERT INTO `empresa` (`id`, `ruc`, `nombre`, `tipo_contribuyente`, `ncomercial`, `condicion`, `estado_contribuyente`, `fechai`, `departamento`, `provincia`, `distrito`, `domicilio_fiscal`, `joined`) VALUES
('9c0d1e2f-3a4b-5c6d-7e8f-9a0b1c2d3e4f', '20777888990', 'Agencia de Viajes Mundo Tours S.A.C.', 'Sociedad Anónima Cerrada', 'Mundo Tours', 'HABIDO', 'ACTIVO', '2018-05-18', 'Loreto', 'Maynas', 'Iquitos', 'Calle Prospero 120, Iquitos', '2025-09-15 10:00:00');
INSERT INTO `empresa` (`id`, `ruc`, `nombre`, `tipo_contribuyente`, `ncomercial`, `condicion`, `estado_contribuyente`, `fechai`, `departamento`, `provincia`, `distrito`, `domicilio_fiscal`, `joined`) VALUES
('9f8c7b6a-5432-4d1e-9876-1234567890ab', '20456789123', 'Constructora AndePerú S.R.L.', 'Sociedad de Responsabilidad Limitada', 'AndePerú', 'HABIDO', 'ACTIVO', '2012-07-05', 'La Libertad', 'Trujillo', 'Victor Larco Herrera', 'Av. Mansiche 234, Trujillo', '2025-09-15 09:30:00');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `evento`
--

CREATE TABLE `evento` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `codigo_tipo_evento` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `tipo_evento` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `asunto` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `descripcion` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `fecha` date NOT NULL,
  `lugar` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `inicio` time DEFAULT NULL,
  `finalizado` time DEFAULT NULL,
  `organizado_por` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `evento`
--

INSERT INTO `evento` (`id`, `codigo_tipo_evento`, `tipo_evento`, `asunto`, `descripcion`, `fecha`, `lugar`, `inicio`, `finalizado`, `organizado_por`, `created_at`, `updated_at`) VALUES
('860721cd-32e3-4bd7-86a4-9d8f0ba3fcda', 'conf', 'Conferencia', 'Conferencia papa', 'descripción', '2025-09-30', 'Iglesia san agustin', '19:30:00', '20:30:00', 'Arzobispo', '2025-09-29 11:36:18', '2025-09-29 11:36:18');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `evento_asistencia`
--

CREATE TABLE `evento_asistencia` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `id_evento` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `id_hermano` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `asistencia` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `evento_tipo`
--

CREATE TABLE `evento_tipo` (
  `id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `codigo_evento` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `tipo_evento` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `estado` enum('ACTIVO','INACTIVO') COLLATE utf8mb4_general_ci DEFAULT 'ACTIVO',
  `descripcion` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `evento_tipo`
--

INSERT INTO `evento_tipo` (`id`, `codigo_evento`, `tipo_evento`, `estado`, `descripcion`, `created_at`, `updated_at`) VALUES
('dfcc1fff-eaa0-4a7a-a381-6464dac8a46c', 'conf', 'Conferencia', 'ACTIVO', 'Descripción de la conferencia', '2025-09-29 04:22:23', '2025-09-29 04:22:23');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `inventario`
--

CREATE TABLE `inventario` (
  `id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `codigo` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `nombre` varchar(200) COLLATE utf8mb4_general_ci NOT NULL,
  `descripcion` text COLLATE utf8mb4_general_ci,
  `tipo_inventario_id` char(36) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `categoria_inventario_id` char(36) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `unidad_medida_id` char(36) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `ubicacion_id` char(36) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `stock_minimo` decimal(10,2) DEFAULT '0.00',
  `stock_maximo` decimal(10,2) DEFAULT '0.00',
  `stock_actual` decimal(10,2) DEFAULT '0.00',
  `precio_unitario` decimal(10,2) DEFAULT '0.00',
  `observaciones` text COLLATE utf8mb4_general_ci,
  `estado` enum('ACTIVO','INACTIVO') COLLATE utf8mb4_general_ci DEFAULT 'ACTIVO',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `inventario`
--

INSERT INTO `inventario` (`id`, `codigo`, `nombre`, `descripcion`, `tipo_inventario_id`, `categoria_inventario_id`, `unidad_medida_id`, `ubicacion_id`, `stock_minimo`, `stock_maximo`, `stock_actual`, `precio_unitario`, `observaciones`, `estado`, `created_at`, `updated_at`) VALUES
('44df265a-9c90-11f0-ab8b-61762f892312', 'PROD001', 'Laptop HP', 'Laptop HP Pavilion 15', NULL, '44dbfcb4-9c90-11f0-ab8b-61762f892312', NULL, NULL, 5.00, 50.00, 25.00, 2500.00, NULL, 'ACTIVO', '2025-09-28 17:26:29', '2025-09-28 17:26:29');
INSERT INTO `inventario` (`id`, `codigo`, `nombre`, `descripcion`, `tipo_inventario_id`, `categoria_inventario_id`, `unidad_medida_id`, `ubicacion_id`, `stock_minimo`, `stock_maximo`, `stock_actual`, `precio_unitario`, `observaciones`, `estado`, `created_at`, `updated_at`) VALUES
('44df5d28-9c90-11f0-ab8b-61762f892312', 'PROD002', 'Mouse Inalámbrico', 'Mouse inalámbrico Logitech', NULL, '44dbfcb4-9c90-11f0-ab8b-61762f892312', NULL, NULL, 10.00, 100.00, 45.00, 35.00, NULL, 'ACTIVO', '2025-09-28 17:26:29', '2025-09-28 17:26:29');
INSERT INTO `inventario` (`id`, `codigo`, `nombre`, `descripcion`, `tipo_inventario_id`, `categoria_inventario_id`, `unidad_medida_id`, `ubicacion_id`, `stock_minimo`, `stock_maximo`, `stock_actual`, `precio_unitario`, `observaciones`, `estado`, `created_at`, `updated_at`) VALUES
('44df5ec2-9c90-11f0-ab8b-61762f892312', 'PROD003', 'Camisa Polo', 'Camisa polo de algodón', NULL, '44dd240e-9c90-11f0-ab8b-61762f892312', NULL, NULL, 20.00, 200.00, 150.00, 45.00, NULL, 'ACTIVO', '2025-09-28 17:26:29', '2025-09-28 17:26:29');
INSERT INTO `inventario` (`id`, `codigo`, `nombre`, `descripcion`, `tipo_inventario_id`, `categoria_inventario_id`, `unidad_medida_id`, `ubicacion_id`, `stock_minimo`, `stock_maximo`, `stock_actual`, `precio_unitario`, `observaciones`, `estado`, `created_at`, `updated_at`) VALUES
('9e83c129-90f0-41ad-ab85-bf2d8d0d6f6f', 'TEST002', 'Producto de Prueba 2', 'Descripción de prueba', NULL, NULL, NULL, NULL, 5.00, 100.00, 50.00, 25.50, NULL, 'ACTIVO', '2025-09-28 21:55:34', '2025-09-28 21:55:34');
INSERT INTO `inventario` (`id`, `codigo`, `nombre`, `descripcion`, `tipo_inventario_id`, `categoria_inventario_id`, `unidad_medida_id`, `ubicacion_id`, `stock_minimo`, `stock_maximo`, `stock_actual`, `precio_unitario`, `observaciones`, `estado`, `created_at`, `updated_at`) VALUES
('ca943ce6-9c85-11f0-ab8b-61762f892312', 'INV001', 'Smartphone Samsung', 'Smartphone modelo Galaxy', 'c6c5ea84-9c7a-11f0-ab8b-61762f892312', '171c85e6-9c7c-11f0-ab8b-61762f892312', '834bb12a-9c80-11f0-ab8b-61762f892312', NULL, 10.00, 100.00, 50.00, 500.00, 'Producto en buen estado', 'ACTIVO', '2025-09-28 16:11:29', '2025-09-28 16:11:29');
INSERT INTO `inventario` (`id`, `codigo`, `nombre`, `descripcion`, `tipo_inventario_id`, `categoria_inventario_id`, `unidad_medida_id`, `ubicacion_id`, `stock_minimo`, `stock_maximo`, `stock_actual`, `precio_unitario`, `observaciones`, `estado`, `created_at`, `updated_at`) VALUES
('ca957520-9c85-11f0-ab8b-61762f892312', 'INV002', 'Martillo', 'Martillo de acero para construcción', 'c6c6b234-9c7a-11f0-ab8b-61762f892312', '171cf170-9c7c-11f0-ab8b-61762f892312', '834c9c34-9c80-11f0-ab8b-61762f892312', NULL, 5.00, 30.00, 15.00, 20.00, 'Herramienta de calidad', 'INACTIVO', '2025-09-28 16:11:29', '2025-09-28 16:11:29');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `inventario_categorias`
--

CREATE TABLE `inventario_categorias` (
  `id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `codigo` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `nombre` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `descripcion` text COLLATE utf8mb4_general_ci,
  `tipo_inventario_id` char(36) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `estado` enum('ACTIVO','INACTIVO') COLLATE utf8mb4_general_ci DEFAULT 'ACTIVO',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `inventario_categorias`
--

INSERT INTO `inventario_categorias` (`id`, `codigo`, `nombre`, `descripcion`, `tipo_inventario_id`, `estado`, `created_at`, `updated_at`) VALUES
('171c85e6-9c7c-11f0-ab8b-61762f892312', 'CAT001', 'Electrónica', 'Productos electrónicos de inventario', 'c6c5ea84-9c7a-11f0-ab8b-61762f892312', 'ACTIVO', '2025-09-28 15:02:02', '2025-09-28 15:02:02');
INSERT INTO `inventario_categorias` (`id`, `codigo`, `nombre`, `descripcion`, `tipo_inventario_id`, `estado`, `created_at`, `updated_at`) VALUES
('171cf170-9c7c-11f0-ab8b-61762f892312', 'CAT002', 'Herramientas Manuales', 'Herramientas manuales de trabajo', 'c6c6b234-9c7a-11f0-ab8b-61762f892312', 'ACTIVO', '2025-09-28 15:02:02', '2025-09-28 15:02:02');
INSERT INTO `inventario_categorias` (`id`, `codigo`, `nombre`, `descripcion`, `tipo_inventario_id`, `estado`, `created_at`, `updated_at`) VALUES
('44dbfcb4-9c90-11f0-ab8b-61762f892312', 'ELEC', 'Electrónicos', 'Productos electrónicos', NULL, 'ACTIVO', '2025-09-28 17:26:29', '2025-09-28 17:26:29');
INSERT INTO `inventario_categorias` (`id`, `codigo`, `nombre`, `descripcion`, `tipo_inventario_id`, `estado`, `created_at`, `updated_at`) VALUES
('44dd240e-9c90-11f0-ab8b-61762f892312', 'ROPA', 'Ropa', 'Prendas de vestir', NULL, 'ACTIVO', '2025-09-28 17:26:29', '2025-09-28 17:26:29');
INSERT INTO `inventario_categorias` (`id`, `codigo`, `nombre`, `descripcion`, `tipo_inventario_id`, `estado`, `created_at`, `updated_at`) VALUES
('44dd33a4-9c90-11f0-ab8b-61762f892312', 'OFIC', 'Oficina', 'Materiales de oficina', '550e8400-e29b-41d4-a716-446655440002', 'ACTIVO', '2025-09-28 17:26:29', '2025-09-28 17:26:29');
INSERT INTO `inventario_categorias` (`id`, `codigo`, `nombre`, `descripcion`, `tipo_inventario_id`, `estado`, `created_at`, `updated_at`) VALUES
('44dd35f2-9c90-11f0-ab8b-61762f892312', 'LIMP', 'Limpieza', 'Productos de limpieza', '550e8400-e29b-41d4-a716-446655440002', 'ACTIVO', '2025-09-28 17:26:29', '2025-09-28 17:26:29');
INSERT INTO `inventario_categorias` (`id`, `codigo`, `nombre`, `descripcion`, `tipo_inventario_id`, `estado`, `created_at`, `updated_at`) VALUES
('596d3a7a-9c7d-11f0-ab8b-61762f892312', 'CAT003', 'Insumos', 'Categoría para insumos médicos y materiales', NULL, 'INACTIVO', '2025-09-28 15:11:03', '2025-09-28 15:11:03');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `inventario_movimientos`
--

CREATE TABLE `inventario_movimientos` (
  `id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `inventario_id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `tipo_movimiento_id` char(36) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `cantidad` decimal(10,2) NOT NULL,
  `precio_unitario` decimal(10,2) DEFAULT '0.00',
  `total` decimal(10,2) GENERATED ALWAYS AS ((`cantidad` * `precio_unitario`)) STORED,
  `stock_anterior` decimal(10,2) NOT NULL,
  `stock_nuevo` decimal(10,2) NOT NULL,
  `motivo` text COLLATE utf8mb4_general_ci,
  `documento_referencia` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `usuario_id` char(36) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `fecha_movimiento` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `inventario_movimientos`
--

INSERT INTO `inventario_movimientos` (`id`, `inventario_id`, `tipo_movimiento_id`, `cantidad`, `precio_unitario`, `stock_anterior`, `stock_nuevo`, `motivo`, `documento_referencia`, `usuario_id`, `fecha_movimiento`, `created_at`) VALUES
('738e4178-9c8d-11f0-ab8b-61762f892312', 'ca943ce6-9c85-11f0-ab8b-61762f892312', 'aae8a6dc-9c7d-11f0-ab8b-61762f892312', 20.00, 500.00, 50.00, 70.00, 'Ingreso de stock', 'FAC12345', '738e7012-9c8d-11f0-ab8b-61762f892312', '2025-09-28 17:06:19', '2025-09-28 17:06:19');
INSERT INTO `inventario_movimientos` (`id`, `inventario_id`, `tipo_movimiento_id`, `cantidad`, `precio_unitario`, `stock_anterior`, `stock_nuevo`, `motivo`, `documento_referencia`, `usuario_id`, `fecha_movimiento`, `created_at`) VALUES
('738eb7f2-9c8d-11f0-ab8b-61762f892312', 'ca957520-9c85-11f0-ab8b-61762f892312', 'aae9f078-9c7d-11f0-ab8b-61762f892312', 10.00, 20.00, 15.00, 5.00, 'Salida por venta', 'VTA67890', '738ebdb0-9c8d-11f0-ab8b-61762f892312', '2025-09-28 17:06:19', '2025-09-28 17:06:19');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `inventario_tipos`
--

CREATE TABLE `inventario_tipos` (
  `id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `codigo` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `nombre` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `descripcion` text COLLATE utf8mb4_general_ci,
  `estado` enum('ACTIVO','INACTIVO') COLLATE utf8mb4_general_ci DEFAULT 'ACTIVO',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `inventario_tipos`
--

INSERT INTO `inventario_tipos` (`id`, `codigo`, `nombre`, `descripcion`, `estado`, `created_at`, `updated_at`) VALUES
('07d92f68-ef12-4403-8fd5-8ff539043bd9', 'prod011', 'Producto 01', 'descripción del producto', 'ACTIVO', '2025-09-28 14:22:01', '2025-09-28 14:22:01');
INSERT INTO `inventario_tipos` (`id`, `codigo`, `nombre`, `descripcion`, `estado`, `created_at`, `updated_at`) VALUES
('26d21be2-1197-45c1-85b8-0eabe66598c0', 'product001', 'Producto 01', 'Descripción del producto', 'ACTIVO', '2025-09-28 14:20:58', '2025-09-28 14:20:58');
INSERT INTO `inventario_tipos` (`id`, `codigo`, `nombre`, `descripcion`, `estado`, `created_at`, `updated_at`) VALUES
('53e3830b-b2fa-4928-b657-44cfd2ca0d35', 'product003', 'producto 03', 'Descripción del producto 03 - editado', 'ACTIVO', '2025-09-28 15:00:28', '2025-09-28 15:00:47');
INSERT INTO `inventario_tipos` (`id`, `codigo`, `nombre`, `descripcion`, `estado`, `created_at`, `updated_at`) VALUES
('550e8400-e29b-41d4-a716-446655440001', 'PROD', 'Productos', 'Productos para venta', 'ACTIVO', '2025-09-28 14:59:32', '2025-09-28 14:59:32');
INSERT INTO `inventario_tipos` (`id`, `codigo`, `nombre`, `descripcion`, `estado`, `created_at`, `updated_at`) VALUES
('550e8400-e29b-41d4-a716-446655440002', 'MAT', 'Materiales', 'Materiales de oficina', 'ACTIVO', '2025-09-28 14:59:32', '2025-09-28 14:59:32');
INSERT INTO `inventario_tipos` (`id`, `codigo`, `nombre`, `descripcion`, `estado`, `created_at`, `updated_at`) VALUES
('c6c5ea84-9c7a-11f0-ab8b-61762f892312', 'TIPO001', 'Producto', 'Productos generales de inventario', 'ACTIVO', '2025-09-28 14:52:38', '2025-09-28 14:52:38');
INSERT INTO `inventario_tipos` (`id`, `codigo`, `nombre`, `descripcion`, `estado`, `created_at`, `updated_at`) VALUES
('c6c6b234-9c7a-11f0-ab8b-61762f892312', 'TIPO002', 'Herramienta', 'Herramientas y equipos de trabajo', 'ACTIVO', '2025-09-28 14:52:38', '2025-09-28 14:52:38');
INSERT INTO `inventario_tipos` (`id`, `codigo`, `nombre`, `descripcion`, `estado`, `created_at`, `updated_at`) VALUES
('c6c6b6a8-9c7a-11f0-ab8b-61762f892312', 'TIPO003', 'Material', 'Materiales de oficina y otros', 'INACTIVO', '2025-09-28 14:52:38', '2025-09-28 14:52:38');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `inventario_tipos_movimiento`
--

CREATE TABLE `inventario_tipos_movimiento` (
  `id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `codigo` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `nombre` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `descripcion` text COLLATE utf8mb4_general_ci,
  `afecta_stock` enum('ENTRADA','SALIDA','NEUTRO') COLLATE utf8mb4_general_ci DEFAULT 'NEUTRO',
  `requiere_autorizacion` tinyint(1) DEFAULT '0',
  `estado` enum('ACTIVO','INACTIVO') COLLATE utf8mb4_general_ci DEFAULT 'ACTIVO',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `inventario_tipos_movimiento`
--

INSERT INTO `inventario_tipos_movimiento` (`id`, `codigo`, `nombre`, `descripcion`, `afecta_stock`, `requiere_autorizacion`, `estado`, `created_at`, `updated_at`) VALUES
('aae8a6dc-9c7d-11f0-ab8b-61762f892312', 'MOV001', 'Ingreso', 'Ingreso de productos al inventario', 'ENTRADA', 0, 'ACTIVO', '2025-09-28 15:13:20', '2025-09-28 15:13:20');
INSERT INTO `inventario_tipos_movimiento` (`id`, `codigo`, `nombre`, `descripcion`, `afecta_stock`, `requiere_autorizacion`, `estado`, `created_at`, `updated_at`) VALUES
('aae9f078-9c7d-11f0-ab8b-61762f892312', 'MOV002', 'Salida', 'Salida de productos del inventario', 'SALIDA', 1, 'ACTIVO', '2025-09-28 15:13:20', '2025-09-28 15:13:20');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `inventario_ubicaciones`
--

CREATE TABLE `inventario_ubicaciones` (
  `id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `codigo` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `nombre` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `descripcion` text COLLATE utf8mb4_general_ci,
  `direccion` text COLLATE utf8mb4_general_ci,
  `responsable` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `estado` enum('ACTIVO','INACTIVO') COLLATE utf8mb4_general_ci DEFAULT 'ACTIVO',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `inventario_ubicaciones`
--

INSERT INTO `inventario_ubicaciones` (`id`, `codigo`, `nombre`, `descripcion`, `direccion`, `responsable`, `estado`, `created_at`, `updated_at`) VALUES
('04d80c69-bd13-4104-a214-7eac8855a4c4', 'BOD002', 'Bodega Sur', 'Bodega ubicada en el sector sur', NULL, NULL, 'INACTIVO', '2025-09-28 20:30:48', '2025-09-28 20:30:48');
INSERT INTO `inventario_ubicaciones` (`id`, `codigo`, `nombre`, `descripcion`, `direccion`, `responsable`, `estado`, `created_at`, `updated_at`) VALUES
('44d35e77-2fd3-429e-8bd4-9649d13966df', 'DEP001', 'Depósito Central', 'Depósito central de materiales', NULL, NULL, 'ACTIVO', '2025-09-28 20:30:48', '2025-09-28 20:30:48');
INSERT INTO `inventario_ubicaciones` (`id`, `codigo`, `nombre`, `descripcion`, `direccion`, `responsable`, `estado`, `created_at`, `updated_at`) VALUES
('53b51e74-4c57-4806-a007-814b358d3ceb', 'BOD001', 'Bodega Norte', 'Bodega ubicada en el sector norte', NULL, NULL, 'ACTIVO', '2025-09-28 20:30:48', '2025-09-28 20:30:48');
INSERT INTO `inventario_ubicaciones` (`id`, `codigo`, `nombre`, `descripcion`, `direccion`, `responsable`, `estado`, `created_at`, `updated_at`) VALUES
('61152e91-9963-4dbb-b4cd-dd6542e62816', 'ALM002', 'Almacén Secundario', 'Almacén secundario para productos especiales', NULL, NULL, 'ACTIVO', '2025-09-28 20:30:48', '2025-09-28 20:30:48');
INSERT INTO `inventario_ubicaciones` (`id`, `codigo`, `nombre`, `descripcion`, `direccion`, `responsable`, `estado`, `created_at`, `updated_at`) VALUES
('94dd4e69-71ff-48ff-a6ce-55db0d48fc73', 'ALM001', 'Almacén Principal', 'Almacén principal de la empresa', NULL, NULL, 'ACTIVO', '2025-09-28 20:30:48', '2025-09-28 20:30:48');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `inventario_unidades_medida`
--

CREATE TABLE `inventario_unidades_medida` (
  `id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `codigo` varchar(10) COLLATE utf8mb4_general_ci NOT NULL,
  `nombre` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `abreviatura` varchar(10) COLLATE utf8mb4_general_ci NOT NULL,
  `descripcion` text COLLATE utf8mb4_general_ci,
  `estado` enum('ACTIVO','INACTIVO') COLLATE utf8mb4_general_ci DEFAULT 'ACTIVO',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `inventario_unidades_medida`
--

INSERT INTO `inventario_unidades_medida` (`id`, `codigo`, `nombre`, `abreviatura`, `descripcion`, `estado`, `created_at`, `updated_at`) VALUES
('834bb12a-9c80-11f0-ab8b-61762f892312', 'UM001', 'Kilogramo', 'kg', 'Unidad de medida para peso', 'ACTIVO', '2025-09-28 15:33:42', '2025-09-28 15:33:42');
INSERT INTO `inventario_unidades_medida` (`id`, `codigo`, `nombre`, `abreviatura`, `descripcion`, `estado`, `created_at`, `updated_at`) VALUES
('834c9c34-9c80-11f0-ab8b-61762f892312', 'UM002', 'Metro', 'm', 'Unidad de medida para longitud', 'INACTIVO', '2025-09-28 15:33:42', '2025-09-28 15:33:42');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `metodo_pago`
--

CREATE TABLE `metodo_pago` (
  `id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `codigo` varchar(10) COLLATE utf8mb4_general_ci NOT NULL,
  `nombre` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `activo` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `metodo_pago`
--

INSERT INTO `metodo_pago` (`id`, `codigo`, `nombre`, `activo`) VALUES
('18def9bc-91e2-11f0-b02c-b54d640e1a59', '1', 'Pago Efectivo', 1);
INSERT INTO `metodo_pago` (`id`, `codigo`, `nombre`, `activo`) VALUES
('18df1b04-91e2-11f0-b02c-b54d640e1a59', '2', 'Dep. Caja Arequipa', 1);
INSERT INTO `metodo_pago` (`id`, `codigo`, `nombre`, `activo`) VALUES
('18df1c1c-91e2-11f0-b02c-b54d640e1a59', '3', 'Trans. Caja Arequipa', 1);
INSERT INTO `metodo_pago` (`id`, `codigo`, `nombre`, `activo`) VALUES
('18df1c62-91e2-11f0-b02c-b54d640e1a59', '4', 'Dep. BCP', 1);
INSERT INTO `metodo_pago` (`id`, `codigo`, `nombre`, `activo`) VALUES
('18df1c94-91e2-11f0-b02c-b54d640e1a59', '5', 'Trans. BCP', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pago_egreso`
--

CREATE TABLE `pago_egreso` (
  `idpago` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `idegreso` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `fecha` date NOT NULL,
  `monto` decimal(10,2) NOT NULL,
  `moneda` varchar(3) COLLATE utf8mb4_general_ci NOT NULL,
  `metodo_pago` varchar(50) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `pago_egreso`
--

INSERT INTO `pago_egreso` (`idpago`, `idegreso`, `fecha`, `monto`, `moneda`, `metodo_pago`) VALUES
('paaa-1111-aaaa-1111-aaaa1111aaaa', 'aaaa1111-aaaa-1111-aaaa-111111111111', '2025-09-02', 5900.00, 'PEN', 'Transferencia Bancaria');
INSERT INTO `pago_egreso` (`idpago`, `idegreso`, `fecha`, `monto`, `moneda`, `metodo_pago`) VALUES
('pbbb-2222-bbbb-2222-bbbb2222bbbb', 'bbbb2222-bbbb-2222-bbbb-222222222222', '2025-09-06', 944.00, 'PEN', 'Efectivo');
INSERT INTO `pago_egreso` (`idpago`, `idegreso`, `fecha`, `monto`, `moneda`, `metodo_pago`) VALUES
('pccc-3333-cccc-3333-cccc3333cccc', 'cccc3333-cccc-3333-cccc-333333333333', '2025-09-11', 1416.00, 'USD', 'Tarjeta de Crédito');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `proveedor`
--

CREATE TABLE `proveedor` (
  `id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `tipo_documento` varchar(10) COLLATE utf8mb4_general_ci NOT NULL,
  `numero_documento` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `razon_social` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `nombre_comercial` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `direccion` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `telefono` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `correo` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `proveedor`
--

INSERT INTO `proveedor` (`id`, `tipo_documento`, `numero_documento`, `razon_social`, `nombre_comercial`, `direccion`, `telefono`, `correo`) VALUES
('11111111-1111-1111-1111-111111111111', 'RUC', '20123456789', 'Proveedor de Tecnología SAC', 'TechPerú', 'Av. Principal 123 - Lima', '012345678', 'contacto@techperu.com');
INSERT INTO `proveedor` (`id`, `tipo_documento`, `numero_documento`, `razon_social`, `nombre_comercial`, `direccion`, `telefono`, `correo`) VALUES
('22222222-2222-2222-2222-222222222222', 'RUC', '20456789123', 'Distribuidora de Útiles SAC', 'UtilMarket', 'Jr. Comercio 456 - Arequipa', '054987654', 'ventas@utilmarket.com');
INSERT INTO `proveedor` (`id`, `tipo_documento`, `numero_documento`, `razon_social`, `nombre_comercial`, `direccion`, `telefono`, `correo`) VALUES
('33333333-3333-3333-3333-333333333333', 'DNI', '87654321', 'Juan Pérez', NULL, 'Calle Los Laureles 789 - Cusco', '084765432', 'juanperez@gmail.com');
INSERT INTO `proveedor` (`id`, `tipo_documento`, `numero_documento`, `razon_social`, `nombre_comercial`, `direccion`, `telefono`, `correo`) VALUES
('426f2f03-be2d-4fca-a4e9-4f37e1a631a7', 'RUC', '10481890867', 'Arturo Ticona', 'Room Estudio Creativo', 'Av los gatitos', '921326312', 'aticona@roomstudio.pe');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `requerimientos`
--

CREATE TABLE `requerimientos` (
  `id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `solicitante` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `tipo_codigo` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `tipo_nombre` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `descripcion` text COLLATE utf8mb4_general_ci NOT NULL,
  `fecha_solicitud` date NOT NULL,
  `estado` enum('Pendiente','En Proceso','Aprobado','Rechazado') COLLATE utf8mb4_general_ci DEFAULT 'Pendiente',
  `observaciones` text COLLATE utf8mb4_general_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `requerimientos`
--

INSERT INTO `requerimientos` (`id`, `solicitante`, `tipo_codigo`, `tipo_nombre`, `descripcion`, `fecha_solicitud`, `estado`, `observaciones`, `created_at`, `updated_at`) VALUES
('f953bfb0-9e1b-11f0-8b43-2f0fbe8a7bca', 'f658cdb1-94f7-4531-a9ed-0a34dfe51e3b', 'REQ-001', 'Solicitud de equipo de oficina', 'Se solicita la compra de una impresora para el departamento', '2025-09-25', 'Pendiente', 'Pendiente aprobación por parte de la gerencia', '2025-09-30 16:39:03', '2025-09-30 16:39:03');
INSERT INTO `requerimientos` (`id`, `solicitante`, `tipo_codigo`, `tipo_nombre`, `descripcion`, `fecha_solicitud`, `estado`, `observaciones`, `created_at`, `updated_at`) VALUES
('f953d004-9e1b-11f0-8b43-2f0fbe8a7bca', 'f658cdb1-94f7-4531-a9ed-0a34dfe51e3b', 'REQ-002', 'Revisión de documentos archivados', 'Revisión de documentos antiguos para actualización', '2025-09-24', 'En Proceso', 'Requiere organización por parte del área de archivo', '2025-09-30 16:39:03', '2025-09-30 16:39:03');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `requerimientos_tipos`
--

CREATE TABLE `requerimientos_tipos` (
  `id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `codigo` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `nombre` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `estado` enum('Activo','Inactivo') COLLATE utf8mb4_general_ci DEFAULT 'Activo',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `requerimientos_tipos`
--

INSERT INTO `requerimientos_tipos` (`id`, `codigo`, `nombre`, `estado`, `created_at`, `updated_at`) VALUES
('f94d9b4e-9e1b-11f0-8b43-2f0fbe8a7bca', 'REQ-001', 'Solicitud de equipo de oficina', 'Activo', '2025-09-30 16:39:03', '2025-09-30 16:39:03');
INSERT INTO `requerimientos_tipos` (`id`, `codigo`, `nombre`, `estado`, `created_at`, `updated_at`) VALUES
('f94de41e-9e1b-11f0-8b43-2f0fbe8a7bca', 'REQ-002', 'Revisión de documentos archivados', 'Activo', '2025-09-30 16:39:03', '2025-09-30 16:39:03');
INSERT INTO `requerimientos_tipos` (`id`, `codigo`, `nombre`, `estado`, `created_at`, `updated_at`) VALUES
('f94de4aa-9e1b-11f0-8b43-2f0fbe8a7bca', 'REQ-003', 'Aprobación de proyectos internos', 'Activo', '2025-09-30 16:39:03', '2025-09-30 16:39:03');
INSERT INTO `requerimientos_tipos` (`id`, `codigo`, `nombre`, `estado`, `created_at`, `updated_at`) VALUES
('f94de4f0-9e1b-11f0-8b43-2f0fbe8a7bca', 'REQ-004', 'Solicitud de ampliación de plazo', 'Inactivo', '2025-09-30 16:39:03', '2025-09-30 16:39:03');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `roles`
--

CREATE TABLE `roles` (
  `id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `name` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `permissions` json NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `roles`
--

INSERT INTO `roles` (`id`, `name`, `permissions`, `created_at`) VALUES
('550e8400-e29b-41d4-a716-446655440001', 'admin', '{\"user\": true, \"admin\": true, \"moderator\": true}', '2025-08-30 20:46:49');
INSERT INTO `roles` (`id`, `name`, `permissions`, `created_at`) VALUES
('550e8400-e29b-41d4-a716-446655440002', 'moderator', '{\"user\": true, \"moderator\": true}', '2025-08-30 20:46:49');
INSERT INTO `roles` (`id`, `name`, `permissions`, `created_at`) VALUES
('550e8400-e29b-41d4-a716-446655440003', 'user', '{\"user\": true}', '2025-08-30 20:46:49');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sucursal`
--

CREATE TABLE `sucursal` (
  `id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `idsunat` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `idlocal` varchar(255) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipo_documento_egreso`
--

CREATE TABLE `tipo_documento_egreso` (
  `id` varchar(2) COLLATE utf8mb4_general_ci NOT NULL,
  `descripcion` varchar(100) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tipo_documento_egreso`
--

INSERT INTO `tipo_documento_egreso` (`id`, `descripcion`) VALUES
('00', 'Planilla de movilidad');
INSERT INTO `tipo_documento_egreso` (`id`, `descripcion`) VALUES
('01', 'Factura');
INSERT INTO `tipo_documento_egreso` (`id`, `descripcion`) VALUES
('02', 'Recibo por Honorarios');
INSERT INTO `tipo_documento_egreso` (`id`, `descripcion`) VALUES
('03', 'Boleta');
INSERT INTO `tipo_documento_egreso` (`id`, `descripcion`) VALUES
('12', 'Ticket de máquina');
INSERT INTO `tipo_documento_egreso` (`id`, `descripcion`) VALUES
('14', 'Recibos de servicios públicos');
INSERT INTO `tipo_documento_egreso` (`id`, `descripcion`) VALUES
('16', 'Boletos de viaje');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `users`
--

CREATE TABLE `users` (
  `id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `username` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `pic_user` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `active` tinyint DEFAULT '1',
  `email_verified` tinyint DEFAULT '0',
  `role_id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `name`, `pic_user`, `active`, `email_verified`, `role_id`, `created_at`, `updated_at`) VALUES
('0142f3e0-1ec8-4092-af52-1e8e45b781fd', 'brimar', 'brimar@roomstudio.pe', '$2a$12$bETEEIUJcMtM3j0QxIyUCeZfEzg74J0V3zNfL/qg7IUNvNrR91RF.', 'Brisa Corrales', NULL, 1, 0, '550e8400-e29b-41d4-a716-446655440003', '2025-09-03 14:44:07', '2025-09-12 14:13:23');
INSERT INTO `users` (`id`, `username`, `email`, `password`, `name`, `pic_user`, `active`, `email_verified`, `role_id`, `created_at`, `updated_at`) VALUES
('1295a33f-1b98-4990-be28-59898ce3c7d6', 'aticona', 'aticona@roomstudio.pe', '$2b$12$fUt6azQchgDN6DwPyLU0aOBv7omZcBJCCH78wXZeyDhkB4V4YSCZW', 'Arturo Ticona Apaco', '/uploads/avatars/avatar_1295a33f-1b98-4990-be28-59898ce3c7d6_7ba63f78-8c26-4d9e-9dce-cd4f2f500235.webp', 1, 1, '550e8400-e29b-41d4-a716-446655440002', '2025-08-30 21:17:06', '2025-09-04 04:22:30');
INSERT INTO `users` (`id`, `username`, `email`, `password`, `name`, `pic_user`, `active`, `email_verified`, `role_id`, `created_at`, `updated_at`) VALUES
('b10ac315-f8b7-48c9-b00c-26bb82324a1f', 'test', 'test@test.com', '$2b$12$BGWisfKIooz3b/Z3yWbNJe2wyZB5Oazr0SMLcYjwv8hRAr/nwhDva', 'Usuario de Prueba', NULL, 1, 0, '550e8400-e29b-41d4-a716-446655440003', '2025-08-30 21:33:04', '2025-08-30 21:33:04');
INSERT INTO `users` (`id`, `username`, `email`, `password`, `name`, `pic_user`, `active`, `email_verified`, `role_id`, `created_at`, `updated_at`) VALUES
('cad89434-2b10-4d53-b7a5-81b666c656a8', 'kvilca', 'kvilca@roomstudio.pe', '$2b$12$.Usj7MbmgVuM6ZPOTrf/zOx4ZP9/.Xw.4CSMCfoZbfYHMBnCmE7E6', 'Karina Vilca', NULL, 1, 0, '550e8400-e29b-41d4-a716-446655440003', '2025-08-30 21:19:28', '2025-08-30 21:19:28');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `user_sessions`
--

CREATE TABLE `user_sessions` (
  `id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `user_id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `token_hash` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `expires_at` timestamp NOT NULL,
  `remember_me` tinyint DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `ip_address` varchar(45) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_general_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `user_sessions`
--

INSERT INTO `user_sessions` (`id`, `user_id`, `token_hash`, `expires_at`, `remember_me`, `created_at`, `ip_address`, `user_agent`) VALUES
('c800b876-f960-40b8-8b72-5e5cfc6c2423', '1295a33f-1b98-4990-be28-59898ce3c7d6', '$2a$10$rvocYu5Scuu6q2EYjZz5R.NxgXXbz5Y5DD/7xerUK7.8MDbHWAujm', '2025-10-07 01:12:17', 0, '2025-10-06 01:12:16', '::1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `venta`
--

CREATE TABLE `venta` (
  `idventa` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `idcliente` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `idlocal` char(36) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `estadopago` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `exportacion` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `txtSERIE` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `txtNUMERO` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `txtID_TIPO_DOCUMENTO` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `txtID_MONEDA` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `referencia` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `txtSUB_TOTAL` decimal(10,2) NOT NULL,
  `exonerado` decimal(10,2) NOT NULL,
  `txtIGV` decimal(10,2) NOT NULL,
  `txtFECHA_DOCUMENTO` date NOT NULL,
  `tipo_pago` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `txtTOTAL` decimal(10,2) NOT NULL,
  `inafecta` decimal(10,2) NOT NULL,
  `guia` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `tipoguia` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `iddetraccion` char(36) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `detraccion` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `tipocambio` decimal(10,2) DEFAULT NULL,
  `retencion` decimal(10,2) DEFAULT NULL,
  `percepcion` decimal(10,2) DEFAULT NULL,
  `gratuita` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `descuento` decimal(10,2) DEFAULT NULL,
  `presupuesto` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `docmodifica_tipo` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `docmodifica` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `modifica_motivo` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `modifica_motivod` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `estado` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `hash_cpe` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `hash_cdr` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `mensaje` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `id_beneficiado` char(36) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `metodo_pago` varchar(45) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `codigo_metodo_pago` varchar(45) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `venta`
--

INSERT INTO `venta` (`idventa`, `idcliente`, `idlocal`, `estadopago`, `exportacion`, `txtSERIE`, `txtNUMERO`, `txtID_TIPO_DOCUMENTO`, `txtID_MONEDA`, `referencia`, `txtSUB_TOTAL`, `exonerado`, `txtIGV`, `txtFECHA_DOCUMENTO`, `tipo_pago`, `txtTOTAL`, `inafecta`, `guia`, `tipoguia`, `iddetraccion`, `detraccion`, `tipocambio`, `retencion`, `percepcion`, `gratuita`, `descuento`, `presupuesto`, `docmodifica_tipo`, `docmodifica`, `modifica_motivo`, `modifica_motivod`, `estado`, `hash_cpe`, `hash_cdr`, `mensaje`, `created_at`, `updated_at`, `id_beneficiado`, `metodo_pago`, `codigo_metodo_pago`) VALUES
('0249b643-c265-4440-a157-e0be119d01ed', '727f7799-cb28-4cbf-9858-ee4d843f60e5', '1', 'PENDIENTE', 'NO', 'b022', '543', '03', 'PEN', 'b022-543', 38.14, 0.00, 6.86, '2025-09-30', 'CREDITO', 45.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'NO', 0.00, NULL, NULL, NULL, NULL, NULL, 'ACTIVO', NULL, NULL, NULL, '2025-09-30 18:28:18', '2025-09-30 18:28:18', NULL, NULL, NULL);
INSERT INTO `venta` (`idventa`, `idcliente`, `idlocal`, `estadopago`, `exportacion`, `txtSERIE`, `txtNUMERO`, `txtID_TIPO_DOCUMENTO`, `txtID_MONEDA`, `referencia`, `txtSUB_TOTAL`, `exonerado`, `txtIGV`, `txtFECHA_DOCUMENTO`, `tipo_pago`, `txtTOTAL`, `inafecta`, `guia`, `tipoguia`, `iddetraccion`, `detraccion`, `tipocambio`, `retencion`, `percepcion`, `gratuita`, `descuento`, `presupuesto`, `docmodifica_tipo`, `docmodifica`, `modifica_motivo`, `modifica_motivod`, `estado`, `hash_cpe`, `hash_cdr`, `mensaje`, `created_at`, `updated_at`, `id_beneficiado`, `metodo_pago`, `codigo_metodo_pago`) VALUES
('0559ce83-cacf-452c-a5a8-1f8b5cbd871d', 'ab5a90a6-d6d5-47f8-8923-646b61003c14', '1', 'PENDIENTE', 'NO', 'b053', '523', '03', 'PEN', 'b053-523', 38.14, 0.00, 6.86, '2025-10-01', 'CONTADO', 45.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, NULL, NULL, NULL, 'ACTIVO', NULL, NULL, NULL, '2025-09-30 19:17:33', '2025-09-30 19:17:33', NULL, 'Pago Efectivo', '1');
INSERT INTO `venta` (`idventa`, `idcliente`, `idlocal`, `estadopago`, `exportacion`, `txtSERIE`, `txtNUMERO`, `txtID_TIPO_DOCUMENTO`, `txtID_MONEDA`, `referencia`, `txtSUB_TOTAL`, `exonerado`, `txtIGV`, `txtFECHA_DOCUMENTO`, `tipo_pago`, `txtTOTAL`, `inafecta`, `guia`, `tipoguia`, `iddetraccion`, `detraccion`, `tipocambio`, `retencion`, `percepcion`, `gratuita`, `descuento`, `presupuesto`, `docmodifica_tipo`, `docmodifica`, `modifica_motivo`, `modifica_motivod`, `estado`, `hash_cpe`, `hash_cdr`, `mensaje`, `created_at`, `updated_at`, `id_beneficiado`, `metodo_pago`, `codigo_metodo_pago`) VALUES
('05a8baa4-57a4-47d8-a2ce-e0fc76397adc', '215e4136-7acb-443d-bce5-98a517b27a56', '1', 'PENDIENTE', 'NO', 'b002', '12', '03', 'PEN', NULL, 250.00, 0.00, 45.00, '2025-09-16', '1', 295.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'SI', 0.00, NULL, NULL, NULL, NULL, NULL, 'ACTIVO', NULL, NULL, NULL, '2025-09-15 19:07:08', '2025-09-15 19:07:08', NULL, NULL, NULL);
INSERT INTO `venta` (`idventa`, `idcliente`, `idlocal`, `estadopago`, `exportacion`, `txtSERIE`, `txtNUMERO`, `txtID_TIPO_DOCUMENTO`, `txtID_MONEDA`, `referencia`, `txtSUB_TOTAL`, `exonerado`, `txtIGV`, `txtFECHA_DOCUMENTO`, `tipo_pago`, `txtTOTAL`, `inafecta`, `guia`, `tipoguia`, `iddetraccion`, `detraccion`, `tipocambio`, `retencion`, `percepcion`, `gratuita`, `descuento`, `presupuesto`, `docmodifica_tipo`, `docmodifica`, `modifica_motivo`, `modifica_motivod`, `estado`, `hash_cpe`, `hash_cdr`, `mensaje`, `created_at`, `updated_at`, `id_beneficiado`, `metodo_pago`, `codigo_metodo_pago`) VALUES
('19c5f4a6-afd4-4cc9-889c-294a3496d703', '727f7799-cb28-4cbf-9858-ee4d843f60e5', '1', 'PENDIENTE', 'NO', 'b654', '123', '03', 'PEN', 'b654-123', 25.42, 0.00, 4.58, '2025-10-01', 'CONTADO', 30.00, 0.00, NULL, NULL, NULL, NULL, 1.00, NULL, NULL, '30', 0.00, NULL, NULL, NULL, NULL, NULL, 'ACTIVO', NULL, NULL, NULL, '2025-09-30 19:53:02', '2025-09-30 19:53:02', NULL, 'Pago Efectivo', '1');
INSERT INTO `venta` (`idventa`, `idcliente`, `idlocal`, `estadopago`, `exportacion`, `txtSERIE`, `txtNUMERO`, `txtID_TIPO_DOCUMENTO`, `txtID_MONEDA`, `referencia`, `txtSUB_TOTAL`, `exonerado`, `txtIGV`, `txtFECHA_DOCUMENTO`, `tipo_pago`, `txtTOTAL`, `inafecta`, `guia`, `tipoguia`, `iddetraccion`, `detraccion`, `tipocambio`, `retencion`, `percepcion`, `gratuita`, `descuento`, `presupuesto`, `docmodifica_tipo`, `docmodifica`, `modifica_motivo`, `modifica_motivod`, `estado`, `hash_cpe`, `hash_cdr`, `mensaje`, `created_at`, `updated_at`, `id_beneficiado`, `metodo_pago`, `codigo_metodo_pago`) VALUES
('19cea420-3dbf-4daa-b31e-9ca4320eb3df', 'd7aa1762-a98f-44ca-a9c5-50623a255413', '1', 'PENDIENTE', 'NO', 'b022', '324', '03', 'PEN', 'b022-324', 38.14, 0.00, 6.86, '2025-10-01', 'CONTADO', 45.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, NULL, NULL, NULL, 'ACTIVO', NULL, NULL, NULL, '2025-09-30 19:07:07', '2025-09-30 19:07:07', NULL, NULL, NULL);
INSERT INTO `venta` (`idventa`, `idcliente`, `idlocal`, `estadopago`, `exportacion`, `txtSERIE`, `txtNUMERO`, `txtID_TIPO_DOCUMENTO`, `txtID_MONEDA`, `referencia`, `txtSUB_TOTAL`, `exonerado`, `txtIGV`, `txtFECHA_DOCUMENTO`, `tipo_pago`, `txtTOTAL`, `inafecta`, `guia`, `tipoguia`, `iddetraccion`, `detraccion`, `tipocambio`, `retencion`, `percepcion`, `gratuita`, `descuento`, `presupuesto`, `docmodifica_tipo`, `docmodifica`, `modifica_motivo`, `modifica_motivod`, `estado`, `hash_cpe`, `hash_cdr`, `mensaje`, `created_at`, `updated_at`, `id_beneficiado`, `metodo_pago`, `codigo_metodo_pago`) VALUES
('1a2b3c4d-5e6f-4a7b-8c9d-0e1f2a3b4c5d', 'a1b2c3d4-e5f6-4a7b-8c9d-0e1f2a3b4c5d', '00000000-0000-0000-0000-000000000000', 'PAGADO', 'NO', 'B001', '00000007', '03', 'PEN', NULL, 25.00, 15.00, 4.50, '2025-09-15', 'CONTADO', 44.50, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, NULL, NULL, NULL, 'COMPLETADO', NULL, NULL, NULL, '2025-09-16 12:00:00', NULL, NULL, NULL, NULL);
INSERT INTO `venta` (`idventa`, `idcliente`, `idlocal`, `estadopago`, `exportacion`, `txtSERIE`, `txtNUMERO`, `txtID_TIPO_DOCUMENTO`, `txtID_MONEDA`, `referencia`, `txtSUB_TOTAL`, `exonerado`, `txtIGV`, `txtFECHA_DOCUMENTO`, `tipo_pago`, `txtTOTAL`, `inafecta`, `guia`, `tipoguia`, `iddetraccion`, `detraccion`, `tipocambio`, `retencion`, `percepcion`, `gratuita`, `descuento`, `presupuesto`, `docmodifica_tipo`, `docmodifica`, `modifica_motivo`, `modifica_motivod`, `estado`, `hash_cpe`, `hash_cdr`, `mensaje`, `created_at`, `updated_at`, `id_beneficiado`, `metodo_pago`, `codigo_metodo_pago`) VALUES
('23714d0b-8c85-4492-a2a9-6c6e5f8b312e', 'b331a6fd-a3f6-4cbb-bedf-cf0e867a953b', '00000000-0000-0000-0000-000000000000', 'PAGADO', 'NO', 'B001', '00000004', '03', 'PEN', NULL, 25.00, 0.00, 4.50, '2025-09-13', 'CONTADO', 29.50, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, NULL, NULL, NULL, 'COMPLETADO', NULL, NULL, NULL, '2025-09-16 11:00:00', NULL, NULL, NULL, NULL);
INSERT INTO `venta` (`idventa`, `idcliente`, `idlocal`, `estadopago`, `exportacion`, `txtSERIE`, `txtNUMERO`, `txtID_TIPO_DOCUMENTO`, `txtID_MONEDA`, `referencia`, `txtSUB_TOTAL`, `exonerado`, `txtIGV`, `txtFECHA_DOCUMENTO`, `tipo_pago`, `txtTOTAL`, `inafecta`, `guia`, `tipoguia`, `iddetraccion`, `detraccion`, `tipocambio`, `retencion`, `percepcion`, `gratuita`, `descuento`, `presupuesto`, `docmodifica_tipo`, `docmodifica`, `modifica_motivo`, `modifica_motivod`, `estado`, `hash_cpe`, `hash_cdr`, `mensaje`, `created_at`, `updated_at`, `id_beneficiado`, `metodo_pago`, `codigo_metodo_pago`) VALUES
('2745c10d-85ce-42ba-80a9-538f9922dda6', '836571fe-b447-4c12-8393-90dc3079e0ba', '00000000-0000-0000-0000-000000000000', 'PAGADO', 'NO', 'F001', '00000002', '01', 'PEN', NULL, 50.00, 150.00, 9.00, '2025-09-16', 'CONTADO', 209.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, NULL, NULL, NULL, 'COMPLETADO', NULL, NULL, NULL, '2025-09-16 11:00:00', NULL, '1e5e0e1e-4c7d-4b9d-8304-e063ca95be8d', NULL, NULL);
INSERT INTO `venta` (`idventa`, `idcliente`, `idlocal`, `estadopago`, `exportacion`, `txtSERIE`, `txtNUMERO`, `txtID_TIPO_DOCUMENTO`, `txtID_MONEDA`, `referencia`, `txtSUB_TOTAL`, `exonerado`, `txtIGV`, `txtFECHA_DOCUMENTO`, `tipo_pago`, `txtTOTAL`, `inafecta`, `guia`, `tipoguia`, `iddetraccion`, `detraccion`, `tipocambio`, `retencion`, `percepcion`, `gratuita`, `descuento`, `presupuesto`, `docmodifica_tipo`, `docmodifica`, `modifica_motivo`, `modifica_motivod`, `estado`, `hash_cpe`, `hash_cdr`, `mensaje`, `created_at`, `updated_at`, `id_beneficiado`, `metodo_pago`, `codigo_metodo_pago`) VALUES
('28197716-e4f5-484e-9863-88ced019bff4', '727f7799-cb28-4cbf-9858-ee4d843f60e5', '1', 'PENDIENTE', 'NO', 'b022', '43', '03', 'PEN', 'b022-43', 12.71, 0.00, 2.29, '2025-09-30', 'CREDITO', 15.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'NO', 0.00, NULL, NULL, NULL, NULL, NULL, 'ACTIVO', NULL, NULL, NULL, '2025-09-30 18:25:16', '2025-09-30 18:25:16', NULL, NULL, NULL);
INSERT INTO `venta` (`idventa`, `idcliente`, `idlocal`, `estadopago`, `exportacion`, `txtSERIE`, `txtNUMERO`, `txtID_TIPO_DOCUMENTO`, `txtID_MONEDA`, `referencia`, `txtSUB_TOTAL`, `exonerado`, `txtIGV`, `txtFECHA_DOCUMENTO`, `tipo_pago`, `txtTOTAL`, `inafecta`, `guia`, `tipoguia`, `iddetraccion`, `detraccion`, `tipocambio`, `retencion`, `percepcion`, `gratuita`, `descuento`, `presupuesto`, `docmodifica_tipo`, `docmodifica`, `modifica_motivo`, `modifica_motivod`, `estado`, `hash_cpe`, `hash_cdr`, `mensaje`, `created_at`, `updated_at`, `id_beneficiado`, `metodo_pago`, `codigo_metodo_pago`) VALUES
('2b3c4d5e-6f7a-4b8c-9d0e-1f2a3b4c5d6e', 'b2c3d4e5-f6a7-4b8c-9d0e-1f2a3b4c5d6e', '00000000-0000-0000-0000-000000000000', 'PAGADO', 'NO', 'B001', '00000008', '03', 'PEN', NULL, 0.00, 500.00, 0.00, '2025-09-14', 'CONTADO', 500.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, NULL, NULL, NULL, 'COMPLETADO', NULL, NULL, NULL, '2025-09-16 12:00:00', NULL, NULL, NULL, NULL);
INSERT INTO `venta` (`idventa`, `idcliente`, `idlocal`, `estadopago`, `exportacion`, `txtSERIE`, `txtNUMERO`, `txtID_TIPO_DOCUMENTO`, `txtID_MONEDA`, `referencia`, `txtSUB_TOTAL`, `exonerado`, `txtIGV`, `txtFECHA_DOCUMENTO`, `tipo_pago`, `txtTOTAL`, `inafecta`, `guia`, `tipoguia`, `iddetraccion`, `detraccion`, `tipocambio`, `retencion`, `percepcion`, `gratuita`, `descuento`, `presupuesto`, `docmodifica_tipo`, `docmodifica`, `modifica_motivo`, `modifica_motivod`, `estado`, `hash_cpe`, `hash_cdr`, `mensaje`, `created_at`, `updated_at`, `id_beneficiado`, `metodo_pago`, `codigo_metodo_pago`) VALUES
('359398bd-952c-42a6-b1aa-441ab3a01143', '676e31f5-59e3-4e9b-8742-15300c56ecc6', '00000000-0000-0000-0000-000000000000', 'PAGADO', 'NO', 'B001', '00000006', '03', 'PEN', NULL, 10.00, 15.00, 1.80, '2025-09-06', 'CONTADO', 26.80, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, NULL, NULL, NULL, 'COMPLETADO', NULL, NULL, NULL, '2025-09-16 11:00:00', NULL, NULL, NULL, NULL);
INSERT INTO `venta` (`idventa`, `idcliente`, `idlocal`, `estadopago`, `exportacion`, `txtSERIE`, `txtNUMERO`, `txtID_TIPO_DOCUMENTO`, `txtID_MONEDA`, `referencia`, `txtSUB_TOTAL`, `exonerado`, `txtIGV`, `txtFECHA_DOCUMENTO`, `tipo_pago`, `txtTOTAL`, `inafecta`, `guia`, `tipoguia`, `iddetraccion`, `detraccion`, `tipocambio`, `retencion`, `percepcion`, `gratuita`, `descuento`, `presupuesto`, `docmodifica_tipo`, `docmodifica`, `modifica_motivo`, `modifica_motivod`, `estado`, `hash_cpe`, `hash_cdr`, `mensaje`, `created_at`, `updated_at`, `id_beneficiado`, `metodo_pago`, `codigo_metodo_pago`) VALUES
('3afcdba8-413c-4663-ad96-d0ab76b298b1', 'b1635a12-c71b-47ad-9d86-6d47bbe42bbd', '1', 'PENDIENTE', 'NO', 'F001', '0003', 'BOLETA', 'PEN', NULL, 60.00, 0.00, 10.80, '2025-09-15', '1', 70.80, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'SI', 0.00, NULL, NULL, NULL, NULL, NULL, 'ACTIVO', NULL, NULL, NULL, '2025-09-15 18:54:46', '2025-09-15 18:54:46', NULL, NULL, NULL);
INSERT INTO `venta` (`idventa`, `idcliente`, `idlocal`, `estadopago`, `exportacion`, `txtSERIE`, `txtNUMERO`, `txtID_TIPO_DOCUMENTO`, `txtID_MONEDA`, `referencia`, `txtSUB_TOTAL`, `exonerado`, `txtIGV`, `txtFECHA_DOCUMENTO`, `tipo_pago`, `txtTOTAL`, `inafecta`, `guia`, `tipoguia`, `iddetraccion`, `detraccion`, `tipocambio`, `retencion`, `percepcion`, `gratuita`, `descuento`, `presupuesto`, `docmodifica_tipo`, `docmodifica`, `modifica_motivo`, `modifica_motivod`, `estado`, `hash_cpe`, `hash_cdr`, `mensaje`, `created_at`, `updated_at`, `id_beneficiado`, `metodo_pago`, `codigo_metodo_pago`) VALUES
('3c4d5e6f-7a8b-4c9d-0e1f-2a3b4c5d6e7f', 'c3d4e5f6-a7b8-4c9d-0e1f-2a3b4c5d6e7f', '00000000-0000-0000-0000-000000000000', 'PAGADO', 'NO', 'B001', '00000009', '03', 'PEN', NULL, 150.00, 0.00, 27.00, '2025-09-13', 'CONTADO', 177.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, NULL, NULL, NULL, 'COMPLETADO', NULL, NULL, NULL, '2025-09-16 12:00:00', NULL, NULL, NULL, NULL);
INSERT INTO `venta` (`idventa`, `idcliente`, `idlocal`, `estadopago`, `exportacion`, `txtSERIE`, `txtNUMERO`, `txtID_TIPO_DOCUMENTO`, `txtID_MONEDA`, `referencia`, `txtSUB_TOTAL`, `exonerado`, `txtIGV`, `txtFECHA_DOCUMENTO`, `tipo_pago`, `txtTOTAL`, `inafecta`, `guia`, `tipoguia`, `iddetraccion`, `detraccion`, `tipocambio`, `retencion`, `percepcion`, `gratuita`, `descuento`, `presupuesto`, `docmodifica_tipo`, `docmodifica`, `modifica_motivo`, `modifica_motivod`, `estado`, `hash_cpe`, `hash_cdr`, `mensaje`, `created_at`, `updated_at`, `id_beneficiado`, `metodo_pago`, `codigo_metodo_pago`) VALUES
('4d5e6f7a-8b9c-4d0e-1f2a-3b4c5d6e7f8a', 'd4e5f6a7-b8c9-4d0e-1f2a-3b4c5d6e7f8a', '00000000-0000-0000-0000-000000000000', 'PAGADO', 'NO', 'B001', '00000010', '03', 'PEN', NULL, 0.00, 15.00, 0.00, '2025-09-12', 'CONTADO', 15.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, NULL, NULL, NULL, 'COMPLETADO', NULL, NULL, NULL, '2025-09-16 12:00:00', NULL, NULL, NULL, NULL);
INSERT INTO `venta` (`idventa`, `idcliente`, `idlocal`, `estadopago`, `exportacion`, `txtSERIE`, `txtNUMERO`, `txtID_TIPO_DOCUMENTO`, `txtID_MONEDA`, `referencia`, `txtSUB_TOTAL`, `exonerado`, `txtIGV`, `txtFECHA_DOCUMENTO`, `tipo_pago`, `txtTOTAL`, `inafecta`, `guia`, `tipoguia`, `iddetraccion`, `detraccion`, `tipocambio`, `retencion`, `percepcion`, `gratuita`, `descuento`, `presupuesto`, `docmodifica_tipo`, `docmodifica`, `modifica_motivo`, `modifica_motivod`, `estado`, `hash_cpe`, `hash_cdr`, `mensaje`, `created_at`, `updated_at`, `id_beneficiado`, `metodo_pago`, `codigo_metodo_pago`) VALUES
('54f09bb5-ffa3-4c72-abce-5d3a763f8539', '727f7799-cb28-4cbf-9858-ee4d843f60e5', '1', 'PENDIENTE', 'NO', 'b004', '134', '03', 'USD', 'b004-134', 29.66, 0.00, 5.34, '2025-10-01', 'CONTADO', 35.00, 0.00, NULL, NULL, NULL, NULL, 3.50, NULL, NULL, NULL, 0.00, NULL, NULL, NULL, NULL, NULL, 'ACTIVO', NULL, NULL, NULL, '2025-09-30 19:47:33', '2025-09-30 19:47:33', NULL, 'Pago Efectivo', '1');
INSERT INTO `venta` (`idventa`, `idcliente`, `idlocal`, `estadopago`, `exportacion`, `txtSERIE`, `txtNUMERO`, `txtID_TIPO_DOCUMENTO`, `txtID_MONEDA`, `referencia`, `txtSUB_TOTAL`, `exonerado`, `txtIGV`, `txtFECHA_DOCUMENTO`, `tipo_pago`, `txtTOTAL`, `inafecta`, `guia`, `tipoguia`, `iddetraccion`, `detraccion`, `tipocambio`, `retencion`, `percepcion`, `gratuita`, `descuento`, `presupuesto`, `docmodifica_tipo`, `docmodifica`, `modifica_motivo`, `modifica_motivod`, `estado`, `hash_cpe`, `hash_cdr`, `mensaje`, `created_at`, `updated_at`, `id_beneficiado`, `metodo_pago`, `codigo_metodo_pago`) VALUES
('5e6f7a8b-9c0d-4e1f-2a3b-4c5d6e7f8a9b', 'e5f6a7b8-c9d0-4e1f-2a3b-4c5d6e7f8a9b', '00000000-0000-0000-0000-000000000000', 'PAGADO', 'NO', 'F001', '00000007', '01', 'PEN', NULL, 250.00, 0.00, 45.00, '2025-09-11', 'CONTADO', 295.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, NULL, NULL, NULL, 'COMPLETADO', NULL, NULL, NULL, '2025-09-16 12:00:00', NULL, NULL, NULL, NULL);
INSERT INTO `venta` (`idventa`, `idcliente`, `idlocal`, `estadopago`, `exportacion`, `txtSERIE`, `txtNUMERO`, `txtID_TIPO_DOCUMENTO`, `txtID_MONEDA`, `referencia`, `txtSUB_TOTAL`, `exonerado`, `txtIGV`, `txtFECHA_DOCUMENTO`, `tipo_pago`, `txtTOTAL`, `inafecta`, `guia`, `tipoguia`, `iddetraccion`, `detraccion`, `tipocambio`, `retencion`, `percepcion`, `gratuita`, `descuento`, `presupuesto`, `docmodifica_tipo`, `docmodifica`, `modifica_motivo`, `modifica_motivod`, `estado`, `hash_cpe`, `hash_cdr`, `mensaje`, `created_at`, `updated_at`, `id_beneficiado`, `metodo_pago`, `codigo_metodo_pago`) VALUES
('5f987f6b-4382-4719-be36-aca9b1cd08f4', '0b09b91e-a164-43fe-9451-2c504cdc161b', '00000000-0000-0000-0000-000000000000', 'PAGADO', 'NO', 'F001', '00000006', '01', 'PEN', NULL, 500.00, 0.00, 90.00, '2025-09-05', 'CONTADO', 590.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, NULL, NULL, NULL, 'COMPLETADO', NULL, NULL, NULL, '2025-09-16 11:00:00', NULL, NULL, NULL, NULL);
INSERT INTO `venta` (`idventa`, `idcliente`, `idlocal`, `estadopago`, `exportacion`, `txtSERIE`, `txtNUMERO`, `txtID_TIPO_DOCUMENTO`, `txtID_MONEDA`, `referencia`, `txtSUB_TOTAL`, `exonerado`, `txtIGV`, `txtFECHA_DOCUMENTO`, `tipo_pago`, `txtTOTAL`, `inafecta`, `guia`, `tipoguia`, `iddetraccion`, `detraccion`, `tipocambio`, `retencion`, `percepcion`, `gratuita`, `descuento`, `presupuesto`, `docmodifica_tipo`, `docmodifica`, `modifica_motivo`, `modifica_motivod`, `estado`, `hash_cpe`, `hash_cdr`, `mensaje`, `created_at`, `updated_at`, `id_beneficiado`, `metodo_pago`, `codigo_metodo_pago`) VALUES
('6f7a8b9c-0d1e-4f2a-3b4c-5d6e7f8a9b0c', 'f6a7b8c9-d0e1-4f2a-3b4c-5d6e7f8a9b0c', '00000000-0000-0000-0000-000000000000', 'PAGADO', 'NO', 'F001', '00000008', '01', 'PEN', NULL, 50.00, 15.00, 9.00, '2025-09-10', 'CONTADO', 74.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, NULL, NULL, NULL, 'COMPLETADO', NULL, NULL, NULL, '2025-09-16 12:00:00', NULL, '6771bf7b-53ce-4f4b-abf7-e514ea2f40fb', NULL, NULL);
INSERT INTO `venta` (`idventa`, `idcliente`, `idlocal`, `estadopago`, `exportacion`, `txtSERIE`, `txtNUMERO`, `txtID_TIPO_DOCUMENTO`, `txtID_MONEDA`, `referencia`, `txtSUB_TOTAL`, `exonerado`, `txtIGV`, `txtFECHA_DOCUMENTO`, `tipo_pago`, `txtTOTAL`, `inafecta`, `guia`, `tipoguia`, `iddetraccion`, `detraccion`, `tipocambio`, `retencion`, `percepcion`, `gratuita`, `descuento`, `presupuesto`, `docmodifica_tipo`, `docmodifica`, `modifica_motivo`, `modifica_motivod`, `estado`, `hash_cpe`, `hash_cdr`, `mensaje`, `created_at`, `updated_at`, `id_beneficiado`, `metodo_pago`, `codigo_metodo_pago`) VALUES
('78205ac1-48d6-415a-9e1b-5413a2a6df70', 'ab5a90a6-d6d5-47f8-8923-646b61003c14', '1', 'PENDIENTE', 'NO', 'b012', '539', '03', 'PEN', 'b012-539', 38.14, 0.00, 6.86, '2025-10-01', 'CONTADO', 45.00, 0.00, NULL, NULL, NULL, NULL, 1.00, NULL, NULL, '45', 0.00, NULL, NULL, NULL, NULL, NULL, 'ACTIVO', NULL, NULL, NULL, '2025-09-30 21:24:52', '2025-09-30 21:24:52', NULL, 'Pago Efectivo', '1');
INSERT INTO `venta` (`idventa`, `idcliente`, `idlocal`, `estadopago`, `exportacion`, `txtSERIE`, `txtNUMERO`, `txtID_TIPO_DOCUMENTO`, `txtID_MONEDA`, `referencia`, `txtSUB_TOTAL`, `exonerado`, `txtIGV`, `txtFECHA_DOCUMENTO`, `tipo_pago`, `txtTOTAL`, `inafecta`, `guia`, `tipoguia`, `iddetraccion`, `detraccion`, `tipocambio`, `retencion`, `percepcion`, `gratuita`, `descuento`, `presupuesto`, `docmodifica_tipo`, `docmodifica`, `modifica_motivo`, `modifica_motivod`, `estado`, `hash_cpe`, `hash_cdr`, `mensaje`, `created_at`, `updated_at`, `id_beneficiado`, `metodo_pago`, `codigo_metodo_pago`) VALUES
('7a8b9c0d-1e2f-4a3b-5c6d-7e8f9a0b1c2d', 'a7b8c9d0-e1f2-4a3b-5c6d-7e8f9a0b1c2d', '00000000-0000-0000-0000-000000000000', 'PAGADO', 'NO', 'F001', '00000009', '01', 'PEN', NULL, 500.00, 0.00, 90.00, '2025-09-09', 'CONTADO', 590.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, NULL, NULL, NULL, 'COMPLETADO', NULL, NULL, NULL, '2025-09-16 12:00:00', NULL, '428105db-3d2b-49fd-ae13-b50e4b20cd92', NULL, NULL);
INSERT INTO `venta` (`idventa`, `idcliente`, `idlocal`, `estadopago`, `exportacion`, `txtSERIE`, `txtNUMERO`, `txtID_TIPO_DOCUMENTO`, `txtID_MONEDA`, `referencia`, `txtSUB_TOTAL`, `exonerado`, `txtIGV`, `txtFECHA_DOCUMENTO`, `tipo_pago`, `txtTOTAL`, `inafecta`, `guia`, `tipoguia`, `iddetraccion`, `detraccion`, `tipocambio`, `retencion`, `percepcion`, `gratuita`, `descuento`, `presupuesto`, `docmodifica_tipo`, `docmodifica`, `modifica_motivo`, `modifica_motivod`, `estado`, `hash_cpe`, `hash_cdr`, `mensaje`, `created_at`, `updated_at`, `id_beneficiado`, `metodo_pago`, `codigo_metodo_pago`) VALUES
('7d82593d-5251-49c9-8060-4e21d6de54fa', '8d12f6c2-3b9d-4a2e-94de-7b5c9e2d12f4', '1', 'PENDIENTE', 'NO', 'f002', '12', '01', 'PEN', 'f002-12', 180.00, 0.00, 32.40, '2025-09-16', '1', 212.40, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'NO', 0.00, NULL, NULL, NULL, NULL, NULL, 'ACTIVO', NULL, NULL, NULL, '2025-09-15 19:24:30', '2025-09-15 19:24:30', NULL, NULL, NULL);
INSERT INTO `venta` (`idventa`, `idcliente`, `idlocal`, `estadopago`, `exportacion`, `txtSERIE`, `txtNUMERO`, `txtID_TIPO_DOCUMENTO`, `txtID_MONEDA`, `referencia`, `txtSUB_TOTAL`, `exonerado`, `txtIGV`, `txtFECHA_DOCUMENTO`, `tipo_pago`, `txtTOTAL`, `inafecta`, `guia`, `tipoguia`, `iddetraccion`, `detraccion`, `tipocambio`, `retencion`, `percepcion`, `gratuita`, `descuento`, `presupuesto`, `docmodifica_tipo`, `docmodifica`, `modifica_motivo`, `modifica_motivod`, `estado`, `hash_cpe`, `hash_cdr`, `mensaje`, `created_at`, `updated_at`, `id_beneficiado`, `metodo_pago`, `codigo_metodo_pago`) VALUES
('807b77ba-c8d1-42c8-85ac-a198af11ef49', '2741e0c0-3a8d-4a15-8a88-a3cf2a1aec38', '00000000-0000-0000-0000-000000000000', 'PAGADO', 'NO', 'F001', '00000004', '01', 'PEN', NULL, 45.00, 15.00, 8.10, '2025-09-08', 'CONTADO', 68.10, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, NULL, NULL, NULL, 'COMPLETADO', NULL, NULL, NULL, '2025-09-16 11:00:00', NULL, NULL, NULL, NULL);
INSERT INTO `venta` (`idventa`, `idcliente`, `idlocal`, `estadopago`, `exportacion`, `txtSERIE`, `txtNUMERO`, `txtID_TIPO_DOCUMENTO`, `txtID_MONEDA`, `referencia`, `txtSUB_TOTAL`, `exonerado`, `txtIGV`, `txtFECHA_DOCUMENTO`, `tipo_pago`, `txtTOTAL`, `inafecta`, `guia`, `tipoguia`, `iddetraccion`, `detraccion`, `tipocambio`, `retencion`, `percepcion`, `gratuita`, `descuento`, `presupuesto`, `docmodifica_tipo`, `docmodifica`, `modifica_motivo`, `modifica_motivod`, `estado`, `hash_cpe`, `hash_cdr`, `mensaje`, `created_at`, `updated_at`, `id_beneficiado`, `metodo_pago`, `codigo_metodo_pago`) VALUES
('8b9c0d1e-2f3a-4b5c-6d7e-8f9a0b1c2d3e', 'b8c9d0e1-f2a3-4b5c-6d7e-8f9a0b1c2d3e', '00000000-0000-0000-0000-000000000000', 'PAGADO', 'NO', 'F001', '00000010', '01', 'PEN', NULL, 25.00, 0.00, 4.50, '2025-09-08', 'CONTADO', 29.50, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, NULL, NULL, NULL, 'COMPLETADO', NULL, NULL, NULL, '2025-09-16 12:00:00', NULL, NULL, NULL, NULL);
INSERT INTO `venta` (`idventa`, `idcliente`, `idlocal`, `estadopago`, `exportacion`, `txtSERIE`, `txtNUMERO`, `txtID_TIPO_DOCUMENTO`, `txtID_MONEDA`, `referencia`, `txtSUB_TOTAL`, `exonerado`, `txtIGV`, `txtFECHA_DOCUMENTO`, `tipo_pago`, `txtTOTAL`, `inafecta`, `guia`, `tipoguia`, `iddetraccion`, `detraccion`, `tipocambio`, `retencion`, `percepcion`, `gratuita`, `descuento`, `presupuesto`, `docmodifica_tipo`, `docmodifica`, `modifica_motivo`, `modifica_motivod`, `estado`, `hash_cpe`, `hash_cdr`, `mensaje`, `created_at`, `updated_at`, `id_beneficiado`, `metodo_pago`, `codigo_metodo_pago`) VALUES
('8bcc326a-75d7-4002-bfe0-20c96d258936', '0b09b91e-a164-43fe-9451-2c504cdc161b', '00000000-0000-0000-0000-000000000000', 'PAGADO', 'NO', 'F001', '00000001', '01', 'PEN', NULL, 250.00, 0.00, 45.00, '2025-09-15', 'CONTADO', 295.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, NULL, NULL, NULL, 'COMPLETADO', NULL, NULL, NULL, '2025-09-16 11:00:00', NULL, NULL, NULL, NULL);
INSERT INTO `venta` (`idventa`, `idcliente`, `idlocal`, `estadopago`, `exportacion`, `txtSERIE`, `txtNUMERO`, `txtID_TIPO_DOCUMENTO`, `txtID_MONEDA`, `referencia`, `txtSUB_TOTAL`, `exonerado`, `txtIGV`, `txtFECHA_DOCUMENTO`, `tipo_pago`, `txtTOTAL`, `inafecta`, `guia`, `tipoguia`, `iddetraccion`, `detraccion`, `tipocambio`, `retencion`, `percepcion`, `gratuita`, `descuento`, `presupuesto`, `docmodifica_tipo`, `docmodifica`, `modifica_motivo`, `modifica_motivod`, `estado`, `hash_cpe`, `hash_cdr`, `mensaje`, `created_at`, `updated_at`, `id_beneficiado`, `metodo_pago`, `codigo_metodo_pago`) VALUES
('bae8b3b3-7f86-47fd-bc9c-7c4686e05280', 'bb91f2b7-b868-472e-9ab3-3a89a865eff8', '00000000-0000-0000-0000-000000000000', 'PAGADO', 'NO', 'F001', '00000003', '01', 'PEN', NULL, 0.00, 500.00, 0.00, '2025-09-09', 'CONTADO', 500.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, NULL, NULL, NULL, 'COMPLETADO', NULL, NULL, NULL, '2025-09-16 11:00:00', NULL, '215e4136-7acb-443d-bce5-98a517b27a56', NULL, NULL);
INSERT INTO `venta` (`idventa`, `idcliente`, `idlocal`, `estadopago`, `exportacion`, `txtSERIE`, `txtNUMERO`, `txtID_TIPO_DOCUMENTO`, `txtID_MONEDA`, `referencia`, `txtSUB_TOTAL`, `exonerado`, `txtIGV`, `txtFECHA_DOCUMENTO`, `tipo_pago`, `txtTOTAL`, `inafecta`, `guia`, `tipoguia`, `iddetraccion`, `detraccion`, `tipocambio`, `retencion`, `percepcion`, `gratuita`, `descuento`, `presupuesto`, `docmodifica_tipo`, `docmodifica`, `modifica_motivo`, `modifica_motivod`, `estado`, `hash_cpe`, `hash_cdr`, `mensaje`, `created_at`, `updated_at`, `id_beneficiado`, `metodo_pago`, `codigo_metodo_pago`) VALUES
('bd0ba9e6-5da6-4030-b456-11cb8dd48a77', '9f7e052d-26a3-4cf0-a294-f8f610c84ba0', '1', 'PENDIENTE', 'NO', 'F001', '00000001', 'BOLETA', 'PEN', NULL, 75.00, 0.00, 13.50, '2025-09-15', '1', 88.50, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'SI', 0.00, NULL, NULL, NULL, NULL, NULL, 'ACTIVO', NULL, NULL, NULL, '2025-09-15 18:22:46', '2025-09-15 18:22:46', NULL, NULL, NULL);
INSERT INTO `venta` (`idventa`, `idcliente`, `idlocal`, `estadopago`, `exportacion`, `txtSERIE`, `txtNUMERO`, `txtID_TIPO_DOCUMENTO`, `txtID_MONEDA`, `referencia`, `txtSUB_TOTAL`, `exonerado`, `txtIGV`, `txtFECHA_DOCUMENTO`, `tipo_pago`, `txtTOTAL`, `inafecta`, `guia`, `tipoguia`, `iddetraccion`, `detraccion`, `tipocambio`, `retencion`, `percepcion`, `gratuita`, `descuento`, `presupuesto`, `docmodifica_tipo`, `docmodifica`, `modifica_motivo`, `modifica_motivod`, `estado`, `hash_cpe`, `hash_cdr`, `mensaje`, `created_at`, `updated_at`, `id_beneficiado`, `metodo_pago`, `codigo_metodo_pago`) VALUES
('bd728a1c-af9d-47ff-a7c6-3d44a1c39f2b', '740d99f6-4316-4c0c-892b-64735384de90', '00000000-0000-0000-0000-000000000000', 'PAGADO', 'NO', 'B001', '00000002', '03', 'PEN', NULL, 15.00, 15.00, 0.00, '2025-09-11', 'CONTADO', 15.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, NULL, NULL, NULL, 'COMPLETADO', NULL, NULL, NULL, '2025-09-16 11:00:00', NULL, NULL, NULL, NULL);
INSERT INTO `venta` (`idventa`, `idcliente`, `idlocal`, `estadopago`, `exportacion`, `txtSERIE`, `txtNUMERO`, `txtID_TIPO_DOCUMENTO`, `txtID_MONEDA`, `referencia`, `txtSUB_TOTAL`, `exonerado`, `txtIGV`, `txtFECHA_DOCUMENTO`, `tipo_pago`, `txtTOTAL`, `inafecta`, `guia`, `tipoguia`, `iddetraccion`, `detraccion`, `tipocambio`, `retencion`, `percepcion`, `gratuita`, `descuento`, `presupuesto`, `docmodifica_tipo`, `docmodifica`, `modifica_motivo`, `modifica_motivod`, `estado`, `hash_cpe`, `hash_cdr`, `mensaje`, `created_at`, `updated_at`, `id_beneficiado`, `metodo_pago`, `codigo_metodo_pago`) VALUES
('bdc28f2b-a488-4913-aea1-ba0a78d7a1f5', '765372c2-40e1-4dd0-8669-b090b86f2f4b', '00000000-0000-0000-0000-000000000000', 'PAGADO', 'NO', 'B001', '00000005', '03', 'PEN', NULL, 0.00, 150.00, 0.00, '2025-09-14', 'CONTADO', 150.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, NULL, NULL, NULL, 'COMPLETADO', NULL, NULL, NULL, '2025-09-16 11:00:00', NULL, NULL, NULL, NULL);
INSERT INTO `venta` (`idventa`, `idcliente`, `idlocal`, `estadopago`, `exportacion`, `txtSERIE`, `txtNUMERO`, `txtID_TIPO_DOCUMENTO`, `txtID_MONEDA`, `referencia`, `txtSUB_TOTAL`, `exonerado`, `txtIGV`, `txtFECHA_DOCUMENTO`, `tipo_pago`, `txtTOTAL`, `inafecta`, `guia`, `tipoguia`, `iddetraccion`, `detraccion`, `tipocambio`, `retencion`, `percepcion`, `gratuita`, `descuento`, `presupuesto`, `docmodifica_tipo`, `docmodifica`, `modifica_motivo`, `modifica_motivod`, `estado`, `hash_cpe`, `hash_cdr`, `mensaje`, `created_at`, `updated_at`, `id_beneficiado`, `metodo_pago`, `codigo_metodo_pago`) VALUES
('be393be0-c4f1-409e-8469-f321b59d3300', '676e31f5-59e3-4e9b-8742-15300c56ecc6', '00000000-0000-0000-0000-000000000000', 'PAGADO', 'NO', 'B001', '00000001', '03', 'PEN', NULL, 0.00, 500.00, 0.00, '2025-09-10', 'CONTADO', 500.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, NULL, NULL, NULL, 'COMPLETADO', NULL, NULL, NULL, '2025-09-16 11:00:00', NULL, NULL, NULL, NULL);
INSERT INTO `venta` (`idventa`, `idcliente`, `idlocal`, `estadopago`, `exportacion`, `txtSERIE`, `txtNUMERO`, `txtID_TIPO_DOCUMENTO`, `txtID_MONEDA`, `referencia`, `txtSUB_TOTAL`, `exonerado`, `txtIGV`, `txtFECHA_DOCUMENTO`, `tipo_pago`, `txtTOTAL`, `inafecta`, `guia`, `tipoguia`, `iddetraccion`, `detraccion`, `tipocambio`, `retencion`, `percepcion`, `gratuita`, `descuento`, `presupuesto`, `docmodifica_tipo`, `docmodifica`, `modifica_motivo`, `modifica_motivod`, `estado`, `hash_cpe`, `hash_cdr`, `mensaje`, `created_at`, `updated_at`, `id_beneficiado`, `metodo_pago`, `codigo_metodo_pago`) VALUES
('cabccf52-3301-4af6-b3a5-5a92ff75dcd7', '8ff818f5-9843-4471-8a82-07e8540baa0b', '00000000-0000-0000-0000-000000000000', 'PAGADO', 'NO', 'B001', '00000003', '03', 'PEN', NULL, 35.00, 0.00, 6.30, '2025-09-12', 'CONTADO', 41.30, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, NULL, NULL, NULL, 'COMPLETADO', NULL, NULL, NULL, '2025-09-16 11:00:00', NULL, NULL, NULL, NULL);
INSERT INTO `venta` (`idventa`, `idcliente`, `idlocal`, `estadopago`, `exportacion`, `txtSERIE`, `txtNUMERO`, `txtID_TIPO_DOCUMENTO`, `txtID_MONEDA`, `referencia`, `txtSUB_TOTAL`, `exonerado`, `txtIGV`, `txtFECHA_DOCUMENTO`, `tipo_pago`, `txtTOTAL`, `inafecta`, `guia`, `tipoguia`, `iddetraccion`, `detraccion`, `tipocambio`, `retencion`, `percepcion`, `gratuita`, `descuento`, `presupuesto`, `docmodifica_tipo`, `docmodifica`, `modifica_motivo`, `modifica_motivod`, `estado`, `hash_cpe`, `hash_cdr`, `mensaje`, `created_at`, `updated_at`, `id_beneficiado`, `metodo_pago`, `codigo_metodo_pago`) VALUES
('ce389675-f4e3-480e-946c-16842160f3ce', '72e3def8-7dbf-4ecf-9eb5-18ef557fc3f1', '00000000-0000-0000-0000-000000000000', 'PAGADO', 'NO', 'F001', '00000005', '01', 'PEN', NULL, 25.00, 0.00, 4.50, '2025-09-07', 'CONTADO', 29.50, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.00, NULL, NULL, NULL, NULL, NULL, 'COMPLETADO', NULL, NULL, NULL, '2025-09-16 11:00:00', NULL, '240d7b1b-992d-4163-8509-070ef7a32ca9', NULL, NULL);
INSERT INTO `venta` (`idventa`, `idcliente`, `idlocal`, `estadopago`, `exportacion`, `txtSERIE`, `txtNUMERO`, `txtID_TIPO_DOCUMENTO`, `txtID_MONEDA`, `referencia`, `txtSUB_TOTAL`, `exonerado`, `txtIGV`, `txtFECHA_DOCUMENTO`, `tipo_pago`, `txtTOTAL`, `inafecta`, `guia`, `tipoguia`, `iddetraccion`, `detraccion`, `tipocambio`, `retencion`, `percepcion`, `gratuita`, `descuento`, `presupuesto`, `docmodifica_tipo`, `docmodifica`, `modifica_motivo`, `modifica_motivod`, `estado`, `hash_cpe`, `hash_cdr`, `mensaje`, `created_at`, `updated_at`, `id_beneficiado`, `metodo_pago`, `codigo_metodo_pago`) VALUES
('d9e91b5e-7ba6-4be4-957b-afb52130aaa4', 'ab5a90a6-d6d5-47f8-8923-646b61003c14', '1', 'PENDIENTE', 'NO', 'F001', '00000002', 'BOLETA', 'PEN', NULL, 45.00, 0.00, 8.10, '2025-09-15', '1', 53.10, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'SI', 0.00, NULL, NULL, NULL, NULL, NULL, 'ACTIVO', NULL, NULL, NULL, '2025-09-15 18:38:29', '2025-09-15 18:38:29', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `venta_detalle`
--

CREATE TABLE `venta_detalle` (
  `id` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `idventa` char(36) COLLATE utf8mb4_general_ci NOT NULL,
  `unidadmedida` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `txtCANTIDAD_ARTICULO` int NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `tipo` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `igv` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `descuento` decimal(10,2) NOT NULL,
  `importe` decimal(10,2) NOT NULL,
  `placa` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `nombreproducto` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `codigoproducto` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `observaciones` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `venta_detalle`
--

INSERT INTO `venta_detalle` (`id`, `idventa`, `unidadmedida`, `txtCANTIDAD_ARTICULO`, `precio`, `tipo`, `igv`, `subtotal`, `descuento`, `importe`, `placa`, `nombreproducto`, `codigoproducto`, `observaciones`, `created_at`, `updated_at`) VALUES
('01638809-8751-4dae-8e0c-e807e9b2587e', '359398bd-952c-42a6-b1aa-441ab3a01143', 'UND', 1, 10.00, 'OTRO', 1.80, 10.00, 0.00, 11.80, NULL, 'Const. Colegiatura', '090002', NULL, '2025-09-16 11:00:00', NULL);
INSERT INTO `venta_detalle` (`id`, `idventa`, `unidadmedida`, `txtCANTIDAD_ARTICULO`, `precio`, `tipo`, `igv`, `subtotal`, `descuento`, `importe`, `placa`, `nombreproducto`, `codigoproducto`, `observaciones`, `created_at`, `updated_at`) VALUES
('0bad2adf-6203-4ee9-8db7-b35fb78b8ef5', '19c5f4a6-afd4-4cc9-889c-294a3496d703', 'UND', 2, 15.00, 'GRAVADO', 4.58, 25.42, 0.00, 30.00, NULL, 'Cuotas Ordinarias', '02', NULL, '2025-09-30 19:53:02', '2025-09-30 19:53:02');
INSERT INTO `venta_detalle` (`id`, `idventa`, `unidadmedida`, `txtCANTIDAD_ARTICULO`, `precio`, `tipo`, `igv`, `subtotal`, `descuento`, `importe`, `placa`, `nombreproducto`, `codigoproducto`, `observaciones`, `created_at`, `updated_at`) VALUES
('0d1e2f3a-4b5c-4d6e-7f8a-9b0c1d2e3f4a', '1a2b3c4d-5e6f-4a7b-8c9d-0e1f2a3b4c5d', 'UND', 1, 15.00, 'CUOTA', 0.00, 15.00, 0.00, 15.00, NULL, 'Cuotas Ordinarias', '02', NULL, '2025-09-16 12:00:00', NULL);
INSERT INTO `venta_detalle` (`id`, `idventa`, `unidadmedida`, `txtCANTIDAD_ARTICULO`, `precio`, `tipo`, `igv`, `subtotal`, `descuento`, `importe`, `placa`, `nombreproducto`, `codigoproducto`, `observaciones`, `created_at`, `updated_at`) VALUES
('0d8faabf-44a8-4875-be4e-f3e1cbf716db', 'bd728a1c-af9d-47ff-a7c6-3d44a1c39f2b', 'UND', 1, 15.00, 'CUOTA', 0.00, 15.00, 0.00, 15.00, NULL, 'Cuotas Ordinarias', '02', NULL, '2025-09-16 11:00:00', NULL);
INSERT INTO `venta_detalle` (`id`, `idventa`, `unidadmedida`, `txtCANTIDAD_ARTICULO`, `precio`, `tipo`, `igv`, `subtotal`, `descuento`, `importe`, `placa`, `nombreproducto`, `codigoproducto`, `observaciones`, `created_at`, `updated_at`) VALUES
('17124904-6227-4a12-9ca0-94f45ae54642', '0559ce83-cacf-452c-a5a8-1f8b5cbd871d', 'UND', 3, 15.00, 'GRAVADO', 6.86, 38.14, 0.00, 45.00, NULL, 'Cuotas Ordinarias', '02', NULL, '2025-09-30 19:17:33', '2025-09-30 19:17:33');
INSERT INTO `venta_detalle` (`id`, `idventa`, `unidadmedida`, `txtCANTIDAD_ARTICULO`, `precio`, `tipo`, `igv`, `subtotal`, `descuento`, `importe`, `placa`, `nombreproducto`, `codigoproducto`, `observaciones`, `created_at`, `updated_at`) VALUES
('1e2f3a4b-5c6d-4e7f-8a9b-0c1d2e3f4a5b', '2b3c4d5e-6f7a-4b8c-9d0e-1f2a3b4c5d6e', 'UND', 1, 500.00, 'OTRO', 0.00, 500.00, 0.00, 500.00, NULL, 'Colegiatura', '03', NULL, '2025-09-16 12:00:00', NULL);
INSERT INTO `venta_detalle` (`id`, `idventa`, `unidadmedida`, `txtCANTIDAD_ARTICULO`, `precio`, `tipo`, `igv`, `subtotal`, `descuento`, `importe`, `placa`, `nombreproducto`, `codigoproducto`, `observaciones`, `created_at`, `updated_at`) VALUES
('2361b91e-7c06-44a4-8656-8859fa34ea1c', '19cea420-3dbf-4daa-b31e-9ca4320eb3df', 'UND', 3, 15.00, 'GRAVADO', 6.86, 38.14, 0.00, 45.00, NULL, 'Cuotas Ordinarias', '02', NULL, '2025-09-30 19:07:07', '2025-09-30 19:07:07');
INSERT INTO `venta_detalle` (`id`, `idventa`, `unidadmedida`, `txtCANTIDAD_ARTICULO`, `precio`, `tipo`, `igv`, `subtotal`, `descuento`, `importe`, `placa`, `nombreproducto`, `codigoproducto`, `observaciones`, `created_at`, `updated_at`) VALUES
('2f3a4b5c-6d7e-4f8a-9b0c-1d2e3f4a5b6c', '3c4d5e6f-7a8b-4c9d-0e1f-2a3b4c5d6e7f', 'UND', 1, 150.00, 'OTRO', 27.00, 150.00, 0.00, 177.00, NULL, 'Seminario - Curso', '04', NULL, '2025-09-16 12:00:00', NULL);
INSERT INTO `venta_detalle` (`id`, `idventa`, `unidadmedida`, `txtCANTIDAD_ARTICULO`, `precio`, `tipo`, `igv`, `subtotal`, `descuento`, `importe`, `placa`, `nombreproducto`, `codigoproducto`, `observaciones`, `created_at`, `updated_at`) VALUES
('36df8288-8732-4b74-89ba-d1ad20249ad2', '05a8baa4-57a4-47d8-a2ce-e0fc76397adc', 'UND', 15, 15.00, 'PRODUCTO', 40.50, 225.00, 0.00, 265.50, NULL, 'Cuotas Ordinarias', '02', NULL, '2025-09-15 19:07:08', '2025-09-15 19:07:08');
INSERT INTO `venta_detalle` (`id`, `idventa`, `unidadmedida`, `txtCANTIDAD_ARTICULO`, `precio`, `tipo`, `igv`, `subtotal`, `descuento`, `importe`, `placa`, `nombreproducto`, `codigoproducto`, `observaciones`, `created_at`, `updated_at`) VALUES
('3a4b5c6d-7e8f-4a9b-0c1d-2e3f4a5b6c7d', '4d5e6f7a-8b9c-4d0e-1f2a-3b4c5d6e7f8a', 'UND', 1, 15.00, 'CUOTA', 0.00, 15.00, 0.00, 15.00, NULL, 'Cuotas Ordinarias', '02', NULL, '2025-09-16 12:00:00', NULL);
INSERT INTO `venta_detalle` (`id`, `idventa`, `unidadmedida`, `txtCANTIDAD_ARTICULO`, `precio`, `tipo`, `igv`, `subtotal`, `descuento`, `importe`, `placa`, `nombreproducto`, `codigoproducto`, `observaciones`, `created_at`, `updated_at`) VALUES
('410dadc5-940f-4d26-863a-3840ae4a8529', '28197716-e4f5-484e-9863-88ced019bff4', 'UND', 1, 15.00, 'GRAVADO', 2.29, 12.71, 0.00, 15.00, NULL, 'Cuotas Ordinarias', '02', NULL, '2025-09-30 18:25:16', '2025-09-30 18:25:16');
INSERT INTO `venta_detalle` (`id`, `idventa`, `unidadmedida`, `txtCANTIDAD_ARTICULO`, `precio`, `tipo`, `igv`, `subtotal`, `descuento`, `importe`, `placa`, `nombreproducto`, `codigoproducto`, `observaciones`, `created_at`, `updated_at`) VALUES
('4b5c6d7e-8f9a-4b0c-1d2e-3f4a5b6c7d8e', '5e6f7a8b-9c0d-4e1f-2a3b-4c5d6e7f8a9b', 'UND', 1, 250.00, 'ALQUILER', 45.00, 250.00, 0.00, 295.00, NULL, 'Alquiler Campo Deportivo', '999999', NULL, '2025-09-16 12:00:00', NULL);
INSERT INTO `venta_detalle` (`id`, `idventa`, `unidadmedida`, `txtCANTIDAD_ARTICULO`, `precio`, `tipo`, `igv`, `subtotal`, `descuento`, `importe`, `placa`, `nombreproducto`, `codigoproducto`, `observaciones`, `created_at`, `updated_at`) VALUES
('5480986d-7d47-4039-b780-960da09d3717', '54f09bb5-ffa3-4c72-abce-5d3a763f8539', 'UND', 1, 35.00, 'GRAVADO', 5.34, 29.66, 0.00, 35.00, NULL, 'Solapero', '090007', NULL, '2025-09-30 19:47:33', '2025-09-30 19:47:33');
INSERT INTO `venta_detalle` (`id`, `idventa`, `unidadmedida`, `txtCANTIDAD_ARTICULO`, `precio`, `tipo`, `igv`, `subtotal`, `descuento`, `importe`, `placa`, `nombreproducto`, `codigoproducto`, `observaciones`, `created_at`, `updated_at`) VALUES
('5c6d7e8f-9a0b-4c1d-2e3f-4a5b6c7d8e9f', '6f7a8b9c-0d1e-4f2a-3b4c-5d6e7f8a9b0c', 'UND', 1, 50.00, 'PRODUCTO', 9.00, 50.00, 0.00, 59.00, NULL, 'Medalla', '090006', NULL, '2025-09-16 12:00:00', NULL);
INSERT INTO `venta_detalle` (`id`, `idventa`, `unidadmedida`, `txtCANTIDAD_ARTICULO`, `precio`, `tipo`, `igv`, `subtotal`, `descuento`, `importe`, `placa`, `nombreproducto`, `codigoproducto`, `observaciones`, `created_at`, `updated_at`) VALUES
('5c80fad2-fc33-4e8f-bcc7-c7e4717c6581', '2745c10d-85ce-42ba-80a9-538f9922dda6', 'UND', 1, 50.00, 'PRODUCTO', 9.00, 50.00, 0.00, 59.00, NULL, 'Medalla', '090006', NULL, '2025-09-16 11:00:00', NULL);
INSERT INTO `venta_detalle` (`id`, `idventa`, `unidadmedida`, `txtCANTIDAD_ARTICULO`, `precio`, `tipo`, `igv`, `subtotal`, `descuento`, `importe`, `placa`, `nombreproducto`, `codigoproducto`, `observaciones`, `created_at`, `updated_at`) VALUES
('5e725336-333f-475b-8277-6411c43fe8be', 'bdc28f2b-a488-4913-aea1-ba0a78d7a1f5', 'UND', 1, 150.00, 'OTRO', 0.00, 150.00, 0.00, 150.00, NULL, 'Seminario - Curso', '04', NULL, '2025-09-16 11:00:00', NULL);
INSERT INTO `venta_detalle` (`id`, `idventa`, `unidadmedida`, `txtCANTIDAD_ARTICULO`, `precio`, `tipo`, `igv`, `subtotal`, `descuento`, `importe`, `placa`, `nombreproducto`, `codigoproducto`, `observaciones`, `created_at`, `updated_at`) VALUES
('613d86b1-5610-4b6c-b22e-d3a2d6a63075', 'd9e91b5e-7ba6-4be4-957b-afb52130aaa4', 'UND', 3, 15.00, 'PRODUCTO', 8.10, 45.00, 0.00, 53.10, NULL, 'Cuotas Ordinarias', '02', NULL, NULL, NULL);
INSERT INTO `venta_detalle` (`id`, `idventa`, `unidadmedida`, `txtCANTIDAD_ARTICULO`, `precio`, `tipo`, `igv`, `subtotal`, `descuento`, `importe`, `placa`, `nombreproducto`, `codigoproducto`, `observaciones`, `created_at`, `updated_at`) VALUES
('679d77a7-e5a0-4fce-b497-ea6b1ab5f7f6', '23714d0b-8c85-4492-a2a9-6c6e5f8b312e', 'UND', 1, 25.00, 'OTRO', 4.50, 25.00, 0.00, 29.50, NULL, 'Cert. Habilitación', '090001', NULL, '2025-09-16 11:00:00', NULL);
INSERT INTO `venta_detalle` (`id`, `idventa`, `unidadmedida`, `txtCANTIDAD_ARTICULO`, `precio`, `tipo`, `igv`, `subtotal`, `descuento`, `importe`, `placa`, `nombreproducto`, `codigoproducto`, `observaciones`, `created_at`, `updated_at`) VALUES
('6d7e8f9a-0b1c-4d2e-3f4a-5b6c7d8e9f0a', '6f7a8b9c-0d1e-4f2a-3b4c-5d6e7f8a9b0c', 'UND', 1, 15.00, 'CUOTA', 0.00, 15.00, 0.00, 15.00, NULL, 'Cuotas Ordinarias', '02', NULL, '2025-09-16 12:00:00', NULL);
INSERT INTO `venta_detalle` (`id`, `idventa`, `unidadmedida`, `txtCANTIDAD_ARTICULO`, `precio`, `tipo`, `igv`, `subtotal`, `descuento`, `importe`, `placa`, `nombreproducto`, `codigoproducto`, `observaciones`, `created_at`, `updated_at`) VALUES
('72399b9d-ec0d-4bec-92cd-35935fd616c0', '78205ac1-48d6-415a-9e1b-5413a2a6df70', 'UND', 3, 15.00, 'GRAVADO', 6.86, 38.14, 0.00, 45.00, NULL, 'Cuotas Ordinarias', '02', NULL, '2025-09-30 21:24:52', '2025-09-30 21:24:52');
INSERT INTO `venta_detalle` (`id`, `idventa`, `unidadmedida`, `txtCANTIDAD_ARTICULO`, `precio`, `tipo`, `igv`, `subtotal`, `descuento`, `importe`, `placa`, `nombreproducto`, `codigoproducto`, `observaciones`, `created_at`, `updated_at`) VALUES
('780c2fbe-5bf4-4d6b-b875-76d708ee1583', '8bcc326a-75d7-4002-bfe0-20c96d258936', 'UND', 1, 250.00, 'ALQUILER', 45.00, 250.00, 0.00, 295.00, NULL, 'Alquiler Campo Deportivo', '999999', NULL, '2025-09-16 11:00:00', NULL);
INSERT INTO `venta_detalle` (`id`, `idventa`, `unidadmedida`, `txtCANTIDAD_ARTICULO`, `precio`, `tipo`, `igv`, `subtotal`, `descuento`, `importe`, `placa`, `nombreproducto`, `codigoproducto`, `observaciones`, `created_at`, `updated_at`) VALUES
('789b5d25-fb2a-46b6-8c10-a46af4641429', 'cabccf52-3301-4af6-b3a5-5a92ff75dcd7', 'UND', 1, 35.00, 'PRODUCTO', 6.30, 35.00, 0.00, 41.30, NULL, 'Solapero', '090007', NULL, '2025-09-16 11:00:00', NULL);
INSERT INTO `venta_detalle` (`id`, `idventa`, `unidadmedida`, `txtCANTIDAD_ARTICULO`, `precio`, `tipo`, `igv`, `subtotal`, `descuento`, `importe`, `placa`, `nombreproducto`, `codigoproducto`, `observaciones`, `created_at`, `updated_at`) VALUES
('7e8f9a0b-1c2d-4e3f-5a6b-7c8d9e0f1a2b', '7a8b9c0d-1e2f-4a3b-5c6d-7e8f9a0b1c2d', 'UND', 2, 250.00, 'ALQUILER', 90.00, 500.00, 0.00, 590.00, NULL, 'Alquiler Campo Deportivo', '999999', NULL, '2025-09-16 12:00:00', NULL);
INSERT INTO `venta_detalle` (`id`, `idventa`, `unidadmedida`, `txtCANTIDAD_ARTICULO`, `precio`, `tipo`, `igv`, `subtotal`, `descuento`, `importe`, `placa`, `nombreproducto`, `codigoproducto`, `observaciones`, `created_at`, `updated_at`) VALUES
('83892f7d-132c-4035-aa96-e96d4ab6f142', '3afcdba8-413c-4663-ad96-d0ab76b298b1', 'UND', 4, 15.00, 'PRODUCTO', 10.80, 60.00, 0.00, 70.80, NULL, 'Cuotas Ordinarias', '02', NULL, '2025-09-15 18:54:46', '2025-09-15 18:54:46');
INSERT INTO `venta_detalle` (`id`, `idventa`, `unidadmedida`, `txtCANTIDAD_ARTICULO`, `precio`, `tipo`, `igv`, `subtotal`, `descuento`, `importe`, `placa`, `nombreproducto`, `codigoproducto`, `observaciones`, `created_at`, `updated_at`) VALUES
('8925568a-fea0-43b4-a3ee-a3bc059993e2', 'be393be0-c4f1-409e-8469-f321b59d3300', 'UND', 1, 500.00, 'OTRO', 0.00, 500.00, 0.00, 500.00, NULL, 'Colegiatura', '03', NULL, '2025-09-16 11:00:00', NULL);
INSERT INTO `venta_detalle` (`id`, `idventa`, `unidadmedida`, `txtCANTIDAD_ARTICULO`, `precio`, `tipo`, `igv`, `subtotal`, `descuento`, `importe`, `placa`, `nombreproducto`, `codigoproducto`, `observaciones`, `created_at`, `updated_at`) VALUES
('8f9a0b1c-2d3e-4f5a-6b7c-8d9e0f1a2b3c', '8b9c0d1e-2f3a-4b5c-6d7e-8f9a0b1c2d3e', 'UND', 1, 25.00, 'PRODUCTO', 4.50, 25.00, 0.00, 29.50, NULL, 'Duplicado de Carnet', '090005', NULL, '2025-09-16 12:00:00', NULL);
INSERT INTO `venta_detalle` (`id`, `idventa`, `unidadmedida`, `txtCANTIDAD_ARTICULO`, `precio`, `tipo`, `igv`, `subtotal`, `descuento`, `importe`, `placa`, `nombreproducto`, `codigoproducto`, `observaciones`, `created_at`, `updated_at`) VALUES
('9c0d1e2f-3a4b-4c5d-6e7f-8a9b0c1d2e3f', '1a2b3c4d-5e6f-4a7b-8c9d-0e1f2a3b4c5d', 'UND', 1, 25.00, 'OTRO', 4.50, 25.00, 0.00, 29.50, NULL, 'Cert. Habilitación', '090001', NULL, '2025-09-16 12:00:00', NULL);
INSERT INTO `venta_detalle` (`id`, `idventa`, `unidadmedida`, `txtCANTIDAD_ARTICULO`, `precio`, `tipo`, `igv`, `subtotal`, `descuento`, `importe`, `placa`, `nombreproducto`, `codigoproducto`, `observaciones`, `created_at`, `updated_at`) VALUES
('a688f096-8a7e-4c09-b3a5-58a21a4e96ef', 'bae8b3b3-7f86-47fd-bc9c-7c4686e05280', 'UND', 1, 500.00, 'OTRO', 0.00, 500.00, 0.00, 500.00, NULL, 'Colegiatura', '03', NULL, '2025-09-16 11:00:00', NULL);
INSERT INTO `venta_detalle` (`id`, `idventa`, `unidadmedida`, `txtCANTIDAD_ARTICULO`, `precio`, `tipo`, `igv`, `subtotal`, `descuento`, `importe`, `placa`, `nombreproducto`, `codigoproducto`, `observaciones`, `created_at`, `updated_at`) VALUES
('a6ea5fab-19b2-44f5-bfc4-8900059be023', '5f987f6b-4382-4719-be36-aca9b1cd08f4', 'UND', 2, 250.00, 'ALQUILER', 90.00, 500.00, 0.00, 590.00, NULL, 'Alquiler Campo Deportivo', '999999', NULL, '2025-09-16 11:00:00', NULL);
INSERT INTO `venta_detalle` (`id`, `idventa`, `unidadmedida`, `txtCANTIDAD_ARTICULO`, `precio`, `tipo`, `igv`, `subtotal`, `descuento`, `importe`, `placa`, `nombreproducto`, `codigoproducto`, `observaciones`, `created_at`, `updated_at`) VALUES
('a7b2788a-24bd-41c4-94b1-4a66617f87df', '7d82593d-5251-49c9-8060-4e21d6de54fa', 'UND', 12, 15.00, 'PRODUCTO', 32.40, 180.00, 0.00, 212.40, NULL, 'Cuotas Ordinarias', '02', NULL, '2025-09-15 19:24:30', '2025-09-15 19:24:30');
INSERT INTO `venta_detalle` (`id`, `idventa`, `unidadmedida`, `txtCANTIDAD_ARTICULO`, `precio`, `tipo`, `igv`, `subtotal`, `descuento`, `importe`, `placa`, `nombreproducto`, `codigoproducto`, `observaciones`, `created_at`, `updated_at`) VALUES
('a810a8f2-b700-4b0d-abe9-e6e1c459d87d', '0249b643-c265-4440-a157-e0be119d01ed', 'UND', 3, 15.00, 'GRAVADO', 6.86, 38.14, 0.00, 45.00, NULL, 'Cuotas Ordinarias', '02', NULL, '2025-09-30 18:28:18', '2025-09-30 18:28:18');
INSERT INTO `venta_detalle` (`id`, `idventa`, `unidadmedida`, `txtCANTIDAD_ARTICULO`, `precio`, `tipo`, `igv`, `subtotal`, `descuento`, `importe`, `placa`, `nombreproducto`, `codigoproducto`, `observaciones`, `created_at`, `updated_at`) VALUES
('aca48226-84c7-4f46-bc92-e47f25c2597a', '05a8baa4-57a4-47d8-a2ce-e0fc76397adc', 'UND', 1, 25.00, 'PRODUCTO', 4.50, 25.00, 0.00, 29.50, NULL, 'Cert. Habilitación', '090001', NULL, '2025-09-15 19:07:08', '2025-09-15 19:07:08');
INSERT INTO `venta_detalle` (`id`, `idventa`, `unidadmedida`, `txtCANTIDAD_ARTICULO`, `precio`, `tipo`, `igv`, `subtotal`, `descuento`, `importe`, `placa`, `nombreproducto`, `codigoproducto`, `observaciones`, `created_at`, `updated_at`) VALUES
('bdaf33fa-b5e8-481f-8d02-b4b354cd4d1b', '807b77ba-c8d1-42c8-85ac-a198af11ef49', 'UND', 1, 15.00, 'CUOTA', 0.00, 15.00, 0.00, 15.00, NULL, 'Cuotas Ordinarias', '02', NULL, '2025-09-16 11:00:00', NULL);
INSERT INTO `venta_detalle` (`id`, `idventa`, `unidadmedida`, `txtCANTIDAD_ARTICULO`, `precio`, `tipo`, `igv`, `subtotal`, `descuento`, `importe`, `placa`, `nombreproducto`, `codigoproducto`, `observaciones`, `created_at`, `updated_at`) VALUES
('c3f7a3ca-6154-4d70-a097-fde451da4947', '2745c10d-85ce-42ba-80a9-538f9922dda6', 'UND', 1, 150.00, 'OTRO', 0.00, 150.00, 0.00, 150.00, NULL, 'Seminario - Curso', '04', NULL, '2025-09-16 11:00:00', NULL);
INSERT INTO `venta_detalle` (`id`, `idventa`, `unidadmedida`, `txtCANTIDAD_ARTICULO`, `precio`, `tipo`, `igv`, `subtotal`, `descuento`, `importe`, `placa`, `nombreproducto`, `codigoproducto`, `observaciones`, `created_at`, `updated_at`) VALUES
('cd59166b-c246-4531-bff5-5e725cff70c3', '807b77ba-c8d1-42c8-85ac-a198af11ef49', 'UND', 1, 45.00, 'PRODUCTO', 8.10, 45.00, 0.00, 53.10, NULL, 'Cambio de Diploma', '090008', NULL, '2025-09-16 11:00:00', NULL);
INSERT INTO `venta_detalle` (`id`, `idventa`, `unidadmedida`, `txtCANTIDAD_ARTICULO`, `precio`, `tipo`, `igv`, `subtotal`, `descuento`, `importe`, `placa`, `nombreproducto`, `codigoproducto`, `observaciones`, `created_at`, `updated_at`) VALUES
('e2fff4f7-49a7-4698-90fb-73f8ac4eafc2', 'bd0ba9e6-5da6-4030-b456-11cb8dd48a77', 'UND', 5, 15.00, 'PRODUCTO', 13.50, 75.00, 0.00, 88.50, NULL, 'Cuotas Ordinarias', '02', NULL, NULL, NULL);
INSERT INTO `venta_detalle` (`id`, `idventa`, `unidadmedida`, `txtCANTIDAD_ARTICULO`, `precio`, `tipo`, `igv`, `subtotal`, `descuento`, `importe`, `placa`, `nombreproducto`, `codigoproducto`, `observaciones`, `created_at`, `updated_at`) VALUES
('e87c54ba-6718-4cc8-9a27-bd9c63c585e1', 'ce389675-f4e3-480e-946c-16842160f3ce', 'UND', 1, 25.00, 'PRODUCTO', 4.50, 25.00, 0.00, 29.50, NULL, 'Duplicado de Carnet', '090005', NULL, '2025-09-16 11:00:00', NULL);
INSERT INTO `venta_detalle` (`id`, `idventa`, `unidadmedida`, `txtCANTIDAD_ARTICULO`, `precio`, `tipo`, `igv`, `subtotal`, `descuento`, `importe`, `placa`, `nombreproducto`, `codigoproducto`, `observaciones`, `created_at`, `updated_at`) VALUES
('f5ece48c-814a-428c-9804-cebe7232d62e', '359398bd-952c-42a6-b1aa-441ab3a01143', 'UND', 1, 15.00, 'CUOTA', 0.00, 15.00, 0.00, 15.00, NULL, 'Cuotas Ordinarias', '02', NULL, '2025-09-16 11:00:00', NULL);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_event_type` (`event_type`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_timestamp` (`timestamp`),
  ADD KEY `idx_severity` (`severity`),
  ADD KEY `idx_success` (`success`);

--
-- Indices de la tabla `caja_ventapago`
--
ALTER TABLE `caja_ventapago`
  ADD PRIMARY KEY (`idcaja`);

--
-- Indices de la tabla `cliente`
--
ALTER TABLE `cliente`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `colegiado_asignaciones`
--
ALTER TABLE `colegiado_asignaciones`
  ADD PRIMARY KEY (`id`),
  ADD KEY `asignado_por` (`asignado_por`),
  ADD KEY `idx_colegiado_activa` (`colegiado_id`,`activa`),
  ADD KEY `idx_categoria_activa` (`categoria_id`,`activa`),
  ADD KEY `idx_fecha_asignacion` (`fecha_asignacion`),
  ADD KEY `idx_cuadrilla_activa` (`cuadrilla_id`,`activa`),
  ADD KEY `idx_instrumento_activo` (`instrumento_id`,`activa`);

--
-- Indices de la tabla `colegiado_auth`
--
ALTER TABLE `colegiado_auth`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indices de la tabla `colegiado_categorias`
--
ALTER TABLE `colegiado_categorias`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_nombre` (`nombre`),
  ADD KEY `categoria_padre_id` (`categoria_padre_id`),
  ADD KEY `idx_es_categoria_base` (`es_categoria_base`),
  ADD KEY `idx_es_especializacion` (`es_especializacion`),
  ADD KEY `idx_activa` (`activa`);

--
-- Indices de la tabla `colegiado_colegiacion`
--
ALTER TABLE `colegiado_colegiacion`
  ADD KEY `colegiado_id` (`colegiado_id`);

--
-- Indices de la tabla `colegiado_cuadrillas`
--
ALTER TABLE `colegiado_cuadrillas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_numero` (`numero_cuadrilla`),
  ADD KEY `idx_categoria_activa` (`categoria_id`,`activa`);

--
-- Indices de la tabla `colegiado_data`
--
ALTER TABLE `colegiado_data`
  ADD PRIMARY KEY (`colegiado_id`),
  ADD UNIQUE KEY `dni` (`dni`),
  ADD UNIQUE KEY `codigo` (`codigo`);

--
-- Indices de la tabla `colegiado_deportes`
--
ALTER TABLE `colegiado_deportes`
  ADD KEY `colegiado_id` (`colegiado_id`);

--
-- Indices de la tabla `colegiado_estado`
--
ALTER TABLE `colegiado_estado`
  ADD KEY `colegiado_id` (`colegiado_id`);

--
-- Indices de la tabla `colegiado_estudios`
--
ALTER TABLE `colegiado_estudios`
  ADD KEY `colegiado_id` (`colegiado_id`);

--
-- Indices de la tabla `colegiado_familia`
--
ALTER TABLE `colegiado_familia`
  ADD KEY `colegiado_id` (`colegiado_id`);

--
-- Indices de la tabla `colegiado_instrumentos`
--
ALTER TABLE `colegiado_instrumentos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_nombre_tipo` (`nombre`,`tipo_instrumento`),
  ADD KEY `idx_tipo_activo` (`tipo_instrumento`,`activo`),
  ADD KEY `idx_categoria_activo` (`categoria_id`,`activo`);

--
-- Indices de la tabla `colegiado_reglas_categoria`
--
ALTER TABLE `colegiado_reglas_categoria`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_categoria_activa` (`categoria_id`,`activa`);

--
-- Indices de la tabla `colegiado_residencia`
--
ALTER TABLE `colegiado_residencia`
  ADD KEY `colegiado_id` (`colegiado_id`);

--
-- Indices de la tabla `colegiado_trabajo`
--
ALTER TABLE `colegiado_trabajo`
  ADD KEY `colegiado_id` (`colegiado_id`);

--
-- Indices de la tabla `conceptos`
--
ALTER TABLE `conceptos`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `config`
--
ALTER TABLE `config`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `detalle_egreso`
--
ALTER TABLE `detalle_egreso`
  ADD PRIMARY KEY (`iddetalle`),
  ADD KEY `idegreso` (`idegreso`);

--
-- Indices de la tabla `detracciones`
--
ALTER TABLE `detracciones`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `documentos_emitidos`
--
ALTER TABLE `documentos_emitidos`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `documentos_recibidos`
--
ALTER TABLE `documentos_recibidos`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `documentos_tipos`
--
ALTER TABLE `documentos_tipos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `codigo` (`codigo`);

--
-- Indices de la tabla `egreso`
--
ALTER TABLE `egreso`
  ADD PRIMARY KEY (`idegreso`),
  ADD KEY `idproveedor` (`idproveedor`);

--
-- Indices de la tabla `empresa`
--
ALTER TABLE `empresa`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `evento`
--
ALTER TABLE `evento`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `evento_asistencia`
--
ALTER TABLE `evento_asistencia`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_evento_hermano` (`id_evento`,`id_hermano`),
  ADD KEY `idx_asistencias_evento` (`id_evento`),
  ADD KEY `idx_asistencias_hermano` (`id_hermano`);

--
-- Indices de la tabla `evento_tipo`
--
ALTER TABLE `evento_tipo`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `inventario`
--
ALTER TABLE `inventario`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `codigo` (`codigo`),
  ADD KEY `unidad_medida_id` (`unidad_medida_id`),
  ADD KEY `idx_codigo` (`codigo`),
  ADD KEY `idx_tipo` (`tipo_inventario_id`),
  ADD KEY `idx_categoria` (`categoria_inventario_id`),
  ADD KEY `idx_ubicacion` (`ubicacion_id`),
  ADD KEY `idx_estado` (`estado`);

--
-- Indices de la tabla `inventario_categorias`
--
ALTER TABLE `inventario_categorias`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `codigo` (`codigo`),
  ADD KEY `idx_codigo` (`codigo`),
  ADD KEY `idx_tipo` (`tipo_inventario_id`),
  ADD KEY `idx_estado` (`estado`);

--
-- Indices de la tabla `inventario_movimientos`
--
ALTER TABLE `inventario_movimientos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_inventario` (`inventario_id`),
  ADD KEY `idx_tipo_movimiento` (`tipo_movimiento_id`),
  ADD KEY `idx_fecha` (`fecha_movimiento`),
  ADD KEY `idx_usuario` (`usuario_id`);

--
-- Indices de la tabla `inventario_tipos`
--
ALTER TABLE `inventario_tipos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `codigo` (`codigo`),
  ADD KEY `idx_codigo` (`codigo`),
  ADD KEY `idx_estado` (`estado`);

--
-- Indices de la tabla `inventario_tipos_movimiento`
--
ALTER TABLE `inventario_tipos_movimiento`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `codigo` (`codigo`),
  ADD KEY `idx_codigo` (`codigo`),
  ADD KEY `idx_afecta_stock` (`afecta_stock`),
  ADD KEY `idx_estado` (`estado`);

--
-- Indices de la tabla `inventario_ubicaciones`
--
ALTER TABLE `inventario_ubicaciones`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `codigo` (`codigo`),
  ADD KEY `idx_codigo` (`codigo`),
  ADD KEY `idx_estado` (`estado`);

--
-- Indices de la tabla `inventario_unidades_medida`
--
ALTER TABLE `inventario_unidades_medida`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `codigo` (`codigo`),
  ADD KEY `idx_codigo` (`codigo`),
  ADD KEY `idx_estado` (`estado`);

--
-- Indices de la tabla `metodo_pago`
--
ALTER TABLE `metodo_pago`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `pago_egreso`
--
ALTER TABLE `pago_egreso`
  ADD PRIMARY KEY (`idpago`),
  ADD KEY `idegreso` (`idegreso`);

--
-- Indices de la tabla `proveedor`
--
ALTER TABLE `proveedor`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `requerimientos`
--
ALTER TABLE `requerimientos`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `requerimientos_tipos`
--
ALTER TABLE `requerimientos_tipos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `codigo` (`codigo`);

--
-- Indices de la tabla `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indices de la tabla `sucursal`
--
ALTER TABLE `sucursal`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `tipo_documento_egreso`
--
ALTER TABLE `tipo_documento_egreso`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_username` (`username`),
  ADD KEY `idx_email` (`email`),
  ADD KEY `idx_role_id` (`role_id`);

--
-- Indices de la tabla `user_sessions`
--
ALTER TABLE `user_sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_token_hash` (`token_hash`),
  ADD KEY `idx_expires_at` (`expires_at`),
  ADD KEY `idx_remember_me` (`remember_me`);

--
-- Indices de la tabla `venta`
--
ALTER TABLE `venta`
  ADD PRIMARY KEY (`idventa`),
  ADD KEY `idcliente` (`idcliente`);

--
-- Indices de la tabla `venta_detalle`
--
ALTER TABLE `venta_detalle`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idventa` (`idventa`);

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `colegiado_asignaciones`
--
ALTER TABLE `colegiado_asignaciones`
  ADD CONSTRAINT `colegiado_asignaciones_ibfk_1` FOREIGN KEY (`colegiado_id`) REFERENCES `colegiado_auth` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `colegiado_asignaciones_ibfk_2` FOREIGN KEY (`categoria_id`) REFERENCES `colegiado_categorias` (`id`),
  ADD CONSTRAINT `colegiado_asignaciones_ibfk_3` FOREIGN KEY (`cuadrilla_id`) REFERENCES `colegiado_cuadrillas` (`id`),
  ADD CONSTRAINT `colegiado_asignaciones_ibfk_4` FOREIGN KEY (`instrumento_id`) REFERENCES `colegiado_instrumentos` (`id`),
  ADD CONSTRAINT `colegiado_asignaciones_ibfk_5` FOREIGN KEY (`asignado_por`) REFERENCES `colegiado_auth` (`id`);

--
-- Filtros para la tabla `colegiado_categorias`
--
ALTER TABLE `colegiado_categorias`
  ADD CONSTRAINT `colegiado_categorias_ibfk_1` FOREIGN KEY (`categoria_padre_id`) REFERENCES `colegiado_categorias` (`id`);

--
-- Filtros para la tabla `colegiado_colegiacion`
--
ALTER TABLE `colegiado_colegiacion`
  ADD CONSTRAINT `colegiado_colegiacion_ibfk_1` FOREIGN KEY (`colegiado_id`) REFERENCES `colegiado_data` (`colegiado_id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `colegiado_cuadrillas`
--
ALTER TABLE `colegiado_cuadrillas`
  ADD CONSTRAINT `colegiado_cuadrillas_ibfk_1` FOREIGN KEY (`categoria_id`) REFERENCES `colegiado_categorias` (`id`);

--
-- Filtros para la tabla `colegiado_data`
--
ALTER TABLE `colegiado_data`
  ADD CONSTRAINT `colegiado_data_ibfk_1` FOREIGN KEY (`colegiado_id`) REFERENCES `colegiado_auth` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `colegiado_deportes`
--
ALTER TABLE `colegiado_deportes`
  ADD CONSTRAINT `colegiado_deportes_ibfk_1` FOREIGN KEY (`colegiado_id`) REFERENCES `colegiado_data` (`colegiado_id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `colegiado_estado`
--
ALTER TABLE `colegiado_estado`
  ADD CONSTRAINT `colegiado_estado_ibfk_1` FOREIGN KEY (`colegiado_id`) REFERENCES `colegiado_data` (`colegiado_id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `colegiado_estudios`
--
ALTER TABLE `colegiado_estudios`
  ADD CONSTRAINT `colegiado_estudios_ibfk_1` FOREIGN KEY (`colegiado_id`) REFERENCES `colegiado_data` (`colegiado_id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `colegiado_familia`
--
ALTER TABLE `colegiado_familia`
  ADD CONSTRAINT `colegiado_familia_ibfk_1` FOREIGN KEY (`colegiado_id`) REFERENCES `colegiado_data` (`colegiado_id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `colegiado_instrumentos`
--
ALTER TABLE `colegiado_instrumentos`
  ADD CONSTRAINT `colegiado_instrumentos_ibfk_1` FOREIGN KEY (`categoria_id`) REFERENCES `colegiado_categorias` (`id`);

--
-- Filtros para la tabla `colegiado_reglas_categoria`
--
ALTER TABLE `colegiado_reglas_categoria`
  ADD CONSTRAINT `colegiado_reglas_categoria_ibfk_1` FOREIGN KEY (`categoria_id`) REFERENCES `colegiado_categorias` (`id`);

--
-- Filtros para la tabla `colegiado_residencia`
--
ALTER TABLE `colegiado_residencia`
  ADD CONSTRAINT `colegiado_residencia_ibfk_1` FOREIGN KEY (`colegiado_id`) REFERENCES `colegiado_data` (`colegiado_id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `colegiado_trabajo`
--
ALTER TABLE `colegiado_trabajo`
  ADD CONSTRAINT `colegiado_trabajo_ibfk_1` FOREIGN KEY (`colegiado_id`) REFERENCES `colegiado_data` (`colegiado_id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `detalle_egreso`
--
ALTER TABLE `detalle_egreso`
  ADD CONSTRAINT `detalle_egreso_ibfk_1` FOREIGN KEY (`idegreso`) REFERENCES `egreso` (`idegreso`);

--
-- Filtros para la tabla `egreso`
--
ALTER TABLE `egreso`
  ADD CONSTRAINT `egreso_ibfk_1` FOREIGN KEY (`idproveedor`) REFERENCES `proveedor` (`id`);

--
-- Filtros para la tabla `evento_asistencia`
--
ALTER TABLE `evento_asistencia`
  ADD CONSTRAINT `evento_asistencia_ibfk_1` FOREIGN KEY (`id_evento`) REFERENCES `evento` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `inventario`
--
ALTER TABLE `inventario`
  ADD CONSTRAINT `inventario_ibfk_1` FOREIGN KEY (`tipo_inventario_id`) REFERENCES `inventario_tipos` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `inventario_ibfk_2` FOREIGN KEY (`categoria_inventario_id`) REFERENCES `inventario_categorias` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `inventario_ibfk_3` FOREIGN KEY (`unidad_medida_id`) REFERENCES `inventario_unidades_medida` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `inventario_ibfk_4` FOREIGN KEY (`ubicacion_id`) REFERENCES `inventario_ubicaciones` (`id`) ON DELETE SET NULL;

--
-- Filtros para la tabla `inventario_categorias`
--
ALTER TABLE `inventario_categorias`
  ADD CONSTRAINT `inventario_categorias_ibfk_1` FOREIGN KEY (`tipo_inventario_id`) REFERENCES `inventario_tipos` (`id`) ON DELETE SET NULL;

--
-- Filtros para la tabla `inventario_movimientos`
--
ALTER TABLE `inventario_movimientos`
  ADD CONSTRAINT `inventario_movimientos_ibfk_1` FOREIGN KEY (`inventario_id`) REFERENCES `inventario` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `inventario_movimientos_ibfk_2` FOREIGN KEY (`tipo_movimiento_id`) REFERENCES `inventario_tipos_movimiento` (`id`) ON DELETE SET NULL;

--
-- Filtros para la tabla `pago_egreso`
--
ALTER TABLE `pago_egreso`
  ADD CONSTRAINT `pago_egreso_ibfk_1` FOREIGN KEY (`idegreso`) REFERENCES `egreso` (`idegreso`);

--
-- Filtros para la tabla `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`);

--
-- Filtros para la tabla `user_sessions`
--
ALTER TABLE `user_sessions`
  ADD CONSTRAINT `user_sessions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `venta_detalle`
--
ALTER TABLE `venta_detalle`
  ADD CONSTRAINT `venta_detalle_ibfk_1` FOREIGN KEY (`idventa`) REFERENCES `venta` (`idventa`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
