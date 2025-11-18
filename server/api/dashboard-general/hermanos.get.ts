// api/dashboard-general/hermanos.get.ts - VERSIÓN CORREGIDA
import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event)
    const { search, page = 1, limit = 10 } = query

    let searchCondition = ''
    if (search) {
      searchCondition = `AND (cd.nombres LIKE '%${search}%' OR cd.apellidos LIKE '%${search}%' OR cd.dni LIKE '%${search}%')`
    }

    const offset = (Number(page) - 1) * Number(limit)

    // Estadísticas de hermanos - VERSIÓN CORREGIDA
    const statsQuery = `
      SELECT 
        COUNT(*) as total,
        SUM(CASE WHEN MONTH(cd.created_at) = MONTH(CURRENT_DATE()) THEN 1 ELSE 0 END) as nuevos_este_mes,
        SUM(CASE WHEN cd.estado__id = '7056462c-a9d0-11f0-8610-010f4b4a9301' THEN 1 ELSE 0 END) as suspendidos,
        SUM(CASE WHEN cd.estado__id = '70561e18-a9d0-11f0-8610-010f4b4a9301' THEN 1 ELSE 0 END) as activos
      FROM colegiado_data cd
      WHERE 1=1 ${searchCondition}
    `

    const statsResult = await executeQuery(statsQuery)

    // Lista de hermanos - VERSIÓN CORREGIDA
    const hermanosQuery = `
      SELECT 
        cd.colegiado_id,
        cd.nombres,
        cd.apellidos,
        cd.email,
        cd.dni,
        e.nombre as estado,
        e.codigo as estado_codigo,
        cd.created_at as fecha_ingreso,
        (SELECT cc.nombre 
        FROM colegiado_asignaciones ca 
        LEFT JOIN colegiado_categorias cc ON ca.categoria_id = cc.id 
        WHERE ca.colegiado_id = cd.colegiado_id AND ca.activa = 1 
        LIMIT 1) as cuadrilla,
        CONCAT(SUBSTRING(cd.nombres, 1, 1), SUBSTRING(cd.apellidos, 1, 1)) as iniciales
      FROM colegiado_data cd
      LEFT JOIN estados e ON cd.estado__id = e.id
      WHERE 1=1 ${searchCondition}
      ORDER BY cd.created_at DESC
      LIMIT ${limit} OFFSET ${offset}
    `

    const hermanosResult = await executeQuery(hermanosQuery)

    const hermanosConEstado = hermanosResult.map((hermano: any) => {
      // Determinar clase CSS basado en el estado
      let estadoClase = 'bg-gray-100 text-gray-800'
      switch (hermano.estado_codigo) {
        case 'HABILITADO':
          estadoClase = 'bg-green-100 text-green-800'
          break
        case 'LICENCIA':
          estadoClase = 'bg-blue-100 text-blue-800'
          break
        case 'SUSPENDIDO':
          estadoClase = 'bg-amber-100 text-amber-800'
          break
        case 'SEPARADO':
        case 'INACTIVO':
          estadoClase = 'bg-orange-100 text-orange-800'
          break
        case 'EXPULSADO':
        case 'RETIRADO':
          estadoClase = 'bg-red-100 text-red-800'
          break
        case 'FALLECIDO':
          estadoClase = 'bg-gray-100 text-gray-800'
          break
      }

      return {
        ...hermano,
        estadoClase,
        ultimo_pago: 'Por implementar', // Temporal hasta tener datos reales
        fecha_ingreso: hermano.fecha_ingreso ? 
          new Date(hermano.fecha_ingreso).toLocaleDateString('es-PE') : 'Sin fecha'
      }
    })

    return {
      success: true,
      data: {
        hermanosStats: {
          total: statsResult[0]?.total || 0,
          nuevosEsteMes: statsResult[0]?.nuevos_este_mes || 0,
          conDeuda: statsResult[0]?.suspendidos || 0, // Usando suspendidos como proxy temporal
          activos: statsResult[0]?.activos || 0
        },
        listaHermanos: hermanosConEstado,
        pagination: {
          page: Number(page),
          limit: Number(limit),
          total: statsResult[0]?.total || 0
        }
      }
    }

  } catch (error: any) {
    console.error('Error en datos de hermanos:', error)
    return {
      success: false,
      message: 'Error al cargar datos de hermanos',
      error: error.message
    }
  }
})