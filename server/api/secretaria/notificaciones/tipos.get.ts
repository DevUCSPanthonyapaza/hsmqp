export default defineEventHandler(async (event) => {
  try {
    const tipos = await sql`
      SELECT DISTINCT tipo, COUNT(*) as cantidad
      FROM notificaciones 
      GROUP BY tipo 
      ORDER BY cantidad DESC
    `.execute()

    const tiposDisponibles = [
      { codigo: 'documento_creado', nombre: 'Documento Creado', icono: '📄' },
      { codigo: 'paso_completado', nombre: 'Paso Completado', icono: '✅' },
      { codigo: 'requiere_aprobacion', nombre: 'Requiere Aprobación', icono: '👀' },
      { codigo: 'documento_rechazado', nombre: 'Documento Rechazado', icono: '❌' },
      { codigo: 'comentario_agregado', nombre: 'Comentario Agregado', icono: '💬' },
      { codigo: 'archivo_subido', nombre: 'Archivo Subido', icono: '📎' },
      { codigo: 'recordatorio', nombre: 'Recordatorio', icono: '⏰' },
      { codigo: 'sistema', nombre: 'Sistema', icono: '⚙️' }
    ]

    // Combinar con estadísticas
    const tiposConEstadisticas = tiposDisponibles.map(tipo => {
      const estadistica = tipos.find((t: any) => t.tipo === tipo.codigo)
      return {
        ...tipo,
        cantidad: estadistica?.cantidad || 0
      }
    })

    return {
      success: true,
      data: tiposConEstadisticas
    }
  } catch (error) {
    console.error('Error al obtener tipos de notificación:', error)
    return createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor'
    })
  }
})