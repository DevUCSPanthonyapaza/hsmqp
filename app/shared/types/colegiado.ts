// Tipos para el sistema de colegiados

export interface ColegiadoAuth {
  id: string
  email: string
  username: string
  password: string
  active: boolean
  role_id: string
  email_verified: boolean
  created_at: Date
  update_at: Date
}

export interface ColegiadoData {
  colegiado_id: string
  pic_user?: string
  dni?: string
  codigo?: string
  nombres: string
  apellidos: string
  sexo?: 'M' | 'F' | 'Otro'
  fecha_nacimiento?: Date
  lugar_nacimiento?: string
  region_nacimiento?: string
  provincia_nacimiento?: string
  distrito_nacimiento?: string
  grupo_sanguineo?: 'A+' | 'A-' | 'B+' | 'B-' | 'AB+' | 'AB-' | 'O+' | 'O-'
  estado_civil?: 'Soltero' | 'Casado' | 'Viudo' | 'Divorciado' | 'Conviviente'
  licencia_conducir?: string
  regimen_pension?: 'ONP' | 'AFP' | 'Ninguno'
  telefono?: string
  celular?: string
  data_update: boolean
  fecha_update?: Date
  grupo: number
}

export interface ColegiadoResidencia {
  colegiado_id: string
  direccion?: string
  referencia?: string
  region?: string
  provincia?: string
  distrito?: string
}

export interface ColegiadoFamilia {
  colegiado_id: string
  tipo: 'pareja' | 'hijo' | 'referencia'
  nombres?: string
  apellidos?: string
  dni?: string
  sexo?: 'M' | 'F'
  grupo_sanguineo?: 'A+' | 'A-' | 'B+' | 'B-' | 'AB+' | 'AB-' | 'O+' | 'O-'
  fecha_nacimiento?: Date
}

export interface ColegiadoEstudios {
  colegiado_id: string
  tipo: 'superior' | 'especialidad'
  grado_academico?: string
  titulo_profesional?: string
  mencion?: string
  universidad?: string
  fecha_expedicion?: Date
}

export interface ColegiadoTrabajo {
  colegiado_id: string
  centro_trabajo?: string
  sector?: 'publico' | 'privado' | 'independiente'
  cargo?: string
  direccion?: string
  region?: string
  provincia?: string
  distrito?: string
}

export interface ColegiadoDeportes {
  colegiado_id: string
  deporte: string
}

export interface ColegiadoEstado {
  colegiado_id: string
  fecha_documento: Date
  ultima_fecha_pago: Date
  codigo: string
  concepto: string
  estado: boolean
  incorrecto: boolean
  compromiso: boolean
  vitalicio: boolean
  fallecido: boolean
  creado_en: Date
}

export interface ColegiadoColegiacion {
  colegiado_id: string
  fecha_colegiacion: Date
  codigo_colegiacion: string
  fecha_colegiatura_regional?: Date
  codigo_colegiatura_regional?: string
}

// Tipo para asignaciones de hermano
export interface ColegiadoAsignacion {
  id: string
  categoria_id: string
  categoria_nombre: string
  categoria_descripcion?: string
  es_categoria_base: boolean
  es_especializacion: boolean
  cuadrilla_id?: string
  cuadrilla_nombre?: string
  numero_cuadrilla?: number
  instrumento_id?: string
  instrumento_nombre?: string
  tipo_instrumento?: string
  rol_especifico?: string
  fecha_asignacion: Date
  fecha_fin?: Date
  activa: boolean
  observaciones?: string
}

// Tipo completo del colegiado con todas sus relaciones
export interface ColegiadoCompleto {
  auth: ColegiadoAuth
  data: ColegiadoData
  residencia?: ColegiadoResidencia
  familia: readonly ColegiadoFamilia[]
  estudios: readonly ColegiadoEstudios[]
  trabajo?: ColegiadoTrabajo
  deportes: readonly ColegiadoDeportes[]
  estado?: ColegiadoEstado
  colegiacion?: ColegiadoColegiacion
  asignaciones?: readonly ColegiadoAsignacion[]
}

// Tipo para búsqueda y sugerencias
export interface ColegiadoBusqueda {
  id: string
  codigo?: string
  dni?: string
  nombres: string
  apellidos: string
  email: string
  estado_activo: boolean
  pic_user?: string
}

