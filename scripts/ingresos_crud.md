Perfecto 👌, aquí integro todo lo que ya tienes con la parte de **notas de crédito** sin resumir ni simplificar nada, solo añadiendo lo nuevo para que quede como un documento completo de guía.

---

# 📘 Documento de Guía – Módulo de Ingresos

## 🔄 Nuevo Modelo de Datos (simplificado y limpio)

### Tabla `cliente` (fusiona persona + empresa)

```sql
CREATE TABLE cliente (
  id char(36) NOT NULL, -- UUID
  tipo_cliente ENUM('NATURAL','JURIDICO') NOT NULL,
  tipo_documento VARCHAR(10) NOT NULL,        -- DNI, RUC, CE, etc.
  numero_documento VARCHAR(20) NOT NULL,
  nombre_razon_social VARCHAR(255) NOT NULL,
  direccion VARCHAR(255),
  telefono VARCHAR(20),
  correo VARCHAR(255),
  id_beneficiado char(36) NULL -- FK opcional al colegiado
);
```

👉 Aquí entra cualquier pagador:

* Colegiado → `tipo_cliente = NATURAL`, `id_beneficiado = id del colegiado`.
* Externo → `tipo_cliente = NATURAL`, `id_beneficiado = NULL`.
* Empresa → `tipo_cliente = JURIDICO`, y si paga por un colegiado, se llena `id_beneficiado`.

---

### Tabla `venta`

