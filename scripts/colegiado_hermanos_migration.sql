-- =====================================================
-- MIGRACIÓN: SISTEMA DE HERMANOS - TABLAS COLEGIADO_
-- =====================================================
-- Fecha: 2024-01-XX
-- Descripción: Creación de tablas para el sistema de hermanos
-- con nomenclatura colegiado_ y datos iniciales

-- =====================================================
-- 1. TABLA: colegiado_categorias
-- =====================================================
CREATE TABLE colegiado_categorias (
    id CHAR(36) PRIMARY KEY DEFAULT (UUID()),
    nombre VARCHAR(100) NOT NULL,              -- 'aspirantes', 'hermanos activos', 'cuadrillas cargadores'
    descripcion VARCHAR(200),
    requiere_pago TINYINT DEFAULT 1,           -- 0 para 'niños/jóvenes'
    es_categoria_base TINYINT DEFAULT 0,       -- 1 para 'aspirantes' (obligatoria)
    es_especializacion TINYINT DEFAULT 0,      -- 1 para cuadrillas
    nivel_jerarquia INT DEFAULT 1,             -- Para ordenamiento
    categoria_padre_id CHAR(36) NULL,          -- FK a categoría padre (si aplica)
    orden_display INT DEFAULT 0,               -- Para ordenar en UI
    activa TINYINT DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (categoria_padre_id) REFERENCES colegiado_categorias(id),
    UNIQUE KEY unique_nombre (nombre),
    INDEX idx_es_categoria_base (es_categoria_base),
    INDEX idx_es_especializacion (es_especializacion),
    INDEX idx_activa (activa)
);

-- =====================================================
-- 2. TABLA: colegiado_cuadrillas
-- =====================================================
CREATE TABLE colegiado_cuadrillas (
    id CHAR(36) PRIMARY KEY DEFAULT (UUID()),
    numero_cuadrilla INT NOT NULL,             -- 1, 2, 3... 37
    nombre VARCHAR(100) NOT NULL,              -- 'Cuadrilla 1', 'Cuadrilla 2'
    descripcion TEXT,
    categoria_id CHAR(36) NOT NULL,            -- FK a colegiado_categorias (cuadrillas cargadores)
    activa TINYINT DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (categoria_id) REFERENCES colegiado_categorias(id),
    UNIQUE KEY unique_numero (numero_cuadrilla),
    INDEX idx_categoria_activa (categoria_id, activa)
);

-- =====================================================
-- 3. TABLA: colegiado_instrumentos
-- =====================================================
CREATE TABLE colegiado_instrumentos (
    id CHAR(36) PRIMARY KEY DEFAULT (UUID()),
    nombre VARCHAR(100) NOT NULL,              -- 'Trombón', 'Flauta', 'Platillos'
    tipo_instrumento ENUM('Metales', 'Maderas', 'Percusión') NOT NULL,
    categoria_id CHAR(36) NOT NULL,            -- FK a colegiado_categorias (cuadrillas banda)
    descripcion VARCHAR(200),
    activo TINYINT DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (categoria_id) REFERENCES colegiado_categorias(id),
    UNIQUE KEY unique_nombre_tipo (nombre, tipo_instrumento),
    INDEX idx_tipo_activo (tipo_instrumento, activo),
    INDEX idx_categoria_activo (categoria_id, activo)
);

-- =====================================================
-- 4. TABLA: colegiado_asignaciones (PRINCIPAL)
-- =====================================================
CREATE TABLE colegiado_asignaciones (
    id CHAR(36) PRIMARY KEY DEFAULT (UUID()),
    colegiado_id CHAR(36) NOT NULL,            -- FK a colegiado_auth.id
    categoria_id CHAR(36) NOT NULL,            -- FK a colegiado_categorias.id
    cuadrilla_id CHAR(36) NULL,                -- FK a colegiado_cuadrillas.id (opcional)
    instrumento_id CHAR(36) NULL,              -- FK a colegiado_instrumentos.id (opcional)
    rol_especifico VARCHAR(100),               -- 'Delegado', 'Capataz', 'Secretario', 'Tesorero'
    fecha_asignacion DATE NOT NULL,
    fecha_fin DATE NULL,                       -- Para historial (NULL = activa)
    activa TINYINT DEFAULT 1,                  -- 1=activa, 0=histórica
    observaciones TEXT,                        -- Motivo del cambio/asignación
    asignado_por CHAR(36) NULL,                -- FK a colegiado_auth.id (quien asignó)
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (colegiado_id) REFERENCES colegiado_auth(id) ON DELETE CASCADE,
    FOREIGN KEY (categoria_id) REFERENCES colegiado_categorias(id),
    FOREIGN KEY (cuadrilla_id) REFERENCES colegiado_cuadrillas(id),
    FOREIGN KEY (instrumento_id) REFERENCES colegiado_instrumentos(id),
    FOREIGN KEY (asignado_por) REFERENCES colegiado_auth(id),
    INDEX idx_colegiado_activa (colegiado_id, activa),
    INDEX idx_categoria_activa (categoria_id, activa),
    INDEX idx_fecha_asignacion (fecha_asignacion),
    INDEX idx_cuadrilla_activa (cuadrilla_id, activa),
    INDEX idx_instrumento_activo (instrumento_id, activa)
);

-- =====================================================
-- 5. TABLA: colegiado_reglas_categoria (OPCIONAL)
-- =====================================================
CREATE TABLE colegiado_reglas_categoria (
    id CHAR(36) PRIMARY KEY DEFAULT (UUID()),
    categoria_id CHAR(36) NOT NULL,            -- FK a colegiado_categorias.id
    edad_minima INT NULL,                      -- Edad mínima requerida
    tiempo_minimo_meses INT NULL,              -- Tiempo mínimo en categoría anterior
    requiere_aprobacion TINYINT DEFAULT 1,     -- Si requiere aprobación manual
    maximo_asignaciones INT NULL,              -- Máximo de hermanos en esta categoría
    activa TINYINT DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (categoria_id) REFERENCES colegiado_categorias(id),
    INDEX idx_categoria_activa (categoria_id, activa)
);
