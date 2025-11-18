import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event)
    const tipo_documento = query.tipo_documento as string

    if (!tipo_documento) {
      return {
        success: false,
        message: 'El tipo de documento es requerido'
      }
    }

    // Obtener todos los documentos del mismo tipo ordenados por serie y número
    const documentos: any[] = await executeQuery(
      `SELECT serie, numero 
       FROM egreso 
       WHERE tipo_documento = ? 
       ORDER BY 
         CASE 
           WHEN serie REGEXP '^[0-9]+$' THEN CAST(serie AS UNSIGNED)
           ELSE 0 
         END DESC,
         CASE 
           WHEN numero REGEXP '^[0-9]+$' THEN CAST(numero AS UNSIGNED)
           ELSE 0 
         END DESC 
       LIMIT 1`,
      [tipo_documento]
    )

    const LIMITE_NUMERO = 9999999

    let siguienteSerie = 1
    let siguienteNumero = 1

    if (documentos.length > 0 && documentos[0].serie && documentos[0].numero) {
      const ultimoDoc = documentos[0]
      
      // Extraer solo los números de la serie (ej: "F001" → "001")
      const serieMatch = ultimoDoc.serie.match(/\d+/)
      const numeroMatch = ultimoDoc.numero.match(/\d+/)
      
      let ultimaSerie = 1
      let ultimoNumero = 1
      
      if (serieMatch) {
        ultimaSerie = parseInt(serieMatch[0]) || 1
      }
      
      if (numeroMatch) {
        ultimoNumero = parseInt(numeroMatch[0]) || 1
      }

      console.log('Último documento:', {
        serie: ultimoDoc.serie,
        numero: ultimoDoc.numero,
        serieNumerica: ultimaSerie,
        numeroNumerico: ultimoNumero
      })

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

    // Formatear número con ceros a la izquierda
    const numeroFormateado = siguienteNumero.toString().padStart(6, '0')
    
    // Para la serie, usar el formato basado en el tipo de documento
    let serieFormateada = ''
    switch (tipo_documento) {
      case 'factura':
        serieFormateada = `F${siguienteSerie.toString().padStart(3, '0')}`
        break
      case 'recibo':
        serieFormateada = `R${siguienteSerie.toString().padStart(3, '0')}`
        break
      case 'boleta':
        serieFormateada = `B${siguienteSerie.toString().padStart(3, '0')}`
        break
      case 'ticket':
        serieFormateada = `T${siguienteSerie.toString().padStart(3, '0')}`
        break
      default:
        serieFormateada = siguienteSerie.toString().padStart(3, '0')
    }

    const resultado = {
      tipo_documento: tipo_documento,
      serie: serieFormateada,
      numero: numeroFormateado,
      siguienteNum: siguienteNumero,
      siguienteSer: siguienteSerie
    }

    console.log('Siguiente número y serie calculados:', resultado)

    return {
      success: true,
      data: resultado
    }
  } catch (err) {
    console.error('Error en GET /api/egresos/siguiente-numero:', err)
    return {
      success: false,
      message: 'Error al obtener siguiente número'
    }
  }
})