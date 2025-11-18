import { executeQuery, executeQuerySingle } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  const body = await readBody(event)

  const { nombre, descripcion, capacidad, equipamiento, estado = 'disponible', ubicacion } = body

  if (!nombre || !capacidad) {
    throw createError({
      statusCode: 400,
      message: 'Nombre y capacidad son requeridos'
    })
  }

  try {
    // Generar UUID único
    const uuid = crypto.randomUUID()
    
    // Generar código único basado en el nombre (similar a tu base de datos)
    const generarCodigo = (nombre: string): string => {
      // Convertir a mayúsculas y eliminar acentos
      const sinAcentos = nombre
        .normalize('NFD')
        .replace(/[\u0300-\u036f]/g, '')
        .toUpperCase()
      
      // Extraer primeras letras de cada palabra (máximo 3 palabras)
      const palabras = sinAcentos.split(/\s+/).filter(p => p.length > 0)
      let codigo = ''
      
      if (palabras.length === 1) {
        // Si es una palabra, tomar primeras 3-4 letras
        codigo = palabras[0].substring(0, 4)
      } else {
        // Si son múltiples palabras, tomar iniciales
        codigo = palabras.map(p => p[0]).join('').substring(0, 3)
      }
      
      // Agregar sufijo numérico único
      const timestamp = Date.now().toString().slice(-3)
      
      return `${codigo}-${timestamp}`
    }

    const codigo = generarCodigo(nombre)
    const equipamientoJSON = Array.isArray(equipamiento) 
      ? JSON.stringify(equipamiento) 
      : '[]'

    // INSERT con todas las columnas requeridas
    const result = await executeQuery(
      `INSERT INTO salones (id, codigo, nombre, descripcion, capacidad, equipamiento, estado, ubicacion, created_at) 
       VALUES (?, ?, ?, ?, ?, ?, ?, ?, NOW())`,
      [
        uuid, 
        codigo,  // ✅ Código generado automáticamente
        nombre.trim(), 
        descripcion?.trim() || null, 
        parseInt(capacidad), 
        equipamientoJSON, 
        estado,
        ubicacion?.trim() || null  // ✅ Agregar ubicación
      ]
    )

    // Obtener el salón recién creado usando el UUID
    const salon = await executeQuerySingle(
      'SELECT * FROM salones WHERE id = ?',
      [uuid]  // ✅ Usar UUID en lugar de insertId
    )

    return {
      success: true,
      message: 'Salón creado exitosamente',
      data: salon
    }
  } catch (error: any) {
    console.error('Error al crear salón:', error)
    throw createError({
      statusCode: 500,
      message: error.message || 'Error al crear salón'
    })
  }
})