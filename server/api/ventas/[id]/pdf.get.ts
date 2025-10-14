import { executeQuery } from '../../../utils/database'
import PDFDocument from 'pdfkit'

export default defineEventHandler(async (event) => {
  try {
    const ventaId = getRouterParam(event, 'id')
    
    if (!ventaId) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID de venta requerido'
      })
    }

    // Obtener datos completos de la venta
    const venta = await executeQuery(`
      SELECT 
        v.*,
        c.nombre_razon_social as cliente_nombre,
        c.numero_documento as cliente_documento,
        c.tipo_documento as cliente_tipo_documento,
        c.direccion as cliente_direccion,
        c.telefono as cliente_telefono,
        c.correo as cliente_correo,
        col.nombres as beneficiado_nombres,
        col.apellidos as beneficiado_apellidos,
        col.codigo as beneficiado_colegiatura
      FROM venta v
      JOIN cliente c ON v.idcliente = c.id
      LEFT JOIN colegiado_data col ON c.id_beneficiado = col.colegiado_id
      WHERE v.idventa = ?
      LIMIT 1
    `, [ventaId])

    if (venta.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Venta no encontrada'
      })
    }

    const ventaData = venta[0]

    // Obtener detalles de la venta
    const detalles = await executeQuery(`
      SELECT 
        dv.*
      FROM venta_detalle dv
      WHERE dv.idventa = ?
      ORDER BY dv.id
    `, [ventaId])

    // Crear el PDF
    const doc = new PDFDocument({ margin: 50 })
    const chunks: Buffer[] = []

    doc.on('data', (chunk) => chunks.push(chunk))
    
    return new Promise((resolve, reject) => {
      doc.on('end', () => {
        const pdfBuffer = Buffer.concat(chunks)
        
        // Configurar headers para descarga
        setHeader(event, 'Content-Type', 'application/pdf')
        setHeader(event, 'Content-Disposition', `attachment; filename="${formatearTipoDocumento(ventaData.txtID_TIPO_DOCUMENTO)}_${ventaData.txtSERIE}-${ventaData.txtNUMERO}.pdf"`)
        setHeader(event, 'Content-Length', pdfBuffer.length)
        
        resolve(pdfBuffer)
      })

      doc.on('error', reject)

      // Generar contenido del PDF
      generarContenidoPDF(doc, ventaData, detalles)
      doc.end()
    })

  } catch (error: any) {
    console.error('Error al generar PDF:', error)
    
    if (error.statusCode) {
      throw error
    }

    throw createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor al generar PDF'
    })
  }
})

function generarContenidoPDF(doc: any, venta: any, detalles: any[]) {
  // Encabezado
  doc.fontSize(20).text('HERMANDAD DEL SEÑOR DE LOS MILAGROS DE AREQUIPA', { align: 'center' })
  doc.fontSize(12).text('RUC: 20123456789', { align: 'center' })
  doc.text('Dirección: Av. Principal 123, Arequipa', { align: 'center' })
  doc.moveDown()

  // Tipo de documento
  const tipoDoc = formatearTipoDocumento(venta.txtID_TIPO_DOCUMENTO)
  doc.fontSize(16).text(tipoDoc, { align: 'center' })
  doc.fontSize(12).text(`${venta.txtSERIE} - ${venta.txtNUMERO}`, { align: 'center' })
  doc.moveDown()

  // Información del cliente
  doc.text('DATOS DEL CLIENTE:', { underline: true })
  doc.text(`Cliente: ${venta.cliente_nombre}`)
  doc.text(`Documento: ${venta.cliente_documento}`)
  if (venta.cliente_direccion) {
    doc.text(`Dirección: ${venta.cliente_direccion}`)
  }
  doc.moveDown()

  // Información del documento
  doc.text('INFORMACIÓN DEL DOCUMENTO:', { underline: true })
  doc.text(`Fecha de Emisión: ${formatearFecha(venta.txtFECHA_DOCUMENTO)}`)
  doc.text(`Moneda: ${venta.txtID_MONEDA === 'PEN' ? 'Soles' : 'Dólares'}`)
  doc.moveDown()

  // Beneficiario si existe
  if (venta.beneficiado_nombres) {
    doc.text('BENEFICIARIO:', { underline: true })
    doc.text(`Nombre: ${venta.beneficiado_nombres} ${venta.beneficiado_apellidos}`)
    doc.text(`Código de Colegiatura: ${venta.beneficiado_colegiatura}`)
    doc.moveDown()
  }

  // Tabla de detalles
  doc.text('DETALLE:', { underline: true })
  
  // Encabezados de tabla
  const startY = doc.y
  doc.text('Descripción', 50, startY)
  doc.text('Cant.', 300, startY)
  doc.text('P. Unit.', 350, startY)
  doc.text('Total', 450, startY)
  
  doc.moveTo(50, doc.y + 5).lineTo(550, doc.y + 5).stroke()
  doc.moveDown()

  // Filas de detalles
  let subtotal = 0
  detalles.forEach((detalle) => {
    const y = doc.y
    doc.text(detalle.nombreproducto || 'Producto', 50, y)
    doc.text(detalle.txtCANTIDAD_ARTICULO.toString(), 300, y)
    doc.text(`S/ ${parseFloat(detalle.precio || 0).toFixed(2)}`, 350, y)
    doc.text(`S/ ${parseFloat(detalle.importe || 0).toFixed(2)}`, 450, y)
    doc.moveDown()
    subtotal += parseFloat(detalle.importe || 0)
  })

  // Totales
  doc.moveDown()
  doc.moveTo(350, doc.y).lineTo(550, doc.y).stroke()
  doc.moveDown()
  
  const igv = parseFloat(venta.txtIGV || 0)
  const total = parseFloat(venta.txtTOTAL || 0)
  
  doc.text(`Subtotal: S/ ${subtotal.toFixed(2)}`, 350)
  doc.text(`IGV (18%): S/ ${igv.toFixed(2)}`, 350)
  doc.text(`TOTAL: S/ ${total.toFixed(2)}`, 350, doc.y, { underline: true })

  // Pie de página
  doc.moveDown(2)
  doc.fontSize(10).text('Gracias por su preferencia', { align: 'center' })
}

function formatearTipoDocumento(tipo: string): string {
  const tipos: Record<string, string> = {
    '00': 'RECIBO',
    '01': 'FACTURA',
    '03': 'BOLETA DE VENTA',
    '07': 'NOTA DE CRÉDITO',
    '08': 'NOTA DE DÉBITO'
  }
  return tipos[tipo] || 'COMPROBANTE'
}

function formatearFecha(fecha: string): string {
  if (!fecha) return ''
  return new Date(fecha).toLocaleDateString('es-PE', {
    year: 'numeric',
    month: 'long',
    day: 'numeric'
  })
}