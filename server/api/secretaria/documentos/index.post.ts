/**
 * POST /api/secretaria/documentos
 * Crear nuevo documento/proceso
 * COMPLETAMENTE CORREGIDO para coincidir con estructura real de BD
 */

import { executeQuery, getConnection } from '../../../../server/utils/database'

export default defineEventHandler(async (event) => {
  try {
    const body = await readBody(event)
    console.log('📥 Creando documento - Datos recibidos:', body)

    // Validaciones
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

      // 3. Crear documento - USANDO ESTRUCTURA REAL DE BD
      const documentoId = generateUUID()

      await connection.execute(`
        INSERT INTO secretaria_documentos (
          id, folio, codigo, flujo_tipo_id, documento_tipo_id,
          titulo, asunto, descripcion, estado, prioridad,
          paso_actual_id, progreso_porcentaje, fecha_solicitud, 
          fecha_vencimiento, solicitante_id, solicitante_nombre,
          created_by, usuario_asignado_id, responsable_actual_nombre
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
      `, [
        documentoId,
        folio,
        body.codigo || folio,
        tipoDocData.flujo_tipo_id,
        body.documento_tipo_id,
        body.titulo,
        body.asunto || '',
        body.descripcion || '',
        body.estado || 'borrador',
        body.prioridad || 'media',
        body.paso_actual_id || null, // ✅ CORRECTO: paso_actual_id
        body.progreso_porcentaje || 0,
        body.fecha_solicitud || new Date().toISOString().split('T')[0], // ✅ CORRECTO: fecha_solicitud
        fechaVencimiento, // ✅ CORRECTO: fecha_vencimiento
        body.solicitante_id || null,
        body.solicitante_nombre || '',
        body.created_by || null, // ✅ CORRECTO: created_by
        body.usuario_asignado_id || null, // ✅ Campo existente
        body.responsable_actual_nombre || '' // ✅ Campo existente
      ])

      // 4. Guardar campos personalizados - CORREGIDO con estructura de BD
      if (body.campos && Array.isArray(body.campos)) {
        for (const campo of body.campos) {
          const campoId = generateUUID()
          
          await connection.execute(`
            INSERT INTO secretaria_documentos_campos (
              id, documento_id, campo_nombre, campo_label, campo_tipo, campo_valor, campo_orden
            ) VALUES (?, ?, ?, ?, ?, ?, ?)
          `, [
            campoId,
            documentoId,
            campo.nombre,
            campo.label,
            campo.tipo,
            typeof campo.valor === 'object' ? JSON.stringify(campo.valor) : String(campo.valor),
            campo.orden || 0
          ])
        }
      }

      // 5. Si hay datos de formulario, guardarlos en campos personalizados
      if (body.datos_formulario && typeof body.datos_formulario === 'object') {
        const camposFormulario = []
        
        // Convertir datos_formulario a campos personalizados
        Object.entries(body.datos_formulario).forEach(([key, value], index) => {
          if (key !== 'customSteps' && key !== 'requiredDocuments') {
            camposFormulario.push({
              nombre: key,
              label: key.charAt(0).toUpperCase() + key.slice(1).replace(/([A-Z])/g, ' $1'),
              tipo: typeof value === 'object' ? 'json' : 'text',
              valor: value,
              orden: index + 100 // Orden más alto para separar de campos principales
            })
          }
        })

        // Guardar campos del formulario
        for (const campo of camposFormulario) {
          const campoId = generateUUID()
          
          await connection.execute(`
            INSERT INTO secretaria_documentos_campos (
              id, documento_id, campo_nombre, campo_label, campo_tipo, campo_valor, campo_orden
            ) VALUES (?, ?, ?, ?, ?, ?, ?)
          `, [
            campoId,
            documentoId,
            campo.nombre,
            campo.label,
            campo.tipo,
            typeof campo.valor === 'object' ? JSON.stringify(campo.valor) : String(campo.valor),
            campo.orden || 0
          ])
        }
      }

      // 6. Registrar en historial
      const historialId = generateUUID()
      
      await connection.execute(`
        INSERT INTO secretaria_documentos_historial (
          id, documento_id, accion, paso_numero, paso_nombre,
          estado_anterior, estado_nuevo, usuario_id, usuario_nombre,
          comentarios, ip_address
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
      `, [
        historialId,
        documentoId,
        'creacion',
        1,
        'Inicio',
        '',
        body.estado || 'borrador',
        body.created_by || null,
        body.solicitante_nombre || '',
        'Documento creado',
        body.ip_address || ''
      ])

      await connection.commit()

      // Obtener documento creado completo
      const docCreado = await executeQuery(`
        SELECT 
          d.*,
          dt.nombre as tipo_documento_nombre,
          ft.nombre as flujo_tipo_nombre
        FROM secretaria_documentos d
        INNER JOIN secretaria_documentos_tipos dt ON d.documento_tipo_id = dt.id
        LEFT JOIN secretaria_flujos_tipos ft ON d.flujo_tipo_id = ft.id
        WHERE d.id = ?
      `, [documentoId])

      return {
        success: true,
        message: `Documento creado exitosamente con folio ${folio}`,
        data: {
          id: documentoId,
          folio,
          ...docCreado[0]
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
    console.error('❌ Error al crear documento:', error)

    if (error.statusCode) {
      throw error
    }

    throw createError({
      statusCode: 500,
      statusMessage: 'Error al crear documento',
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