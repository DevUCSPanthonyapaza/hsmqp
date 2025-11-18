import { v4 as uuidv4 } from 'uuid'
import { executeQuery } from '../../../utils/database'
import mysql from 'mysql2/promise'

export default defineEventHandler(async (event) => {
  try {
    const body = await readBody(event)

    // Validaciones básicas
    if (!body.codigo || !body.nombre || !body.tipo_gasto) {
      return {
        success: false,
        message: 'Código, nombre y tipo de gasto son requeridos'
      }
    }

    // Verificar si ya existe una categoría con el mismo código
    const categoriaExistente = await executeQuery(
      'SELECT id FROM egreso_categorias WHERE codigo = ? LIMIT 1',
      [body.codigo]
    )

    if (categoriaExistente.length > 0) {
      return {
        success: false,
        message: 'Ya existe una categoría de egreso con este código'
      }
    }

    const id = uuidv4()
    // Insertar nueva categoría de egreso
    await executeQuery(`
      INSERT INTO egreso_categorias (
        id, codigo, nombre, tipo_gasto, descripcion, color,
        requiere_aprobacion, monto_maximo_sin_aprobacion, activo
      ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)
    `, [
      id,
      body.codigo,
      body.nombre,
      body.tipo_gasto,
      body.descripcion || null,
      body.color || 'blue',
      body.requiere_aprobacion !== undefined ? (body.requiere_aprobacion ? 1 : 0) : 1,
      body.monto_maximo_sin_aprobacion || 0.00,
      body.activo !== undefined ? (body.activo ? 1 : 0) : 1
    ])

    // Obtener la categoría creada
    const categoria = await executeQuery(
      'SELECT * FROM egreso_categorias WHERE id = ?',
      [id]
    )

    return {
      success: true,
      message: 'Categoría de egreso creada exitosamente',
      data: categoria[0]
    }

  } catch (error: any) {
    console.error('Error al crear categoría de egreso:', error)
    return {
      success: false,
      message: 'Error interno del servidor',
      error: error.message
    }
  }
})
