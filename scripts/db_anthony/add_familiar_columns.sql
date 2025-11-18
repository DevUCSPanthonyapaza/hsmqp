ALTER TABLE `colegiado_data`
ADD COLUMN `familiar_en_institucion` ENUM('si', 'no') DEFAULT 'no',
ADD COLUMN `familiar_nombre_parentesco` VARCHAR(255) DEFAULT NULL;
