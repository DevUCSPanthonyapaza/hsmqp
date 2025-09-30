// Tipos para el sistema de métodos de pago

// ============================================
// INTERFACES PRINCIPALES
// ============================================

export interface MetodoPago {
  id: string
  codigo: string // código interno (ej: 1, 2, 3...)
  nombre: string // nombre mostrado (ej: Pago Efectivo, Dep. Caja Arequipa)
  activo: boolean // 1 = activo, 0 = inactivo
  created_at?: Date
  updated_at?: Date
}

// ============================================
// INTERFACES DE REQUEST
// ============================================

export interface CrearMetodoPagoRequest {
  codigo: string
  nombre: string
  activo?: boolean
}

export interface ActualizarMetodoPagoRequest extends Partial<CrearMetodoPagoRequest> {
  id?: string
}

// ============================================
// INTERFACES DE RESPONSE
// ============================================

export interface MetodoPagoResponse {
  success: boolean
  message: string
  data?: MetodoPago
}

export interface MetodosPagoResponse {
  success: boolean
  message: string
  data?: MetodoPago[]
  total?: number
}

// ============================================
// INTERFACES DE FILTROS
// ============================================

export interface FiltrosMetodoPago {
  codigo?: string
  nombre?: string
  activo?: boolean
  page?: number
  limit?: number
}

// ============================================
// INTERFACES DE PAGINACIÓN
// ============================================

export interface PaginacionMetodosPago {
  page: number
  limit: number
  total: number
  totalPages: number
  hasNext: boolean
  hasPrev: boolean
}