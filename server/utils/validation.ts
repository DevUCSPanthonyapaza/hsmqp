import { z } from 'zod'

// Esquemas de validación comunes
export const commonSchemas = {
  uuid: z.string().uuid('ID debe ser un UUID válido'),
  email: z.string().email('Email debe tener un formato válido'),
  dni: z.string()
    .transform(val => val.replace(/\D/g, '')) // Remover caracteres no numéricos
    .refine(val => val.length === 8, 'DNI debe tener exactamente 8 dígitos'),
  ruc: z.string().regex(/^\d{11}$/, 'RUC debe tener exactamente 11 dígitos'),
  telefono: z.string()
    .transform(val => val.replace(/\D/g, '')) // Remover caracteres no numéricos
    .refine(val => val.length >= 7 && val.length <= 15, 'Teléfono debe tener entre 7 y 15 dígitos')
    .optional(),
  password: z.string().min(6, 'Contraseña debe tener al menos 6 caracteres'),
  username: z.string().min(3, 'Usuario debe tener al menos 3 caracteres').max(50, 'Usuario no puede exceder 50 caracteres'),
  nombre: z.string().min(2, 'Nombre debe tener al menos 2 caracteres').max(100, 'Nombre no puede exceder 100 caracteres'),
  fecha: z.string().regex(/^\d{4}-\d{2}-\d{2}$/, 'Fecha debe tener formato YYYY-MM-DD'),
  decimal: z.number().min(0, 'El valor debe ser positivo'),
  texto: z.string().max(255, 'Texto no puede exceder 255 caracteres')
}

// Esquemas para autenticación
export const authSchemas = {
  login: z.object({
    username: z.string().min(1, 'Usuario es requerido'),
    password: z.string().min(1, 'Contraseña es requerida'),
    rememberMe: z.boolean().optional()
  }),
  
  register: z.object({
    username: commonSchemas.username,
    email: commonSchemas.email,
    password: commonSchemas.password,
    name: commonSchemas.nombre,
    role_id: commonSchemas.uuid.optional()
  }),
  
  changePassword: z.object({
    currentPassword: z.string().min(1, 'Contraseña actual es requerida'),
    newPassword: commonSchemas.password,
    confirmPassword: z.string()
  }).refine((data) => data.newPassword === data.confirmPassword, {
    message: 'Las contraseñas no coinciden',
    path: ['confirmPassword']
  }),
  
  updateProfile: z.object({
    name: commonSchemas.nombre,
    username: commonSchemas.username,
    email: commonSchemas.email
  })
}

// Esquemas para colegiados
export const colegiadoSchemas = {
  crear: z.object({
    email: commonSchemas.email,
    nombres: commonSchemas.nombre,
    apellidos: commonSchemas.nombre,
    dni: commonSchemas.dni,
    codigo: z.string()
      .min(1, 'Código de hermano es requerido')
      .transform(val => val.trim()), // Limpiar espacios
    telefono: z.string()
      .transform(val => val ? val.replace(/\D/g, '') : '') // Limpiar caracteres no numéricos
      .refine(val => !val || (val.length >= 7 && val.length <= 15), 'Teléfono debe tener entre 7 y 15 dígitos')
      .optional(),
    celular: z.string()
      .transform(val => val ? val.replace(/\D/g, '') : '') // Limpiar caracteres no numéricos
      .refine(val => !val || (val.length >= 9 && val.length <= 15), 'Celular debe tener entre 9 y 15 dígitos')
      .optional(),
    sexo: z.enum(['M', 'F', 'Otro']).optional(),
    fecha_nacimiento: commonSchemas.fecha.optional(),
    direccion: commonSchemas.texto.optional(),
    lugar_nacimiento: commonSchemas.texto.optional(),
    region_nacimiento: commonSchemas.texto.optional(),
    provincia_nacimiento: commonSchemas.texto.optional(),
    distrito_nacimiento: commonSchemas.texto.optional(),
    grupo_sanguineo: z.string().optional(),
    estado_civil: z.string().optional(),
    licencia_conducir: z.string().optional(),
    regimen_pension: z.string().optional(),
    residencia: z.object({
      direccion: commonSchemas.texto,
      referencia: commonSchemas.texto.optional(),
      region: commonSchemas.texto,
      provincia: commonSchemas.texto,
      distrito: commonSchemas.texto
    }).optional(),
    familia: z.array(z.object({
      tipo: z.string(),
      nombres: commonSchemas.nombre,
      apellidos: commonSchemas.nombre,
      dni: commonSchemas.dni.optional(),
      sexo: z.enum(['M', 'F']).optional(),
      grupo_sanguineo: z.string().optional(),
      fecha_nacimiento: commonSchemas.fecha.optional()
    })).optional()
  }),
  
  actualizar: z.object({
    nombres: commonSchemas.nombre.optional(),
    apellidos: commonSchemas.nombre.optional(),
    telefono: commonSchemas.telefono.optional(),
    celular: commonSchemas.telefono.optional(),
    direccion: commonSchemas.texto.optional(),
    email: commonSchemas.email.optional()
  })
}

