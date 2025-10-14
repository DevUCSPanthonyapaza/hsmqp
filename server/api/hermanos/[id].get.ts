import { executeQuerySingle, executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')
    if (!id) return { success: false, message: 'ID requerido' }

    const auth = await executeQuerySingle('SELECT id, username, active FROM colegiado_auth WHERE id = ?', [id])
    if (!auth) return { success: false, message: 'Hermano no encontrado' }


    const data = await executeQuerySingle('SELECT * FROM colegiado_data WHERE colegiado_id = ?', [id])

    const asignaciones = await executeQuery(`
      SELECT a.id, a.cuadrilla_id, cu.nombre as cuadrilla_nombre
      FROM colegiado_asignaciones a
      LEFT JOIN colegiado_cuadrillas cu ON a.cuadrilla_id = cu.id
      WHERE a.colegiado_id = ? AND a.activa = 1
    `, [id])

    // sacramentos no está normalizado en una tabla en este esquema; devolver array vacío si no hay
    const sacrArray: boolean[] = []

    // obtener última actividad a partir de caja_ventapago.fecha_pago o venta.txtFECHA_DOCUMENTO
    const lastActivity = await executeQuerySingle(`
      SELECT MAX(fecha) as ultima FROM (
        SELECT fecha_pago as fecha FROM caja_ventapago WHERE idventa IN (SELECT idventa FROM venta WHERE idcliente = ?)
        UNION ALL
        SELECT txtFECHA_DOCUMENTO as fecha FROM venta WHERE idcliente = ?
        UNION ALL
        SELECT fecha_update as fecha FROM colegiado_data WHERE colegiado_id = ?
      ) t
    `, [id, id, id])

    const detalle = {
      id: auth.id,
      codigo: data?.codigo || '',
      nombre: `${data?.nombres || ''} ${data?.apellidos || ''}`.trim(),
      dni: data?.dni || '',
      telefono: data?.telefono || data?.celular || '',
      contacto: null,
      sacramentos: sacrArray,
      ultimaActividad: lastActivity?.ultima || null,
      cuadrilla: asignaciones && asignaciones.length ? asignaciones[0].cuadrilla_nombre : null,
      foto: data?.pic_user || null
    }

    return { success: true, data: detalle }
  } catch (err) {
    console.error('Error en /api/hermanos/[id]:', err)
    return { success: false, message: 'Error interno' }
  }
})
