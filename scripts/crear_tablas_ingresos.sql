-- Script para crear tablas del módulo de Ingresos
-- Fecha: 2025-10-16

-- ==============================================
-- TABLA: ingreso (Registro principal de ingresos/ventas)
-- ==============================================
CREATE TABLE IF NOT EXISTS `ingreso` (
  `id` VARCHAR(36) PRIMARY KEY,
  `tipo_documento_id` VARCHAR(36) NOT NULL COMMENT 'Referencia a tipo_documento_ingreso',
  `serie` VARCHAR(10) NOT NULL COMMENT 'Serie del documento (ej: 001)',
  `numero` VARCHAR(20) NOT NULL COMMENT 'Número correlativo del documento',
  `fecha_emision` DATE NOT NULL COMMENT 'Fecha de emisión del documento',
  `tipo_receptor` ENUM('hermano', 'grupo', 'publico') NOT NULL DEFAULT 'hermano' COMMENT 'Tipo de receptor del ingreso',
  `receptor_id` VARCHAR(36) NULL COMMENT 'ID del hermano si tipo_receptor es hermano',
  `receptor_tipo_documento` VARCHAR(20) NULL COMMENT 'Tipo de documento del receptor público',
  `receptor_numero_documento` VARCHAR(20) NULL COMMENT 'Número de documento del receptor',
  `receptor_nombre` VARCHAR(255) NULL COMMENT 'Nombre completo del receptor',
  `metodo_pago_id` VARCHAR(36) NOT NULL COMMENT 'Referencia a metodo_pago',
  `tipo_pago` ENUM('CONTADO', 'CREDITO') NOT NULL DEFAULT 'CONTADO',
  `tipo_operacion` ENUM('VENTA', 'DONACION', 'CUOTA', 'APORTE') NOT NULL DEFAULT 'CUOTA',
  `moneda` VARCHAR(3) NOT NULL DEFAULT 'PEN' COMMENT 'PEN, USD, EUR',
  `tipo_cambio_compra` DECIMAL(10,3) DEFAULT 0.000,
  `tipo_cambio_venta` DECIMAL(10,3) DEFAULT 0.000,
  `subtotal` DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  `igv` DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  `total` DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  `observaciones` TEXT NULL,
  `estado` ENUM('ACTIVO', 'ANULADO') NOT NULL DEFAULT 'ACTIVO',
  `anulado_motivo` TEXT NULL,
  `anulado_fecha` DATETIME NULL,
  `anulado_por` VARCHAR(36) NULL,
  `created_at` DATETIME NOT NULL,
  `updated_at` DATETIME NOT NULL,
  INDEX `idx_tipo_documento` (`tipo_documento_id`),
  INDEX `idx_fecha_emision` (`fecha_emision`),
  INDEX `idx_receptor` (`receptor_id`),
  INDEX `idx_serie_numero` (`serie`, `numero`),
  INDEX `idx_estado` (`estado`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ==============================================
-- TABLA: ingreso_detalle (Líneas de detalle de cada ingreso)
-- ==============================================
CREATE TABLE IF NOT EXISTS `ingreso_detalle` (
  `id` VARCHAR(36) PRIMARY KEY,
  `ingreso_id` VARCHAR(36) NOT NULL COMMENT 'Referencia a ingreso',
  `concepto_id` VARCHAR(36) NOT NULL COMMENT 'Referencia a concepto',
  `concepto_nombre` VARCHAR(255) NOT NULL COMMENT 'Nombre del concepto al momento de la venta',
  `cantidad` INT NOT NULL DEFAULT 1,
  `precio_unitario` DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  `descuento` DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  `total` DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  `observacion` TEXT NULL,
  `created_at` DATETIME NOT NULL,
  INDEX `idx_ingreso` (`ingreso_id`),
  INDEX `idx_concepto` (`concepto_id`),
  FOREIGN KEY (`ingreso_id`) REFERENCES `ingreso`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ==============================================
-- TABLA: ingreso_detalle_hermano (Hermanos asociados a un detalle de ingreso)
-- Usado cuando es pago grupal de cuotas
-- ==============================================
CREATE TABLE IF NOT EXISTS `ingreso_detalle_hermano` (
  `id` VARCHAR(36) PRIMARY KEY,
  `detalle_id` VARCHAR(36) NOT NULL COMMENT 'Referencia a ingreso_detalle',
  `hermano_id` VARCHAR(36) NOT NULL COMMENT 'Referencia a colegiado_data',
  `created_at` DATETIME NOT NULL,
  INDEX `idx_detalle` (`detalle_id`),
  INDEX `idx_hermano` (`hermano_id`),
  FOREIGN KEY (`detalle_id`) REFERENCES `ingreso_detalle`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ==============================================
-- TABLA: hermano_cuota (Histórico de pagos de cuotas por hermano)
-- ==============================================
CREATE TABLE IF NOT EXISTS `hermano_cuota` (
  `id` VARCHAR(36) PRIMARY KEY,
  `hermano_id` VARCHAR(36) NOT NULL COMMENT 'Referencia a colegiado_data',
  `ingreso_id` VARCHAR(36) NOT NULL COMMENT 'Referencia al ingreso que generó el pago',
  `tipo_cuota` ENUM('ORDINARIA', 'EXTRAORDINARIA') NOT NULL DEFAULT 'ORDINARIA',
  `monto` DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  `fecha_pago` DATE NOT NULL,
  `created_at` DATETIME NOT NULL,
  INDEX `idx_hermano` (`hermano_id`),
  INDEX `idx_ingreso` (`ingreso_id`),
  INDEX `idx_fecha_pago` (`fecha_pago`),
  FOREIGN KEY (`ingreso_id`) REFERENCES `ingreso`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ==============================================
-- Verificar creación de tablas
-- ==============================================
SELECT 
  'Tablas creadas exitosamente' as mensaje,
  COUNT(*) as total_tablas
FROM information_schema.tables 
WHERE table_schema = DATABASE() 
AND table_name IN ('ingreso', 'ingreso_detalle', 'ingreso_detalle_hermano', 'hermano_cuota');
