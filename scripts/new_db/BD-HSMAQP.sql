-- ============================================================
-- SISTEMA ADMINISTRATIVO WEB - HERMANDAD DEL SEÑOR DE LOS MILAGROS
-- ============================================================

-- ==============================
-- TABLAS DE PERSONAS Y PADRÓN
-- ==============================

CREATE TABLE Personas (
    id_persona INT AUTO_INCREMENT PRIMARY KEY,
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    dni VARCHAR(20) UNIQUE,
    direccion VARCHAR(200),
    telefono VARCHAR(20),
    email VARCHAR(100)
);

CREATE TABLE CategoriasHermano (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(200)
);

CREATE TABLE Hermanos (
    id_hermano INT AUTO_INCREMENT PRIMARY KEY,
    id_persona INT NOT NULL,
    id_categoria INT,
    fecha_ingreso DATE,
    FOREIGN KEY (id_persona) REFERENCES Personas(id_persona),
    FOREIGN KEY (id_categoria) REFERENCES CategoriasHermano(id_categoria)
);

CREATE TABLE RolesHermandad (
    id_rol_hermandad INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(200)
);

CREATE TABLE HermanoRoles (
    id_hermano INT NOT NULL,
    id_rol_hermandad INT NOT NULL,
    PRIMARY KEY (id_hermano, id_rol_hermandad),
    FOREIGN KEY (id_hermano) REFERENCES Hermanos(id_hermano),
    FOREIGN KEY (id_rol_hermandad) REFERENCES RolesHermandad(id_rol_hermandad)
);

CREATE TABLE PadronGeneral (
    id_padron INT AUTO_INCREMENT PRIMARY KEY,
    id_persona INT NOT NULL,
    fecha_ingreso DATE,
    estado VARCHAR(50),
    FOREIGN KEY (id_persona) REFERENCES Personas(id_persona)
);

CREATE TABLE FormularioPadron (
    id_formulario INT AUTO_INCREMENT PRIMARY KEY,
    id_padron INT NOT NULL,
    fecha DATE NOT NULL,
    observaciones TEXT,
    FOREIGN KEY (id_padron) REFERENCES PadronGeneral(id_padron)
);

CREATE TABLE HistorialPadron (
    id_historial INT AUTO_INCREMENT PRIMARY KEY,
    id_padron INT NOT NULL,
    fecha DATE NOT NULL,
    detalle TEXT,
    FOREIGN KEY (id_padron) REFERENCES PadronGeneral(id_padron)
);

-- ==============================
-- TABLAS DE TESORERÍA
-- ==============================

CREATE TABLE OrigenIngreso (
    id_origen INT AUTO_INCREMENT PRIMARY KEY,
    descripcion VARCHAR(100) NOT NULL
);

CREATE TABLE TiposIngreso (
    id_tipo_ingreso INT AUTO_INCREMENT PRIMARY KEY,
    descripcion VARCHAR(100) NOT NULL
);

CREATE TABLE ConceptosIngreso (
    id_concepto_ingreso INT AUTO_INCREMENT PRIMARY KEY,
    descripcion VARCHAR(150) NOT NULL
);

CREATE TABLE CuentaContables (
    id_cuenta INT AUTO_INCREMENT PRIMARY KEY,
    codigo VARCHAR(50) UNIQUE NOT NULL,
    descripcion VARCHAR(200) NOT NULL
);

CREATE TABLE Ingresos (
    id_ingreso INT AUTO_INCREMENT PRIMARY KEY,
    id_origen INT NOT NULL,
    id_tipo_ingreso INT NOT NULL,
    id_concepto_ingreso INT NOT NULL,
    id_cuenta INT NOT NULL,
    categoria ENUM('Ofrenda Ordinaria','Ofrenda Extraordinaria','Donación','Inversión','Otro'),
    monto DECIMAL(12,2) NOT NULL,
    fecha DATE NOT NULL,
    FOREIGN KEY (id_origen) REFERENCES OrigenIngreso(id_origen),
    FOREIGN KEY (id_tipo_ingreso) REFERENCES TiposIngreso(id_tipo_ingreso),
    FOREIGN KEY (id_concepto_ingreso) REFERENCES ConceptosIngreso(id_concepto_ingreso),
    FOREIGN KEY (id_cuenta) REFERENCES CuentaContables(id_cuenta)
);

