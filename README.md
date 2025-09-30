# Sistema de Gestión - Hermandad del Señor de los Milagros (HSMA)

Sistema integral de gestión para la administración de hermanos, colegiados, ingresos, egresos y certificaciones de la Hermandad del Señor de los Milagros de Arequipa.

## Características Principales

### 🙏 **Gestión de Hermanos**
- ✅ Registro y autenticación de hermanos
- ✅ Perfiles con información personal y de contacto
- ✅ Sistema de roles (Administrador, Moderador, Hermano)
- ✅ Gestión de permisos jerárquicos

### 👥 **Gestión de Colegiados**
- ✅ Registro de colegiados con datos completos
- ✅ Búsqueda y filtrado avanzado
- ✅ Historial de certificaciones
- ✅ Estados de membresía activa/inactiva

### 💰 **Control Financiero**
- ✅ Registro de ingresos por conceptos
- ✅ Control de egresos y gastos
- ✅ Métodos de pago múltiples
- ✅ Reportes financieros detallados

### 📋 **Certificaciones**
- ✅ Emisión de certificados de hermandad
- ✅ Validación de documentos
- ✅ Historial de certificaciones emitidas

## Estructura de Base de Datos

### Tabla Principal: `hermanos`
```sql
CREATE TABLE `hermanos` (
  `id` char(36) NOT NULL,
  `username` varchar(50) NOT NULL UNIQUE,
  `email` varchar(100) NOT NULL UNIQUE,
  `password` varchar(255) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `apellido` varchar(100) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `direccion` text,
  `fecha_nacimiento` date DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `role_id` char(36) NOT NULL,
  `created_at` timestamp DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
);
```

### Roles del Sistema
```sql
INSERT INTO `roles` (`id`, `name`, `permissions`) VALUES
('550e8400-e29b-41d4-a716-446655440001', 'admin', '{"admin": true, "moderator": true, "user": true}'),
('550e8400-e29b-41d4-a716-446655440002', 'moderator', '{"moderator": true, "user": true}'),
('550e8400-e29b-41d4-a716-446655440003', 'user', '{"user": true}');
```

## Configuración del Sistema

### Variables de Entorno
```env
# Base de datos
DB_HOST=localhost
DB_PORT=3306
DB_USER=tu_usuario
DB_PASSWORD=tu_contraseña
DB_NAME=hermandad_hsma

# Autenticación
JWT_SECRET=tu_clave_secreta_muy_larga_y_segura
JWT_EXPIRES_IN=24h

# Aplicación
APP_URL=http://localhost:3000
```

### Instalación
```bash
# Instalar dependencias
npm install

# Configurar base de datos
mysql -u tu_usuario -p hermandad_hsma < scripts/init-db.sql

# Configurar variables de entorno
cp .env.example .env
# Editar .env con tus credenciales

# Iniciar servidor de desarrollo
npm run dev
```

## Módulos del Sistema

### 🔐 **Autenticación**
- Login con username o email
- Sesiones seguras con JWT
- Recuperación de contraseñas
- Gestión de permisos por rol

### 👤 **Gestión de Hermanos**
- **Páginas**: `/hermanos`, `/profile`
- **Funciones**: Registro, edición, búsqueda, estados
- **Permisos**: Admin puede gestionar todos, hermanos solo su perfil

### 🎓 **Colegiados**
- **Páginas**: `/colegiados`, `/editarcolegiado`
- **Funciones**: CRUD completo, búsqueda avanzada, certificaciones
- **Datos**: Información personal, académica y de contacto

### 💵 **Ingresos**
- **Páginas**: `/ingresos`
- **Funciones**: Registro de pagos, conceptos, métodos de pago
- **Reportes**: Por fecha, concepto, método de pago

### 💸 **Egresos**
- **Páginas**: `/egresos`
- **Funciones**: Control de gastos, proveedores, conceptos
- **Aprobaciones**: Workflow de autorización por roles

### 📊 **Reportes**
- **Página**: `/reportes`
- **Tipos**: Financieros, membresía, certificaciones
- **Formatos**: PDF, Excel, visualización web

### 📜 **Certificados**
- **Página**: `/certificados`
- **Funciones**: Emisión, validación, historial
- **Formatos**: PDF con firma digital

## Estructura del Proyecto

```
sistema_hsma/
├── app/
│   ├── components/          # Componentes Vue reutilizables
│   ├── composables/         # Lógica de negocio reactiva
│   ├── pages/              # Páginas del sistema
│   │   ├── colegiados/     # Gestión de colegiados
│   │   ├── ingresos/       # Control de ingresos
│   │   ├── admin/          # Panel administrativo
│   │   └── ...
│   ├── middleware/         # Protección de rutas
│   └── layouts/           # Layouts de página
├── server/
│   ├── api/               # Endpoints de la API
│   │   ├── auth/          # Autenticación
│   │   ├── colegiados/    # CRUD colegiados
│   │   ├── ingresos/      # Gestión financiera
│   │   └── ...
│   └── utils/             # Utilidades del servidor
└── scripts/
    ├── init-db.sql        # Inicialización de BD
    └── new_db/            # Scripts de base de datos
```

## Roles y Permisos

### **Administrador**
- Acceso completo al sistema
- Gestión de hermanos y roles
- Configuración del sistema
- Reportes avanzados

### **Moderador**
- Gestión de colegiados
- Registro de ingresos/egresos
- Emisión de certificados
- Reportes básicos

### **Hermano**
- Consulta de información
- Actualización de perfil personal
- Solicitud de certificados

## Comandos Disponibles

```bash
# Desarrollo
npm run dev                 # Servidor de desarrollo
npm run build              # Construir para producción
npm run preview            # Vista previa de producción

# Base de datos
npm run init:db            # Inicializar base de datos
npm run migrate            # Ejecutar migraciones

# Utilidades
npm run generate:jwt       # Generar clave JWT
```

## Tecnologías Utilizadas

- **Frontend**: Nuxt 4, Vue 3, TypeScript, Tailwind CSS
- **Backend**: Nuxt Server API, MySQL/MariaDB
- **Autenticación**: JWT, bcrypt
- **Seguridad**: UUIDs, sesiones seguras, validaciones

## Deployment

### Producción
```bash
# 1. Configurar variables de producción
export JWT_SECRET=$(openssl rand -hex 64)
export DB_HOST=servidor-produccion
export DB_USER=usuario-produccion
export DB_PASSWORD=contraseña-produccion

# 2. Construir aplicación
npm run build

# 3. Iniciar en producción
npm run preview
```

### Seguridad
- HTTPS obligatorio en producción
- Variables de entorno seguras
- Backup automático de base de datos
- Monitoreo de accesos

---

## 📞 Soporte

Para soporte técnico o consultas sobre el sistema, contactar al administrador de la Hermandad del Señor de los Milagros de Arequipa.

**Sistema desarrollado específicamente para la gestión integral de la HSMA**