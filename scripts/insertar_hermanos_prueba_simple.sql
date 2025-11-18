-- Script simplificado para insertar 2 hermanos de prueba
-- Asegúrate de tener las categorías creadas primero

-- 1. Hermano ACTIVO (Juan Carlos Pérez)
INSERT INTO colegiado_data (
  colegiado_id,
  codigo,
  dni,
  nombres,
  apellidos,
  sexo,
  email,
  celular,
  estado,
  fecha_colegiacion
) VALUES (
  '550e8400-e29b-41d4-a716-446655440001',
  'H001',
  '12345678',
  'Juan Carlos',
  'Pérez Rodríguez',
  'M',
  'juan.perez@hermandad.com',
  '987654321',
  'activo',
  '2024-01-15'
);

-- 2. Hermano ACTIVO - Cargador (Miguel Ángel García)
INSERT INTO colegiado_data (
  colegiado_id,
  codigo,
  dni,
  nombres,
  apellidos,
  sexo,
  email,
  celular,
  estado,
  fecha_colegiacion
) VALUES (
  '550e8400-e29b-41d4-a716-446655440002',
  'H002',
  '87654321',
  'Miguel Ángel',
  'García Torres',
  'M',
  'miguel.garcia@hermandad.com',
  '912345678',
  'activo',
  '2024-02-20'
);

-- 3. Crear categoría HERMANO si no existe
INSERT IGNORE INTO colegiado_categorias (
  id,
  nombre,
  denominacion,
  tipo_clasificacion,
  es_categoria_base,
  activo
) VALUES (
  '650e8400-e29b-41d4-a716-446655440001',
  'Hermano',
  'Hermano de la Hermandad',
  'PRINCIPAL',
  1,
  1
);

-- 4. Crear categoría CARGADOR si no existe
INSERT IGNORE INTO colegiado_categorias (
  id,
  nombre,
  denominacion,
  tipo_clasificacion,
  es_categoria_base,
  activo
) VALUES (
  '650e8400-e29b-41d4-a716-446655440002',
  'Cargador',
  'Cargador de Procesión',
  'PRINCIPAL',
  1,
  1
);

-- 5. Crear Cuadrilla 1 de Cargadores si no existe
INSERT IGNORE INTO colegiado_cuadrillas (
  id,
  numero_cuadrilla,
  nombre,
  descripcion,
  categoria_id,
  activa
) VALUES (
  '750e8400-e29b-41d4-a716-446655440001',
  1,
  'Cuadrilla 1 - Cargadores',
  'Primera cuadrilla de cargadores',
  '650e8400-e29b-41d4-a716-446655440002',
  1
);

-- 6. Asignar categoría HERMANO a Juan Carlos
INSERT INTO colegiado_asignaciones (
  colegiado_id,
  categoria_id,
  fecha_asignacion,
  activo
) VALUES (
  '550e8400-e29b-41d4-a716-446655440001',
  '650e8400-e29b-41d4-a716-446655440001',
  NOW(),
  1
);

-- 7. Asignar categoría CARGADOR + Cuadrilla 1 a Miguel Ángel
INSERT INTO colegiado_asignaciones (
  colegiado_id,
  categoria_id,
  cuadrilla_id,
  fecha_asignacion,
  activo
) VALUES (
  '550e8400-e29b-41d4-a716-446655440002',
  '650e8400-e29b-41d4-a716-446655440002',
  '750e8400-e29b-41d4-a716-446655440001',
  NOW(),
  1
);

-- 8. Verificar los datos insertados
SELECT 
  cd.codigo,
  cd.nombres,
  cd.apellidos,
  cd.dni,
  cd.email,
  cd.celular,
  cd.estado,
  cc.nombre as categoria,
  cq.nombre as cuadrilla
FROM colegiado_data cd
LEFT JOIN colegiado_asignaciones ca ON cd.colegiado_id = ca.colegiado_id
LEFT JOIN colegiado_categorias cc ON ca.categoria_id = cc.id
LEFT JOIN colegiado_cuadrillas cq ON ca.cuadrilla_id = cq.id
WHERE cd.dni IN ('12345678', '87654321')
ORDER BY cd.codigo;
