// api/dashboard-general/documentos.get.ts - VERSIÓN CORREGIDA
import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    // Estadísticas de documentos - VERSIÓN CORREGIDA
    const statsQuery = `
      SELECT 
        -- Total documentos
        COUNT(*) as total,
        
        -- Pendientes (borrador + en proceso)
        SUM(CASE WHEN estado IN ('borrador', 'proceso') THEN 1 ELSE 0 END) as pendientes,
        
        -- Completados
        SUM(CASE WHEN estado = 'completado' THEN 1 ELSE 0 END) as completados,
        
        -- Rechazados
        SUM(CASE WHEN estado = 'rechazado' THEN 1 ELSE 0 END) as rechazados,
        
        -- En revisión
        SUM(CASE WHEN estado = 'revision' THEN 1 ELSE 0 END) as en_revision
      FROM secretaria_documentos
      WHERE estado IS NOT NULL
    `

    const statsResult = await executeQuery(statsQuery)

    // Documentos por tipo - VERSIÓN CORREGIDA
    const tiposQuery = `
      SELECT 
        COALESCE(sdt.nombre, 'Sin tipo') as tipo,
        COUNT(sd.id) as cantidad,
        COALESCE(sdt.color, 'gray') as color,
        COALESCE(sdt.icono, '📄') as icono
      FROM secretaria_documentos sd
      LEFT JOIN secretaria_documentos_tipos sdt ON sd.documento_tipo_id = sdt.id
      GROUP BY sdt.nombre, sdt.color, sdt.icono
      ORDER BY cantidad DESC
      LIMIT 6
    `

    const tiposResult = await executeQuery(tiposQuery)

    const totalDocumentos = statsResult[0]?.total || 1 // Evitar división por cero

    const documentosPorTipo = tiposResult.map((tipo: any, index: number) => ({
      tipo: tipo.tipo,
      descripcion: `Documentos de ${tipo.tipo}`,
      cantidad: tipo.cantidad,
      porcentaje: Math.round((tipo.cantidad / totalDocumentos) * 100),
      color: `bg-${tipo.color}-100`,
      icono: tipo.icono
    }))

    // Documentos recientes - VERSIÓN CORREGIDA
    const recientesQuery = `
      SELECT 
        sd.id,
        sd.titulo as nombre,
        sd.fecha_solicitud as fecha,
        sd.estado,
        sd.prioridad,
        sdt.nombre as tipo_documento,
        sd.solicitante_nombre
      FROM secretaria_documentos sd
      LEFT JOIN secretaria_documentos_tipos sdt ON sd.documento_tipo_id = sdt.id
      ORDER BY sd.fecha_solicitud DESC, sd.created_at DESC
      LIMIT 8
    `

    const recientesResult = await executeQuery(recientesQuery)

    const documentosRecientes = recientesResult.map((doc: any) => {
      let estadoClase = 'bg-gray-100 text-gray-800'
      let prioridadClase = ''
      
      // Clase CSS para estado
      switch (doc.estado) {
        case 'completado':
          estadoClase = 'bg-green-100 text-green-800'
          break
        case 'proceso':
          estadoClase = 'bg-blue-100 text-blue-800'
          break
        case 'revision':
          estadoClase = 'bg-amber-100 text-amber-800'
          break
        case 'borrador':
          estadoClase = 'bg-gray-100 text-gray-800'
          break
        case 'rechazado':
          estadoClase = 'bg-red-100 text-red-800'
          break
      }

      // Clase CSS para prioridad
      switch (doc.prioridad) {
        case 'alta':
          prioridadClase = 'text-red-600'
          break
        case 'media':
          prioridadClase = 'text-amber-600'
          break
        case 'baja':
          prioridadClase = 'text-green-600'
          break
        default:
          prioridadClase = 'text-gray-600'
      }

      return {
        ...doc,
        fecha: new Date(doc.fecha).toLocaleDateString('es-PE'),
        estadoClase,
        prioridadClase,
        tipo: doc.tipo_documento || 'General'
      }
    })

    // Lista completa de documentos - VERSIÓN CORREGIDA
    const listaQuery = `
      SELECT 
        sd.id,
        sd.codigo,
        sd.titulo as nombre,
        sd.folio as numero,
        sdt.nombre as tipo,
        sd.fecha_solicitud as fecha,
        sd.solicitante_nombre as remitente,
        sd.estado,
        sd.prioridad,
        sd.progreso_porcentaje,
        sd.fecha_vencimiento
      FROM secretaria_documentos sd
      LEFT JOIN secretaria_documentos_tipos sdt ON sd.documento_tipo_id = sdt.id
      ORDER BY sd.fecha_solicitud DESC, sd.created_at DESC
      LIMIT 15
    `

    const listaResult = await executeQuery(listaQuery)

    const listaDocumentos = listaResult.map((doc: any) => {
      let estadoClase = 'bg-gray-100 text-gray-800'
      let estadoTexto = doc.estado
      
      // Mapear estados a texto legible y clases CSS
      switch (doc.estado) {
        case 'completado':
          estadoClase = 'bg-green-100 text-green-800'
          estadoTexto = 'Completado'
          break
        case 'proceso':
          estadoClase = 'bg-blue-100 text-blue-800'
          estadoTexto = 'En Proceso'
          break
        case 'revision':
          estadoClase = 'bg-amber-100 text-amber-800'
          estadoTexto = 'En Revisión'
          break
        case 'borrador':
          estadoClase = 'bg-gray-100 text-gray-800'
          estadoTexto = 'Borrador'
          break
        case 'rechazado':
          estadoClase = 'bg-red-100 text-red-800'
          estadoTexto = 'Rechazado'
          break
      }

      return {
        ...doc,
        fecha: new Date(doc.fecha).toLocaleDateString('es-PE'),
        fecha_vencimiento: doc.fecha_vencimiento ? 
          new Date(doc.fecha_vencimiento).toLocaleDateString('es-PE') : 'Sin fecha',
        estado: estadoTexto,
        estadoClase,
        progreso_porcentaje: doc.progreso_porcentaje || 0,
        numero: doc.numero || doc.codigo || 'Sin número'
      }
    })

    return {
      success: true,
      data: {
        documentosStats: {
          total: statsResult[0]?.total || 0,
          pendientes: statsResult[0]?.pendientes || 0,
          aprobados: statsResult[0]?.completados || 0,
          rechazados: statsResult[0]?.rechazados || 0,
          enRevision: statsResult[0]?.en_revision || 0
        },
        documentosPorTipo,
        documentosRecientes,
        listaDocumentos
      }
    }

  } catch (error: any) {
    console.error('Error en datos de documentos:', error)
    
    // Datos por defecto en caso de error
    return {
      success: true,
      data: {
        documentosStats: {
          total: 0,
          pendientes: 0,
          aprobados: 0,
          rechazados: 0,
          enRevision: 0
        },
        documentosPorTipo: [],
        documentosRecientes: [
          {
            id: '1',
            nombre: 'Sistema de documentos',
            fecha: new Date().toLocaleDateString('es-PE'),
            estado: 'proceso',
            estadoClase: 'bg-blue-100 text-blue-800',
            tipo: 'Sistema',
            solicitante_nombre: 'Administrador'
          }
        ],
        listaDocumentos: []
      }
    }
  }
})