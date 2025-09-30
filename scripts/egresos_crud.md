Módulo de egresos

-- ==============================================
-- TABLA DE PROVEEDORES
-- ==============================================
-- Proveedores (similar a cliente)
CREATE TABLE proveedor (
  id CHAR(36) NOT NULL, -- UUID
  tipo_documento VARCHAR(10) NOT NULL, -- RUC, DNI, CE
  numero_documento VARCHAR(20) NOT NULL,
  razon_social VARCHAR(255) NOT NULL,
  nombre_comercial VARCHAR(255) DEFAULT NULL,
  direccion VARCHAR(255) DEFAULT NULL,
  telefono VARCHAR(20) DEFAULT NULL,
  correo VARCHAR(255) DEFAULT NULL,
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Cabecera del egreso
CREATE TABLE egreso (
  idegreso CHAR(36) NOT NULL, -- UUID
  idproveedor CHAR(36) NOT NULL,
  tipo_documento VARCHAR(10) NOT NULL, -- 01 Factura, 03 Boleta, etc.
  serie VARCHAR(20) NOT NULL,
  numero VARCHAR(20) NOT NULL,
  fecha DATE NOT NULL,
  orden_compra VARCHAR(50) DEFAULT NULL,
  observaciones TEXT DEFAULT NULL,
  subtotal DECIMAL(10,2) NOT NULL,
  igv DECIMAL(10,2) NOT NULL,
  total DECIMAL(10,2) NOT NULL,
  moneda VARCHAR(3) NOT NULL, -- PEN, USD, etc.
  PRIMARY KEY (idegreso),
  FOREIGN KEY (idproveedor) REFERENCES proveedor(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Detalles del egreso
CREATE TABLE detalle_egreso (
  iddetalle CHAR(36) NOT NULL, -- UUID
  idegreso CHAR(36) NOT NULL,
  descripcion VARCHAR(255) NOT NULL,
  cantidad DECIMAL(10,2) NOT NULL,
  precio DECIMAL(10,2) NOT NULL,
  igv DECIMAL(10,2) NOT NULL,
  subtotal DECIMAL(10,2) NOT NULL,
  total DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (iddetalle),
  FOREIGN KEY (idegreso) REFERENCES egreso(idegreso)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Pagos de egresos (si pagas en varias cuotas)
CREATE TABLE pago_egreso (
  idpago CHAR(36) NOT NULL, -- UUID
  idegreso CHAR(36) NOT NULL,
  fecha DATE NOT NULL,
  monto DECIMAL(10,2) NOT NULL,
  moneda VARCHAR(3) NOT NULL,
  metodo_pago VARCHAR(50) NOT NULL, -- Transferencia, Efectivo, Tarjeta, etc.
  PRIMARY KEY (idpago),
  FOREIGN KEY (idegreso) REFERENCES egreso(idegreso)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
-- ==============================================
-- TABLA DE TIPOS DE DOCUMENTO DE EGRESOS
-- ==============================================
CREATE TABLE tipo_documento_egreso (
  id VARCHAR(2) NOT NULL,           -- Código (ej: 00, 01, 02, etc.)
  descripcion VARCHAR(100) NOT NULL, -- Ej: Factura, Boleta, etc.
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Insertar catálogo inicial
INSERT INTO tipo_documento_egreso (id, descripcion) VALUES
('00', 'Planilla de movilidad'),
('01', 'Factura'),
('02', 'Recibo por Honorarios'),
('03', 'Boleta'),
('12', 'Ticket de máquina'),
('14', 'Recibos de servicios públicos'),
('16', 'Boletos de viaje');


📌 Configuración → Conceptos de egresos

En configuracion.vue debe existir una pestaña Conceptos de egresos.

Ahí se definen categorías como: Movilidad, Servicios Públicos, Honorarios, Materiales, Otros.

Estos se guardan en una tabla concepto_egreso (pequeña, parecida a tipo_documento_egreso).

📌 Módulo de Egresos

El módulo principal debe estar en egresos.vue.

Este se compone de varios subcomponentes para ser mantenible:

EgresoForm.vue → formulario de registro/edición de egreso.

EgresoLista.vue → lista de egresos registrados, con filtros (por fecha, proveedor, concepto, estado).

EgresoDetalle.vue → vista de un egreso con sus ítems y pagos asociados.

PagoEgresoForm.vue → formulario para registrar pagos (abonos).

📌 Flujo de trabajo

En configuración, se crean los conceptos de egresos (ej: "Movilidad", "Servicios Públicos").

En el módulo egresos.vue:

Se registra un egreso (proveedor, tipo doc, serie/número, subtotal, IGV, total, concepto).

Opcional: se ingresan los detalles (varios ítems dentro del mismo egreso).

En la sección de pagos, se van registrando los abonos en pago_egreso.

El sistema permite consultar:

Egresos totales por mes.

Deuda pendiente por pagar.

Pagos realizados y métodos usados.

📌 Ventaja de este diseño:

Es modular y mantenible (cada vista en un componente).

Es contablemente correcto (diferencia entre egreso y pago).

Puedes crecerlo fácil (ej: integrar reportes, dashboards, exportación a Excel).