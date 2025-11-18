import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')
    if (!id) {
      return { success: false, message: 'ID de hermano requerido' }
    }

    // Obtener documentos del hermano desde la tabla colegiado_documentos
    const documentos = await executeQuery(`
      SELECT 
        id,
        tipo_documento,
        nombre_archivo,
        ruta_archivo,
        tamaño_archivo as tamano,
        estado,
        fecha_subida,
        observaciones as descripcion
      FROM colegiado_documentos
      WHERE colegiado_id = ?
      ORDER BY fecha_subida DESC
    `, [id])

    // Organizar documentos por tipo
    const documentosOrganizados: Record<string, any> = {}
    
    if (documentos && Array.isArray(documentos)) {
      documentos.forEach((doc: any) => {
        const tipo = doc.tipo_documento
        documentosOrganizados[tipo] = {
          id: doc.id,
          nombre_archivo: doc.nombre_archivo,
          ruta_archivo: doc.ruta_archivo,
          tamano: doc.tamano,
          estado: doc.estado,
          fecha_subida: doc.fecha_subida,
          descripcion: doc.descripcion,
          // Generar URL pública accesible
          url: doc.ruta_archivo ? `${doc.ruta_archivo}` : null
        }
      })
    }

    return {
      success: true,
      data: documentosOrganizados,
      total: documentos?.length || 0
    }
  } catch (error: any) {
    console.error('Error obteniendo documentos del hermano:', error)
    return {
      success: false,
      message: error.message || 'Error al obtener documentos',
      data: {}
    }
  }
})
