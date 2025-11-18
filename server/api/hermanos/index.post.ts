import { v4 as uuidv4 } from 'uuid'
import { writeFile } from 'fs/promises'
import { join } from 'path'
import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  const form = await readMultipartFormData(event)
  if (!form) {
    return { success: false, message: 'No se recibieron datos.' }
  }

  // Buscar el campo hermano_data
  const hermanoDataField = form.find(f => f.name === 'hermano_data')
  if (!hermanoDataField) {
    return { success: false, message: 'Faltan datos del hermano.' }
  }

  let hermanoData
  try {
    hermanoData = JSON.parse(hermanoDataField.data.toString())
  } catch (e) {
    return { success: false, message: 'Error al parsear datos.' }
  }

  // Helper para normalizar fechas: convierte cadenas vacías o valores falsy a null
  const normalizeDate = (v: any) => {
    if (v === null || typeof v === 'undefined') return null
    const s = String(v).trim()
    if (s === '') return null
    return s
  }

  // Helper para convertir valores 'si'/'no' a booleanos (0/1)
  const normalizeBoolean = (v: any): number | null => {
    if (v === null || typeof v === 'undefined') return 0
    if (typeof v === 'boolean') return v ? 1 : 0
    if (typeof v === 'number') return v ? 1 : 0
    const s = String(v).toLowerCase().trim()
    if (s === 'si' || s === 'yes' || s === 'true' || s === '1') return 1
    if (s === 'no' || s === 'false' || s === '0' || s === '') return 0
    return 0 // Default a false si no se reconoce
  }

  // Helper para normalizar estado_civil: capitalizar primera letra
  const normalizeEstadoCivil = (v: any): string | null => {
    if (!v) return null
    const s = String(v).trim()
    if (s === '') return null
    // Capitalizar primera letra y resto en minúsculas
    return s.charAt(0).toUpperCase() + s.slice(1).toLowerCase()
  }

  // Helper para normalizar tipo de sangre: validar contra ENUM
  const normalizeTipoSangre = (v: any): string | null => {
    if (!v) return null
    const s = String(v).trim().toUpperCase()
    if (s === '') return null
    
    // Valores permitidos en el ENUM
    const validValues = ['A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-', 'RH+', 'RH-']
    
    // Verificar si el valor está en la lista
    if (validValues.includes(s)) {
      return s
    }
    
    // Si no es válido, retornar null
    console.warn(`⚠️ Tipo de sangre inválido: "${v}" - valores permitidos: ${validValues.join(', ')}`)
    return null
  }

  // Generar ID único para el hermano
  const colegiadoId = uuidv4()

  // PROCESAR FOTO ANTES DE INSERTAR EN LA BASE DE DATOS
  let fotoPath: string | null = null
  const fotoField = form.find(f => f.name === 'foto' || f.name === 'photo' || f.name === 'pic_user' || f.name === 'foto_perfil')
  
  if (fotoField && fotoField.data && fotoField.filename) {
    try {
      const extension = (fotoField.filename || 'foto.jpg').split('.').pop() || 'jpg'
      // Nomenclatura ordenada: FOTO_PERFIL_ID.extension
      const fotoFilename = `FOTO_PERFIL_${colegiadoId}.${extension}`
      const fotoRuta = join('uploads', 'fotos', fotoFilename)
      const fullPath = join(process.cwd(), 'public', fotoRuta)
      
      // Guardar archivo físico
      await writeFile(fullPath, fotoField.data)
      
      // Guardar ruta relativa para la base de datos
      fotoPath = `/${fotoRuta.replace(/\\/g, '/')}`
      
      console.log(`✅ Foto guardada: ${fotoPath}`)
    } catch (err) {
      console.error('❌ Error guardando foto:', err)
    }
  }

  // NOTA IMPORTANTE: No insertamos en colegiado_auth para evitar dependencias
  // El colegiado_id se genera aquí de forma independiente
  
  // Insertar en colegiado_data
  // Construir INSERT dinámico para colegiado_data según columnas existentes en la tabla
  try {
    const tableCols = await executeQuery("SHOW COLUMNS FROM colegiado_data") as any[]
    const colsByName: Record<string, any> = {}
    tableCols.forEach(c => { colsByName[c.Field] = c })

    const insertCols: string[] = []
    const insertPlaceholders: string[] = []
    const insertValues: any[] = []

    // --- Mapeo Extendido de Campos del Formulario ---
    const mapping: Array<{ col: string; value: any }> = [
      // Datos Básicos - Incluimos colegiado_id pero generado aquí
      { col: 'colegiado_id', value: colegiadoId },
      { col: 'codigo', value: `${hermanoData.codigo_prefijo}-${hermanoData.dni}-${hermanoData.codigo_sufijo}` },
      { col: 'nombres', value: hermanoData.nombres },
      { col: 'apellidos', value: hermanoData.apellidos },
      { col: 'dni', value: hermanoData.dni },
      { col: 'email', value: hermanoData.email },
      
      // Información Personal
      { col: 'fecha_nacimiento', value: normalizeDate(hermanoData.fecha_nacimiento) },
      { col: 'lugar_nacimiento', value: hermanoData.lugar_nacimiento },
      { col: 'estado_civil', value: normalizeEstadoCivil(hermanoData.estado_civil) },
      { col: 'numero_hijos', value: hermanoData.numero_hijos },
      { col: 'direccion', value: hermanoData.direccion },
      { col: 'distrito_nacimiento', value: hermanoData.distrito }, // Asumiendo que 'distrito' del form es de nacimiento
      { col: 'provincia_nacimiento', value: hermanoData.provincia },
      { col: 'region_nacimiento', value: hermanoData.departamento },
      { col: 'telefono', value: hermanoData.telefono_fijo },
      { col: 'celular', value: hermanoData.telefono_movil },
      { col: 'profesion', value: hermanoData.profesion },
      { col: 'ocupacion', value: hermanoData.ocupacion },

      // Información Religiosa (convertir 'si'/'no' a 1/0)
      { col: 'participa_parroquia', value: normalizeBoolean(hermanoData.participa_parroquia) },
      { col: 'nombre_parroquia', value: hermanoData.nombre_parroquia },
      { col: 'miembro_comunidad', value: normalizeBoolean(hermanoData.miembro_comunidad) },
      { col: 'nombre_comunidad', value: hermanoData.nombre_comunidad },
      { col: 'pertenece_otra_hermandad', value: normalizeBoolean(hermanoData.pertenece_otra_hermandad) },
      { col: 'nombre_rol_otra_hermandad', value: hermanoData.nombre_rol_otra_hermandad },
      { col: 'sacramentos_recibidos', value: JSON.stringify(hermanoData.sacramentos_recibidos) },
      { col: 'fecha_confirmacion', value: normalizeDate(hermanoData.fecha_confirmacion) },
      { col: 'familiar_en_institucion', value: normalizeBoolean(hermanoData.familiar_en_institucion) },
      { col: 'familiar_nombre_p', value: hermanoData.familiar_nombre_p },
      { col: 'familiar_n_parentesco', value: hermanoData.familiar_n_parentesco },

      // Disponibilidad y Participación
      { col: 'regularidad_participacion', value: hermanoData.regularidad_participacion },
      { col: 'actividades_interes', value: JSON.stringify(hermanoData.actividades_interes) },
      { col: 'restricciones_participacion', value: JSON.stringify(hermanoData.restricciones_participacion) },
      { col: 'especificar_restricciones', value: hermanoData.especificar_restricciones },
      { col: 'fecha_ingreso_cuadrilla', value: normalizeDate(hermanoData.fecha_ingreso_cuadrilla) },

      // Información Médica y Legal (convertir 'si'/'no' a 1/0)
      { col: 'grupo_sanguineo', value: normalizeTipoSangre(hermanoData.tipo_sangre) },
      { col: 'donacion_organos', value: normalizeBoolean(hermanoData.donacion_organos) },
      { col: 'alergias_medicamentos', value: normalizeBoolean(hermanoData.alergias_medicamentos) },
      { col: 'especificar_alergias', value: hermanoData.especificar_alergias },
      { col: 'enfermedades_cronicas', value: hermanoData.enfermedades_cronicas },
      { col: 'contacto_emergencia_nombre', value: hermanoData.contacto_emergencia_nombre },
      { col: 'telefono_emergencia', value: hermanoData.telefono_emergencia },
      { col: 'parentesco_emergencia', value: hermanoData.parentesco_emergencia },
      { col: 'antecedentes_penales', value: normalizeBoolean(hermanoData.antecedentes_penales) },
      { col: 'antecedentes_judiciales', value: normalizeBoolean(hermanoData.antecedentes_judiciales) },
      { col: 'antecedentes_policiales', value: normalizeBoolean(hermanoData.antecedentes_policiales) },
      { col: 'obligaciones_alimentarias', value: normalizeBoolean(hermanoData.obligaciones_alimentarias) },
      
      // Foto de perfil
      { col: 'pic_user', value: fotoPath },
      
      // Estado
      { col: 'estado', value: hermanoData.estado }
    ]

    for (const m of mapping) {
      if (colsByName[m.col]) {
        // Normalizar cadenas vacías para fechas/horas a NULL para evitar errores de MySQL
        let val = m.value ?? null
        const colType = String(colsByName[m.col].Type || '').toLowerCase()
        if ((colType.includes('date') || colType.includes('time')) && (val === '' || val === null || typeof val === 'undefined')) {
          val = null
        }
        insertCols.push(m.col)
        insertPlaceholders.push('?')
        insertValues.push(val)
      }
    }

    // Si existe created_at, usar NOW()
    if (colsByName['created_at']) {
      insertCols.push('created_at')
      insertPlaceholders.push('NOW()')
    }

    if (insertCols.length === 0) {
      throw new Error('No se encontraron columnas válidas en la tabla colegiado_data para insertar.')
    }

    const sql = `INSERT INTO colegiado_data (${insertCols.join(',')}) VALUES (${insertPlaceholders.join(',')})`
    await executeQuery(sql, insertValues)
  } catch (err) {
    console.error('Error insertando en colegiado_data:', err)
    // Devolver un error más específico al cliente
    const error = err as Error;
    return { success: false, message: `Error en base de datos: ${error.message}` };
  }

  // 3. Guardar documentos con nomenclatura ordenada
  const documentos = form.filter(f => f.filename && f.name && String(f.name).startsWith('documento_'))
  
  // Mapeo de tipos de documentos para nomenclatura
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
    
    // Nomenclatura: TIPO_DOCUMENTO_ID_DOCUMENTO.extension
    const tipoNormalizado = tipoDocumentoMap[tipo] || tipo.toUpperCase()
    const nombreArchivo = `${tipoNormalizado}_${docId}.${extension}`
    const ruta = join('uploads', 'documentos', nombreArchivo)
    
    try {
      await writeFile(join(process.cwd(), 'public', ruta), doc.data)
      await executeQuery(
        `INSERT INTO colegiado_documentos (id, colegiado_id, tipo_documento, nombre_archivo, ruta_archivo, tamaño_archivo, tipo_mime)
         VALUES (?, ?, ?, ?, ?, ?, ?)`,
        [docId, colegiadoId, tipo, nombreArchivo, ruta, doc.data.length, doc.type]
      )
      console.log(`✅ Documento guardado: ${nombreArchivo}`)
    } catch (err) {
      console.error(`❌ Error guardando documento ${doc.filename}:`, err)
    }
  }

  // 4. Asignar categoría base (obligatoria)
  if (hermanoData.categoria_base) {
    const asigId = uuidv4()
    try {
      await executeQuery(
        `INSERT INTO colegiado_asignaciones (id, colegiado_id, categoria_id, fecha_asignacion, activa)
         VALUES (?, ?, ?, CURDATE(), 1)`,
        [asigId, colegiadoId, hermanoData.categoria_base]
      )
      console.log(`✅ Categoría base asignada: ${hermanoData.categoria_base}`)
    } catch (err) {
      console.error(`Error asignando categoría base:`, err)
    }
  }

  // 5. Asignar categoría principal adicional (si existe)
  if (hermanoData.categoria_principal_id) {
    const asigId = uuidv4()
    try {
      await executeQuery(
        `INSERT INTO colegiado_asignaciones (id, colegiado_id, categoria_id, fecha_asignacion, activa)
         VALUES (?, ?, ?, CURDATE(), 1)`,
        [asigId, colegiadoId, hermanoData.categoria_principal_id]
      )
      console.log(`✅ Categoría principal asignada: ${hermanoData.categoria_principal_id} + colegiado ${colegiadoId}`)
    } catch (err) {
      console.error(`Error asignando categoría principal:`, err)
    }
  }

  // 6. Asignar cuadrilla (si existe)
  if (hermanoData.cuadrilla_id) {
    const asigId = uuidv4()
    try {
      await executeQuery(
        `INSERT INTO colegiado_asignaciones (id, colegiado_id, cuadrilla_id, rol_especifico, categoria_id, fecha_asignacion, activa)
         VALUES (?, ?, ?, ?, ?, CURDATE(), 1)`,
        [asigId, colegiadoId, hermanoData.cuadrilla_id, hermanoData.rol_cuadrilla || null, hermanoData.categoria_principal_id]
      )
      console.log(`✅ Cuadrilla asignada: ${hermanoData.cuadrilla_id}`)
    } catch (err) {
      console.error(`Error asignando cuadrilla:`, err)
    }
  }

  // 7. Asignar instrumentos (si existen)
  if (Array.isArray(hermanoData.instrumentos) && hermanoData.instrumentos.length > 0) {
    for (const inst of hermanoData.instrumentos) {
      const asigId = uuidv4()
      try {
        await executeQuery(
          `INSERT INTO colegiado_asignaciones (id, colegiado_id, instrumento_id, fecha_asignacion, activa)
           VALUES (?, ?, ?, CURDATE(), 1)`,
          [asigId, colegiadoId, inst.instrumento_id]
        )
        console.log(`✅ Instrumento asignado: ${inst.instrumento_id}`)
      } catch (err) {
        console.error(`Error asignando instrumento:`, err)
      }
    }
  }

  // 8. Asignar categorías adicionales
  if (Array.isArray(hermanoData.categorias_adicionales) && hermanoData.categorias_adicionales.length > 0) {
    for (const cat of hermanoData.categorias_adicionales) {
      const asigId = uuidv4()
      try {
        await executeQuery(
          `INSERT INTO colegiado_asignaciones (id, colegiado_id, categoria_id, fecha_asignacion, activa)
           VALUES (?, ?, ?, CURDATE(), 1)`,
          [asigId, colegiadoId, cat]
        )
      } catch (err) {
        console.error(`Error asignando categoría ${cat}:`, err)
      }
    }
  }

  return {
    success: true,
    data: {
      id: colegiadoId,
      codigo: `${hermanoData.codigo_prefijo}-${hermanoData.dni}-${hermanoData.codigo_sufijo}`,
      nombres: hermanoData.nombres,
      apellidos: hermanoData.apellidos,
      dni: hermanoData.dni
    },
    message: 'Hermano creado correctamente'
  }
})

