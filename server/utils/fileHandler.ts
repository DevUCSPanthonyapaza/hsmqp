import { writeFile, mkdir } from 'fs/promises'
import { join } from 'path'
import { existsSync } from 'fs'
import { v4 as uuidv4 } from 'uuid'

/**
 * Guarda un documento de hermano con estructura organizada
 * Estructura: public/uploads/hermanos/[DNI]/[TIPO_DOCUMENTO]_[ID].[ext]
 */
export async function guardarDocumentoHermano(
  dni: string,
  tipoDocumento: string,
  archivo: Buffer,
  nombreOriginal: string
): Promise<string> {
  try {
    // Limpiar DNI (solo números)
    const dniLimpio = dni.replace(/[^0-9]/g, '')
    
    // Generar ID único para el documento
    const documentoId = uuidv4().split('-')[0] // Usar solo primera parte del UUID
    
    // Obtener extensión del archivo
    const extension = nombreOriginal.split('.').pop()?.toLowerCase() || 'pdf'
    
    // Crear nombre del archivo: TIPO_DOCUMENTO_ID.extension
    // Ejemplo: BAUTIZO_a1b2c3d4.pdf
    const nombreArchivo = `${tipoDocumento.toUpperCase()}_${documentoId}.${extension}`
    
    // Crear ruta del directorio: uploads/hermanos/DNI
    const directorioHermano = join(process.cwd(), 'public', 'uploads', 'hermanos', dniLimpio)
    
    // Crear directorio si no existe
    if (!existsSync(directorioHermano)) {
      await mkdir(directorioHermano, { recursive: true })
      console.log(`📁 Directorio creado: ${directorioHermano}`)
    }
    
    // Ruta completa del archivo
    const rutaCompleta = join(directorioHermano, nombreArchivo)
    
    // Guardar archivo
    await writeFile(rutaCompleta, archivo)
    
    // Retornar ruta relativa para la BD (sin public/)
    const rutaRelativa = `/uploads/hermanos/${dniLimpio}/${nombreArchivo}`
    
    console.log(`✅ Documento guardado: ${rutaRelativa}`)
    
    return rutaRelativa
  } catch (error) {
    console.error('❌ Error guardando documento:', error)
    throw new Error(`Error al guardar documento: ${error}`)
  }
}

/**
 * Guarda la foto de perfil del hermano
 * Estructura: public/uploads/hermanos/[DNI]/FOTO_PERFIL.[ext]
 */
export async function guardarFotoHermano(
  dni: string,
  archivo: Buffer,
  nombreOriginal: string
): Promise<string> {
  try {
    const dniLimpio = dni.replace(/[^0-9]/g, '')
    const extension = nombreOriginal.split('.').pop()?.toLowerCase() || 'jpg'
    const nombreArchivo = `FOTO_PERFIL.${extension}`
    
    const directorioHermano = join(process.cwd(), 'public', 'uploads', 'hermanos', dniLimpio)
    
    if (!existsSync(directorioHermano)) {
      await mkdir(directorioHermano, { recursive: true })
    }
    
    const rutaCompleta = join(directorioHermano, nombreArchivo)
    await writeFile(rutaCompleta, archivo)
    
    const rutaRelativa = `/uploads/hermanos/${dniLimpio}/${nombreArchivo}`
    console.log(`✅ Foto guardada: ${rutaRelativa}`)
    
    return rutaRelativa
  } catch (error) {
    console.error('❌ Error guardando foto:', error)
    throw new Error(`Error al guardar foto: ${error}`)
  }
}

/**
 * Obtiene la ruta del directorio de un hermano
 */
export function obtenerDirectorioHermano(dni: string): string {
  const dniLimpio = dni.replace(/[^0-9]/g, '')
  return `/uploads/hermanos/${dniLimpio}`
}
