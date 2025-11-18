-- ============================================================================
-- MÓDULO DE SECRETARÍA - SISTEMA HSMA
-- Script de creación de tablas para gestión documental y flujos
-- ============================================================================

-- Tabla: secretaria_flujos_tipos
-- Descripción: Define los tipos de flujos documentales disponibles
-- ============================================================================
CREATE TABLE IF NOT EXISTS `secretaria_flujos_tipos` (
  `id` CHAR(36) NOT NULL PRIMARY KEY,
  `codigo` VARCHAR(20) NOT NULL UNIQUE,
  `nombre` VARCHAR(100) NOT NULL,
  `descripcion` TEXT,
  `icono` VARCHAR(50) DEFAULT 'pi pi-file',
  `color` VARCHAR(20) DEFAULT 'blue',
  `orden_display` INT DEFAULT 0,
  `activo` TINYINT(1) DEFAULT 1,
  `pasos_cantidad` INT DEFAULT 3,
  `requiere_aprobacion` TINYINT(1) DEFAULT 1,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_codigo (codigo),
  INDEX idx_activo (activo)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla: secretaria_flujos_pasos
-- Descripción: Define los pasos de cada flujo documental
-- ============================================================================
CREATE TABLE IF NOT EXISTS `secretaria_flujos_pasos` (
  `id` CHAR(36) NOT NULL PRIMARY KEY,
  `flujo_tipo_id` CHAR(36) NOT NULL,
  `orden` INT NOT NULL,
  `nombre` VARCHAR(100) NOT NULL,
  `descripcion` TEXT,
  `rol_responsable` VARCHAR(50) NOT NULL,
  `accion_requerida` TEXT,
  `dias_estimados` INT DEFAULT 1,
  `permite_delegacion` TINYINT(1) DEFAULT 0,
  `requiere_firma` TINYINT(1) DEFAULT 0,
  `activo` TINYINT(1) DEFAULT 1,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (flujo_tipo_id) REFERENCES secretaria_flujos_tipos(id) ON DELETE CASCADE,
  INDEX idx_flujo_orden (flujo_tipo_id, orden),
  INDEX idx_rol (rol_responsable)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla: secretaria_documentos_tipos
-- Descripción: Tipos de documentos que se pueden emitir
-- ============================================================================
CREATE TABLE IF NOT EXISTS `secretaria_documentos_tipos` (
  `id` CHAR(36) NOT NULL PRIMARY KEY,
  `codigo` VARCHAR(20) NOT NULL UNIQUE,
  `nombre` VARCHAR(100) NOT NULL,
  `descripcion` TEXT,
  `color` VARCHAR(20) DEFAULT 'blue',
  `requiere_firma` TINYINT(1) DEFAULT 0,
  `requiere_aprobacion` TINYINT(1) DEFAULT 0,
  `dias_vigencia` INT DEFAULT NULL COMMENT 'NULL = sin vencimiento',
  `activo` TINYINT(1) DEFAULT 1,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_codigo (codigo),
  INDEX idx_activo (activo)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla: secretaria_documentos
-- Descripción: Documentos del sistema de gestión documental
-- ============================================================================
CREATE TABLE IF NOT EXISTS `secretaria_documentos` (
  `id` CHAR(36) NOT NULL PRIMARY KEY,
  `codigo` VARCHAR(50) NOT NULL UNIQUE,
  `flujo_tipo_id` CHAR(36) NOT NULL,
  `documento_tipo_id` CHAR(36) DEFAULT NULL,
  `titulo` VARCHAR(200) NOT NULL,
  `descripcion` TEXT,
  `estado` ENUM('borrador', 'en_proceso', 'pendiente', 'aprobado', 'rechazado', 'completado', 'cancelado') DEFAULT 'borrador',
  `prioridad` ENUM('baja', 'media', 'alta', 'urgente') DEFAULT 'media',
  `paso_actual` INT DEFAULT 1,
  `progreso_porcentaje` DECIMAL(5,2) DEFAULT 0.00,
  `fecha_inicio` DATE NOT NULL,
  `fecha_requerida` DATE DEFAULT NULL,
  `fecha_completado` DATETIME DEFAULT NULL,
  `solicitante_id` CHAR(36) DEFAULT NULL,
  `solicitante_nombre` VARCHAR(200),
  `responsable_actual_id` CHAR(36) DEFAULT NULL,
  `responsable_actual_nombre` VARCHAR(200),
  `created_by` CHAR(36) DEFAULT NULL,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (flujo_tipo_id) REFERENCES secretaria_flujos_tipos(id),
  FOREIGN KEY (documento_tipo_id) REFERENCES secretaria_documentos_tipos(id),
  INDEX idx_codigo (codigo),
  INDEX idx_estado (estado),
  INDEX idx_prioridad (prioridad),
  INDEX idx_flujo (flujo_tipo_id),
  INDEX idx_solicitante (solicitante_id),
  INDEX idx_responsable (responsable_actual_id),
  INDEX idx_fecha_inicio (fecha_inicio)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla: secretaria_documentos_campos
-- Descripción: Campos dinámicos de cada documento según su flujo
-- ============================================================================
CREATE TABLE IF NOT EXISTS `secretaria_documentos_campos` (
  `id` CHAR(36) NOT NULL PRIMARY KEY,
  `documento_id` CHAR(36) NOT NULL,
  `campo_nombre` VARCHAR(100) NOT NULL,
  `campo_label` VARCHAR(200) NOT NULL,
  `campo_tipo` VARCHAR(50) NOT NULL COMMENT 'text, number, date, select, textarea, etc',
  `campo_valor` TEXT,
  `campo_orden` INT DEFAULT 0,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (documento_id) REFERENCES secretaria_documentos(id) ON DELETE CASCADE,
  INDEX idx_documento (documento_id),
  INDEX idx_campo_nombre (campo_nombre)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla: secretaria_documentos_adjuntos
-- Descripción: Archivos adjuntos a los documentos
-- ============================================================================
CREATE TABLE IF NOT EXISTS `secretaria_documentos_adjuntos` (
  `id` CHAR(36) NOT NULL PRIMARY KEY,
  `documento_id` CHAR(36) NOT NULL,
  `nombre_archivo` VARCHAR(255) NOT NULL,
  `nombre_original` VARCHAR(255) NOT NULL,
  `ruta_archivo` VARCHAR(500) NOT NULL,
  `tipo_mime` VARCHAR(100),
  `tamano_bytes` BIGINT,
  `es_requerido` TINYINT(1) DEFAULT 0,
  `uploaded_by` CHAR(36) DEFAULT NULL,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (documento_id) REFERENCES secretaria_documentos(id) ON DELETE CASCADE,
  INDEX idx_documento (documento_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla: secretaria_documentos_historial
-- Descripción: Historial de cambios y movimientos de documentos
-- ============================================================================
CREATE TABLE IF NOT EXISTS `secretaria_documentos_historial` (
  `id` CHAR(36) NOT NULL PRIMARY KEY,
  `documento_id` CHAR(36) NOT NULL,
  `accion` VARCHAR(100) NOT NULL COMMENT 'creado, aprobado, rechazado, firmado, observado, etc',
  `paso_numero` INT DEFAULT NULL,
  `paso_nombre` VARCHAR(100) DEFAULT NULL,
  `estado_anterior` VARCHAR(50) DEFAULT NULL,
  `estado_nuevo` VARCHAR(50) DEFAULT NULL,
  `usuario_id` CHAR(36) DEFAULT NULL,
  `usuario_nombre` VARCHAR(200),
  `comentarios` TEXT,
  `ip_address` VARCHAR(50),
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (documento_id) REFERENCES secretaria_documentos(id) ON DELETE CASCADE,
  INDEX idx_documento (documento_id),
  INDEX idx_accion (accion),
  INDEX idx_usuario (usuario_id),
  INDEX idx_fecha (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla: secretaria_documentos_firmas
-- Descripción: Firmas digitales de documentos
-- ============================================================================
CREATE TABLE IF NOT EXISTS `secretaria_documentos_firmas` (
  `id` CHAR(36) NOT NULL PRIMARY KEY,
  `documento_id` CHAR(36) NOT NULL,
  `paso_numero` INT NOT NULL,
  `firmante_id` CHAR(36) NOT NULL,
  `firmante_nombre` VARCHAR(200) NOT NULL,
  `firmante_cargo` VARCHAR(100),
  `firma_imagen` TEXT COMMENT 'Base64 o ruta de imagen de firma',
  `firma_hash` VARCHAR(255),
  `certificado_valido` TINYINT(1) DEFAULT 1,
  `ip_address` VARCHAR(50),
  `user_agent` TEXT,
  `comentarios` TEXT,
  `fecha_firma` DATETIME NOT NULL,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (documento_id) REFERENCES secretaria_documentos(id) ON DELETE CASCADE,
  INDEX idx_documento (documento_id),
  INDEX idx_firmante (firmante_id),
  INDEX idx_fecha (fecha_firma)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla: secretaria_documentos_aprobaciones
-- Descripción: Aprobaciones o rechazos de documentos
-- ============================================================================
CREATE TABLE IF NOT EXISTS `secretaria_documentos_aprobaciones` (
  `id` CHAR(36) NOT NULL PRIMARY KEY,
  `documento_id` CHAR(36) NOT NULL,
  `paso_numero` INT NOT NULL,
  `aprobador_id` CHAR(36) NOT NULL,
  `aprobador_nombre` VARCHAR(200) NOT NULL,
  `aprobador_cargo` VARCHAR(100),
  `accion` ENUM('aprobar', 'rechazar', 'observar') NOT NULL,
  `motivo` TEXT,
  `recomendaciones` TEXT,
  `fecha_accion` DATETIME NOT NULL,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (documento_id) REFERENCES secretaria_documentos(id) ON DELETE CASCADE,
  INDEX idx_documento (documento_id),
  INDEX idx_aprobador (aprobador_id),
  INDEX idx_accion (accion),
  INDEX idx_fecha (fecha_accion)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla: secretaria_documentos_notificaciones
-- Descripción: Notificaciones enviadas sobre documentos
-- ============================================================================
CREATE TABLE IF NOT EXISTS `secretaria_documentos_notificaciones` (
  `id` CHAR(36) NOT NULL PRIMARY KEY,
  `documento_id` CHAR(36) NOT NULL,
  `destinatario_id` CHAR(36) NOT NULL,
  `destinatario_email` VARCHAR(200),
  `tipo` VARCHAR(50) NOT NULL COMMENT 'asignacion, aprobacion, rechazo, vencimiento, etc',
  `asunto` VARCHAR(255) NOT NULL,
  `mensaje` TEXT,
  `leido` TINYINT(1) DEFAULT 0,
  `enviado` TINYINT(1) DEFAULT 0,
  `fecha_leido` DATETIME DEFAULT NULL,
  `fecha_envio` DATETIME DEFAULT NULL,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (documento_id) REFERENCES secretaria_documentos(id) ON DELETE CASCADE,
  INDEX idx_documento (documento_id),
  INDEX idx_destinatario (destinatario_id),
  INDEX idx_leido (leido),
  INDEX idx_tipo (tipo)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla: secretaria_requerimientos_compra
-- Descripción: Datos específicos de requerimientos de compra
-- ============================================================================
CREATE TABLE IF NOT EXISTS `secretaria_requerimientos_compra` (
  `id` CHAR(36) NOT NULL PRIMARY KEY,
  `documento_id` CHAR(36) NOT NULL UNIQUE,
  `departamento` VARCHAR(100),
  `cantidad` INT DEFAULT 1,
  `presupuesto_estimado` DECIMAL(12,2) DEFAULT 0.00,
  `justificacion` TEXT,
  `lugar_entrega` VARCHAR(255),
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (documento_id) REFERENCES secretaria_documentos(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla: secretaria_eventos
-- Descripción: Datos específicos de eventos y festividades
-- ============================================================================
CREATE TABLE IF NOT EXISTS `secretaria_eventos` (
  `id` CHAR(36) NOT NULL PRIMARY KEY,
  `documento_id` CHAR(36) NOT NULL UNIQUE,
  `nombre_evento` VARCHAR(200) NOT NULL,
  `tipo_evento` VARCHAR(100),
  `fecha_evento` DATE NOT NULL,
  `hora_inicio` TIME,
  `hora_fin` TIME,
  `lugar_sede` VARCHAR(255),
  `asistentes_esperados` INT DEFAULT 0,
  `presupuesto` DECIMAL(12,2) DEFAULT 0.00,
  `coordinador` VARCHAR(200),
  `requerimientos_especiales` TEXT,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (documento_id) REFERENCES secretaria_documentos(id) ON DELETE CASCADE,
  INDEX idx_fecha_evento (fecha_evento)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla: secretaria_ingresos_hermanos
-- Descripción: Datos específicos de ingreso de hermanos
-- ============================================================================
CREATE TABLE IF NOT EXISTS `secretaria_ingresos_hermanos` (
  `id` CHAR(36) NOT NULL PRIMARY KEY,
  `documento_id` CHAR(36) NOT NULL UNIQUE,
  `colegiado_id` CHAR(36) DEFAULT NULL,
  `nombre_completo` VARCHAR(200) NOT NULL,
  `dni` VARCHAR(20) NOT NULL,
  `fecha_nacimiento` DATE,
  `email` VARCHAR(200),
  `telefono` VARCHAR(50),
  `direccion` TEXT,
  `profesion` VARCHAR(100),
  `hermano_patrocinador` VARCHAR(200),
  `motivaciones` TEXT,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (documento_id) REFERENCES secretaria_documentos(id) ON DELETE CASCADE,
  INDEX idx_dni (dni),
  INDEX idx_colegiado (colegiado_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla: secretaria_estadisticas
-- Descripción: Estadísticas agregadas del módulo de secretaría
-- ============================================================================
CREATE TABLE IF NOT EXISTS `secretaria_estadisticas` (
  `id` CHAR(36) NOT NULL PRIMARY KEY,
  `fecha` DATE NOT NULL,
  `total_documentos` INT DEFAULT 0,
  `documentos_borrador` INT DEFAULT 0,
  `documentos_proceso` INT DEFAULT 0,
  `documentos_pendientes` INT DEFAULT 0,
  `documentos_completados` INT DEFAULT 0,
  `documentos_rechazados` INT DEFAULT 0,
  `tiempo_promedio_dias` DECIMAL(5,2) DEFAULT 0.00,
  `documentos_urgentes` INT DEFAULT 0,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY idx_fecha (fecha),
  INDEX idx_fecha_desc (fecha DESC)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================================
-- DATOS INICIALES - Tipos de Flujo
-- ============================================================================
INSERT INTO `secretaria_flujos_tipos` (`id`, `codigo`, `nombre`, `descripcion`, `icono`, `color`, `orden_display`, `activo`, `pasos_cantidad`) VALUES
(UUID(), 'REQ-COMP', 'Requerimientos de Compra', 'Solicitud de adquisición de bienes, materiales o servicios', 'pi pi-shopping-cart', 'green', 1, 1, 6),
(UUID(), 'EVT', 'Eventos y Festividades', 'Planificación y organización de eventos institucionales', 'pi pi-calendar', 'purple', 2, 1, 6),
(UUID(), 'ING-HERM', 'Ingreso de Hermanos', 'Proceso de registro e ingreso de nuevos hermanos', 'pi pi-users', 'blue', 3, 1, 4),
(UUID(), 'CTRL-CUOTA', 'Control de Cuotas', 'Gestión de cuotas y pagos', 'pi pi-wallet', 'orange', 4, 1, 3),
(UUID(), 'SOL-INT', 'Solicitudes Internas', 'Solicitudes administrativas diversas', 'pi pi-file-edit', 'indigo', 5, 1, 3);

-- ============================================================================
-- DATOS INICIALES - Tipos de Documento
-- ============================================================================
INSERT INTO `secretaria_documentos_tipos` (`id`, `codigo`, `nombre`, `descripcion`, `color`, `requiere_firma`, `requiere_aprobacion`, `dias_vigencia`, `activo`) VALUES
(UUID(), 'SOL-COMP', 'Solicitud de Compra', 'Documento para solicitar la adquisición de bienes o servicios', 'green', 1, 1, 30, 1),
(UUID(), 'ORD-SERV', 'Orden de Servicio', 'Autorización para la prestación de un servicio', 'blue', 1, 1, 15, 1),
(UUID(), 'ACT-REU', 'Acta de Reunión', 'Registro de acuerdos y decisiones de reuniones', 'purple', 0, 1, NULL, 1),
(UUID(), 'SOL-PERM', 'Solicitud de Permiso', 'Solicitud de autorización para eventos o actividades', 'orange', 1, 1, 7, 1),
(UUID(), 'INF-GAST', 'Informe de Gastos', 'Reporte detallado de gastos realizados', 'red', 1, 1, 60, 1),
(UUID(), 'MEM', 'Memorándum', 'Comunicación interna oficial', 'gray', 0, 0, NULL, 1);

-- ============================================================================
-- FIN DEL SCRIPT
-- ============================================================================
