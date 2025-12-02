/**
 * GET /api/secretaria/documentos-tipos/tipo-doc.get.ts
 * Obtener listado de tipos de documento CON SUS DATOS REALES de la base de datos
 */

import { executeQuery } from '../../../utils/database'


export default defineEventHandler(async (event) => {
  try {

    // Query principal 
    let sql = `
      SELECT * FROM secretaria_documentos_tipos
    `

    const resultados = await executeQuery(sql)

    console.log('Documentos tipos obtenidos:', resultados, resultados.length)

    return {
      success: true,
      data: resultados,
      total: resultados.length
    }

  } catch (error: any) {
    console.error('Error al obtener documentos tipos:', error)
    throw createError({
      statusCode: 500,
      statusMessage: 'Error al obtener tipos de documento',
      data: { message: error.message }
    })
  }
})