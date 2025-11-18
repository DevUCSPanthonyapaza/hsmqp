# 🚀 Guía de Deployment - Sistema de Usuarios HSMA

## Paso a Paso para Poner en Producción

---

## ✅ Pre-requisitos

Antes de empezar, asegúrate de tener:

- [x] Node.js instalado (v16 o superior)
- [x] PostgreSQL/Supabase configurado
- [x] bcrypt instalado (`npm install bcrypt @types/bcrypt`)
- [x] Acceso a la base de datos
- [x] Variables de entorno configuradas

---

## 📝 Paso 1: Inicializar Base de Datos

### Opción A: Usando psql (Terminal)

```bash
# Conectar a la base de datos
psql -U postgres -d hsmaqp

# O si usas Supabase:
psql -U postgres.your_project -h db.your_project.supabase.co -p 5432 -d postgres

# Ejecutar el script
\i scripts/db/init_roles_permissions.sql

# Verificar que se crearon los roles
SELECT name, description FROM roles ORDER BY name;

# Verificar que se crearon los salones
SELECT nombre, capacidad FROM salones ORDER BY nombre;
```

### Opción B: Usando Supabase SQL Editor

1. Ir a: https://app.supabase.com/project/[your-project]/sql
2. Copiar el contenido de `scripts/db/init_roles_permissions.sql`
3. Pegar en el editor
4. Hacer clic en "Run" (esquina inferior derecha)
5. Verificar que aparezcan 4 filas en la tabla `roles`

---

## 👤 Paso 2: Crear Usuario Superadministrador

### Opción A: Usando el Endpoint (Recomendado)

```bash
# 1. Primero obtener el ID del rol Superadministrador
curl -X GET "http://localhost:3000/api/roles"

# Copiar el ID del rol "Superadministrador"

# 2. Crear el usuario
curl -X POST "http://localhost:3000/api/usuarios" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Administrador Principal",
    "email": "admin@hsmaqp.org",
    "password": "TuContraseñaSegura123!",
    "username": "admin",
    "role_id": "PEGAR_AQUI_EL_ID_DEL_ROL",
    "activo": true
  }'
```

### Opción B: Directamente en la Base de Datos

```sql
-- 1. Generar hash de contraseña en Node.js primero
-- En terminal de Node:
-- > const bcrypt = require('bcrypt');
-- > bcrypt.hash('TuContraseñaSegura123!', 10).then(console.log);
-- Copiar el hash generado

-- 2. Insertar usuario
INSERT INTO usuarios (
    name, 
    email, 
    username, 
    password, 
    role_id, 
    activo,
    created_at
)
VALUES (
    'Administrador Principal',
    'admin@hsmaqp.org',
    'admin',
    '$2b$10$...hash_generado...',  -- Reemplazar con el hash generado
    (SELECT id FROM roles WHERE name = 'Superadministrador'),
    true,
    NOW()
);

-- 3. Verificar que se creó
SELECT id, name, email, username, role_id, activo 
FROM usuarios 
WHERE email = 'admin@hsmaqp.org';
```

---

## 🔧 Paso 3: Configurar Variables de Entorno

Crear/actualizar archivo `.env`:

```bash
# Supabase
SUPABASE_URL=https://your-project.supabase.co
SUPABASE_KEY=your_anon_key

# Base de datos (si usas conexión directa)
DATABASE_URL=postgresql://postgres:password@localhost:5432/hsmaqp

# Entorno
NODE_ENV=production
```

---

## 🏃 Paso 4: Iniciar el Servidor

### Modo Desarrollo:

```bash
npm run dev
```

### Modo Producción:

```bash
# Compilar
npm run build

# Iniciar con Node
npm run start

# O con PM2 (recomendado para producción)
pm2 start ecosystem.config.js
pm2 save
pm2 startup
```

---

## ✅ Paso 5: Verificar Instalación

### 1. Verificar que el servidor esté corriendo

```bash
curl http://localhost:3000
```

### 2. Verificar endpoint de roles

```bash
curl http://localhost:3000/api/roles
```

Debe retornar:
```json
{
  "success": true,
  "data": [
    {
      "id": "...",
      "name": "Mayordomo",
      "description": "...",
      "permissions": [...]
    },
    // ... otros roles
  ]
}
```

