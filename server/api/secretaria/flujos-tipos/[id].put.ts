/**
 * PUT /api/secretaria/flujos-tipos/:id
 * Actualizar un tipo de flujo con sus pasos y aprobadores
 * CORREGIDO para coincidir con estructura de BD
 */

import { executeQuery, getConnection } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')
    const body = await readBody(event)

    console.log('🔄 Actualizando flujo tipo - Datos recibidos:', body)

    if (!id) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID de flujo es requerido'
      })
    }

    // Verificar que el flujo existe
    const existente = await executeQuery(`
      SELECT id FROM secretaria_flujos_tipos WHERE id = ?
    `, [id])

    if (existente.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Tipo de flujo no encontrado'
      })
    }

    // Si se cambia el código, verificar que no exista otro con ese código
    if (body.codigo) {
      const otroCodigo = await executeQuery(`
        SELECT id FROM secretaria_flujos_tipos 
        WHERE codigo = ? AND id != ?
      `, [body.codigo, id])

      if (otroCodigo.length > 0) {
        throw createError({
          statusCode: 409,
          statusMessage: 'Ya existe otro flujo con ese código'
        })
      }
    }

    const connection = await getConnection()

    try {
      await connection.beginTransaction()

      // 1. Actualizar el tipo de flujo
      const updateFields: string[] = []
      const updateValues: any[] = []

      if (body.nombre !== undefined) {
        updateFields.push('nombre = ?')
        updateValues.push(body.nombre)
      }
      if (body.descripcion !== undefined) {
        updateFields.push('descripcion = ?')
        updateValues.push(body.descripcion)
      }
      if (body.icono !== undefined) {
        updateFields.push('icono = ?')
        updateValues.push(body.icono)
      }
      if (body.color !== undefined) {
        updateFields.push('color = ?')
        updateValues.push(body.color)
      }
      if (body.orden_display !== undefined) {
        updateFields.push('orden_display = ?')
        updateValues.push(body.orden_display)
      }
      if (body.activo !== undefined) {
        updateFields.push('activo = ?')
        updateValues.push(body.activo ? 1 : 0)
      }
      if (body.secuencia_pasos !== undefined) {
        updateFields.push('pasos_cantidad = ?')
        updateValues.push(body.secuencia_pasos.length)
      }
      if (body.roles_aprobacion !== undefined) {
        updateFields.push('requiere_aprobacion = ?')
        updateValues.push(body.roles_aprobacion.length > 0 ? 1 : 0)
      }

      if (updateFields.length > 0) {
        updateFields.push('updated_at = CURRENT_TIMESTAMP')
        updateValues.push(id)

        await connection.execute(`
          UPDATE secretaria_flujos_tipos 
          SET ${updateFields.join(', ')}
          WHERE id = ?
        `, updateValues)
      }

      // 2. Actualizar pasos si se proporcionan - CORREGIDO con campos completos
      if (body.secuencia_pasos && Array.isArray(body.secuencia_pasos)) {
        // Eliminar pasos existentes (soft delete)
        await connection.execute(`
          UPDATE secretaria_flujos_pasos 
          SET activo = 0 
          WHERE flujo_tipo_id = ?
        `, [id])

        // Insertar nuevos pasos
        for (let i = 0; i < body.secuencia_pasos.length; i++) {
          const paso = body.secuencia_pasos[i]
          const pasoId = paso.id || generateUUID()

          await connection.execute(`
            INSERT INTO secretaria_flujos_pasos (
              id, flujo_tipo_id, orden, nombre, descripcion,
              rol_responsable, accion_requerida, dias_estimados,
              permite_delegacion, requiere_firma, activo
            ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
            ON DUPLICATE KEY UPDATE
              orden = VALUES(orden),
              nombre = VALUES(nombre),
              descripcion = VALUES(descripcion),
              rol_responsable = VALUES(rol_responsable),
              accion_requerida = VALUES(accion_requerida),
              dias_estimados = VALUES(dias_estimados),
              permite_delegacion = VALUES(permite_delegacion),
              requiere_firma = VALUES(requiere_firma),
              activo = VALUES(activo)
          `, [
            pasoId,
            id,
            i + 1,
            paso.nombre,
            paso.descripcion || '',
            paso.rol_responsable,
            paso.accion_requerida || 'revisar',
            paso.dias_estimados || 3,
            paso.permite_delegacion ? 1 : 0,
            paso.requiere_firma ? 1 : 0,
            1
          ])
        }
      }

      // 3. CORREGIDO: Actualizar aprobadores con manejo seguro de roles
      if (body.roles_aprobacion && Array.isArray(body.roles_aprobacion)) {
        // Eliminar aprobadores existentes
        await connection.execute(`
          DELETE FROM secretaria_flujos_aprobadores WHERE flujo_tipo_id = ?
        `, [id])

        // Obtener todos los roles existentes
        const rolesExistentes = await executeQuery(`
          SELECT id, name FROM roles
        `)
        
        const rolesMap = new Map()
        rolesExistentes.forEach((rol: any) => {
          rolesMap.set(rol.name.toLowerCase(), rol.id)
        })

        // Insertar nuevos aprobadores
        for (let i = 0; i < body.roles_aprobacion.length; i++) {
          const rolNombre = body.roles_aprobacion[i]
          const aprobadorId = generateUUID()

          // Buscar el rol_id por nombre (case insensitive)
          const rolId = rolesMap.get(rolNombre.toLowerCase())
          
          if (!rolId) {
            console.warn(`⚠️ Rol no encontrado: ${rolNombre}. Saltando aprobador.`)
            continue
          }

          await connection.execute(`
            INSERT INTO secretaria_flujos_aprobadores (
              id, flujo_tipo_id, rol_id, rol_nombre, orden, 
              requerido, puede_delegar, dias_maximo
            ) VALUES (?, ?, ?, ?, ?, ?, ?, ?)
          `, [
            aprobadorId,
            id,
            rolId,
            rolNombre,
            i + 1,
            1,
            body.puede_delegar ? 1 : 0,
            body.dias_maximo || 3
          ])
        }
      }

      await connection.commit()

      // Obtener el flujo actualizado completo
      const flujoCompleto = await obtenerFlujoCompleto(id)

      return {
        success: true,
        message: 'Tipo de flujo actualizado exitosamente',
        data: flujoCompleto
      }

    } catch (error) {
      await connection.rollback()
      throw error
    } finally {
      connection.release()
    }

  } catch (error: any) {
    console.error('❌ Error al actualizar tipo de flujo:', error)

    if (error.statusCode) {
      throw error
    }

    throw createError({
      statusCode: 500,
      statusMessage: 'Error al actualizar tipo de flujo',
      data: { message: error.message }
    })
  }
})

// Función auxiliar para obtener flujo completo
async function obtenerFlujoCompleto(flujoId: string) {
  const flujo = await executeQuery(`
    SELECT * FROM secretaria_flujos_tipos WHERE id = ?
  `, [flujoId])

  const pasos = await executeQuery(`
    SELECT * FROM secretaria_flujos_pasos 
    WHERE flujo_tipo_id = ? AND activo = 1
    ORDER BY orden ASC
  `, [flujoId])

  const aprobadores = await executeQuery(`
    SELECT * FROM secretaria_flujos_aprobadores 
    WHERE flujo_tipo_id = ?
    ORDER BY orden ASC
  `, [flujoId])

  return {
    ...flujo[0],
    sequence: pasos,
    pasos: pasos,
    approval: aprobadores.map((a: any) => a.rol_nombre),
    aprobadores: aprobadores
  }
}

/**
 * Generar código único a partir del nombre
 */
function generarCodigo(nombre: string): string {
  return nombre
    .toLowerCase()
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')
    .replace(/[^a-z0-9\s]/g, '')
    .replace(/\s+/g, '_')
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