CREATE TABLE ComprobantesIngreso (
    id_comprobante_ingreso INT AUTO_INCREMENT PRIMARY KEY,
    id_ingreso INT NOT NULL,
    numero_comprobante VARCHAR(50) UNIQUE,
    fecha DATE,
    FOREIGN KEY (id_ingreso) REFERENCES Ingresos(id_ingreso)
);

CREATE TABLE TiposGasto (
    id_tipo_gasto INT AUTO_INCREMENT PRIMARY KEY,
    descripcion VARCHAR(100) NOT NULL
);

CREATE TABLE ConceptosGasto (
    id_concepto_gasto INT AUTO_INCREMENT PRIMARY KEY,
    descripcion VARCHAR(150) NOT NULL
);

CREATE TABLE Egresos (
    id_egreso INT AUTO_INCREMENT PRIMARY KEY,
    id_tipo_gasto INT NOT NULL,
    id_concepto_gasto INT NOT NULL,
    categoria ENUM('Corriente','Capital','Extraordinario','Capacitación','Comunicación','Festividad'),
    monto DECIMAL(12,2) NOT NULL,
    fecha DATE NOT NULL,
    FOREIGN KEY (id_tipo_gasto) REFERENCES TiposGasto(id_tipo_gasto),
    FOREIGN KEY (id_concepto_gasto) REFERENCES ConceptosGasto(id_concepto_gasto)
);

CREATE TABLE ComprobantesEgreso (
    id_comprobante_egreso INT AUTO_INCREMENT PRIMARY KEY,
    id_egreso INT NOT NULL,
    numero_comprobante VARCHAR(50) UNIQUE,
    fecha DATE,
    FOREIGN KEY (id_egreso) REFERENCES Egresos(id_egreso)
);

-- HISTORIALES TESORERÍA
CREATE TABLE HistorialIngresos (
    id_historial_ingreso INT AUTO_INCREMENT PRIMARY KEY,
    id_ingreso INT NOT NULL,
    accion VARCHAR(100) NOT NULL,
    usuario_responsable INT NOT NULL,
    fecha DATETIME DEFAULT CURRENT_TIMESTAMP,
    detalle TEXT,
    FOREIGN KEY (id_ingreso) REFERENCES Ingresos(id_ingreso),
    FOREIGN KEY (usuario_responsable) REFERENCES Personas(id_persona)
);

CREATE TABLE HistorialEgresos (
    id_historial_egreso INT AUTO_INCREMENT PRIMARY KEY,
    id_egreso INT NOT NULL,
    accion VARCHAR(100) NOT NULL,
    usuario_responsable INT NOT NULL,
    fecha DATETIME DEFAULT CURRENT_TIMESTAMP,
    detalle TEXT,
    FOREIGN KEY (id_egreso) REFERENCES Egresos(id_egreso),
    FOREIGN KEY (usuario_responsable) REFERENCES Personas(id_persona)
);

-- ==============================
-- TABLAS DE INVENTARIO
-- ==============================

CREATE TABLE Inventarios (
    id_inventario INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    tipo ENUM('Bien Patrimonial','Producto Tienda') NOT NULL,
    descripcion TEXT,
    cantidad INT DEFAULT 0,
    valor DECIMAL(12,2),
    ubicacion VARCHAR(150),
    estado ENUM('Activo','Dado de Baja','En Reparación') DEFAULT 'Activo',
    fecha_registro DATE NOT NULL
);

CREATE TABLE MovimientosInventario (
    id_movimiento INT AUTO_INCREMENT PRIMARY KEY,
    id_inventario INT NOT NULL,
    tipo_movimiento ENUM('Ingreso','Egreso','Traslado','Ajuste') NOT NULL,
    cantidad INT NOT NULL,
    fecha DATE NOT NULL,
    observaciones TEXT,
    FOREIGN KEY (id_inventario) REFERENCES Inventarios(id_inventario)
);

