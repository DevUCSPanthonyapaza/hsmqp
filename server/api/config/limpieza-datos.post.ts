import { executeQuery } from '../../utils/database'
import { verifyPassword } from '../../utils/auth'
import jwt from 'jsonwebtoken'

export default defineEventHandler(async (event) => {
  try {
    // Verificar autenticación - SOPORTAR JWT
    console.log('🔐 Verificando autenticación para limpieza de datos...')
    
    const authHeader = getHeader(event, 'authorization')
    console.log('🔐 Authorization Header recibido:', authHeader?.substring(0, 50) + '...')

    if (!authHeader || !authHeader.startsWith('Bearer ')) {
      throw createError({
        statusCode: 401,
        message: 'Token de autorización requerido'
      })
    }

    const token = authHeader.substring(7)
    
    let currentUser: any = null
    let userId: string = ''
    let roleName: string = ''
    
    // INTENTAR 1: Verificar usando la misma función que usa /api/auth/me
    console.log('🔐 Usando getUserByToken para verificación...')
    
    // Importar la función getUserByToken que ya usas en otros endpoints
    const { getUserByToken } = await import('../../utils/auth')
    const user = await getUserByToken(token)
    
    if (!user) {
      console.error('❌ Token inválido según getUserByToken')
      
      // INTENTAR 2: Verificar como token de sesión tradicional (fallback)
      const userResult = await executeQuery<any[]>(`
        SELECT u.id, u.username, u.email, u.name, r.name as role_name
        FROM users u
        JOIN roles r ON u.role_id = r.id
        JOIN user_sessions us ON u.id = us.user_id 
        WHERE us.token_hash = SHA2(?, 256) 
          AND us.expires_at > NOW()
          AND u.active = 1
      `, [token])
      
      if (!userResult || userResult.length === 0) {
        throw createError({
          statusCode: 401,
          message: 'Token inválido o expirado'
        })
      }
      
      currentUser = userResult[0]
      roleName = currentUser.role_name
      console.log('🔐 Usuario encontrado vía sesión:', currentUser.name, 'Rol:', roleName)
    } else {
      currentUser = user
      roleName = user.role?.name || ''
      userId = user.id
      console.log('🔐 Usuario encontrado vía JWT:', currentUser.name, 'Rol:', roleName, 'ID:', userId)
    }

    // Verificar si es Superadministrador o Administrador
    const allowedRoles = ['Superadministrador', 'admin', 'Administrador', 'superadmin']
    if (!allowedRoles.includes(roleName)) {
      throw createError({
        statusCode: 403,
        message: 'Acceso denegado. Solo administradores pueden ejecutar limpieza.'
      })
    }

    // Verificar contraseña en el body
    const body = await readBody(event)
    const { confirmPassword } = body

    if (!confirmPassword) {
      throw createError({
        statusCode: 400,
        message: 'Debe confirmar con su contraseña'
      })
    }

    // Verificar contraseña
    const [userWithPassword]: any = await executeQuery(
      'SELECT password FROM users WHERE id = ?',
      [currentUser.id]
    )

    if (!userWithPassword) {
      throw createError({
        statusCode: 404,
        message: 'Usuario no encontrado'
      })
    }

    // Usar la función de verificación de contraseña existente
    const isPasswordValid = await verifyPassword(confirmPassword, userWithPassword.password)

    if (!isPasswordValid) {
      throw createError({
        statusCode: 401,
        message: 'Contraseña incorrecta'
      })
    }

    // ============================================
    // EJECUTAR LIMPIEZA COMPLETA DE LA BASE DE DATOS
    // ============================================

    console.log(`🚀 Iniciando limpieza de datos por: ${currentUser.name} (${roleName})`)

    // Deshabilitar restricciones temporalmente
    await executeQuery('SET FOREIGN_KEY_CHECKS = 0;')
    await executeQuery('SET SQL_SAFE_UPDATES = 0;')

    // ============================================
    // 1. ELIMINAR LOGS Y AUDITORÍA (primero)
    // ============================================
    console.log('🧹 Limpiando logs y auditoría...')
    await executeQuery('TRUNCATE TABLE actividades_log;')
    await executeQuery('TRUNCATE TABLE audit_logs;')
    await executeQuery('TRUNCATE TABLE fiscalizacion_actividades;')
    await executeQuery('TRUNCATE TABLE notificaciones;')

    // ============================================
    // 2. ELIMINAR SECRETARÍA (orden inverso por dependencias)
    // ============================================
    console.log('📄 Limpiando secretaría...')
    
    // Primero tablas que dependen de otras
    await executeQuery('DELETE FROM secretaria_documentos_anexos_estados;')
    await executeQuery('DELETE FROM secretaria_documentos_adjuntos;')
    await executeQuery('DELETE FROM secretaria_documentos_anexos;')
    await executeQuery('DELETE FROM secretaria_documentos_aprobaciones;')
    await executeQuery('DELETE FROM secretaria_documentos_campos;')
    await executeQuery('DELETE FROM secretaria_documentos_comentarios;')
    await executeQuery('DELETE FROM secretaria_documentos_firmas;')
    await executeQuery('DELETE FROM secretaria_documentos_notificaciones;')
    await executeQuery('DELETE FROM secretaria_documentos_historial;')
    await executeQuery('DELETE FROM secretaria_documentos_pasos;')
    
    // Tablas específicas
    await executeQuery('DELETE FROM secretaria_eventos;')
    await executeQuery('DELETE FROM secretaria_ingresos_hermanos;')
    await executeQuery('DELETE FROM secretaria_requerimientos_compra;')
    await executeQuery('DELETE FROM secretaria_estadisticas;')
    
    // Finalmente documentos
    await executeQuery('DELETE FROM secretaria_documentos;')
    
    // Campos documento
    await executeQuery('DELETE FROM secretaria_campos_documentos;')

    // ============================================
    // 3. ELIMINAR FISCALIZACIÓN
    // ============================================
    console.log('⚖️ Limpiando fiscalización...')
    await executeQuery('DELETE FROM fiscalizacion_comentarios_revocaciones;')
    await executeQuery('DELETE FROM fiscalizacion_evidencias;')
    await executeQuery('DELETE FROM fiscalizacion_seguimientos;')
    await executeQuery('DELETE FROM fiscalizacion_historial_sanciones;')
    await executeQuery('DELETE FROM fiscalizacion_sanciones;')
    await executeQuery('DELETE FROM fiscalizacion_revocaciones;')
    await executeQuery('DELETE FROM fiscalizacion_casos;')
    await executeQuery('DELETE FROM fiscalizacion_notificaciones;')

    // ============================================
    // 4. ELIMINAR EVENTOS
    // ============================================
    console.log('🎉 Limpiando eventos...')
    await executeQuery('DELETE FROM eventos_asistencias;')
    await executeQuery('DELETE FROM eventos_requisitos;')
    await executeQuery('DELETE FROM eventos_solicitudes;')
    await executeQuery('DELETE FROM salones_reservas;')
    await executeQuery('DELETE FROM eventos;')

    // ============================================
    // 5. ELIMINAR CONTABILIDAD/INGRESOS
    // ============================================
    console.log('💰 Limpiando contabilidad e ingresos...')
    
    // Dependencias de ingreso
    await executeQuery('DELETE FROM ingreso_detalle_hermano;')
    await executeQuery('DELETE FROM ingreso_detalle;')
    await executeQuery('DELETE FROM hermano_cuota;')
    
    // Egresos
    await executeQuery('DELETE FROM pago_egreso;')
    await executeQuery('DELETE FROM detalle_egreso;')
    await executeQuery('DELETE FROM egreso_solicitudes_documentos;')
    await executeQuery('DELETE FROM egreso_solicitudes;')
    await executeQuery('DELETE FROM egreso;')
    
    // Ingresos
    await executeQuery('DELETE FROM ingreso_solicitudes_aprobacion;')
    await executeQuery('DELETE FROM ingreso;')

    // ============================================
    // 6. ELIMINAR VENTAS
    // ============================================
    console.log('🛒 Limpiando ventas...')
    await executeQuery('DELETE FROM venta_detalle;')
    await executeQuery('DELETE FROM caja_ventapago;')
    await executeQuery('DELETE FROM venta;')

    // ============================================
    // 7. ELIMINAR INVENTARIO
    // ============================================
    console.log('📦 Limpiando inventario...')
    await executeQuery('DELETE FROM inventario_movimientos;')
    await executeQuery('DELETE FROM inventario;')

    // ============================================
    // 8. ELIMINAR COLEGIADOS (datos transaccionales)
    // ============================================
    console.log('👥 Limpiando datos de colegiados...')
    await executeQuery('DELETE FROM colegiado_asignaciones;')
    await executeQuery('DELETE FROM colegiado_documentos;')
    await executeQuery('DELETE FROM colegiado_deportes;')
    await executeQuery('DELETE FROM colegiado_estados;')
    await executeQuery('DELETE FROM colegiado_estudios;')
    await executeQuery('DELETE FROM colegiado_familia;')
    await executeQuery('DELETE FROM colegiado_residencia;')
    await executeQuery('DELETE FROM colegiado_trabajo;')
    await executeQuery('DELETE FROM colegiado_colegiacion;')
    await executeQuery('DELETE FROM colegiado_auth;')
    await executeQuery('DELETE FROM colegiado_data;')
    await executeQuery('DELETE FROM colegiado_estado;')

    // ============================================
    // 9. ELIMINAR DOCUMENTOS/REQUERIMIENTOS
    // ============================================
    console.log('📝 Limpiando documentos varios...')
    await executeQuery('DELETE FROM documentos_emitidos;')
    await executeQuery('DELETE FROM documentos_recibidos;')
    await executeQuery('DELETE FROM requerimientos;')

    // ============================================
    // 10. ELIMINAR CLIENTES/PROVEEDORES (datos de prueba)
    // ============================================
    console.log('🏢 Limpiando clientes y proveedores...')
    await executeQuery('DELETE FROM cliente;')
    await executeQuery('DELETE FROM proveedor;')
    await executeQuery('DELETE FROM empresa;')




    // ============================================
    // 14. CREAR USUARIO ADMIN POR DEFECTO (si no existe)
    // ============================================
    console.log('👑 Verificando usuario admin...')
    const adminExists = await executeQuery<any[]>(
      'SELECT id FROM users WHERE username = ? OR email = ?',
      ['admin', 'admin@hsmaqp.pe']
    )
    
    if (!adminExists || adminExists.length === 0) {
      console.log('👤 Creando usuario admin por defecto...')
      const adminId = '00000000-0000-0000-0000-000000000001'
      const hashedPassword = '$2b$10$DefaultPasswordHashHere' // Cambiar por hash real
      
      await executeQuery(`
        INSERT INTO users (id, username, email, password, name, role_id, active, email_verified, created_at, updated_at)
        VALUES (?, 'admin', 'admin@hsmaqp.pe', ?, 'Administrador', 
                (SELECT id FROM roles WHERE name = 'Superadministrador' LIMIT 1), 
                1, 1, NOW(), NOW())
        ON DUPLICATE KEY UPDATE updated_at = NOW()
      `, [adminId, hashedPassword])
    }

    // ============================================
    // 15. RESTAURAR RESTRICCIONES
    // ============================================
    console.log('✅ Restaurando restricciones de base de datos...')
    await executeQuery('SET FOREIGN_KEY_CHECKS = 1;')
    await executeQuery('SET SQL_SAFE_UPDATES = 1;')

    // ============================================
    // 16. REGISTRAR LA ACCIÓN EN LOG (FIXED: añadiendo entidad_tipo)
    // ============================================
    const ipAddress = event.node.req.headers['x-forwarded-for'] || 
                      event.node.req.headers['x-real-ip'] || 
                      event.node.req.socket?.remoteAddress || 
                      'desconocido'

    await executeQuery(
      `INSERT INTO actividades_log 
       (id, usuario_id, usuario_nombre, tabla, accion, entidad_tipo, descripcion, ip_address, created_at) 
       VALUES (UUID(), ?, ?, 'sistema', 'limpieza_datos', 'sistema', ?, ?, NOW())`,
      [currentUser.id, currentUser.name, 'Limpieza completa de datos transaccionales ejecutada', ipAddress]
    )

    // ============================================
    // 17. VERIFICAR RESULTADOS
    // ============================================
    console.log('📊 Verificando resultados de limpieza...')
    const tablesWithData = await executeQuery<any[]>(`
      SELECT TABLE_NAME, TABLE_ROWS 
      FROM information_schema.TABLES 
      WHERE TABLE_SCHEMA = DATABASE() 
        AND TABLE_TYPE = 'BASE TABLE'
        AND TABLE_ROWS > 0
      ORDER BY TABLE_ROWS DESC
    `)

    const tablesCleaned = tablesWithData.filter(table => 
      !['users', 'roles', 'config', 'configuracion_sistema', 'configuracion_sistema_secretaria',
        'correlativos', 'tipo_documento_ingreso', 'tipo_documento_egreso', 'documentos_tipos',
        'requerimientos_tipos', 'evento_tipo', 'secretaria_documentos_tipos', 
        'secretaria_documentos_tipos_anexos', 'secretaria_flujos_tipos', 
        'secretaria_flujos_pasos', 'secretaria_campos_personalizados', 
        'secretaria_flujos_aprobadores', 'fiscalizacion_tipos_sancion', 
        'fiscalizacion_configuraciones', 'egreso_categorias', 'concepto_egreso', 
        'conceptos', 'metodo_pago', 'inventario_tipos', 'inventario_categorias', 
        'inventario_tipos_movimiento', 'inventario_ubicaciones', 
        'inventario_unidades_medida', 'colegiado_categorias', 'colegiado_cuadrillas', 
        'colegiado_instrumentos', 'colegiado_reglas_categoria', 'estados', 
        'salones', 'detracciones', 'user_sessions', 'dashboard_widgets_config'
      ].includes(table.TABLE_NAME)
    )

    console.log(`🎯 Tablas con datos restantes (solo configuraciones): ${tablesCleaned.length}`)

    return {
      success: true,
      message: '✅ Limpieza de datos completada exitosamente',
      timestamp: new Date().toISOString(),
      ejecutadoPor: currentUser.name,
      role: roleName,
      estadisticas: {
        tablasLimpieadas: tablesCleaned.length,
        totalTablas: tablesWithData.length,
        fecha: new Date().toLocaleString('es-ES')
      },
      detalles: 'Se han eliminado todos los datos transaccionales manteniendo configuraciones, usuarios y tablas maestras.'
    }

  } catch (error: any) {
    // Reestablecer restricciones en caso de error
    console.error('❌ Error durante la limpieza:', error)
    
    try {
      await executeQuery('SET FOREIGN_KEY_CHECKS = 1;')
      await executeQuery('SET SQL_SAFE_UPDATES = 1;')
    } catch (rollbackError) {
      console.error('Error al restaurar restricciones:', rollbackError)
    }
    
    // Registrar error en log (FIXED: añadiendo entidad_tipo)
    try {
      const ipAddress = event.node.req.headers['x-forwarded-for'] || 
                        event.node.req.headers['x-real-ip'] || 
                        event.node.req.socket?.remoteAddress || 
                        'desconocido'
      
      await executeQuery(
        `INSERT INTO actividades_log 
         (id, usuario_id, usuario_nombre, tabla, accion, entidad_tipo, descripcion, ip_address, created_at) 
         VALUES (UUID(), 'system', 'Sistema', 'sistema', 'error_limpieza', 'sistema', ?, ?, NOW())`,
        [`Error en limpieza: ${error.message}`, ipAddress]
      )
    } catch (logError) {
      console.error('Error registrando en log:', logError)
    }
    
    throw createError({
      statusCode: error.statusCode || 500,
      message: `Error en limpieza de datos: ${error.message}`
    })
  }
})