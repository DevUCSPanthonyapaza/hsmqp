/**
 * POST /api/secretaria/flujos-tipos
 * Crear un nuevo tipo de flujo con sus pasos y aprobadores
 * CORREGIDO para coincidir con estructura de BD
 */

import { executeQuery, getConnection } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const body = await readBody(event)
    
    console.log('📥 Creando flujo tipo - Datos recibidos:', body)
    
    // Validaciones
    if (!body.nombre || !body.descripcion) {
      throw createError({
        statusCode: 400,
        statusMessage: 'Nombre y descripción son requeridos'
      })
    }

    // Generar código único si no se proporciona
    const codigo = body.codigo || generarCodigo(body.nombre)
    
    // Verificar que el código no exista
    const existente = await executeQuery(`
      SELECT id FROM secretaria_flujos_tipos WHERE codigo = ?
    `, [codigo])
    
    if (existente.length > 0) {
      throw createError({
        statusCode: 409,
        statusMessage: 'Ya existe un flujo con ese código'
      })
    }

    const connection = await getConnection()
    
    try {
      await connection.beginTransaction()

      // 1. Crear el tipo de flujo
      const flujoId = generateUUID()
      
      await connection.execute(`
        INSERT INTO secretaria_flujos_tipos (
          id, codigo, nombre, descripcion, icono, color,
          orden_display, activo, pasos_cantidad, requiere_aprobacion
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
      `, [
        flujoId,
        codigo,
        body.nombre,
        body.descripcion,
        body.icon || body.icono || 'pi pi-file',
        body.color || 'blue',
        body.orden_display || 0,
        body.activo !== undefined ? (body.activo ? 1 : 0) : 1,
        body.secuencia_pasos?.length || 0,
        body.roles_aprobacion?.length > 0 ? 1 : 0
      ])

      // 2. Crear los pasos del flujo (sequence) - CORREGIDO con campos completos
      if (body.secuencia_pasos && Array.isArray(body.secuencia_pasos)) {
        for (let i = 0; i < body.secuencia_pasos.length; i++) {
          const paso = body.secuencia_pasos[i]
          const pasoId = generateUUID()
          
          await connection.execute(`
            INSERT INTO secretaria_flujos_pasos (
              id, flujo_tipo_id, orden, nombre, descripcion,
              rol_responsable, accion_requerida, dias_estimados,
              permite_delegacion, requiere_firma, activo
            ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
          `, [
            pasoId,
            flujoId,
            i + 1,
            paso.name || paso.nombre,
            paso.description || paso.descripcion || '',
            paso.role || paso.rol_responsable || 'secretaria',
            paso.accion_requerida || paso.action_required || 'revisar',
            paso.dias_estimados || paso.duration || 3,
            paso.permite_delegacion || paso.allows_delegation ? 1 : 0,
            paso.requiere_firma || paso.requires_signature ? 1 : 0,
            1
          ])
        }
      }

      // 3. Crear los roles aprobadores (approval) - CORREGIDO con campos completos
      if (body.roles_aprobacion && Array.isArray(body.roles_aprobacion)) {
        for (let i = 0; i < body.roles_aprobacion.length; i++) {
          const rolNombre = body.roles_aprobacion[i]
          const aprobadorId = generateUUID()
          
          // Buscar el rol_id por nombre
          const roles = await executeQuery(`
            SELECT id FROM roles WHERE name = ? LIMIT 1
          `, [rolNombre])
          
          const rolId = roles[0]?.id || generateUUID()
          
          await connection.execute(`
            INSERT INTO secretaria_flujos_aprobadores (
              id, flujo_tipo_id, rol_id, rol_nombre, orden, 
              requerido, puede_delegar, dias_maximo
            ) VALUES (?, ?, ?, ?, ?, ?, ?, ?)
          `, [
            aprobadorId,
            flujoId,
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

      // Obtener el flujo creado completo con relaciones
      const flujoCompleto = await obtenerFlujoCompleto(flujoId)

      return {
        success: true,
        message: 'Tipo de flujo creado exitosamente',
        data: flujoCompleto
      }

    } catch (error) {
      await connection.rollback()
      throw error
    } finally {
      connection.release()
    }

  } catch (error: any) {
    console.error('❌ Error al crear tipo de flujo:', error)
    
    if (error.statusCode) {
      throw error
    }
    
    throw createError({
      statusCode: 500,
      statusMessage: 'Error al crear tipo de flujo',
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
