// composables/useTicketeraEngine.ts
import { jsPDF } from 'jspdf'
import QRCode from 'qrcode'

// Interfaces basadas en tus componentes
export interface TicketeraDiseño {
  tipo: 'ingreso' | 'egreso'
  configuracion: {
    ancho: number
    fuente: string
    fuenteHTML: string
    tamanioFuente: number
    tamanioFuenteHTML: number
    incluirQR: boolean
    incluirLogo: boolean
    textoPie: string
    lineHeight: number
    margen: number
  }
  datos: any
}

export interface DatosIngreso {
  tipoDocumento: string
  serie: string
  numero: string
  fecha: string
  empresa?: string
  ruc?: string
  direccion?: string
  telefono?: string
  cliente?: {
    nombre?: string
    dni?: string
  }
  hermanos?: Array<{
    id?: string
    numero_documento: string
    nombres: string
    apellidos?: string
    cuadrilla_nombre?: string
    conceptos?: Array<{
      nombre: string
      cantidad: number
      precio_unitario: number
      total: number
      observacion?: string
    }>
    total?: number
  }>
  detalles?: any[]
  subtotal: number
  totalGeneral: number
  aplicaIGV: boolean
  moneda: string
  metodoPago: string
}

export interface DatosEgreso {
  tipoDocumento: string
  serie: string
  numero: string
  fechaEmision: string
  proveedorNombre: string
  proveedorDocumento?: string
  tipoGasto: string
  categoria: string
  metodoPago: string
  moneda: string
  detalles: Array<{
    concepto: string
    cantidad: number
    precio: number
    total: number
  }>
  total: number
  totalSoles?: number
  aplicaIGV: boolean
  descripcion?: string
  ordenCompra?: string
}

// Configuración unificada
const CONFIGURACION_POR_DEFECTO = {
  // Para PDF
  fuente: 'courier',
  tamanioFuente: 8,
  
  // Para HTML
  fuenteHTML: 'Courier New, monospace',
  tamanioFuenteHTML: 11,
  
  // Layout
  ancho: 80,
  lineHeight: 1.2,
  margen: 5,
  
  // Opciones
  incluirQR: true,
  incluirLogo: false,
  textoPie: 'Comprobante generado electrónicamente'
}

// Helper seguro para números
const safeNumber = (valor: any): number => {
  if (valor === null || valor === undefined || valor === '') return 0
  const num = Number(valor)
  return isNaN(num) ? 0 : num
}

// Funciones de utilidad
const formatearNumero = (numero: number | string | undefined): string => {
  if (numero === undefined || numero === null) return '0.00'
  const num = typeof numero === 'string' ? parseFloat(numero) : numero
  if (isNaN(num)) return '0.00'
  return num.toFixed(2)
}

const formatearFecha = (fecha: string): string => {
  if (!fecha) return new Date().toLocaleDateString('es-PE')
  const [año, mes, dia] = fecha.split('-')
  return `${dia}/${mes}/${año}`
}

const getSimboloMoneda = (moneda: string): string => {
  switch (moneda) {
    case 'PEN': return 'S/'
    case 'USD': return '$'
    case 'EUR': return '€'
    default: return moneda
  }
}

const calcularBaseImponible = (total: number, aplicaIGV: boolean): number => {
  if (!aplicaIGV) return total
  return total / 1.18
}

const calcularIGV = (total: number, aplicaIGV: boolean): number => {
  if (!aplicaIGV) return 0
  return total - calcularBaseImponible(total, aplicaIGV)
}

// Clase unificada para manejar todos los formatos
export class TicketeraUnificada {
  private diseño: TicketeraDiseño
  private config: typeof CONFIGURACION_POR_DEFECTO
  
  constructor(tipo: 'ingreso' | 'egreso', datos: any, config?: any) {
    this.config = { ...CONFIGURACION_POR_DEFECTO, ...config }
    
    this.diseño = {
      tipo,
      configuracion: {
        ancho: this.config.ancho,
        fuente: this.config.fuente,
        fuenteHTML: this.config.fuenteHTML,
        tamanioFuente: this.config.tamanioFuente,
        tamanioFuenteHTML: this.config.tamanioFuenteHTML,
        incluirQR: this.config.incluirQR,
        incluirLogo: this.config.incluirLogo,
        textoPie: this.config.textoPie,
        lineHeight: this.config.lineHeight,
        margen: this.config.margen
      },
      datos: this.prepararDatos(tipo, datos)
    }
  }

  // Prepara datos según el tipo
  private prepararDatos(tipo: 'ingreso' | 'egreso', datos: any): any {
    if (tipo === 'ingreso') {
      return {
        ...datos,
        empresa: datos.empresa || 'HERMANDAD SEÑOR DE LOS MILAGROS',
        ruc: datos.ruc || 'RUC: 20123456789',
        direccion: datos.direccion || 'Cercado - Arequipa',
        telefono: datos.telefono || 'Tel: (01) 427-6441',
        fechaFormateada: formatearFecha(datos.fecha),
        subtotal: safeNumber(datos.subtotal),
        totalGeneral: safeNumber(datos.totalGeneral),
        baseImponible: calcularBaseImponible(safeNumber(datos.totalGeneral), datos.aplicaIGV),
        igv: calcularIGV(safeNumber(datos.totalGeneral), datos.aplicaIGV)
      }
    } else {
      return {
        ...datos,
        empresa: datos.empresa || 'HERMANDAD DEL SEÑOR DE LOS MILAGROS',
        fechaFormateada: formatearFecha(datos.fechaEmision || datos.fecha),
        total: safeNumber(datos.total),
        baseImponible: calcularBaseImponible(safeNumber(datos.total), datos.aplicaIGV),
        igv: calcularIGV(safeNumber(datos.total), datos.aplicaIGV)
      }
    }
  }

  // ============================
  // GENERAR HTML (VISTA PREVIA)
  // ============================
  generarHTML(): string {
    if (this.diseño.tipo === 'ingreso') {
      return this.generarHTMLIngreso()
    } else {
      return this.generarHTMLEgreso()
    }
  }

