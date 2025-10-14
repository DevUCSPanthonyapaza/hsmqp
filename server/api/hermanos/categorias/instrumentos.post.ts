import { executeQuery } from '../../../utils/database'
import { v4 as uuidv4 } from 'uuid'

export default defineEventHandler(async (event) => {
  try {
    const body = await readBody(event)
    const { nombre, tipo_instrumento, categoria_id, descripcion } = body
    if (!nombre || !tipo_instrumento) return { success: false, message: 'nombre y tipo_instrumento son requeridos' }

    // Detectar tipo de columna para tipo_instrumento
    const colInfo = await executeQuery("SHOW COLUMNS FROM colegiado_instrumentos LIKE 'tipo_instrumento'")
    let tipoVal: any = tipo_instrumento
    if (Array.isArray(colInfo) && colInfo.length > 0) {
      const typeStr = (colInfo[0] as any).Type as string
      // Si es ENUM, obtener las opciones
      const enumMatch = typeStr.match(/^enum\((.*)\)$/i)
      if (enumMatch) {
        const raw = enumMatch[1]
        const options = raw.split(',').map(s => s.trim().replace(/^'/, '').replace(/'$/, ''))
        if (!options.includes(String(tipo_instrumento))) {
          return { success: false, message: `tipo_instrumento inválido. Opciones válidas: ${options.join(', ')}` }
        }
        tipoVal = String(tipo_instrumento)
      } else if (/int|tinyint|bigint/.test(typeStr)) {
        // si es entero, convertir si es numérico
        if (typeof tipo_instrumento === 'string' && /^[0-9]+$/.test(tipo_instrumento)) {
          tipoVal = parseInt(tipo_instrumento, 10)
        } else if (typeof tipo_instrumento !== 'number') {
          return { success: false, message: 'tipo_instrumento debe ser un número entero' }
        }
      }
    }

    const id = uuidv4()

    // Inspeccionar las columnas de la tabla para saber qué columnas incluir
    const tableCols = await executeQuery("SHOW COLUMNS FROM colegiado_instrumentos") as any[]
    const colsByName: Record<string, any> = {}
    tableCols.forEach(c => { colsByName[c.Field] = c })

    const hasCategoriaId = !!colsByName['categoria_id']
    const hasCategoriaTipoId = !!colsByName['categoria_tipo_id']

    // Si la tabla usa categoria_tipo_id como FK a las categorías de tipo, intentar mapearlo
    let categoriaTipoIdVal: any = null
    if (hasCategoriaTipoId) {
      // Estrategia 1: match exacto por nombre (case-insensitive)
      if (typeof tipoVal === 'string' && tipoVal.trim() !== '') {
        const foundExact = await executeQuery('SELECT id FROM colegiado_categorias WHERE LOWER(nombre) = LOWER(?) LIMIT 1', [tipoVal]) as any[]
        if (Array.isArray(foundExact) && foundExact.length > 0) {
          categoriaTipoIdVal = foundExact[0].id
        } else {
          // Estrategia 2: match parcial (LIKE)
          const foundLike = await executeQuery('SELECT id FROM colegiado_categorias WHERE LOWER(nombre) LIKE LOWER(?) LIMIT 1', [`%${tipoVal}%`]) as any[]
          if (Array.isArray(foundLike) && foundLike.length > 0) {
            categoriaTipoIdVal = foundLike[0].id
          } else {
            // Estrategia 3: buscar hijos de la categoría 'cuadrillas banda' o cualquiera que contenga 'banda' y buscar por nombre entre sus hijos
            const bandaParent = await executeQuery("SELECT id FROM colegiado_categorias WHERE LOWER(nombre) LIKE '%banda%' LIMIT 1") as any[]
            if (Array.isArray(bandaParent) && bandaParent.length > 0) {
              const parentId = bandaParent[0].id
              const child = await executeQuery('SELECT id FROM colegiado_categorias WHERE categoria_padre_id = ? AND LOWER(nombre) LIKE LOWER(?) LIMIT 1', [parentId, `%${tipoVal}%`]) as any[]
              if (Array.isArray(child) && child.length > 0) categoriaTipoIdVal = child[0].id
            }
          }
        }
      }

      // Si no se encontró y la columna permite NULL, pasar NULL. Si no permite NULL y no pudimos mapear, intentar usar categoria_id si está disponible.
      if (!categoriaTipoIdVal) {
        const nullAllowed = colsByName['categoria_tipo_id'].Null === 'YES'
        if (!nullAllowed) {
          if (hasCategoriaId && categoria_id) {
            categoriaTipoIdVal = categoria_id
          } else {
            // Si no pudimos mapear, crear una categoría mínima automáticamente
            try {
              const newCatId = uuidv4()
              const safeName = String(tipoVal).substring(0, 191)
              await executeQuery('INSERT INTO colegiado_categorias (id, nombre, es_categoria_base, created_at) VALUES (?, ?, 0, NOW())', [newCatId, safeName])
              categoriaTipoIdVal = newCatId
            } catch (createErr) {
              // Si falla la creación, reportar error original
              throw new Error('La tabla colegiado_instrumentos requiere columna "categoria_tipo_id" no nula. No se pudo mapear "tipo_instrumento" a una categoría válida ni crear una nueva categoría automáticamente.')
            }
          }
        } else {
          categoriaTipoIdVal = null
        }
      }
    }

    // Construir INSERT dinámicamente según las columnas detectadas
    const insertCols: string[] = ['id','nombre','tipo_instrumento']
    const insertPlaceholders: string[] = ['?','?','?']
    const insertValues: any[] = [id, nombre, tipoVal]

    if (hasCategoriaId) {
      insertCols.push('categoria_id')
      insertPlaceholders.push('?')
      insertValues.push(categoria_id || null)
    }

    if (hasCategoriaTipoId) {
      insertCols.push('categoria_tipo_id')
      insertPlaceholders.push('?')
      insertValues.push(categoriaTipoIdVal)
    }

    // descripcion si existe en la tabla
    if (colsByName['descripcion']) {
      insertCols.push('descripcion')
      insertPlaceholders.push('?')
      insertValues.push(descripcion || '')
    }

    // activo y created_at si existen
    if (colsByName['activo']) {
      insertCols.push('activo')
      insertPlaceholders.push('?')
      insertValues.push(1)
    }
    if (colsByName['created_at']) {
      insertCols.push('created_at')
      insertPlaceholders.push('NOW()')
      // no push value for NOW()
    }

    const sql = `INSERT INTO colegiado_instrumentos (${insertCols.join(',')}) VALUES (${insertPlaceholders.join(',')})`
    await executeQuery(sql, insertValues)

    return { success: true, data: { id, nombre, tipo_instrumento: tipoVal, categoria_id: categoria_id || null, categoria_tipo_id: categoriaTipoIdVal } }
  } catch (err: any) {
    console.error('Error al crear instrumento:', err)
    return { success: false, message: err?.message || 'Error interno' }
  }
})
