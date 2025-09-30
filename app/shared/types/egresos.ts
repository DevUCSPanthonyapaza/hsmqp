// Tipos para el sistema de egresos

// ============================================
// ENUMS Y CONSTANTES
// ============================================

export enum TipoDocumentoEgreso {
  PLANILLA_MOVILIDAD = '00',
  FACTURA = '01',
  RECIBO_HONORARIOS = '02',
  BOLETA = '03',
  TICKET_MAQUINA = '12',
  RECIBO_SERVICIOS = '14',
  BOLETO_VIAJE = '16'
}

export enum TipoConceptoEgreso {
  MOVILIDAD = 'MOVILIDAD',
  SERVICIOS_PUBLICOS = 'SERVICIOS_PUBLICOS',
  HONORARIOS = 'HONORARIOS',
  MATERIALES = 'MATERIALES',
  OTROS = 'OTROS'
}

export enum EstadoEgreso {
  PENDIENTE = 'PENDIENTE',
  PAGADO = 'PAGADO',
  PARCIAL = 'PARCIAL',
  ANULADO = 'ANULADO'
}

export enum MetodoPago {
  EFECTIVO = 'EFECTIVO',
  TRANSFERENCIA = 'TRANSFERENCIA',
  TARJETA = 'TARJETA',
  CHEQUE = 'CHEQUE',
  DEPOSITO = 'DEPOSITO'
}

export enum TipoMoneda {
  PEN = 'PEN',
  USD = 'USD',
  EUR = 'EUR'
}

// ============================================
// INTERFACES PRINCIPALES
// ============================================

export interface Proveedor {
  id: string
  tipo_documento: string // RUC, DNI, CE
  numero_documento: string
  razon_social: string
  nombre_comercial?: string
  direccion?: string
  telefono?: string
  correo?: string
  created_at?: Date
  updated_at?: Date
}

export interface ConceptoEgreso {
  id: string
  codigo: string
  descripcion: string
  tipo: TipoConceptoEgreso
  estado: boolean
  created_at?: Date
  updated_at?: Date
}

export interface Egreso {
  idegreso: string
  idproveedor: string
  tipo_documento: TipoDocumentoEgreso
  serie: string
  numero: string
  fecha: Date
  orden_compra?: string
  observaciones?: string
  subtotal: number
  igv: number
  total: number
  moneda: TipoMoneda
}

export interface DetalleEgreso {
  iddetalle: string
  idegreso: string
  descripcion: string
  cantidad: number
  precio: number
  igv: number
  subtotal: number
  total: number
  created_at?: Date
  updated_at?: Date
}

export interface PagoEgreso {
  idpago: string
  idegreso: string
  fecha: Date
  monto: number
  moneda: TipoMoneda
  metodo_pago: MetodoPago
  referencia?: string
  observaciones?: string
  created_at?: Date
  updated_at?: Date
}

// ============================================
// INTERFACES DE REQUESTS (CREAR/ACTUALIZAR)
// ============================================

export interface CrearProveedorRequest {
  tipo_documento: string
  numero_documento: string
  razon_social: string
  nombre_comercial?: string
  direccion?: string
  telefono?: string
  correo?: string
}

export interface ActualizarProveedorRequest extends Partial<CrearProveedorRequest> {
  id: string
}

export interface CrearConceptoEgresoRequest {
  codigo: string
  descripcion: string
  tipo: TipoConceptoEgreso
  estado?: boolean
}

export interface ActualizarConceptoEgresoRequest extends Partial<CrearConceptoEgresoRequest> {
  id: string
}

export interface CrearEgresoRequest {
  idproveedor: string
  tipo_documento: TipoDocumentoEgreso
  serie: string
  numero: string
  fecha: string
  orden_compra?: string
  observaciones?: string
  moneda: TipoMoneda
  // Detalles del egreso
  detalles: CrearDetalleEgresoRequest[]
  // Pagos opcionales
  pagos?: CrearPagoEgresoRequest[]
}

export interface CrearDetalleEgresoRequest {
  descripcion: string
  cantidad: number
  precio: number
}

export interface CrearPagoEgresoRequest {
  fecha: string
  monto: number
  moneda: TipoMoneda
  metodo_pago: MetodoPago
  referencia?: string
  observaciones?: string
}

