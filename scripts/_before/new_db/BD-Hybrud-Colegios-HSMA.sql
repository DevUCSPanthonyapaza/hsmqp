-- ============================================================
-- SISTEMA ADMINISTRATIVO WEB - HERMANDAD DEL SEÑOR DE LOS MILAGROS
-- (Adaptado para compatibilidad con sistema existente gb_sistema)
-- ============================================================

-- Usar la misma base de datos que el sistema existente
USE gb_sistema;

-- ==============================
-- TABLAS DE PERSONAS Y PADRÓN (Adaptadas)
-- ==============================

-- Tabla Personas (mapeada a colegiado_data)
ALTER TABLE colegiado_data 
  ADD COLUMN direccion VARCHAR(200) AFTER distrito_nacimiento,
  ADD COLUMN telefono VARCHAR(20) AFTER celular,
  ADD COLUMN email VARCHAR(100) AFTER telefono,
  ADD COLUMN fecha_ingreso DATE AFTER data_update,
  ADD COLUMN estado VARCHAR(50) AFTER fecha_ingreso;

-- Tabla CategoriasHermano (nueva tabla)
CREATE TABLE CategoriasHermano (
    id CHAR(36) PRIMARY KEY DEFAULT (UUID()),
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(200),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Tabla Hermanos (mapeada a colegiado_auth con extensión)
ALTER TABLE colegiado_auth 
  ADD COLUMN id_categoria CHAR(36) AFTER role_id,
  ADD COLUMN fecha_ingreso DATE AFTER email_verified,
  ADD CONSTRAINT fk_colegiado_categoria FOREIGN KEY (id_categoria) REFERENCES CategoriasHermano(id);

-- Tabla RolesHermandad (mapeada a roles con extensión)
ALTER TABLE roles 
  ADD COLUMN descripcion VARCHAR(200) AFTER name;

-- Tabla HermanoRoles (nueva tabla para relación muchos a muchos)
CREATE TABLE HermanoRoles (
    id_hermano CHAR(36) NOT NULL,
    id_rol_hermandad CHAR(36) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id_hermano, id_rol_hermandad),
    FOREIGN KEY (id_hermano) REFERENCES colegiado_auth(id),
    FOREIGN KEY (id_rol_hermandad) REFERENCES roles(id)
);

-- Tabla PadronGeneral (mapeada a colegiado_estado con extensión)
ALTER TABLE colegiado_estado 
  ADD COLUMN observaciones TEXT AFTER fallecido;

-- ==============================
-- TABLAS DE TESORERÍA (Adaptadas)
-- ==============================