CREATE TABLE HistorialInventario (
    id_historial INT AUTO_INCREMENT PRIMARY KEY,
    id_inventario INT NOT NULL,
    accion VARCHAR(100) NOT NULL,
    usuario_responsable INT NOT NULL,
    fecha DATETIME DEFAULT CURRENT_TIMESTAMP,
    detalle TEXT,
    FOREIGN KEY (id_inventario) REFERENCES Inventarios(id_inventario),
    FOREIGN KEY (usuario_responsable) REFERENCES Personas(id_persona)
);

-- ==============================
-- TABLAS DE CORRESPONDENCIA Y TRÁMITES
-- ==============================

CREATE TABLE DocumentosRecibidos (
    id_doc_recibido INT AUTO_INCREMENT PRIMARY KEY,
    nro_documento VARCHAR(50),
    fecha DATE NOT NULL,
    remitente VARCHAR(150) NOT NULL,
    asunto VARCHAR(200),
    tipo ENUM('Oficial','Administrativa','Legal','Financiera','Pastoral','Formativa','Logística') NOT NULL,
    archivo_url VARCHAR(250),
    estado ENUM('Pendiente','Atendido') DEFAULT 'Pendiente'
);

CREATE TABLE DocumentosEmitidos (
    id_doc_emitido INT AUTO_INCREMENT PRIMARY KEY,
    nro_documento VARCHAR(50),
    fecha DATE NOT NULL,
    destinatario VARCHAR(150) NOT NULL,
    asunto VARCHAR(200),
    tipo ENUM('Oficial','Administrativa','Legal','Financiera','Pastoral','Formativa','Logística') NOT NULL,
    archivo_url VARCHAR(250)
);

CREATE TABLE Requerimientos (
    id_requerimiento INT AUTO_INCREMENT PRIMARY KEY,
    solicitante INT NOT NULL,
    descripcion TEXT NOT NULL,
    fecha DATE NOT NULL,
    estado ENUM('Pendiente','En Proceso','Aprobado','Rechazado') DEFAULT 'Pendiente',
    FOREIGN KEY (solicitante) REFERENCES Personas(id_persona)
);


-- ==============================
-- TABLAS DE FISCALIZACIÓN
-- ==============================

CREATE TABLE Incidencias (
    id_incidencia INT AUTO_INCREMENT PRIMARY KEY,
    id_hermano INT NOT NULL,
    fecha DATE NOT NULL,
    descripcion TEXT,
    FOREIGN KEY (id_hermano) REFERENCES Hermanos(id_hermano)
);

CREATE TABLE Amonestaciones (
    id_amonestacion INT AUTO_INCREMENT PRIMARY KEY,
    id_hermano INT NOT NULL,
    fecha DATE NOT NULL,
    motivo TEXT,
    FOREIGN KEY (id_hermano) REFERENCES Hermanos(id_hermano)
);

CREATE TABLE Sanciones (
    id_sancion INT AUTO_INCREMENT PRIMARY KEY,
    id_hermano INT NOT NULL,
    fecha DATE NOT NULL,
    tipo ENUM('Suspensión','Expulsión','Multa') NOT NULL,
    motivo TEXT,
    FOREIGN KEY (id_hermano) REFERENCES Hermanos(id_hermano)
);

CREATE TABLE Auditorias (
    id_auditoria INT AUTO_INCREMENT PRIMARY KEY,
    fecha DATE NOT NULL,
    responsable INT NOT NULL,
    descripcion TEXT,
    resultado TEXT,
    FOREIGN KEY (responsable) REFERENCES Personas(id_persona)
);

-- ==============================
-- TABLAS DE USUARIOS Y ROLES DEL SISTEMA
-- ==============================

CREATE TABLE TiposUsuario (
    id_tipo_usuario INT AUTO_INCREMENT PRIMARY KEY,
    descripcion VARCHAR(100) NOT NULL
);

