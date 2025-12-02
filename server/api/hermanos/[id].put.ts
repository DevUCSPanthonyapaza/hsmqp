import { executeQuery, executeQuerySingle } from '../../utils/database'
import { writeFile } from 'fs/promises'
import { join } from 'path'
import { v4 as uuidv4 } from 'uuid'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')
    if (!id) {
      return {
        success: false,
        message: 'ID del hermano es requerido'
      }
    }

    // Leer como multipart/form-data
    const form = await readMultipartFormData(event)
    if (!form) {
      return {
        success: false,
        message: 'No se recibieron datos'
      }
    }

    // Buscar y parsear hermano_data
    const hermanoDataField = form.find(f => f.name === 'hermano_data')
    if (!hermanoDataField) {
      return {
        success: false,
        message: 'Faltan datos del hermano'
      }
    }

    let body
    try {
      body = JSON.parse(hermanoDataField.data.toString())
      console.log('📦 Datos recibidos para actualizar hermano ID', id, ':', body)
    } catch (e) {
      console.error('❌ Error parseando hermano_data:', e)
      return {
        success: false,
        message: 'Error al parsear datos del hermano'
      }
    }

    // Verificar que el hermano existe
    const hermanoExiste = await executeQuerySingle(
      'SELECT colegiado_id FROM colegiado_data WHERE colegiado_id = ?',
      [id]
    )

    if (!hermanoExiste) {
      return {
        success: false,
        message: 'Hermano no encontrado'
      }
    }

    // --- PROCESAR ARCHIVOS ---

    // Procesar foto de perfil
    const fotoField = form.find(f => f.name === 'foto_perfil')
    let fotoPath: string | null = null
    
    if (fotoField && fotoField.data && fotoField.filename) {
      try {
        const extension = (fotoField.filename || 'foto.jpg').split('.').pop() || 'jpg'
        const fotoFilename = `FOTO_PERFIL_${id}.${extension}`
        const fotoRuta = join('uploads', 'fotos', fotoFilename)
        const fullPath = join(process.cwd(), 'public', fotoRuta)
        
        await writeFile(fullPath, fotoField.data)
        fotoPath = `/${fotoRuta.replace(/\\/g, '/')}`
        
        console.log(`✅ Foto actualizada: ${fotoPath}`)
      } catch (err) {
        console.error('❌ Error guardando foto:', err)
      }
    }

    // Procesar documentos
    const documentos = form.filter(f => f.filename && f.name && String(f.name).startsWith('documento_'))
    
    const tipoDocumentoMap: Record<string, string> = {
      'dni': 'DNI',
      'bautizo': 'BAUTIZO',
      'primera_comunion': 'COMUNION',
      'confirmacion': 'CONFIRMACION',
      'matrimonio_civil': 'MATRIMONIO',
      'antecedentes_penales': 'ANTEC_PENALES',
      'antecedentes_judiciales': 'ANTEC_JUDICIALES',
      'antecedentes_policiales': 'ANTEC_POLICIALES',
      'ficha_registro': 'FICHA_REGISTRO'
    }
    
    for (const doc of documentos) {
      const docId = uuidv4()
      const tipo = String(doc.name).replace('documento_', '')
      const extension = (doc.filename || 'documento.pdf').split('.').pop() || 'pdf'
      
      // ✅ NORMALIZAR EL TIPO DE DOCUMENTO
      const tipoNormalizado = tipoDocumentoMap[tipo] || tipo.toUpperCase()
      const nombreArchivo = `${tipoNormalizado}_${docId}.${extension}`
      const ruta = join('uploads', 'documentos', nombreArchivo)
      
      try {
        await writeFile(join(process.cwd(), 'public', ruta), doc.data)
        
        // ✅ VERIFICAR CORRECTAMENTE SI EL DOCUMENTO EXISTE
        const documentoExiste = await executeQuerySingle(
          'SELECT id FROM colegiado_documentos WHERE colegiado_id = ? AND tipo_documento = ?',
          [id, tipoNormalizado]  // ✅ Usar tipo normalizado
        )

        if (documentoExiste) {
          // ✅ ACTUALIZAR documento existente
          await executeQuery(
            `UPDATE colegiado_documentos 
            SET nombre_archivo = ?, ruta_archivo = ?, tamaño_archivo = ?, tipo_mime = ?, fecha_actualizacion = NOW()
            WHERE colegiado_id = ? AND tipo_documento = ?`,  // ✅ Filtro correcto
            [nombreArchivo, ruta, doc.data.length, doc.type, id, tipoNormalizado]
          )
          console.log(`✅ Documento actualizado: ${nombreArchivo} (${tipoNormalizado})`)
        } else {
          // ✅ INSERTAR nuevo documento
          await executeQuery(
            `INSERT INTO colegiado_documentos (id, colegiado_id, tipo_documento, nombre_archivo, ruta_archivo, tamaño_archivo, tipo_mime)
            VALUES (?, ?, ?, ?, ?, ?, ?)`,
            [docId, id, tipoNormalizado, nombreArchivo, ruta, doc.data.length, doc.type]
          )
          console.log(`✅ Nuevo documento guardado: ${nombreArchivo} (${tipoNormalizado})`)
        }
      } catch (err) {
        console.error(`❌ Error guardando documento ${doc.filename}:`, err)
      }
    }

    // --- ACTUALIZAR DATOS PRINCIPALES EN colegiado_data ---

    const updateFields: string[] = []
    const updateValues: any[] = []

    // Helper para normalizar valores booleanos
    const normalizeBoolean = (v: any): number | null => {
      if (v === null || typeof v === 'undefined') return null
      if (typeof v === 'boolean') return v ? 1 : 0
      if (typeof v === 'number') return v ? 1 : 0
      const s = String(v).toLowerCase().trim()
      if (s === 'si' || s === 'yes' || s === 'true' || s === '1') return 1
      if (s === 'no' || s === 'false' || s === '0' || s === '') return 0
      return null
    }

    // Helper para normalizar fechas
    const normalizeDate = (v: any) => {
      if (v === null || typeof v === 'undefined') return null
      const s = String(v).trim()
      if (s === '') return null
      return s
    }

    // Helper para normalizar estado civil
    const normalizeEstadoCivil = (v: any): string | null => {
      if (!v) return null
      const s = String(v).trim()
      if (s === '') return null
      return s.charAt(0).toUpperCase() + s.slice(1).toLowerCase()
    }

    // Helper para normalizar tipo de sangre
    const normalizeTipoSangre = (v: any): string | null => {
      if (!v) return null
      const s = String(v).trim().toUpperCase()
      if (s === '') return null
      const validValues = ['A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-', 'RH+', 'RH-']
      if (validValues.includes(s)) return s
      console.warn(`⚠️ Tipo de sangre inválido: "${v}"`)
      return null
    }

    // Mapeo completo de campos - INCLUYENDO estado__id
    const fieldMappings: Record<string, any> = {
      // Campos básicos
      nombres: 'nombres',
      apellidos: 'apellidos', 
      dni: 'dni',
      email: 'email',
      
      // ✅ CORRECCIÓN: estado__id se actualiza directamente
      estado: 'estado__id',
      
      // Información personal
      fecha_nacimiento: { field: 'fecha_nacimiento', normalize: normalizeDate },
      lugar_nacimiento: 'lugar_nacimiento',
      estado_civil: { field: 'estado_civil', normalize: normalizeEstadoCivil },
      numero_hijos: 'numero_hijos',
      direccion: 'direccion',
      distrito_nacimiento: 'distrito_nacimiento',
      provincia_nacimiento: 'provincia_nacimiento',
      region_nacimiento: 'region_nacimiento',
      telefono: 'telefono',
      celular: 'celular',
      profesion: 'profesion',
      ocupacion: 'ocupacion',
      
      // Información religiosa (booleanos)
      participa_parroquia: { field: 'participa_parroquia', normalize: normalizeBoolean },
      nombre_parroquia: 'nombre_parroquia',
      miembro_comunidad: { field: 'miembro_comunidad', normalize: normalizeBoolean },
      nombre_comunidad: 'nombre_comunidad',
      pertenece_otra_hermandad: { field: 'pertenece_otra_hermandad', normalize: normalizeBoolean },
      nombre_rol_otra_hermandad: 'nombre_rol_otra_hermandad',
      familiar_en_institucion: { field: 'familiar_en_institucion', normalize: normalizeBoolean },
      familiar_nombre_p: 'familiar_nombre_p',
      familiar_n_parentesco: 'familiar_n_parentesco',
      
      // Información médica y legal
      grupo_sanguineo: { field: 'grupo_sanguineo', normalize: normalizeTipoSangre },
      donacion_organos: { field: 'donacion_organos', normalize: normalizeBoolean },
      alergias_medicamentos: { field: 'alergias_medicamentos', normalize: normalizeBoolean },
      especificar_alergias: 'especificar_alergias',
      enfermedades_cronicas: 'enfermedades_cronicas',
      contacto_emergencia_nombre: 'contacto_emergencia_nombre',
      telefono_emergencia: 'telefono_emergencia',
      parentesco_emergencia: 'parentesco_emergencia',
      antecedentes_penales: { field: 'antecedentes_penales', normalize: normalizeBoolean },
      antecedentes_judiciales: { field: 'antecedentes_judiciales', normalize: normalizeBoolean },
      antecedentes_policiales: { field: 'antecedentes_policiales', normalize: normalizeBoolean },
      obligaciones_alimentarias: { field: 'obligaciones_alimentarias', normalize: normalizeBoolean },
      
      // Campos adicionales
      codigo: 'codigo',
      regularidad_participacion: 'regularidad_participacion',
      especificar_restricciones: 'especificar_restricciones',
      fecha_ingreso_cuadrilla: { field: 'fecha_ingreso_cuadrilla', normalize: normalizeDate },
      fecha_confirmacion: { field: 'fecha_confirmacion', normalize: normalizeDate },

      // Campos JSON
      sacramentos_recibidos: {
        field: 'sacramentos_recibidos', 
        normalize: (v: any) => v && Array.isArray(v) ? JSON.stringify(v) : null
      },
      actividades_interes: {
        field: 'actividades_interes', 
        normalize: (v: any) => v && Array.isArray(v) ? JSON.stringify(v) : null
      },
      restricciones_participacion: {
        field: 'restricciones_participacion', 
        normalize: (v: any) => v && Array.isArray(v) ? JSON.stringify(v) : null
      }
    }

    // Procesar cada campo
    Object.entries(fieldMappings).forEach(([key, mapping]) => {
      if (body[key] !== undefined) {
        if (typeof mapping === 'string') {
          // Campo normal
          updateFields.push(`${mapping} = ?`)
          updateValues.push(body[key] !== null && body[key] !== '' ? body[key] : null)
        } else {
          // Campo con normalización
          const normalizedValue = mapping.normalize(body[key])
          if (normalizedValue !== undefined) {
            updateFields.push(`${mapping.field} = ?`)
            updateValues.push(normalizedValue)
          }
        }
      }
    })

    // Actualizar foto si se subió una nueva
    if (fotoPath) {
      updateFields.push('pic_user = ?')
      updateValues.push(fotoPath)
    }

    // Actualizar timestamp
    updateFields.push('updated_at = NOW()')

    console.log('📝 Campos a actualizar en colegiado_data:', updateFields)
    console.log('📊 Valores para actualizar:', updateValues)
    
    // Ejecutar actualización en colegiado_data
    if (updateFields.length > 0) {
      updateValues.push(id)
      const updateQuery = `UPDATE colegiado_data SET ${updateFields.join(', ')} WHERE colegiado_id = ?`
      console.log('🚀 Ejecutando query:', updateQuery)
      
      const result = await executeQuery(updateQuery, updateValues)
      console.log('✅ Base de datos actualizada:', result)
    } else {
      console.log('ℹ️ No hay campos para actualizar en colegiado_data')
    }

    // ✅ CORRECCIÓN: ELIMINADA la sección de actualización de colegiado_estado
    // Ahora el estado se maneja directamente en colegiado_data.estado__id

    // --- ACTUALIZAR ASIGNACIONES EN colegiado_asignaciones ---
    
    // Buscar la asignación activa existente para este hermano
    const asignacionExistente = await executeQuerySingle(
      `SELECT id, categoria_id, cuadrilla_id, instrumento_id, rol_especifico 
       FROM colegiado_asignaciones 
       WHERE colegiado_id = ? AND activa = 1 
       ORDER BY created_at DESC LIMIT 1`,
      [id]
    )

    if (asignacionExistente) {
      console.log('🔄 Actualizando asignación existente:', asignacionExistente.id)
      
      const updateAsignacionFields: string[] = []
      const updateAsignacionValues: any[] = []

      // Actualizar categoría principal si se proporciona
      if (body.categoria_principal !== undefined) {
        console.log('📝 Actualizando categoría principal:', body.categoria_principal)
        updateAsignacionFields.push('categoria_id = ?')
        updateAsignacionValues.push(body.categoria_principal && body.categoria_principal !== '' ? body.categoria_principal : null)
      }

      // Actualizar cuadrilla si se proporciona
      if (body.categoria_cuadrilla !== undefined) {
        console.log('📝 Actualizando cuadrilla:', body.categoria_cuadrilla)
        updateAsignacionFields.push('cuadrilla_id = ?')
        updateAsignacionValues.push(body.categoria_cuadrilla && body.categoria_cuadrilla !== '' ? body.categoria_cuadrilla : null)
      }

      // Actualizar instrumento si se proporciona (si tienes este campo)
      if (body.instrumento_id !== undefined) {
        console.log('📝 Actualizando instrumento:', body.instrumento_id)
        updateAsignacionFields.push('instrumento_id = ?')
        updateAsignacionValues.push(body.instrumento_id && body.instrumento_id !== '' ? body.instrumento_id : null)
      }

      // Actualizar rol si se proporciona
      if (body.rol_cuadrilla !== undefined) {
        console.log('📝 Actualizando rol:', body.rol_cuadrilla)
        updateAsignacionFields.push('rol_especifico = ?')
        updateAsignacionValues.push(body.rol_cuadrilla && body.rol_cuadrilla !== '' ? body.rol_cuadrilla : null)
      }

      // Actualizar timestamp
      updateAsignacionFields.push('updated_at = NOW()')

      // Ejecutar actualización si hay campos para actualizar
      if (updateAsignacionFields.length > 0) {
        updateAsignacionValues.push(asignacionExistente.id)
        const updateAsignacionQuery = `UPDATE colegiado_asignaciones SET ${updateAsignacionFields.join(', ')} WHERE id = ?`
        console.log('🚀 Ejecutando actualización de asignación:', updateAsignacionQuery)
        
        await executeQuery(updateAsignacionQuery, updateAsignacionValues)
        console.log('✅ Asignación actualizada exitosamente')
      } else {
        console.log('ℹ️ No hay cambios en las asignaciones')
      }

    } else {
      // No existe asignación activa, crear una nueva solo si se proporciona categoría principal
      console.log('🆕 Creando nueva asignación')
      
      if (body.categoria_principal && body.categoria_principal !== '') {
        const nuevaAsignacionId = uuidv4()
        
        // ✅ CORRECCIÓN: Usar NOW() sin comillas y como parte de la query
        const insertFields = ['id', 'colegiado_id', 'categoria_id', 'activa', 'fecha_asignacion', 'created_at']
        const insertValues = [nuevaAsignacionId, id, body.categoria_principal, 1]

        // Agregar cuadrilla si se proporciona
        if (body.categoria_cuadrilla && body.categoria_cuadrilla !== '') {
          insertFields.push('cuadrilla_id')
          insertValues.push(body.categoria_cuadrilla)
        }

        // Agregar instrumento si se proporciona
        if (body.instrumento_id && body.instrumento_id !== '') {
          insertFields.push('instrumento_id')
          insertValues.push(body.instrumento_id)
        }

        // Agregar rol si se proporciona
        if (body.rol_cuadrilla && body.rol_cuadrilla !== '') {
          insertFields.push('rol_especifico')
          insertValues.push(body.rol_cuadrilla)
        }

        // ✅ CORRECCIÓN: Construir la query con NOW() como función MySQL
        const placeholders = insertValues.map(() => '?').join(', ')
        const insertQuery = `INSERT INTO colegiado_asignaciones (${insertFields.join(', ')}) VALUES (${placeholders}, NOW(), NOW())`
        
        console.log('🚀 Ejecutando inserción de asignación:', insertQuery)
        console.log('📊 Valores para inserción:', insertValues)
        
        await executeQuery(insertQuery, insertValues)
        console.log('✅ Nueva asignación creada exitosamente')
      } else {
        console.log('⚠️ No se puede crear asignación sin categoría principal')
      }
    }

    // Obtener datos actualizados
    const hermanoActualizado = await executeQuerySingle(
      'SELECT * FROM colegiado_data WHERE colegiado_id = ?',
      [id]
    )

    console.log('🎉 Hermano actualizado exitosamente')

    return {
      success: true,
      message: 'Hermano actualizado exitosamente',
      data: hermanoActualizado
    }

  } catch (error: any) {
    console.error('❌ Error al actualizar hermano:', error)
    return {
      success: false,
      message: 'Error al actualizar el hermano',
      error: error.message
    }
  }
})