-- Tabla OrigenIngreso (nueva)
CREATE TABLE OrigenIngreso (
    id CHAR(36) PRIMARY KEY DEFAULT (UUID()),
    descripcion VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabla TiposIngreso (mapeada a conceptos con filtro)
ALTER TABLE conceptos 
  ADD COLUMN tipo_ingreso ENUM('Ofrenda Ordinaria','Ofrenda Extraordinaria','Donación','Inversión','Otro') AFTER tipo;

-- Tabla Ingresos (mapeada a venta con extensión)
ALTER TABLE venta 
  ADD COLUMN id_origen CHAR(36) AFTER idcliente,
  ADD COLUMN id_tipo_ingreso CHAR(36) AFTER id_origen,
  ADD COLUMN id_concepto_ingreso CHAR(36) AFTER id_tipo_ingreso,
  ADD COLUMN id_cuenta CHAR(36) AFTER id_concepto_ingreso,
  ADD CONSTRAINT fk_ingreso_origen FOREIGN KEY (id_origen) REFERENCES OrigenIngreso(id),
  ADD CONSTRAINT fk_ingreso_tipo FOREIGN KEY (id_tipo_ingreso) REFERENCES conceptos(id),
  ADD CONSTRAINT fk_ingreso_concepto FOREIGN KEY (id_concepto_ingreso) REFERENCES conceptos(id);

-- Tabla Egresos (mapeada a egreso con extensión)
ALTER TABLE egreso 
  ADD COLUMN categoria ENUM('Corriente','Capital','Extraordinario','Capacitación','Comunicación','Festividad') AFTER observaciones;

-- ==============================
-- TABLAS DE INVENTARIO (Nuevas con estructura compatible)
-- ==============================

CREATE TABLE Inventarios (
    id CHAR(36) PRIMARY KEY DEFAULT (UUID()),
    nombre VARCHAR(150) NOT NULL,
    tipo ENUM('Bien Patrimonial','Producto Tienda') NOT NULL,
    descripcion TEXT,
    cantidad INT DEFAULT 0,
    valor DECIMAL(12,2),
    ubicacion VARCHAR(150),
    estado ENUM('Activo','Dado de Baja','En Reparación') DEFAULT 'Activo',
    fecha_registro DATE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE MovimientosInventario (
    id CHAR(36) PRIMARY KEY DEFAULT (UUID()),
    id_inventario CHAR(36) NOT NULL,
    tipo_movimiento ENUM('Ingreso','Egreso','Traslado','Ajuste') NOT NULL,
    cantidad INT NOT NULL,
    fecha DATE NOT NULL,
    observaciones TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_inventario) REFERENCES Inventarios(id)
);

-- ==============================
-- TABLAS DE EVENTOS Y ASISTENCIA (Adaptadas)
-- ==============================

CREATE TABLE TiposEvento (
    id CHAR(36) PRIMARY KEY DEFAULT (UUID()),
    descripcion VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Eventos (
    id CHAR(36) PRIMARY KEY DEFAULT (UUID()),
    id_tipo_evento CHAR(36) NOT NULL,
    nombre VARCHAR(150) NOT NULL,
    descripcion TEXT,
    fecha DATE NOT NULL,
    lugar VARCHAR(150),
    organizado_por VARCHAR(150),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_tipo_evento) REFERENCES TiposEvento(id)
);

CREATE TABLE RegistroAsistencias (
    id CHAR(36) PRIMARY KEY DEFAULT (UUID()),
    id_evento CHAR(36) NOT NULL,
    id_hermano CHAR(36) NOT NULL,
    asistencia BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_evento) REFERENCES Eventos(id),
    FOREIGN KEY (id_hermano) REFERENCES colegiado_auth(id)
);

-- ==============================
-- VISTAS PARA COMPATIBILIDAD
-- ==============================

-- Vista para Usuarios (compatibilidad con sistema hermandad)
CREATE VIEW Usuarios AS
SELECT 
    u.id AS id_usuario,
    (SELECT id FROM roles WHERE name = 'Usuario') AS id_tipo_usuario,
    u.username,
    u.password,
    u.active AS activo
FROM users u;

-- Vista para Personas (compatibilidad con sistema hermandad)
CREATE VIEW Personas AS
SELECT 
    cd.colegiado_id AS id_persona,
    cd.nombres,
    cd.apellidos,
    cd.dni,
    cd.direccion,
    cd.telefono,
    cd.email
FROM colegiado_data cd;

-- ==============================
-- DOCUMENTACIÓN DE MApeo de Campos
-- ==============================

/*
DOCUMENTACIÓN DE MApeO:

TABLA HERMANDAD          -> TABLA COLEGIO (gb_sistema)
-----------------------------------------------------
Usuarios                 -> users + roles
Personas                 -> colegiado_data
Hermanos                 -> colegiado_auth + colegiado_data
RolesHermandad           -> roles (extendida)
CategoriasHermano        -> Nueva tabla
PadronGeneral            -> colegiado_estado (extendida)
Ingresos                 -> venta (extendida)
Egresos                  -> egreso (extendida)
Inventarios              -> Nueva tabla
Eventos                  -> Nueva tabla

CAMPO UUID               -> CAMPO AUTO_INCREMENT
-----------------------------------------------------
Todas las nuevas tablas usan UUID para mantener
compatibilidad con la estructura existente

FRONTEND ADAPTACIÓN:
-----------------------------------------------------
El frontend debe usar los nombres de la hermandad pero
mapear internamente a la estructura del colegio
*/