```sql
-- Base de datos: facturador

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

-- --------------------------------------------------------
-- Tabla cliente (fusiona persona + empresa)
-- --------------------------------------------------------
CREATE TABLE cliente (
  id char(36) NOT NULL, -- UUID
  tipo_cliente ENUM('NATURAL','JURIDICO') NOT NULL,
  tipo_documento VARCHAR(10) NOT NULL,        -- DNI, RUC, CE, etc.
  numero_documento VARCHAR(20) NOT NULL,
  nombre_razon_social VARCHAR(255) NOT NULL,
  nombre_comercial VARCHAR(255) DEFAULT NULL,
  direccion VARCHAR(255) DEFAULT NULL,
  telefono VARCHAR(20) DEFAULT NULL,
  correo VARCHAR(255) DEFAULT NULL,
  id_beneficiado INT(11) DEFAULT NULL,        -- colegiado beneficiado (si aplica)
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Tabla venta (ajustada con idcliente e id_beneficiado)
-- --------------------------------------------------------
CREATE TABLE venta (
  -- id INT(11) NOT NULL AUTO_INCREMENT,
  idventa char(36) NOT NULL, -- UUID
  idcliente char(36) NOT NULL,                  -- FK a cliente / UUID
  idlocal char(36) NOT NULL, -- UUID 
  estadopago VARCHAR(255) NOT NULL,
  exportacion VARCHAR(255) NOT NULL,
  txtSERIE VARCHAR(255) NOT NULL,
  txtNUMERO VARCHAR(255) NOT NULL,
  txtID_TIPO_DOCUMENTO VARCHAR(255) NOT NULL,  -- 01 Factura, 03 Boleta, 07 Nota de Crédito, 08 Nota de Débito
  txtID_MONEDA VARCHAR(255) NOT NULL,
  referencia VARCHAR(255) DEFAULT NULL,
  txtSUB_TOTAL DECIMAL(10,2) NOT NULL,
  exonerado DECIMAL(10,2) NOT NULL,
  txtIGV DECIMAL(10,2) NOT NULL,
  txtFECHA_DOCUMENTO DATE NOT NULL,
  tipo_pago VARCHAR(255) NOT NULL,
  txtTOTAL DECIMAL(10,2) NOT NULL,
  inafecta DECIMAL(10,2) NOT NULL,
  guia VARCHAR(255) DEFAULT NULL,
  tipoguia VARCHAR(255) DEFAULT NULL,
  iddetraccion char(36) DEFAULT NULL, -- UUID
  detraccion VARCHAR(255) DEFAULT NULL,
  tipocambio DECIMAL(10,2) DEFAULT NULL,
  retencion DECIMAL(10,2) DEFAULT NULL,
  percepcion DECIMAL(10,2) DEFAULT NULL,
  gratuita VARCHAR(255) DEFAULT NULL,
  descuento DECIMAL(10,2) DEFAULT NULL,
  presupuesto VARCHAR(255) DEFAULT NULL,
  -- Campos de notas de crédito / débito
  docmodifica_tipo VARCHAR(255) DEFAULT NULL,   -- tipo doc que se modifica (01,03)
  docmodifica VARCHAR(255) DEFAULT NULL,        -- serie+numero del documento original
  modifica_motivo VARCHAR(255) DEFAULT NULL,    -- catálogo 09 SUNAT
  modifica_motivod VARCHAR(255) DEFAULT NULL,   -- descripción del motivo
  estado VARCHAR(255) NOT NULL,
  hash_cpe VARCHAR(255) DEFAULT NULL,
  hash_cdr VARCHAR(255) DEFAULT NULL,
  mensaje VARCHAR(255) DEFAULT NULL,
  id_beneficiado char(36) DEFAULT NULL,          -- colegiado beneficiado (si aplica) / UUID
  PRIMARY KEY (idventa),
  FOREIGN KEY (idcliente) REFERENCES cliente(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Tabla venta_detalle (se mantiene igual)
-- --------------------------------------------------------
CREATE TABLE venta_detalle (
  -- id INT(11) NOT NULL AUTO_INCREMENT,
  id_detalle_venta char(36) NOT NULL, -- UUID
  -- idventa INT(11) NOT NULL,
  unidadmedida VARCHAR(255) NOT NULL,
  txtCANTIDAD_ARTICULO INT(11) NOT NULL,
  precio DECIMAL(10,2) NOT NULL,
  tipo VARCHAR(255) NOT NULL,
  igv DECIMAL(10,2) NOT NULL,
  subtotal DECIMAL(10,2) NOT NULL,
  descuento DECIMAL(10,2) NOT NULL,
  importe DECIMAL(10,2) NOT NULL,
  placa VARCHAR(255) DEFAULT NULL,
  nombreproducto VARCHAR(255) NOT NULL,
  codigoproducto VARCHAR(255) NOT NULL,
  PRIMARY KEY (id_detalle_venta),
  FOREIGN KEY (idventa) REFERENCES venta(idventa)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Tabla caja_ventapago (se mantiene igual)
-- --------------------------------------------------------
CREATE TABLE caja_ventapago (
  idcaja char(36) NOT NULL, -- uuid
  idventa char(36) NOT NULL, -- uuid 
  fecha_pago DATE NOT NULL,
  montosoles DECIMAL(10,2) NOT NULL,
  montodolares DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (idcaja)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Tabla config (igual que original)
-- --------------------------------------------------------
CREATE TABLE config (
  id char(36) NOT NULL, -- uuid
  igv DECIMAL(5,2) NOT NULL,
  detraccion VARCHAR(255) NOT NULL,
  ruc VARCHAR(255) NOT NULL,
  nombre_comercial VARCHAR(255) NOT NULL,
  ubigeo VARCHAR(255) NOT NULL,
  direccion VARCHAR(255) NOT NULL,
  departamento VARCHAR(255) NOT NULL,
  provincia VARCHAR(255) NOT NULL,
  distrito VARCHAR(255) NOT NULL,
  codpais VARCHAR(255) NOT NULL,
  razon_social VARCHAR(255) NOT NULL,
  usuario VARCHAR(255) NOT NULL,
  clave VARCHAR(255) NOT NULL,
  tipo VARCHAR(255) NOT NULL,
  firma VARCHAR(255) NOT NULL,
  sunat VARCHAR(255) NOT NULL,
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Tabla detracciones (igual que original)
-- --------------------------------------------------------
CREATE TABLE detracciones (
  id char(36) NOT NULL, -- uuid
  codigo VARCHAR(255) NOT NULL,
  porcentaje DECIMAL(5,2) NOT NULL,
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Tabla sucursal (igual que original)
-- --------------------------------------------------------
CREATE TABLE sucursal (
  id char(36) NOT NULL, -- uuid
  idsunat VARCHAR(255) NOT NULL,
  idlocal VARCHAR(255) NOT NULL,
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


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
  `joined` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci


COMMIT;
```

---

### Tablas auxiliares (se mantienen)

* `venta_detalle` → items vendidos (productos, conceptos, cuotas).
* `caja_ventapago` → pagos recibidos, montos en soles/dólares.
* `config`, `sucursal`, `detracciones` → iguales que en tu dump.

---

## 📊 Flujo del nuevo sistema de ingresos

1. **Registro de Cliente**

   * Se centraliza en la tabla `cliente`.
   * Si paga por un colegiado → se llena `id_beneficiado`.

2. **Generación de Venta (Ingreso)**

   * Se crea en `venta`.
   * Tipo de documento puede ser `01` (factura), `03` (boleta), `07` (nota de crédito), `08` (nota de débito).

3. **Detalle de Venta**

   * Se insertan los ítems vendidos.

4. **Pago en Caja**

   * Se registran en `caja_ventapago`.

5. **Consulta de Historial**

   * Institución: todos los ingresos.
   * Colegiado: filtrar por `id_beneficiado`.
   * Empresa: `tipo_cliente = 'JURIDICO'`.

---

## 🛠️ CRUD del sistema de ingresos

