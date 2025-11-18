//api/fiscalizacion/casos/index.post.ts
import { executeQuery } from '../../../utils/database'
import { v4 as uuidv4 } from 'uuid'

export default defineEventHandler(async (event) => {
  try {
    const body = await readBody(event)
    // Validaciones básicas
    if (!body.titulo || !body.descripcion || !body.hermano_id || !body.gravedad) {
      return {
        success: false,
        message: 'Faltan campos requeridos: titulo, descripcion, hermano_id, gravedad'
      }
    }

    const casoId = uuidv4() // Función para generar ID único
    const fechaReporte = new Date().toISOString().split('T')[0]

    const query = `
      INSERT INTO fiscalizacion_casos (
        id, titulo, descripcion, hermano_id, mayordomo_id, fiscalizador_id,
        fecha_reporte, fecha_hechos, lugar_hechos, estado, gravedad,
        testigos, informacion_adicional, created_by, created_at, updated_at
      ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, 'investigacion', ?, ?, ?, ?, NOW(), NOW())
    `
    const params = [
      casoId, body.titulo, body.descripcion, body.hermano_id, body.mayordomo_id || null, body.fiscalizador_id || null,
      fechaReporte, body.fecha_hechos, body.lugar_hechos, body.gravedad, body.testigos,
      body.informacion_adicional, body.mayordomo_id || null
    ]

    await executeQuery(query, params)

    // Registrar actividad
    const actividadQuery = `
      INSERT INTO fiscalizacion_actividades (
        id, usuario_id, usuario_nombre, tabla, accion, entidad_tipo,
        entidad_id, entidad_nombre, descripcion, created_at
      ) VALUES (?, ?, ?, 'fiscalizacion_casos', 'CREATE', 'caso',
      ?, ?, 'Nuevo caso de fiscalización creado', NOW())
    `

    await executeQuery(actividadQuery, [
      generateId(), body.fiscalizador_id, 'Fiscalizador', casoId, body.titulo
    ])

    return {
      success: true,
      data: { 
        id: casoId,
        titulo: body.titulo,
        estado: 'investigacion'
      },
      message: 'Caso creado exitosamente'
    }
  } catch (error: any) {
    return {
      success: false,
      message: `Error al crear caso: ${error.message}`
    }
  }
})

function generateId(): string {
  return Math.random().toString(36).substr(2, 9)
}