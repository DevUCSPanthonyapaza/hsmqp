/**
 * PUT /api/secretaria/configuracion
 * Actualizar múltiples configuraciones
 */

import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const body = await readBody(event)

    if (!body.configuraciones || !Array.isArray(body.configuraciones)) {
      throw createError({
        statusCode: 400,
        statusMessage: 'Se requiere un array de configuraciones para actualizar'
      })
    }

    const connection = await getConnection()
    const resultados: any[] = []

    try {
      await connection.beginTransaction()

      for (const config of body.configuraciones) {
        if (!config.clave && !config.key) {
          continue // Saltar configuraciones sin clave
        }

        const clave = config.clave || config.key

        // Verificar que existe y es editable
        const existe = await executeQuery(`
          SELECT id, es_editable, tipo FROM configuracion_sistema_secretaria 
          WHERE clave = ?
        `, [clave])

        if (existe.length === 0) {
          resultados.push({
            clave,
            success: false,
            message: 'Configuración no encontrada'
          })
          continue
        }

        const configExistente = existe[0] as any

        if (configExistente.es_editable === 0) {
          resultados.push({
            clave,
            success: false,
            message: 'Esta configuración no es editable'
          })
          continue
        }

        // Convertir valor según tipo
        let valorFinal = config.valor || config.value
        
        if (configExistente.tipo === 'number') {
          valorFinal = String(parseInt(valorFinal))
        } else if (configExistente.tipo === 'boolean') {
          valorFinal = valorFinal ? 'true' : 'false'
        } else if (configExistente.tipo === 'json') {
          valorFinal = JSON.stringify(valorFinal)
        } else {
          valorFinal = String(valorFinal)
        }

        // Actualizar
        await connection.execute(`
          UPDATE configuracion_sistema_secretaria 
          SET valor = ?, updated_at = NOW()
          WHERE clave = ?
        `, [valorFinal, clave])

        resultados.push({
          clave,
          success: true,
          message: 'Configuración actualizada'
        })
      }

      await connection.commit()

      const exitosos = resultados.filter(r => r.success).length
      const fallidos = resultados.filter(r => !r.success).length

      return {
        success: true,
        message: `Configuraciones actualizadas: ${exitosos} exitosas, ${fallidos} fallidas`,
        data: {
          exitosos,
          fallidos,
          resultados
        }
      }

    } catch (error) {
      await connection.rollback()
      throw error
    } finally {
      connection.release()
    }

  } catch (error: any) {
    console.error('Error al actualizar configuraciones:', error)

    if (error.statusCode) {
      throw error
    }

    throw createError({
      statusCode: 500,
      statusMessage: 'Error al actualizar configuraciones',
      data: { message: error.message }
    })
  }
})