  private generarHTMLIngreso(): string {
    const d = this.diseño.datos
    const config = this.diseño.configuracion
    
    return `
      <div class="ticketera-unificada ticketera-ingreso" style="${this.estilosContenedor()}">
        <!-- Encabezado -->
        <div class="ticketera-encabezado" style="${this.estilosEncabezado()}">
          <h2 class="ticketera-empresa" style="${this.estilosEmpresa()}">${d.empresa}</h2>
          <p class="ticketera-info" style="${this.estilosInfo()}">${d.ruc}</p>
          <p class="ticketera-info" style="${this.estilosInfo()}">${d.direccion}</p>
          <p class="ticketera-info" style="${this.estilosInfo()}">${d.telefono}</p>
        </div>

        <div class="ticketera-separador" style="${this.estilosSeparador()}"></div>

        <!-- Información del documento -->
        <div class="ticketera-seccion" style="${this.estilosSeccion()}">
          <div class="ticketera-titulo" style="${this.estilosTitulo()}">${d.tipoDocumento || 'TICKET - Ticket'}</div>
          <div class="ticketera-grid" style="${this.estilosGrid()}">
            <div>
              <span class="ticketera-label" style="${this.estilosLabel()}">SERIE:</span>
              <span class="ticketera-valor" style="${this.estilosValor()}">${d.serie} - ${d.numero}</span>
            </div>
            <div>
              <span class="ticketera-label" style="${this.estilosLabel()}">FECHA:</span>
              <span class="ticketera-valor" style="${this.estilosValor()}">${d.fechaFormateada}</span>
            </div>
          </div>
        </div>

        <!-- Información del Cliente -->
        ${d.cliente?.nombre ? `
        <div class="ticketera-seccion" style="${this.estilosSeccion()}">
          <div class="ticketera-titulo" style="${this.estilosTitulo()}">INFORMACIÓN DEL CLIENTE</div>
          <div class="ticketera-info-cliente">
            <div>
              <span class="ticketera-label" style="${this.estilosLabel()}">NOMBRE:</span>
              <span class="ticketera-valor" style="${this.estilosValor()}">${d.cliente.nombre}</span>
            </div>
            ${d.cliente.dni ? `
            <div>
              <span class="ticketera-label" style="${this.estilosLabel()}">DOCUMENTO:</span>
              <span class="ticketera-valor" style="${this.estilosValor()}">${d.cliente.dni}</span>
            </div>
            ` : ''}
          </div>
        </div>
        ` : ''}

        <!-- Detalles por Hermano -->
        ${d.hermanos && d.hermanos.length > 0 ? `
        <div class="ticketera-seccion" style="${this.estilosSeccion()}">
          <div class="ticketera-titulo" style="${this.estilosTitulo()}">Detalle por Hermano</div>
          
          ${d.hermanos.map((hermano: any, index: number) => `
            <div class="ticketera-hermano" style="${this.estilosHermano()}">
              <div class="ticketera-hermano-info" style="${this.estilosHermanoInfo()}">
                <div class="ticketera-hermano-header" style="${this.estilosHermanoHeader()}">
                  <span>HERMANO ${index + 1}:</span>
                  <span style="color: #2563eb;">${hermano.numero_documento}</span>
                </div>
                <div class="ticketera-hermano-datos" style="${this.estilosHermanoDatos()}">
                  <div>${hermano.nombres} ${hermano.apellidos || ''}</div>
                  <div>DNI: ${hermano.numero_documento}</div>
                  ${hermano.cuadrilla_nombre ? `<div>Cuadrilla: ${hermano.cuadrilla_nombre}</div>` : ''}
                </div>
              </div>

              ${hermano.conceptos && hermano.conceptos.length > 0 ? `
              <div class="ticketera-conceptos" style="${this.estilosConceptos()}">
                ${hermano.conceptos.map((concepto: any) => `
                  <div class="ticketera-concepto" style="${this.estilosConcepto()}">
                    <div class="ticketera-grid" style="${this.estilosGrid()}">
                      <div class="ticketera-label">Concepto:</div>
                      <div class="ticketera-valor text-right">${concepto.nombre}</div>
                      <div class="ticketera-label">Cantidad:</div>
                      <div class="ticketera-valor text-right">${concepto.cantidad}</div>
                      <div class="ticketera-label">P. Unitario:</div>
                      <div class="ticketera-valor text-right">${getSimboloMoneda(d.moneda)} ${formatearNumero(concepto.precio_unitario)}</div>
                      <div class="ticketera-label font-semibold">Subtotal:</div>
                      <div class="ticketera-valor text-right font-semibold text-green-600">
                        ${getSimboloMoneda(d.moneda)} ${formatearNumero(concepto.total)}
                      </div>
                    </div>
                    ${concepto.observacion ? `
                    <div class="ticketera-observacion" style="${this.estilosObservacion()}">
                      ${concepto.observacion}
                    </div>
                    ` : ''}
                  </div>
                `).join('')}
              </div>
              ` : ''}
            </div>
          `).join('')}
        </div>
        ` : ''}

        <!-- Totales -->
        <div class="ticketera-seccion" style="${this.estilosSeccion()}">
          <div class="ticketera-titulo" style="${this.estilosTitulo()}">Resumen de Totales</div>
          
          ${d.hermanos && d.hermanos.length > 0 ? `
          <div class="ticketera-totales-hermanos">
            ${d.hermanos.map((hermano: any, index: number) => {
              const totalHermano = hermano.total || (hermano.conceptos ? 
                hermano.conceptos.reduce((sum: number, c: any) => sum + safeNumber(c.total), 0) : 0)
              return `
                <div class="ticketera-total-hermano" style="${this.estilosTotalHermano()}">
                  <div>
                    <span class="ticketera-label">Hno. ${index + 1}:</span>
                    <span class="ticketera-subtext">${hermano.numero_documento} - ${hermano.nombres}</span>
                  </div>
                  <div class="ticketera-valor text-green-600 font-semibold">
                    ${getSimboloMoneda(d.moneda)} ${formatearNumero(totalHermano)}
                  </div>
                </div>
              `
            }).join('')}
          </div>
          ` : ''}

          <div class="ticketera-totales-generales" style="${this.estilosTotalesGenerales()}">
            <div class="ticketera-grid" style="${this.estilosGrid()}">
              <div class="ticketera-label font-semibold">SUBTOTAL (S/):</div>
              <div class="ticketera-valor text-right font-semibold">S/ ${formatearNumero(d.subtotal)}</div>
              
              ${d.aplicaIGV ? `
              <div class="ticketera-label">Base Imponible (S/):</div>
              <div class="ticketera-valor text-right">S/ ${formatearNumero(d.baseImponible)}</div>
              
              <div class="ticketera-label">IGV 18% (S/):</div>
              <div class="ticketera-valor text-right">S/ ${formatearNumero(d.igv)}</div>
              ` : ''}
              
              <div class="ticketera-label font-bold text-lg">TOTAL (S/):</div>
              <div class="ticketera-valor text-right font-bold text-lg">S/ ${formatearNumero(d.totalGeneral)}</div>
            </div>
            
            ${!d.aplicaIGV ? `
            <div class="ticketera-sin-igv" style="${this.estilosSinIGV()}">
              (Operación sin IGV - Ley 31556)
            </div>
            ` : ''}
          </div>
        </div>

        <!-- Información de pago -->
        <div class="ticketera-seccion" style="${this.estilosSeccion()}">
          <div class="ticketera-titulo" style="${this.estilosTitulo()}">INFORMACIÓN DE PAGO</div>
          <div class="ticketera-grid" style="${this.estilosGrid()}">
            <div>
              <span class="ticketera-label" style="${this.estilosLabel()}">FORMA DE PAGO:</span>
              <span class="ticketera-valor" style="${this.estilosValor()}">${d.metodoPago}</span>
            </div>
            <div>
              <span class="ticketera-label" style="${this.estilosLabel()}">MONEDA:</span>
              <span class="ticketera-valor" style="${this.estilosValor()}">${d.moneda === 'PEN' ? 'SOLES' : d.moneda}</span>
            </div>
          </div>
        </div>

        <!-- Pie de página -->
        <div class="ticketera-pie" style="${this.estilosPie()}">
          <p class="ticketera-mensaje" style="${this.estilosMensaje()}">¡Gracias por su compra!</p>
          <p class="ticketera-leyenda" style="${this.estilosLeyenda()}">Representación impresa del comprobante</p>
          <p class="ticketera-leyenda" style="${this.estilosLeyenda()}">Conserve este documento</p>
          <p class="ticketera-leyenda" style="${this.estilosLeyenda()}">${config.textoPie}</p>
        </div>
      </div>
    `
  }

