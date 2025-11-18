/**
 * POST /api/secretaria/documentos-tipos
 * Crear nuevo tipo de documento con anexos y campos
 * CORREGIDO - Versión funcional
 */

import { executeQuery, getConnection } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const body = await readBody(event)

    console.log('📥 Creando documento tipo - Datos recibidos:', body)

    // Validaciones
    if (!body.name && !body.nombre) {
      throw createError({
        statusCode: 400,
        statusMessage: 'Nombre del documento es requerido'
      })
    }

    const nombre = body.name || body.nombre
    const codigo = generarCodigo(nombre)

    // Verificar código único
    const existente = await executeQuery(`
      SELECT id FROM secretaria_documentos_tipos WHERE codigo = ?
    `, [codigo])

    if (existente.length > 0) {
      throw createError({
        statusCode: 409,
        statusMessage: 'Ya existe un tipo de documento con ese código'
      })
    }

    // Buscar ID del flujo por nombre
    let flujoIdFinal = null
    if (body.flowType) {
      const flujos = await executeQuery(`
        SELECT id FROM secretaria_flujos_tipos WHERE nombre = ? LIMIT 1
      `, [body.flowType])
      
      if (flujos.length > 0) {
        flujoIdFinal = flujos[0].id
      } else {
        throw createError({
          statusCode: 400,
          statusMessage: `Flujo "${body.flowType}" no encontrado`
        })
      }
    }

    const connection = await getConnection()

    try {
      await connection.beginTransaction()

      // 1. Crear el tipo de documento
      const docId = generateUUID()

      await connection.execute(`
        INSERT INTO secretaria_documentos_tipos (
          id, codigo, nombre, icono, descripcion, color,
          flujo_tipo_id, requiere_firma, requiere_aprobacion,
          dias_vigencia, activo
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
      `, [
        docId,
        codigo,
        nombre,
        body.icon || '📄',
        body.description || '',
        'blue',
        flujoIdFinal,
        0, // requiere_firma por defecto
        0, // requiere_aprobacion por defecto
        null, // dias_vigencia
        1   // activo por defecto
      ])

      // 2. Crear anexos si existen
      if (body.anexos_configuracion && Array.isArray(body.anexos_configuracion)) {
        for (let i = 0; i < body.anexos_configuracion.length; i++) {
          const anexo = body.anexos_configuracion[i]
          
          if (!anexo.name) {
            console.warn('⚠️ Anexo sin nombre, saltando')
            continue
          }

          const anexoId = generateUUID()

          await connection.execute(`
            INSERT INTO secretaria_documentos_tipos_anexos (
              id, documento_tipo_id, codigo, nombre, descripcion,
              obligatorio, tipo_archivo, tamano_maximo, orden,
              validar_contenido, activo
            ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
          `, [
            anexoId,
            docId,
            generarCodigo(anexo.name),
            anexo.name,
            anexo.descripcion || '',
            anexo.required ? 1 : 0,
            'pdf,jpg,png',
            10240,
            i + 1,
            0,
            1
          ])
        }
      }

      // 3. Asociar campos personalizados si existen
      if (body.fields && Array.isArray(body.fields)) {
        for (let i = 0; i < body.fields.length; i++) {
          const fieldCode = body.fields[i]
          
          if (!fieldCode) continue

          const campos = await executeQuery(`
            SELECT id FROM secretaria_campos_personalizados 
            WHERE codigo = ? AND activo = 1
            LIMIT 1
          `, [fieldCode])

          if (campos.length > 0) {
            const relacionId = generateUUID()
            
            await connection.execute(`
              INSERT INTO secretaria_campos_documentos (
                id, campo_id, documento_tipo_id, 
                requerido_override, orden, seccion
              ) VALUES (?, ?, ?, ?, ?, ?)
            `, [
              relacionId,
              campos[0].id,
              docId,
              0,
              i + 1,
              'general'
            ])
          }
        }
      }

      await connection.commit()

      // Obtener documento creado completo
      const docCompleto = await obtenerDocumentoCompleto(docId)

      return {
        success: true,
        message: 'Tipo de documento creado exitosamente',
        data: docCompleto
      }

    } catch (error) {
      await connection.rollback()
      throw error
    } finally {
      connection.release()
    }

  } catch (error: any) {
    console.error('❌ Error al crear tipo de documento:', error)

    if (error.statusCode) {
      throw error
    }

    throw createError({
      statusCode: 500,
      statusMessage: 'Error al crear tipo de documento',
      data: { message: error.message }
    })
  }
})

// ... (las mismas funciones auxiliares del endpoint PUT)

// Función auxiliar para obtener documento completo
async function obtenerDocumentoCompleto(docId: string) {
  const documento = await executeQuery(`
    SELECT dt.*, ft.nombre as flujo_nombre
    FROM secretaria_documentos_tipos dt
    LEFT JOIN secretaria_flujos_tipos ft ON dt.flujo_tipo_id = ft.id
    WHERE dt.id = ?
  `, [docId])

  const anexos = await executeQuery(`
    SELECT * FROM secretaria_documentos_tipos_anexos 
    WHERE documento_tipo_id = ? AND activo = 1
    ORDER BY orden ASC
  `, [docId])

  const campos = await executeQuery(`
    SELECT 
      cd.*,
      cp.codigo, cp.nombre, cp.label, cp.tipo, cp.requerido,
      cp.opciones, cp.validacion, cp.placeholder
    FROM secretaria_campos_documentos cd
    INNER JOIN secretaria_campos_personalizados cp ON cd.campo_id = cp.id
    WHERE cd.documento_tipo_id = ?
    ORDER BY cd.orden ASC
  `, [docId])

  return {
    ...documento[0],
    anexos_configuracion: anexos,
    anexos: anexos,
    fields: campos.map((c: any) => c.codigo),
    campos: campos
  }
}

/**
 * Generar código único a partir del nombre
 */
function generarCodigo(nombre: string): string {
  return nombre
    .toLowerCase()
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '') // Remover acentos
    .replace(/[^a-z0-9\s]/g, '') // Remover caracteres especiales
    .replace(/\s+/g, '_') // Reemplazar espacios por guion bajo
    .substring(0, 50)
}

/**
 * Generar UUID simple
 */
function generateUUID(): string {
  return 'xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx'.replace(/[xy]/g, function(c) {
    const r = Math.random() * 16 | 0
    const v = c === 'x' ? r : (r & 0x3 | 0x8)
    return v.toString(16)
  })
}