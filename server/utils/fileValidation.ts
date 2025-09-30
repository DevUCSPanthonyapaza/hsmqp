import { createHash } from 'crypto'
import { extname, basename } from 'path'
import { promises as fs } from 'fs'

// Tipos de archivo permitidos
export const ALLOWED_IMAGE_TYPES = [
  'image/jpeg',
  'image/jpg', 
  'image/png',
  'image/webp',
  'image/gif'
] as const

export const ALLOWED_DOCUMENT_TYPES = [
  'application/pdf',
  'application/msword',
  'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
  'text/plain'
] as const

// Extensiones permitidas
export const ALLOWED_IMAGE_EXTENSIONS = ['.jpg', '.jpeg', '.png', '.webp', '.gif'] as const
export const ALLOWED_DOCUMENT_EXTENSIONS = ['.pdf', '.doc', '.docx', '.txt'] as const

// Límites de tamaño (en bytes)
export const MAX_IMAGE_SIZE = 5 * 1024 * 1024 // 5MB
export const MAX_DOCUMENT_SIZE = 10 * 1024 * 1024 // 10MB

// Interfaz para resultado de validación
export interface FileValidationResult {
  isValid: boolean
  errors: string[]
  sanitizedName?: string
  fileHash?: string
}

// Validar tipo MIME
export function validateMimeType(mimeType: string, allowedTypes: readonly string[]): boolean {
  return allowedTypes.includes(mimeType as any)
}

// Validar extensión de archivo
export function validateFileExtension(filename: string, allowedExtensions: readonly string[]): boolean {
  const ext = extname(filename).toLowerCase()
  return allowedExtensions.includes(ext as any)
}

// Validar tamaño de archivo
export function validateFileSize(size: number, maxSize: number): boolean {
  return size <= maxSize && size > 0
}

// Sanitizar nombre de archivo
export function sanitizeFileName(filename: string): string {
  // Obtener nombre base y extensión
  const ext = extname(filename)
  const name = basename(filename, ext)
  
  // Remover caracteres peligrosos y espacios
  const sanitized = name
    .replace(/[^a-zA-Z0-9\-_]/g, '_') // Solo letras, números, guiones y guiones bajos
    .replace(/_{2,}/g, '_') // Reemplazar múltiples guiones bajos con uno solo
    .replace(/^_+|_+$/g, '') // Remover guiones bajos al inicio y final
    .substring(0, 50) // Limitar longitud
  
  // Generar timestamp para evitar colisiones
  const timestamp = Date.now()
  
  return `${sanitized}_${timestamp}${ext.toLowerCase()}`
}

// Generar hash de archivo para detectar duplicados
export function generateFileHash(buffer: Buffer): string {
  return createHash('sha256').update(buffer).digest('hex')
}

// Validar archivo de imagen
export async function validateImageFile(
  file: File | { name: string; type: string; size: number },
  buffer?: Buffer
): Promise<FileValidationResult> {
  const errors: string[] = []
  
  // Validar tipo MIME
  if (!validateMimeType(file.type, ALLOWED_IMAGE_TYPES)) {
    errors.push(`Tipo de archivo no permitido. Tipos permitidos: ${ALLOWED_IMAGE_TYPES.join(', ')}`)
  }
  
  // Validar extensión
  if (!validateFileExtension(file.name, ALLOWED_IMAGE_EXTENSIONS)) {
    errors.push(`Extensión de archivo no permitida. Extensiones permitidas: ${ALLOWED_IMAGE_EXTENSIONS.join(', ')}`)
  }
  
  // Validar tamaño
  if (!validateFileSize(file.size, MAX_IMAGE_SIZE)) {
    errors.push(`Archivo demasiado grande. Tamaño máximo: ${MAX_IMAGE_SIZE / (1024 * 1024)}MB`)
  }
  
  // Validar que el archivo no esté vacío
  if (file.size === 0) {
    errors.push('El archivo está vacío')
  }
  
  // Validar nombre de archivo
  if (!file.name || file.name.trim() === '') {
    errors.push('Nombre de archivo inválido')
  }
  
  // Si hay buffer, validar contenido
  if (buffer) {
    // Verificar que el contenido coincida con el tipo declarado
    const fileSignature = buffer.subarray(0, 4).toString('hex')
    const isValidSignature = validateFileSignature(fileSignature, file.type)
    
    if (!isValidSignature) {
      errors.push('El contenido del archivo no coincide con su tipo declarado')
    }
  }
  
  const result: FileValidationResult = {
    isValid: errors.length === 0,
    errors
  }
  
  if (result.isValid) {
    result.sanitizedName = sanitizeFileName(file.name)
    if (buffer) {
      result.fileHash = generateFileHash(buffer)
    }
  }
  
  return result
}