Se contemplan **CRUD Cliente, Venta, Detalle de Venta, Caja\_VentaPago**.
Con las reglas ya descritas.

---

## 📘 Manejo de Notas de Crédito y Débito (SUNAT)

1. **Identificación en la tabla `venta`**

   * `txtID_TIPO_DOCUMENTO = '07'` → Nota de Crédito.
   * `txtID_TIPO_DOCUMENTO = '08'` → Nota de Débito.

2. **Relación con el comprobante original**

   * `docmodifica_tipo` → tipo de documento original (`01` o `03`).
   * `docmodifica` → serie+correlativo del documento original.
   * `modifica_motivo` → código de motivo (Catálogo 09 SUNAT).
   * `modifica_motivod` → descripción del motivo.

3. **Impacto en reportes**

   * Los totales deben calcularse como:

     ```sql
     Total_Neto = SUM(ventas.tipo=01 o 03) - SUM(ventas.tipo=07)
     ```

   * El historial debe mostrar tanto el documento original como la nota de crédito que lo modifica.

4. **Ejemplo de flujo**

   * Factura `F001-1234` → S/ 500.
   * Nota de Crédito `NC01-005` sobre `F001-1234` (motivo: anulación) → - S/ 500.
   * En el historial aparece el documento original y la corrección.

5. **Consultas recomendadas**

   * Para obtener historial completo de un colegiado, incluyendo notas:

     ```sql
     SELECT v.id, v.txtSERIE, v.txtNUMERO, v.txtID_TIPO_DOCUMENTO,
            v.txtTOTAL, v.docmodifica, v.modifica_motivo
     FROM venta v
     JOIN cliente c ON v.idcliente = c.id
     WHERE c.id_beneficiado = {id_colegiado};
     ```

---

✅ Con esta adición, el documento guía ahora contempla no solo los ingresos de colegiados, externos y empresas, sino también el manejo correcto de **notas de crédito y débito exigido por SUNAT**, manteniendo la trazabilidad completa.

---

Mira, basándonos en tu `<select>` y en lo que hablamos del modelo de ingresos, te propongo la siguiente **tabla `conceptso`**:

```sql
CREATE TABLE conceptos (
  id char(36) NOT NULL, -- uuid
  codigo VARCHAR(20) NOT NULL,               -- Código contable/tributario (ej. 090001, 03, etc.)
  nombre VARCHAR(255) NOT NULL,              -- Nombre descriptivo (ej. "Cuotas Ordinarias")
  precio DECIMAL(10,2) DEFAULT 0.00,         -- Precio base por unidad (ej. 100.00)
  afecta_igv TINYINT(1) DEFAULT 1,           -- 1 = aplica IGV, 0 = exonerado
  tipo ENUM('CUOTA','SERVICIO','PRODUCTO','ALQUILER','OTRO') DEFAULT 'OTRO',
  estado TINYINT(1) DEFAULT 1,               -- 1 = activo, 0 = inactivo
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
```

---

### 🔎 ¿Por qué cada campo?

* **`codigo`**: el código que mencionas (contadores y SUNAT lo usan como referencia).
* **`nombre`**: descripción visible en el sistema y comprobantes.
* **`precio`**: evita digitar manualmente siempre, se precarga al agregar el concepto a un comprobante.
* **`afecta_igv`**: no todos los ingresos generan IGV (ej. cuotas ordinarias de colegios profesionales suelen estar exoneradas). Esto le da flexibilidad.
* **`tipo`**: agrupa conceptos para reportes y lógica de negocio (cuotas, servicios académicos, productos, alquileres).
* **`estado`**: baja lógica para no eliminar históricos, pero ocultar en el sistema.
* **`timestamps`**: siempre útiles para auditoría y reportes.

---

### 🔗 Relación con `venta_detalle`

Cuando insertes un ítem en `venta_detalle`, ya no tendrás que digitar todo:

* Se selecciona un `concepto.id`.
* Se cargan automáticamente `nombre`, `precio`, `afecta_igv`.
* El usuario solo ajusta cantidad o precio (si está permitido).

Podríamos extender `venta_detalle` para incluir una FK opcional al concepto:

```sql
ALTER TABLE venta_detalle 
ADD COLUMN idconcepto INT NULL,
ADD CONSTRAINT fk_detalle_concepto FOREIGN KEY (idconcepto) REFERENCES concepto(id);
```

---

### 🔧 Beneficios de este cambio

1. **Administración dinámica** → el administrador puede crear/editar/bloquear conceptos.
2. **Menos errores humanos** → precios y códigos cargan automáticos.
3. **Compatibilidad contable** → los códigos que ya usan los contadores estarán centralizados en una tabla.
4. **Flexibilidad tributaria** → con `afecta_igv`, `tipo`, y `precio`, puedes manejar diferentes reglas de SUNAT o internas.

---