  private generarHTMLEgreso(): string {
    const d = this.diseño.datos
    const config = this.diseño.configuracion
    
    return `
      <div class="ticketera-unificada ticketera-egreso" style="${this.estilosContenedor()}">
        <!-- Encabezado -->
        <div class="ticketera-encabezado" style="${this.estilosEncabezado()}">
          <h2 class="ticketera-empresa" style="${this.estilosEmpresa()}">${d.empresa}</h2>
          <p class="ticketera-info" style="${this.estilosInfo()}">ASOCIACIÓN HSMAPQ</p>
          <p class="ticketera-info" style="${this.estilosInfo()}">RUC: -----------</p>
          <p class="ticketera-info" style="${this.estilosInfo()}">C. Sucre 113A - Cercado - Arequipa</p>
        </div>

        <div class="ticketera-separador" style="${this.estilosSeparador()}"></div>

        <!-- Información del Comprobante -->
        <div class="ticketera-seccion" style="${this.estilosSeccion()}">
          <div class="ticketera-titulo" style="${this.estilosTitulo()}">${d.tipoDocumento}</div>
          <div class="ticketera-info-comprobante">
            <div class="ticketera-linea" style="${this.estilosLinea()}">
              <span class="ticketera-label" style="${this.estilosLabel()}">SERIE-NÚMERO:</span>
              <span class="ticketera-valor" style="${this.estilosValor()}">${d.serie}-${d.numero}</span>
            </div>
            <div class="ticketera-linea" style="${this.estilosLinea()}">
              <span class="ticketera-label" style="${this.estilosLabel()}">FECHA:</span>
              <span class="ticketera-valor" style="${this.estilosValor()}">${d.fechaFormateada}</span>
            </div>
            <div class="ticketera-linea" style="${this.estilosLinea()}">
              <span class="ticketera-label" style="${this.estilosLabel()}">HORA:</span>
              <span class="ticketera-valor" style="${this.estilosValor()}">${new Date().toLocaleTimeString('es-PE', { hour: '2-digit', minute: '2-digit' })}</span>
            </div>
          </div>
        </div>

        <div class="ticketera-separador" style="${this.estilosSeparador()}"></div>

        <!-- Información del Proveedor -->
        <div class="ticketera-seccion" style="${this.estilosSeccion()}">
          <div class="ticketera-titulo" style="${this.estilosTitulo()}">INFORMACIÓN DEL PROVEEDOR</div>
          
          <div class="ticketera-proveedor-info">
            <div>
              <span class="ticketera-label" style="${this.estilosLabel()}">RAZÓN SOCIAL:</span>
              <span class="ticketera-valor" style="${this.estilosValor()}">${d.proveedorNombre}</span>
            </div>
            
            ${d.proveedorDocumento ? `
            <div class="ticketera-linea" style="${this.estilosLinea()}">
              <span class="ticketera-label" style="${this.estilosLabel()}">RUC/DNI:</span>
              <span class="ticketera-valor" style="${this.estilosValor()}">${d.proveedorDocumento}</span>
            </div>
            ` : ''}
            
            <div class="ticketera-linea" style="${this.estilosLinea()}">
              <span class="ticketera-label" style="${this.estilosLabel()}">TIPO GASTO:</span>
              <span class="ticketera-valor" style="${this.estilosValor()}">${d.tipoGasto}</span>
            </div>
            <div class="ticketera-linea" style="${this.estilosLinea()}">
              <span class="ticketera-label" style="${this.estilosLabel()}">CATEGORÍA:</span>
              <span class="ticketera-valor" style="${this.estilosValor()}">${d.categoria}</span>
            </div>
            <div class="ticketera-linea" style="${this.estilosLinea()}">
              <span class="ticketera-label" style="${this.estilosLabel()}">MÉTODO PAGO:</span>
              <span class="ticketera-valor" style="${this.estilosValor()}">${d.metodoPago}</span>
            </div>
          </div>
        </div>

        <div class="ticketera-separador" style="${this.estilosSeparador()}"></div>

        <!-- Detalles del Egreso -->
        ${d.detalles && d.detalles.length > 0 ? `
        <div class="ticketera-seccion" style="${this.estilosSeccion()}">
          <div class="ticketera-titulo" style="${this.estilosTitulo()}">DETALLE DEL EGRESO</div>
          
          ${d.detalles.map((detalle: any, index: number) => `
            <div class="ticketera-detalle" style="${this.estilosDetalle()}">
              <div class="ticketera-concepto-titulo" style="${this.estilosConceptoTitulo()}">
                ${detalle.concepto}
              </div>
              <div class="ticketera-detalle-info">
                <div class="ticketera-linea" style="${this.estilosLinea()}">
                  <span class="ticketera-label">Cantidad:</span>
                  <span class="ticketera-valor font-semibold">${detalle.cantidad}</span>
                </div>
                <div class="ticketera-linea" style="${this.estilosLinea()}">
                  <span class="ticketera-label">Precio Unit.:</span>
                  <span class="ticketera-valor font-semibold">${getSimboloMoneda(d.moneda)} ${formatearNumero(detalle.precio)}</span>
                </div>
                <div class="ticketera-subtotal" style="${this.estilosSubtotal()}">
                  <span class="ticketera-label">Subtotal:</span>
                  <span class="ticketera-valor font-bold">${getSimboloMoneda(d.moneda)} ${formatearNumero(detalle.total)}</span>
                </div>
              </div>
            </div>
          `).join('')}
        </div>

        <div class="ticketera-separador" style="${this.estilosSeparador()}"></div>
        ` : ''}

        <!-- Totales -->
        <div class="ticketera-seccion" style="${this.estilosSeccion()}">
          ${d.aplicaIGV ? `
          <div class="ticketera-totales-igv">
            <div class="ticketera-linea" style="${this.estilosLinea()}">
              <span class="ticketera-label font-semibold">Base Imponible:</span>
              <span class="ticketera-valor">${getSimboloMoneda(d.moneda)} ${formatearNumero(d.baseImponible)}</span>
            </div>
            <div class="ticketera-linea" style="${this.estilosLinea()}">
              <span class="ticketera-label font-semibold">I.G.V. (18%):</span>
              <span class="ticketera-valor">${getSimboloMoneda(d.moneda)} ${formatearNumero(d.igv)}</span>
            </div>
          </div>
          ` : ''}
          
          <div class="ticketera-total-egreso" style="${this.estilosTotalEgreso()}">
            <span class="ticketera-label font-bold">TOTAL EGRESO:</span>
            <span class="ticketera-valor font-bold">${getSimboloMoneda(d.moneda)} ${formatearNumero(d.total)}</span>
          </div>
          
          ${d.moneda !== 'PEN' && d.totalSoles ? `
          <div class="ticketera-equivalente" style="${this.estilosEquivalente()}">
            <span class="ticketera-label font-semibold">Equivalente en Soles:</span>
            <span class="ticketera-valor font-semibold">S/ ${formatearNumero(d.totalSoles)}</span>
          </div>
          ` : ''}
        </div>

        <!-- Información Adicional -->
        ${d.descripcion || d.ordenCompra ? `
        <div class="ticketera-seccion" style="${this.estilosSeccion()}">
          <div class="ticketera-titulo" style="${this.estilosTitulo()}">INFORMACIÓN ADICIONAL</div>
          
          ${d.descripcion ? `
          <div class="ticketera-descripcion">
            <div class="ticketera-label font-semibold">DESCRIPCIÓN:</div>
            <div class="ticketera-valor">${d.descripcion}</div>
          </div>
          ` : ''}
          
          ${d.ordenCompra ? `
          <div class="ticketera-linea" style="${this.estilosLinea()}">
            <span class="ticketera-label">ORDEN COMPRA:</span>
            <span class="ticketera-valor">${d.ordenCompra}</span>
          </div>
          ` : ''}
        </div>

        <div class="ticketera-separador" style="${this.estilosSeparador()}"></div>
        ` : ''}

        <!-- Código QR -->
        ${config.incluirQR ? `
        <div class="ticketera-seccion" style="${this.estilosSeccion()}">
          <div class="ticketera-titulo" style="${this.estilosTitulo()}">CÓDIGO QR</div>
          <div class="ticketera-qr-container">
            <div class="ticketera-qr-placeholder" id="ticketera-qr-${d.serie}-${d.numero}">
              <!-- QR se generará dinámicamente -->
            </div>
            <p class="ticketera-qr-text" style="${this.estilosQRTexto()}">
              Escanee para verificar autenticidad
            </p>
          </div>
        </div>

        <div class="ticketera-separador" style="${this.estilosSeparador()}"></div>
        ` : ''}

        <!-- Pie de página -->
        <div class="ticketera-pie" style="${this.estilosPie()}">
          <p class="ticketera-mensaje" style="${this.estilosMensaje()}">
            ¡Que el Señor de los Milagros bendiga este gasto!
          </p>
          <p class="ticketera-leyenda" style="${this.estilosLeyenda()}">
            Comprobante de egreso registrado
          </p>
          <p class="ticketera-leyenda" style="${this.estilosLeyenda()}">
            Conserve este documento
          </p>
          <p class="ticketera-leyenda" style="${this.estilosLeyenda()}">
            ${config.textoPie}
          </p>
        </div>
      </div>
    `
  }

