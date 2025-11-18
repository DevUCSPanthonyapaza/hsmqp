import { executeQuerySingle } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event)
    const tipo_documento_id = query.tipo_documento_id as string

    if (!tipo_documento_id) {
      return {
        success: false,
        message: 'El ID del tipo de documento es requerido'
      }
    }

    // Obtener el tipo de documento para la serie
    const tipoDoc: any = await executeQuerySingle(
      'SELECT codigo FROM tipo_documento_ingreso WHERE id = ?',
      [tipo_documento_id]
    )

    if (!tipoDoc) {
      return {
        success: false,
        message: 'Tipo de documento no encontrado'
      }
    }

    // Obtener el último número usado para esta serie
    const ultimoIngreso: any = await executeQuerySingle(
      `SELECT serie, numero 
       FROM ingreso 
       WHERE tipo_documento_id = ? 
       ORDER BY CAST(serie AS UNSIGNED) DESC, CAST(numero AS UNSIGNED) DESC 
       LIMIT 1`,
      [tipo_documento_id]
    )

    const LIMITE_NUMERO = 9999999

    let siguienteSerie = 1
    let siguienteNumero = 1

    if (ultimoIngreso && ultimoIngreso.serie && ultimoIngreso.numero) {
      const ultimaSerie = parseInt(ultimoIngreso.serie)
      const ultimoNumero = parseInt(ultimoIngreso.numero)

      // Si el último número alcanzó el límite, incrementar la serie
      if (ultimoNumero >= LIMITE_NUMERO) {
        siguienteSerie = ultimaSerie + 1
        siguienteNumero = 1
      } else {
        // Misma serie, incrementar número
        siguienteSerie = ultimaSerie
        siguienteNumero = ultimoNumero + 1
      }
    }

    // Formatear número con ceros a la izquierda (7 dígitos)
    const numeroFormateado = siguienteNumero.toString().padStart(7, '0')
    const serieFormateada = siguienteSerie.toString().padStart(3, '0')

    return {
      success: true,
      data: {
        tipo_documento_id: tipo_documento_id,
        serie: serieFormateada,
        numero: numeroFormateado,
        siguienteNum: siguienteNumero,
        siguienteSer: siguienteSerie
      }
    }
  } catch (err) {
    console.error('Error en GET /api/ingresos/siguiente-numero:', err)
    return {
      success: false,
      message: 'Error al obtener siguiente número'
    }
  }
})