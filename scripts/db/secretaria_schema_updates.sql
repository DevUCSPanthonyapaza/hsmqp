-- ============================================================================
-- SCRIPT DE ACTUALIZACIÓN PARA MÓDULO DE SECRETARÍA
-- Fecha: 26 de octubre de 2025
-- Propósito: Crear tablas faltantes y modificar existentes para módulo secretaría
-- ============================================================================

USE hsmaqp;

-- ============================================================================
-- 1. TABLA: secretaria_campos_personalizados
-- Propósito: Gestionar campos personalizados reutilizables en documentos
-- ============================================================================

CREATE TABLE IF NOT EXISTS secretaria_campos_personalizados (
    id CHAR(36) PRIMARY KEY DEFAULT (UUID()),
    codigo VARCHAR(50) NOT NULL UNIQUE COMMENT 'Código único del campo (ej: nombre_completo)',
    nombre VARCHAR(100) NOT NULL COMMENT 'Nombre interno del campo',
    label VARCHAR(100) NOT NULL COMMENT 'Etiqueta visible para el usuario',
    tipo ENUM(
        'text', 
        'number', 
        'currency', 
        'date', 
        'datetime', 
        'select', 
        'textarea', 
        'email', 
        'phone', 
        'file'
    ) NOT NULL DEFAULT 'text',
    requerido TINYINT(1) DEFAULT 0 COMMENT '1 = campo obligatorio',
    opciones JSON NULL COMMENT 'Array de opciones para campos tipo select: ["opcion1", "opcion2"]',
    validacion JSON NULL COMMENT 'Reglas de validación: {"minLength": 5, "maxLength": 100, "pattern": "regex"}',
    valor_default VARCHAR(255) NULL COMMENT 'Valor por defecto del campo',
    placeholder VARCHAR(255) NULL COMMENT 'Texto de ayuda en el input',
    descripcion TEXT NULL COMMENT 'Descripción del propósito del campo',
    orden_display INT DEFAULT 0 COMMENT 'Orden de visualización',
    activo TINYINT(1) DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_codigo (codigo),
    INDEX idx_activo (activo),
    INDEX idx_tipo (tipo)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Definición de campos personalizados reutilizables';

-- ============================================================================
-- 2. TABLA: secretaria_campos_documentos
-- Propósito: Relación muchos a muchos entre campos y tipos de documento
-- ============================================================================

CREATE TABLE IF NOT EXISTS secretaria_campos_documentos (
    id CHAR(36) PRIMARY KEY DEFAULT (UUID()),
    campo_id CHAR(36) NOT NULL,
    documento_tipo_id CHAR(36) NOT NULL,
    requerido_override TINYINT(1) NULL COMMENT 'Sobrescribe el requerido del campo base (NULL = usa el del campo)',
    orden INT DEFAULT 0 COMMENT 'Orden de visualización en el documento',
    seccion VARCHAR(100) NULL COMMENT 'Agrupación visual: "Datos Personales", "Información Laboral", etc.',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (campo_id) REFERENCES secretaria_campos_personalizados(id) ON DELETE CASCADE,
    FOREIGN KEY (documento_tipo_id) REFERENCES secretaria_documentos_tipos(id) ON DELETE CASCADE,
    
    UNIQUE KEY uk_campo_documento (campo_id, documento_tipo_id),
    INDEX idx_documento_tipo (documento_tipo_id),
    INDEX idx_campo (campo_id),
    INDEX idx_orden (orden)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
COMMENT='Asignación de campos personalizados a tipos de documento';

-- ============================================================================
-- 3. TABLA: secretaria_flujos_aprobadores
-- Propósito: Definir roles que deben aprobar cada tipo de flujo
-- ============================================================================

CREATE TABLE IF NOT EXISTS secretaria_flujos_aprobadores (
    id CHAR(36) PRIMARY KEY DEFAULT (UUID()),
    flujo_tipo_id CHAR(36) NOT NULL,
    rol_id CHAR(36) NOT NULL,
    rol_nombre VARCHAR(100) NOT NULL COMMENT 'Nombre del rol para denormalización',
    orden INT NOT NULL COMMENT 'Orden de aprobación (1, 2, 3...)',
    requerido TINYINT(1) DEFAULT 1 COMMENT '1 = aprobación obligatoria',
    puede_delegar TINYINT(1) DEFAULT 0 COMMENT '1 = puede delegar a otro usuario con el mismo rol',
    dias_maximo INT NULL COMMENT 'Días máximos para aprobar',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    FOREIGN KEY (flujo_tipo_id) REFERENCES secretaria_flujos_tipos(id) ON DELETE CASCADE,
    FOREIGN KEY (rol_id) REFERENCES roles(id) ON DELETE CASCADE,
    
    UNIQUE KEY uk_flujo_rol_orden (flujo_tipo_id, rol_id, orden),
    INDEX idx_flujo_tipo (flujo_tipo_id),
    INDEX idx_rol (rol_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
COMMENT='Roles aprobadores por tipo de flujo';

-- ============================================================================
-- 4. TABLA: secretaria_documentos_tipos_anexos
-- Propósito: Definir anexos requeridos por tipo de documento
-- ============================================================================

CREATE TABLE IF NOT EXISTS secretaria_documentos_tipos_anexos (
    id CHAR(36) PRIMARY KEY DEFAULT (UUID()),
    documento_tipo_id CHAR(36) NOT NULL,
    codigo VARCHAR(50) NOT NULL COMMENT 'Código único del anexo (ej: dni_frontal)',
    nombre VARCHAR(100) NOT NULL COMMENT 'Nombre del anexo',
    descripcion TEXT NULL COMMENT 'Descripción del anexo requerido',
    obligatorio TINYINT(1) DEFAULT 1 COMMENT '1 = anexo obligatorio',
    tipo_archivo VARCHAR(100) NULL COMMENT 'Extensiones permitidas separadas por coma: pdf,jpg,png,docx',
    tamano_maximo INT NULL COMMENT 'Tamaño máximo en KB',
    orden INT DEFAULT 0 COMMENT 'Orden de visualización',
    validar_contenido TINYINT(1) DEFAULT 0 COMMENT '1 = aplicar validación de contenido (OCR, etc)',
    activo TINYINT(1) DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    FOREIGN KEY (documento_tipo_id) REFERENCES secretaria_documentos_tipos(id) ON DELETE CASCADE,
    
    UNIQUE KEY uk_documento_codigo (documento_tipo_id, codigo),
    INDEX idx_documento_tipo (documento_tipo_id),
    INDEX idx_obligatorio (obligatorio),
    INDEX idx_activo (activo)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
COMMENT='Anexos requeridos por tipo de documento';

-- ============================================================================
-- 5. TABLA: configuracion_sistema_secretaria
-- Propósito: Configuraciones específicas del módulo de secretaría
-- ============================================================================

CREATE TABLE IF NOT EXISTS configuracion_sistema_secretaria (
    id CHAR(36) PRIMARY KEY DEFAULT (UUID()),
    clave VARCHAR(100) NOT NULL UNIQUE COMMENT 'Clave de configuración (ej: notifications.email)',
    valor TEXT NULL COMMENT 'Valor de la configuración',
    tipo_dato ENUM('boolean', 'integer', 'string', 'json', 'decimal', 'date') DEFAULT 'string',
    descripcion TEXT NULL COMMENT 'Descripción de para qué sirve esta configuración',
    categoria VARCHAR(50) NOT NULL COMMENT 'Categoría: notifications, timeLimits, reports, security, etc.',
    es_editable TINYINT(1) DEFAULT 1 COMMENT '1 = puede ser modificado desde la interfaz',
    es_critico TINYINT(1) DEFAULT 0 COMMENT '1 = requiere confirmación para cambiar',
    orden_display INT DEFAULT 0,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    updated_by CHAR(36) NULL COMMENT 'Usuario que realizó el último cambio',
    
    FOREIGN KEY (updated_by) REFERENCES users(id) ON DELETE SET NULL,
    
    INDEX idx_categoria (categoria),
    INDEX idx_clave (clave),
    INDEX idx_es_editable (es_editable)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
COMMENT='Configuraciones del sistema de secretaría';

-- ============================================================================
-- 6. MODIFICACIONES A TABLA EXISTENTE: secretaria_documentos_tipos
-- Agregar columnas faltantes
-- ============================================================================

-- Agregar columna icono
ALTER TABLE secretaria_documentos_tipos 
ADD COLUMN IF NOT EXISTS icono VARCHAR(10) NULL COMMENT 'Emoji o clase de icono' 
AFTER nombre;

-- Agregar columna flujo_tipo_id para relacionar documentos con flujos
ALTER TABLE secretaria_documentos_tipos 
ADD COLUMN IF NOT EXISTS flujo_tipo_id CHAR(36) NULL 
COMMENT 'Tipo de flujo asociado a este documento'
AFTER codigo;

-- Agregar foreign key (verificar si ya existe antes)
SET @fk_exists = (
    SELECT COUNT(*) 
    FROM information_schema.TABLE_CONSTRAINTS 
    WHERE CONSTRAINT_SCHEMA = DATABASE() 
    AND TABLE_NAME = 'secretaria_documentos_tipos' 
    AND CONSTRAINT_NAME = 'fk_doc_tipo_flujo'
);

-- Crear FK solo si no existe
SET @sql = IF(
    @fk_exists = 0,
    'ALTER TABLE secretaria_documentos_tipos 
     ADD CONSTRAINT fk_doc_tipo_flujo 
     FOREIGN KEY (flujo_tipo_id) REFERENCES secretaria_flujos_tipos(id) ON DELETE SET NULL',
    'SELECT "FK fk_doc_tipo_flujo ya existe" AS message'
);

PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- Agregar índices si no existen
CREATE INDEX IF NOT EXISTS idx_flujo_tipo 
ON secretaria_documentos_tipos(flujo_tipo_id);

-- ============================================================================
-- 7. DATOS INICIALES: Configuración por defecto
-- ============================================================================

-- Configuraciones de Notificaciones
INSERT IGNORE INTO configuracion_sistema_secretaria 
(id, clave, valor, tipo_dato, descripcion, categoria, es_editable, orden_display) 
VALUES
(UUID(), 'notifications.email', 'true', 'boolean', 'Enviar notificaciones por correo electrónico', 'notifications', 1, 1),
(UUID(), 'notifications.reminders', 'true', 'boolean', 'Enviar recordatorios de tareas pendientes', 'notifications', 1, 2),
(UUID(), 'notifications.delays', 'true', 'boolean', 'Notificar sobre procesos atrasados', 'notifications', 1, 3),
(UUID(), 'notifications.approval_requests', 'true', 'boolean', 'Notificar solicitudes de aprobación', 'notifications', 1, 4);

-- Configuraciones de Límites de Tiempo
INSERT IGNORE INTO configuracion_sistema_secretaria 
(id, clave, valor, tipo_dato, descripcion, categoria, es_editable, orden_display) 
VALUES
(UUID(), 'timeLimits.maxStepTime', '7', 'integer', 'Tiempo máximo por paso en días', 'timeLimits', 1, 1),
(UUID(), 'timeLimits.reminderBeforeDue', '2', 'integer', 'Días antes del vencimiento para enviar recordatorio', 'timeLimits', 1, 2),
(UUID(), 'timeLimits.criticalThreshold', '1', 'integer', 'Días antes del vencimiento considerado crítico', 'timeLimits', 1, 3);

-- Configuraciones de Reportes
INSERT IGNORE INTO configuracion_sistema_secretaria 
(id, clave, valor, tipo_dato, descripcion, categoria, es_editable, orden_display) 
VALUES
(UUID(), 'reports.autoGenerate', 'true', 'boolean', 'Generar reportes automáticamente', 'reports', 1, 1),
(UUID(), 'reports.frequency', 'semanal', 'string', 'Frecuencia de generación: diario, semanal, mensual', 'reports', 1, 2),
(UUID(), 'reports.schedule', '09:00', 'string', 'Hora de generación de reportes', 'reports', 1, 3),
(UUID(), 'reports.recipients', '[]', 'json', 'Lista de emails para envío de reportes', 'reports', 1, 4);

-- Configuraciones de Seguridad
INSERT IGNORE INTO configuracion_sistema_secretaria 
(id, clave, valor, tipo_dato, descripcion, categoria, es_editable, es_critico, orden_display) 
VALUES
(UUID(), 'security.requireSignature', 'true', 'boolean', 'Requerir firma digital en documentos', 'security', 1, 1, 1),
(UUID(), 'security.maxFileSize', '10240', 'integer', 'Tamaño máximo de archivo en KB', 'security', 1, 0, 2),
(UUID(), 'security.allowedFileTypes', '["pdf","jpg","jpeg","png","docx","xlsx"]', 'json', 'Tipos de archivo permitidos', 'security', 1, 0, 3);

-- ============================================================================
-- 8. DATOS INICIALES: Campos personalizados básicos
-- ============================================================================

INSERT IGNORE INTO secretaria_campos_personalizados 
(id, codigo, nombre, label, tipo, requerido, orden_display, descripcion) 
VALUES
-- Campos de información personal
(UUID(), 'nombre_completo', 'nombre_completo', 'Nombre Completo', 'text', 1, 1, 'Nombre completo del solicitante'),
(UUID(), 'dni', 'dni', 'DNI', 'number', 1, 2, 'Documento Nacional de Identidad'),
(UUID(), 'fecha_nacimiento', 'fecha_nacimiento', 'Fecha de Nacimiento', 'date', 1, 3, 'Fecha de nacimiento del solicitante'),
(UUID(), 'direccion', 'direccion', 'Dirección', 'textarea', 0, 4, 'Dirección de residencia'),
(UUID(), 'telefono', 'telefono', 'Teléfono', 'phone', 1, 5, 'Número de teléfono de contacto'),
(UUID(), 'email', 'email', 'Email', 'email', 1, 6, 'Correo electrónico'),

-- Campos para compras
(UUID(), 'descripcion_producto', 'descripcion', 'Descripción', 'textarea', 1, 10, 'Descripción del producto o servicio'),
(UUID(), 'justificacion', 'justificacion', 'Justificación', 'textarea', 1, 11, 'Justificación de la compra'),
(UUID(), 'presupuesto_estimado', 'presupuesto', 'Presupuesto Estimado', 'currency', 1, 12, 'Monto estimado de la compra'),
(UUID(), 'urgencia', 'urgencia', 'Nivel de Urgencia', 'select', 1, 13, 'Nivel de prioridad de la compra'),

-- Campos para eventos
(UUID(), 'nombre_evento', 'eventName', 'Nombre del Evento', 'text', 1, 20, 'Nombre del evento o actividad'),
(UUID(), 'fecha_evento', 'eventDate', 'Fecha del Evento', 'date', 1, 21, 'Fecha programada del evento'),
(UUID(), 'lugar_evento', 'lugar', 'Lugar', 'text', 1, 22, 'Lugar donde se realizará el evento'),
(UUID(), 'numero_asistentes', 'asistentes', 'Número de Asistentes', 'number', 0, 23, 'Cantidad estimada de asistentes'),

-- Campos para cuotas
(UUID(), 'periodo', 'periodo', 'Período', 'text', 1, 30, 'Período de la cuota'),
(UUID(), 'monto_cuota', 'monto', 'Monto', 'currency', 1, 31, 'Monto de la cuota');

-- Actualizar opciones para campo de urgencia
UPDATE secretaria_campos_personalizados 
SET opciones = '["Baja", "Media", "Alta", "Urgente"]'
WHERE codigo = 'urgencia';

-- ============================================================================
-- 9. ÍNDICES ADICIONALES PARA OPTIMIZACIÓN
-- ============================================================================

-- Índices en secretaria_documentos para consultas frecuentes
CREATE INDEX IF NOT EXISTS idx_estado_prioridad 
ON secretaria_documentos(estado, prioridad);

CREATE INDEX IF NOT EXISTS idx_fecha_requerida 
ON secretaria_documentos(fecha_requerida);

CREATE INDEX IF NOT EXISTS idx_solicitante 
ON secretaria_documentos(solicitante_id);

CREATE INDEX IF NOT EXISTS idx_responsable_actual 
ON secretaria_documentos(responsable_actual_id);

-- Índices en secretaria_documentos_historial
CREATE INDEX IF NOT EXISTS idx_documento_fecha 
ON secretaria_documentos_historial(documento_id, created_at DESC);

-- Índices en secretaria_documentos_adjuntos
CREATE INDEX IF NOT EXISTS idx_documento_adjuntos 
ON secretaria_documentos_adjuntos(documento_id);

-- ============================================================================
-- 10. VISTAS ÚTILES PARA REPORTES
-- ============================================================================

-- Vista: Resumen de documentos por estado
CREATE OR REPLACE VIEW v_secretaria_documentos_resumen AS
SELECT 
    DATE(d.created_at) as fecha,
    d.estado,
    d.prioridad,
    ft.nombre as tipo_flujo,
    COUNT(*) as cantidad,
    AVG(d.progreso_porcentaje) as progreso_promedio,
    COUNT(CASE WHEN d.fecha_requerida < CURRENT_DATE AND d.estado != 'completado' THEN 1 END) as atrasados
FROM secretaria_documentos d
LEFT JOIN secretaria_flujos_tipos ft ON d.flujo_tipo_id = ft.id
GROUP BY DATE(d.created_at), d.estado, d.prioridad, ft.nombre;

-- Vista: Documentos pendientes de aprobación
CREATE OR REPLACE VIEW v_secretaria_pendientes_aprobacion AS
SELECT 
    d.id,
    d.codigo,
    d.titulo,
    d.prioridad,
    d.paso_actual,
    d.fecha_requerida,
    d.solicitante_nombre,
    d.responsable_actual_nombre,
    ft.nombre as tipo_flujo,
    fp.nombre as paso_actual_nombre,
    fp.rol_responsable,
    DATEDIFF(d.fecha_requerida, CURRENT_DATE) as dias_para_vencer
FROM secretaria_documentos d
INNER JOIN secretaria_flujos_tipos ft ON d.flujo_tipo_id = ft.id
INNER JOIN secretaria_flujos_pasos fp ON ft.id = fp.flujo_tipo_id AND fp.orden = d.paso_actual
WHERE d.estado IN ('pendiente', 'en_proceso')
AND d.fecha_completado IS NULL;

-- Vista: Estadísticas de firmas
CREATE OR REPLACE VIEW v_secretaria_firmas_estadisticas AS
SELECT 
    DATE(df.fecha_firma) as fecha,
    df.firmante_cargo as cargo,
    COUNT(*) as total_firmas,
    COUNT(CASE WHEN df.certificado_valido = 1 THEN 1 END) as firmas_validas,
    AVG(TIMESTAMPDIFF(HOUR, d.created_at, df.fecha_firma)) as horas_promedio_firma
FROM secretaria_documentos_firmas df
INNER JOIN secretaria_documentos d ON df.documento_id = d.id
GROUP BY DATE(df.fecha_firma), df.firmante_cargo;

-- ============================================================================
-- 11. TRIGGERS PARA AUDITORÍA Y CONSISTENCIA
-- ============================================================================

DELIMITER //

-- Trigger: Actualizar progreso al cambiar paso actual
CREATE TRIGGER IF NOT EXISTS trg_secretaria_documentos_progreso
BEFORE UPDATE ON secretaria_documentos
FOR EACH ROW
BEGIN
    DECLARE total_pasos INT;
    
    -- Obtener total de pasos del flujo
    SELECT pasos_cantidad INTO total_pasos
    FROM secretaria_flujos_tipos
    WHERE id = NEW.flujo_tipo_id;
    
    -- Calcular progreso
    IF total_pasos > 0 THEN
        SET NEW.progreso_porcentaje = (NEW.paso_actual / total_pasos) * 100;
    END IF;
    
    -- Actualizar fecha de completado si llega al final
    IF NEW.paso_actual >= total_pasos AND OLD.fecha_completado IS NULL THEN
        SET NEW.fecha_completado = CURRENT_TIMESTAMP;
        SET NEW.estado = 'completado';
    END IF;
END//

-- Trigger: Registrar en historial cambios de estado
CREATE TRIGGER IF NOT EXISTS trg_secretaria_documentos_historial
AFTER UPDATE ON secretaria_documentos
FOR EACH ROW
BEGIN
    IF OLD.estado != NEW.estado OR OLD.paso_actual != NEW.paso_actual THEN
        INSERT INTO secretaria_documentos_historial (
            id, documento_id, accion, paso_numero, 
            estado_anterior, estado_nuevo, created_at
        ) VALUES (
            UUID(), NEW.id, 'cambio_estado', NEW.paso_actual,
            OLD.estado, NEW.estado, CURRENT_TIMESTAMP
        );
    END IF;
END//

DELIMITER ;

-- ============================================================================
-- 12. VERIFICACIÓN FINAL
-- ============================================================================

-- Verificar que todas las tablas se crearon correctamente
SELECT 
    TABLE_NAME, 
    TABLE_ROWS,
    CREATE_TIME
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = DATABASE()
AND TABLE_NAME LIKE 'secretaria_%'
OR TABLE_NAME LIKE 'configuracion_sistema_secretaria'
ORDER BY CREATE_TIME DESC;

-- Verificar foreign keys
SELECT 
    TABLE_NAME,
    CONSTRAINT_NAME,
    REFERENCED_TABLE_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = DATABASE()
AND TABLE_NAME LIKE 'secretaria_%'
AND REFERENCED_TABLE_NAME IS NOT NULL;

-- ============================================================================
-- FIN DEL SCRIPT
-- ============================================================================

SELECT 'Script de actualización completado exitosamente' AS resultado;
