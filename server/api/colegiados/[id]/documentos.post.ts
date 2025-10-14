import { v4 as uuidv4 } from 'uuid'
import { writeFile, mkdir, unlink } from 'fs/promises'
import { join } from 'path'
import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const colegiadoId = getRouterParam(event, 'id')
    if (!colegiadoId) return { success: false, message: 'ID requerido' }

    const form = await readMultipartFormData(event)
    if (!form) return { success: false, message: 'No se recibieron datos' }

    // Asegurarnos que la carpeta exista
    await mkdir(join(process.cwd(), 'public', 'uploads', 'documentos'), { recursive: true })

    // Buscamos entradas con nombre 'documento_{tipo}' y procesamos todas las encontradas
    const processed: Array<{ tipo: string; ruta: string; nombre: string }> = []
    for (const field of form) {
      if (field && field.filename && typeof field.name === 'string' && field.name.startsWith('documento_')) {
        const tipo = String(field.name).replace('documento_', '')
        const docId = uuidv4()
        const filename = field.filename || `${docId}`
        const ruta = join('uploads', 'documentos', `${docId}_${filename}`)

        try {
          // Guardar en disco
          await writeFile(join(process.cwd(), 'public', ruta), field.data)

          // Verificar si ya existe un documento para este colegiado y tipo
          const existing: any = await executeQuery(
            `SELECT id, ruta_archivo FROM colegiado_documentos WHERE colegiado_id = ? AND tipo_documento = ? LIMIT 1`,
            [colegiadoId, tipo]
          )

          if (existing && existing.length && existing[0].id) {
            const existingRow = existing[0]
            // Actualizar la fila existente
            await executeQuery(
              `UPDATE colegiado_documentos SET nombre_archivo = ?, ruta_archivo = ?, tamaño_archivo = ?, tipo_mime = ?, fecha_subida = NOW() WHERE id = ?`,
              [filename, ruta, field.data.length, field.type, existingRow.id]
            )

            // Intentar borrar archivo viejo si existía
            try {
              const oldRuta = existingRow.ruta_archivo || ''
              const oldPath = oldRuta.startsWith('/') ? join(process.cwd(), 'public', oldRuta.slice(1)) : join(process.cwd(), 'public', oldRuta)
              await unlink(oldPath).catch(() => {})
            } catch (e) {
              // no bloquear si falla el borrado
            }

            processed.push({ tipo, ruta: `/${ruta}`, nombre: filename })
          } else {
            // Insertar nueva fila
            await executeQuery(
              `INSERT INTO colegiado_documentos (id, colegiado_id, tipo_documento, nombre_archivo, ruta_archivo, tamaño_archivo, tipo_mime, fecha_subida)
               VALUES (?, ?, ?, ?, ?, ?, ?, NOW())`,
              [docId, colegiadoId, tipo, filename, ruta, field.data.length, field.type]
            )

            processed.push({ tipo, ruta: `/${ruta}`, nombre: filename })
          }
        } catch (e) {
          // si falla la escritura o BD, intentar limpiar el archivo escrito
          try { await unlink(join(process.cwd(), 'public', ruta)).catch(() => {}) } catch(e2){}
          console.error('Error procesando campo', field.name, e)
          // continuar con otros campos
        }
      }
    }

    if (processed.length === 0) {
      return { success: false, message: 'No se encontró campo documento_{tipo} en el form' }
    }

    return { success: true, message: 'Documentos subidos', data: processed }
  } catch (err) {
    console.error('Error uploading documento:', err)
    return { success: false, message: 'Error interno' }
  }
})
