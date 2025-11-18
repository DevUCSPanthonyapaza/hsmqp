import { utils, writeFile } from 'xlsx'
import { saveAs } from 'file-saver'
import jsPDF from 'jspdf'
import autoTable from 'jspdf-autotable'

interface ExportData {
  idventa: string
  txtSERIE: string
  txtNUMERO: string
  txtTIPO_DOCUMENTO: string
  txtFECHA_DOCUMENTO: string
  tipo_operacion: string
  txtTOTAL: number
  moneda: string
  estadopago: string
  cliente: {
    nombre_razon_social: string
    numero_documento: string
  }
}

export const useExport = () => {
  const exportToExcel = (data: ExportData[], filename: string = 'ingresos') => {
    try {
      // Preparar datos para Excel
      const excelData = data.map(item => ({
        'Tipo Documento': item.txtTIPO_DOCUMENTO,
        'Serie': item.txtSERIE,
        'Número': item.txtNUMERO,
        'Cliente': item.cliente.nombre_razon_social,
        'Documento Cliente': item.cliente.numero_documento,
        'Fecha': item.txtFECHA_DOCUMENTO,
        'Tipo Operación': item.tipo_operacion,
        'Total': item.txtTOTAL,
        'Moneda': item.moneda,
        'Estado Pago': item.estadopago
      }))

      // Crear libro de trabajo
      const wb = utils.book_new()
      const ws = utils.json_to_sheet(excelData)
      
      // Ajustar anchos de columnas
      const colWidths = [
        { wch: 20 }, // Tipo Documento
        { wch: 10 }, // Serie
        { wch: 10 }, // Número
        { wch: 25 }, // Cliente
        { wch: 15 }, // Documento Cliente
        { wch: 12 }, // Fecha
        { wch: 15 }, // Tipo Operación
        { wch: 12 }, // Total
        { wch: 8 },  // Moneda
        { wch: 12 }  // Estado Pago
      ]
      ws['!cols'] = colWidths

      utils.book_append_sheet(wb, ws, 'Ingresos')
      
      // Generar y descargar archivo
      writeFile(wb, `${filename}_${new Date().toISOString().split('T')[0]}.xlsx`)
      
      return true
    } catch (error) {
      console.error('Error exportando a Excel:', error)
      return false
    }
  }

  const exportToPDF = (data: ExportData[], filename: string = 'ingresos') => {
    try {
      const doc = new jsPDF()
      
      // Título
      doc.setFontSize(16)
      doc.text('Reporte de Ingresos', 14, 15)
      doc.setFontSize(10)
      doc.text(`Generado el: ${new Date().toLocaleDateString('es-PE')}`, 14, 22)
      
      // Preparar datos para la tabla
      const tableData = data.map(item => [
        item.txtTIPO_DOCUMENTO,
        `${item.txtSERIE}-${item.txtNUMERO}`,
        item.cliente.nombre_razon_social,
        new Date(item.txtFECHA_DOCUMENTO).toLocaleDateString('es-PE'),
        formatCurrency(item.txtTOTAL, item.moneda),
        item.estadopago
      ])

      // Crear tabla
      autoTable(doc, {
        head: [['Tipo Documento', 'Documento', 'Cliente', 'Fecha', 'Total', 'Estado']],
        body: tableData,
        startY: 30,
        styles: { fontSize: 8 },
        headStyles: { fillColor: [79, 70, 229] } // Color purple-600
      })

      // Guardar PDF
      doc.save(`${filename}_${new Date().toISOString().split('T')[0]}.pdf`)
      
      return true
    } catch (error) {
      console.error('Error exportando a PDF:', error)
      return false
    }
  }

  const formatCurrency = (amount: number, currency: string): string => {
    const symbols: { [key: string]: string } = {
      'PEN': 'S/',
      'USD': '$',
      'EUR': '€'
    }
    
    const symbol = symbols[currency] || currency
    return `${symbol} ${amount.toFixed(2)}`
  }

  return {
    exportToExcel,
    exportToPDF
  }
}