/**
 * PUT /api/secretaria/documentos/:id
 * Actualizar documento existente
 * CON LÓGICA DE PROGRESO, HISTORIAL Y ACTUALIZACIÓN DE ESTADOS DE PASOS
 */

import { executeQuery, getConnection } from '../../../utils/database'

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

    // Verificar que existe
    const existe = await executeQuery(`
      SELECT * FROM secretaria_documentos WHERE id = ?
    `, [id])

    if (existe.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Documento no encontrado'
      })
    }

    const documentoActual = existe[0] as any

    const connection = await getConnection()

    try {
      await connection.beginTransaction()

      // 1. Obtener información de pasos para cálculos
      let pasosDocumento: any[] = []
      try {
        pasosDocumento = await executeQuery(`
          SELECT id, orden, estado, nombre, rol_responsable FROM secretaria_documentos_pasos 
          WHERE documento_id = ? ORDER BY orden
        `, [id])
        console.log(`📋 Pasos obtenidos: ${pasosDocumento.length}`)
        console.log('📋 Detalle de pasos:', pasosDocumento)
      } catch (error) {
        console.log('⚠️  No se pudieron obtener los pasos para cálculo de progreso', error)
      }

      // 2. Función para actualizar estados de pasos de "borrador" a "pendiente"
      const actualizarEstadosPasos = async (nuevoEstadoDocumento: string, pasoActualId?: string) => {
        try {
          let pasosActualizados = 0
          console.log('🔄 Actualizando estados de pasos si es necesario...', nuevoEstadoDocumento)
          
          // Si el documento cambia a "en_proceso", actualizar el primer paso a "pendiente"
          if (nuevoEstadoDocumento === 'en_proceso' && pasosDocumento.length > 0) {
            const primerPaso = pasosDocumento[0]
            console.log('🔄 Verificando primer paso para actualizar:', primerPaso, 'Estado:', primerPaso.estado)
            
            if (primerPaso.estado === 'borrador') {
              console.log('🔄 Actualizando primer paso a pendiente:', primerPaso.nombre, primerPaso.id, id)
              await executeQuery(`
                UPDATE secretaria_documentos_pasos 
                SET estado = 'en_revision', updated_at = NOW()
                WHERE id = ? AND documento_id = ?
              `, [primerPaso.id, id])
              
              pasosActualizados++
              console.log(`🔄 Paso actualizado a en_revision: ${primerPaso.nombre}`)
            }
          }
          
          // Si se proporciona un paso actual, actualizar ese paso específico
          if (pasoActualId && pasosDocumento.length > 0) {
            const pasoActual = pasosDocumento.find(p => p.id === pasoActualId)
            
            if (pasoActual && pasoActual.estado === 'borrador') {
              await executeQuery(`
                UPDATE secretaria_documentos_pasos 
                SET estado = 'en_revision', updated_at = NOW()
                WHERE id = ? AND documento_id = ?
              `, [pasoActual.id, id])
              
              pasosActualizados++
              console.log(`🔄 Paso actual actualizado a en_revision: ${pasoActual.nombre}`)
            }
          }
          
          // Actualizar todos los pasos en "borrador" a "pendiente" si el documento está en proceso
          if (nuevoEstadoDocumento === 'en_proceso') {
            const pasosBorrador = pasosDocumento.filter(p => p.estado === 'borrador')
            console.log(`🔄 Pasos en borrador encontrados: ${pasosBorrador.length}`)
            
            for (const paso of pasosBorrador) {
              await executeQuery(`
                UPDATE secretaria_documentos_pasos 
                SET estado = 'en_revision', updated_at = NOW()
                WHERE id = ? AND documento_id = ?
              `, [paso.id, id])
              
              pasosActualizados++
              console.log(`🔄 Paso actualizado a en_revision: ${paso.nombre}`)
            }
          }
          
          if (pasosActualizados > 0) {
            console.log(`✅ ${pasosActualizados} pasos actualizados de 'borrador' a 'pendiente'`)
          }
          
          return pasosActualizados
        } catch (error) {
          console.error('❌ Error actualizando estados de pasos:', error)
          return 0
        }
      }

      // 3. Función para calcular progreso basado en estado y pasos
      const calcularProgreso = (estado: string, pasoActualId?: string) => {
        let progreso = documentoActual.progreso_porcentaje || 0
        
        // Lógica de progreso basada en estado
        switch (estado) {
          case 'borrador':
            progreso = 0
            break
          case 'en_proceso':
            progreso = Math.max(progreso, 10) // Mínimo 10% al iniciar
            break
          case 'en_revision':
            progreso = Math.max(progreso, 30)
            break
          case 'aprobado':
            progreso = Math.max(progreso, 80)
            break
          case 'completado':
          case 'archivado':
            progreso = 100
            break
          case 'rechazado':
          case 'cancelado':
            progreso = Math.min(progreso, 50) // No avanza más del 50% si se rechaza
            break
        }
        
        // Si se proporciona un paso actual y tenemos información de pasos, calcular progreso basado en pasos
        if (pasoActualId && pasosDocumento && pasosDocumento.length > 0) {
          try {
            const pasoActualObj = pasosDocumento.find(p => p.id === pasoActualId)
            
            if (pasoActualObj && pasoActualObj.orden) {
              const totalPasos = pasosDocumento.length
              const pasoActualNum = pasoActualObj.orden
              
              if (totalPasos > 0 && pasoActualNum > 0) {
                const progresoPorPasos = (pasoActualNum / totalPasos) * 100
                progreso = Math.max(progreso, progresoPorPasos)
              }
            }
          } catch (error) {
            console.log('⚠️  No se pudo calcular progreso por pasos, usando lógica por estado:', error)
          }
        }
        
        return Math.min(Math.max(progreso, 0), 100) // Asegurar entre 0-100%
      }

      // 4. Calcular progreso automáticamente
      const nuevoEstado = body.estado || documentoActual.estado
      const nuevoPasoActualId = body.paso_actual_id || body.paso_actual || documentoActual.paso_actual_id
      
      const progresoCalculado = calcularProgreso(nuevoEstado, nuevoPasoActualId)

      // 5. Actualizar estados de pasos si es necesario
      console.log('Iniciando actualización de estados de pasos si es necesario... Estado:', nuevoEstado)
      const pasosActualizados = await actualizarEstadosPasos(nuevoEstado, nuevoPasoActualId)

      // 6. Preparar actualizaciones
      const updates: string[] = []
      const params: any[] = []
      const cambios: string[] = []

      // Campos válidos según la estructura de secretaria_documentos
      const camposValidos = {
        titulo: body.titulo,
        asunto: body.asunto,
        descripcion: body.descripcion,
        estado: nuevoEstado,
        prioridad: body.prioridad,
        paso_actual_id: nuevoPasoActualId,
        progreso_porcentaje: body.progreso_porcentaje !== undefined ? body.progreso_porcentaje : progresoCalculado,
        fecha_vencimiento: body.fecha_vencimiento || body.fecha_limite,
        usuario_asignado_id: body.usuario_asignado_id,
        responsable_actual_nombre: body.responsable_actual_nombre,
        solicitante_id: body.solicitante_id,
        solicitante_nombre: body.solicitante_nombre,
        documento_tipo_id: body.documento_tipo_id,
        flujo_tipo_id: body.flujo_tipo_id,
        fecha_completado: (nuevoEstado === 'completado' || nuevoEstado === 'archivado') && !documentoActual.fecha_completado ? new Date() : undefined,
      }

      // Procesar cada campo válido
      Object.entries(camposValidos).forEach(([campo, valor]) => {
        if (valor !== undefined && valor !== null) {
          updates.push(`${campo} = ?`)
          params.push(valor)
          
          // Registrar cambios para el historial
          if (documentoActual[campo] !== valor) {
            const valorAnterior = documentoActual[campo] || 'vacío'
            const valorNuevo = valor || 'vacío'
            
            if (campo === 'estado') {
              cambios.push(`Estado cambiado: ${valorAnterior} → ${valorNuevo}`)
            } else if (campo === 'prioridad') {
              cambios.push(`Prioridad cambiada: ${valorAnterior} → ${valorNuevo}`)
            } else if (campo === 'titulo') {
              cambios.push(`Título actualizado`)
            } else if (campo === 'usuario_asignado_id') {
              cambios.push(`Usuario asignado modificado`)
            } else if (campo === 'paso_actual_id') {
              cambios.push(`Paso actual actualizado`)
            } else if (campo === 'progreso_porcentaje') {
              cambios.push(`Progreso actualizado: ${valorAnterior}% → ${valorNuevo}%`)
            } else if (campo === 'fecha_vencimiento') {
              cambios.push(`Fecha de vencimiento actualizada`)
            } else if (campo === 'fecha_completado' && valor) {
              cambios.push(`Documento marcado como completado`)
            }
          }
        }
      })

      // Registrar cambios en pasos si hubo actualizaciones
      if (pasosActualizados > 0) {
        cambios.push(`${pasosActualizados} paso(s) actualizado(s) de 'borrador' a 'pendiente'`)
      }

      // Siempre actualizar updated_at
      updates.push('updated_at = NOW()')

      // 7. Ejecutar UPDATE del documento
      if (updates.length > 0) {
        // Agregar ID al final para el WHERE
        params.push(id)

        console.log('📝 Ejecutando UPDATE:', {
          query: `UPDATE secretaria_documentos SET ${updates.join(', ')} WHERE id = ?`,
          params: params,
          progresoCalculado: progresoCalculado,
          pasosActualizados: pasosActualizados
        })

        await executeQuery(`
          UPDATE secretaria_documentos 
          SET ${updates.join(', ')}
          WHERE id = ?
        `, params)

        console.log('✅ Documento actualizado correctamente:', {
          id: id,
          progreso: progresoCalculado,
          cambios: cambios.length,
          pasosActualizados: pasosActualizados
        })
      }

      // 8. Actualizar campos personalizados
      if (body.campos && Array.isArray(body.campos)) {
        console.log('📝 Actualizando campos personalizados:', body.campos.length)
        
        for (const campo of body.campos) {
          if (!campo.campo_nombre) continue

          const campoId = generateUUID()

          // Verificar si ya existe el campo
          const campoExiste = await executeQuery(`
            SELECT id FROM secretaria_documentos_campos
            WHERE documento_id = ? AND campo_nombre = ?
          `, [id, campo.campo_nombre])

          const valorCampo = typeof campo.campo_valor === 'object' ? 
            JSON.stringify(campo.campo_valor) : String(campo.campo_valor || '')

          if (campoExiste.length > 0) {
            // Actualizar campo existente
            await executeQuery(`
              UPDATE secretaria_documentos_campos
              SET campo_valor = ?, updated_at = NOW()
              WHERE documento_id = ? AND campo_nombre = ?
            `, [valorCampo, id, campo.campo_nombre])
          } else {
            // Insertar nuevo campo
            await executeQuery(`
              INSERT INTO secretaria_documentos_campos (
                id, documento_id, campo_nombre, campo_label, 
                campo_tipo, campo_valor, campo_orden
              ) VALUES (?, ?, ?, ?, ?, ?, ?)
            `, [
              campoId,
              id,
              campo.campo_nombre,
              campo.campo_label || campo.campo_nombre,
              campo.campo_tipo || 'text',
              valorCampo,
              campo.campo_orden || 0
            ])
          }
        }
      }

      // 9. Registrar en historial (REEMPLAZA EL TRIGGER)
      const debeRegistrarHistorial = 
        (body.estado && body.estado !== documentoActual.estado) ||
        (body.paso_actual_id && body.paso_actual_id !== documentoActual.paso_actual_id) ||
        cambios.length > 0 ||
        body.comentarios ||
        pasosActualizados > 0

      if (debeRegistrarHistorial) {
        const historialId = generateUUID()
        const comentarioCompleto = [
          ...cambios,
          body.comentarios || ''
        ].filter(Boolean).join('. ')

        // Obtener información del paso actual
        const pasoActualId = body.paso_actual_id || documentoActual.paso_actual_id
        const pasoActualInfo = pasosDocumento.find(p => p.id === pasoActualId)
        
        console.log('📋 Registrando en historial:', {
          cambios: cambios.length,
          comentario: comentarioCompleto.substring(0, 50) + '...',
          pasoActual: pasoActualInfo?.nombre || 'N/A',
          pasosActualizados: pasosActualizados
        })
        
        await executeQuery(`
          INSERT INTO secretaria_documentos_historial (
            id, documento_id, accion, paso_numero, paso_nombre,
            estado_anterior, estado_nuevo, usuario_id, usuario_nombre,
            comentarios, ip_address, created_at
          ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, NOW())
        `, [
          historialId,
          id,
          body.accion_historial || 'actualizacion',
          pasoActualInfo?.orden || 0,
          pasoActualInfo?.nombre || '',
          documentoActual.estado,
          nuevoEstado,
          body.usuario_id || null,
          body.usuario_nombre || '',
          comentarioCompleto,
          body.ip_address || getRequestIP(event, { xForwardedFor: true }) || ''
        ])
      }

      await connection.commit()

      // 10. Obtener documento actualizado completo con información de pasos
      const docActualizado = await executeQuery(`
        SELECT 
          d.*,
          dt.nombre as tipo_documento_nombre,
          dt.icono as tipo_documento_icono,
          dt.color as tipo_documento_color,
          ft.nombre as flujo_tipo_nombre,
          ft.codigo as flujo_tipo_codigo,
          (SELECT COUNT(*) FROM secretaria_documentos_adjuntos WHERE documento_id = d.id) as total_adjuntos,
          (SELECT COUNT(*) FROM secretaria_documentos_campos WHERE documento_id = d.id) as total_campos,
          (SELECT COUNT(*) FROM secretaria_documentos_historial WHERE documento_id = d.id) as total_historial,
          (SELECT COUNT(*) FROM secretaria_documentos_pasos WHERE documento_id = d.id) as total_pasos,
          (SELECT COUNT(*) FROM secretaria_documentos_pasos WHERE documento_id = d.id AND estado = 'pendiente') as pasos_pendientes,
          (SELECT COUNT(*) FROM secretaria_documentos_pasos WHERE documento_id = d.id AND estado = 'borrador') as pasos_borrador
        FROM secretaria_documentos d
        LEFT JOIN secretaria_documentos_tipos dt ON d.documento_tipo_id = dt.id
        LEFT JOIN secretaria_flujos_tipos ft ON d.flujo_tipo_id = ft.id
        WHERE d.id = ?
      `, [id])

      // Obtener información actualizada de pasos
      const pasosActualizadosInfo = await executeQuery(`
        SELECT id, orden, nombre, estado, rol_responsable 
        FROM secretaria_documentos_pasos 
        WHERE documento_id = ? 
        ORDER BY orden
      `, [id])

      console.log('✅ Documento actualizado exitosamente:', {
        id: id,
        estado: docActualizado[0]?.estado,
        progreso: docActualizado[0]?.progreso_porcentaje,
        paso_actual: docActualizado[0]?.paso_actual_id,
        historial_registrado: debeRegistrarHistorial,
        pasos_actualizados: pasosActualizados,
        pasos_pendientes: docActualizado[0]?.pasos_pendientes,
        pasos_borrador: docActualizado[0]?.pasos_borrador
      })

      return {
        success: true,
        message: 'Documento actualizado exitosamente',
        data: {
          ...docActualizado[0],
          pasos_documento: pasosActualizadosInfo
        }
      }

    } catch (error: any) {
      await connection.rollback()
      console.error('❌ Error en transacción:', error)
      throw error
    } finally {
      connection.release()
    }

  } catch (error: any) {
    console.error('❌ Error al actualizar documento:', error)

    if (error.statusCode) {
      throw error
    }

    throw createError({
      statusCode: 500,
      statusMessage: 'Error al actualizar documento',
      data: { 
        message: error.message,
        details: error.sqlMessage || error.toString()
      }
    })
  }
})

/**
 * Obtener IP del request
 */
function getRequestIP(event: any, options?: any): string {
  try {
    const headers = event.node.req.headers
    if (options?.xForwardedFor && headers['x-forwarded-for']) {
      return headers['x-forwarded-for'].split(',')[0].trim()
    }
    return event.node.req.socket.remoteAddress || ''
  } catch {
    return ''
  }
}

/**
 * Generar UUID simple
 */
function generateUUID(): string {
  return 'xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx'.replace(/[xy]/g, function(c) {
    const r = Math.random() * 16 | 0
    const v = c === 'x' ? r : (r & 0x3 | 0x8)
    return v.toString(16)
  })
}