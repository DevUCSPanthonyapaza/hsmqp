import { ThermalPrinter, PrinterTypes } from 'node-thermal-printer'
import EscPosEncoder from 'esc-pos-encoder-js'

export interface PrinterConfig {
  type: PrinterTypes
  interface: string
  options?: {
    width?: number
    characterSet?: string
    removeSpecialCharacters?: boolean
    lineChar?: string
  }
}

export interface TicketData {
  empresa: string
  ruc: string
  direccion: string
  telefono: string
  tipoDocumento: string
  serie: string
  numero: string
  fecha: string
  cliente: {
    nombre: string
    documento: string
    tipoDocumento: string
  }
  detalles: Array<{
    descripcion: string
    cantidad: number
    precio: number
    total: number
  }>
  subtotal: number
  igv: number
  total: number
  moneda: string
  formaPago: string
  observaciones?: string
}

class ThermalPrinterService {
  private printer: ThermalPrinter | null = null
  private encoder: EscPosEncoder | null = null
  private isConnected: boolean = false

  constructor() {
    this.initializeEncoder()
  }

  private initializeEncoder() {
    this.encoder = new EscPosEncoder()
  }

  async connect(config: PrinterConfig): Promise<boolean> {
    try {
      this.printer = new ThermalPrinter({
        type: config.type,
        interface: config.interface,
        options: config.options || {
          width: 42,
          characterSet: 'LATIN',
          removeSpecialCharacters: false,
          lineChar: '-'
        }
      })

      this.isConnected = await this.printer.isPrinterConnected()
      return this.isConnected
    } catch (error) {
      console.error('Error conectando a la impresora:', error)
      this.isConnected = false
      return false
    }
  }

  async printTicket(ticketData: TicketData): Promise<boolean> {
    if (!this.printer || !this.isConnected) {
      throw new Error('Impresora no conectada')
    }

    try {
      // Configurar impresora
      this.printer.alignCenter()
      
      // Encabezado
      this.printer.setTextDoubleHeight()
      this.printer.setTextDoubleWidth()
      this.printer.bold(true)
      this.printer.println(ticketData.empresa)
      
      this.printer.setTextNormal()
      this.printer.bold(false)
      this.printer.println(`RUC: ${ticketData.ruc}`)
      this.printer.println(ticketData.direccion)
      this.printer.println(`Tel: ${ticketData.telefono}`)
      this.printer.drawLine()
      
      // Tipo de documento
      this.printer.bold(true)
      this.printer.println(ticketData.tipoDocumento)
      this.printer.bold(false)
      
      // Número y fecha
      this.printer.alignLeft()
      this.printer.println(`Serie: ${ticketData.serie}-${ticketData.numero}`)
      this.printer.println(`Fecha: ${this.formatDate(ticketData.fecha)}`)
      this.printer.drawLine()
      
      // Información del cliente
      if (ticketData.cliente.nombre) {
        this.printer.bold(true)
        this.printer.println('DATOS DEL CLIENTE')
        this.printer.bold(false)
        this.printer.println(`Nombre: ${ticketData.cliente.nombre}`)
        this.printer.println(`Documento: ${ticketData.cliente.tipoDocumento} ${ticketData.cliente.documento}`)
        this.printer.drawLine()
      }
      
      // Detalles
      this.printer.bold(true)
      this.printer.println('DETALLE DE CONCEPTOS')
      this.printer.bold(false)
      this.printer.drawLine()
      
      ticketData.detalles.forEach(detalle => {
        this.printer.println(detalle.descripcion)
        this.printer.tableCustom([
          { text: `Cant: ${detalle.cantidad}`, align: 'LEFT', width: 0.3 },
          { text: `P.Unit: S/${detalle.precio.toFixed(2)}`, align: 'CENTER', width: 0.4 },
          { text: `Total: S/${detalle.total.toFixed(2)}`, align: 'RIGHT', width: 0.3 }
        ])
        this.printer.drawLine()
      })
      
      // Totales
      this.printer.alignRight()
      this.printer.bold(true)
      this.printer.println(`SUBTOTAL: S/${ticketData.subtotal.toFixed(2)}`)
      this.printer.println(`IGV (18%): S/${ticketData.igv.toFixed(2)}`)
      this.printer.setTextDoubleHeight()
      this.printer.println(`TOTAL: S/${ticketData.total.toFixed(2)}`)
      this.printer.setTextNormal()
      
      // Información de pago
      this.printer.alignLeft()
      this.printer.drawLine()
      this.printer.println(`Forma de pago: ${ticketData.formaPago}`)
      this.printer.println(`Moneda: ${ticketData.moneda}`)
      
      // Observaciones
      if (ticketData.observaciones) {
        this.printer.drawLine()
        this.printer.println(`Observaciones: ${ticketData.observaciones}`)
      }
      
      // Pie de página
      this.printer.drawLine()
      this.printer.alignCenter()
      this.printer.println('¡Gracias por su compra!')
      this.printer.println('Conserve este documento')
      
      // Cortar papel
      this.printer.cut()
      
      // Ejecutar impresión
      await this.printer.execute()
      return true
      
    } catch (error) {
      console.error('Error imprimiendo ticket:', error)
      throw error
    }
  }

  generateRawESC_POS(ticketData: TicketData): Uint8Array {
    if (!this.encoder) {
      throw new Error('Encoder no inicializado')
    }

    const encoder = this.encoder
      .initialize()
      .codepage('windows1252')
      .align('center')
      .text(ticketData.empresa, 'double')
      .newline()
      .text(`RUC: ${ticketData.ruc}`)
      .text(ticketData.direccion)
      .text(`Tel: ${ticketData.telefono}`)
      .newline()
      .align('left')
      .text(`Serie: ${ticketData.serie}-${ticketData.numero}`)
      .text(`Fecha: ${this.formatDate(ticketData.fecha)}`)
      .newline()

    // Detalles
    ticketData.detalles.forEach(detalle => {
      encoder
        .text(detalle.descripcion)
        .text(`Cant: ${detalle.cantidad} | P.Unit: S/${detalle.precio.toFixed(2)} | Total: S/${detalle.total.toFixed(2)}`)
        .newline()
    })

    // Totales
    encoder
      .align('right')
      .text(`SUBTOTAL: S/${ticketData.subtotal.toFixed(2)}`)
      .text(`IGV: S/${ticketData.igv.toFixed(2)}`)
      .text(`TOTAL: S/${ticketData.total.toFixed(2)}`, 'double')
      .newline()
      .align('center')
      .text('¡Gracias por su compra!')
      .cut()

    return encoder.encode()
  }

  async saveToFile(ticketData: TicketData, filename: string = 'ticket.bin'): Promise<void> {
    try {
      const rawData = this.generateRawESC_POS(ticketData)
      const blob = new Blob([rawData], { type: 'application/octet-stream' })
      const url = URL.createObjectURL(blob)
      
      const link = document.createElement('a')
      link.href = url
      link.download = filename
      document.body.appendChild(link)
      link.click()
      document.body.removeChild(link)
      URL.revokeObjectURL(url)
    } catch (error) {
      console.error('Error guardando archivo:', error)
      throw error
    }
  }

  private formatDate(dateString: string): string {
    const date = new Date(dateString)
    return date.toLocaleDateString('es-PE', {
      day: '2-digit',
      month: '2-digit',
      year: 'numeric'
    })
  }

  disconnect(): void {
    this.printer = null
    this.isConnected = false
  }
}

export const thermalPrinterService = new ThermalPrinterService()