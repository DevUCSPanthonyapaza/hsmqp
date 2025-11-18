/**
 * GET /api/secretaria/configuracion
 * Obtener todas las configuraciones del sistema de secretaría
 */

import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event)
    const { categoria } = query

    let sql = `
      SELECT 
        id,
        clave,
        valor,
        tipo_dato as tipo,
        categoria,
        descripcion,
        es_editable,
        updated_at,
        updated_by
      FROM configuracion_sistema
      WHERE 1=1
    `

    const params: any[] = []

    if (categoria) {
      sql += ' AND categoria = ?'
      params.push(categoria)
    }

    sql += ' ORDER BY categoria, clave ASC'

    console.log('Ejecutando consulta de configuraciones:', sql, params)

    const configuraciones = await executeQuery(sql, params)

    // Agrupar por categoría
    const grouped: Record<string, any[]> = {}
    
    for (const config of configuraciones as any[]) {
      if (!grouped[config.categoria]) {
        grouped[config.categoria] = []
      }
      
      // Parsear valor según tipo
      let valorParseado = config.valor
      if (config.tipo === 'number') {
        valorParseado = parseInt(config.valor)
      } else if (config.tipo === 'boolean') {
        valorParseado = config.valor === 'true' || config.valor === '1'
      } else if (config.tipo === 'json') {
        try {
          valorParseado = JSON.parse(config.valor)
        } catch (e) {
          valorParseado = config.valor
        }
      }
      
      grouped[config.categoria].push({
        id: config.id,
        key: config.clave,
        clave: config.clave,
        value: valorParseado,
        valor: valorParseado,
        tipo: config.tipo,
        descripcion: config.descripcion,
        editable: config.es_editable === 1,
        created_at: config.created_at,
        updated_at: config.updated_at
      })
    }

    return {
      success: true,
      data: grouped,
      flat: configuraciones.map((config: any) => {
        let valorParseado = config.valor
        if (config.tipo === 'number') {
          valorParseado = parseInt(config.valor)
        } else if (config.tipo === 'boolean') {
          valorParseado = config.valor === 'true' || config.valor === '1'
        } else if (config.tipo === 'json') {
          try {
            valorParseado = JSON.parse(config.valor)
          } catch (e) {
            valorParseado = config.valor
          }
        }
        
        return {
          id: config.id,
          key: config.clave,
          value: valorParseado,
          tipo: config.tipo,
          categoria: config.categoria,
          descripcion: config.descripcion,
          editable: config.es_editable === 1
        }
      }),
      total: configuraciones.length
    }

  } catch (error: any) {
    console.error('Error al obtener configuraciones:', error)
    throw createError({
      statusCode: 500,
      statusMessage: 'Error al obtener configuraciones',
      data: { message: error.message }
    })
  }
})
