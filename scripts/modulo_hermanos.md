# 📋 MÓDULO DE HERMANOS - SISTEMA HSMA

## 🎯 **SISTEMA DE CATEGORÍAS IMPLEMENTADO**

### **📊 Nuevas Tablas del Sistema**

El sistema de hermanos ha sido implementado con **5 nuevas tablas** usando nomenclatura `colegiado_`:

#### **1. 🏷️ colegiado_categorias** - Categorías Principales
```sql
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
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
```

#### **2. 🚛 colegiado_cuadrillas** - Cuadrillas Dinámicas
```sql
CREATE TABLE colegiado_cuadrillas (
    id CHAR(36) PRIMARY KEY DEFAULT (UUID()),
    numero_cuadrilla INT NOT NULL,             -- 1, 2, 3... 37
    nombre VARCHAR(100) NOT NULL,              -- 'Cuadrilla 1', 'Cuadrilla 2'
    descripcion TEXT,
    categoria_id CHAR(36) NOT NULL,            -- FK a colegiado_categorias (cuadrillas cargadores)
    activa TINYINT DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
```

#### **3. 🎵 colegiado_instrumentos** - Instrumentos de Banda
```sql
CREATE TABLE colegiado_instrumentos (
    id CHAR(36) PRIMARY KEY DEFAULT (UUID()),
    nombre VARCHAR(100) NOT NULL,              -- 'Trombón', 'Flauta', 'Platillos'
    tipo_instrumento ENUM('Metales', 'Maderas', 'Percusión') NOT NULL,
    categoria_id CHAR(36) NOT NULL,            -- FK a colegiado_categorias (cuadrillas banda)
    descripcion VARCHAR(200),
    activo TINYINT DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
```

#### **4. 📋 colegiado_asignaciones** - Asignaciones y Historial (PRINCIPAL)
```sql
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
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
```

#### **5. ⚙️ colegiado_reglas_categoria** - Reglas de Asignación
```sql
CREATE TABLE colegiado_reglas_categoria (
    id CHAR(36) PRIMARY KEY DEFAULT (UUID()),
    categoria_id CHAR(36) NOT NULL,            -- FK a colegiado_categorias.id
    edad_minima INT NULL,                      -- Edad mínima requerida
    tiempo_minimo_meses INT NULL,              -- Tiempo mínimo en categoría anterior
    requiere_aprobacion TINYINT DEFAULT 1,     -- Si requiere aprobación manual
    maximo_asignaciones INT NULL,              -- Máximo de hermanos en esta categoría
    activa TINYINT DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
```
```sql
CREATE TABLE colegiado_data (
  colegiado_id CHAR(36) PRIMARY KEY,          -- FK a colegiado_auth.id
  pic_user VARCHAR(255),                      -- Foto de perfil
  dni VARCHAR(15) UNIQUE,                     -- DNI único (requerido)
  codigo VARCHAR(20) UNIQUE,                  -- Código de colegiado
  nombres VARCHAR(150) NOT NULL,              -- Nombres (requerido)
  apellidos VARCHAR(150) NOT NULL,            -- Apellidos (requerido)
  sexo ENUM('M','F','Otro'),                  -- Género
  fecha_nacimiento DATE,                      -- Fecha de nacimiento
  lugar_nacimiento VARCHAR(150),              -- Lugar de nacimiento
  region_nacimiento VARCHAR(100),             -- Región de nacimiento
  provincia_nacimiento VARCHAR(100),          -- Provincia de nacimiento
  distrito_nacimiento VARCHAR(100),           -- Distrito de nacimiento
  grupo_sanguineo ENUM('A+','A-','B+','B-','AB+','AB-','O+','O-','RH+','RH-'),
  estado_civil ENUM('Soltero','Casado','Viudo','Divorciado','Conviviente'),
  licencia_conducir VARCHAR(20),              -- Número de licencia
  regimen_pension ENUM('ONP','AFP','Ninguno'),
  telefono VARCHAR(20),                       -- Teléfono fijo
  celular VARCHAR(20),                        -- Teléfono celular
  data_update TINYINT DEFAULT 0,              -- Indicador de actualización
  fecha_update DATETIME,                      -- Fecha de última actualización
  grupo INT DEFAULT 0                         -- Grupo de clasificación
);
```

#### **3. 📋 colegiado_estado** - Estado y Control
```sql
CREATE TABLE colegiado_estado (
  colegiado_id CHAR(36) PRIMARY KEY,          -- FK a colegiado_auth.id
  fecha_documento DATE NOT NULL,              -- Fecha del documento
  ultima_fecha_pago DATE NOT NULL,            -- Última fecha de pago
  codigo VARCHAR(20) NOT NULL,                -- Código de estado
  concepto VARCHAR(100) NOT NULL,             -- Concepto del estado
  habilitado TINYINT DEFAULT 0,               -- ✅ Estado habilitado
  incorrecto TINYINT DEFAULT 0,               -- ❌ Datos incorrectos
  compromiso TINYINT DEFAULT 0,               -- ⚠️ En compromiso de pago
  vitalicio TINYINT DEFAULT 0,                -- 🏆 Miembro vitalicio
  fallecido TINYINT DEFAULT 0,                -- 💀 Fallecido
  creado_en DATETIME DEFAULT CURRENT_TIMESTAMP
);
```