export interface ActualizarEgresoRequest extends Partial<Omit<CrearEgresoRequest, 'detalles' | 'pagos'>> {
  idegreso: string
}

// ============================================
// INTERFACES DE RESPONSES
// ============================================

export interface ProveedorResponse {
  success: boolean
  message: string
  data?: Proveedor
}

export interface ProveedoresResponse {
  success: boolean
  message: string
  data?: Proveedor[]
  total?: number
}

export interface ConceptoEgresoResponse {
  success: boolean
  message: string
  data?: ConceptoEgreso
}

export interface ConceptosEgresoResponse {
  success: boolean
  message: string
  data?: ConceptoEgreso[]
  total?: number
}

export interface EgresoCompleto extends Egreso {
  proveedor: Proveedor
  detalles: DetalleEgreso[]
  pagos: PagoEgreso[]
  total_pagado: number
  saldo_pendiente: number
}

export interface EgresoResponse {
  success: boolean
  message: string
  data?: EgresoCompleto
}

export interface EgresosResponse {
  success: boolean
  message: string
  data?: EgresoCompleto[]
  total?: number
}

export interface PagoEgresoResponse {
  success: boolean
  message: string
  data?: PagoEgreso
}

export interface PagosEgresoResponse {
  success: boolean
  message: string
  data?: PagoEgreso[]
  total?: number
}

// ============================================
// INTERFACES DE FILTROS
// ============================================

export interface FiltrosProveedor {
  tipo_documento?: string
  numero_documento?: string
  razon_social?: string
  page?: number
  limit?: number
}

export interface FiltrosConceptoEgreso {
  tipo?: TipoConceptoEgreso
  estado?: boolean
  descripcion?: string
  codigo?: string
  page?: number
  limit?: number
}

export interface FiltrosEgreso {
  fechaInicio?: string
  fechaFin?: string
  idproveedor?: string
  tipo_documento?: TipoDocumentoEgreso
  serie?: string
  numero?: string
  moneda?: TipoMoneda
  page?: number
  limit?: number
}

export interface FiltrosPagoEgreso {
  fechaInicio?: string
  fechaFin?: string
  idegreso?: string
  metodo_pago?: MetodoPago
  moneda?: TipoMoneda
  page?: number
  limit?: number
}

// ============================================
// INTERFACES DE REPORTES Y ESTADÍSTICAS
// ============================================

export interface ResumenEgresos {
  total_egresos: number
  total_facturas: number
  total_boletas: number
  total_recibos_honorarios: number
  total_otros: number
  total_neto: number
  total_igv: number
  total_pagado: number
  total_pendiente: number
}

export interface EgresosPorPeriodo {
  periodo: string
  cantidad: number
  total: number
  pagado: number
  pendiente: number
}

export interface EgresosPorConcepto {
  concepto: string
  cantidad: number
  total: number
  pagado: number
  pendiente: number
}

export interface EgresosPorProveedor {
  proveedor: string
  cantidad: number
  total: number
  pagado: number
  pendiente: number
}

// ============================================
// INTERFACES DE PAGINACIÓN
// ============================================

export interface PaginacionEgreso {
  page: number
  limit: number
  total: number
  totalPages: number
}

export interface PaginacionProveedor {
  page: number
  limit: number
  total: number
  totalPages: number
}

export interface PaginacionConceptoEgreso {
  page: number
  limit: number
  total: number
  totalPages: number
}

// ============================================
// TIPOS DE DOCUMENTOS PREDEFINIDOS
// ============================================

export interface TipoDocumentoEgresoInfo {
  id: string
  descripcion: string
}

export const TIPOS_DOCUMENTO_EGRESO: TipoDocumentoEgresoInfo[] = [
  { id: '00', descripcion: 'Planilla de movilidad' },
  { id: '01', descripcion: 'Factura' },
  { id: '02', descripcion: 'Recibo por Honorarios' },
  { id: '03', descripcion: 'Boleta' },
  { id: '12', descripcion: 'Ticket de máquina' },
  { id: '14', descripcion: 'Recibos de servicios públicos' },
  { id: '16', descripcion: 'Boletos de viaje' }
]