  // ============================
  // SIMULACIÓN PARA CALCULAR ALTURA
  // ============================
  private async calcularAlturaTotal(): Promise<number> {
    const d = this.diseño.datos
    const config = this.diseño.configuracion
    const tipo = this.diseño.tipo
    
    let ySimulado = config.margen
    const lineHeight = config.tamanioFuente * 0.35
    const separadorHeight = 4
    const maxWidth = config.ancho - (config.margen * 2)
    
    // Función para estimar líneas de texto
    const estimarLineas = (texto: string, tamanioFuente: number = config.tamanioFuente): number => {
      if (!texto) return 0
      
      // Estimación simple: 1 línea por cada ~45 caracteres en Courier 8pt
      const charsPerLine = tamanioFuente === 8 ? 45 : 
                          tamanioFuente === 9 ? 40 : 
                          tamanioFuente === 10 ? 35 : 45
      
      const lineas = Math.ceil(texto.length / charsPerLine)
      return Math.max(1, lineas)
    }

    // Función simulada para agregar texto
    const simularTexto = (texto: string, tamanio: number = config.tamanioFuente, lineasEspecificas?: number) => {
      const lineas = lineasEspecificas || estimarLineas(texto, tamanio)
      ySimulado += lineas * lineHeight
    }

    // Función simulada para agregar separador
    const simularSeparador = (punteado = false, espacioExtra = 0) => {
      ySimulado += separadorHeight + espacioExtra
    }

    // ====================================
    // ENCABEZADO
    // ====================================
    simularTexto(d.empresa, config.tamanioFuente + 1, 1)
    
    if (tipo === 'ingreso') {
      simularTexto(d.ruc, config.tamanioFuente, 1)
      simularTexto(d.direccion, config.tamanioFuente, 1)
      simularTexto(d.telefono, config.tamanioFuente, 1)
    } else {
      simularTexto('ASOCIACIÓN HSMAPQ', config.tamanioFuente, 1)
      simularTexto('RUC: -----------', config.tamanioFuente, 1)
      simularTexto('C. Sucre 113A - Cercado - Arequipa', config.tamanioFuente, 1)
    }
    
    simularSeparador()

    // ====================================
    // INFORMACIÓN DEL DOCUMENTO
    // ====================================
    simularTexto(d.tipoDocumento, config.tamanioFuente + 1, 1)
    
    if (tipo === 'ingreso') {
      simularTexto(`SERIE: ${d.serie} - FECHA: ${d.fechaFormateada}`, config.tamanioFuente, 1)
      simularTexto(d.numero, config.tamanioFuente + 1, 1)
    } else {
      simularTexto(`SERIE-NÚMERO: ${d.serie}-${d.numero}`, config.tamanioFuente, 1)
      simularTexto(`FECHA: ${d.fechaFormateada}`, config.tamanioFuente, 1)
      simularTexto(`HORA: ${new Date().toLocaleTimeString('es-PE', { hour: '2-digit', minute: '2-digit' })}`, config.tamanioFuente, 1)
    }
    
    simularSeparador()

    // ====================================
    // INFORMACIÓN ESPECÍFICA POR TIPO
    // ====================================
    if (tipo === 'ingreso') {
      // CLIENTE
      if (d.cliente?.nombre) {
        simularTexto('INFORMACIÓN DEL CLIENTE', config.tamanioFuente, 1)
        simularTexto(`NOMBRE: ${d.cliente.nombre}`, config.tamanioFuente, 1)
        if (d.cliente.dni) {
          simularTexto(`DOCUMENTO: ${d.cliente.dni}`, config.tamanioFuente, 1)
        }
        simularSeparador(true, 2) // Punteado con espacio extra
      }

      // HERMANOS
      if (d.hermanos && d.hermanos.length > 0) {
        simularTexto('DETALLE POR HERMANO', config.tamanioFuente, 1)
        ySimulado += 2 // Espacio adicional
        
        d.hermanos.forEach((hermano: any) => {
          simularTexto(`HERMANO X:    ${hermano.numero_documento}`, config.tamanioFuente, 1)
          simularTexto(`${hermano.nombres} ${hermano.apellidos || ''}`, config.tamanioFuente, 1)
          simularTexto(`DNI: ${hermano.numero_documento}`, config.tamanioFuente, 1)
          if (hermano.cuadrilla_nombre) {
            simularTexto(`Cuadrilla: ${hermano.cuadrilla_nombre}`, config.tamanioFuente, 1)
          }
          
          ySimulado += 2 // Espacio antes de conceptos
          
          if (hermano.conceptos && hermano.conceptos.length > 0) {
            hermano.conceptos.forEach((concepto: any) => {
              simularTexto(`Concepto:    ${concepto.nombre}`, config.tamanioFuente, 1)
              simularTexto(`Cantidad:    ${concepto.cantidad}`, config.tamanioFuente, 1)
              simularTexto(`P. Unitario:    ${getSimboloMoneda(d.moneda)} ${formatearNumero(concepto.precio_unitario)}`, config.tamanioFuente, 1)
              simularTexto(`Subtotal:    ${getSimboloMoneda(d.moneda)} ${formatearNumero(concepto.total)}`, config.tamanioFuente, 1)
              
              if (concepto.observacion) {
                ySimulado += 1 // Espacio para observación
                simularTexto(`*${concepto.observacion}*`, config.tamanioFuente - 1, 1)
              }
              ySimulado += 2 // Espacio entre conceptos
            })
          }
          
          simularSeparador(true, 2) // Punteado con espacio extra
        })
      }
    } else {
      // PROVEEDOR
      simularTexto('INFORMACIÓN DEL PROVEEDOR', config.tamanioFuente, 1)
      simularTexto(`RAZÓN SOCIAL: ${d.proveedorNombre}`, config.tamanioFuente, 1)
      
      if (d.proveedorDocumento) {
        simularTexto(`RUC/DNI: ${d.proveedorDocumento}`, config.tamanioFuente, 1)
      }
      
      simularTexto(`TIPO GASTO: ${d.tipoGasto}`, config.tamanioFuente, 1)
      simularTexto(`CATEGORÍA: ${d.categoria}`, config.tamanioFuente, 1)
      simularTexto(`MÉTODO PAGO: ${d.metodoPago}`, config.tamanioFuente, 1)
      
      simularSeparador()

      // DETALLES DEL EGRESO
      if (d.detalles && d.detalles.length > 0) {
        simularTexto('DETALLE DEL EGRESO', config.tamanioFuente, 1)
        
        d.detalles.forEach((detalle: any) => {
          simularTexto(detalle.concepto, config.tamanioFuente, 1)
          simularTexto(`  Cantidad: ${detalle.cantidad}`, config.tamanioFuente, 1)
          simularTexto(`  Precio Unit.: ${getSimboloMoneda(d.moneda)}${formatearNumero(detalle.precio)}`, config.tamanioFuente, 1)
          simularTexto(`  Subtotal: ${getSimboloMoneda(d.moneda)}${formatearNumero(detalle.total)}`, config.tamanioFuente, 1)
        })
        
        simularSeparador()
      }
    }

    // ====================================
    // TOTALES
    // ====================================
    if (tipo === 'ingreso') {
      simularTexto('RESUMEN DE TOTALES', config.tamanioFuente, 1)
      ySimulado += 2
      
      // Total por hermano
      if (d.hermanos && d.hermanos.length > 0) {
        d.hermanos.forEach(() => {
          simularTexto(`Hno. X: XXXXXXXXX - XXXX: XX.XX`, config.tamanioFuente, 1)
        })
        
        simularSeparador(true, 2)
        ySimulado += 2
      }
      
      simularTexto(`SUBTOTAL (S/:    ${getSimboloMoneda(d.moneda)} ${formatearNumero(d.subtotal)}`, config.tamanioFuente, 1)
      
      if (d.aplicaIGV) {
        simularTexto(`Base Imponible (S/:    ${getSimboloMoneda(d.moneda)} ${formatearNumero(d.baseImponible)}`, config.tamanioFuente, 1)
        simularTexto(`IGV 18% (S/:    ${getSimboloMoneda(d.moneda)} ${formatearNumero(d.igv)}`, config.tamanioFuente, 1)
      }
      
      simularTexto(`TOTAL (S/:   ${getSimboloMoneda(d.moneda)} ${formatearNumero(d.totalGeneral)}`, config.tamanioFuente + 1, 1)
      
      if (!d.aplicaIGV) {
        simularTexto('(Operación sin IGV - Ley 31556)', config.tamanioFuente - 1, 1)
      }
    } else {
      // Totales egreso
      if (d.aplicaIGV) {
        simularTexto(`Base Imponible: ${getSimboloMoneda(d.moneda)}${formatearNumero(d.baseImponible)}`, config.tamanioFuente, 1)
        simularTexto(`I.G.V. (18%): ${getSimboloMoneda(d.moneda)}${formatearNumero(d.igv)}`, config.tamanioFuente, 1)
      }
      
      simularTexto(`TOTAL EGRESO: ${getSimboloMoneda(d.moneda)}${formatearNumero(d.total)}`, config.tamanioFuente + 1, 1)
      
      if (d.moneda !== 'PEN' && d.totalSoles) {
        simularTexto(`Equivalente en Soles: S/ ${formatearNumero(d.totalSoles)}`, config.tamanioFuente, 1)
      }
    }
    
    simularSeparador()

    // ====================================
    // INFORMACIÓN DE PAGO/MONEDA
    // ====================================
    if (tipo === 'ingreso') {
      simularTexto('INFORMACIÓN DE PAGO', config.tamanioFuente, 1)
      ySimulado += 2
      
      simularTexto(`FORMA DE PAGO:    MONEDA: ${d.moneda === 'PEN' ? 'SOLES' : d.moneda}`, config.tamanioFuente, 1)
      simularTexto(d.metodoPago, config.tamanioFuente, 1)
    }

    // ====================================
    // INFORMACIÓN ADICIONAL (Egreso)
    // ====================================
    if (tipo === 'egreso' && (d.descripcion || d.ordenCompra)) {
      simularTexto('INFORMACIÓN ADICIONAL', config.tamanioFuente, 1)
      
      if (d.descripcion) {
        // Descripción puede ser larga, estimar más líneas
        const lineasDesc = estimarLineas(`DESCRIPCIÓN: ${d.descripcion}`, config.tamanioFuente)
        simularTexto(`DESCRIPCIÓN: ${d.descripcion}`, config.tamanioFuente, lineasDesc)
      }
      
      if (d.ordenCompra) {
        simularTexto(`ORDEN COMPRA: ${d.ordenCompra}`, config.tamanioFuente, 1)
      }
      
      simularSeparador()
    }

    // ====================================
    // QR (si está habilitado)
    // ====================================
    if (config.incluirQR && d.serie && d.numero) {
      ySimulado += 5 // Espacio antes del QR
      ySimulado += 20 // Tamaño del QR (20mm)
      ySimulado += 2 // Espacio después del QR
      simularTexto('Escanee para verificar', config.tamanioFuente - 1, 1)
      simularSeparador()
    }

    // ====================================
    // PIE DE PÁGINA
    // ====================================
    ySimulado += 2
    
    if (tipo === 'ingreso') {
      simularTexto('¡Gracias por su compra!', config.tamanioFuente, 1)
    } else {
      simularTexto('¡Que el Señor de los Milagros bendiga este gasto!', config.tamanioFuente, 1)
    }
    
    simularTexto(
      tipo === 'ingreso' 
        ? 'Representación impresa del comprobante' 
        : 'Comprobante de egreso registrado', 
      config.tamanioFuente - 1, 
      1
    )
    
    simularTexto('Conserve este documento', config.tamanioFuente - 1, 1)
    simularTexto(config.textoPie, config.tamanioFuente - 1, 1)
    
    if (tipo === 'egreso') {
      simularTexto(`${new Date().toLocaleDateString('es-ES')} ${new Date().toLocaleTimeString()}`, config.tamanioFuente - 1, 1)
    }

    // Agregar margen inferior y un pequeño buffer de seguridad
    return ySimulado + config.margen + 5
  }