### **🔄 Flujo de Registro Actual**

#### **Frontend (crear.vue)**
1. **Formulario Multi-paso**: Recolecta información en pasos secuenciales
2. **Validación Cliente**: Valida campos requeridos y formatos
3. **Generación Automática**: 
   - Username: `{primer_nombre}{primer_apellido}` (lowercase)
   - Password: DNI del usuario
4. **Envío de Datos**: Llama a `createColegiado()` del composable

#### **Backend (useColegiados.ts → /api/colegiados)**
1. **Sanitización**: Limpia y normaliza los datos de entrada
2. **Validación Zod**: Valida estructura y tipos de datos
3. **Verificación Unicidad**: 
   - Email único en `colegiado_auth`
   - DNI único en `colegiado_data`
   - Código único en `colegiado_data` (si se proporciona)
4. **Generación Segura**:
   - UUID para `colegiado_id`
   - Username automático
   - Password hasheado (bcrypt)
   - Rol por defecto: "Usuario"

#### **Transacción de Base de Datos**
```sql
BEGIN TRANSACTION;

-- 1. Insertar autenticación
INSERT INTO colegiado_auth (id, email, username, password, active, role_id, email_verified)
VALUES (UUID, email, username, hashed_password, 1, role_id, 0);

-- 2. Insertar datos personales
INSERT INTO colegiado_data (colegiado_id, nombres, apellidos, dni, ...)
VALUES (UUID, nombres, apellidos, dni, ...);

-- 3. Insertar estado inicial
INSERT INTO colegiado_estado (colegiado_id, fecha_documento, ultima_fecha_pago, codigo, concepto, habilitado)
VALUES (UUID, CURRENT_DATE, CURRENT_DATE, 'NUEVO', 'Registro Inicial', 1);

-- 4. Insertar tablas relacionadas (residencia, familia, estudios, trabajo, deportes, colegiacion)
-- ... según datos proporcionados

COMMIT;
```

#### **Auditoría y Logging**
- **Evento**: `COLEGIADO_CREATE`
- **Datos**: ID del colegiado, usuario responsable, timestamp
- **Nivel**: `INFO`

---

## 🔄 **CAMBIOS PROPUESTOS PARA HERMANDAD**

### **📋 Análisis de BD-HSMAQP.sql (Sistema Nuevo)**

#### **Estructura Propuesta para Hermanos:**
```sql
-- Tabla base de personas
CREATE TABLE Personas (
    id_persona INT AUTO_INCREMENT PRIMARY KEY,
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    dni VARCHAR(20) UNIQUE,
    direccion VARCHAR(200),
    telefono VARCHAR(20),
    email VARCHAR(100)
);

-- Categorías de hermanos (Hermano Mayor, Capataz, Costalero, etc.)
CREATE TABLE CategoriasHermano (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(200)
);

-- Relación persona-hermano con categoría
CREATE TABLE Hermanos (
    id_hermano INT AUTO_INCREMENT PRIMARY KEY,
    id_persona INT NOT NULL,
    id_categoria INT,
    fecha_ingreso DATE,
    FOREIGN KEY (id_persona) REFERENCES Personas(id_persona),
    FOREIGN KEY (id_categoria) REFERENCES CategoriasHermano(id_categoria)
);

-- Padrón general (equivalente a colegiado_estado)
CREATE TABLE PadronGeneral (
    id_padron INT AUTO_INCREMENT PRIMARY KEY,
    id_persona INT NOT NULL,
    fecha_ingreso DATE,
    estado VARCHAR(50),
    FOREIGN KEY (id_persona) REFERENCES Personas(id_persona)
);
```

### **📋 Análisis de BD-Hybrud-Colegios-HSMA.sql (Adaptación Híbrida)**

#### **Extensiones a Tablas Existentes:**
```sql
-- Extender colegiado_data para hermandad
ALTER TABLE colegiado_data 
  ADD COLUMN direccion VARCHAR(200) AFTER distrito_nacimiento,
  ADD COLUMN telefono VARCHAR(20) AFTER celular,
  ADD COLUMN email VARCHAR(100) AFTER telefono,
  ADD COLUMN fecha_ingreso DATE AFTER data_update,
  ADD COLUMN estado VARCHAR(50) AFTER fecha_ingreso;

-- Extender colegiado_auth para categorías de hermano
ALTER TABLE colegiado_auth 
  ADD COLUMN id_categoria CHAR(36) AFTER role_id,
  ADD COLUMN fecha_ingreso DATE AFTER email_verified,
  ADD CONSTRAINT fk_colegiado_categoria FOREIGN KEY (id_categoria) REFERENCES CategoriasHermano(id);

-- Extender colegiado_estado para padrón
ALTER TABLE colegiado_estado 
  ADD COLUMN observaciones TEXT AFTER fallecido;
```

