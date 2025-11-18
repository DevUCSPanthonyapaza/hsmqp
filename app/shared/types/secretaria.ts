// types/secretaria.ts
export interface Documento {
  id: string;
  folio: string;
  codigo: string;
  titulo: string;
  asunto?: string;
  descripcion?: string;
  estado: 'borrador' | 'en_proceso' | 'en_revision' | 'aprobado' | 'rechazado' | 'completado' | 'cancelado';
  prioridad: 'baja' | 'media' | 'alta' | 'urgente';
  progreso_porcentaje: number;
  fecha_solicitud: string;
  fecha_vencimiento?: string;
  fecha_completado?: string;
  created_at: string;
  updated_at: string;
  
  // Relaciones
  tipo_documento?: {
    id: string;
    nombre: string;
    icono?: string;
    color?: string;
    requiere_firma: boolean;
    requiere_aprobacion: boolean;
  };
  
  flujo?: {
    id: string;
    nombre: string;
    codigo: string;
    paso_actual?: {
      id: string;
      nombre?: string;
    };
    pasos: Array<{
      id: string;
      nombre: string;
      descripcion?: string;
      orden: number;
      rol_responsable: string;
      dias_estimados: number;
      requiere_firma: boolean;
    }>;
  };
  
  solicitante?: {
    id: string;
    nombre: string;
    dni?: string;
    email?: string;
    telefono?: string;
  };
  
  usuario_asignado?: {
    id: string;
    nombre: string;
  };
  
  creado_por?: {
    id: string;
    username?: string;
    email?: string;
  };
  
  historial: Array<{
    id: string;
    accion: string;
    paso_numero?: number;
    paso_nombre?: string;
    estado_anterior?: string;
    estado_nuevo?: string;
    usuario: {
      id?: string;
      nombre: string;
    };
    comentarios?: string;
    ip_address?: string;
    fecha: string;
  }>;
  
  aprobaciones: Array<{
    id: string;
    paso_numero: number;
    aprobador: {
      id: string;
      nombre: string;
      cargo?: string;
    };
    accion: string;
    motivo?: string;
    recomendaciones?: string;
    fecha: string;
  }>;
  
  firmas: Array<{
    id: string;
    paso_numero: number;
    firmante: {
      id: string;
      nombre: string;
      cargo?: string;
    };
    firma_imagen?: string;
    firma_hash?: string;
    certificado_valido: boolean;
    comentarios?: string;
    fecha: string;
    ip_address?: string;
  }>;
  
  adjuntos: Array<{
    id: string;
    nombre_archivo: string;
    nombre_original: string;
    ruta_archivo: string;
    tipo_mime?: string;
    tamano_bytes: number;
    es_requerido: boolean;
    uploaded_by?: string;
    fecha_subida: string;
  }>;
  
  campos: Record<string, {
    label: string;
    valor: any;
    tipo: string;
    orden: number;
  }>;
}

export interface Adjunto {
  id: string;
  documento_id: string;
  nombre_archivo: string;
  nombre_original: string;
  ruta_archivo: string;
  tipo_mime?: string;
  tamano_bytes: number;
  es_requerido: boolean;
  uploaded_by?: string;
  created_at: string;
}

export interface ActualizarDocumentoRequest {
  titulo?: string;
  asunto?: string;
  descripcion?: string;
  estado?: 'borrador' | 'en_proceso' | 'en_revision' | 'aprobado' | 'rechazado' | 'completado' | 'cancelado';
  prioridad?: 'baja' | 'media' | 'alta' | 'urgente';
  progreso_porcentaje?: number;
  fecha_vencimiento?: string;
  usuario_asignado_id?: string;
  comentarios?: string;
  campos?: Array<{
    nombre: string;
    label: string;
    tipo: string;
    valor: any;
    orden?: number;
  }>;
}

export interface AvanzarPasoRequest {
  comentarios?: string;
  datos_paso?: Record<string, any>;
  usuario_id?: string;
  usuario_nombre?: string;
  ip_address?: string;
}