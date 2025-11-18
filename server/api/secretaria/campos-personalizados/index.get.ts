// api/secretaria/campos-personalizados.get.ts

/**
 * GET /api/secretaria/campos-personalizados
 * Obtener listado de campos personalizados
 */

import { executeQuery } from '../../../utils/database'

/**
 * Función segura para parsear JSON de opciones
 */
const parseOpciones = (opciones: any): string[] | null => {
  if (!opciones) return null;
  
  try {
    // Si ya es un array, devolverlo
    if (Array.isArray(opciones)) return opciones;
    
    // Si es un string, intentar parsear
    if (typeof opciones === 'string') {
      // Si es un string con comas, convertirlo a array
      if (opciones.includes(',')) {
        return opciones.split(',').map(item => item.trim());
      }
      
      // Intentar parsear como JSON
      try {
        const parsed = JSON.parse(opciones);
        return Array.isArray(parsed) ? parsed : [opciones];
      } catch {
        // Si falla el JSON parsing, tratar como array de un elemento
        return [opciones];
      }
    }
    
    return null;
  } catch (error) {
    console.warn('Error parsing opciones:', opciones, error);
    return null;
  }
};

/**
 * Función segura para parsear JSON de validación
 */
const parseValidacion = (validacion: any): Record<string, any> | null => {
  if (!validacion) return null;
  
  try {
    if (typeof validacion === 'string') {
      return JSON.parse(validacion);
    }
    return validacion;
  } catch (error) {
    console.warn('Error parsing validacion:', validacion, error);
    return null;
  }
};

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event)
    const { activo, tipo } = query

    let sql = `
      SELECT 
        id,
        codigo,
        nombre,
        label,
        tipo,
        requerido,
        opciones,
        validacion,
        placeholder,
        descripcion,
        activo,
        created_at,
        updated_at
      FROM secretaria_campos_personalizados
      WHERE 1=1
    `

    const params: any[] = []

    if (activo !== undefined) {
      sql += ' AND activo = ?'
      params.push(activo === 'true' || activo === '1' ? 1 : 0)
    }

    if (tipo) {
      sql += ' AND tipo = ?'
      params.push(tipo)
    }

    sql += ' ORDER BY nombre ASC'

    const campos = await executeQuery(sql, params)

    // Formatear para frontend con parsing seguro
    const camposFormateados = (campos as any[]).map(campo => {
      // Parsear opciones de manera segura
      const opcionesParseadas = parseOpciones(campo.opciones);
      
      // Parsear validación de manera segura
      const validacionParseada = parseValidacion(campo.validacion);

      return {
        id: campo.id,
        codigo: campo.codigo,
        name: campo.nombre,
        label: campo.label,
        type: campo.tipo,
        required: campo.requerido === 1,
        opciones: opcionesParseadas,
        validacion: validacionParseada,
        placeholder: campo.placeholder,
        descripcion: campo.descripcion,
        activo: campo.activo === 1,
        created_at: campo.created_at,
        updated_at: campo.updated_at
      }
    })

    return {
      success: true,
      data: camposFormateados,
      total: camposFormateados.length
    }

  } catch (error: any) {
    console.error('Error al obtener campos personalizados:', error)
    throw createError({
      statusCode: 500,
      statusMessage: 'Error al obtener campos personalizados',
      data: { message: error.message }
    })
  }
})