// Esquemas para clientes
export const clienteSchemas = {
  crear: z.object({
    tipo_cliente: z.enum(['NATURAL', 'JURIDICO']),
    tipo_documento: z.enum(['DNI', 'RUC', 'CE', 'PASAPORTE']),
    numero_documento: z.string().min(8, 'Número de documento debe tener al menos 8 caracteres'),
    nombre_razon_social: commonSchemas.nombre,
    nombre_comercial: commonSchemas.texto.optional(),
    direccion: commonSchemas.texto.optional(),
    telefono: commonSchemas.telefono.optional(),
    correo: commonSchemas.email.optional(),
    id_beneficiado: commonSchemas.uuid.optional()
  }).refine((data) => {
    if (data.tipo_documento === 'DNI' && !commonSchemas.dni.safeParse(data.numero_documento).success) {
      return false
    }
    if (data.tipo_documento === 'RUC' && !commonSchemas.ruc.safeParse(data.numero_documento).success) {
      return false
    }
    return true
  }, {
    message: 'Número de documento no coincide con el tipo seleccionado'
  })
}

// Esquemas para ventas
export const ventaSchemas = {
  crear: z.object({
    idcliente: commonSchemas.uuid,
    txtID_TIPO_DOCUMENTO: z.enum(['01', '03', '07', '08']), // Factura, Boleta, NC, ND
    txtID_MONEDA: z.enum(['PEN', 'USD', 'EUR']),
    txtFECHA_DOCUMENTO: commonSchemas.fecha,
    tipo_pago: z.enum(['CONTADO', 'CREDITO']),
    
    // Campos adicionales para cálculos tributarios
    txtSERIE: z.string().min(1, 'Serie es requerida').optional(),
    txtNUMERO: z.string().min(1, 'Número es requerido').optional(),
    estadopago: z.enum(['PENDIENTE', 'PAGADO', 'PARCIAL', 'ANULADO']).optional().default('PENDIENTE'),
    exportacion: z.enum(['SI', 'NO']).optional().default('NO'),
    referencia: z.string().optional(),
    exonerado: commonSchemas.decimal.optional().default(0),
    inafecta: commonSchemas.decimal.optional().default(0),
    descuento: commonSchemas.decimal.optional().default(0),
    retencion: commonSchemas.decimal.optional().default(0),
    percepcion: commonSchemas.decimal.optional().default(0),
    gratuita: z.enum(['SI', 'NO']).optional().default('NO'),
    tipocambio: commonSchemas.decimal.optional(),
    guia: z.string().optional(),
    tipoguia: z.string().optional(),
    presupuesto: z.string().optional(),
    id_beneficiado: commonSchemas.uuid.optional(),
    
    // Campos para notas de crédito/débito
    docmodifica_tipo: z.enum(['01', '03']).optional(), // tipo doc que se modifica
    docmodifica: z.string().optional(), // serie+numero del documento original
    modifica_motivo: z.string().optional(), // catálogo 09 SUNAT
    modifica_motivod: z.string().optional(), // descripción del motivo
    
    detalles: z.array(z.object({
      nombreproducto: commonSchemas.texto,
      codigoproducto: z.string().min(1, 'Código de producto es requerido'),
      txtCANTIDAD_ARTICULO: z.number().min(1, 'Cantidad debe ser mayor a 0'),
      precio: commonSchemas.decimal,
      descuento: commonSchemas.decimal.optional().default(0),
      unidadmedida: z.string().optional().default('UND'),
      tipo: z.string().optional().default('PRODUCTO'),
      placa: z.string().optional()
    })).min(1, 'Debe incluir al menos un producto')
  }),
  
  notaCredito: z.object({
    docmodifica: z.string().min(1, 'Documento a modificar es requerido'),
    modifica_motivo: z.string().min(1, 'Motivo es requerido'),
    modifica_motivod: commonSchemas.texto
  })
}

// Función de validación genérica
export function validateData<T>(schema: z.ZodSchema<T>, data: unknown): { success: true; data: T } | { success: false; errors: string[] } {
  try {
    const result = schema.parse(data)
    return { success: true, data: result }
  } catch (error) {
    if (error instanceof z.ZodError) {
      const errors = error.issues.map((err: z.ZodIssue) => `${err.path.join('.')}: ${err.message}`)
      return { success: false, errors }
    }
    return { success: false, errors: ['Error de validación desconocido'] }
  }
}

// Función para sanitizar strings
export function sanitizeString(input: string): string {
  return input
    .trim()
    .replace(/[<>]/g, '') // Remover caracteres HTML básicos
    .replace(/javascript:/gi, '') // Remover javascript:
    .replace(/on\w+=/gi, '') // Remover event handlers
}

// Middleware de validación para endpoints
export function createValidationMiddleware<T>(schema: z.ZodSchema<T>) {
  return (data: unknown) => {
    const sanitized = typeof data === 'object' && data !== null ? sanitizeObject(data as Record<string, any>) : data
    return validateData(schema, sanitized)
  }
}