#### **Nuevas Tablas para Hermandad:**
```sql
-- Categorías específicas de hermandad
CREATE TABLE CategoriasHermano (
    id CHAR(36) PRIMARY KEY DEFAULT (UUID()),
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(200),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Roles múltiples para hermanos
CREATE TABLE HermanoRoles (
    id_hermano CHAR(36) NOT NULL,
    id_rol_hermandad CHAR(36) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id_hermano, id_rol_hermandad),
    FOREIGN KEY (id_hermano) REFERENCES colegiado_auth(id),
    FOREIGN KEY (id_rol_hermandad) REFERENCES roles(id)
);
```

---

## 🔄 **MAPEO DE CONCEPTOS**

### **Sistema Actual → Sistema Hermandad**

| **Concepto Colegio** | **Concepto Hermandad** | **Implementación** |
|---------------------|------------------------|-------------------|
| `colegiado_auth` | `Hermanos` | Extensión con `id_categoria` y `fecha_ingreso` |
| `colegiado_data` | `Personas` | Extensión con campos adicionales de hermandad |
| `colegiado_estado` | `PadronGeneral` | Extensión con `observaciones` |
| Rol único | Roles múltiples | Nueva tabla `HermanoRoles` |
| Código de colegiado | Número de hermano | Reutilización del campo `codigo` |
| Estado habilitado | Estado en padrón | Mapeo directo |

### **Flujo de Registro Propuesto para Hermanos**

#### **1. Mantener Compatibilidad**
```sql
-- El flujo actual se mantiene, pero se extiende:
BEGIN TRANSACTION;

-- Registro base (igual que antes)
INSERT INTO colegiado_auth (..., id_categoria, fecha_ingreso)
VALUES (..., categoria_hermano_id, fecha_ingreso_hermandad);

INSERT INTO colegiado_data (..., direccion, telefono, email, fecha_ingreso, estado)
VALUES (..., direccion_hermandad, telefono_hermandad, email_hermandad, fecha_ingreso, 'ACTIVO');

INSERT INTO colegiado_estado (..., observaciones)
VALUES (..., 'Registro como hermano de la hermandad');

-- Nuevos registros específicos de hermandad
INSERT INTO HermanoRoles (id_hermano, id_rol_hermandad)
VALUES (colegiado_id, rol_hermandad_id);

COMMIT;
```

#### **2. Vistas de Compatibilidad**
```sql
-- Vista para mantener compatibilidad con frontend actual
CREATE VIEW Usuarios AS
SELECT 
    u.id AS id_usuario,
    u.username,
    u.password,
    u.active AS activo
FROM users u;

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
```

---

## 🎯 **RECOMENDACIONES DE IMPLEMENTACIÓN**

### **✅ Enfoque Recomendado: Híbrido (BD-Hybrud-Colegios-HSMA.sql)**

#### **Ventajas:**
1. **Preserva Inversión**: No se pierde el trabajo actual
2. **Compatibilidad**: El frontend actual sigue funcionando
3. **Extensibilidad**: Añade funcionalidades sin romper lo existente
4. **Migración Gradual**: Permite implementación por fases

#### **Fases de Implementación:**

**Fase 1: Extensiones Base**
```sql
-- Añadir campos de hermandad a tablas existentes
ALTER TABLE colegiado_data ADD COLUMN direccion VARCHAR(200);
ALTER TABLE colegiado_auth ADD COLUMN id_categoria CHAR(36);
CREATE TABLE CategoriasHermano (...);
```

**Fase 2: Funcionalidades Específicas**
```sql
-- Añadir roles múltiples y padrón extendido
CREATE TABLE HermanoRoles (...);
ALTER TABLE colegiado_estado ADD COLUMN observaciones TEXT;
```

**Fase 3: Frontend Adaptativo**
- Variable de configuración: `SYSTEM_MODE = 'colegio' | 'hermandad' | 'hibrido'`
- Componentes condicionales según el modo
- Terminología adaptativa (Colegiado/Hermano)

### **🔧 Modificaciones al Flujo Actual**

#### **Backend (API)**
```typescript
// Extender CrearColegiadoRequest
interface CrearHermanoRequest extends CrearColegiadoRequest {
  categoria_hermano?: string;
  fecha_ingreso_hermandad?: string;
  roles_hermandad?: string[];
  observaciones_padron?: string;
}
```

