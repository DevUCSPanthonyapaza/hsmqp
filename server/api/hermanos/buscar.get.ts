import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event)
    const q = (query.q as string) || ''

    if (!q || q.trim().length < 1) {
      return {
        success: false,
        message: 'Debe ingresar al menos 1 carácter para buscar',
        data: []
      }
    }

    const busqueda = q.trim()

    // Búsqueda dinámica por fragmentos de código o DNI incluyendo estado actual
    const hermanos: any = await executeQuery(
  `SELECT 
    cd.colegiado_id as id,
    cd.codigo as codigo_hermano,
    cd.nombres,
    cd.apellidos,
    CONCAT(cd.nombres, ' ', cd.apellidos) as nombre_completo,
    cd.dni as numero_documento,
    cd.email,
    cd.telefono,
    cd.celular,
    est.id as estado_id,
    est.codigo as estado_actual,
    cd.fecha_colegiacion as fecha_ingreso,
    GROUP_CONCAT(DISTINCT cc.nombre) as categorias
   FROM colegiado_data cd
   LEFT JOIN colegiado_asignaciones ca ON cd.colegiado_id = ca.colegiado_id
   LEFT JOIN colegiado_categorias cc ON ca.categoria_id = cc.id
   LEFT JOIN estados est ON ca.estado_id = est.id
   WHERE (
     cd.codigo LIKE ? 
     OR cd.dni LIKE ?
     OR CONCAT(cd.nombres, ' ', cd.apellidos) LIKE ?
   )
   AND cd.estado_actual IS NOT NULL
   GROUP BY cd.colegiado_id, estado_id
   ORDER BY 
     CASE 
       WHEN est.codigo = 'HABILITADO' THEN 1
       WHEN est.codigo = 'LICENCIA' THEN 2
       WHEN est.codigo = 'SUSPENDIDO' THEN 3
       WHEN est.codigo = 'SEPARADO' THEN 4
       WHEN est.codigo = 'FALLECIDO' THEN 5
       ELSE 6
     END ASC,
     cd.codigo ASC
   LIMIT 20`,
  [`%${busqueda}%`, `%${busqueda}%`, `%${busqueda}%`]
)

    if (!hermanos || hermanos.length === 0) {
      return {
        success: false,
        message: 'No se encontraron hermanos con ese criterio',
        data: []
      }
    }

    return {
      success: true,
      data: hermanos,
      total: hermanos.length
    }
  } catch (err) {
    console.error('Error en GET /api/hermanos/buscar:', err)
    return {
      success: false,
      message: 'Error al buscar hermano',
      data: []
    }
  }
})