  // ============================
  // GENERAR PDF (UNIFICADO CON ALTURA CORRECTA)
  // ============================
  async generarPDF(): Promise<jsPDF> {
    if (this.diseño.tipo === 'ingreso') {
      return await this.generarPDFUnificado('ingreso')
    } else {
      return await this.generarPDFUnificado('egreso')
    }
  }

  private async generarPDFUnificado(tipo: 'ingreso' | 'egreso'): Promise<jsPDF> {
    const d = this.diseño.datos
    const config = this.diseño.configuracion
    
    // Calcular altura exacta mediante simulación
    const alturaNecesaria = await this.calcularAlturaTotal()
    const alturaPDF = Math.max(80, Math.ceil(alturaNecesaria))

    // Crear PDF con altura correcta
    const doc = new jsPDF({
      orientation: 'portrait',
      unit: 'mm',
      format: [config.ancho, alturaPDF]
    })

    // Usar la misma fuente que HTML (Courier)
    doc.setFont(config.fuente, 'normal')
    doc.setFontSize(config.tamanioFuente)
    
    let y = config.margen
    const maxWidth = config.ancho - (config.margen * 2)
    const lineHeight = config.tamanioFuente * 0.35
    const separadorHeight = 4

    // Función auxiliar unificada para agregar texto
    const agregarTexto = (
      texto: string, 
      alinear: 'left' | 'center' | 'right' = 'left', 
      negrita = false, 
      tamanio = config.tamanioFuente,
      color = '#000000'
    ) => {
      if (negrita) {
        doc.setFont(undefined, 'bold')
      }
      
      if (color !== '#000000') {
        doc.setTextColor(color)
      }
      
      doc.setFontSize(tamanio)
      
      const lineas = doc.splitTextToSize(texto, maxWidth)
      lineas.forEach((linea: string) => {
        let x = config.margen
        if (alinear === 'center') {
          const textoWidth = doc.getStringUnitWidth(linea) * tamanio / doc.internal.scaleFactor
          x = (config.ancho - textoWidth) / 2
        } else if (alinear === 'right') {
          const textoWidth = doc.getStringUnitWidth(linea) * tamanio / doc.internal.scaleFactor
          x = config.ancho - textoWidth - config.margen
        }
        
        doc.text(linea, x, y)
        y += lineas.length > 1 ? lineHeight - 1 : lineHeight
      })
      
      // Restaurar valores por defecto
      if (negrita) {
        doc.setFont(undefined, 'normal')
      }
      if (color !== '#000000') {
        doc.setTextColor(0, 0, 0)
      }
      doc.setFontSize(config.tamanioFuente)
    }

    const agregarSeparador = (punteado = false, espacioExtra = 0) => {
      doc.setLineWidth(0.1)
      if (punteado) {
        doc.setLineDashPattern([1, 1], 0)
      }
      doc.line(config.margen, y, config.ancho - config.margen, y)
      if (punteado) {
        doc.setLineDashPattern([], 0)
      }
      y += separadorHeight + espacioExtra
    }

    // ====================================
    // ENCABEZADO (Unificado)
    // ====================================
    agregarTexto(d.empresa, 'center', true, config.tamanioFuente + 1)
    
    if (tipo === 'ingreso') {
      agregarTexto(d.ruc, 'center')
      agregarTexto(d.direccion, 'center')
      agregarTexto(d.telefono, 'center')
    } else {
      agregarTexto('ASOCIACIÓN HSMAPQ', 'center')
      agregarTexto('RUC: -----------', 'center')
      agregarTexto('C. Sucre 113A - Cercado - Arequipa', 'center')
    }
    
    agregarSeparador()

    // ====================================
    // INFORMACIÓN DEL DOCUMENTO
    // ====================================
    agregarTexto(d.tipoDocumento, 'center', true, config.tamanioFuente + 1)
    
    if (tipo === 'ingreso') {
      agregarTexto(`SERIE: ${d.serie} - FECHA: ${d.fechaFormateada}`, 'center')
      agregarTexto(d.numero, 'center', true, config.tamanioFuente + 1)
    } else {
      agregarTexto(`SERIE-NÚMERO: ${d.serie}-${d.numero}`)
      agregarTexto(`FECHA: ${d.fechaFormateada}`)
      agregarTexto(`HORA: ${new Date().toLocaleTimeString('es-PE', { hour: '2-digit', minute: '2-digit' })}`)
    }
    
    agregarSeparador()

    // ====================================
    // INFORMACIÓN ESPECÍFICA POR TIPO
    // ====================================
    if (tipo === 'ingreso') {
      // CLIENTE
      if (d.cliente?.nombre) {
        agregarTexto('INFORMACIÓN DEL CLIENTE', 'center', true)
        agregarTexto(`NOMBRE: ${d.cliente.nombre}`)
        if (d.cliente.dni) {
          agregarTexto(`DOCUMENTO: ${d.cliente.dni}`)
        }
        agregarSeparador(true, 2) // Punteado con espacio extra
      }

      // HERMANOS
      if (d.hermanos && d.hermanos.length > 0) {
        agregarTexto('DETALLE POR HERMANO', 'center', true)
        y += 2 // Espacio adicional
        
        d.hermanos.forEach((hermano: any, index: number) => {
          agregarTexto(`HERMANO ${index + 1}:    ${hermano.numero_documento}`, 'left', true)
          agregarTexto(`${hermano.nombres} ${hermano.apellidos || ''}`)
          agregarTexto(`DNI: ${hermano.numero_documento}`)
          if (hermano.cuadrilla_nombre) {
            agregarTexto(`Cuadrilla: ${hermano.cuadrilla_nombre}`)
          }
          
          y += 2 // Espacio antes de conceptos
          
          if (hermano.conceptos && hermano.conceptos.length > 0) {
            hermano.conceptos.forEach((concepto: any, cIndex: number) => {
              if (cIndex > 0) y += 2 // Espacio entre conceptos
              
              agregarTexto(`Concepto:    ${concepto.nombre}`)
              agregarTexto(`Cantidad:    ${concepto.cantidad}`)
              agregarTexto(`P. Unitario:    ${getSimboloMoneda(d.moneda)} ${formatearNumero(concepto.precio_unitario)}`)
              agregarTexto(`Subtotal:    ${getSimboloMoneda(d.moneda)} ${formatearNumero(concepto.total)}`, 'left', true)
              
              if (concepto.observacion) {
                y += 1 // Espacio para observación
                agregarTexto(`*${concepto.observacion}*`, 'left', false, config.tamanioFuente - 1)
              }
            })
          }
          
          agregarSeparador(true, 2) // Punteado con espacio extra
        })
      }
    } else {
      // PROVEEDOR
      agregarTexto('INFORMACIÓN DEL PROVEEDOR', 'center', true)
      agregarTexto(`RAZÓN SOCIAL: ${d.proveedorNombre}`)
      
      if (d.proveedorDocumento) {
        agregarTexto(`RUC/DNI: ${d.proveedorDocumento}`)
      }
      
      agregarTexto(`TIPO GASTO: ${d.tipoGasto}`)
      agregarTexto(`CATEGORÍA: ${d.categoria}`)
      agregarTexto(`MÉTODO PAGO: ${d.metodoPago}`)
      
      agregarSeparador()

      // DETALLES DEL EGRESO
      if (d.detalles && d.detalles.length > 0) {
        agregarTexto('DETALLE DEL EGRESO', 'center', true)
        
        d.detalles.forEach((detalle: any) => {
          agregarTexto(detalle.concepto, 'left', true)
          agregarTexto(`  Cantidad: ${detalle.cantidad}`)
          agregarTexto(`  Precio Unit.: ${getSimboloMoneda(d.moneda)}${formatearNumero(detalle.precio)}`)
          agregarTexto(`  Subtotal: ${getSimboloMoneda(d.moneda)}${formatearNumero(detalle.total)}`, 'right', true)
        })
        
        agregarSeparador()
      }
    }

    // ====================================
    // TOTALES (Unificado)
    // ====================================
    if (tipo === 'ingreso') {
      agregarTexto('RESUMEN DE TOTALES', 'center', true)
      y += 2
      
      // Total por hermano
      if (d.hermanos && d.hermanos.length > 0) {
        d.hermanos.forEach((hermano: any, index: number) => {
          const totalHermano = hermano.total || (hermano.conceptos ? 
            hermano.conceptos.reduce((sum: number, c: any) => sum + safeNumber(c.total), 0) : 0)
          
          const nombreCorto = hermano.nombres.split(' ')[0] || hermano.nombres
          const hermanoTexto = `Hno. ${index + 1}: ${hermano.numero_documento} - ${nombreCorto}`
          const totalTexto = `${getSimboloMoneda(d.moneda)} ${formatearNumero(totalHermano)}`
          
          agregarTexto(`${hermanoTexto}    ${totalTexto}`)
        })
        
        agregarSeparador(true, 2)
        y += 2
      }
      
      // Subtotal
      agregarTexto(`SUBTOTAL (S/:    ${getSimboloMoneda(d.moneda)} ${formatearNumero(d.subtotal)}`)
      
      // Base imponible y IGV
      if (d.aplicaIGV) {
        agregarTexto(`Base Imponible (S/:    ${getSimboloMoneda(d.moneda)} ${formatearNumero(d.baseImponible)}`)
        agregarTexto(`IGV 18% (S/:    ${getSimboloMoneda(d.moneda)} ${formatearNumero(d.igv)}`)
      }
      
      // TOTAL
      agregarTexto(`TOTAL (S/:   ${getSimboloMoneda(d.moneda)} ${formatearNumero(d.totalGeneral)}`, 'left', true, config.tamanioFuente + 1)
      
      if (!d.aplicaIGV) {
        agregarTexto('(Operación sin IGV - Ley 31556)', 'center', false, config.tamanioFuente - 1)
      }
    } else {
      // Totales egreso
      if (d.aplicaIGV) {
        agregarTexto(`Base Imponible: ${getSimboloMoneda(d.moneda)}${formatearNumero(d.baseImponible)}`, 'right')
        agregarTexto(`I.G.V. (18%): ${getSimboloMoneda(d.moneda)}${formatearNumero(d.igv)}`, 'right')
      }
      
      agregarTexto(`TOTAL EGRESO: ${getSimboloMoneda(d.moneda)}${formatearNumero(d.total)}`, 'right', true, config.tamanioFuente + 1)
      
      if (d.moneda !== 'PEN' && d.totalSoles) {
        agregarTexto(`Equivalente en Soles: S/ ${formatearNumero(d.totalSoles)}`, 'right', true)
      }
    }
    
    agregarSeparador()

    // ====================================
    // INFORMACIÓN DE PAGO/MONEDA
    // ====================================
    if (tipo === 'ingreso') {
      agregarTexto('INFORMACIÓN DE PAGO', 'center', true)
      y += 2
      
      const pagoLinea = `FORMA DE PAGO:    MONEDA: ${d.moneda === 'PEN' ? 'SOLES' : d.moneda}`
      agregarTexto(pagoLinea)
      agregarTexto(d.metodoPago, 'center', true)
    }

    // ====================================
    // INFORMACIÓN ADICIONAL (Egreso)
    // ====================================
    if (tipo === 'egreso' && (d.descripcion || d.ordenCompra)) {
      agregarTexto('INFORMACIÓN ADICIONAL', 'center', true)
      
      if (d.descripcion) {
        agregarTexto(`DESCRIPCIÓN: ${d.descripcion}`)
      }
      
      if (d.ordenCompra) {
        agregarTexto(`ORDEN COMPRA: ${d.ordenCompra}`)
      }
      
      agregarSeparador()
    }

    // ====================================
    // QR (opcional)
    // ====================================
    if (config.incluirQR && d.serie && d.numero) {
      y += 5 // Espacio antes del QR
      
      try {
        const qrData = {
          tipo: tipo.toUpperCase(),
          documento: `${d.serie}-${d.numero}`,
          ...(tipo === 'ingreso' 
            ? { cliente: d.cliente?.nombre || 'Cliente general', total: d.totalGeneral }
            : { proveedor: d.proveedorNombre.substring(0, 20), total: d.total }
          ),
          fecha: d.fechaFormateada,
          moneda: d.moneda
        }
        
        const qrDataURL = await QRCode.toDataURL(JSON.stringify(qrData), {
          width: 100,
          height: 100,
          margin: 1,
          color: {
            dark: '#000000',
            light: '#FFFFFF'
          }
        })
        
        const qrSize = 20
        const qrX = (config.ancho - qrSize) / 2
        doc.addImage(qrDataURL, 'PNG', qrX, y, qrSize, qrSize)
        y += qrSize + 2 // QR + espacio después
        
        agregarTexto('Escanee para verificar', 'center', false, config.tamanioFuente - 1)
      } catch (error) {
        console.warn('Error generando QR:', error)
      }
      
      agregarSeparador()
    }

    // ====================================
    // PIE DE PÁGINA
    // ====================================
    y += 2
    
    if (tipo === 'ingreso') {
      agregarTexto('¡Gracias por su compra!', 'center')
    } else {
      agregarTexto('¡Que el Señor de los Milagros bendiga este gasto!', 'center')
    }
    
    agregarTexto(
      tipo === 'ingreso' 
        ? 'Representación impresa del comprobante' 
        : 'Comprobante de egreso registrado', 
      'center', 
      false, 
      config.tamanioFuente - 1
    )
    
    agregarTexto('Conserve este documento', 'center', false, config.tamanioFuente - 1)
    agregarTexto(config.textoPie, 'center', false, config.tamanioFuente - 1)
    
    if (tipo === 'egreso') {
      agregarTexto(`${new Date().toLocaleDateString('es-ES')} ${new Date().toLocaleTimeString()}`, 'center', false, config.tamanioFuente - 1)
    }

    return doc
  }