#### **Frontend (Componentes)**
```vue
<!-- Campos adicionales en crear.vue -->
<div v-if="systemMode === 'hermandad' || systemMode === 'hibrido'">
  <select v-model="formData.categoria_hermano">
    <option value="">Seleccionar categoría de hermano</option>
    <option v-for="cat in categoriasHermano" :value="cat.id">
      {{ cat.nombre }}
    </option>
  </select>
  
  <input 
    type="date" 
    v-model="formData.fecha_ingreso_hermandad"
    placeholder="Fecha de ingreso a la hermandad"
  />
</div>
```

---

## 📊 **IMPACTO EN EL SISTEMA ACTUAL**

### **✅ Sin Impacto (Mantiene Funcionalidad)**
- Registro de colegiados existente
- Búsqueda y listado actual
- Autenticación y autorización
- Reportes básicos

### **🔄 Requiere Adaptación**
- Formulario de registro (campos adicionales opcionales)
- Perfil de usuario (mostrar categoría de hermano)
- Reportes (incluir datos de hermandad)
- Búsqueda avanzada (filtrar por categoría)

### **➕ Nuevas Funcionalidades**
- Gestión de categorías de hermanos
- Asignación de roles múltiples
- Padrón extendido con observaciones
- Reportes específicos de hermandad

---

## 🎯 **CONCLUSIÓN**

El enfoque híbrido propuesto en `BD-Hybrud-Colegios-HSMA.sql` es la **mejor opción** porque:

1. **Preserva el sistema actual** completamente funcional
2. **Añade capacidades de hermandad** sin romper lo existente  
3. **Permite migración gradual** y sin riesgos
4. **Mantiene compatibilidad** con el frontend actual
5. **Facilita el mantenimiento** al tener una sola base de código

La implementación se puede realizar **por fases**, comenzando con las extensiones básicas y añadiendo funcionalidades específicas de hermandad de manera incremental.

---

## 🏗️ **NUEVA ESTRUCTURA JERÁRQUICA DE CATEGORÍAS**

### **📋 Categorías de Hermanos Proporcionadas por la Hermandad**

La hermandad ha proporcionado una estructura compleja de categorías con **múltiples niveles jerárquicos**:

```
Categorías de Hermanos:
├── 👶 niños/jóvenes (sin pagos, categoría especial)
├── 🎯 aspirantes (categoría de ingreso por defecto)
├── ✅ hermanos activos
├── 🎵 cuadrillas cantoras
├── 🔥 cuadrillas saumadoras
├── 📦 cuadrillas cargadores
│   ├── Cuadrilla 1
│   │   ├── Delegado
│   │   ├── Sub Delegado
│   │   ├── Capataz
│   │   ├── Secretario
│   │   └── Cargador
│   ├── Cuadrilla 2
│   │   └── [mismos roles...]
│   └── ... hasta Cuadrilla 37
├── 🎺 cuadrillas banda
│   ├── Metales
│   │   ├── Trombón
│   │   ├── Trompeta
│   │   └── [otros instrumentos...]
│   ├── Maderas
│   │   ├── Flauta
│   │   ├── Clarinete
│   │   └── [otros instrumentos...]
│   └── Percusión
│       ├── Platillos
│       ├── Bombo
│       └── [otros instrumentos...]
├── 🛡️ cuadrillas custodios
└── 👣 cuadrillas descalzas
```

### **🎯 Reglas de Negocio Identificadas**

#### **1. Categoría de Ingreso**
- **Todos los hermanos ingresan como "aspirante"** por defecto
- **"niños/jóvenes"** es una categoría especial (sin pagos, menor jerarquía)
- **"aspirantes"** es el punto de partida para hermanos con obligaciones

#### **2. Múltiples Cargos Simultáneos**
- **Un hermano puede tener 2-3 categorías/cargos simultáneamente**
- Ejemplo: Un hermano puede ser "hermano activo" + "Delegado de Cuadrilla 5" + "Trompeta en Metales"
- **No es un caso excepcional**, sino una situación común

#### **3. Jerarquías Complejas**
- **Categorías principales**: niños/jóvenes, aspirantes, hermanos activos, etc.
- **Subcategorías**: Cuadrilla 1-37, Metales/Maderas/Percusión
- **Roles específicos**: Delegado, Capataz, Trombón, etc.

### **🔧 Desafíos Técnicos Identificados**

#### **❌ Problemas con el Enfoque Inicial**
1. **Categoría única**: El diseño inicial asumía una sola categoría por hermano
2. **Estructura plana**: No consideraba jerarquías de 3-4 niveles
3. **Roles fijos**: No contemplaba roles dinámicos dentro de cuadrillas

#### **✅ Nuevos Requerimientos**
1. **Múltiples categorías por hermano**
2. **Estructura jerárquica de 3-4 niveles**
3. **Gestión dinámica de cuadrillas (1-37)**
4. **Roles específicos por subcategoría**

