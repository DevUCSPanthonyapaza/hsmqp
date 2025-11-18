/**
 * POST /api/secretaria/campos-personalizados
 * Crear nuevo campo personalizado
 * CORREGIDO para coincidir con estructura de BD
 */

import { executeQuery } from '../../../utils/database'

const TIPOS_VALIDOS = ['text', 'textarea', 'number', 'date', 'select', 'checkbox', 'radio', 'file', 'email', 'tel', 'url']

export default defineEventHandler(async (event) => {
  try {
    const body = await readBody(event)

    console.log('📥 Creando campo personalizado - Datos recibidos:', body)

    // Validaciones
    if (!body.nombre || !body.label) {
      throw createError({
        statusCode: 400,
        statusMessage: 'Nombre y label son requeridos'
      })
    }

    if (!body.tipo || !TIPOS_VALIDOS.includes(body.tipo)) {
      throw createError({
        statusCode: 400,
        statusMessage: `Tipo inválido. Debe ser uno de: ${TIPOS_VALIDOS.join(', ')}`
      })
    }

    // Validar opciones para select/radio
    if ((body.tipo === 'select' || body.tipo === 'radio') && (!body.opciones || !Array.isArray(body.opciones))) {
      throw createError({
        statusCode: 400,
        statusMessage: 'Los campos de tipo select o radio requieren opciones'
      })
    }

    // Generar código único
    const codigo = body.codigo || generarCodigo(body.nombre)

    // Verificar código único
    const existente = await executeQuery(`
      SELECT id FROM secretaria_campos_personalizados WHERE codigo = ?
    `, [codigo])

    if (existente.length > 0) {
      throw createError({
        statusCode: 409,
        statusMessage: 'Ya existe un campo con ese código'
      })
    }

    const campoId = generateUUID()

    // Preparar opciones y validación como JSON
    const opcionesJson = body.opciones ? JSON.stringify(body.opciones) : null
    const validacionJson = body.validacion ? JSON.stringify(body.validacion) : null

    // Insertar campo - CORREGIDO con estructura completa de BD
    await executeQuery(`
      INSERT INTO secretaria_campos_personalizados (
        id, codigo, nombre, label, tipo, requerido,
        opciones, validacion, valor_default, placeholder,
        descripcion, orden_display, activo
      ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
    `, [
      campoId,
      codigo,
      body.nombre,
      body.label,
      body.tipo,
      body.required || body.requerido ? 1 : 0,
      opcionesJson,
      validacionJson,
      body.valor_default || '',
      body.placeholder || '',
      body.descripcion || '',
      body.orden_display || 0,
      body.activo !== false ? 1 : 0
    ])

    // Obtener campo creado
    const campoCreado = await executeQuery(`
      SELECT * FROM secretaria_campos_personalizados WHERE id = ?
    `, [campoId])

    return {
      success: true,
      message: 'Campo personalizado creado exitosamente',
      data: {
        id: campoId,
        ...campoCreado[0],
        // Parsear JSON para frontend
        opciones: opcionesJson ? JSON.parse(opcionesJson) : null,
        validacion: validacionJson ? JSON.parse(validacionJson) : null
      }
    }

  } catch (error: any) {
    console.error('❌ Error al crear campo personalizado:', error)

    if (error.statusCode) {
      throw error
    }

    throw createError({
      statusCode: 500,
      statusMessage: 'Error al crear campo personalizado',
      data: { message: error.message }
    })
  }
})

// Funciones auxiliares (mantener igual)
function generarCodigo(nombre: string): string {
  return nombre
    .toLowerCase()
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')
    .replace(/[^a-z0-9\s]/g, '')
    .replace(/\s+/g, '_')
    .substring(0, 50)
}

function generateUUID(): string {
  return 'xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx'.replace(/[xy]/g, function(c) {
    const r = Math.random() * 16 | 0
    const v = c === 'x' ? r : (r & 0x3 | 0x8)
    return v.toString(16)
  })
}