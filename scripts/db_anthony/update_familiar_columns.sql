ALTER TABLE `colegiado_data`
DROP COLUMN `familiar_nombre_parentesco`,
ADD COLUMN `familiar_nombre` VARCHAR(255) DEFAULT NULL,
ADD COLUMN `familiar_parentesco` VARCHAR(100) DEFAULT NULL;
