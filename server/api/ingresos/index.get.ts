//server/api/ingresos/index.get.ts
import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event)
    
    const page = parseInt(query.page as string) || 1
    const limit = parseInt(query.limit as string) || 10
    const offset = (page - 1) * limit
    
    const fechaInicio = query.fechaInicio as string
    const fechaFin = query.fechaFin as string
    const tipoDocumento = query.tipoDocumento as string
    const estadoPago = query.estadoPago as string
    const cliente = query.cliente as string
    
    const conditions: string[] = []
    const params: any[] = []
    
    if (fechaInicio && fechaFin) {
      conditions.push('i.fecha_emision BETWEEN ? AND ?')
      params.push(fechaInicio)
      params.push(fechaFin)
    }
    
    if (tipoDocumento) {
      console.log('Filtro por tipo de documento:', tipoDocumento)
      conditions.push('i.tipo_documento_id = ?')
      params.push(tipoDocumento)
    }
    
    if (estadoPago) {
      const tipoPago = estadoPago === 'PAGADO' ? 'CONTADO' : 'CREDITO'
      conditions.push('i.tipo_pago = ?')
      params.push(tipoPago)
    }
    
    if (cliente) {
      conditions.push('(i.receptor_nombre LIKE ? OR i.receptor_numero_documento LIKE ?)')
      const searchTerm = `%${cliente}%`
      params.push(searchTerm)
      params.push(searchTerm)
    }
    
    const whereClause = conditions.length > 0 ? 'WHERE ' + conditions.join(' AND ') : ''
    
    const countQuery = `SELECT COUNT(*) as total FROM ingreso i ${whereClause}`
    const countRows = await executeQuery(countQuery, params) as any[]
    const total = countRows[0]?.total || 0
    
    const ingresosQuery = `
      SELECT 
        i.id, i.serie, i.numero, i.fecha_emision, i.tipo_operacion,
        i.tipo_receptor, i.receptor_nombre, i.receptor_numero_documento,
        i.tipo_pago, i.moneda, i.total, i.estado, tdi.codigo, tdi.nombre
      FROM ingreso i
      LEFT JOIN tipo_documento_ingreso tdi ON i.tipo_documento_id = tdi.id
      ${whereClause}
      AND i.estado != 'ANULADO'
      ORDER BY i.fecha_emision DESC
      LIMIT ${limit} OFFSET ${offset}
    `
    
    const rows = await executeQuery(ingresosQuery, params) as any[]
    

    const ingresos = rows.map(i => ({
      idventa: i.id,
      txtSERIE: i.serie,
      txtNUMERO: i.numero,
      txtTIPO_DOCUMENTO: `${i.codigo} - ${i.nombre}`,
      txtFECHA_DOCUMENTO: i.fecha_emision,
      tipo_operacion: i.tipo_operacion,
      moneda: i.moneda || 'PEN',
      txtTOTAL: parseFloat(i.total || 0),
      estadopago: i.tipo_pago === 'CONTADO' ? 'PAGADO' : 'PENDIENTE',
      cliente: {
        nombre_razon_social: i.receptor_nombre || 'Sin nombre',
        numero_documento: i.receptor_numero_documento || 'Sin documento'
      }
    }))
    
    return {
      success: true,
      data: ingresos,
      total,
      page,
      limit,
      totalPages: Math.ceil(total / limit)
    }
    
  } catch (error: any) {
    console.error('Error en GET /api/ingresos:', error)
    return {
      success: false,
      message: error.message,
      data: [],
      total: 0
    }
  }
})
