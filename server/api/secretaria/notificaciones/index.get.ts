// api/secretaria/notificaciones/index.get.ts
import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event)
    
    const {
      usuario_id,
      documento_id,
      tipo,
      leido,
      rol,
      page = 1,
      limit = 50
    } = query

    const pageNum = parseInt(page as string)
    const limitNum = parseInt(limit as string)

    let whereClause = 'WHERE 1=1'
    const queryParams: any[] = []

    if (usuario_id) {
      whereClause += ' AND destinatario_id = ?'
      queryParams.push(usuario_id)
    }
    
    if (documento_id) {
      whereClause += ' AND documento_id = ?'
      queryParams.push(documento_id)
    }
    
    if (tipo) {
      whereClause += ' AND tipo = ?'
      queryParams.push(tipo)
    }

    if (leido !== undefined) {
      whereClause += ' AND leido = ?'
      queryParams.push(leido === 'true' ? 1 : 0)
    }

    // ✅ NUEVO: Filtrar por rol del destinatario
    if (rol) {
      // Unimos con la tabla users para obtener el rol del destinatario
      whereClause += ` 
        AND EXISTS (
          SELECT 1 FROM users u 
          LEFT JOIN roles r ON u.role_id = r.id 
          WHERE u.id = n.destinatario_id 
          AND r.name = ?
        )
      `
      queryParams.push(rol)
    }

    const offset = (pageNum - 1) * limitNum

    const notificacionesQuery = `
      SELECT 
        n.id,
        n.documento_id,
        n.destinatario_id,
        n.destinatario_email,
        n.tipo,
        n.asunto,
        n.mensaje,
        n.leido,
        n.enviado,
        n.fecha_envio,
        n.fecha_leido,
        n.created_at,
        u.name as destinatario_nombre,
        r.name as destinatario_rol
      FROM secretaria_documentos_notificaciones n
      LEFT JOIN users u ON n.destinatario_id = u.id
      LEFT JOIN roles r ON u.role_id = r.id
      ${whereClause}
      ORDER BY n.created_at DESC
      LIMIT ${limitNum} OFFSET ${offset}
    `
    
    const notificaciones = await executeQuery(
      notificacionesQuery, 
      [...queryParams]
    )

    const totalQuery = `
      SELECT COUNT(*) as total 
      FROM secretaria_documentos_notificaciones n
      LEFT JOIN users u ON n.destinatario_id = u.id
      LEFT JOIN roles r ON u.role_id = r.id
      ${whereClause}
    `
    const totalResult = await executeQuery(totalQuery, queryParams)
    const total = totalResult[0]?.total || 0

    return {
      success: true,
      data: notificaciones,
      pagination: {
        page: pageNum,
        limit: limitNum,
        total,
        pages: Math.ceil(total / limitNum)
      }
    }
  } catch (error) {
    console.error('Error al obtener notificaciones:', error)
    return createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor'
    })
  }
})