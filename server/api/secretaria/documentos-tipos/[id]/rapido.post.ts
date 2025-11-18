// server/api/secretaria/documentos-tipos/[id]/anexos/rapido.post.ts
import { executeQuery } from '../../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const documentoTipoId = getRouterParam(event, 'id')
    const { nombre, descripcion, paso_orden = 1 } = await readBody(event)

    if (!documentoTipoId || !nombre) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID del tipo de documento y nombre son requeridos'
      })
    }

    // Generar código único
    const codigo = nombre
      .toLowerCase()
      .normalize('NFD')
      .replace(/[\u0300-\u036f]/g, '')
      .replace(/[^a-z0-9\s]/g, '')
      .replace(/\s+/g, '_')
      .substring(0, 50)

    const nuevoTipoId = generateUUID()
    
    console.log('Creando tipo de anexo rápido con ID:', documentoTipoId)

    await executeQuery(`
      INSERT INTO secretaria_documentos_tipos_anexos 
      (id, documento_tipo_id, codigo, nombre, descripcion, paso_orden, obligatorio, activo, orden) 
      VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)
    `, [
      nuevoTipoId,
      documentoTipoId,
      codigo,
      nombre,
      descripcion || '',
      paso_orden,
      0, // No obligatorio por defecto
      1, // Activo
      999 // Orden alto para nuevos
    ])

    return {
      success: true,
      message: 'Tipo de anexo creado exitosamente',
      data: {
        id: nuevoTipoId,
        nombre,
        descripcion: descripcion || '',
        paso_orden,
        obligatorio: false,
        es_nuevo: true
      }
    }

  } catch (error: any) {
    console.error('Error al crear tipo de anexo:', error)
    throw createError({
      statusCode: 500,
      statusMessage: 'Error al crear tipo de anexo'
    })
  }
})

function generateUUID(): string {
  return 'xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx'.replace(/[xy]/g, function(c) {
    const r = Math.random() * 16 | 0
    const v = c === 'x' ? r : (r & 0x3 | 0x8)
    return v.toString(16)
  })
}