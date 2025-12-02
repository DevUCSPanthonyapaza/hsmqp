// composables/useExport.ts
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

// Nueva interfaz para datos de eventos
interface EventExportData {
  id: string
  name: string
  role: string
  dni: string
  codigo: string
  confirmedAt: string
  colegiado_id?: string
  eventTitle?: string
  eventDate?: string
  eventLocation?: string
}

export const useExport = () => {
  // Métodos existentes para ventas (NO MODIFICAR)
  const exportToExcel = (data: ExportData[], filename: string = 'ingresos') => {
    try {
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

      const wb = utils.book_new()
      const ws = utils.json_to_sheet(excelData)
      
      const colWidths = [
        { wch: 20 }, { wch: 10 }, { wch: 10 }, { wch: 25 }, 
        { wch: 15 }, { wch: 12 }, { wch: 15 }, { wch: 12 }, 
        { wch: 8 }, { wch: 12 }
      ]
      ws['!cols'] = colWidths

      utils.book_append_sheet(wb, ws, 'Ingresos')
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
      
      doc.setFontSize(16)
      doc.text('Reporte de Ingresos', 14, 15)
      doc.setFontSize(10)
      doc.text(`Generado el: ${new Date().toLocaleDateString('es-PE')}`, 14, 22)
      
      const tableData = data.map(item => [
        item.txtTIPO_DOCUMENTO,
        `${item.txtSERIE}-${item.txtNUMERO}`,
        item.cliente.nombre_razon_social,
        new Date(item.txtFECHA_DOCUMENTO).toLocaleDateString('es-PE'),
        formatCurrency(item.txtTOTAL, item.moneda),
        item.estadopago
      ])

      autoTable(doc, {
        head: [['Tipo Documento', 'Documento', 'Cliente', 'Fecha', 'Total', 'Estado']],
        body: tableData,
        startY: 30,
        styles: { fontSize: 8 },
        headStyles: { fillColor: [79, 70, 229] }
      })

      doc.save(`${filename}_${new Date().toISOString().split('T')[0]}.pdf`)
      return true
    } catch (error) {
      console.error('Error exportando a PDF:', error)
      return false
    }
  }

  // NUEVOS MÉTODOS PARA EVENTOS - MODIFICADOS SEGÚN SOLICITUD
  const exportEventAttendeesToExcel = (data: EventExportData[], eventInfo: any, filename: string = 'asistentes_evento') => {
    try {
      // Orden: Código, Nombre, Apellidos, Rol, Fecha Confirmación
      const excelData = data.map(item => {
        // Separar nombre y apellidos
        const nameParts = item.name.split(' ')
        const nombres = nameParts[0] || ''
        const apellidos = nameParts.slice(1).join(' ') || ''
        
        return {
          'Código': item.codigo || 'N/A',
          'Nombres': nombres,
          'Apellidos': apellidos,
          'Rol': item.role || 'N/A',
          'DNI': item.dni || 'N/A',
          'Fecha Confirmación': new Date(item.confirmedAt).toLocaleDateString('es-PE'),
          'Evento': eventInfo?.title || 'N/A',
          'Fecha Evento': eventInfo?.date ? new Date(eventInfo.date).toLocaleDateString('es-PE') : 'N/A',
          'Ubicación': eventInfo?.location || 'N/A'
        }
      })

      const wb = utils.book_new()
      const ws = utils.json_to_sheet(excelData)
      
      const colWidths = [
        { wch: 15 }, // Código
        { wch: 20 }, // Nombres
        { wch: 20 }, // Apellidos
        { wch: 15 }, // Rol
        { wch: 12 }, // DNI
        { wch: 15 }, // Fecha Confirmación
        { wch: 30 }, // Evento
        { wch: 15 }, // Fecha Evento
        { wch: 25 }  // Ubicación
      ]
      ws['!cols'] = colWidths

      utils.book_append_sheet(wb, ws, 'Asistentes')
      
      // Agregar hoja con información del evento
      if (eventInfo) {
        const eventSheetData = [{
          'Evento': eventInfo.title,
          'Descripción': eventInfo.description,
          'Fecha': eventInfo.date ? new Date(eventInfo.date).toLocaleDateString('es-PE') : 'N/A',
          'Hora Inicio': eventInfo.startTime || 'N/A',
          'Hora Fin': eventInfo.endTime || 'N/A',
          'Ubicación': eventInfo.location,
          'Tipo Ubicación': eventInfo.locationType,
          'Organizador': eventInfo.organizer?.name || 'N/A',
          'Capacidad': eventInfo.capacity,
          'Asistentes Confirmados': data.length,
          'Código Evento': eventInfo.code
        }]
        
        const eventWs = utils.json_to_sheet(eventSheetData)
        const eventColWidths = [
          { wch: 20 }, { wch: 30 }, { wch: 12 }, { wch: 10 }, 
          { wch: 10 }, { wch: 20 }, { wch: 15 }, { wch: 20 }, 
          { wch: 10 }, { wch: 10 }, { wch: 15 }
        ]
        eventWs['!cols'] = eventColWidths
        
        utils.book_append_sheet(wb, eventWs, 'Info Evento')
      }

      writeFile(wb, `${filename}_${new Date().toISOString().split('T')[0]}.xlsx`)
      return true
    } catch (error) {
      console.error('Error exportando asistentes a Excel:', error)
      return false
    }
  }

  const exportEventAttendeesToPDF = (data: EventExportData[], eventInfo: any, filename: string = 'asistentes_evento') => {
    try {
      // Usar orientación horizontal para más espacio
      const doc = new jsPDF('landscape')
      
      // Obtener dimensiones reales de la página en orientación horizontal
      const pageWidth = doc.internal.pageSize.getWidth(); // ≈ 297 mm para A4 horizontal
      const pageHeight = doc.internal.pageSize.getHeight(); // ≈ 210 mm para A4 horizontal
      const margin = 14;
      const usableWidth = pageWidth - (2 * margin);
      
      console.log('Dimensiones de página:', { pageWidth, pageHeight, usableWidth });
      
      // Título principal
      doc.setFontSize(16);
      const title = `Lista de Asistentes - ${eventInfo?.title || 'Evento'}`;
      const titleLines = doc.splitTextToSize(title, usableWidth);
      doc.text(titleLines, margin, 20);
      
      doc.setFontSize(10);
      doc.text(`Generado el: ${new Date().toLocaleDateString('es-PE')}`, margin, 30);

      // Información resumida del evento
      let infoY = 35;
      if (eventInfo) {
        const eventDetails = [
          `Fecha: ${eventInfo.date ? new Date(eventInfo.date).toLocaleDateString('es-PE') : 'N/A'}`,
          `Ubicación: ${eventInfo.location}`,
          `Asistentes: ${data.length} de ${eventInfo.capacity}`
        ];
        
        eventDetails.forEach(detail => {
          doc.text(detail, margin, infoY);
          infoY += 6;
        });
        infoY += 8;
      }

      // Preparar datos para la tabla - ORDEN MODIFICADO: Código, Nombres, Apellidos, Rol, Fecha Confirmación
      const tableData = data.map(item => {
        // Separar nombre y apellidos
        const nameParts = item.name.split(' ')
        const nombres = nameParts[0] || ''
        const apellidos = nameParts.slice(1).join(' ') || ''
        
        return [
          item.codigo || 'N/A',           // Código (primera columna)
          nombres,                        // Nombres
          apellidos,                      // Apellidos
          item.role || 'N/A',             // Rol
          new Date(item.confirmedAt).toLocaleDateString('es-PE') // Fecha Confirmación
        ]
      });

      // Calcular anchos de columna proporcionales al ancho útil
      // ORDEN MODIFICADO según solicitud
      const columnWidths = {
        0: usableWidth * 0.15, // Código - 15%
        1: usableWidth * 0.25, // Nombres - 25%
        2: usableWidth * 0.25, // Apellidos - 25%
        3: usableWidth * 0.20, // Rol - 20%
        4: usableWidth * 0.15  // Fecha - 15%
      };

      console.log('Anchos de columna calculados:', columnWidths);

      // Crear tabla de asistentes con configuración optimizada
      // HEADERS MODIFICADOS según nuevo orden
      autoTable(doc, {
        head: [['Código', 'Nombres', 'Apellidos', 'Rol', 'Fecha Confirmación']],
        body: tableData,
        startY: infoY,
        styles: { 
          fontSize: 8,
          cellPadding: 3,
          lineColor: [0, 0, 0],
          lineWidth: 0.1,
          font: 'helvetica'
        },
        headStyles: { 
          fillColor: [79, 70, 229],
          textColor: 255,
          fontStyle: 'bold',
          fontSize: 8,
          cellPadding: 3
        },
        bodyStyles: {
          fontSize: 8,
          cellPadding: 3
        },
        columnStyles: columnWidths,
        margin: { left: margin, right: margin },
        tableWidth: usableWidth, // Forzar el ancho exacto
        theme: 'grid'
      });

      // Agregar estadísticas si hay espacio
      const finalY = (doc as any).lastAutoTable?.finalY || infoY + 100;
      if (finalY < pageHeight - 20) {
        doc.setFontSize(10);
        doc.text(`Total de asistentes: ${data.length}`, margin, finalY + 10);
        
        // Estadísticas por rol
        const roleStats: {[key: string]: number} = {};
        data.forEach(item => {
          roleStats[item.role] = (roleStats[item.role] || 0) + 1;
        });
        
        let statsY = finalY + 17;
        Object.entries(roleStats).forEach(([role, count]) => {
          if (statsY < pageHeight - 10) {
            doc.text(`${role}: ${count}`, margin, statsY);
            statsY += 6;
          }
        });
      }

      doc.save(`${filename}_${new Date().toISOString().split('T')[0]}.pdf`);
      return true;
    } catch (error) {
      console.error('Error exportando asistentes a PDF:', error);
      return false;
    }
  };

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
    // Métodos existentes (NO MODIFICADOS)
    exportToExcel,
    exportToPDF,
    // Nuevos métodos para eventos (MODIFICADOS según solicitud)
    exportEventAttendeesToExcel,
    exportEventAttendeesToPDF
  }
}