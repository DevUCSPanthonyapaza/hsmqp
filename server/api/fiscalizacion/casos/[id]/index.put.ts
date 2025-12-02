import { executeQuery } from '../../../../utils/database'
import { v4 as uuidv4 } from 'uuid'

export default defineEventHandler(async (event) => {
  try {
    const { id } = getRouterParams(event)
    const body = await readBody(event)
    console.log('Datos recibidos para actualización de caso:', body)
    
    // Validar campos requeridos
    const camposRequeridos = ['titulo', 'descripcion', 'gravedad', 'estado', 'fecha_hechos']
    const camposFaltantes = camposRequeridos.filter(campo => !body[campo])
    
    if (camposFaltantes.length > 0) {
      return {
        success: false,
        message: `Campos requeridos faltantes: ${camposFaltantes.join(', ')}`
      }
    }

    // Verificar que el caso existe
    const casoExistenteQuery = 'SELECT id FROM fiscalizacion_casos WHERE id = ?'
    const casoExistente = await executeQuery(casoExistenteQuery, [id])
    
    if (casoExistente.length === 0) {
      return {
        success: false,
        message: 'Caso no encontrado'
      }
    }

    // Preparar datos para la actualización
    const camposActualizacion = {
      titulo: body.titulo,
      descripcion: body.descripcion,
      gravedad: body.gravedad,
      estado: body.estado,
      fecha_hechos: body.fecha_hechos,
      lugar_hechos: body.lugar_hechos || null,
      testigos: body.testigos || null,
      informacion_adicional: body.informacion_adicional || null,
      fiscalizador_id: body.fiscalizador_id || null,
      updated_at: new Date().toISOString().slice(0, 19).replace('T', ' ')
    }

    // Construir query de actualización
    const camposQuery = Object.keys(camposActualizacion)
      .map(key => `${key} = ?`)
      .join(', ')
    
    const valores = Object.values(camposActualizacion)
    valores.push(id) // Para el WHERE clause

    const updateQuery = `
      UPDATE fiscalizacion_casos 
      SET ${camposQuery}
      WHERE id = ?
    `

    // Ejecutar actualización
    await executeQuery(updateQuery, valores)

    // Registrar actividad en el log - CORREGIDO con ID
    const actividadQuery = `
      INSERT INTO fiscalizacion_actividades (
        id, usuario_id, usuario_nombre, tabla, accion, entidad_tipo, entidad_id, 
        entidad_nombre, descripcion, ip_address, user_agent, created_at
      ) VALUES (?, ?, ?, 'fiscalizacion_casos', 'update', 'caso', ?, ?, ?, ?, ?, ?)
    `
    
    console.log('Usuario en contexto del evento:', body.user?.id, body.user?.name)
    
    const actividadId = uuidv4() // Generar ID único
    const actividadValores = [
      actividadId, // ID único para la actividad
      body.user?.id || 'sistema',
      body.user?.name || 'Sistema',
      id,
      body.titulo,
      `Caso actualizado: ${body.titulo}`,
      getHeader(event, 'x-forwarded-for') || getHeader(event, 'x-real-ip') || 'desconocida',
      getHeader(event, 'user-agent') || 'desconocido',
      new Date().toISOString().slice(0, 19).replace('T', ' ') // created_at
    ]

    await executeQuery(actividadQuery, actividadValores)

    return {
      success: true,
      message: 'Caso actualizado exitosamente',
      data: {
        id,
        ...camposActualizacion
      }
    }
  } catch (error: any) {
    console.error('Error actualizando caso:', error)
    return {
      success: false,
      message: `Error al actualizar el caso: ${error.message}`
    }
  }
})