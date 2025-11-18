import { TicketData, thermalPrinterService, PrinterConfig } from '~/services/thermalPrinterService'

export const useThermalPrint = () => {
  const printing = ref(false)
  const printerConnected = ref(false)

  const checkPrinterConnection = async (): Promise<boolean> => {
    try {
      // Configuración para ADV-8010N (USB común)
      const config: PrinterConfig = {
        type: 'epson',
        interface: 'usb',
        options: {
          width: 42,
          characterSet: 'LATIN'
        }
      }

      printerConnected.value = await thermalPrinterService.connect(config)
      return printerConnected.value
    } catch (error) {
      console.error('Error verificando conexión:', error)
      printerConnected.value = false
      return false
    }
  }

  const printTicket = async (ticketData: TicketData): Promise<boolean> => {
    printing.value = true
    
    try {
      // Verificar conexión primero
      const isConnected = await checkPrinterConnection()
      
      if (isConnected) {
        // Intentar imprimir directamente
        const success = await thermalPrinterService.printTicket(ticketData)
        if (success) {
          return true
        }
      }
      
      // Si no hay conexión o falla la impresión, ofrecer descargar
      await thermalPrinterService.saveToFile(ticketData, `ticket-${ticketData.serie}-${ticketData.numero}.bin`)
      return false
      
    } catch (error: any) {
      console.error('Error en impresión:', error)
      
      // En caso de error, ofrecer descargar el archivo
      try {
        await thermalPrinterService.saveToFile(ticketData, `ticket-${ticketData.serie}-${ticketData.numero}.bin`)
        
        // Mostrar instrucciones
        alert(`No se pudo conectar con la impresora. Se ha descargado el archivo de impresión.\n\nPara imprimir:\n1. Copie el archivo .bin a una computadora con la impresora conectada\n2. Ejecute: copy /B nombre_del_archivo.bin \\\\localhost\\nombre_impresora`)
        
      } catch (saveError) {
        alert('Error al generar archivo de impresión. Por favor, intente nuevamente.')
      }
      
      return false
    } finally {
      printing.value = false
    }
  }

  const prepareTicketData = (ingresoData: any): TicketData => {
    // Transformar los datos del ingreso al formato del ticket
    const detalles = ingresoData.detalles_por_hermano?.flatMap((hermano: any) => 
      hermano.conceptos?.map((concepto: any) => ({
        descripcion: `${hermano.nombres} ${hermano.apellidos} - ${concepto.concepto?.nombre || 'Concepto'}`,
        cantidad: concepto.cantidad || 1,
        precio: concepto.precio_unitario || 0,
        total: (concepto.cantidad || 1) * (concepto.precio_unitario || 0)
      })) || []
    ) || []

    return {
      empresa: 'HERMANDAD SEÑOR DE LOS MILAGROS',
      ruc: '20123456789',
      direccion: 'Cercado - Arequipa',
      telefono: '(01) 427-6441',
      tipoDocumento: ingresoData.tipo_documento_nombre || 'RECIBO',
      serie: ingresoData.serie,
      numero: ingresoData.numero,
      fecha: ingresoData.fecha_emision,
      cliente: {
        nombre: ingresoData.receptor_nombre,
        documento: ingresoData.receptor_numero_documento,
        tipoDocumento: ingresoData.receptor_tipo_documento
      },
      detalles,
      subtotal: ingresoData.subtotal || 0,
      igv: ingresoData.aplica_igv ? (ingresoData.total - ingresoData.subtotal) : 0,
      total: ingresoData.total || 0,
      moneda: ingresoData.moneda === 'PEN' ? 'SOLES' : ingresoData.moneda,
      formaPago: 'EFECTIVO', // Puedes mapear esto desde ingresoData.metodo_pago_nombre
      observaciones: ingresoData.observaciones
    }
  }

  return {
    printing,
    printerConnected,
    checkPrinterConnection,
    printTicket,
    prepareTicketData
  }
}