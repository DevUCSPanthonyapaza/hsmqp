// Tipos para el sistema de ingresos/ventas

// ============================================
// ENUMS Y CONSTANTES
// ============================================

export enum TipoCliente {
  NATURAL = 'NATURAL',
  JURIDICO = 'JURIDICO'
}

export enum TipoDocumento {
  FACTURA = '01',
  BOLETA = '03',
  NOTA_CREDITO = '07',
  NOTA_DEBITO = '08'
}

export enum TipoConcepto {
  CUOTA = 'CUOTA',
  SERVICIO = 'SERVICIO',
  PRODUCTO = 'PRODUCTO',
  ALQUILER = 'ALQUILER',
  OTRO = 'OTRO'
}

export enum EstadoPago {
  PENDIENTE = 'PENDIENTE',
  PAGADO = 'PAGADO',
  PARCIAL = 'PARCIAL',
  ANULADO = 'ANULADO'
}

export enum TipoPago {
  EFECTIVO = 'EFECTIVO',
  TARJETA = 'TARJETA',
  TRANSFERENCIA = 'TRANSFERENCIA',
  CHEQUE = 'CHEQUE',
  DEPOSITO = 'DEPOSITO'
}

// ============================================
// INTERFACES PRINCIPALES
// ============================================

export interface Cliente {
  id: string
  tipo_cliente: TipoCliente
  tipo_documento: string // DNI, RUC, CE, etc.
  numero_documento: string
  nombre_razon_social: string
  nombre_comercial?: string
  direccion?: string
  telefono?: string
  correo?: string
  id_beneficiado?: string // FK opcional al colegiado
  created_at?: Date
  updated_at?: Date
}

export interface Concepto {
  id: string
  codigo: string // Código contable/tributario
  nombre: string // Nombre descriptivo
  precio: number // Precio base por unidad
  afecta_igv: boolean // 1 = aplica IGV, 0 = exonerado
  tipo: TipoConcepto
  estado: boolean // 1 = activo, 0 = inactivo
  created_at: Date
  updated_at: Date
}

export interface Venta {
  idventa: string
  idcliente: string
  idlocal: string
  estadopago: EstadoPago
  exportacion: string
  txtSERIE: string
  txtNUMERO: string
  txtID_TIPO_DOCUMENTO: TipoDocumento
  txtID_MONEDA: string
  referencia?: string
  txtSUB_TOTAL: number
  exonerado: number
  txtIGV: number
  txtFECHA_DOCUMENTO: Date
  tipo_pago: TipoPago
  txtTOTAL: number
  inafecta: number
  guia?: string
  tipoguia?: string
  iddetraccion?: string
  detraccion?: string
  tipocambio?: number
  retencion?: number
  percepcion?: number
  gratuita?: string
  descuento?: number
  presupuesto?: string
  // Campos de notas de crédito / débito
  docmodifica_tipo?: string // tipo doc que se modifica (01,03)
  docmodifica?: string // serie+numero del documento original
  modifica_motivo?: string // catálogo 09 SUNAT
  modifica_motivod?: string // descripción del motivo
  estado: string
  hash_cpe?: string
  hash_cdr?: string
  mensaje?: string
  id_beneficiado?: string // colegiado beneficiado (si aplica)
  created_at?: Date
  updated_at?: Date
}

export interface DetalleVenta {
  id_detalle_venta: string
  idventa: string
  unidadmedida: string
  txtCANTIDAD_ARTICULO: number
  precio: number
  tipo: string
  igv: number
  subtotal: number
  descuento: number
  importe: number
  placa?: string
  nombreproducto: string
  codigoproducto: string
  observaciones?: string
  created_at?: Date
  updated_at?: Date
}

export interface CajaVentaPago {
  idcaja: string
  idventa: string
  fecha_pago: Date
  montosoles: number
  montodolares: number
  tipo_pago: TipoPago
  referencia?: string // número de operación, cheque, etc.
  observaciones?: string
}

// ============================================
// INTERFACES PARA REQUESTS
// ============================================

export interface CrearClienteRequest {
  tipo_cliente: TipoCliente
  tipo_documento: string
  numero_documento: string
  nombre_razon_social: string
  nombre_comercial?: string
  direccion?: string
  telefono?: string
  correo?: string
  id_beneficiado?: string
}

export interface ActualizarClienteRequest extends Partial<CrearClienteRequest> {
  id: string
}

export interface CrearConceptoRequest {
  codigo: string
  nombre: string
  precio: number
  afecta_igv: boolean
  tipo: TipoConcepto
  estado?: boolean
}

export interface ActualizarConceptoRequest extends Partial<CrearConceptoRequest> {
  id: string
}