  // ============================
  // GENERAR TEXTO PARA TÉRMICA
  // ============================
  generarTextoTermica(): string {
    if (this.diseño.tipo === 'ingreso') {
      return this.generarTextoTermicaUnificado('ingreso')
    } else {
      return this.generarTextoTermicaUnificado('egreso')
    }
  }

  private generarTextoTermicaUnificado(tipo: 'ingreso' | 'egreso'): string {
    const d = this.diseño.datos
    const config = this.diseño.configuracion
    let texto = ''
    
    // Función auxiliar para centrar
    const centrarTexto = (texto: string, longitud: number = 40): string => {
      const espacios = Math.max(0, Math.floor((longitud - texto.length) / 2))
      return ' '.repeat(espacios) + texto
    }
    
    const alinearDerecha = (texto: string, longitud: number = 40): string => {
      const espacios = Math.max(0, longitud - texto.length)
      return ' '.repeat(espacios) + texto
    }
    
    // Encabezado
    texto += centrarTexto(d.empresa) + '\n'
    
    if (tipo === 'ingreso') {
      texto += centrarTexto(d.ruc) + '\n'
      texto += centrarTexto(d.direccion) + '\n'
      texto += centrarTexto(d.telefono) + '\n\n'
    } else {
      texto += centrarTexto('ASOCIACIÓN HSMAPQ') + '\n'
      texto += centrarTexto('RUC: -----------') + '\n'
      texto += centrarTexto('C. Sucre 113A - Cercado - Arequipa') + '\n\n'
    }
    
    texto += '-'.repeat(40) + '\n\n'
    
    // Tipo documento
    texto += centrarTexto(d.tipoDocumento) + '\n\n'
    
    if (tipo === 'ingreso') {
      texto += `SERIE: ${d.serie} - ${d.numero}\n`
      texto += `FECHA: ${d.fechaFormateada}\n\n`
    } else {
      texto += `SERIE-NÚMERO: ${d.serie}-${d.numero}\n`
      texto += `FECHA: ${d.fechaFormateada}\n`
      texto += `HORA: ${new Date().toLocaleTimeString('es-PE', { hour: '2-digit', minute: '2-digit' })}\n\n`
    }
    
    texto += '-'.repeat(40) + '\n\n'
    
    // Información específica
    if (tipo === 'ingreso') {
      // Cliente
      if (d.cliente?.nombre) {
        texto += centrarTexto('INFORMACIÓN DEL CLIENTE') + '\n\n'
        texto += `NOMBRE: ${d.cliente.nombre}\n`
        if (d.cliente.dni) {
          texto += `DOCUMENTO: ${d.cliente.dni}\n`
        }
        texto += '\n'
        texto += '-'.repeat(40) + '\n\n'
      }
      
      // Hermanos
      if (d.hermanos && d.hermanos.length > 0) {
        texto += centrarTexto('DETALLE POR HERMANO') + '\n\n'
        
        d.hermanos.forEach((hermano: any, index: number) => {
          texto += `HERMANO ${index + 1}: ${hermano.numero_documento}\n`
          texto += `Nombre: ${hermano.nombres} ${hermano.apellidos || ''}\n`
          if (hermano.cuadrilla_nombre) {
            texto += `Cuadrilla: ${hermano.cuadrilla_nombre}\n`
          }
          
          if (hermano.conceptos) {
            hermano.conceptos.forEach((concepto: any) => {
              texto += `${concepto.nombre}:\n`
              texto += `  Cantidad: ${concepto.cantidad} x ${getSimboloMoneda(d.moneda)}${formatearNumero(concepto.precio_unitario)}\n`
              texto += `  Subtotal: ${getSimboloMoneda(d.moneda)}${formatearNumero(concepto.total)}\n`
            })
          }
          
          const totalHermano = hermano.total || (hermano.conceptos ? 
            hermano.conceptos.reduce((sum: number, c: any) => sum + safeNumber(c.total), 0) : 0)
          texto += `Total Hermano: ${getSimboloMoneda(d.moneda)}${formatearNumero(totalHermano)}\n\n`
          
          texto += '-'.repeat(40) + '\n\n'
        })
      }
    } else {
      // Proveedor
      texto += centrarTexto('INFORMACIÓN DEL PROVEEDOR') + '\n\n'
      texto += `RAZÓN SOCIAL: ${d.proveedorNombre}\n`
      
      if (d.proveedorDocumento) {
        texto += `RUC/DNI: ${d.proveedorDocumento}\n`
      }
      
      texto += `TIPO GASTO: ${d.tipoGasto}\n`
      texto += `CATEGORÍA: ${d.categoria}\n`
      texto += `MÉTODO PAGO: ${d.metodoPago}\n\n`
      
      texto += '-'.repeat(40) + '\n\n'
      
      // Detalles
      if (d.detalles && d.detalles.length > 0) {
        texto += centrarTexto('DETALLE DEL EGRESO') + '\n\n'
        
        d.detalles.forEach((detalle: any) => {
          texto += `${detalle.concepto}\n`
          texto += `  Cantidad: ${detalle.cantidad}\n`
          texto += `  Precio Unit.: ${getSimboloMoneda(d.moneda)}${formatearNumero(detalle.precio)}\n`
          texto += `  Subtotal: ${getSimboloMoneda(d.moneda)}${formatearNumero(detalle.total)}\n\n`
        })
        
        texto += '-'.repeat(40) + '\n\n'
      }
    }
    
    // Totales
    if (tipo === 'ingreso') {
      texto += centrarTexto('RESUMEN DE TOTALES') + '\n\n'
      
      // Total por hermano
      if (d.hermanos && d.hermanos.length > 0) {
        d.hermanos.forEach((hermano: any, index: number) => {
          const totalHermano = hermano.total || (hermano.conceptos ? 
            hermano.conceptos.reduce((sum: number, c: any) => sum + safeNumber(c.total), 0) : 0)
          
          const nombreCorto = hermano.nombres.split(' ')[0] || hermano.nombres
          texto += `Hno. ${index + 1}: ${hermano.numero_documento} - ${nombreCorto}: ${getSimboloMoneda(d.moneda)}${formatearNumero(totalHermano)}\n`
        })
        texto += '\n'
      }
      
      texto += alinearDerecha(`SUBTOTAL (S/): S/ ${formatearNumero(d.subtotal)}`) + '\n'
      
      if (d.aplicaIGV) {
        texto += alinearDerecha(`Base Imponible (S/): S/ ${formatearNumero(d.baseImponible)}`) + '\n'
        texto += alinearDerecha(`IGV 18% (S/): S/ ${formatearNumero(d.igv)}`) + '\n'
      }
      
      texto += alinearDerecha(`TOTAL (S/): S/ ${formatearNumero(d.totalGeneral)}`) + '\n\n'
      
      if (!d.aplicaIGV) {
        texto += centrarTexto('(Operación sin IGV - Ley 31556)') + '\n\n'
      }
    } else {
      // Totales egreso
      if (d.aplicaIGV) {
        texto += alinearDerecha(`Base Imponible: ${getSimboloMoneda(d.moneda)}${formatearNumero(d.baseImponible)}`) + '\n'
        texto += alinearDerecha(`I.G.V. (18%): ${getSimboloMoneda(d.moneda)}${formatearNumero(d.igv)}`) + '\n'
      }
      
      texto += alinearDerecha(`TOTAL EGRESO: ${getSimboloMoneda(d.moneda)}${formatearNumero(d.total)}`) + '\n\n'
      
      if (d.moneda !== 'PEN' && d.totalSoles) {
        texto += alinearDerecha(`Equivalente en Soles: S/ ${formatearNumero(d.totalSoles)}`) + '\n\n'
      }
    }
    
    texto += '-'.repeat(40) + '\n\n'
    
    // Pago/Moneda
    if (tipo === 'ingreso') {
      texto += centrarTexto('INFORMACIÓN DE PAGO') + '\n\n'
      texto += `FORMA DE PAGO: ${d.metodoPago}\n`
      texto += `MONEDA: ${d.moneda === 'PEN' ? 'SOLES' : d.moneda}\n\n`
    }
    
    // Información adicional (egreso)
    if (tipo === 'egreso' && (d.descripcion || d.ordenCompra)) {
      texto += centrarTexto('INFORMACIÓN ADICIONAL') + '\n\n'
      
      if (d.descripcion) {
        texto += `DESCRIPCIÓN: ${d.descripcion}\n`
      }
      
      if (d.ordenCompra) {
        texto += `ORDEN COMPRA: ${d.ordenCompra}\n`
      }
      
      texto += '\n'
      texto += '-'.repeat(40) + '\n\n'
    }
    
    // QR
    if (config.incluirQR) {
      texto += centrarTexto('CÓDIGO QR') + '\n\n'
      texto += centrarTexto('Escanee para verificar autenticidad') + '\n\n'
      texto += '-'.repeat(40) + '\n\n'
    }
    
    // Pie
    texto += centrarTexto(tipo === 'ingreso' ? '¡Gracias por su compra!' : '¡Que el Señor de los Milagros bendiga este gasto!') + '\n'
    texto += centrarTexto(tipo === 'ingreso' ? 'Representación impresa del comprobante' : 'Comprobante de egreso registrado') + '\n'
    texto += centrarTexto('Conserve este documento') + '\n'
    texto += centrarTexto(config.textoPie) + '\n'
    
    if (tipo === 'egreso') {
      texto += centrarTexto(`${new Date().toLocaleDateString('es-ES')} ${new Date().toLocaleTimeString()}`) + '\n'
    }
    
    // Comandos ESC/POS (compatibles con impresoras térmicas)
    const comandos = [
      '\x1B\x40',           // Inicializar impresora
      '\x1B\x61\x01',       // Centrar texto
      texto,
      '\x0A\x0A\x0A',       // Avanzar 3 líneas
      '\x1D\x56\x41\x03',   // Cortar papel
    ].join('')
    
    return comandos
  }

