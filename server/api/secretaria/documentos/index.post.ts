/**
 * POST /api/secretaria/documentos
 * Crear nuevo documento/proceso COMPLETO con pasos y anexos - CORREGIDO
 */

import { executeQuery, getConnection } from '../../../../server/utils/database'

export default defineEventHandler(async (event) => {
  try {
    const body = await readBody(event)
    console.log('📥 Creando documento COMPLETO - Datos recibidos:', body)

    // Validaciones básicas
    if (!body.documento_tipo_id) {
      throw createError({
        statusCode: 400,
        statusMessage: 'El tipo de documento es requerido'
      })
    }

    if (!body.titulo) {
      throw createError({
        statusCode: 400,
        statusMessage: 'El título es requerido'
      })
    }

    // Validar que el tipo de documento existe
    const tipoDoc = await executeQuery(`
      SELECT * FROM secretaria_documentos_tipos 
      WHERE id = ? AND activo = 1
    `, [body.documento_tipo_id])

    if (tipoDoc.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Tipo de documento no encontrado o inactivo'
      })
    }

    const tipoDocData = tipoDoc[0] as any
    const connection = await getConnection()

    try {
      await connection.beginTransaction()

      // 1. Generar folio único
      const [ultimoFolio] = await executeQuery(`
        SELECT folio FROM secretaria_documentos 
        ORDER BY created_at DESC 
        LIMIT 1
      `) as any[]

      let nuevoFolioNum = 1
      if (ultimoFolio && ultimoFolio.folio) {
        const match = ultimoFolio.folio.match(/SEC-(\d{4})-(\d+)/)
        if (match) {
          nuevoFolioNum = parseInt(match[2]) + 1
        }
      }

      const anio = new Date().getFullYear()
      const folio = `SEC-${anio}-${String(nuevoFolioNum).padStart(6, '0')}`

      // 2. Calcular fecha de vencimiento si aplica
      let fechaVencimiento = body.fecha_vencimiento || null
      if (!fechaVencimiento && tipoDocData.dias_vigencia) {
        const fecha = new Date()
        fecha.setDate(fecha.getDate() + tipoDocData.dias_vigencia)
        fechaVencimiento = fecha.toISOString().split('T')[0]
      }

      // 3. Crear documento principal - CORREGIDO: paso_actual_id como NULL inicialmente
      const documentoId = generateUUID()
      const now = new Date()

      await connection.execute(`
        INSERT INTO secretaria_documentos (
          id, folio, codigo, flujo_tipo_id, documento_tipo_id,
          titulo, asunto, descripcion, estado, prioridad,
          paso_actual_id, progreso_porcentaje, fecha_solicitud, 
          fecha_vencimiento, solicitante_id, solicitante_nombre,
          created_by, usuario_asignado_id, responsable_actual_nombre,
          created_at, updated_at
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
      `, [
        documentoId,
        folio,
        body.codigo || folio,
        tipoDocData.flujo_tipo_id,
        body.documento_tipo_id,
        body.titulo,
        body.asunto || body.titulo,
        body.descripcion || '',
        body.estado || 'borrador',
        body.prioridad || 'media',
        null, // paso_actual_id se actualizará DESPUÉS de crear los pasos
        body.progreso_porcentaje || 0,
        body.fecha_solicitud || new Date().toISOString().split('T')[0],
        fechaVencimiento,
        body.solicitante_id || null,
        body.solicitante_nombre || '',
        body.created_by || null,
        body.usuario_asignado_id || null,
        body.responsable_actual_nombre || '',
        now,
        now
      ])

      // 4. CREAR PASOS DEL DOCUMENTO - CORREGIDO
      let primerPasoId = null
      
      if (body.customSteps && Array.isArray(body.customSteps)) {
        console.log(`🔄 Creando ${body.customSteps.length} pasos para el documento`)
        
        for (const [index, paso] of body.customSteps.entries()) {
          const pasoId = generateUUID()
          const orden = index + 1
          
          // Guardar ID del primer paso para actualizar documento principal
          if (orden === 1) {
            primerPasoId = pasoId
          }
          
          // Determinar el rol responsable basado en la configuración
          let rolResponsable = paso.role || 'solicitante'
          
          await connection.execute(`
            INSERT INTO secretaria_documentos_pasos (
              id, documento_id, codigo, orden, nombre, descripcion,
              rol_responsable, dias_estimados, requiere_firma,
              permite_delegacion, estado, created_at, updated_at
            ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
          `, [
            pasoId,
            documentoId,
            `PASO-${orden}`,
            orden,
            paso.name || `Paso ${orden}`,
            paso.descripcion || '',
            rolResponsable,
            paso.duration || 3,
            paso.requiere_firma ? 1 : 0,
            paso.permite_delegacion ? 1 : 0,
            'borrador',
            now,
            now
          ])

          // 5. CREAR ANEXOS PARA CADA PASO - CORREGIDO
          if (paso.documentos && Array.isArray(paso.documentos)) {
            console.log(`📎 Creando ${paso.documentos.length} anexos para el paso ${orden}`)
            
            for (const documento of paso.documentos) {
              const anexoId = generateUUID()
              
              // Buscar el tipo de anexo en la configuración usando código o nombre
              let anexoTipoId = null
              if (documento.codigo || documento.id) {
                const [tipoAnexo] = await executeQuery(`
                  SELECT id FROM secretaria_documentos_tipos_anexos 
                  WHERE documento_tipo_id = ? AND (codigo = ? OR id = ?) AND activo = 1
                  LIMIT 1
                `, [body.documento_tipo_id, documento.codigo || documento.id, documento.id]) as any[]
                
                anexoTipoId = tipoAnexo?.id || null
              }

              // Determinar tipo MIME basado en tipo_archivo
              let tipoMime = documento.tipo_mime || 'application/octet-stream'
              if (documento.tipo_archivo) {
                if (documento.tipo_archivo.includes('pdf')) tipoMime = 'application/pdf'
                else if (documento.tipo_archivo.includes('jpg') || documento.tipo_archivo.includes('jpeg')) tipoMime = 'image/jpeg'
                else if (documento.tipo_archivo.includes('png')) tipoMime = 'image/png'
                else if (documento.tipo_archivo.includes('doc')) tipoMime = 'application/msword'
              }

              await connection.execute(`
                INSERT INTO secretaria_documentos_anexos (
                  id, documento_id, anexo_tipo_id, paso_orden,
                  nombre_archivo, nombre_original, ruta_archivo,
                  tipo_mime, tamano_bytes,
                  uploaded_by, observaciones, created_at, updated_at
                ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
              `, [
                anexoId,
                documentoId,
                anexoTipoId,
                orden,
                documento.nombre_archivo || `${documento.nombre || 'documento'}_pendiente`,
                documento.nombre_original || documento.nombre || 'Documento sin nombre',
                documento.ruta_archivo || '/pendiente',
                tipoMime,
                documento.tamano_bytes || 0,

                body.created_by || null,
                documento.descripcion || `Documento para ${paso.name || `Paso ${orden}`}`,
                now,
                now
              ])
            }
          }
        }

        console.log(`✅ Pasos y anexos creados para el documento ${documentoId}`)

      }

      // 10. Registrar en historial - CORREGIDO
      const historialId = generateUUID()
      
      await connection.execute(`
        INSERT INTO secretaria_documentos_historial (
          id, documento_id, accion, paso_numero, paso_nombre,
          estado_anterior, estado_nuevo, usuario_id, usuario_nombre,
          comentarios, ip_address, created_at
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
      `, [
        historialId,
        documentoId,
        'creacion',
        1,
        'Inicio del proceso',
        '',
        body.estado || 'borrador',
        body.created_by || null,
        body.solicitante_nombre || '',
        'Documento y flujo creado exitosamente',
        body.ip_address || '',
        now
      ])

      await connection.commit()
      console.log(`✅ Documento creado con ID: ${documentoId} y folio: ${folio}`)
      // 11. Obtener documento creado completo con sus pasos y anexos
      const docCompleto = await executeQuery(`
        SELECT 
          d.*,
          dt.nombre as tipo_documento_nombre,
          ft.nombre as flujo_tipo_nombre,
          (SELECT COUNT(*) FROM secretaria_documentos_pasos WHERE documento_id = d.id) as total_pasos,
          (SELECT COUNT(*) FROM secretaria_documentos_anexos WHERE documento_id = d.id) as total_anexos
        FROM secretaria_documentos d
        INNER JOIN secretaria_documentos_tipos dt ON d.documento_tipo_id = dt.id
        LEFT JOIN secretaria_flujos_tipos ft ON d.flujo_tipo_id = ft.id
        WHERE d.id = ?
      `, [documentoId])
      console.log('📄 Documento completo obtenido:', docCompleto)
      // Obtener los pasos creados
      const pasosCreados = await executeQuery(`
        SELECT * FROM secretaria_documentos_pasos 
        WHERE documento_id = ? 
        ORDER BY orden ASC
      `, [documentoId])
      console.log('🚶 Pasos creados obtenidos:', pasosCreados)
      // Obtener los anexos creados
      const anexosCreados = await executeQuery(`
        SELECT * FROM secretaria_documentos_anexos 
        WHERE documento_id = ? 
        ORDER BY paso_orden ASC
      `, [documentoId])

      console.log(`✅ Documento COMPLETO creado: ${docCompleto[0].folio}`)
      console.log(`📊 Pasos creados: ${pasosCreados.length}`)
      console.log(`📎 Anexos creados: ${anexosCreados.length}`)

      return {
        success: true,
        message: `Proceso creado exitosamente con ${pasosCreados.length} pasos y ${anexosCreados.length} anexos`,
        data: {
          id: documentoId,
          folio,
          ...docCompleto[0],
          pasos: pasosCreados,
          anexos: anexosCreados
        }
      }

    } catch (error) {
      await connection.rollback()
      console.error('❌ Error en transacción:', error)
      throw error
    } finally {
      connection.release()
    }

  } catch (error: any) {
    console.error('❌ Error al crear documento completo:', error)

    if (error.statusCode) {
      throw error
    }

    throw createError({
      statusCode: 500,
      statusMessage: 'Error al crear el proceso completo',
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