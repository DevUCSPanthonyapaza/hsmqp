import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event)

    const estado = query.estado || 'pendiente'
    
    const movimientos = await executeQuery(`
      SELECT 
        im.*,
        i.nombre as bien_nombre,
        i.codigo as bien_codigo,
        i.stock_actual as bien_stock,
        tm.nombre as tipo_movimiento_nombre,
        tm.afecta_stock,
        u.nombre as usuario_nombre,
        u_aprobador.nombre as aprobador_nombre
      FROM inventario_movimientos im
      LEFT JOIN inventario i ON im.inventario_id = i.id
      LEFT JOIN inventario_tipos_movimiento tm ON im.tipo_movimiento_id = tm.id
      LEFT JOIN users u ON im.usuario_id = u.id
      LEFT JOIN users u_aprobador ON im.aprobado_por = u_aprobador.id
      WHERE im.estado = ?
      ORDER BY im.fecha_movimiento DESC
      LIMIT 50
    `, [estado])

    return {
      success: true,
      message: 'Movimientos obtenidos exitosamente',
      data: movimientos
    }

  } catch (error: any) {
    console.error('Error al obtener movimientos pendientes:', error)
    return {
      success: false,
      message: 'Error interno del servidor',
      error: error.message
    }
  }
})
