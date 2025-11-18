import { executeQuery } from '../../utils/database'
import { v4 as uuidv4 } from 'uuid'

export default defineEventHandler(async (event) => {
  try {
    const body = await readBody(event)

    if (!body.codigo || !body.nombre) {
      return {
        success: false,
        message: 'El código y nombre son obligatorios'
      }
    }

    const id = uuidv4()
    const activo = body.activo !== undefined ? body.activo : 1

    await executeQuery(
      `INSERT INTO tipo_documento_ingreso (id, codigo, nombre, descripcion, activo, created_at)
       VALUES (?, ?, ?, ?, ?, NOW())`,
      [id, body.codigo, body.nombre, body.descripcion || null, activo]
    )

    return {
      success: true,
      message: 'Tipo de documento creado correctamente',
      data: { id, ...body, activo }
    }
  } catch (err: any) {
    console.error('Error en POST /api/tipos-documento-ingreso:', err)
    return {
      success: false,
      message: err.message || 'Error al crear tipo de documento'
    }
  }
})