  // ============================
  // ESTILOS UNIFICADOS PARA HTML
  // ============================
  private estilosContenedor(): string {
    const config = this.diseño.configuracion
    const anchoPx = config.ancho * 3.78 // Convertir mm a px aproximado
    
    return `
      font-family: ${config.fuenteHTML};
      font-size: ${config.tamanioFuenteHTML}px;
      line-height: ${config.lineHeight};
      width: ${anchoPx}px;
      min-height: 400px;
      padding: 15px;
      background: white;
      border: 1px dashed #ccc;
      margin: 0 auto;
      color: #000000;
    `
  }

  private estilosEncabezado(): string {
    return `
      text-align: center;
      border-bottom: 1px dashed #d1d5db;
      padding-bottom: 12px;
      margin-bottom: 12px;
    `
  }

  private estilosEmpresa(): string {
    const config = this.diseño.configuracion
    return `
      font-weight: bold;
      font-size: ${config.tamanioFuenteHTML + 3}px;
      text-transform: uppercase;
      margin-bottom: 4px;
      color: #000000;
    `
  }

  private estilosInfo(): string {
    const config = this.diseño.configuracion
    return `
      font-size: ${config.tamanioFuenteHTML}px;
      margin: 2px 0;
      color: #4b5563;
    `
  }