---

## 🏗️ **PROPUESTA DE ESTRUCTURA DE BASE DE DATOS REVISADA**

### **📊 Modelo de Datos para Categorías Jerárquicas**

```sql
-- Tabla principal de categorías (nivel 1)
CREATE TABLE CategoriasHermano (
    id CHAR(36) PRIMARY KEY DEFAULT (UUID()),
    nombre VARCHAR(100) NOT NULL,              -- 'aspirantes', 'hermanos activos', 'cuadrillas cargadores'
    descripcion VARCHAR(200),
    requiere_pago TINYINT DEFAULT 1,           -- 0 para 'niños/jóvenes'
    es_categoria_ingreso TINYINT DEFAULT 0,    -- 1 para 'aspirantes'
    nivel_jerarquia INT DEFAULT 1,             -- 1=principal, 2=subcategoría, 3=rol
    categoria_padre_id CHAR(36) NULL,          -- FK a categoría padre
    orden_display INT DEFAULT 0,               -- Para ordenar en UI
    activa TINYINT DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (categoria_padre_id) REFERENCES CategoriasHermano(id)
);

-- Tabla para cuadrillas dinámicas (1-37)
CREATE TABLE CuadrillasCargadores (
    id CHAR(36) PRIMARY KEY DEFAULT (UUID()),
    numero_cuadrilla INT NOT NULL,             -- 1, 2, 3... 37
    nombre VARCHAR(100),                       -- 'Cuadrilla 1', 'Cuadrilla 2'
    descripcion TEXT,
    activa TINYINT DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY unique_numero (numero_cuadrilla)
);

-- Tabla para instrumentos de banda
CREATE TABLE InstrumentosBanda (
    id CHAR(36) PRIMARY KEY DEFAULT (UUID()),
    nombre VARCHAR(100) NOT NULL,              -- 'Trombón', 'Flauta', 'Platillos'
    tipo_instrumento ENUM('Metales', 'Maderas', 'Percusión') NOT NULL,
    descripcion VARCHAR(200),
    activo TINYINT DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabla de asignaciones múltiples (relación many-to-many)
CREATE TABLE HermanoCategorias (
    id CHAR(36) PRIMARY KEY DEFAULT (UUID()),
    hermano_id CHAR(36) NOT NULL,              -- FK a colegiado_auth.id
    categoria_id CHAR(36) NOT NULL,            -- FK a CategoriasHermano.id
    cuadrilla_id CHAR(36) NULL,                -- FK a CuadrillasCargadores.id (opcional)
    instrumento_id CHAR(36) NULL,              -- FK a InstrumentosBanda.id (opcional)
    rol_especifico VARCHAR(100),               -- 'Delegado', 'Capataz', 'Secretario', 'Cargador'
    fecha_asignacion DATE NOT NULL,
    fecha_fin DATE NULL,                       -- Para historial de cambios
    activa TINYINT DEFAULT 1,
    observaciones TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (hermano_id) REFERENCES colegiado_auth(id),
    FOREIGN KEY (categoria_id) REFERENCES CategoriasHermano(id),
    FOREIGN KEY (cuadrilla_id) REFERENCES CuadrillasCargadores(id),
    FOREIGN KEY (instrumento_id) REFERENCES InstrumentosBanda(id),
    INDEX idx_hermano_activa (hermano_id, activa),
    INDEX idx_categoria_activa (categoria_id, activa)
);
```

### **📋 Datos Iniciales Propuestos**

```sql
-- Insertar categorías principales
INSERT INTO CategoriasHermano (id, nombre, descripcion, requiere_pago, es_categoria_ingreso, nivel_jerarquia) VALUES
(UUID(), 'niños/jóvenes', 'Categoría especial sin obligaciones de pago', 0, 0, 1),
(UUID(), 'aspirantes', 'Categoría de ingreso por defecto', 1, 1, 1),
(UUID(), 'hermanos activos', 'Hermanos con plenos derechos y obligaciones', 1, 0, 1),
(UUID(), 'cuadrillas cantoras', 'Hermanos dedicados al canto', 1, 0, 1),
(UUID(), 'cuadrillas saumadoras', 'Hermanos encargados del sahumerio', 1, 0, 1),
(UUID(), 'cuadrillas cargadores', 'Hermanos cargadores organizados en cuadrillas', 1, 0, 1),
(UUID(), 'cuadrillas banda', 'Hermanos músicos de la banda', 1, 0, 1),
(UUID(), 'cuadrillas custodios', 'Hermanos encargados de la custodia', 1, 0, 1),
(UUID(), 'cuadrillas descalzas', 'Hermanos que participan descalzos', 1, 0, 1);

-- Insertar cuadrillas de cargadores (1-37)
INSERT INTO CuadrillasCargadores (id, numero_cuadrilla, nombre) 
SELECT UUID(), n, CONCAT('Cuadrilla ', n)
FROM (SELECT 1 as n UNION SELECT 2 UNION SELECT 3 UNION ... UNION SELECT 37) numbers;

-- Insertar instrumentos de banda
INSERT INTO InstrumentosBanda (id, nombre, tipo_instrumento) VALUES
-- Metales
(UUID(), 'Trombón', 'Metales'),
(UUID(), 'Trompeta', 'Metales'),
(UUID(), 'Tuba', 'Metales'),
-- Maderas  
(UUID(), 'Flauta', 'Maderas'),
(UUID(), 'Clarinete', 'Maderas'),
(UUID(), 'Saxofón', 'Maderas'),
-- Percusión
(UUID(), 'Platillos', 'Percusión'),
(UUID(), 'Bombo', 'Percusión'),
(UUID(), 'Tambor', 'Percusión');
---

## 🔄 **FLUJO DE REGISTRO ACTUALIZADO**

### **🎯 Registro de Nuevo Hermano**

#### **1. Proceso de Registro Base (Sin Cambios)**
```sql
BEGIN TRANSACTION;

