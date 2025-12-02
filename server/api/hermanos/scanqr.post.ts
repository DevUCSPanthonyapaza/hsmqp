// api/hermanos/scanqr.post.ts
import { executeQuery, executeQuerySingle } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const body = await readBody(event)
    const codigo_qr = body.codigo_qr
    
    console.log('Código QR recibido en POST:', codigo_qr)
    
    if (!codigo_qr) {
      return {
        success: false,
        message: 'El código QR es requerido',
        data: null
      }
    }

    console.log('Buscando hermano con código QR:', codigo_qr)

    // Consulta corregida basada en la estructura real de la base de datos
    const sql = `
      SELECT 
        cd.colegiado_id,
        cd.codigo,
        cd.dni,
        CONCAT(cd.nombres, ' ', cd.apellidos) AS nombre_completo,
        cd.nombres,
        cd.apellidos,
        cd.foto_perfil,
        cd.estado_actual,
        cd.email,
        cd.celular,
        cd.fecha_ingreso,
        cd.fecha_ultimo_pago,
        cd.deuda_acumulada,
        cd.categoria_principal_id,
        cd.estado__id,
        cd.users_id,
        
        -- Información del estado desde la tabla estados
        e.nombre AS estado_nombre,
        e.descripcion AS estado_descripcion,
        e.tipo AS estado_tipo,
        e.permite_actividades AS estado_permite_actividades,
        e.requiere_justificacion AS estado_requiere_justificacion,
        
        -- Información de categorías activas
        (SELECT GROUP_CONCAT(DISTINCT cc.nombre SEPARATOR ', ') 
         FROM colegiado_asignaciones ca 
         JOIN colegiado_categorias cc ON ca.categoria_id = cc.id 
         WHERE ca.colegiado_id = cd.colegiado_id 
           AND ca.activa = 1
           AND ca.fecha_fin IS NULL
        ) AS categorias,
        
        -- Categoría principal
        (SELECT cc.nombre 
         FROM colegiado_categorias cc 
         WHERE cc.id = cd.categoria_principal_id
        ) AS categoria_principal_nombre,
        
        -- Información de cuadrilla activa
        (SELECT cq.nombre 
         FROM colegiado_asignaciones ca 
         JOIN colegiado_cuadrillas cq ON ca.cuadrilla_id = cq.id 
         WHERE ca.colegiado_id = cd.colegiado_id 
           AND ca.activa = 1 
           AND ca.fecha_fin IS NULL
         LIMIT 1
        ) AS cuadrilla_nombre,
        
        -- Número de cuadrilla
        (SELECT cq.numero_cuadrilla 
         FROM colegiado_asignaciones ca 
         JOIN colegiado_cuadrillas cq ON ca.cuadrilla_id = cq.id 
         WHERE ca.colegiado_id = cd.colegiado_id 
           AND ca.activa = 1 
           AND ca.fecha_fin IS NULL
         LIMIT 1
        ) AS cuadrilla_numero,
        
        -- Información de instrumento
        (SELECT ci.nombre 
         FROM colegiado_asignaciones ca 
         JOIN colegiado_instrumentos ci ON ca.instrumento_id = ci.id 
         WHERE ca.colegiado_id = cd.colegiado_id 
           AND ca.activa = 1 
           AND ca.fecha_fin IS NULL
         LIMIT 1
        ) AS instrumento_nombre,

        -- Rol específico actual
        (SELECT ca.rol_especifico 
         FROM colegiado_asignaciones ca 
         WHERE ca.colegiado_id = cd.colegiado_id 
           AND ca.activa = 1 
           AND ca.fecha_fin IS NULL
         LIMIT 1
        ) AS rol_especifico,

        -- Verificar si tiene asignaciones activas
        EXISTS (
          SELECT 1 
          FROM colegiado_asignaciones ca 
          WHERE ca.colegiado_id = cd.colegiado_id 
            AND ca.activa = 1 
            AND ca.fecha_fin IS NULL
        ) AS tiene_asignaciones_activas,

        -- Determinar estado financiero basado en deuda
        CASE 
          WHEN cd.deuda_acumulada > 0 THEN 'CON_DEUDA'
          ELSE 'AL_DIA'
        END AS estado_financiero,

        -- Determinar si está habilitado para actividades
        CASE 
          WHEN e.permite_actividades = 1 AND cd.deuda_acumulada <= 0 THEN 'HABILITADO'
          WHEN e.permite_actividades = 1 AND cd.deuda_acumulada > 0 THEN 'HABILITADO_CON_DEUDA'
          WHEN e.permite_actividades = 0 THEN 'NO_HABILITADO'
          ELSE 'PENDIENTE_VERIFICACION'
        END AS estado_operativo

      FROM colegiado_data cd
      LEFT JOIN estados e ON e.id = cd.estado__id
      WHERE cd.estado_actual != 'eliminado' and (cd.codigo = ? 
         OR cd.dni = ?
         OR cd.colegiado_id = ?
         OR cd.users_id = ?)
    `

    const params = [codigo_qr, codigo_qr, codigo_qr, codigo_qr]
    const hermano = await executeQuerySingle(sql, params)
    console.log('Hermano encontrado:', hermano)
    
    if (!hermano) {
      return {
        success: false,
        message: 'Hermano no encontrado',
        data: null
      }
    }

    // Formatear la respuesta con los campos reales
    const response = {
      // Información básica
      id: hermano.colegiado_id,
      codigo: hermano.codigo,
      dni: hermano.dni,
      nombre_completo: hermano.nombre_completo,
      nombres: hermano.nombres,
      apellidos: hermano.apellidos,
      foto_perfil: hermano.foto_perfil,
      email: hermano.email,
      celular: hermano.celular,
      
      // Información de estado
      estado: hermano.estado_actual,
      estado_display: hermano.estado_nombre || hermano.estado_actual,
      estado_tipo: hermano.estado_tipo,
      descripcion_estado: hermano.estado_descripcion || 'Estado actual del hermano',
      permite_actividades: Boolean(hermano.estado_permite_actividades),
      requiere_justificacion: Boolean(hermano.estado_requiere_justificacion),
      
      // Información de categorías y asignaciones
      categoria_principal: hermano.categoria_principal_nombre,
      categorias: hermano.categorias ? hermano.categorias.split(', ') : [],
      cuadrilla: hermano.cuadrilla_nombre,
      cuadrilla_numero: hermano.cuadrilla_numero,
      instrumento: hermano.instrumento_nombre,
      rol_especifico: hermano.rol_especifico,
      tiene_asignaciones_activas: Boolean(hermano.tiene_asignaciones_activas),
      
      // Información financiera
      fecha_ingreso: hermano.fecha_ingreso,
      fecha_ultimo_pago: hermano.fecha_ultimo_pago,
      deuda_acumulada: parseFloat(hermano.deuda_acumulada) || 0,
      estado_financiero: hermano.estado_financiero,
      
      // Estado operativo calculado
      estado_operativo: hermano.estado_operativo,
      habilitado_para_eventos: ['HABILITADO', 'HABILITADO_CON_DEUDA'].includes(hermano.estado_operativo),
      
      // IDs de referencia
      categoria_principal_id: hermano.categoria_principal_id,
      estado_id: hermano.estado__id,
      users_id: hermano.users_id
    }

    console.log('Hermano verificado:', {
      nombre: response.nombre_completo,
      codigo: response.codigo,
      estado: response.estado,
      estado_operativo: response.estado_operativo,
      habilitado: response.habilitado_para_eventos
    })

    return {
      success: true,
      message: 'Hermano verificado correctamente',
      data: response
    }

  } catch (error: any) {
    console.error('Error en /api/hermanos/scanqr:', error)
    return {
      success: false,
      message: 'Error interno del servidor: ' + error.message,
      data: null
    }
  }
})