/**
 * PUT /api/secretaria/documentos-tipos/:id
 * Actualizar tipo de documento con anexos y campos
 * CORREGIDO - Incluye campo codigo requerido
 */
import { executeQuery, getConnection } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')
    const body = await readBody(event)

    console.log('🔄 Actualizando tipo de documento - Datos recibidos:', body)

    if (!id) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID del tipo de documento es requerido'
      })
    }

    // Verificar que existe
    const existe = await executeQuery(`
      SELECT id, nombre FROM secretaria_documentos_tipos WHERE id = ?
    `, [id])

    if (existe.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Tipo de documento no encontrado'
      })
    }

    const connection = await getConnection()

    try {
      await connection.beginTransaction()

      // 1. Actualizar campos básicos del tipo de documento
      const updates: string[] = []
      const params: any[] = []

      // ✅ CORREGIDO: Usar nombres del frontend
      if (body.name !== undefined) {
        updates.push('nombre = ?')
        params.push(body.name)
      }

      if (body.description !== undefined) {
        updates.push('descripcion = ?')
        params.push(body.description)
      }

      if (body.icon !== undefined) {
        updates.push('icono = ?')
        params.push(body.icon)
      }

      // ✅ CORREGIDO: Manejar flowType (nombre del flujo)
      if (body.flowType !== undefined) {
        // Buscar ID del flujo por nombre
        const flujo = await executeQuery(`
          SELECT id FROM secretaria_flujos_tipos WHERE nombre = ? LIMIT 1
        `, [body.flowType])
        
        if (flujo.length > 0) {
          updates.push('flujo_tipo_id = ?')
          params.push(flujo[0].id)
        } else {
          throw createError({
            statusCode: 400,
            statusMessage: `Flujo "${body.flowType}" no encontrado`
          })
        }
      }

      if (body.activo !== undefined) {
        updates.push('activo = ?')
        params.push(body.activo ? 1 : 0)
      }

      if (updates.length > 0) {
        updates.push('updated_at = NOW()')
        params.push(id)

        await connection.execute(`
          UPDATE secretaria_documentos_tipos 
          SET ${updates.join(', ')}
          WHERE id = ?
        `, params)
      }

      // 2. ✅ CORREGIDO: Actualizar anexos con campo CODIGO
      if (body.anexos_configuracion !== undefined && Array.isArray(body.anexos_configuracion)) {
        console.log('📎 Procesando anexos:', body.anexos_configuracion)
        
        // Eliminar anexos anteriores
        await connection.execute(`
          DELETE FROM secretaria_documentos_tipos_anexos 
          WHERE documento_tipo_id = ?
        `, [id])

        // Insertar nuevos anexos
        for (let i = 0; i < body.anexos_configuracion.length; i++) {
          const anexo = body.anexos_configuracion[i]
          
          // Validar que tenga nombre
          if (!anexo.name) {
            console.warn('⚠️ Anexo sin nombre, saltando:', anexo)
            continue
          }

          const anexoId = generateUUID()
          // ✅ CORREGIDO: Generar código para el anexo
          const anexoCodigo = generarCodigoAnexo(anexo.name, i + 1)

          await connection.execute(`
            INSERT INTO secretaria_documentos_tipos_anexos (
              id, documento_tipo_id, codigo, nombre, descripcion,
              obligatorio, tipo_archivo, tamano_maximo, orden,
              validar_contenido, activo
            ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
          `, [
            anexoId,
            id,
            anexoCodigo, // ✅ CÓDIGO REQUERIDO
            anexo.name,
            anexo.descripcion || '',
            anexo.required ? 1 : 0,
            anexo.tipo_archivo || 'pdf,jpg,png',
            anexo.tamano_maximo || 10240,
            i + 1,
            anexo.validar_contenido ? 1 : 0,
            1
          ])
        }
        console.log(`✅ ${body.anexos_configuracion.length} anexos procesados`)
      }
      console.log('✅ Anexos actualizados exitosamente', body.campos_requeridos)
      // 3. ✅ CORREGIDO: Actualizar campos personalizados
      if (body.campos_requeridos !== undefined && Array.isArray(body.campos_requeridos)) {
        console.log('🏷️ Procesando campos:', body.campos_requeridos)
        
        // Eliminar relaciones anteriores
        await connection.execute(`
          DELETE FROM secretaria_campos_documentos 
          WHERE documento_tipo_id = ?
        `, [id])
        console.log('🗑️ Relaciones de campos anteriores eliminadas', body.campos_requeridos)
        // Insertar nuevos campos
        for (let i = 0; i < body.campos_requeridos.length; i++) {
          const fieldCode = body.campos_requeridos[i]

          if (!fieldCode) continue

          // Buscar campo por código
          const campos = await executeQuery(`
            SELECT id FROM secretaria_campos_personalizados 
            WHERE nombre = ? AND activo = 1
            LIMIT 1
          `, [fieldCode])

          console.log(`🔍 Buscando campo con nombre: ${fieldCode}`, campos)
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
              id,
              0, // requerido_override por defecto
              i + 1,
              'general'
            ])
            console.log(`✅ Campo asociado: ${fieldCode}`)
          } else {
            console.warn(`⚠️ Campo no encontrado: ${fieldCode}`)
          }
        }
        console.log(`✅ ${body.campos_requeridos.length} campos procesados`)
      }

      await connection.commit()

      // Obtener documento actualizado completo
      const docCompleto = await obtenerDocumentoCompleto(id)

      console.log('✅ Tipo de documento actualizado exitosamente')

      return {
        success: true,
        message: 'Tipo de documento actualizado exitosamente',
        data: docCompleto
      }

    } catch (error: any) {
      await connection.rollback()
      console.error('❌ Error en transacción:', error)
      throw error
    } finally {
      connection.release()
    }

  } catch (error: any) {
    console.error('❌ Error al actualizar tipo de documento:', error)

    if (error.statusCode) {
      throw error
    }

    throw createError({
      statusCode: 500,
      statusMessage: 'Error al actualizar tipo de documento',
      data: { 
        message: error.message,
        details: error.sqlMessage || 'Error de base de datos'
      }
    })
  }
})

