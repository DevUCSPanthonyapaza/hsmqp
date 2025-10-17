import { executeQuery } from '../../utils/database'
import type { EgresosResponse, FiltrosEgreso } from '~/shared/types/egresos'

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event);
    const { 
      limit = 10, 
      offset = 0, 
      fechaInicio, 
      fechaFin, 
      idproveedor, 
      tipo_documento, 
      serie, 
      numero,
      estado
    } = query;

    // Construir la consulta base con JOIN a proveedor
    let baseQuery = `
      SELECT 
        e.idegreso,
        e.idproveedor,
        e.tipo_documento,
        e.serie,
        e.numero,
        e.fecha,
        e.orden_compra,
        e.observaciones,
        e.subtotal,
        e.igv,
        e.total,
        e.moneda,
        e.estado,
        p.razon_social as proveedor_nombre,
        p.numero_documento as proveedor_documento
      FROM egreso e
      LEFT JOIN proveedor p ON e.idproveedor = p.id
      WHERE 1=1
    `;

    // Construir filtros
    const params = [];

    if (fechaInicio) {
      baseQuery += ' AND e.fecha >= ?';
      params.push(fechaInicio);
    }

    if (fechaFin) {
      baseQuery += ' AND e.fecha <= ?';
      params.push(fechaFin);
    }

    if (idproveedor) {
      baseQuery += ' AND e.idproveedor = ?';
      params.push(idproveedor);
    }

    if (tipo_documento) {
      baseQuery += ' AND e.tipo_documento = ?';
      params.push(tipo_documento);
    }

    if (serie) {
      baseQuery += ' AND e.serie LIKE ?';
      params.push(`%${serie}%`);
    }

    if (numero) {
      baseQuery += ' AND e.numero LIKE ?';
      params.push(`%${numero}%`);
    }

    if (estado) {
      baseQuery += ' AND e.estado = ?';
      params.push(estado);
    }

    // Consulta para contar el total
    const countQuery = `
      SELECT COUNT(*) as total 
      FROM egreso e
      LEFT JOIN proveedor p ON e.idproveedor = p.id
      WHERE 1=1
    `;
    
    let countQueryWithFilters = countQuery;
    const countParams = [];

    if (fechaInicio) {
      countQueryWithFilters += ' AND e.fecha >= ?';
      countParams.push(fechaInicio);
    }

    if (fechaFin) {
      countQueryWithFilters += ' AND e.fecha <= ?';
      countParams.push(fechaFin);
    }

    if (idproveedor) {
      countQueryWithFilters += ' AND e.idproveedor = ?';
      countParams.push(idproveedor);
    }

    if (tipo_documento) {
      countQueryWithFilters += ' AND e.tipo_documento = ?';
      countParams.push(tipo_documento);
    }

    if (serie) {
      countQueryWithFilters += ' AND e.serie LIKE ?';
      countParams.push(`%${serie}%`);
    }

    if (numero) {
      countQueryWithFilters += ' AND e.numero LIKE ?';
      countParams.push(`%${numero}%`);
    }

    if (estado) {
      countQueryWithFilters += ' AND e.estado = ?';
      countParams.push(estado);
    }

    // Consulta paginada
    const limitNum = Number(limit) || 10;
    const offsetNum = Number(offset) || 0;
    const paginatedQuery = baseQuery + ` ORDER BY e.fecha DESC LIMIT ${limitNum} OFFSET ${offsetNum}`;
    const paginatedParams = [...params];

    // Ejecutar consultas
    const countResults = await executeQuery(countQueryWithFilters, countParams);
    const results = await executeQuery(paginatedQuery, paginatedParams);

    // Formatear resultados
    const egresosFormateados = results.map((egreso: any) => ({
      idegreso: egreso.idegreso,
      idproveedor: egreso.idproveedor,
      proveedor: {
        razon_social: egreso.proveedor_nombre,
        numero_documento: egreso.proveedor_documento
      },
      tipo_documento: egreso.tipo_documento,
      serie: egreso.serie,
      numero: egreso.numero,
      fecha: egreso.fecha,
      orden_compra: egreso.orden_compra,
      observaciones: egreso.observaciones,
      subtotal: parseFloat(egreso.subtotal || 0),
      igv: parseFloat(egreso.igv || 0),
      total: parseFloat(egreso.total || 0),
      moneda: egreso.moneda,
      estado: egreso.estado,
    }));

    return {
      success: true,
      data: egresosFormateados,
      total: countResults[0]?.total || 0
    };

  } catch (error) {
    console.error('Error al obtener egresos:', error);
    return {
      success: false,
      message: 'Error interno del servidor'
    };
  }
});