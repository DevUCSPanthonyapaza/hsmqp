import { executeQuerySingle, executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')
    if (!id) return { success: false, message: 'ID requerido' }

    // Obtener datos principales del hermano
    const data = await executeQuerySingle('SELECT * FROM colegiado_data WHERE colegiado_id = ?', [id])
    if (!data) return { success: false, message: 'Hermano no encontrado' }

    // ✅ CORRECCIÓN: Obtener información del estado desde la tabla de estados usando estado__id
    let estadoInfo = null
    if (data.estado__id) {
      estadoInfo = await executeQuerySingle(
        'SELECT id, nombre, descripcion, tipo FROM estados WHERE id = ?',
        [data.estado__id]
      )
    }

    // Obtener asignaciones (cuadrillas y categorías)
    const asignaciones = await executeQuery(`
      SELECT 
        a.id, 
        a.cuadrilla_id, 
        cu.nombre as cuadrilla_nombre,
        cu.numero_cuadrilla,
        a.categoria_id,
        cc.nombre as categoria_nombre,
        cc.denominacion as categoria_denominacion
      FROM colegiado_asignaciones a
      LEFT JOIN colegiado_cuadrillas cu ON a.cuadrilla_id = cu.id
      LEFT JOIN colegiado_categorias cc ON a.categoria_id = cc.id
      WHERE a.colegiado_id = ? AND a.activa = 1
    `, [id])

    // Obtener documentos
    const documentos = await executeQuery(`
      SELECT tipo_documento, nombre_archivo, ruta_archivo, fecha_subida, estado
      FROM colegiado_documentos
      WHERE colegiado_id = ?
      ORDER BY fecha_subida DESC
    `, [id])

    // Obtener última actividad
    const lastActivity = await executeQuerySingle(`
      SELECT created_at as ultima FROM colegiado_data WHERE colegiado_id = ?
    `, [id])

    // Preparar datos de respuesta
    const detalle = {
      id: data.colegiado_id,
      colegiado_id: data.colegiado_id,
      codigo: data.codigo || '',
      codigo_hermano: data.codigo || '',
      nombres: data.nombres || '',
      apellidos: data.apellidos || '',
      nombre: `${data.nombres || ''} ${data.apellidos || ''}`.trim(),
      dni: data.dni || '',
      email: data.email || '',
      telefono: data.telefono || data.celular || '',
      celular: data.celular || '',
      direccion: data.direccion || '',
      distrito: data.distrito_nacimiento || '',
      provincia: data.provincia_nacimiento || '',
      departamento: data.region_nacimiento || '',
      fecha_nacimiento: data.fecha_nacimiento || null,
      lugar_nacimiento: data.lugar_nacimiento || '',
      estado_civil: data.estado_civil || '',
      profesion: data.profesion || '',
      ocupacion: data.ocupacion || '',
      grupo_sanguineo: data.grupo_sanguineo || '',
      
      // ✅ CORRECCIÓN: Estado desde estado__id
      estado: estadoInfo?.nombre || data.estado || '',
      estado_id: data.estado__id || null,
      estado_info: estadoInfo || null,
      
      // Asignaciones
      cuadrillas: asignaciones.filter((a: any) => a.cuadrilla_id).map((a: any) => ({
        id: a.cuadrilla_id,
        nombre: a.cuadrilla_nombre,
        numero: a.numero_cuadrilla
      })),
      categorias: asignaciones.filter((a: any) => a.categoria_id).map((a: any) => ({
        id: a.categoria_id,
        nombre: a.categoria_nombre,
        denominacion: a.categoria_denominacion
      })),
      cuadrilla: asignaciones.find((a: any) => a.cuadrilla_id)?.cuadrilla_nombre || null,
      
      // Foto
      foto: data.pic_user || null,
      pic_user: data.pic_user || null,
      
      // Documentos
      documentos: documentos || [],
      
      // Contacto de emergencia
      contacto_emergencia_nombre: data.contacto_emergencia_nombre || '',
      telefono_emergencia: data.telefono_emergencia || '',
      parentesco_emergencia: data.parentesco_emergencia || '',
      contactoEmergencia: {
        nombre: data.contacto_emergencia_nombre || 'No especificado',
        telefono: data.telefono_emergencia || 'No especificado',
        parentesco: data.parentesco_emergencia || ''
      },
      
      // Información religiosa
      participa_parroquia: data.participa_parroquia || 0,
      nombre_parroquia: data.nombre_parroquia || '',
      miembro_comunidad: data.miembro_comunidad || 0,
      nombre_comunidad: data.nombre_comunidad || '',
      sacramentos_recibidos: data.sacramentos_recibidos || [],
      
      // Metadata
      ultimaActividad: lastActivity?.ultima || data.created_at || null,
      created_at: data.created_at || null,
      fecha_registro: data.created_at || null
    }

    console.log('📊 Datos del hermano cargados:', {
      id: detalle.id,
      estado_id: detalle.estado_id,
      estado: detalle.estado,
      estado_info: detalle.estado_info
    })

    return { success: true, data: detalle }
  } catch (err) {
    console.error('Error en /api/hermanos/[id]:', err)
    return { success: false, message: 'Error interno' }
  }
})