import { v4 as uuidv4 } from 'uuid'
import { executeQuery } from '../../utils/database'
import type { CrearConceptoEgresoRequest, ConceptoEgresoResponse } from '~/shared/types/egresos'

export default defineEventHandler(async (event) => {
  try {
    const body = await readBody(event) as CrearConceptoEgresoRequest

    // Validaciones básicas
    if (!body.codigo || !body.descripcion || !body.tipo) {
      return {
        success: false,
        message: 'Código, descripción y tipo son requeridos'
      } as ConceptoEgresoResponse
    }

    // Verificar si ya existe un concepto con el mismo código
    const conceptoExistente = await executeQuery(
      'SELECT id FROM concepto_egreso WHERE codigo = ? LIMIT 1',
      [body.codigo]
    )

    if (conceptoExistente.length > 0) {
      return {
        success: false,
        message: 'Ya existe un concepto de egreso con este código'
      } as ConceptoEgresoResponse
    }

    // Generar ID único
    const id = uuidv4()

    // Insertar el nuevo concepto de egreso
    const insertQuery = `
      INSERT INTO concepto_egreso (
        id, codigo, descripcion, tipo, estado, created_at, updated_at
      ) VALUES (?, ?, ?, ?, ?, NOW(), NOW())
    `

    await executeQuery(insertQuery, [
      id,
      body.codigo,
      body.descripcion,
      body.tipo,
      body.estado !== undefined ? body.estado : true
    ])

    // Obtener el concepto creado
    const conceptoCreado = await executeQuery(
      'SELECT * FROM concepto_egreso WHERE id = ? LIMIT 1',
      [id]
    )

    const concepto = conceptoCreado[0]
    const conceptoFormateado = {
      id: concepto.id,
      codigo: concepto.codigo,
      descripcion: concepto.descripcion,
      tipo: concepto.tipo,
      estado: Boolean(concepto.estado),
      created_at: concepto.created_at,
      updated_at: concepto.updated_at
    }

    return {
      success: true,
      message: 'Concepto de egreso creado exitosamente',
      data: conceptoFormateado
    } as ConceptoEgresoResponse

  } catch (error) {
    console.error('Error al crear concepto de egreso:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    } as ConceptoEgresoResponse
  }
})