  private estilosSeparador(): string {
    return `
      border-top: 1px dashed #d1d5db;
      margin: 12px 0;
    `
  }

  private estilosSeccion(): string {
    return `
      border-bottom: 1px dashed #d1d5db;
      padding-bottom: 12px;
      margin-bottom: 12px;
    `
  }

  private estilosTitulo(): string {
    const config = this.diseño.configuracion
    return `
      font-weight: bold;
      text-align: center;
      text-transform: uppercase;
      margin-bottom: 8px;
      font-size: ${config.tamanioFuenteHTML}px;
      color: #000000;
    `
  }

  private estilosGrid(): string {
    return `
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 8px;
    `
  }

  private estilosLabel(): string {
    const config = this.diseño.configuracion
    return `
      font-weight: 600;
      color: #374151;
      font-size: ${config.tamanioFuenteHTML}px;
    `
  }

  private estilosValor(): string {
    const config = this.diseño.configuracion
    return `
      color: #111827;
      font-size: ${config.tamanioFuenteHTML}px;
    `
  }

  private estilosLinea(): string {
    return `
      display: flex;
      justify-content: space-between;
      margin-bottom: 4px;
    `
  }

  private estilosHermano(): string {
    return `
      margin-bottom: 12px;
      padding-bottom: 8px;
      border-bottom: 1px dotted #d1d5db;
    `
  }

  private estilosHermanoInfo(): string {
    return `
      margin-bottom: 8px;
    `
  }

  private estilosHermanoHeader(): string {
    const config = this.diseño.configuracion
    return `
      display: flex;
      justify-content: space-between;
      font-weight: 600;
      color: #1f2937;
      font-size: ${config.tamanioFuenteHTML}px;
      margin-bottom: 4px;
    `
  }

  private estilosHermanoDatos(): string {
    const config = this.diseño.configuracion
    return `
      font-size: ${config.tamanioFuenteHTML}px;
      color: #374151;
      margin-top: 4px;
    `
  }

  private estilosConceptos(): string {
    return `
      background-color: #f9fafb;
      padding: 8px;
      border-radius: 4px;
      margin-top: 8px;
    `
  }

  private estilosConcepto(): string {
    return `
      margin-bottom: 8px;
    `
  }

  private estilosObservacion(): string {
    const config = this.diseño.configuracion
    return `
      font-size: ${config.tamanioFuenteHTML - 1}px;
      color: #6b7280;
      font-style: italic;
      margin-top: 4px;
    `
  }

  private estilosTotalHermano(): string {
    return `
      display: flex;
      justify-content: space-between;
      align-items: center;
      border-bottom: 1px dotted #e5e7eb;
      padding-bottom: 4px;
      margin-bottom: 4px;
    `
  }

  private estilosTotalesGenerales(): string {
    return `
      margin-top: 12px;
      padding-top: 8px;
      border-top: 1px solid #d1d5db;
    `
  }

  private estilosSinIGV(): string {
    const config = this.diseño.configuracion
    return `
      text-align: center;
      font-size: ${config.tamanioFuenteHTML - 1}px;
      color: #6b7280;
      margin-top: 8px;
    `
  }

  private estilosDetalle(): string {
    return `
      margin-bottom: 12px;
      padding-bottom: 8px;
      border-bottom: 1px dotted #d1d5db;
    `
  }

  private estilosConceptoTitulo(): string {
    const config = this.diseño.configuracion
    return `
      font-weight: bold;
      color: #1f2937;
      margin-bottom: 4px;
      font-size: ${config.tamanioFuenteHTML}px;
    `
  }

  private estilosSubtotal(): string {
    return `
      display: flex;
      justify-content: space-between;
      font-size: 11px;
      font-weight: bold;
      color: #111827;
      margin-top: 4px;
      padding-top: 4px;
      border-top: 1px dotted #d1d5db;
    `
  }

  private estilosTotalEgreso(): string {
    return `
      display: flex;
      justify-content: space-between;
      font-weight: bold;
      font-size: 13px;
      margin-top: 8px;
      padding-top: 8px;
      border-top: 1px solid #d1d5db;
    `
  }

  private estilosEquivalente(): string {
    return `
      display: flex;
      justify-content: space-between;
      font-size: 11px;
      color: #2563eb;
      margin-top: 4px;
    `
  }

  private estilosQRTexto(): string {
    const config = this.diseño.configuracion
    return `
      font-size: ${config.tamanioFuenteHTML - 1}px;
      text-align: center;
      margin-top: 4px;
      color: #6b7280;
    `
  }

  private estilosPie(): string {
    return `
      text-align: center;
    `
  }

  private estilosMensaje(): string {
    const config = this.diseño.configuracion
    return `
      font-size: ${config.tamanioFuenteHTML}px;
      font-weight: 600;
      margin: 8px 0;
      color: #000000;
    `
  }

  private estilosLeyenda(): string {
    const config = this.diseño.configuracion
    return `
      font-size: ${config.tamanioFuenteHTML - 1}px;
      color: #6b7280;
      margin: 4px 0;
    `
  }

  private estilosFechaHora(): string {
    const config = this.diseño.configuracion
    return `
      font-size: ${config.tamanioFuenteHTML - 1}px;
      color: #6b7280;
      margin-top: 8px;
    `
  }
}

// ============================
// FUNCIÓN PRINCIPAL EXPORTADA
// ============================
export const useTicketeraEngine = () => {
  return {
    // Crear ticketera unificada
    crearTicketera: (tipo: 'ingreso' | 'egreso', datos: any, config?: any) => {
      return new TicketeraUnificada(tipo, datos, config)
    },
    
    // Métodos directos (para compatibilidad)
    generarTexto: (tipo: 'ingreso' | 'egreso', datos: any): string => {
      const ticketera = new TicketeraUnificada(tipo, datos)
      return ticketera.generarTextoTermica().replace(/\x1B\[\d+m/g, '').replace(/\x1B\[.*?m/g, '')
    },
    
    generarVistaPreviaHTML: (tipo: 'ingreso' | 'egreso', datos: any): string => {
      const ticketera = new TicketeraUnificada(tipo, datos)
      return ticketera.generarHTML()
    },
    
    generarPDF: async (tipo: 'ingreso' | 'egreso', datos: any, config?: any): Promise<jsPDF> => {
      const ticketera = new TicketeraUnificada(tipo, datos, config)
      return await ticketera.generarPDF()
    },
    
    descargarPDF: async (tipo: 'ingreso' | 'egreso', datos: any, nombreArchivo?: string, config?: any): Promise<void> => {
      const ticketera = new TicketeraUnificada(tipo, datos, config)
      const pdf = await ticketera.generarPDF()
      const nombre = nombreArchivo || `${tipo}-${datos.serie}-${datos.numero}.pdf`
      pdf.save(nombre)
    },
    
    abrirPDF: async (tipo: 'ingreso' | 'egreso', datos: any, config?: any): Promise<void> => {
      const ticketera = new TicketeraUnificada(tipo, datos, config)
      const pdf = await ticketera.generarPDF()
      const pdfBlob = pdf.output('blob')
      const pdfUrl = URL.createObjectURL(pdfBlob)
      window.open(pdfUrl, '_blank')
    },
    
    generarTextoTermica: (tipo: 'ingreso' | 'egreso', datos: any): string => {
      const ticketera = new TicketeraUnificada(tipo, datos)
      return ticketera.generarTextoTermica()
    },
    
    descargarTextoTermica: (tipo: 'ingreso' | 'egreso', datos: any, nombreArchivo?: string): void => {
      const ticketera = new TicketeraUnificada(tipo, datos)
      const texto = ticketera.generarTextoTermica()
      const nombre = nombreArchivo || `${tipo}-${datos.serie}-${datos.numero}.txt`
      
      const blob = new Blob([texto], { type: 'text/plain;charset=utf-8' })
      const url = URL.createObjectURL(blob)
      const link = document.createElement('a')
      link.href = url
      link.download = nombre
      document.body.appendChild(link)
      link.click()
      document.body.removeChild(link)
      URL.revokeObjectURL(url)
    },
    
    // Funciones de utilidad
    formatearNumero,
    formatearFecha,
    getSimboloMoneda,
    safeNumber,
    
    // Configuración por defecto (para referencia)
    configuracionPorDefecto: CONFIGURACION_POR_DEFECTO
  }
}