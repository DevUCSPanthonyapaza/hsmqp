/**
 * Composable para verificar permisos de usuario
 */
export const usePermissions = () => {
  const { user } = useAuth()

  // Definición de permisos por rol
  const rolePermissions: Record<string, string[]> = {
    'Superadministrador': ['*'], // Acceso total
    'Mayordomo': [
      'ver_dashboard',
      'ver_hermanos',
      'crear_hermanos',
      'editar_hermanos',
      'eliminar_hermanos',
      'ver_secretaria',
      'crear_secretaria',
      'editar_secretaria',
      'ver_eventos',
      'crear_eventos',
      'editar_eventos',
      'eliminar_eventos',
      'ver_asistencias',
      'registrar_asistencias',
      'ver_certificados',
      'generar_certificados',
      'ver_egresos',
      'crear_egresos',
      'editar_egresos',
      'ver_ingresos',
      'crear_ingresos',
      'editar_ingresos',
      'ver_inventario',
      'crear_inventario',
      'editar_inventario',
      'aprobar_movimientos',
      'ver_reportes',
      'generar_reportes'
    ],
    'Secretaria': [
      'ver_dashboard',
      'ver_hermanos',
      'crear_hermanos',
      'editar_hermanos',
      'ver_secretaria',
      'crear_secretaria',
      'editar_secretaria',
      'ver_eventos',
      'crear_eventos',
      'editar_eventos',
      'ver_asistencias',
      'registrar_asistencias',
      'ver_certificados',
      'generar_certificados'
    ],
    'Tesorero': [
      'ver_dashboard',
      'ver_egresos',
      'crear_egresos',
      'editar_egresos',
      'eliminar_egresos',
      'ver_ingresos',
      'crear_ingresos',
      'editar_ingresos',
      'eliminar_ingresos',
      'ver_inventario',
      'crear_inventario',
      'editar_inventario',
      'aprobar_movimientos',
      'ver_reportes',
      'generar_reportes'
    ]
  }

  /**
   * Verifica si el usuario tiene un permiso específico
   */
  const hasPermission = (permission: string): boolean => {
    if (!user.value || !user.value.role) {
      return false
    }

    const userRole = user.value.role.name
    const permissions = rolePermissions[userRole] || []

    // Si el rol tiene acceso total
    if (permissions.includes('*')) {
      return true
    }

    // Verificar si tiene el permiso específico
    return permissions.includes(permission)
  }

  /**
   * Verifica si el usuario tiene todos los permisos especificados
   */
  const hasAllPermissions = (permissions: string[]): boolean => {
    return permissions.every(permission => hasPermission(permission))
  }

  /**
   * Verifica si el usuario tiene al menos uno de los permisos especificados
   */
  const hasAnyPermission = (permissions: string[]): boolean => {
    return permissions.some(permission => hasPermission(permission))
  }

  /**
   * Verifica si el usuario tiene un rol específico
   */
  const hasRole = (roleName: string): boolean => {
    return user.value?.role?.name === roleName
  }

  /**
   * Verifica si el usuario es superadministrador
   */
  const isSuperAdmin = computed(() => {
    return hasRole('Superadministrador')
  })

  /**
   * Verifica si el usuario es mayordomo
   */
  const isMayordomo = computed(() => {
    return hasRole('Mayordomo')
  })

  /**
   * Verifica si el usuario es secretaria
   */
  const isSecretaria = computed(() => {
    return hasRole('Secretaria')
  })

  /**
   * Verifica si el usuario es tesorero
   */
  const isTesorero = computed(() => {
    return hasRole('Tesorero')
  })

  /**
   * Obtiene todos los permisos del usuario actual
   */
  const getUserPermissions = (): string[] => {
    if (!user.value || !user.value.role) {
      return []
    }

    const userRole = user.value.role.name
    return rolePermissions[userRole] || []
  }

  /**
   * Verifica si el usuario puede acceder a un módulo
   */
  const canAccessModule = (module: string): boolean => {
    const modulePermissions: Record<string, string> = {
      'hermanos': 'ver_hermanos',
      'secretaria': 'ver_secretaria',
      'eventos': 'ver_eventos',
      'asistencias': 'ver_asistencias',
      'certificados': 'ver_certificados',
      'egresos': 'ver_egresos',
      'ingresos': 'ver_ingresos',
      'inventario': 'ver_inventario',
      'reportes': 'ver_reportes'
    }

    const requiredPermission = modulePermissions[module]
    
    if (!requiredPermission) {
      return false
    }

    return hasPermission(requiredPermission)
  }

  return {
    hasPermission,
    hasAllPermissions,
    hasAnyPermission,
    hasRole,
    isSuperAdmin,
    isMayordomo,
    isSecretaria,
    isTesorero,
    getUserPermissions,
    canAccessModule
  }
}