### 3. Login con Superadministrador

1. Ir a: `http://localhost:3000/login`
2. Email: `admin@hsmaqp.org`
3. Contraseña: La que definiste en el Paso 2
4. Hacer clic en "Iniciar Sesión"

### 4. Verificar Acceso a Gestión de Usuarios

1. Click en el avatar (esquina superior derecha)
2. Debe aparecer la opción "Gestión de Usuarios"
3. Click en "Gestión de Usuarios"
4. Debe cargar la página `/admin/usuarios`

---

## 👥 Paso 6: Crear Usuarios de Prueba

### Crear Mayordomo:

1. En `/admin/usuarios`, click en "Nuevo Usuario"
2. Llenar formulario:
   - Nombre: Juan Mayoría
   - Email: mayordomo@hsmaqp.org
   - Contraseña: Password123!
   - Rol: Mayordomo
   - Estado: Activo
3. Click en "Crear Usuario"

### Crear Secretaria:

1. Click en "Nuevo Usuario"
2. Llenar formulario:
   - Nombre: María Secretaría
   - Email: secretaria@hsmaqp.org
   - Contraseña: Password123!
   - Rol: Secretaria
   - Estado: Activo
3. Click en "Crear Usuario"

### Crear Tesorero:

1. Click en "Nuevo Usuario"
2. Llenar formulario:
   - Nombre: Carlos Finanzas
   - Email: tesorero@hsmaqp.org
   - Contraseña: Password123!
   - Rol: Tesorero
   - Estado: Activo
3. Click en "Crear Usuario"

---

## 🧪 Paso 7: Testing de Permisos

### Test 1: Superadministrador

1. Verificar acceso a todos los módulos en el sidebar
2. Navegar a `/admin/usuarios` ✅ Debe funcionar
3. Navegar a `/hermanos` ✅ Debe funcionar
4. Navegar a `/egresos` ✅ Debe funcionar
5. Navegar a `/inventario` ✅ Debe funcionar

### Test 2: Mayordomo

1. Cerrar sesión
2. Login con: mayordomo@hsmaqp.org
3. Verificar que NO aparece "Gestión de Usuarios" en el menú
4. Intentar acceder a `/admin/usuarios` ❌ Debe redirigir a dashboard
5. Navegar a `/hermanos` ✅ Debe funcionar
6. Navegar a `/egresos` ✅ Debe funcionar

### Test 3: Secretaria

1. Cerrar sesión
2. Login con: secretaria@hsmaqp.org
3. Navegar a `/hermanos` ✅ Debe funcionar
4. Navegar a `/eventos` ✅ Debe funcionar
5. Intentar acceder a `/egresos` ❌ Debe redirigir
6. Intentar acceder a `/inventario` ❌ Debe redirigir

### Test 4: Tesorero

1. Cerrar sesión
2. Login con: tesorero@hsmaqp.org
3. Navegar a `/egresos` ✅ Debe funcionar
4. Navegar a `/inventario` ✅ Debe funcionar
5. Intentar acceder a `/hermanos` ❌ Debe redirigir
6. Intentar acceder a `/eventos` ❌ Debe redirigir

---

## 📊 Paso 8: Monitoreo

### Verificar Logs:

```bash
# Si usas PM2
pm2 logs

# O revisar logs del servidor
tail -f logs/application.log
```

### Verificar Base de Datos:

```sql
-- Usuarios creados
SELECT count(*) FROM usuarios;

-- Usuarios por rol
SELECT r.name, COUNT(u.id) as total
FROM roles r
LEFT JOIN usuarios u ON u.role_id = r.id
GROUP BY r.name
ORDER BY r.name;

-- Usuarios activos
SELECT count(*) FROM usuarios WHERE activo = true;
```

---

## 🔒 Paso 9: Seguridad (Producción)

### 1. Cambiar contraseñas por defecto

```bash
# Login como cada usuario y cambiar contraseña
# Ir a: Menú Usuario > Mi Perfil > Cambiar Contraseña
```

### 2. Configurar HTTPS

```bash
# Si usas Nginx
sudo nano /etc/nginx/sites-available/hsmaqp

# Añadir configuración SSL
server {
    listen 443 ssl;
    server_name hsmaqp.org;
    
    ssl_certificate /path/to/cert.pem;
    ssl_certificate_key /path/to/key.pem;
    
    location / {
        proxy_pass http://localhost:3000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }
}
```