-- Insertar autenticación (igual que antes)
INSERT INTO colegiado_auth (id, email, username, password, active, role_id, email_verified)
VALUES (@hermano_id, @email, @username, @hashed_password, 1, @role_id, 0);

-- Insertar datos personales (igual que antes)
INSERT INTO colegiado_data (colegiado_id, nombres, apellidos, dni, ...)
VALUES (@hermano_id, @nombres, @apellidos, @dni, ...);

-- Insertar estado inicial (igual que antes)
INSERT INTO colegiado_estado (colegiado_id, fecha_documento, ultima_fecha_pago, codigo, concepto, habilitado)
VALUES (@hermano_id, CURRENT_DATE, CURRENT_DATE, 'NUEVO', 'Registro Inicial', 1);
```

#### **2. Asignación de Categoría por Defecto (NUEVO)**
```sql
-- Llamar al procedimiento almacenado para asignar categoría base automáticamente
CALL AsignarCategoriaBase(@hermano_id);

COMMIT;
```

### **🔧 APIs Backend Implementadas**

#### **📋 Gestión de Categorías**
- `GET /api/hermanos/categorias` - Obtener todas las categorías
- `GET /api/hermanos/categorias/cuadrillas` - Obtener cuadrillas disponibles
- `GET /api/hermanos/categorias/instrumentos` - Obtener instrumentos de banda

#### **👥 Gestión de Asignaciones**
- `POST /api/hermanos/asignaciones` - Asignar nueva categoría a hermano
- `GET /api/hermanos/asignaciones/[colegiado_id]` - Ver asignaciones de un hermano
- `DELETE /api/hermanos/asignaciones/[id]` - Finalizar una asignación

### **⚡ Procedimientos Almacenados**

#### **AsignarCategoriaBase(colegiado_id)**
```sql
-- Asigna automáticamente la categoría base según la edad:
-- - Menores de 18: 'niños/jóvenes'
-- - 18 años o más: 'aspirantes'
```

#### **AscenderPorEdad()**
```sql
-- Ejecutar periódicamente para ascender automáticamente
-- hermanos de 'niños/jóvenes' a 'aspirantes' al cumplir 18 años
```

---

## 🎯 **SISTEMA DE CATEGORIZACIÓN**

### **📊 Estructura de Categorías**

#### **🔹 Categorías Base (Obligatorias)**
1. **niños/jóvenes** - Menores de 18 años (sin pago)
2. **aspirantes** - Categoría base obligatoria (18+ años)
3. **hermanos activos** - Hermanos con plenos derechos

#### **🔸 Especializaciones (Opcionales y Múltiples)**
1. **cuadrillas cantoras** - Hermanos dedicados al canto
2. **cuadrillas saumadoras** - Hermanos del sahumerio
3. **cuadrillas cargadores** - 37 cuadrillas numeradas (1-37)
   - Roles: Delegado, Capataz, Hermano
4. **cuadrillas banda** - Músicos por instrumento
   - **Metales**: Trombón, Trompeta, Tuba, Bombardino, Fliscorno
   - **Maderas**: Flauta, Clarinete, Saxofón Alto/Tenor, Oboe
   - **Percusión**: Platillos, Bombo, Tambor, Caja, Timbales
5. **cuadrillas custodios** - Seguridad y custodia
6. **cuadrillas descalzas** - Participación descalza

#### **🔸 Cargos Administrativos**
1. **tesorero** - Cargo administrativo
2. **secretario** - Cargo administrativo  
3. **vocal** - Cargo administrativo

### **📋 Reglas de Negocio Implementadas**

#### **✅ Asignación Automática**
- **Todos los nuevos hermanos** ingresan como **"aspirantes"** (18+ años)
- **Menores de 18** ingresan como **"niños/jóvenes"**
- **Ascensión automática** a "aspirantes" al cumplir 18 años

#### **✅ Múltiples Categorías Simultáneas**
- Un hermano puede tener **2-3 categorías activas** simultáneamente
- **Ejemplo**: "aspirantes" + "cuadrillas cargadores" + "tesorero"
- **Categoría base siempre presente**: "aspirantes" nunca se elimina

#### **✅ Especialización Directa**
- Desde "aspirantes" se puede pasar **directamente** a cualquier especialización
- **No hay escalamiento jerárquico** obligatorio
- **Flexibilidad total** en asignaciones según necesidades

#### **✅ Historial Completo**
- **Todas las asignaciones** se mantienen en historial
- **Fechas de inicio y fin** para cada categoría
- **Observaciones** y **responsable** de cada cambio
- **Auditoría completa** de movimientos

---

## 🚀 **IMPLEMENTACIÓN COMPLETADA**

### **✅ Tareas Realizadas**

1. **✅ Definición de Tablas** - Nomenclatura `colegiado_[nombre]`
2. **✅ Scripts SQL** - Migración completa con datos iniciales
3. **✅ Flujo de Registro** - Asignación automática de categoría base
4. **✅ APIs Backend** - Gestión completa de categorías y asignaciones
5. **✅ Documentación** - Actualizada con estructura final

### **🎯 Beneficios del Sistema**

#### **🔹 Flexibilidad**
- **Sin jerarquías rígidas** - Especialización directa desde "aspirantes"
- **Múltiples roles simultáneos** - Hasta 3 categorías activas
- **Gestión dinámica** - Fácil asignación y remoción de roles

#### **🔹 Escalabilidad**
- **Cuadrillas dinámicas** - Fácil agregar nuevas cuadrillas
- **Instrumentos configurables** - Nuevos instrumentos sin cambios de código
- **Categorías extensibles** - Nuevas especializaciones cuando sea necesario

#### **🔹 Auditabilidad**
- **Historial completo** - Todas las asignaciones registradas
- **Trazabilidad** - Quién, cuándo y por qué de cada cambio
- **Reportes detallados** - Estadísticas y análisis de permanencia

#### **🔹 Compatibilidad**
- **Sin cambios en tablas existentes** - `colegiado_auth`, `colegiado_data`, `colegiado_estado`
- **Integración transparente** - Funciona con el sistema actual
- **Migración segura** - Nuevas tablas independientes

---

## 📝 **PRÓXIMOS PASOS SUGERIDOS**

### **🔧 Implementación Técnica**
1. **Ejecutar migración SQL** - Crear tablas en base de datos
2. **Probar APIs** - Verificar funcionamiento de endpoints
3. **Desarrollar frontend** - Interfaces para gestión de categorías
4. **Configurar tareas automáticas** - Ejecutar `AscenderPorEdad()` periódicamente

### **👥 Gestión Operativa**
1. **Capacitar administradores** - Uso del nuevo sistema
2. **Migrar hermanos existentes** - Asignar categorías actuales
3. **Definir procesos** - Flujos de aprobación para nuevas asignaciones
4. **Establecer reportes** - Dashboards y estadísticas regulares
```sql
-- Ejemplo: Asignar hermano a Cuadrilla 5 como Delegado
INSERT INTO HermanoCategorias (id, hermano_id, categoria_id, cuadrilla_id, rol_especifico, fecha_asignacion)
VALUES (
    UUID(), 
    @hermano_id, 
    (SELECT id FROM CategoriasHermano WHERE nombre = 'cuadrillas cargadores'),
    (SELECT id FROM CuadrillasCargadores WHERE numero_cuadrilla = 5),
    'Delegado',
    CURRENT_DATE
);
```

#### **Asignar Instrumento en Banda**
```sql
-- Ejemplo: Asignar hermano como Trompeta en Metales
INSERT INTO HermanoCategorias (id, hermano_id, categoria_id, instrumento_id, fecha_asignacion)
VALUES (
    UUID(),
    @hermano_id,
    (SELECT id FROM CategoriasHermano WHERE nombre = 'cuadrillas banda'),
    (SELECT id FROM InstrumentosBanda WHERE nombre = 'Trompeta'),
    CURRENT_DATE
);
```

### **📊 Consultas para Múltiples Categorías**

#### **Ver Todas las Categorías de un Hermano**
```sql
SELECT 
    cd.nombres,
    cd.apellidos,
    cat.nombre as categoria,
    cc.nombre as cuadrilla,
    ib.nombre as instrumento,
    hc.rol_especifico,
    hc.fecha_asignacion