// Validar archivo de documento
export async function validateDocumentFile(
  file: File | { name: string; type: string; size: number },
  buffer?: Buffer
): Promise<FileValidationResult> {
  const errors: string[] = []
  
  // Validar tipo MIME
  if (!validateMimeType(file.type, ALLOWED_DOCUMENT_TYPES)) {
    errors.push(`Tipo de archivo no permitido. Tipos permitidos: ${ALLOWED_DOCUMENT_TYPES.join(', ')}`)
  }
  
  // Validar extensión
  if (!validateFileExtension(file.name, ALLOWED_DOCUMENT_EXTENSIONS)) {
    errors.push(`Extensión de archivo no permitida. Extensiones permitidas: ${ALLOWED_DOCUMENT_EXTENSIONS.join(', ')}`)
  }
  
  // Validar tamaño
  if (!validateFileSize(file.size, MAX_DOCUMENT_SIZE)) {
    errors.push(`Archivo demasiado grande. Tamaño máximo: ${MAX_DOCUMENT_SIZE / (1024 * 1024)}MB`)
  }
  
  // Validar que el archivo no esté vacío
  if (file.size === 0) {
    errors.push('El archivo está vacío')
  }
  
  // Validar nombre de archivo
  if (!file.name || file.name.trim() === '') {
    errors.push('Nombre de archivo inválido')
  }
  
  const result: FileValidationResult = {
    isValid: errors.length === 0,
    errors
  }
  
  if (result.isValid) {
    result.sanitizedName = sanitizeFileName(file.name)
    if (buffer) {
      result.fileHash = generateFileHash(buffer)
    }
  }
  
  return result
}

// Validar firma de archivo (magic numbers)
function validateFileSignature(signature: string, mimeType: string): boolean {
  const signatures: Record<string, string[]> = {
    'image/jpeg': ['ffd8ffe0', 'ffd8ffe1', 'ffd8ffe2', 'ffd8ffe3', 'ffd8ffe8'],
    'image/png': ['89504e47'],
    'image/gif': ['47494638'],
    'image/webp': ['52494646'], // Nota: WebP tiene una estructura más compleja
    'application/pdf': ['25504446'],
    'application/msword': ['d0cf11e0'],
    'application/vnd.openxmlformats-officedocument.wordprocessingml.document': ['504b0304'],
    'text/plain': [] // Los archivos de texto pueden tener cualquier contenido
  }
  
  const validSignatures = signatures[mimeType]
  if (!validSignatures || validSignatures.length === 0) {
    return true // Si no hay firmas definidas, asumir válido
  }
  
  return validSignatures.some(validSig => signature.startsWith(validSig))
}

// Crear directorio si no existe
export async function ensureDirectoryExists(dirPath: string): Promise<void> {
  try {
    await fs.access(dirPath)
  } catch {
    await fs.mkdir(dirPath, { recursive: true })
  }
}

// Limpiar archivos temporales antiguos
export async function cleanupTempFiles(tempDir: string, maxAge: number = 24 * 60 * 60 * 1000): Promise<void> {
  try {
    const files = await fs.readdir(tempDir)
    const now = Date.now()
    
    for (const file of files) {
      const filePath = `${tempDir}/${file}`
      const stats = await fs.stat(filePath)
      
      if (now - stats.mtime.getTime() > maxAge) {
        await fs.unlink(filePath)
      }
    }
  } catch (error) {
    console.error('Error cleaning up temp files:', error)
  }
}