// Tipos para formularios
export interface CrearColegiadoRequest {
  // Datos de autenticación
  email: string
  
  // Datos personales (DNI requerido para generar credenciales)
  nombres: string
  apellidos: string
  dni: string
  codigo?: string
  sexo?: 'M' | 'F' | 'Otro'
  fecha_nacimiento?: string
  lugar_nacimiento?: string
  region_nacimiento?: string
  provincia_nacimiento?: string
  distrito_nacimiento?: string
  grupo_sanguineo?: 'A+' | 'A-' | 'B+' | 'B-' | 'AB+' | 'AB-' | 'O+' | 'O-'
  estado_civil?: 'Soltero' | 'Casado' | 'Viudo' | 'Divorciado' | 'Conviviente'
  licencia_conducir?: string
  regimen_pension?: 'ONP' | 'AFP' | 'Ninguno'
  telefono?: string
  celular?: string
  
  // Categorías de hermano
  categoria_hermano?: string
  cuadrilla_hermano?: string
  instrumento_hermano?: string
  rol_hermano?: string
  
  // Residencia
  residencia?: Omit<ColegiadoResidencia, 'colegiado_id'>
  
  // Familia (múltiples registros)
  familia?: Omit<ColegiadoFamilia, 'colegiado_id'>[]
  
  // Estudios (múltiples registros)
  estudios?: Omit<ColegiadoEstudios, 'colegiado_id'>[]
  
  // Trabajo
  trabajo?: Omit<ColegiadoTrabajo, 'colegiado_id'>
  
  // Deportes (múltiples registros)
  deportes?: Omit<ColegiadoDeportes, 'colegiado_id'>[]
  
  // Colegiación
  colegiacion?: Omit<ColegiadoColegiacion, 'colegiado_id'>
}

export interface ActualizarColegiadoRequest extends Partial<CrearColegiadoRequest> {
  id: string
  password?: string
  // Campos específicos de actualización
  estado_activo?: boolean
  compromiso?: boolean
  vitalicio?: boolean
  incorrecto?: boolean
  fallecido?: boolean
}

// Tipo para formularios de colegiado
export interface ColegiadoFormRequest {
  // Datos de autenticación
  email: string
  username: string
  password?: string
  // Datos personales
  nombres: string
  apellidos: string
  dni: string
  codigo?: string
  sexo?: 'M' | 'F' | 'Otro'
  fecha_nacimiento?: string
  lugar_nacimiento?: string
  region_nacimiento?: string
  provincia_nacimiento?: string
  distrito_nacimiento?: string
  grupo_sanguineo?: 'A+' | 'A-' | 'B+' | 'B-' | 'AB+' | 'AB-' | 'O+' | 'O-'
  estado_civil?: 'Soltero' | 'Casado' | 'Viudo' | 'Divorciado' | 'Conviviente'
  licencia_conducir?: string
  regimen_pension?: 'ONP' | 'AFP' | 'Ninguno'
  telefono?: string
  celular?: string
  // Estados del colegiado
  activo?: boolean
  habilitado?: boolean
  compromiso?: boolean
  vitalicio?: boolean
  fallecido?: boolean
  suspendido?: boolean
  // Categorías de hermano
  categoria_hermano?: string
  cuadrilla_hermano?: string
  instrumento_hermano?: string
  rol_hermano?: string
  // Datos anidados
  residencia?: Omit<ColegiadoResidencia, 'colegiado_id'>
  familia?: Omit<ColegiadoFamilia, 'colegiado_id'>[]
  estudios?: Omit<ColegiadoEstudios, 'colegiado_id'>[]
  trabajo?: Omit<ColegiadoTrabajo, 'colegiado_id'>
  deportes?: Omit<ColegiadoDeportes, 'colegiado_id'>[]
  colegiacion?: Omit<ColegiadoColegiacion, 'colegiado_id'>
}

export interface ColegiadoResponse {
  success: boolean
  message: string
  data?: ColegiadoCompleto
}

export interface BusquedaColegiadosResponse {
  success: boolean
  message: string
  data?: ColegiadoBusqueda[]
  total?: number
}