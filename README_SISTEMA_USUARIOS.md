# 🚀 Guía Rápida - Sistema de Gestión de Usuarios

## ✅ Instalación Completada

Se han creado e instalado los siguientes componentes:

### Backend (18 archivos)
- ✅ 9 endpoints de Eventos (salones, solicitudes, aprobaciones)
- ✅ 7 endpoints de Usuarios (CRUD completo)
- ✅ 1 endpoint de Roles
- ✅ 1 script SQL de inicialización

### Frontend (5 archivos)
- ✅ Página de gestión de usuarios (`/admin/usuarios`)
- ✅ Composable usePermissions
- ✅ Middleware role-permissions
- ✅ Middleware superadmin
- ✅ AppHeader actualizado con enlace a usuarios

### Base de Datos
- ✅ bcrypt instalado para encriptación
- ✅ Script SQL listo para ejecutar

---

## 📋 Pasos para Activar el Sistema

### 1. Inicializar Base de Datos

```bash
# Opción A: Desde terminal
psql -U postgres -d hsmaqp < scripts/db/init_roles_permissions.sql

# Opción B: Desde Supabase SQL Editor
# Abrir: https://app.supabase.com/project/[your-project]/sql
# Copiar y pegar el contenido de: scripts/db/init_roles_permissions.sql
# Ejecutar
```

### 2. Crear Usuario Superadministrador

```sql
-- Primero obtener el ID del rol de Superadministrador
SELECT id FROM roles WHERE name = 'Superadministrador';

-- Luego crear el usuario (reemplazar <role_id> con el ID obtenido)
INSERT INTO usuarios (name, email, username, password, role_id, activo)
VALUES (
  'Administrador Principal',
  'admin@hsmaqp.org',
  'admin',
  '$2b$10$YourHashedPasswordHere',  -- Generar con bcrypt
  '<role_id>',
  true
);
```

**Para generar el hash de contraseña:**

```javascript
// Ejecutar en Node.js o en la consola del navegador
const bcrypt = require('bcrypt');
const password = 'tu_contraseña_segura';
const hash = await bcrypt.hash(password, 10);
console.log(hash);
```

O usar el endpoint POST /api/usuarios para crear el primer usuario.

### 3. Iniciar Servidor

```bash
npm run dev
```

### 4. Acceder al Sistema

1. Ir a: `http://localhost:3000/login`
2. Iniciar sesión con el usuario Superadministrador
3. En el menú de usuario (esquina superior derecha), hacer clic en "Gestión de Usuarios"
4. Crear usuarios adicionales con diferentes roles

---

## 🎯 Primeros Pasos

### Crear Usuarios para cada Rol

1. **Mayordomo:**
   - Nombre: Juan Mayoría
   - Email: mayordomo@hsmaqp.org
   - Rol: Mayordomo
   - Acceso: Todos los módulos excepto gestión de usuarios

2. **Secretaria:**
   - Nombre: María Secretaría
   - Email: secretaria@hsmaqp.org
   - Rol: Secretaria
   - Acceso: Hermanos, Secretaría, Eventos, Asistencias, Certificados

3. **Tesorero:**
   - Nombre: Carlos Finanzas
   - Email: tesorero@hsmaqp.org
   - Rol: Tesorero
   - Acceso: Egresos, Ingresos, Inventario, Reportes

### Probar Permisos

1. Cerrar sesión
2. Iniciar sesión con cada usuario
3. Verificar que solo vean los módulos permitidos
4. Intentar acceder a rutas restringidas (debe redirigir al dashboard)

---

## 🔐 Matriz de Permisos Rápida

| Módulo | Superadmin | Mayordomo | Secretaria | Tesorero |
|--------|------------|-----------|------------|----------|
| Usuarios | ✅ | ❌ | ❌ | ❌ |
| Dashboard | ✅ | ✅ | ✅ | ✅ |
| Hermanos | ✅ | ✅ | ✅ | ❌ |
| Secretaría | ✅ | ✅ | ✅ | ❌ |
| Eventos | ✅ | ✅ | ✅ | ❌ |
| Asistencias | ✅ | ✅ | ✅ | ❌ |
| Certificados | ✅ | ✅ | ✅ | ❌ |
| Egresos | ✅ | ✅ | ❌ | ✅ |
| Ingresos | ✅ | ✅ | ❌ | ✅ |
| Inventario | ✅ | ✅ | ❌ | ✅ |
| Reportes | ✅ | ✅ | ❌ | ✅ |

---

## 🧪 Testing Rápido

### Test 1: Crear Usuario
```bash
curl -X POST "http://localhost:3000/api/usuarios" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Usuario Prueba",
    "email": "prueba@example.com",
    "password": "password123",
    "role_id": "<role_id>"
  }'
```

### Test 2: Listar Usuarios
```bash
curl -X GET "http://localhost:3000/api/usuarios?page=1&limit=10"
```

### Test 3: Listar Roles
```bash
curl -X GET "http://localhost:3000/api/roles"
```

---

## 📚 Documentación Completa

Para información detallada, ver:
- **DOCUMENTACION_SISTEMA_USUARIOS.md** - Documentación completa (1000+ líneas)
- Incluye: endpoints, permisos, testing, troubleshooting, etc.

---

## 🆘 Problemas Comunes

### "Cannot find module bcrypt"
```bash
npm install bcrypt @types/bcrypt
```

### "Access denied" al navegar
- Verificar que el usuario tenga un rol asignado
- Revisar permisos en `usePermissions.ts`
- Verificar middleware en la ruta

### "Email already exists"
- Usar un email único
- Verificar si el usuario ya existe antes de crear

---

## 📞 Soporte

Para problemas o preguntas:
1. Revisar DOCUMENTACION_SISTEMA_USUARIOS.md
2. Verificar logs del servidor
3. Consultar con el equipo de desarrollo

---

**Sistema listo para producción** ✅
