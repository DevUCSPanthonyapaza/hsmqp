import { executeQuery } from '../../utils/database'
import { v4 as uuidv4 } from 'uuid'

export default defineEventHandler(async (event) => {
  try {
    const body = await readBody(event)
    const { nombre, descripcion, es_categoria_base, categoria_padre_id } = body
    if (!nombre) return { success: false, message: 'nombre es requerido' }
    const id = uuidv4()
    await executeQuery(`INSERT INTO colegiado_categorias (id, nombre, descripcion, es_categoria_base, categoria_padre_id, activa, created_at) VALUES (?, ?, ?, ?, ?, 1, NOW())`, [id, nombre, descripcion || '', es_categoria_base ? 1 : 0, categoria_padre_id || null])
    return { success: true, data: { id, nombre, descripcion, es_categoria_base, categoria_padre_id } }
  } catch (err: any) {
    console.error('Error al crear categoria:', err)
    return { success: false, message: 'Error interno' }
  }
})
