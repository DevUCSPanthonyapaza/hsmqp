import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    // Consulta para obtener usuarios con sus roles
    const hermanos = await executeQuery(`
      SELECT 
        u.id,
        u.name as nombre_completo,
        u.email,
        u.pic_user as foto_perfil,
        u.active as activo,
        r.name as nombre_rol,
        r.description as descripcion_rol,
        CASE 
          WHEN r.name = 'admin' THEN 'Administrador'
          WHEN r.name = 'mayordomo' THEN 'Mayordomo'
          WHEN r.name = 'secretario' THEN 'Secretario'
          WHEN r.name = 'tesorero' THEN 'Tesorero'
          WHEN r.name = 'vocal' THEN 'Vocal'
          WHEN r.name = 'colaborador' THEN 'Colaborador'
          ELSE r.name
        END as cargo
      FROM users u
      LEFT JOIN roles r ON u.role_id = r.id
      WHERE u.active = 1
      ORDER BY 
        CASE 
          WHEN r.name = 'admin' THEN 1
          WHEN r.name = 'mayordomo' THEN 2
          WHEN r.name = 'secretario' THEN 3
          WHEN r.name = 'tesorero' THEN 4
          WHEN r.name = 'vocal' THEN 5
          ELSE 6
        END,
        u.name
    `)

    // Formatear la respuesta
    const hermanosFormateados = hermanos.map((hermano: any) => ({
      id: hermano.id,
      nombre_completo: hermano.nombre_completo,
      email: hermano.email,
      cargo: hermano.cargo || 'Colaborador',
      foto_perfil: hermano.foto_perfil,
      activo: hermano.activo === 1,
      rol: hermano.nombre_rol,
      descripcion_rol: hermano.descripcion_rol
    }))

    return {
      success: true,
      message: 'Hermanos obtenidos exitosamente',
      data: hermanosFormateados
    }

  } catch (error: any) {
    console.error('Error al obtener hermanos:', error)
    return {
      success: false,
      message: 'Error interno del servidor: ' + error.message
    }
  }
})