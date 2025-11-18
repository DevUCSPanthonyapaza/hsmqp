# 📁 Sistema de Gestión de Archivos - Hermanos HSMAQP

## 📋 Nomenclatura de Archivos

Todos los archivos siguen un patrón ordenado y consistente para facilitar la gestión y búsqueda:

### **Formato General**
```
TIPO_DOCUMENTO_UUID.extension
```

---

## 📸 Foto de Perfil

**Ruta:** `public/uploads/fotos/`

**Nomenclatura:**
```
FOTO_PERFIL_{UUID}.{jpg|png}
```

**Ejemplo:**
```
FOTO_PERFIL_a31255c7-cf57-413f-aa98-a4e160b6ed91.jpg
```

**Base de Datos:**
- Tabla: `colegiado_data`
- Columna: `pic_user`
- Valor almacenado: `/uploads/fotos/FOTO_PERFIL_{UUID}.jpg`

---

## 📄 Documentos del Hermano

**Ruta:** `public/uploads/documentos/`

**Tabla:** `colegiado_documentos`

### Tipos de Documentos

| Tipo de Documento | Código en DB | Nomenclatura | Obligatorio |
|-------------------|--------------|--------------|-------------|
| Ficha de Registro | `ficha_registro` | `FICHA_REGISTRO_{UUID}.{pdf\|png\|jpg}` | ✅ Sí |
| DNI | `dni` | `DNI_{UUID}.{pdf\|png\|jpg}` | ⚪ Opcional |
| Bautizo | `bautizo` | `BAUTIZO_{UUID}.{pdf\|png\|jpg}` | ⚪ Condicional* |
| Primera Comunión | `primera_comunion` | `COMUNION_{UUID}.{pdf\|png\|jpg}` | ⚪ Condicional* |
| Confirmación | `confirmacion` | `CONFIRMACION_{UUID}.{pdf\|png\|jpg}` | ⚪ Condicional* |
| Matrimonio | `matrimonio_civil` | `MATRIMONIO_{UUID}.{pdf\|png\|jpg}` | ⚪ Condicional* |
| Antecedentes Penales | `antecedentes_penales` | `ANTEC_PENALES_{UUID}.{pdf\|png\|jpg}` | ⚪ Opcional |
| Antecedentes Judiciales | `antecedentes_judiciales` | `ANTEC_JUDICIALES_{UUID}.{pdf\|png\|jpg}` | ⚪ Opcional |
| Antecedentes Policiales | `antecedentes_policiales` | `ANTEC_POLICIALES_{UUID}.{pdf\|png\|jpg}` | ⚪ Opcional |

_*Condicional: Solo obligatorio si el hermano seleccionó ese sacramento_

---

## 🗄️ Estructura de Base de Datos

### Tabla: `colegiado_documentos`

```sql
CREATE TABLE `colegiado_documentos` (
  `id` char(36) NOT NULL,                              -- UUID del documento
  `colegiado_id` char(36) NOT NULL,                    -- UUID del hermano
  `tipo_documento` varchar(100) NOT NULL,              -- Tipo (ver tabla arriba)
  `nombre_archivo` varchar(255) NOT NULL,              -- Nombre con nomenclatura
  `ruta_archivo` varchar(500) NOT NULL,                -- Ruta completa
  `tamaño_archivo` int DEFAULT NULL,                   -- Tamaño en bytes
  `tipo_mime` varchar(100) DEFAULT NULL,               -- MIME type
  `es_requerido` tinyint(1) DEFAULT '0',              -- 0 o 1
  `fecha_subida` timestamp DEFAULT CURRENT_TIMESTAMP,
  `fecha_actualizacion` timestamp DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `estado` enum('pendiente','aprobado','rechazado') DEFAULT 'pendiente',
  `observaciones` text,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_documento_por_hermano` (`colegiado_id`,`tipo_documento`),
  CONSTRAINT `colegiado_documentos_ibfk_1` 
    FOREIGN KEY (`colegiado_id`) 
    REFERENCES `colegiado_data` (`colegiado_id`) 
    ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
```

---

## 📤 Ejemplo de Inserción

```javascript
const docId = uuidv4()
const tipo = 'ficha_registro'
const extension = 'pdf'
const nombreArchivo = `FICHA_REGISTRO_${docId}.${extension}`
const ruta = `uploads/documentos/${nombreArchivo}`

await executeQuery(
  `INSERT INTO colegiado_documentos 
   (id, colegiado_id, tipo_documento, nombre_archivo, ruta_archivo, tamaño_archivo, tipo_mime)
   VALUES (?, ?, ?, ?, ?, ?, ?)`,
  [docId, colegiadoId, tipo, nombreArchivo, ruta, fileSize, mimeType]
)
```

---

## 🔍 Búsqueda de Documentos

### Por Hermano
```sql
SELECT * FROM colegiado_documentos 
WHERE colegiado_id = 'a31255c7-cf57-413f-aa98-a4e160b6ed91'
ORDER BY fecha_subida DESC;
```

### Por Tipo
```sql
SELECT * FROM colegiado_documentos 
WHERE tipo_documento = 'ficha_registro'
AND estado = 'pendiente';
```

### Documentos Faltantes
```sql
SELECT cd.colegiado_id, cd.nombres, cd.apellidos
FROM colegiado_data cd
LEFT JOIN colegiado_documentos doc 
  ON doc.colegiado_id = cd.colegiado_id 
  AND doc.tipo_documento = 'ficha_registro'
WHERE doc.id IS NULL;
```

---

## ✅ Ventajas del Sistema

1. **Orden y Consistencia**: Todos los archivos siguen el mismo patrón
2. **Fácil Identificación**: El nombre del archivo indica su tipo
3. **Sin Duplicados**: UUID garantiza unicidad
4. **Sin Espacios ni Caracteres Especiales**: Evita problemas en URLs
5. **Trazabilidad**: Cada documento tiene metadata completa en la DB
6. **Seguridad**: Foreign key con CASCADE elimina huérfanos

---

## 📊 Dashboard de Documentos (Futuro)

Podrías crear vistas administrativas para:

- Ver hermanos sin ficha de registro
- Aprobar/rechazar documentos
- Estadísticas de documentos por tipo
- Alertas de documentos vencidos
- Exportar documentos en lote

---

**Última actualización:** 16 de Octubre de 2025  
**Sistema:** HSMAQP - Hermandad del Señor de los Milagros de Arequipa
