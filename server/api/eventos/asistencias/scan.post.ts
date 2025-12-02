// server/api/eventos/asistencias/scan.post.ts
import { v4 as uuidv4 } from 'uuid'
import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const body = await readBody(event)

    if (!body.codigo_qr || !body.evento_id) {
      return {
        success: false,
        message: 'codigo_qr y evento_id son requeridos'
      }
    }

    // Extraer el ID del colegiado del código QR
    // Formato esperado: "HERMANO-{id}" o directamente el ID
    let colegiadoId = body.codigo_qr
    if (body.codigo_qr.startsWith('HERMANO-')) {
      colegiadoId = body.codigo_qr.replace('HERMANO-', '')
    }

    // Verificar que el evento existe
    const evento = await executeQuery(
      'SELECT id, asunto, fecha, requiere_registro, asistentes_confirmados FROM eventos WHERE id = ?',
      [body.evento_id]
    )

    if (evento.length === 0) {
      return {
        success: false,
        message: 'Evento no encontrado'
      }
    }

    // Verificar que el colegiado existe
    const colegiado = await executeQuery(`
      SELECT 
        cd.colegiado_id,
        cd.nombres,
        cd.apellidos,
        cd.dni,
        cd.foto_perfil,
        cd.codigo,
        cd.estado_actual
      FROM colegiado_data cd
      WHERE cd.estado_actual != 'eliminado' and (cd.colegiado_id = ? 
         OR cd.dni = ?
         OR cd.codigo = ?
         OR cd.users_id = ?)
      LIMIT 1
    `, [colegiadoId, colegiadoId, colegiadoId, colegiadoId])

    if (colegiado.length === 0) {
      return {
        success: false,
        message: 'Colegiado no encontrado'
      }
    }

    const colegiadoData = colegiado[0]
    const nombreCompleto = `${colegiadoData.nombres} ${colegiadoData.apellidos}`

    // Verificar si ya tiene asistencia registrada
    const asistenciaExistente = await executeQuery(
      'SELECT id, asistencia, fecha_registro FROM eventos_asistencias WHERE evento_id = ? AND hermano_id = ?',
      [body.evento_id, colegiadoData.colegiado_id]
    )

    let asistenciaId: string

    if (asistenciaExistente.length > 0) {
      // Ya existe, actualizar
      asistenciaId = asistenciaExistente[0].id

      if (asistenciaExistente[0].asistencia === 1) {
        return {
          success: true,
          message: 'La asistencia ya fue registrada anteriormente',
          data: {
            ya_registrado: true,
            hermano: nombreCompleto,
            fecha_registro: asistenciaExistente[0].fecha_registro,
            hermano_id: colegiadoData.colegiado_id,
            codigo: colegiadoData.codigo,
            dni: colegiadoData.dni,
            estado: colegiadoData.estado_actual
          }
        }
      }

      // Actualizar asistencia existente
      await executeQuery(`
        UPDATE eventos_asistencias
        SET 
          asistencia = 1,
          metodo_registro = 'qr',
          fecha_registro = NOW(),
          updated_at = NOW()
        WHERE id = ?
      `, [asistenciaId])

    } else {
      // No existe, crear nueva asistencia
      asistenciaId = uuidv4()

      await executeQuery(`
        INSERT INTO eventos_asistencias (
          id, evento_id, hermano_id, asistencia,
          metodo_registro, fecha_registro, created_at, updated_at
        ) VALUES (?, ?, ?, 1, 'qr', NOW(), NOW(), NOW())
      `, [
        asistenciaId,
        body.evento_id,
        colegiadoData.colegiado_id
      ])
    }

    // Actualizar contador de asistentes del evento
    await executeQuery(`
      UPDATE eventos 
      SET asistentes_confirmados = (
        SELECT COUNT(*) FROM eventos_asistencias
        WHERE evento_id = ? AND asistencia = 1
      ),
      updated_at = NOW()
      WHERE id = ?
    `, [body.evento_id, body.evento_id])

    // Obtener el nuevo conteo de asistentes
    const nuevoConteo = await executeQuery(
      'SELECT asistentes_confirmados FROM eventos WHERE id = ?',
      [body.evento_id]
    )

    return {
      success: true,
      message: 'Asistencia registrada exitosamente',
      data: {
        asistencia_id: asistenciaId,
        hermano: nombreCompleto,
        hermano_id: colegiadoData.colegiado_id,
        codigo: colegiadoData.codigo,
        dni: colegiadoData.dni,
        estado: colegiadoData.estado_actual,
        evento: evento[0].asunto,
        fecha_evento: evento[0].fecha,
        fecha_registro: new Date().toISOString(),
        foto_perfil: colegiadoData.foto_perfil,
        asistentes_confirmados: nuevoConteo[0]?.asistentes_confirmados || 0,
        ya_registrado: false
      }
    }

  } catch (error: any) {
    console.error('Error al registrar asistencia QR:', error)
    return {
      success: false,
      message: 'Error interno del servidor',
      error: error.message
    }
  }
})