CREATE TABLE Usuarios (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    id_tipo_usuario INT NOT NULL,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL,
    activo BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (id_tipo_usuario) REFERENCES TiposUsuario(id_tipo_usuario)
);

CREATE TABLE RolesSistema (
    id_rol INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

CREATE TABLE UsuarioRoles (
    id_usuario INT NOT NULL,
    id_rol INT NOT NULL,
    PRIMARY KEY (id_usuario, id_rol),
    FOREIGN KEY (id_usuario) REFERENCES Usuarios(id_usuario),
    FOREIGN KEY (id_rol) REFERENCES RolesSistema(id_rol)
);

CREATE TABLE PermisosSistema (
    id_permiso INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(200)
);

CREATE TABLE RolesPermisos (
    id_rol INT NOT NULL,
    id_permiso INT NOT NULL,
    PRIMARY KEY (id_rol, id_permiso),
    FOREIGN KEY (id_rol) REFERENCES RolesSistema(id_rol),
    FOREIGN KEY (id_permiso) REFERENCES PermisosSistema(id_permiso)
);

CREATE TABLE Modulos (
    id_modulo INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(200)
);

CREATE TABLE UsuarioModulos (
    id_usuario INT NOT NULL,
    id_modulo INT NOT NULL,
    nivel_acceso ENUM('Lectura','Escritura','Administrador') NOT NULL,
    PRIMARY KEY (id_usuario, id_modulo),
    FOREIGN KEY (id_usuario) REFERENCES Usuarios(id_usuario),
    FOREIGN KEY (id_modulo) REFERENCES Modulos(id_modulo)
);

-- ==============================
-- TABLAS DE EVENTOS Y ASISTENCIA
-- ==============================

CREATE TABLE TiposEvento (
    id_tipo_evento INT AUTO_INCREMENT PRIMARY KEY,
    descripcion VARCHAR(100) NOT NULL
);

CREATE TABLE Eventos (
    id_evento INT AUTO_INCREMENT PRIMARY KEY,
    id_tipo_evento INT NOT NULL,
    nombre VARCHAR(150) NOT NULL,
    descripcion TEXT,
    fecha DATE NOT NULL,
    lugar VARCHAR(150),
    organizado_por VARCHAR(150),
    FOREIGN KEY (id_tipo_evento) REFERENCES TiposEvento(id_tipo_evento)
);

CREATE TABLE RegistroAsistencias (
    id_registro INT AUTO_INCREMENT PRIMARY KEY,
    id_evento INT NOT NULL,
    id_hermano INT NOT NULL,
    asistencia BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (id_evento) REFERENCES Eventos(id_evento),
    FOREIGN KEY (id_hermano) REFERENCES Hermanos(id_hermano)
);

CREATE TABLE Justificaciones (
    id_justificacion INT AUTO_INCREMENT PRIMARY KEY,
    id_registro INT NOT NULL,
    motivo TEXT NOT NULL,
    FOREIGN KEY (id_registro) REFERENCES RegistroAsistencias(id_registro)
);

CREATE TABLE HistorialAsistencia (
    id_historial_asistencia INT AUTO_INCREMENT PRIMARY KEY,
    id_registro INT NOT NULL,
    accion VARCHAR(100) NOT NULL,
    usuario_responsable INT NOT NULL,
    fecha DATETIME DEFAULT CURRENT_TIMESTAMP,
    detalle TEXT,
    FOREIGN KEY (id_registro) REFERENCES RegistroAsistencias(id_registro),
    FOREIGN KEY (usuario_responsable) REFERENCES Usuarios(id_usuario)
);

-- ==============================
-- TABLAS DE REPORTES
-- ==============================

CREATE TABLE ReportesGuardados (
    id_reporte INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    descripcion TEXT,
    query_sql TEXT NOT NULL,
    usuario_creador INT NOT NULL,
    fecha_creacion DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (usuario_creador) REFERENCES Usuarios(id_usuario)
);
