import jsPDF from 'jspdf'
import html2canvas from 'html2canvas'

interface ReportData {
  caso: any
  usuario: any
  fechaGeneracion: string
}

export const useFiscalizacionReportGenerator = () => {
  const generarReportePDF = async (reportData: ReportData): Promise<Blob> => {
    const { caso, usuario, fechaGeneracion } = reportData
    
    // Crear nuevo documento PDF
    const pdf = new jsPDF('p', 'mm', 'a4')
    const pageWidth = pdf.internal.pageSize.getWidth()
    const pageHeight = pdf.internal.pageSize.getHeight()
    
    let yPosition = 20
    
    // Función para agregar nueva página si es necesario
    const checkPageBreak = (neededSpace: number) => {
      if (yPosition + neededSpace > pageHeight - 20) {
        pdf.addPage()
        yPosition = 20
      }
    }
    
    // Encabezado del reporte
    pdf.setFontSize(20)
    pdf.setFont('helvetica', 'bold')
    pdf.setTextColor(220, 53, 69) // Color rojo
    pdf.text('REPORTE DE CASO - FISCALIZACIÓN', pageWidth / 2, yPosition, { align: 'center' })
    
    yPosition += 15
    
    // Información básica del caso
    pdf.setFontSize(12)
    pdf.setFont('helvetica', 'normal')
    pdf.setTextColor(0, 0, 0)
    
    pdf.text(`Caso: ${caso.titulo}`, 20, yPosition)
    yPosition += 8
    pdf.text(`Hermano: ${caso.hermano_nombre}`, 20, yPosition)
    yPosition += 8
    pdf.text(`Cuadrilla: ${caso.hermano_cuadrilla}`, 20, yPosition)
    yPosition += 8
    pdf.text(`Estado: ${caso.estado}`, 20, yPosition)
    yPosition += 8
    pdf.text(`Gravedad: ${caso.gravedad}`, 20, yPosition)
    yPosition += 8
    pdf.text(`Fecha de Reporte: ${formatearFecha(caso.fecha_reporte)}`, 20, yPosition)
    yPosition += 8
    pdf.text(`Reportado por: ${caso.mayordomo_nombre}`, 20, yPosition)
    yPosition += 8
    pdf.text(`Fiscalizador asignado: ${caso.fiscalizador_nombre}`, 20, yPosition)
    
    yPosition += 15
    
    // Descripción del caso
    checkPageBreak(30)
    pdf.setFont('helvetica', 'bold')
    pdf.text('DESCRIPCIÓN DEL CASO:', 20, yPosition)
    yPosition += 8
    
    pdf.setFont('helvetica', 'normal')
    const descripcionLines = pdf.splitTextToSize(caso.descripcion, pageWidth - 40)
    pdf.text(descripcionLines, 20, yPosition)
    yPosition += (descripcionLines.length * 6) + 10
    
    // Evidencias
    if (caso.evidencias && caso.evidencias.length > 0) {
      checkPageBreak(30)
      pdf.setFont('helvetica', 'bold')
      pdf.text('EVIDENCIAS ADJUNTAS:', 20, yPosition)
      yPosition += 8
      
      pdf.setFont('helvetica', 'normal')
      caso.evidencias.forEach((evidencia: any, index: number) => {
        checkPageBreak(10)
        pdf.text(`${index + 1}. ${evidencia.nombre_original} - ${evidencia.descripcion}`, 25, yPosition)
        yPosition += 6
        pdf.text(`   Subido por: ${evidencia.subido_por} - ${formatearFecha(evidencia.fecha_subida)}`, 25, yPosition)
        yPosition += 6
      })
      
      yPosition += 10
    }
    
    // Sanciones
    if (caso.sanciones && caso.sanciones.length > 0) {
      checkPageBreak(30)
      pdf.setFont('helvetica', 'bold')
      pdf.text('SANCIONES APLICADAS:', 20, yPosition)
      yPosition += 8
      
      pdf.setFont('helvetica', 'normal')
      caso.sanciones.forEach((sancion: any, index: number) => {
        checkPageBreak(25)
        pdf.text(`${index + 1}. ${sancion.tipo_sancion} - ${sancion.estado}`, 25, yPosition)
        yPosition += 6
        pdf.text(`   Descripción: ${sancion.descripcion}`, 25, yPosition)
        yPosition += 6
        pdf.text(`   Período: ${formatearFecha(sancion.fecha_inicio)} a ${formatearFecha(sancion.fecha_fin)}`, 25, yPosition)
        yPosition += 6
        pdf.text(`   Aplicada por: ${sancion.aplicada_por}`, 25, yPosition)
        yPosition += 7
      })
      
      yPosition += 10
    }
    
    // Seguimientos
    if (caso.seguimientos && caso.seguimientos.length > 0) {
      checkPageBreak(30)
      pdf.setFont('helvetica', 'bold')
      pdf.text('HISTORIAL DE SEGUIMIENTO:', 20, yPosition)
      yPosition += 8
      
      pdf.setFont('helvetica', 'normal')
      caso.seguimientos.forEach((seguimiento: any, index: number) => {
        checkPageBreak(20)
        pdf.text(`${formatearFecha(seguimiento.fecha)} - ${seguimiento.accion}`, 25, yPosition)
        yPosition += 6
        const descLines = pdf.splitTextToSize(seguimiento.descripcion, pageWidth - 45)
        pdf.text(descLines, 25, yPosition)
        yPosition += (descLines.length * 6) + 4
        pdf.text(`   Registrado por: ${seguimiento.usuario_nombre}`, 25, yPosition)
        yPosition += 8
      })
    }
    
    // Pie de página
    const totalPages = pdf.getNumberOfPages()
    for (let i = 1; i <= totalPages; i++) {
      pdf.setPage(i)
      pdf.setFontSize(8)
      pdf.setFont('helvetica', 'normal')
      pdf.setTextColor(128, 128, 128)
      pdf.text(`Generado por: ${usuario.nombre} (${usuario.rol.nombre})`, 20, pageHeight - 10)
      pdf.text(`Fecha de generación: ${fechaGeneracion}`, pageWidth - 20, pageHeight - 10, { align: 'right' })
      pdf.text(`Página ${i} de ${totalPages}`, pageWidth / 2, pageHeight - 10, { align: 'center' })
    }
    
    // Convertir a Blob para descarga
    const pdfBlob = pdf.output('blob')
    return pdfBlob
  }

  const generarReporteHTML = async (elementId: string, filename: string): Promise<void> => {
    const element = document.getElementById(elementId)
    if (!element) {
      throw new Error('Elemento no encontrado para generar reporte')
    }

    const canvas = await html2canvas(element, {
      scale: 2,
      useCORS: true,
      allowTaint: true,
      backgroundColor: '#ffffff'
    })

    const imgData = canvas.toDataURL('image/png')
    const pdf = new jsPDF('p', 'mm', 'a4')
    const pageWidth = pdf.internal.pageSize.getWidth()
    const pageHeight = pdf.internal.pageSize.getHeight()
    
    const imgWidth = canvas.width
    const imgHeight = canvas.height
    const ratio = imgWidth / imgHeight
    const pdfImgWidth = pageWidth
    const pdfImgHeight = pageWidth / ratio
    
    let heightLeft = pdfImgHeight
    let position = 0

    pdf.addImage(imgData, 'PNG', 0, position, pdfImgWidth, pdfImgHeight)
    heightLeft -= pageHeight

    while (heightLeft >= 0) {
      position = heightLeft - pdfImgHeight
      pdf.addPage()
      pdf.addImage(imgData, 'PNG', 0, position, pdfImgWidth, pdfImgHeight)
      heightLeft -= pageHeight
    }

    pdf.save(filename)
  }

  const descargarPDF = (blob: Blob, filename: string): void => {
    const url = URL.createObjectURL(blob)
    const link = document.createElement('a')
    link.href = url
    link.download = filename
    document.body.appendChild(link)
    link.click()
    document.body.removeChild(link)
    URL.revokeObjectURL(url)
  }

  const formatearFecha = (fecha: string): string => {
    return new Date(fecha).toLocaleDateString('es-ES', {
      year: 'numeric',
      month: 'long',
      day: 'numeric'
    })
  }

  return {
    generarReportePDF,
    generarReporteHTML,
    descargarPDF
  }
}