// api/fiscalizacion/casos/[id]/docevidencias.post.ts
import { executeQuery } from '../../../../utils/database'
import { writeFile, mkdir } from 'fs/promises'
import { v4 as uuidv4 } from 'uuid'
import { existsSync } from 'fs'
import path from 'path'

export default defineEventHandler(async (event) => {
  try {
    const routerCasoId = getRouterParam(event, 'id')
    const body = await readMultipartFormData(event)
    
    console.log('=== INICIO SUBIDA EVIDENCIAS ===')
    console.log('CasoId del router:', routerCasoId)

    // DETECCIÓN DE PARÁMETROS
    let casoId = routerCasoId
    let descripcion = ''
    let tipo = 'documento'
    let usuarioId = 'system'
    const uploadedFiles = []

    // Procesar partes del FormData
    for (const part of body) {
      if ((part.name === 'casoId' || part.name === 'caso_id') && part.data) {
        casoId = part.data.toString('utf-8')
        console.log('✅ CasoId detectado:', casoId)
      }
      else if (part.name === 'descripcion' && part.data) {
        descripcion = part.data.toString('utf-8')
      }
      else if (part.name === 'tipo' && part.data) {
        tipo = part.data.toString('utf-8')
      }
      else if (part.name === 'usuarioId' && part.data) {
        usuarioId = part.data.toString('utf-8')
        console.log('👤 UsuarioId detectado:', usuarioId)
      }
    }

    // VALIDACIONES
    if (!casoId) {
      return {
        success: false,
        message: 'ID del caso es requerido'
      }
    }

    if (!body || body.length === 0) {
      return {
        success: false,
        message: 'No se enviaron archivos'
      }
    }

    // VERIFICAR SI EL CASO EXISTE
    const casoExists = await executeQuery(
      'SELECT id FROM fiscalizacion_casos WHERE id = ?',
      [casoId]
    )
    
    if (casoExists.length === 0) {
      return {
        success: false,
        message: 'El caso especificado no existe'
      }
    }

    // PROCESAR ARCHIVOS
    for (const part of body) {
      if (part.name === 'archivos' && part.filename) {
        const fileName = part.filename
        const fileExtension = path.extname(fileName)
        const baseName = path.basename(fileName, fileExtension)
        const timestamp = Date.now()
        const safeFileName = `${baseName}_${timestamp}${fileExtension}`
        
        // ✅ CREAR DIRECTORIO EN public/uploads (RECOMENDADO)
        const uploadDir = path.join(process.cwd(), 'public', 'uploads', 'fiscalizacion', casoId)
        
        console.log('📁 Intentando crear directorio:', uploadDir)
        
        if (!existsSync(uploadDir)) {
          await mkdir(uploadDir, { recursive: true })
          console.log('✅ Directorio creado exitosamente')
        }

        const filePath = path.join(uploadDir, safeFileName)
        const rutaArchivo = `/uploads/fiscalizacion/${casoId}/${safeFileName}`
        
        // GUARDAR ARCHIVO
        console.log('💾 Guardando archivo en:', filePath)
        await writeFile(filePath, part.data)
        console.log('✅ Archivo guardado exitosamente')

        // VERIFICAR QUE EL ARCHIVO SE CREÓ
        if (!existsSync(filePath)) {
          throw new Error(`El archivo no se creó en: ${filePath}`)
        }

        // GUARDAR EN BASE DE DATOS
        const evidenciaId = uuidv4()
        const query = `
          INSERT INTO fiscalizacion_evidencias (
            id, caso_id, tipo, nombre_archivo, nombre_original,
            ruta_archivo, descripcion, tipo_mime, tamano_bytes,
            fecha_subida, subido_por, estado
          ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, CURDATE(), ?, 'pendiente')
        `

        await executeQuery(query, [
          evidenciaId,
          casoId,
          tipo,
          safeFileName,
          fileName,
          rutaArchivo,
          descripcion || `Archivo adjunto: ${fileName}`,
          part.type || 'application/octet-stream',
          part.data.length,
          usuarioId
        ])

        console.log('💾 Evidencia guardada en BD con ID:', evidenciaId)

        uploadedFiles.push({
          id: evidenciaId,
          nombre_original: fileName,
          nombre_archivo: safeFileName,
          ruta_archivo: rutaArchivo,
          tamaño: part.data.length,
          tipo: tipo,
          descripcion: descripcion,
          subido_por: usuarioId
        })
      }
    }

    console.log('✅ Subida completada. Archivos procesados:', uploadedFiles.length)

    return {
      success: true,
      data: uploadedFiles,
      message: `${uploadedFiles.length} archivo(s) subido(s) correctamente`
    }

  } catch (error: any) {
    console.error('❌ Error crítico al subir archivos:', error)
    return {
      success: false,
      message: `Error al subir archivos: ${error.message}`
    }
  }
})