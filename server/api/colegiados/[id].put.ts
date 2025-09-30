import { v4 as uuidv4 } from 'uuid'
import { executeQuery, executeQuerySingle } from '../../utils/database'
import { hashPassword } from '../../utils/auth'
import type { ActualizarColegiadoRequest, ColegiadoResponse } from '~/shared/types/colegiado'

export default defineEventHandler(async (event) => {
  try {
    const colegiadoId = getRouterParam(event, 'id')
    const body = await readBody<ActualizarColegiadoRequest>(event)

    if (!colegiadoId) {
      return {
        success: false,
        message: 'ID de colegiado requerido'
      } as ColegiadoResponse
    }

    // Verificar que el colegiado existe
    const existingColegiado = await executeQuerySingle(`
      SELECT id FROM colegiado_auth WHERE id = ?
    `, [colegiadoId])

    if (!existingColegiado) {
      return {
        success: false,
        message: 'Colegiado no encontrado'
      } as ColegiadoResponse
    }

    // Verificar email único si se está actualizando
    if (body.email) {
      const existingEmail = await executeQuerySingle(`
        SELECT id FROM colegiado_auth WHERE email = ? AND id != ?
      `, [body.email, colegiadoId])

      if (existingEmail) {
        return {
          success: false,
          message: 'El email ya está registrado por otro usuario'
        } as ColegiadoResponse
      }
    }

    // Verificar DNI único si se está actualizando
    if (body.dni) {
      const existingDni = await executeQuerySingle(`
        SELECT colegiado_id FROM colegiado_data WHERE dni = ? AND colegiado_id != ?
      `, [body.dni, colegiadoId])

      if (existingDni) {
        return {
          success: false,
          message: 'El DNI ya está registrado por otro colegiado'
        } as ColegiadoResponse
      }
    }

    // Verificar código único si se está actualizando
    if (body.codigo) {
      const existingCodigo = await executeQuerySingle(`
        SELECT colegiado_id FROM colegiado_data WHERE codigo = ? AND colegiado_id != ?
      `, [body.codigo, colegiadoId])

      if (existingCodigo) {
        return {
          success: false,
          message: 'El código ya está registrado por otro colegiado'
        } as ColegiadoResponse
      }
    }

    // Regenerar username si se actualizan nombres o apellidos
    let newUsername: string | null = null
    if (body.nombres || body.apellidos) {
      // Obtener datos actuales si no se proporcionan ambos
      const currentData = await executeQuerySingle(`
        SELECT nombres, apellidos FROM colegiado_data WHERE colegiado_id = ?
      `, [colegiadoId])
      
      const nombres = body.nombres || currentData?.nombres
      const apellidos = body.apellidos || currentData?.apellidos
      
      if (nombres && apellidos) {
        newUsername = nombres.charAt(0).toLowerCase() + apellidos.split(' ')[0].toLowerCase()
        
        // Verificar si el nuevo username ya existe
        const existingUsername = await executeQuerySingle(`
          SELECT id FROM colegiado_auth WHERE username = ? AND id != ?
        `, [newUsername, colegiadoId])
        
        if (existingUsername) {
          return {
            success: false,
            message: 'Ya existe un usuario con esas iniciales. No se puede actualizar.'
          } as ColegiadoResponse
        }
      }
    }

    // Actualizar datos de autenticación si se proporcionan
    if (body.email || body.password || newUsername) {
      const authUpdates: string[] = []
      const authValues: any[] = []

      if (body.email) {
        authUpdates.push('email = ?')
        authValues.push(body.email)
      }

      if (body.password) {
        const hash = await hashPassword(body.password)
        authUpdates.push('password = ?')
        authValues.push(hash)
      }
      
      if (newUsername) {
        authUpdates.push('username = ?')
        authValues.push(newUsername)
      }

      authUpdates.push('update_at = NOW()')
      authValues.push(colegiadoId)

      await executeQuery(`
        UPDATE colegiado_auth 
        SET ${authUpdates.join(', ')}
        WHERE id = ?
      `, authValues)
    }

    // Actualizar datos personales
    const dataFields = [
      'nombres', 'apellidos', 'dni', 'codigo', 'sexo', 'fecha_nacimiento',
      'lugar_nacimiento', 'region_nacimiento', 'provincia_nacimiento', 'distrito_nacimiento',
      'grupo_sanguineo', 'estado_civil', 'licencia_conducir', 'regimen_pension',
      'telefono', 'celular', 'pic_user'
    ]

    const dataUpdates: string[] = []
    const dataValues: any[] = []

    dataFields.forEach(field => {
      if (body[field as keyof ActualizarColegiadoRequest] !== undefined) {
        dataUpdates.push(`${field} = ?`)
        dataValues.push(body[field as keyof ActualizarColegiadoRequest])
      }
    })

    if (dataUpdates.length > 0) {
      dataUpdates.push('data_update = 1', 'fecha_update = NOW()')
      dataValues.push(colegiadoId)

      await executeQuery(`
        UPDATE colegiado_data 
        SET ${dataUpdates.join(', ')}
        WHERE colegiado_id = ?
      `, dataValues)
    }

    // Actualizar residencia
    if (body.residencia) {
      const { direccion, referencia, region, provincia, distrito } = body.residencia
      
      // Verificar si existe residencia
      const existingResidencia = await executeQuerySingle(`
        SELECT id FROM colegiado_residencia WHERE colegiado_id = ?
      `, [colegiadoId])
      
      if (existingResidencia) {
        await executeQuery(`
          UPDATE colegiado_residencia 
          SET direccion = ?, referencia = ?, region = ?, provincia = ?, distrito = ?
          WHERE colegiado_id = ?
        `, [direccion, referencia, region, provincia, distrito, colegiadoId])
      } else {
        await executeQuery(`
          INSERT INTO colegiado_residencia (id, colegiado_id, direccion, referencia, region, provincia, distrito)
          VALUES (?, ?, ?, ?, ?, ?, ?)
        `, [uuidv4(), colegiadoId, direccion, referencia, region, provincia, distrito])
      }
    }

    // Actualizar trabajo
    if (body.trabajo) {
      const { centro_trabajo, sector, cargo, direccion, region, provincia, distrito } = body.trabajo
      
      await executeQuery(`
        INSERT INTO colegiado_trabajo (colegiado_id, centro_trabajo, sector, cargo, direccion, region, provincia, distrito)
        VALUES (?, ?, ?, ?, ?, ?, ?, ?)
        ON DUPLICATE KEY UPDATE
        centro_trabajo = VALUES(centro_trabajo),
        sector = VALUES(sector),
        cargo = VALUES(cargo),
        direccion = VALUES(direccion),
        region = VALUES(region),
        provincia = VALUES(provincia),
        distrito = VALUES(distrito)
      `, [colegiadoId, centro_trabajo, sector, cargo, direccion, region, provincia, distrito])
    }

    // Actualizar colegiación
    if (body.colegiacion) {
      const { fecha_colegiacion, codigo_colegiacion, fecha_colegiatura_regional, codigo_colegiatura_regional } = body.colegiacion
      
      await executeQuery(`
        INSERT INTO colegiado_colegiacion (colegiado_id, fecha_colegiacion, codigo_colegiacion, fecha_colegiatura_regional, codigo_colegiatura_regional)
        VALUES (?, ?, ?, ?, ?)
        ON DUPLICATE KEY UPDATE
        fecha_colegiacion = VALUES(fecha_colegiacion),
        codigo_colegiacion = VALUES(codigo_colegiacion),
        fecha_colegiatura_regional = VALUES(fecha_colegiatura_regional),
        codigo_colegiatura_regional = VALUES(codigo_colegiatura_regional)
      `, [colegiadoId, fecha_colegiacion, codigo_colegiacion, fecha_colegiatura_regional, codigo_colegiatura_regional])
    }

    // Actualizar familia (eliminar existentes y agregar nuevos)
    if (body.familia) {
      await executeQuery(`DELETE FROM colegiado_familia WHERE colegiado_id = ?`, [colegiadoId])
      
      for (const familiar of body.familia) {
        await executeQuery(`
          INSERT INTO colegiado_familia (id, colegiado_id, tipo, nombres, apellidos, dni, sexo, grupo_sanguineo, fecha_nacimiento)
          VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)
        `, [uuidv4(), colegiadoId, familiar.tipo, familiar.nombres, familiar.apellidos, familiar.dni, familiar.sexo, familiar.grupo_sanguineo, familiar.fecha_nacimiento])
      }
    }

    // Actualizar estudios (eliminar existentes y agregar nuevos)
    if (body.estudios) {
      await executeQuery(`DELETE FROM colegiado_estudios WHERE colegiado_id = ?`, [colegiadoId])
      
      for (const estudio of body.estudios) {
        await executeQuery(`
          INSERT INTO colegiado_estudios (colegiado_id, tipo, grado_academico, titulo_profesional, mencion, universidad, fecha_expedicion)
          VALUES (?, ?, ?, ?, ?, ?, ?)
        `, [colegiadoId, estudio.tipo, estudio.grado_academico, estudio.titulo_profesional, estudio.mencion, estudio.universidad, estudio.fecha_expedicion])
      }
    }

    // Actualizar deportes (eliminar existentes y agregar nuevos)
    if (body.deportes) {
      await executeQuery(`DELETE FROM colegiado_deportes WHERE colegiado_id = ?`, [colegiadoId])
      
      for (const deporte of body.deportes) {
        await executeQuery(`
          INSERT INTO colegiado_deportes (colegiado_id, deporte)
          VALUES (?, ?)
        `, [colegiadoId, deporte.deporte])
      }
    }

    // Actualizar estados del colegiado
    if (body.estado_activo !== undefined || body.compromiso !== undefined || 
        body.vitalicio !== undefined || body.incorrecto !== undefined || body.fallecido !== undefined) {
      
      await executeQuery(`
        INSERT INTO colegiado_estado (colegiado_id, estado, compromiso, vitalicio, incorrecto, fallecido)
        VALUES (?, ?, ?, ?, ?, ?)
        ON DUPLICATE KEY UPDATE
        estado = VALUES(estado),
        compromiso = VALUES(compromiso),
        vitalicio = VALUES(vitalicio),
        incorrecto = VALUES(incorrecto),
        fallecido = VALUES(fallecido)
      `, [
        colegiadoId, 
        body.estado_activo ?? false,
        body.compromiso ?? false,
        body.vitalicio ?? false,
        body.incorrecto ?? false,
        body.fallecido ?? false
      ])
    }

    return {
      success: true,
      message: 'Colegiado actualizado exitosamente'
    } as ColegiadoResponse

  } catch (error) {
    console.error('Error al actualizar colegiado:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    } as ColegiadoResponse
  }
})