FROM colegiado_data cd
JOIN HermanoCategorias hc ON cd.colegiado_id = hc.hermano_id
JOIN CategoriasHermano cat ON hc.categoria_id = cat.id
LEFT JOIN CuadrillasCargadores cc ON hc.cuadrilla_id = cc.id
LEFT JOIN InstrumentosBanda ib ON hc.instrumento_id = ib.id
WHERE cd.colegiado_id = @hermano_id 
  AND hc.activa = 1
ORDER BY hc.fecha_asignacion;
```

#### **Buscar Hermanos por Categoría Específica**
```sql
-- Buscar todos los Delegados de cuadrillas cargadores
SELECT 
    cd.nombres,
    cd.apellidos,
    cc.nombre as cuadrilla
FROM colegiado_data cd
JOIN HermanoCategorias hc ON cd.colegiado_id = hc.hermano_id
JOIN CategoriasHermano cat ON hc.categoria_id = cat.id
JOIN CuadrillasCargadores cc ON hc.cuadrilla_id = cc.id
WHERE cat.nombre = 'cuadrillas cargadores'
  AND hc.rol_especifico = 'Delegado'
  AND hc.activa = 1;
```

---

## 🎯 **IMPACTO EN EL FRONTEND**

### **🔧 Modificaciones Requeridas**

#### **1. Formulario de Registro**
- **Mantener simplicidad**: Solo mostrar categoría "aspirante" por defecto
- **Campo oculto**: Asignación automática de categoría de ingreso
- **Sin complejidad adicional** en el registro inicial

#### **2. Gestión de Categorías (Nueva Funcionalidad)**
- **Página dedicada**: `/hermanos/[id]/categorias`
- **Interfaz para múltiples asignaciones**
- **Selector jerárquico**: Categoría → Subcategoría → Rol
- **Historial de cambios**

#### **3. Búsqueda y Filtros**
- **Filtros por categoría principal**
- **Filtros por cuadrilla específica**
- **Filtros por instrumento**
- **Búsqueda por rol específico**

### **📱 Componentes Nuevos Requeridos**

```vue
<!-- CategoriasHermanoManager.vue -->
<template>
  <div class="categorias-manager">
    <h3>Categorías del Hermano</h3>
    
    <!-- Categorías actuales -->
    <div class="categorias-actuales">
      <div v-for="categoria in categoriasActuales" :key="categoria.id" class="categoria-item">
        <span>{{ categoria.nombre_completo }}</span>
        <button @click="removerCategoria(categoria.id)">Remover</button>
      </div>
    </div>
    
    <!-- Agregar nueva categoría -->
    <div class="agregar-categoria">
      <select v-model="nuevaCategoria.categoria_id">
        <option value="">Seleccionar categoría</option>
        <option v-for="cat in categoriasDisponibles" :value="cat.id">
          {{ cat.nombre }}
        </option>
      </select>
      
      <!-- Subcategorías dinámicas -->
      <select v-if="mostrarCuadrillas" v-model="nuevaCategoria.cuadrilla_id">
        <option value="">Seleccionar cuadrilla</option>
        <option v-for="cuad in cuadrillasDisponibles" :value="cuad.id">
          {{ cuad.nombre }}
        </option>
      </select>
      
      <select v-if="mostrarInstrumentos" v-model="nuevaCategoria.instrumento_id">
        <option value="">Seleccionar instrumento</option>
        <option v-for="inst in instrumentosDisponibles" :value="inst.id">
          {{ inst.nombre }} ({{ inst.tipo_instrumento }})
        </option>
      </select>
      
      <select v-if="mostrarRoles" v-model="nuevaCategoria.rol_especifico">
        <option value="">Seleccionar rol</option>
        <option value="Delegado">Delegado</option>
        <option value="Sub Delegado">Sub Delegado</option>
        <option value="Capataz">Capataz</option>
        <option value="Secretario">Secretario</option>
        <option value="Cargador">Cargador</option>
      </select>
      
      <button @click="agregarCategoria">Agregar</button>
    </div>
  </div>
</template>
```

---

## 🎯 **CONCLUSIONES Y PRÓXIMOS PASOS**

### **✅ Solución Propuesta**
1. **Estructura jerárquica flexible** que maneja 3-4 niveles
2. **Múltiples categorías simultáneas** por hermano
3. **Categoría de ingreso automática** ("aspirante")
4. **Gestión dinámica** de cuadrillas e instrumentos
5. **Historial completo** de cambios de categoría

### **🔧 Implementación Recomendada**
1. **Fase 1**: Implementar estructura de base de datos
2. **Fase 2**: Migrar registros existentes a "aspirante"
3. **Fase 3**: Desarrollar interfaz de gestión de categorías
4. **Fase 4**: Implementar búsquedas y reportes avanzados

### **⚠️ Consideraciones Importantes**
- **Complejidad controlada**: El registro inicial sigue siendo simple
- **Flexibilidad máxima**: Permite cualquier combinación de categorías
- **Escalabilidad**: Fácil agregar nuevas cuadrillas o instrumentos
- **Auditoría completa**: Historial de todos los cambios