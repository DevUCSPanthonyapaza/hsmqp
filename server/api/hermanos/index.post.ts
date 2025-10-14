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

  // Generar IDs
  const colegiadoId = uuidv4()
  const username = `${hermanoData.nombres}.${hermanoData.apellidos}`.toLowerCase().replace(/ /g, '')
  const password = 'hashed_password' // Aquí deberías hashear la contraseña real
  const roleId = 'hermano' // Ajusta según tu lógica de roles

  // Asegurar username único (append numérico si ya existe)
  let finalUsername = username
  let counter = 1
  while (true) {
    const exists = await executeQuery('SELECT 1 FROM colegiado_auth WHERE username = ? LIMIT 1', [finalUsername]) as any[]
    if (!exists || exists.length === 0) break
    finalUsername = `${username}${counter}`
    counter++
  }

  // 1. Insertar en colegiado_auth (dinámico según columnas)
  try {
    const authCols = await executeQuery("SHOW COLUMNS FROM colegiado_auth") as any[]
    const authByName: Record<string, any> = {}
    authCols.forEach(c => { authByName[c.Field] = c })

    // Determine email value considering column nullability
    const providedEmail = (hermanoData?.email && String(hermanoData.email).trim() !== '') ? String(hermanoData.email).trim() : null
    let emailToInsert: any = null
    if (authByName['email']) {
      const nullAllowed = authByName['email'].Null === 'YES'
      if (providedEmail) emailToInsert = providedEmail
      else if (!nullAllowed) {
        // generate a unique placeholder email to satisfy NOT NULL + UNIQUE constraints
        const placeholder = `${finalUsername}.${uuidv4().split('-')[0]}@noemail.local`
        emailToInsert = placeholder
      } else {
        emailToInsert = null
      }
    }

    const insertCols: string[] = []
    const insertPlaceholders: string[] = []
    const insertValues: any[] = []

    const authMapping: Array<{ col: string; value: any }> = [
      { col: 'id', value: colegiadoId },
      { col: 'username', value: finalUsername },
      { col: 'email', value: emailToInsert },
      { col: 'password', value: password },
      { col: 'active', value: 1 },
      { col: 'role_id', value: roleId }
    ]

    for (const m of authMapping) {
      if (authByName[m.col]) {
        insertCols.push(m.col)
        insertPlaceholders.push('?')
        insertValues.push(m.value)
      }
    }

    if (insertCols.length === 0) throw new Error('No se encontraron columnas válidas en colegiado_auth para insertar')

    const authSql = `INSERT INTO colegiado_auth (${insertCols.join(',')}) VALUES (${insertPlaceholders.join(',')})`
    await executeQuery(authSql, insertValues)
  } catch (err) {
    console.error('Error insertando en colegiado_auth:', err)
    throw err
  }

  // 2. Insertar en colegiado_data
  // Construir INSERT dinámico para colegiado_data según columnas existentes en la tabla
  try {
    const tableCols = await executeQuery("SHOW COLUMNS FROM colegiado_data") as any[]
    const colsByName: Record<string, any> = {}
    tableCols.forEach(c => { colsByName[c.Field] = c })

    const insertCols: string[] = []
    const insertPlaceholders: string[] = []
    const insertValues: any[] = []

    // Campos que intentamos insertar si existen
    const mapping: Array<{ col: string; value: any; useNow?: boolean }> = [
      { col: 'colegiado_id', value: colegiadoId },
      { col: 'dni', value: hermanoData?.dni ?? null },
  { col: 'codigo', value: (hermanoData?.codigo_prefijo && hermanoData?.dni && hermanoData?.codigo_sufijo) ? `${hermanoData.codigo_prefijo}-${hermanoData.dni}-${hermanoData.codigo_sufijo}` : null },
      { col: 'nombres', value: hermanoData?.nombres ?? null },
      { col: 'apellidos', value: hermanoData?.apellidos ?? null },
  { col: 'fecha_nacimiento', value: normalizeDate(hermanoData?.fecha_nacimiento) },
      { col: 'lugar_nacimiento', value: hermanoData?.lugar_nacimiento ?? null },
      { col: 'telefono', value: hermanoData?.telefono_fijo ?? null },
      { col: 'celular', value: hermanoData?.telefono_movil ?? null },
      { col: 'direccion', value: hermanoData?.direccion ?? null }
    ]

    for (const m of mapping) {
      if (colsByName[m.col]) {
        // Normalize empty strings for date/time columns to NULL to avoid MySQL errors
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

    // If created_at exists, use NOW()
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
    throw err
  }

  // 3. Guardar documentos
  const documentos = form.filter(f => f.filename && f.name && String(f.name).startsWith('documento_'))
  for (const doc of documentos) {
    const docId = uuidv4()
    const tipo = String(doc.name).replace('documento_', '')
    const ruta = join('uploads', 'documentos', `${docId}_${doc.filename}`)
    await writeFile(join(process.cwd(), 'public', ruta), doc.data)
    await executeQuery(
      `INSERT INTO colegiado_documentos (id, colegiado_id, tipo_documento, nombre_archivo, ruta_archivo, tamaño_archivo, tipo_mime)
       VALUES (?, ?, ?, ?, ?, ?, ?)`,
      [docId, colegiadoId, tipo, doc.filename, ruta, doc.data.length, doc.type]
    )
  }

  // 4. Asignar categorías (si aplica)
  if (Array.isArray(hermanoData.categorias_adicionales)) {
    for (const cat of hermanoData.categorias_adicionales) {
      const asigId = uuidv4()
      await executeQuery(
        `INSERT INTO colegiado_asignaciones (id, colegiado_id, categoria_id, fecha_asignacion, activa)
         VALUES (?, ?, ?, CURDATE(), 1)`,
        [asigId, colegiadoId, cat]
      )
    }
  }

  return {
    success: true,
    hermano_id: colegiadoId,
    message: 'Hermano creado correctamente'
  }
})
