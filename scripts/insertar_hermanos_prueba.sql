-- Script para insertar 2 hermanos de prueba
-- Uno activo (hermano) y otro en cuadrilla de cargadores

-- 1. Insertar primer hermano (ACTIVO)
INSERT INTO colegiado_data (
  colegiado_id,
  codigo,
  dni,
  nombres,
  apellidos,
  sexo,
  email,
  telefono,
  celular,
  estado,
  fecha_colegiacion,
  created_at
) VALUES (
  UUID(),
  'H001',
  '12345678',
  'Juan Carlos',
  'Pérez Rodríguez',
  'M',
  'juan.perez@hermandad.com',
  '054-123456',
  '987654321',
  'activo',
  '2024-01-15',
  NOW()
);

-- Obtener el ID del hermano recién insertado
SET @hermano1_id = (SELECT colegiado_id FROM colegiado_data WHERE dni = '12345678' LIMIT 1);

-- Asignar categoría de HERMANO al primer hermano
SET @categoria_hermano_id = (SELECT id FROM colegiado_categorias WHERE tipo_clasificacion = 'PRINCIPAL' AND nombre LIKE '%Hermano%' LIMIT 1);

INSERT INTO colegiado_asignaciones (
  colegiado_id,
  categoria_id,
  fecha_asignacion,
  activo
) VALUES (
  @hermano1_id,
  @categoria_hermano_id,
  NOW(),
  1
);

-- 2. Insertar segundo hermano (ACTIVO - Cargador)
INSERT INTO colegiado_data (
  colegiado_id,
  codigo,
  dni,
  nombres,
  apellidos,
  sexo,
  email,
  telefono,
  celular,
  estado,
  fecha_colegiacion,
  created_at
) VALUES (
  UUID(),
  'H002',
  '87654321',
  'Miguel Ángel',
  'García Torres',
  'M',
  'miguel.garcia@hermandad.com',
  '054-654321',
  '912345678',
  'activo',
  '2024-02-20',
  NOW()
);

-- Obtener el ID del segundo hermano
SET @hermano2_id = (SELECT colegiado_id FROM colegiado_data WHERE dni = '87654321' LIMIT 1);

-- Asignar categoría de CARGADOR al segundo hermano
SET @categoria_cargador_id = (SELECT id FROM colegiado_categorias WHERE nombre LIKE '%Cargador%' LIMIT 1);

INSERT INTO colegiado_asignaciones (
  colegiado_id,
  categoria_id,
  fecha_asignacion,
  activo
) VALUES (
  @hermano2_id,
  @categoria_cargador_id,
  NOW(),
  1
);

-- Asignar a la Cuadrilla 1 de Cargadores
SET @cuadrilla_cargador_id = (SELECT id FROM colegiado_cuadrillas WHERE numero_cuadrilla = 1 AND categoria_id = @categoria_cargador_id LIMIT 1);

-- Si no existe la cuadrilla 1 de cargadores, crearla
INSERT INTO colegiado_cuadrillas (
  id,
  numero_cuadrilla,
  nombre,
  descripcion,
  categoria_id,
  activa
) 
SELECT 
  UUID(),
  1,
  'Cuadrilla 1 - Cargadores',
  'Primera cuadrilla de cargadores',
  @categoria_cargador_id,
  1
WHERE NOT EXISTS (
  SELECT 1 FROM colegiado_cuadrillas 
  WHERE numero_cuadrilla = 1 AND categoria_id = @categoria_cargador_id
);

-- Actualizar el ID de la cuadrilla
SET @cuadrilla_cargador_id = (SELECT id FROM colegiado_cuadrillas WHERE numero_cuadrilla = 1 AND categoria_id = @categoria_cargador_id LIMIT 1);

-- Actualizar la asignación para incluir la cuadrilla
UPDATE colegiado_asignaciones 
SET cuadrilla_id = @cuadrilla_cargador_id
WHERE colegiado_id = @hermano2_id;

-- Verificar los datos insertados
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
