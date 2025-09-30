CREATE TABLE `caja_ventapago` (
  `idcaja` char(36) NOT NULL,
  `idventa` char(36) NOT NULL,
  `fecha_pago` date NOT NULL,
  `montosoles` decimal(10,2) NOT NULL,
  `montodolares` decimal(10,2) NOT NULL,
  `tipo_pago` varchar(45) DEFAULT NULL,
  `referencia` varchar(150) DEFAULT NULL,
  `observaciones` varchar(150) DEFAULT NULL,
  PRIMARY KEY (`idcaja`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci

CREATE TABLE `cliente` (
  `id` char(36) NOT NULL,
  `tipo_cliente` enum('NATURAL','JURIDICO') NOT NULL,
  `tipo_documento` varchar(10) NOT NULL,
  `numero_documento` varchar(20) NOT NULL,
  `nombre_razon_social` varchar(255) NOT NULL,
  `nombre_comercial` varchar(255) DEFAULT NULL,
  `direccion` varchar(255) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `correo` varchar(255) DEFAULT NULL,
  `id_beneficiado` char(36) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci

CREATE TABLE `colegiado_auth` (
  `id` char(36) NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `active` tinyint DEFAULT '1',
  `role_id` char(36) NOT NULL,
  `email_verified` tinyint DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `update_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci

CREATE TABLE `colegiado_colegiacion` (
  `colegiado_id` char(36) NOT NULL,
  `fecha_colegiacion` date NOT NULL,
  `codigo_colegiacion` varchar(20) NOT NULL,
  `fecha_colegiatura_regional` date DEFAULT NULL,
  `codigo_colegiatura_regional` varchar(20) DEFAULT NULL,
  KEY `colegiado_id` (`colegiado_id`),
  CONSTRAINT `colegiado_colegiacion_ibfk_1` FOREIGN KEY (`colegiado_id`) REFERENCES `colegiado_data` (`colegiado_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci

CREATE TABLE `colegiado_data` (
  `colegiado_id` char(36) NOT NULL,
  `pic_user` varchar(255) DEFAULT NULL,
  `dni` varchar(15) DEFAULT NULL,
  `codigo` varchar(20) DEFAULT NULL,
  `nombres` varchar(150) NOT NULL,
  `apellidos` varchar(150) NOT NULL,
  `sexo` enum('M','F','Otro') DEFAULT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  `lugar_nacimiento` varchar(150) DEFAULT NULL,
  `region_nacimiento` varchar(100) DEFAULT NULL,
  `provincia_nacimiento` varchar(100) DEFAULT NULL,
  `distrito_nacimiento` varchar(100) DEFAULT NULL,
  `grupo_sanguineo` enum('A+','A-','B+','B-','AB+','AB-','O+','O-','RH+','RH-') DEFAULT NULL,
  `estado_civil` enum('Soltero','Casado','Viudo','Divorciado','Conviviente') DEFAULT NULL,
  `licencia_conducir` varchar(20) DEFAULT NULL,
  `regimen_pension` enum('ONP','AFP','Ninguno') DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `celular` varchar(20) DEFAULT NULL,
  `data_update` tinyint DEFAULT '0',
  `fecha_update` datetime DEFAULT NULL,
  `grupo` int DEFAULT '0',
  PRIMARY KEY (`colegiado_id`),
  UNIQUE KEY `dni` (`dni`),
  UNIQUE KEY `codigo` (`codigo`),
  CONSTRAINT `colegiado_data_ibfk_1` FOREIGN KEY (`colegiado_id`) REFERENCES `colegiado_auth` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci

CREATE TABLE `colegiado_deportes` (
  `colegiado_id` char(36) NOT NULL,
  `deporte` varchar(150) NOT NULL,
  KEY `colegiado_id` (`colegiado_id`),
  CONSTRAINT `colegiado_deportes_ibfk_1` FOREIGN KEY (`colegiado_id`) REFERENCES `colegiado_data` (`colegiado_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci

CREATE TABLE `colegiado_estado` (
  `colegiado_id` char(36) NOT NULL,
  `fecha_documento` date NOT NULL,
  `ultima_fecha_pago` date NOT NULL,
  `codigo` varchar(20) NOT NULL,
  `concepto` varchar(100) NOT NULL,
  `habilitado` tinyint DEFAULT '0',
  `incorrecto` tinyint DEFAULT '0',
  `compromiso` tinyint DEFAULT '0',
  `vitalicio` tinyint DEFAULT '0',
  `fallecido` tinyint DEFAULT '0',
  `creado_en` datetime DEFAULT CURRENT_TIMESTAMP,
  KEY `colegiado_id` (`colegiado_id`),
  CONSTRAINT `colegiado_estado_ibfk_1` FOREIGN KEY (`colegiado_id`) REFERENCES `colegiado_data` (`colegiado_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci

CREATE TABLE `colegiado_estudios` (
  `colegiado_id` char(36) NOT NULL,
  `tipo` enum('superior','especialidad') NOT NULL,
  `grado_academico` varchar(100) DEFAULT NULL,
  `titulo_profesional` varchar(200) DEFAULT NULL,
  `mencion` varchar(200) DEFAULT NULL,
  `universidad` varchar(200) DEFAULT NULL,
  `fecha_expedicion` date DEFAULT NULL,
  KEY `colegiado_id` (`colegiado_id`),
  CONSTRAINT `colegiado_estudios_ibfk_1` FOREIGN KEY (`colegiado_id`) REFERENCES `colegiado_data` (`colegiado_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci

CREATE TABLE `colegiado_familia` (
  `colegiado_id` char(36) NOT NULL,
  `tipo` enum('pareja','hijo','referencia') NOT NULL,
  `nombres` varchar(200) DEFAULT NULL,
  `apellidos` varchar(200) DEFAULT NULL,
  `dni` varchar(15) DEFAULT NULL,
  `sexo` enum('M','F') DEFAULT NULL,
  `grupo_sanguineo` enum('A+','A-','B+','B-','AB+','AB-','O+','O-') DEFAULT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  KEY `colegiado_id` (`colegiado_id`),
  CONSTRAINT `colegiado_familia_ibfk_1` FOREIGN KEY (`colegiado_id`) REFERENCES `colegiado_data` (`colegiado_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci

CREATE TABLE `colegiado_residencia` (
  `colegiado_id` char(36) NOT NULL,
  `direccion` varchar(255) DEFAULT NULL,
  `referencia` varchar(255) DEFAULT NULL,
  `region` varchar(100) DEFAULT NULL,
  `provincia` varchar(100) DEFAULT NULL,
  `distrito` varchar(100) DEFAULT NULL,
  KEY `colegiado_id` (`colegiado_id`),
  CONSTRAINT `colegiado_residencia_ibfk_1` FOREIGN KEY (`colegiado_id`) REFERENCES `colegiado_data` (`colegiado_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci

CREATE TABLE `colegiado_trabajo` (
  `colegiado_id` char(36) NOT NULL,
  `centro_trabajo` varchar(200) DEFAULT NULL,
  `sector` enum('publico','privado','independiente') DEFAULT NULL,
  `cargo` varchar(150) DEFAULT NULL,
  `direccion` varchar(255) DEFAULT NULL,
  `region` varchar(100) DEFAULT NULL,
  `provincia` varchar(100) DEFAULT NULL,
  `distrito` varchar(100) DEFAULT NULL,
  KEY `colegiado_id` (`colegiado_id`),
  CONSTRAINT `colegiado_trabajo_ibfk_1` FOREIGN KEY (`colegiado_id`) REFERENCES `colegiado_data` (`colegiado_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci

CREATE TABLE `conceptos` (
  `id` char(36) NOT NULL,
  `codigo` varchar(20) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `precio` decimal(10,2) DEFAULT '0.00',
  `afecta_igv` tinyint(1) DEFAULT '1',
  `tipo` enum('CUOTA','SERVICIO','PRODUCTO','ALQUILER','OTRO') DEFAULT 'OTRO',
  `estado` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci

CREATE TABLE `config` (
  `id` char(36) NOT NULL,
  `igv` decimal(5,2) NOT NULL,
  `detraccion` varchar(255) NOT NULL,
  `ruc` varchar(255) NOT NULL,
  `nombre_comercial` varchar(255) NOT NULL,
  `ubigeo` varchar(255) NOT NULL,
  `direccion` varchar(255) NOT NULL,
  `departamento` varchar(255) NOT NULL,
  `provincia` varchar(255) NOT NULL,
  `distrito` varchar(255) NOT NULL,
  `codpais` varchar(255) NOT NULL,
  `razon_social` varchar(255) NOT NULL,
  `usuario` varchar(255) NOT NULL,
  `clave` varchar(255) NOT NULL,
  `tipo` varchar(255) NOT NULL,
  `firma` varchar(255) NOT NULL,
  `sunat` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci

CREATE TABLE `detalle_egreso` (
  `iddetalle` char(36) NOT NULL,
  `idegreso` char(36) NOT NULL,
  `descripcion` varchar(255) NOT NULL,
  `cantidad` decimal(10,2) NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `igv` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `total` decimal(10,2) NOT NULL,
  PRIMARY KEY (`iddetalle`),
  KEY `idegreso` (`idegreso`),
  CONSTRAINT `detalle_egreso_ibfk_1` FOREIGN KEY (`idegreso`) REFERENCES `egreso` (`idegreso`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci

CREATE TABLE `detracciones` (
  `id` char(36) NOT NULL,
  `codigo` varchar(255) NOT NULL,
  `porcentaje` decimal(5,2) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci

CREATE TABLE `egreso` (
  `idegreso` char(36) NOT NULL,
  `idproveedor` char(36) NOT NULL,
  `tipo_documento` varchar(10) NOT NULL,
  `serie` varchar(20) NOT NULL,
  `numero` varchar(20) NOT NULL,
  `fecha` date NOT NULL,
  `orden_compra` varchar(50) DEFAULT NULL,
  `observaciones` text,
  `subtotal` decimal(10,2) NOT NULL,
  `igv` decimal(10,2) NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `moneda` varchar(3) NOT NULL,
  PRIMARY KEY (`idegreso`),
  KEY `idproveedor` (`idproveedor`),
  CONSTRAINT `egreso_ibfk_1` FOREIGN KEY (`idproveedor`) REFERENCES `proveedor` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci

CREATE TABLE `empresa` (
  `id` char(36) NOT NULL,
  `ruc` varchar(15) DEFAULT NULL,
  `nombre` varchar(250) DEFAULT NULL,
  `tipo_contribuyente` varchar(250) DEFAULT NULL,
  `ncomercial` varchar(250) DEFAULT NULL,
  `condicion` varchar(50) DEFAULT NULL,
  `estado_contribuyente` varchar(50) DEFAULT NULL,
  `fechai` date DEFAULT NULL,
  `departamento` varchar(150) DEFAULT NULL,
  `provincia` varchar(150) DEFAULT NULL,
  `distrito` varchar(150) DEFAULT NULL,
  `domicilio_fiscal` varchar(250) DEFAULT NULL,
  `joined` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci

CREATE TABLE `metodo_pago` (
  `id` char(36) NOT NULL,
  `codigo` varchar(10) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `activo` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci

CREATE TABLE `pago_egreso` (
  `idpago` char(36) NOT NULL,
  `idegreso` char(36) NOT NULL,
  `fecha` date NOT NULL,
  `monto` decimal(10,2) NOT NULL,
  `moneda` varchar(3) NOT NULL,
  `metodo_pago` varchar(50) NOT NULL,
  PRIMARY KEY (`idpago`),
  KEY `idegreso` (`idegreso`),
  CONSTRAINT `pago_egreso_ibfk_1` FOREIGN KEY (`idegreso`) REFERENCES `egreso` (`idegreso`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci

CREATE TABLE `proveedor` (
  `id` char(36) NOT NULL,
  `tipo_documento` varchar(10) NOT NULL,
  `numero_documento` varchar(20) NOT NULL,
  `razon_social` varchar(255) NOT NULL,
  `nombre_comercial` varchar(255) DEFAULT NULL,
  `direccion` varchar(255) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `correo` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci

CREATE TABLE `roles` (
  `id` char(36) NOT NULL,
  `name` varchar(50) NOT NULL,
  `permissions` json NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci

CREATE TABLE `sucursal` (
  `id` char(36) NOT NULL,
  `idsunat` varchar(255) NOT NULL,
  `idlocal` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci

CREATE TABLE `tipo_documento_egreso` (
  `id` varchar(2) NOT NULL,
  `descripcion` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci

CREATE TABLE `users` (
  `id` char(36) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `name` varchar(100) NOT NULL,
  `pic_user` varchar(255) DEFAULT NULL,
  `active` tinyint DEFAULT '1',
  `email_verified` tinyint DEFAULT '0',
  `role_id` char(36) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`),
  KEY `idx_username` (`username`),
  KEY `idx_email` (`email`),
  KEY `idx_role_id` (`role_id`),
  CONSTRAINT `users_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci

CREATE TABLE `user_sessions` (
  `id` char(36) NOT NULL,
  `user_id` char(36) NOT NULL,
  `token_hash` varchar(255) NOT NULL,
  `expires_at` timestamp NOT NULL,
  `remember_me` tinyint DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text,
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_token_hash` (`token_hash`),
  KEY `idx_expires_at` (`expires_at`),
  KEY `idx_remember_me` (`remember_me`),
  CONSTRAINT `user_sessions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci

CREATE TABLE `venta` (
  `idventa` char(36) NOT NULL,
  `idcliente` char(36) NOT NULL,
  `idlocal` char(36) NOT NULL,
  `estadopago` varchar(255) NOT NULL,
  `exportacion` varchar(255) NOT NULL,
  `txtSERIE` varchar(255) NOT NULL,
  `txtNUMERO` varchar(255) NOT NULL,
  `txtID_TIPO_DOCUMENTO` varchar(255) NOT NULL,
  `txtID_MONEDA` varchar(255) NOT NULL,
  `referencia` varchar(255) DEFAULT NULL,
  `txtSUB_TOTAL` decimal(10,2) NOT NULL,
  `exonerado` decimal(10,2) NOT NULL,
  `txtIGV` decimal(10,2) NOT NULL,
  `txtFECHA_DOCUMENTO` date NOT NULL,
  `tipo_pago` varchar(255) NOT NULL,
  `txtTOTAL` decimal(10,2) NOT NULL,
  `inafecta` decimal(10,2) NOT NULL,
  `guia` varchar(255) DEFAULT NULL,
  `tipoguia` varchar(255) DEFAULT NULL,
  `iddetraccion` char(36) DEFAULT NULL,
  `detraccion` varchar(255) DEFAULT NULL,
  `tipocambio` decimal(10,2) DEFAULT NULL,
  `retencion` decimal(10,2) DEFAULT NULL,
  `percepcion` decimal(10,2) DEFAULT NULL,
  `gratuita` varchar(255) DEFAULT NULL,
  `descuento` decimal(10,2) DEFAULT NULL,
  `presupuesto` varchar(255) DEFAULT NULL,
  `docmodifica_tipo` varchar(255) DEFAULT NULL,
  `docmodifica` varchar(255) DEFAULT NULL,
  `modifica_motivo` varchar(255) DEFAULT NULL,
  `modifica_motivod` varchar(255) DEFAULT NULL,
  `estado` varchar(255) NOT NULL,
  `hash_cpe` varchar(255) DEFAULT NULL,
  `hash_cdr` varchar(255) DEFAULT NULL,
  `mensaje` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `id_beneficiado` char(36) DEFAULT NULL,
  PRIMARY KEY (`idventa`),
  KEY `idcliente` (`idcliente`),
  CONSTRAINT `venta_ibfk_1` FOREIGN KEY (`idcliente`) REFERENCES `cliente` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci

CREATE TABLE `venta_detalle` (
  `id` char(36) NOT NULL,
  `idventa` char(36) NOT NULL,
  `unidadmedida` varchar(255) NOT NULL,
  `txtCANTIDAD_ARTICULO` int NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `tipo` varchar(255) NOT NULL,
  `igv` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `descuento` decimal(10,2) NOT NULL,
  `importe` decimal(10,2) NOT NULL,
  `placa` varchar(255) DEFAULT NULL,
  `nombreproducto` varchar(255) NOT NULL,
  `codigoproducto` varchar(255) NOT NULL,
  `observaciones` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idventa` (`idventa`),
  CONSTRAINT `venta_detalle_ibfk_1` FOREIGN KEY (`idventa`) REFERENCES `venta` (`idventa`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci


-- Sistema de Invetario modificado -- 

-- 1. TIPOS DE INVENTARIO
CREATE TABLE inventario_tipos (
    id CHAR(36) PRIMARY KEY,
    codigo VARCHAR(20) NOT NULL UNIQUE,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    estado ENUM('ACTIVO', 'INACTIVO') DEFAULT 'ACTIVO',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_codigo (codigo),
    INDEX idx_estado (estado)
);

-- 2. CATEGORÍAS DE INVENTARIO
CREATE TABLE inventario_categorias (
    id CHAR(36) PRIMARY KEY,
    codigo VARCHAR(20) NOT NULL UNIQUE,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    tipo_inventario_id CHAR(36),
    estado ENUM('ACTIVO', 'INACTIVO') DEFAULT 'ACTIVO',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (tipo_inventario_id) REFERENCES inventario_tipos(id) ON DELETE SET NULL,
    INDEX idx_codigo (codigo),
    INDEX idx_tipo (tipo_inventario_id),
    INDEX idx_estado (estado)
);

-- 3. UBICACIONES/ALMACENES
CREATE TABLE inventario_ubicaciones (
    id CHAR(36) PRIMARY KEY,
    codigo VARCHAR(20) NOT NULL UNIQUE,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    direccion TEXT,
    responsable VARCHAR(100),
    estado ENUM('ACTIVO', 'INACTIVO') DEFAULT 'ACTIVO',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_codigo (codigo),
    INDEX idx_estado (estado)
);

-- 4. UNIDADES DE MEDIDA
CREATE TABLE inventario_unidades_medida (
    id CHAR(36) PRIMARY KEY,
    codigo VARCHAR(10) NOT NULL UNIQUE,
    nombre VARCHAR(50) NOT NULL,
    abreviatura VARCHAR(10) NOT NULL,
    descripcion TEXT,
    estado ENUM('ACTIVO', 'INACTIVO') DEFAULT 'ACTIVO',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_codigo (codigo),
    INDEX idx_estado (estado)
);

-- 5. TIPOS DE MOVIMIENTO
CREATE TABLE inventario_tipos_movimiento (
    id CHAR(36) PRIMARY KEY,
    codigo VARCHAR(20) NOT NULL UNIQUE,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    afecta_stock ENUM('ENTRADA', 'SALIDA', 'NEUTRO') DEFAULT 'NEUTRO',
    requiere_autorizacion BOOLEAN DEFAULT FALSE,
    estado ENUM('ACTIVO', 'INACTIVO') DEFAULT 'ACTIVO',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_codigo (codigo),
    INDEX idx_afecta_stock (afecta_stock),
    INDEX idx_estado (estado)
);

-- 6. TABLA PRINCIPAL DE INVENTARIOS
CREATE TABLE inventario (
    id CHAR(36) PRIMARY KEY,
    codigo VARCHAR(50) NOT NULL UNIQUE,
    nombre VARCHAR(200) NOT NULL,
    descripcion TEXT,
    tipo_inventario_id CHAR(36),
    categoria_inventario_id CHAR(36),
    unidad_medida_id CHAR(36),
    ubicacion_id CHAR(36),
    stock_minimo DECIMAL(10,2) DEFAULT 0,
    stock_maximo DECIMAL(10,2) DEFAULT 0,
    stock_actual DECIMAL(10,2) DEFAULT 0,
    precio_unitario DECIMAL(10,2) DEFAULT 0,
    observaciones TEXT,
    estado ENUM('ACTIVO', 'INACTIVO') DEFAULT 'ACTIVO',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (tipo_inventario_id) REFERENCES inventario_tipos(id) ON DELETE SET NULL,
    FOREIGN KEY (categoria_inventario_id) REFERENCES inventario_categorias(id) ON DELETE SET NULL,
    FOREIGN KEY (unidad_medida_id) REFERENCES inventario_unidades_medida(id) ON DELETE SET NULL,
    FOREIGN KEY (ubicacion_id) REFERENCES inventario_ubicaciones(id) ON DELETE SET NULL,
    INDEX idx_codigo (codigo),
    INDEX idx_tipo (tipo_inventario_id),
    INDEX idx_categoria (categoria_inventario_id),
    INDEX idx_ubicacion (ubicacion_id),
    INDEX idx_estado (estado)
);

-- 7. MOVIMIENTOS DE INVENTARIO
CREATE TABLE inventario_movimientos (
    id CHAR(36) PRIMARY KEY,
    inventario_id CHAR(36) NOT NULL,
    tipo_movimiento_id CHAR(36),
    cantidad DECIMAL(10,2) NOT NULL,
    precio_unitario DECIMAL(10,2) DEFAULT 0,
    total DECIMAL(10,2) GENERATED ALWAYS AS (cantidad * precio_unitario) STORED,
    stock_anterior DECIMAL(10,2) NOT NULL,
    stock_nuevo DECIMAL(10,2) NOT NULL,
    motivo TEXT,
    documento_referencia VARCHAR(100),
    usuario_id CHAR(36),
    fecha_movimiento TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (inventario_id) REFERENCES inventario(id) ON DELETE CASCADE,
    FOREIGN KEY (tipo_movimiento_id) REFERENCES inventario_tipos_movimiento(id) ON DELETE SET NULL,
    INDEX idx_inventario (inventario_id),
    INDEX idx_tipo_movimiento (tipo_movimiento_id),
    INDEX idx_fecha (fecha_movimiento),
    INDEX idx_usuario (usuario_id)
);