// Función auxiliar para obtener documento completo
async function obtenerDocumentoCompleto(docId: string) {
  try {
    const documento = await executeQuery(`
      SELECT 
        dt.*, 
        ft.nombre as flujo_nombre,
        ft.id as flujo_tipo_id
      FROM secretaria_documentos_tipos dt
      LEFT JOIN secretaria_flujos_tipos ft ON dt.flujo_tipo_id = ft.id
      WHERE dt.id = ?
    `, [docId])

    if (documento.length === 0) {
      throw new Error('Documento no encontrado')
    }

    const anexos = await executeQuery(`
      SELECT 
        id, codigo, nombre, descripcion, obligatorio, 
        tipo_archivo, tamano_maximo, orden
      FROM secretaria_documentos_tipos_anexos 
      WHERE documento_tipo_id = ? AND activo = 1
      ORDER BY orden ASC
    `, [docId])

    const campos = await executeQuery(`
      SELECT 
        cp.codigo, cp.nombre, cp.label, cp.tipo, cp.requerido
      FROM secretaria_campos_documentos cd
      INNER JOIN secretaria_campos_personalizados cp ON cd.campo_id = cp.id
      WHERE cd.documento_tipo_id = ? AND cp.activo = 1
      ORDER BY cd.orden ASC
    `, [docId])

    return {
      id: documento[0].id,
      name: documento[0].nombre,
      description: documento[0].descripcion,
      icon: documento[0].icono,
      flowType: documento[0].flujo_nombre,
      flujo_tipo_id: documento[0].flujo_tipo_id,
      activo: documento[0].activo === 1,
      anexos_configuracion: anexos.map((a: any) => ({
        id: a.id,
        name: a.nombre,
        descripcion: a.descripcion,
        required: a.obligatorio === 1,
        tipo_archivo: a.tipo_archivo,
        tamano_maximo: a.tamano_maximo,
        orden: a.orden
      })),
      campos_requeridos: campos.map((c: any) => c.codigo),
      campos: campos
    }

  } catch (error) {
    console.error('Error obteniendo documento completo:', error)
    throw error
  }
}

/**
 * Generar código único para anexos
 */
function generarCodigoAnexo(nombre: string, orden: number): string {
  const base = nombre
    .toLowerCase()
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')
    .replace(/[^a-z0-9\s]/g, '')
    .replace(/\s+/g, '_')
    .substring(0, 30)
  
  return `anexo_${base}_${orden}`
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