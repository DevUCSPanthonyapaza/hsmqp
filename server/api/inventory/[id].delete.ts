import { z } from 'zod'
import { executeQuery } from '../../utils/database'

const paramsSchema = z.object({
  id: z.string().uuid('ID de inventario inválido')
})

export default defineEventHandler(async (event) => {
  try {
    const params = await getValidatedRouterParams(event, paramsSchema.parse)

    // Verificar que el inventario existe
    const existingInventario = await executeQuery(
      'SELECT id, estado FROM inventario WHERE id = ?',
      [params.id]
    )

    if (existingInventario.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Inventario no encontrado'
      })
    }

    const currentEstado = existingInventario[0].estado
    console.log ('Estado actual del inventario:', existingInventario, currentEstado)
    // Verificar si hay movimientos asociados
    const movimientos = await executeQuery(
      'SELECT COUNT(*) as count FROM inventario_movimientos WHERE inventario_id = ?',
      [params.id]
    )

    const hasMovimientos = (movimientos[0] as any).count > 0

    if (hasMovimientos) {
      // Si hay movimientos, cambiar el estado (toggle)
      const nuevoEstado = currentEstado === 'ACTIVO' ? 'INACTIVO' : 'ACTIVO'
      
      // Formato correcto para MySQL
      const now = new Date()
      const mysqlDateTime = now.toISOString().slice(0, 19).replace('T', ' ')
      
      await executeQuery(
        'UPDATE inventario SET estado = ?, updated_at = NOW() WHERE id = ?',
        [nuevoEstado, params.id]
      )

      return {
        success: true,
        message: `Inventario ${nuevoEstado === 'INACTIVO' ? 'desactivado' : 'activado'} exitosamente (tiene movimientos asociados)`
      }
    } else {
      // Si no hay movimientos, eliminar físicamente
      await executeQuery(
        'DELETE FROM inventario WHERE id = ?',
        [params.id]
      )

      return {
        success: true,
        message: 'Inventario eliminado exitosamente'
      }
    }
  } catch (error: any) {
    console.error('Error al eliminar inventario:', error)
    
    if (error.statusCode) {
      throw error
    }
    
    throw createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor',
      data: { message: error.message }
    })
  }
})