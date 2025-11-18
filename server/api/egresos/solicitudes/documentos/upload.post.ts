import { v4 as uuidv4 } from 'uuid'
import { promises as fs } from 'fs'
import path from 'path'
import { executeQuery } from '../../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const formData = await readMultipartFormData(event)
    
    if (!formData || formData.length === 0) {
      return {
        success: false,
        message: 'No se recibieron archivos'
      }
    }

    const uploadDir = path.join(process.cwd(), 'public', 'uploads', 'solicitudes')
    
    // Crear directorio si no existe
    try {
      await fs.access(uploadDir)
    } catch {
      await fs.mkdir(uploadDir, { recursive: true })
    }

    const documentosSubidos = []

    for (const file of formData) {
      if (file.filename && file.data) {
        // Generar nombre único
        const ext = path.extname(file.filename)
        const nombreUnico = `${uuidv4()}${ext}`
        const rutaCompleta = path.join(uploadDir, nombreUnico)
        const rutaRelativa = `/uploads/solicitudes/${nombreUnico}`

        // Guardar archivo
        await fs.writeFile(rutaCompleta, file.data)

        documentosSubidos.push({
          nombre_archivo: file.filename,
          ruta_archivo: rutaRelativa,
          tipo_mime: file.type || 'application/octet-stream',
          tamano_bytes: file.data.length
        })
      }
    }

    return {
      success: true,
      message: `${documentosSubidos.length} archivo(s) subido(s) exitosamente`,
      data: documentosSubidos
    }

  } catch (error: any) {
    console.error('Error al subir archivos:', error)
    return {
      success: false,
      message: 'Error al subir archivos',
      error: error.message
    }
  }
})
