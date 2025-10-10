import DOMPurify from 'isomorphic-dompurify'

// Configuración de DOMPurify para diferentes contextos
const STRICT_CONFIG = {
  ALLOWED_TAGS: [],
  ALLOWED_ATTR: [],
  KEEP_CONTENT: true
}

const BASIC_HTML_CONFIG = {
  ALLOWED_TAGS: ['b', 'i', 'em', 'strong', 'p', 'br'],
  ALLOWED_ATTR: [],
  KEEP_CONTENT: true
}

const RICH_HTML_CONFIG = {
  ALLOWED_TAGS: ['b', 'i', 'em', 'strong', 'p', 'br', 'ul', 'ol', 'li', 'a', 'h1', 'h2', 'h3', 'h4', 'h5', 'h6'],
  ALLOWED_ATTR: ['href', 'target'],
  KEEP_CONTENT: true
}

// Sanitizar texto plano (remover HTML completamente)
export function sanitizePlainText(input: string | number): string {
  if (typeof input !== 'string' && typeof input !== 'number') {
    return ''
  }
  
  // Convertir a string si es número
  const inputStr = String(input)
  
  // Usar DOMPurify con configuración estricta
  const sanitized = DOMPurify.sanitize(inputStr, STRICT_CONFIG)
  
  // Decodificar entidades HTML básicas
  return sanitized
    .replace(/&lt;/g, '<')
    .replace(/&gt;/g, '>')
    .replace(/&amp;/g, '&')
    .replace(/&quot;/g, '"')
    .replace(/&#x27;/g, "'")
    .trim()
}

// Sanitizar HTML básico (permitir tags básicos de formato)
export function sanitizeBasicHTML(input: string): string {
  if (typeof input !== 'string') {
    return ''
  }
  
  return DOMPurify.sanitize(input, BASIC_HTML_CONFIG).trim()
}

// Sanitizar HTML rico (permitir más tags para contenido)
export function sanitizeRichHTML(input: string): string {
  if (typeof input !== 'string') {
    return ''
  }
  
  return DOMPurify.sanitize(input, RICH_HTML_CONFIG).trim()
}

// Sanitizar email
export function sanitizeEmail(email: string): string {
  if (typeof email !== 'string') {
    return ''
  }
  
  return email
    .toLowerCase()
    .trim()
    .replace(/[^\w@.-]/g, '') // Solo permitir caracteres válidos para email
}

// Sanitizar nombre de usuario
export function sanitizeUsername(username: string): string {
  if (typeof username !== 'string') {
    return ''
  }
  
  return username
    .trim()
    .replace(/[^\w.-]/g, '') // Solo letras, números, puntos y guiones
    .toLowerCase()
}

// Sanitizar nombre completo
export function sanitizeFullName(name: string): string {
  if (typeof name !== 'string') {
    return ''
  }
  
  return sanitizePlainText(name)
    .replace(/[^\p{L}\s.-]/gu, '') // Solo letras Unicode, espacios, puntos y guiones
    .replace(/\s+/g, ' ') // Normalizar espacios múltiples
    .trim()
}

// Sanitizar número de teléfono
export function sanitizePhoneNumber(phone: string): string {
  if (typeof phone !== 'string') {
    return ''
  }
  
  return phone
    .replace(/[^\d+()-\s]/g, '') // Solo números, +, paréntesis, guiones y espacios
    .trim()
}

// Sanitizar DNI/documento de identidad
export function sanitizeDNI(dni: string | number): string {
  if (typeof dni !== 'string' && typeof dni !== 'number') {
    return ''
  }
  
  // Convertir a string si es número
  const dniStr = String(dni)
  
  return dniStr
    .replace(/[^\w-]/g, '') // Solo letras, números y guiones
    .toUpperCase()
    .trim()
}

// Sanitizar dirección
export function sanitizeAddress(address: string): string {
  if (typeof address !== 'string') {
    return ''
  }
  
  return sanitizePlainText(address)
    .replace(/[^\p{L}\d\s.,#-]/gu, '') // Letras, números, espacios y caracteres comunes de direcciones
    .replace(/\s+/g, ' ')
    .trim()
}

// Sanitizar código postal
export function sanitizePostalCode(code: string): string {
  if (typeof code !== 'string') {
    return ''
  }
  
  return code
    .replace(/[^\w-]/g, '') // Solo letras, números y guiones
    .toUpperCase()
    .trim()
}

// Sanitizar URL
export function sanitizeURL(url: string): string {
  if (typeof url !== 'string') {
    return ''
  }
  
  try {
    const parsed = new URL(url)
    
    // Solo permitir protocolos seguros
    if (!['http:', 'https:'].includes(parsed.protocol)) {
      return ''
    }
    
    return parsed.toString()
  } catch {
    return ''
  }
}

// Sanitizar número decimal
export function sanitizeDecimal(value: string | number): string {
  if (typeof value === 'number') {
    return value.toString()
  }
  
  if (typeof value !== 'string') {
    return '0'
  }
  
  return value
    .replace(/[^\d.-]/g, '') // Solo números, punto y guión
    .replace(/^-+/, '-') // Solo un guión al inicio
    .replace(/\.+/g, '.') // Solo un punto decimal
    .trim()
}

// Sanitizar entero
export function sanitizeInteger(value: string | number): string {
  if (typeof value === 'number') {
    return Math.floor(value).toString()
  }
  
  if (typeof value !== 'string') {
    return '0'
  }
  
  return value
    .replace(/[^\d-]/g, '') // Solo números y guión
    .replace(/^-+/, '-') // Solo un guión al inicio
    .trim()
}

// Sanitizar fecha (formato YYYY-MM-DD)
export function sanitizeDate(date: string): string {
  if (typeof date !== 'string') {
    return ''
  }
  
  const cleaned = date.replace(/[^\d-]/g, '')
  
  // Validar formato básico
  if (!/^\d{4}-\d{2}-\d{2}$/.test(cleaned)) {
    return ''
  }
  
  // Validar que sea una fecha válida
  const dateObj = new Date(cleaned)
  if (isNaN(dateObj.getTime())) {
    return ''
  }
  
  return cleaned
}

// Sanitizar objeto recursivamente
export function sanitizeObject(
  obj: any, 
  fieldRules: Record<string, (value: any) => string> = {}
): any {
  if (obj === null || obj === undefined) {
    return obj
  }
  
  if (Array.isArray(obj)) {
    return obj.map(item => sanitizeObject(item, fieldRules))
  }
  
  if (typeof obj === 'object') {
    const sanitized: any = {}
    
    for (const [key, value] of Object.entries(obj)) {
      if (fieldRules[key]) {
        sanitized[key] = fieldRules[key](value)
      } else if (typeof value === 'string') {
        sanitized[key] = sanitizePlainText(value)
      } else {
        sanitized[key] = sanitizeObject(value, fieldRules)
      }
    }
    
    return sanitized
  }
  
  return obj
}

// Reglas de sanitización predefinidas para diferentes tipos de campos
export const FIELD_SANITIZERS = {
  email: sanitizeEmail,
  username: sanitizeUsername,
  fullName: sanitizeFullName,
  phone: sanitizePhoneNumber,
  dni: sanitizeDNI,
  address: sanitizeAddress,
  postalCode: sanitizePostalCode,
  url: sanitizeURL,
  decimal: sanitizeDecimal,
  integer: sanitizeInteger,
  date: sanitizeDate,
  plainText: sanitizePlainText,
  basicHTML: sanitizeBasicHTML,
  richHTML: sanitizeRichHTML
}

// Función helper para aplicar sanitización basada en esquemas
export function applySanitization<T extends Record<string, any>>(
  data: T,
  schema: Record<keyof T, keyof typeof FIELD_SANITIZERS>
): T {
  const sanitized = { ...data } as any
  
  for (const [field, sanitizerType] of Object.entries(schema)) {
    if (sanitized[field] !== undefined && FIELD_SANITIZERS[sanitizerType]) {
      sanitized[field] = FIELD_SANITIZERS[sanitizerType](sanitized[field])
    }
  }
  
  return sanitized as T
}