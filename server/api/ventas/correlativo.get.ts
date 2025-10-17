import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event) as { tipoDocumento?: string }

    const tipoDocumento = (query.tipoDocumento || '').toUpperCase()
    if (!tipoDocumento) {
      return {
        success: false,
        message: 'tipoDocumento es requerido (RECIBO, BOLETA, FACTURA)'
      }
    }

    // Mapear tipos del frontend a códigos SUNAT y prefijo de serie
    const mapeoTipoDocumento: Record<string, { codigo: string; prefijo: string }> = {
      'RECIBO': { codigo: '00', prefijo: 'R' },
      'BOLETA': { codigo: '03', prefijo: 'B' },
      'FACTURA': { codigo: '01', prefijo: 'F' }
    }

    const mapa = mapeoTipoDocumento[tipoDocumento]
    if (!mapa) {
      return {
        success: false,
        message: 'tipoDocumento no soportado. Use RECIBO, BOLETA o FACTURA.'
      }
    }

    const codigoSunat = mapa.codigo
    const prefijo = mapa.prefijo

    // Buscar el último comprobante emitido por tipo (filtrando por prefijo de serie)
    const rows = await executeQuery(
      `SELECT v.txtSERIE, v.txtNUMERO
       FROM venta v
       WHERE v.txtID_TIPO_DOCUMENTO = ? AND v.txtSERIE LIKE ?
       ORDER BY CAST(SUBSTRING(v.txtSERIE, 2) AS UNSIGNED) DESC, CAST(v.txtNUMERO AS UNSIGNED) DESC
       LIMIT 1`,
      [codigoSunat, `${prefijo}%`]
    )

    // Helpers de formato
    const pad3 = (n: number) => n.toString().padStart(3, '0')

    // Valores por defecto cuando no existen documentos previos
    let ultimoSerie = `${prefijo}001`
    let ultimoNumero = '001'

    const hayPrevio = Array.isArray(rows) && rows.length > 0
    if (hayPrevio) {
      ultimoSerie = rows[0].txtSERIE || `${prefijo}001`
      ultimoNumero = rows[0].txtNUMERO || '001'
    }

    // Sugerido: si no hay previo, mantener 001; si hay previo, incrementar y aplicar rollover
    let sugeridoSerie = ultimoSerie
    let sugeridoNumero = ultimoNumero

    if (hayPrevio) {
      const serieNum = parseInt(String(ultimoSerie).slice(1), 10) || 1
      const numeroNum = parseInt(String(ultimoNumero), 10) || 1

      let sugeridoNumeroNum = numeroNum + 1
      if (numeroNum >= 999) {
        sugeridoNumeroNum = 1
        sugeridoSerie = `${prefijo}${pad3(serieNum + 1)}`
      }
      sugeridoNumero = pad3(sugeridoNumeroNum)
    }

    return {
      success: true,
      message: 'Correlativo sugerido obtenido',
      data: {
        ultimo: { serie: ultimoSerie, numero: ultimoNumero },
        sugerido: { serie: sugeridoSerie, numero: sugeridoNumero },
        tipoDocumento,
        codigoSunat
      }
    }
  } catch (error) {
    console.error('Error al obtener correlativo:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    }
  }
})