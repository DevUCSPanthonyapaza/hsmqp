import { getConnection } from '../../../server/utils/database'

export default defineEventHandler(async (event) => {
  try {
    const ventaId = getRouterParam(event, 'id')
    
    if (!ventaId) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID de venta requerido'
      })
    }

    const connection = await getConnection()

    try {
      // Obtener datos de la venta
      const [ventaRows] = await connection.execute(`
        SELECT 
          v.*,
          l.nombre as nombre_local,
          l.direccion as direccion_local,
          l.telefono as telefono_local,
          l.ruc as ruc_local
        FROM venta v
        LEFT JOIN local l ON v.idlocal = l.id
        WHERE v.idventa = ?
      `, [ventaId])

      if (!Array.isArray(ventaRows) || ventaRows.length === 0) {
        throw createError({
          statusCode: 404,
          statusMessage: 'Venta no encontrada'
        })
      }

      const venta = ventaRows[0] as any

      // Obtener datos del cliente
      let cliente = null
      if (venta.idcliente) {
        const [clienteRows] = await connection.execute(`
          SELECT * FROM cliente WHERE id = ?
        `, [venta.idcliente])

        if (Array.isArray(clienteRows) && clienteRows.length > 0) {
          cliente = clienteRows[0]
        }
      }

      // Obtener detalles de la venta
      const [detalleRows] = await connection.execute(`
        SELECT 
          vd.*,
          vd.nombreproducto,
          vd.codigoproducto
        FROM venta_detalle vd
        WHERE vd.idventa = ?
        ORDER BY vd.id
      `, [ventaId])

      const detalles = Array.isArray(detalleRows) ? detalleRows : []

      return {
        success: true,
        data: {
          venta,
          cliente,
          detalles
        }
      }

    } finally {
      connection.release()
    }

  } catch (error: any) {
    console.error('Error al obtener venta:', error)
    
    if (error.statusCode) {
      throw error
    }

    throw createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor'
    })
  }
})