### 3. Configurar rate limiting

```typescript
// nuxt.config.ts
export default defineNuxtConfig({
  runtimeConfig: {
    public: {
      apiRateLimit: 100 // requests por minuto
    }
  }
})
```

### 4. Backup automático de BD

```bash
# Crear script de backup
sudo nano /usr/local/bin/backup-hsmaqp.sh

#!/bin/bash
DATE=$(date +%Y%m%d_%H%M%S)
pg_dump -U postgres hsmaqp > /backups/hsmaqp_$DATE.sql
find /backups -name "hsmaqp_*.sql" -mtime +30 -delete

# Dar permisos
sudo chmod +x /usr/local/bin/backup-hsmaqp.sh

# Añadir a crontab (diario a las 2am)
sudo crontab -e
0 2 * * * /usr/local/bin/backup-hsmaqp.sh
```

---

## ✅ Checklist Final

### Pre-Deployment:
- [ ] Script SQL ejecutado correctamente
- [ ] 4 roles creados en la BD
- [ ] 5 salones creados en la BD
- [ ] Usuario Superadministrador creado
- [ ] Variables de entorno configuradas
- [ ] bcrypt instalado

### Post-Deployment:
- [ ] Servidor corriendo sin errores
- [ ] Endpoints respondiendo correctamente
- [ ] Login funciona con Superadministrador
- [ ] Página `/admin/usuarios` accesible
- [ ] Usuarios de prueba creados (Mayordomo, Secretaria, Tesorero)
- [ ] Permisos verificados para cada rol
- [ ] Logs monitoreados
- [ ] HTTPS configurado (producción)
- [ ] Backup automático configurado (producción)
- [ ] Contraseñas por defecto cambiadas

---

## 🆘 Troubleshooting Común

### Error: "Cannot connect to database"

**Solución:**
```bash
# Verificar que PostgreSQL esté corriendo
sudo systemctl status postgresql

# Verificar variables de entorno
echo $DATABASE_URL

# Probar conexión manual
psql -U postgres -d hsmaqp
```

### Error: "bcrypt not found"

**Solución:**
```bash
npm install bcrypt @types/bcrypt
npm run build
```

### Error: "Access denied" al navegar

**Solución:**
1. Verificar que el usuario tiene un rol asignado
2. Ejecutar en BD:
```sql
SELECT u.email, r.name 
FROM usuarios u 
LEFT JOIN roles r ON u.role_id = r.id 
WHERE u.email = 'email_del_usuario';
```
3. Si role es NULL, asignar rol:
```sql
UPDATE usuarios 
SET role_id = (SELECT id FROM roles WHERE name = 'Mayordomo')
WHERE email = 'email_del_usuario';
```

### Error: "Email already exists"

**Causa:** Email duplicado en la BD

**Solución:**
```sql
-- Buscar usuario existente
SELECT * FROM usuarios WHERE email = 'email@example.com';

-- Si es cuenta antigua, desactivar
UPDATE usuarios SET activo = false WHERE email = 'email@example.com';

-- O eliminar si es cuenta de prueba
DELETE FROM usuarios WHERE email = 'email@example.com';
```

---

## 📞 Soporte Técnico

**Documentación:**
- `RESUMEN_EJECUTIVO.md` - Resumen del proyecto
- `DOCUMENTACION_SISTEMA_USUARIOS.md` - Documentación técnica completa
- `README_SISTEMA_USUARIOS.md` - Guía rápida de inicio

**Archivos clave:**
- `/scripts/db/init_roles_permissions.sql` - Script de inicialización
- `/app/pages/admin/usuarios.vue` - Página de gestión
- `/app/composables/usePermissions.ts` - Sistema de permisos

---

## 🎉 ¡Deployment Completado!

Si completaste todos los pasos, tu sistema de usuarios está:

✅ Instalado
✅ Configurado
✅ Seguro
✅ Monitoreado
✅ Listo para producción

**Próximo paso:** Crear usuarios reales y asignar roles según las necesidades de la hermandad.

---

**Desarrollado con ❤️ para la Hermandad del Señor de los Milagros de Arequipa**
