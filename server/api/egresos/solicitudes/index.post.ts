import { v4 as uuidv4 } from 'uuid'
import { getConnection } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  let connection
  try {
    const body = await readBody(event)

    // Validaciones básicas
    if (!body.solicitante_id || !body.tipo_gasto || !body.categoria || !body.descripcion || !body.monto_total) {
      return {
        success: false,
        message: 'Faltan campos requeridos: solicitante_id, tipo_gasto, categoria, descripcion, monto_total'
      }
    }

    const id = uuidv4()
    
    // Generar código único
    const year = new Date().getFullYear()
    const countResult = await executeQuery(
      'SELECT COUNT(*) as total FROM egreso_solicitudes WHERE YEAR(created_at) = ?',
      [year]
    )
    const count = countResult[0]?.total || 0
    const codigo = `SOL-${year}-${String(count + 1).padStart(4, '0')}`

    // Obtener conexión para transacción
    connection = await getConnection()
    await connection.beginTransaction() // ✅ Usar beginTransaction() nativo

    try {
      // Insertar solicitud
      await connection.execute(`
        INSERT INTO egreso_solicitudes (
          id, codigo, solicitante_id, solicitante_nombre, proveedor_id, proveedor_nombre,
          tipo_gasto, categoria, descripcion, monto_total, moneda, tipo_cambio,
          justificacion, urgencia, fecha_requerida, metodo_pago, estado, paso_actual, created_by
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
      `, [
        id,
        codigo,
        body.solicitante_id,
        body.solicitante_nombre,
        body.proveedor_id || null,
        body.proveedor_nombre || null,
        body.tipo_gasto,
        body.categoria,
        body.descripcion,
        body.monto_total,
        body.moneda || 'PEN',
        body.tipo_cambio || 1.000,
        body.justificacion || null,
        body.urgencia || 'normal',
        body.fecha_requerida || null,
        body.metodo_pago || 'transferencia',
        'borrador',
        1,
        body.created_by || body.solicitante_id,
      ])

      // Insertar documentos adjuntos si existen
      if (body.documentos && body.documentos.length > 0) {
        for (const doc of body.documentos) {
          await connection.execute(`
            INSERT INTO egreso_solicitudes_documentos (
              id, solicitud_id, nombre_archivo, ruta_archivo, tipo_mime, tamano_bytes, uploaded_by
            ) VALUES (?, ?, ?, ?, ?, ?, ?)
          `, [
            uuidv4(),
            id,
            doc.nombre_archivo,
            doc.ruta_archivo,
            doc.tipo_mime || null,
            doc.tamano_bytes || 0,
            body.solicitante_id
          ])
        }
      }

      await connection.commit() // ✅ Commit normal

      // Obtener la solicitud creada con documentos
      const [solicitud] = await connection.execute(
        'SELECT * FROM egreso_solicitudes WHERE id = ?',
        [id]
      )

      // Obtener documentos adjuntos
      const [documentos] = await connection.execute(
        'SELECT id, solicitud_id, nombre_archivo, ruta_archivo, tipo_mime, tamano_bytes, created_at FROM egreso_solicitudes_documentos WHERE solicitud_id = ?',
        [id]
      )

      const resultado = {
        ...solicitud[0],
        documentos: documentos
      }

      return {
        success: true,
        message: 'Solicitud creada exitosamente',
        data: resultado
      }

    } catch (error) {
      await connection.rollback()
      throw error
    } finally {
      if (connection) {
        connection.release()
      }
    }

  } catch (error: any) {
    console.error('Error al crear solicitud:', error)
    
    if (connection) {
      await connection.rollback().catch(() => {})
      connection.release()
    }
    
    return {
      success: false,
      message: 'Error interno del servidor',
      error: error.message
    }
  }
})