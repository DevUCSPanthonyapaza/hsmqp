/**
 * POST /api/secretaria/documentos/:id/firmar
 * Guardar firma digital en documento
 */

import { executeQuery } from '../../../../../../server/utils/database'
import { writeFile, mkdir } from 'fs/promises'
import { existsSync } from 'fs'
import { join } from 'path'
import crypto from 'crypto'

const UPLOAD_DIR = 'public/uploads/secretaria/firmas'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')
    const body = await readBody(event)

    if (!id) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID del documento es requerido'
      })
    }

    // Validaciones
    if (!body.usuario_id) {
      throw createError({
        statusCode: 400,
        statusMessage: 'Usuario ID es requerido'
      })
    }

    if (!body.tipo_firma || !['canvas', 'upload', 'digital'].includes(body.tipo_firma)) {
      throw createError({
        statusCode: 400,
        statusMessage: 'Tipo de firma inválido. Debe ser: canvas, upload o digital'
      })
    }

    if (body.tipo_firma !== 'digital' && !body.firma_data) {
      throw createError({
        statusCode: 400,
        statusMessage: 'Datos de la firma son requeridos'
      })
    }

    // Verificar documento
    const documentos = await executeQuery(`
      SELECT 
        d.*,
        dt.requiere_firma
      FROM secretaria_documentos d
      INNER JOIN secretaria_documentos_tipos dt ON d.documento_tipo_id = dt.id
      WHERE d.id = ?
    `, [id])

    if (documentos.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Documento no encontrado'
      })
    }

    const documento = documentos[0] as any

    if (documento.requiere_firma === 0) {
      throw createError({
        statusCode: 400,
        statusMessage: 'Este documento no requiere firma'
      })
    }

    // Verificar si ya firmó
    const yaFirmo = await executeQuery(`
      SELECT id FROM secretaria_documentos_firmas
      WHERE documento_id = ? AND usuario_id = ?
    `, [id, body.usuario_id])

    if (yaFirmo.length > 0) {
      throw createError({
        statusCode: 409,
        statusMessage: 'Este usuario ya firmó el documento'
      })
    }

    const connection = await getConnection()

    try {
      await connection.beginTransaction()

      let rutaFirma = null
      let hashFirma = null

      // Procesar firma según tipo
      if (body.tipo_firma === 'canvas' || body.tipo_firma === 'upload') {
        // Firma es base64 o archivo
        const firmaData = body.firma_data

        // Crear directorio si no existe
        const uploadPath = join(process.cwd(), UPLOAD_DIR)
        if (!existsSync(uploadPath)) {
          await mkdir(uploadPath, { recursive: true })
        }

        // Generar nombre único
        const timestamp = Date.now()
        const extension = body.tipo_firma === 'canvas' ? 'png' : 'jpg'
        const fileName = `firma_${body.usuario_id}_${timestamp}.${extension}`
        const filePath = join(uploadPath, fileName)

        // Si es base64, convertir
        if (firmaData.startsWith('data:image')) {
          const base64Data = firmaData.replace(/^data:image\/\w+;base64,/, '')
          const buffer = Buffer.from(base64Data, 'base64')
          await writeFile(filePath, buffer)
        } else {
          // Asumir que es buffer
          await writeFile(filePath, firmaData)
        }

        rutaFirma = `/uploads/secretaria/firmas/${fileName}`

        // Generar hash
        hashFirma = crypto.createHash('sha256').update(firmaData).digest('hex')
      }

      // Obtener IP del usuario
      const ipAddress = getRequestIP(event) || '0.0.0.0'

      // Insertar firma
      const firmaId = generateUUID()

      await connection.execute(`
        INSERT INTO secretaria_documentos_firmas (
          id, documento_id, usuario_id, tipo_firma,
          ruta_firma, hash_firma, ip_address, comentario
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?)
      `, [
        firmaId,
        id,
        body.usuario_id,
        body.tipo_firma,
        rutaFirma,
        hashFirma,
        ipAddress,
        body.comentario || ''
      ])

      // Registrar en historial
      const historialId = generateUUID()
      
      await connection.execute(`
        INSERT INTO secretaria_documentos_historial (
          id, documento_id, tipo_cambio, comentario, usuario_id
        ) VALUES (?, ?, ?, ?, ?)
      `, [
        historialId,
        id,
        'firma_agregada',
        'Documento firmado digitalmente',
        body.usuario_id
      ])

      // Actualizar estado si es necesario
      if (documento.estado === 'pendiente_aprobacion' && body.aprobar) {
        await connection.execute(`
          UPDATE secretaria_documentos
          SET estado = 'aprobado', updated_at = NOW()
          WHERE id = ?
        `, [id])
      }

      await connection.commit()

      return {
        success: true,
        message: 'Firma guardada exitosamente',
        data: {
          id: firmaId,
          ruta: rutaFirma,
          hash: hashFirma,
          fecha_firma: new Date().toISOString()
        }
      }

    } catch (error) {
      await connection.rollback()
      throw error
    } finally {
      connection.release()
    }

  } catch (error: any) {
    console.error('Error al guardar firma:', error)

    if (error.statusCode) {
      throw error
    }

    throw createError({
      statusCode: 500,
      statusMessage: 'Error al guardar firma',
      data: { message: error.message }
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
