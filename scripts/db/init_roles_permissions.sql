-- Script SQL para crear e inicializar la tabla de roles y permisos

-- Crear tabla de roles si no existe
CREATE TABLE IF NOT EXISTS roles (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    permissions JSONB DEFAULT '[]'::jsonb,
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

-- Crear tabla de usuarios_roles si no existe (para relación muchos a muchos opcional)
CREATE TABLE IF NOT EXISTS usuarios_roles (
    usuario_id UUID REFERENCES usuarios(id) ON DELETE CASCADE,
    role_id UUID REFERENCES roles(id) ON DELETE CASCADE,
    created_at TIMESTAMP DEFAULT NOW(),
    PRIMARY KEY (usuario_id, role_id)
);

-- Añadir columna role_id a usuarios si no existe
ALTER TABLE usuarios ADD COLUMN IF NOT EXISTS role_id UUID REFERENCES roles(id);

-- Insertar los 4 roles principales
INSERT INTO roles (name, description, permissions) VALUES
(
    'Superadministrador',
    'Acceso completo al sistema. Puede gestionar usuarios, asignar roles y acceder a todos los módulos.',
    '["*", "gestionar_usuarios", "asignar_roles", "ver_dashboard", "ver_hermanos", "crear_hermanos", "editar_hermanos", "eliminar_hermanos", "ver_secretaria", "crear_secretaria", "editar_secretaria", "eliminar_secretaria", "ver_eventos", "crear_eventos", "editar_eventos", "eliminar_eventos", "ver_asistencias", "registrar_asistencias", "ver_certificados", "generar_certificados", "ver_egresos", "crear_egresos", "editar_egresos", "eliminar_egresos", "ver_ingresos", "crear_ingresos", "editar_ingresos", "eliminar_ingresos", "ver_inventario", "crear_inventario", "editar_inventario", "eliminar_inventario", "aprobar_movimientos", "ver_reportes", "generar_reportes", "configuracion"]'::jsonb
),
(
    'Mayordomo',
    'Acceso completo a todos los módulos excepto gestión de usuarios. Puede ver, crear, editar y eliminar en todos los módulos operativos.',
    '["ver_dashboard", "ver_hermanos", "crear_hermanos", "editar_hermanos", "eliminar_hermanos", "ver_secretaria", "crear_secretaria", "editar_secretaria", "ver_eventos", "crear_eventos", "editar_eventos", "eliminar_eventos", "ver_asistencias", "registrar_asistencias", "ver_certificados", "generar_certificados", "ver_egresos", "crear_egresos", "editar_egresos", "ver_ingresos", "crear_ingresos", "editar_ingresos", "ver_inventario", "crear_inventario", "editar_inventario", "aprobar_movimientos", "ver_reportes", "generar_reportes", "configuracion"]'::jsonb
),
(
    'Secretaria',
    'Acceso a módulos de hermanos, secretaría, eventos, asistencias y certificados. Puede registrar y gestionar información de hermanos y eventos.',
    '["ver_dashboard", "ver_hermanos", "crear_hermanos", "editar_hermanos", "ver_secretaria", "crear_secretaria", "editar_secretaria", "ver_eventos", "crear_eventos", "editar_eventos", "ver_asistencias", "registrar_asistencias", "ver_certificados", "generar_certificados"]'::jsonb
),
(
    'Tesorero',
    'Acceso exclusivo a módulos financieros: tesorería (egresos/ingresos) e inventario. Puede gestionar finanzas, aprobar movimientos y generar reportes financieros.',
    '["ver_dashboard", "ver_egresos", "crear_egresos", "editar_egresos", "eliminar_egresos", "ver_ingresos", "crear_ingresos", "editar_ingresos", "eliminar_ingresos", "ver_inventario", "crear_inventario", "editar_inventario", "aprobar_movimientos", "ver_reportes", "generar_reportes"]'::jsonb
)
ON CONFLICT (name) DO UPDATE SET
    description = EXCLUDED.description,
    permissions = EXCLUDED.permissions,
    updated_at = NOW();

-- Crear índices para mejor rendimiento
CREATE INDEX IF NOT EXISTS idx_usuarios_role_id ON usuarios(role_id);
CREATE INDEX IF NOT EXISTS idx_usuarios_roles_usuario_id ON usuarios_roles(usuario_id);
CREATE INDEX IF NOT EXISTS idx_usuarios_roles_role_id ON usuarios_roles(role_id);

-- Función para actualizar updated_at automáticamente
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Trigger para roles
DROP TRIGGER IF EXISTS update_roles_updated_at ON roles;
CREATE TRIGGER update_roles_updated_at
    BEFORE UPDATE ON roles
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

-- Crear tabla de solicitudes de eventos si no existe
CREATE TABLE IF NOT EXISTS solicitudes_evento (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    asunto VARCHAR(255) NOT NULL,
    descripcion TEXT,
    fecha DATE NOT NULL,
    inicio TIME NOT NULL,
    fin TIME,
    salon_id UUID REFERENCES salones(id),
    usuario_id UUID REFERENCES usuarios(id) NOT NULL,
    tipo_evento_id UUID,
    requiere_asistencia BOOLEAN DEFAULT false,
    es_publico BOOLEAN DEFAULT false,
    capacidad_maxima INTEGER,
    observaciones TEXT,
    estado VARCHAR(50) DEFAULT 'pendiente', -- pendiente, aprobado, rechazado
    aprobado_por UUID REFERENCES usuarios(id),
    rechazado_por UUID REFERENCES usuarios(id),
    evento_id UUID REFERENCES eventos(id),
    motivo_rechazo TEXT,
    fecha_aprobacion TIMESTAMP,
    fecha_rechazo TIMESTAMP,
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

-- Crear índices para solicitudes_evento
CREATE INDEX IF NOT EXISTS idx_solicitudes_evento_usuario_id ON solicitudes_evento(usuario_id);
CREATE INDEX IF NOT EXISTS idx_solicitudes_evento_salon_id ON solicitudes_evento(salon_id);
CREATE INDEX IF NOT EXISTS idx_solicitudes_evento_estado ON solicitudes_evento(estado);
CREATE INDEX IF NOT EXISTS idx_solicitudes_evento_fecha ON solicitudes_evento(fecha);

-- Trigger para solicitudes_evento
DROP TRIGGER IF EXISTS update_solicitudes_evento_updated_at ON solicitudes_evento;
CREATE TRIGGER update_solicitudes_evento_updated_at
    BEFORE UPDATE ON solicitudes_evento
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

-- Crear tabla de salones si no existe
CREATE TABLE IF NOT EXISTS salones (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    nombre VARCHAR(255) NOT NULL UNIQUE,
    descripcion TEXT,
    capacidad INTEGER DEFAULT 0,
    equipamiento JSONB DEFAULT '[]'::jsonb,
    estado VARCHAR(50) DEFAULT 'disponible', -- disponible, ocupado, mantenimiento
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

-- Crear índices para salones
CREATE INDEX IF NOT EXISTS idx_salones_nombre ON salones(nombre);
CREATE INDEX IF NOT EXISTS idx_salones_estado ON salones(estado);

-- Trigger para salones
DROP TRIGGER IF EXISTS update_salones_updated_at ON salones;
CREATE TRIGGER update_salones_updated_at
    BEFORE UPDATE ON salones
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

-- Insertar salones de ejemplo
INSERT INTO salones (nombre, descripcion, capacidad, equipamiento, estado) VALUES
(
    'Iglesia San Agustín',
    'Templo principal de la hermandad',
    200,
    '["proyector", "sonido", "wifi", "aire_acondicionado"]'::jsonb,
    'disponible'
),
(
    'Salón Santa Mónica',
    'Salón multiusos para reuniones y eventos',
    80,
    '["proyector", "wifi", "pizarra"]'::jsonb,
    'disponible'
),
(
    'Capilla del Señor de los Milagros',
    'Capilla lateral para eventos íntimos',
    50,
    '["sonido"]'::jsonb,
    'disponible'
),
(
    'Patio Central',
    'Espacio abierto para procesiones y eventos grandes',
    300,
    '["sonido", "iluminacion"]'::jsonb,
    'disponible'
),
(
    'Auditorio',
    'Sala de conferencias con capacidad para presentaciones',
    120,
    '["proyector", "sonido", "wifi", "aire_acondicionado", "microfono"]'::jsonb,
    'disponible'
)
ON CONFLICT (nombre) DO NOTHING;

-- Consultas de verificación
SELECT 'Roles creados:' as info;
SELECT name, description FROM roles ORDER BY name;

SELECT 'Salones creados:' as info;
SELECT nombre, capacidad, estado FROM salones ORDER BY nombre;
