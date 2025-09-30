import { v4 as uuidv4 } from 'uuid'
import { executeQuery } from '../../utils/database'
import type { CrearConceptoRequest, ConceptoResponse } from '~/shared/types/ingresos'

export default defineEventHandler(async (event) => {
  try {
    const body = await readBody(event) as CrearConceptoRequest

    // Validaciones básicas
    if (!body.codigo || !body.nombre || body.precio === undefined) {
      return {
        success: false,
        message: 'Código, nombre y precio son requeridos'
      } as ConceptoResponse
    }

    if (body.precio < 0) {
      return {
        success: false,
        message: 'El precio no puede ser negativo'
      } as ConceptoResponse
    }

    // Verificar si ya existe un concepto con el mismo código
    const existingConcepto = await executeQuery(
      'SELECT id FROM conceptos WHERE codigo = ? LIMIT 1',
      [body.codigo]
    )

    if (existingConcepto.length > 0) {
      return {
        success: false,
        message: 'Ya existe un concepto con este código'
      } as ConceptoResponse
    }

    // Generar ID único
    const id = uuidv4()

    // Insertar el nuevo concepto
    const insertQuery = `
      INSERT INTO conceptos (
        id, codigo, nombre, precio, afecta_igv, tipo, estado, created_at, updated_at
      ) VALUES (?, ?, ?, ?, ?, ?, ?, NOW(), NOW())
    `

    await executeQuery(insertQuery, [
      id,
      body.codigo,
      body.nombre,
      body.precio,
      body.afecta_igv ? 1 : 0,
      body.tipo,
      body.estado !== undefined ? (body.estado ? 1 : 0) : 1
    ])

    // Obtener el concepto creado
    const conceptoCreado = await executeQuery(
      'SELECT * FROM conceptos WHERE id = ?',
      [id]
    )

    if (conceptoCreado.length === 0) {
      return {
        success: false,
        message: 'Error al crear el concepto'
      } as ConceptoResponse
    }

    // Convertir el resultado a la estructura esperada
    const concepto = {
      ...conceptoCreado[0],
      afecta_igv: Boolean(conceptoCreado[0].afecta_igv),
      estado: Boolean(conceptoCreado[0].estado)
    }

    return {
      success: true,
      message: 'Concepto creado exitosamente',
      data: concepto
    } as ConceptoResponse

  } catch (error) {
    console.error('Error al crear concepto:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    } as ConceptoResponse
  }
})