export interface CrearVentaRequest {
  idcliente: string
  idlocal: string
  txtID_TIPO_DOCUMENTO: TipoDocumento
  txtSERIE: string
  txtNUMERO: string
  txtID_MONEDA: string
  txtFECHA_DOCUMENTO: string
  tipo_pago: TipoPago
  referencia?: string
  exportacion?: string
  estadopago?: EstadoPago
  exonerado?: number
  inafecta?: number
  descuento?: number
  retencion?: number
  percepcion?: number
  gratuita?: string
  tipocambio?: number
  guia?: string
  tipoguia?: string
  iddetraccion?: string
  detraccion?: string
  presupuesto?: string
  // Para notas de crédito/débito
  docmodifica_tipo?: string
  docmodifica?: string
  modifica_motivo?: string
  modifica_motivod?: string
  // Información del beneficiado
  id_beneficiado?: string
  tieneBeneficiario?: boolean
  // Datos del receptor para crear cliente si no existe
  receptor?: {
    tipo_cliente?: string
    tipo_documento?: string
    numero_documento?: string
    nombre_razon_social?: string
    nombre?: string
    direccion?: string
    telefono?: string
    correo?: string
    email?: string
    id_beneficiado?: string  // Agregando el campo que falta
  }
  // Detalles de la venta
  detalles: DetalleVentaRequest[]
  // Pagos
  pagos?: CrearPagoRequest[]
}

export interface DetalleVentaRequest {
  unidadmedida: string
  txtCANTIDAD_ARTICULO: number
  precio: number
  tipo: string
  descuento?: number
  placa?: string
  nombreproducto: string
  codigoproducto: string
  observaciones?: string
}

export interface CrearPagoRequest {
  fecha_pago: string
  montosoles: number
  montodolares: number
  tipo_pago: TipoPago
  referencia?: string
  observaciones?: string
}

// ============================================
// INTERFACES PARA RESPONSES
// ============================================

export interface ClienteResponse {
  success: boolean
  message: string
  data?: Cliente
}

export interface ClientesResponse {
  success: boolean
  message: string
  data?: Cliente[]
  total?: number
}

export interface ConceptoResponse {
  success: boolean
  message: string
  data?: Concepto
}

export interface ConceptosResponse {
  success: boolean
  message: string
  data?: Concepto[]
  total?: number
}

export interface VentaCompleta extends Venta {
  cliente: Cliente
  detalles: DetalleVenta[]
  pagos: CajaVentaPago[]
}

export interface VentaResponse {
  success: boolean
  message: string
  data?: VentaCompleta
}

export interface VentasResponse {
  success: boolean
  message: string
  data?: VentaCompleta[]
  total?: number
}

// ============================================
// INTERFACES PARA FILTROS Y BÚSQUEDAS
// ============================================

export interface FiltrosVenta {
  fechaInicio?: string
  fechaFin?: string
  idcliente?: string
  id_beneficiado?: string
  txtID_TIPO_DOCUMENTO?: TipoDocumento
  estadopago?: EstadoPago
  txtSERIE?: string
  txtNUMERO?: string
  page?: number
  limit?: number
}

export interface FiltrosCliente {
  tipo_cliente?: TipoCliente
  numero_documento?: string
  nombre_razon_social?: string
  id_beneficiado?: string
  page?: number
  limit?: number
}

export interface FiltrosConcepto {
  tipo?: TipoConcepto
  estado?: boolean
  nombre?: string
  codigo?: string
  page?: number
  limit?: number
}

// ============================================
// INTERFACES PARA REPORTES
// ============================================

export interface ResumenVentas {
  total_ventas: number
  total_facturas: number
  total_boletas: number
  total_notas_credito: number
  total_notas_debito: number
  total_neto: number
  total_igv: number
  total_exonerado: number
  total_inafecto: number
}

export interface VentasPorPeriodo {
  periodo: string
  cantidad: number
  total: number
}

export interface VentasPorConcepto {
  concepto: string
  cantidad: number
  total: number
}

// ============================================
// INTERFACES PARA CONFIGURACIÓN
// ============================================

export interface ConfiguracionSistema {
  id: string
  igv: number
  detraccion: string
  ruc: string
  nombre_comercial: string
  ubigeo: string
  direccion: string
  departamento: string
  provincia: string
  distrito: string
  codpais: string
  razon_social: string
  usuario: string
  clave: string
  tipo: string
  firma: string
  sunat: string
}

export interface Detraccion {
  id: string
  codigo: string
  porcentaje: number
}

export interface Sucursal {
  id: string
  idsunat: string
  idlocal: string
}