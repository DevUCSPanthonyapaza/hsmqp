import { ref } from 'vue'

export const useValidaciones = () => {
  const errores = ref<{ [key: string]: string }>({})

  // Validaciones de documentos de identidad
  const validarDNI = (dni: string): { valido: boolean; mensaje?: string } => {
    if (!dni) {
      return { valido: false, mensaje: 'El DNI es requerido' }
    }

    // Remover espacios y caracteres especiales
    const dniLimpio = dni.replace(/\D/g, '')

    if (dniLimpio.length !== 8) {
      return { valido: false, mensaje: 'El DNI debe tener 8 dígitos' }
    }

    // Validar que no sean todos números iguales
    if (/^(\d)\1{7}$/.test(dniLimpio)) {
      return { valido: false, mensaje: 'El DNI no puede tener todos los dígitos iguales' }
    }

    return { valido: true }
  }

  const validarRUC = (ruc: string): { valido: boolean; mensaje?: string } => {
    if (!ruc) {
      return { valido: false, mensaje: 'El RUC es requerido' }
    }

    // Remover espacios y caracteres especiales
    const rucLimpio = ruc.replace(/\D/g, '')

    if (rucLimpio.length !== 11) {
      return { valido: false, mensaje: 'El RUC debe tener 11 dígitos' }
    }

    // Validar que comience con 10, 15, 17 o 20
    const prefijo = rucLimpio.substring(0, 2)
    if (!['10', '15', '17', '20'].includes(prefijo)) {
      return { valido: false, mensaje: 'El RUC debe comenzar con 10, 15, 17 o 20' }
    }

    // Validar dígito verificador
    const digitos = rucLimpio.split('').map(Number)
    const factores = [5, 4, 3, 2, 7, 6, 5, 4, 3, 2]
    let suma = 0

    for (let i = 0; i < 10; i++) {
      suma += (digitos[i] || 0) * (factores[i] || 0)
    }

    const resto = suma % 11
    const digitoVerificador = resto < 2 ? resto : 11 - resto

    if ((digitos[10] || 0) !== digitoVerificador) {
      return { valido: false, mensaje: 'El RUC no es válido' }
    }

    return { valido: true }
  }

  const validarCE = (ce: string): { valido: boolean; mensaje?: string } => {
    if (!ce) {
      return { valido: false, mensaje: 'El Carnet de Extranjería es requerido' }
    }

    // Remover espacios
    const ceLimpio = ce.trim()

    if (ceLimpio.length < 8 || ceLimpio.length > 12) {
      return { valido: false, mensaje: 'El Carnet de Extranjería debe tener entre 8 y 12 caracteres' }
    }

    // Validar formato alfanumérico
    if (!/^[A-Z0-9]+$/.test(ceLimpio.toUpperCase())) {
      return { valido: false, mensaje: 'El Carnet de Extranjería solo puede contener letras y números' }
    }

    return { valido: true }
  }

  const validarPasaporte = (pasaporte: string): { valido: boolean; mensaje?: string } => {
    if (!pasaporte) {
      return { valido: false, mensaje: 'El Pasaporte es requerido' }
    }

    // Remover espacios
    const pasaporteLimpio = pasaporte.trim()

    if (pasaporteLimpio.length < 6 || pasaporteLimpio.length > 12) {
      return { valido: false, mensaje: 'El Pasaporte debe tener entre 6 y 12 caracteres' }
    }

    // Validar formato alfanumérico
    if (!/^[A-Z0-9]+$/.test(pasaporteLimpio.toUpperCase())) {
      return { valido: false, mensaje: 'El Pasaporte solo puede contener letras y números' }
    }

    return { valido: true }
  }

  // Validar documento según tipo
  const validarDocumento = (tipoDocumento: string, numeroDocumento: string): { valido: boolean; mensaje?: string } => {
    if (!numeroDocumento) {
      return { valido: false, mensaje: 'El número de documento es requerido' }
    }

    switch (tipoDocumento) {
      case '1': // DNI
        return validarDNI(numeroDocumento)
      case '6': // RUC
        return validarRUC(numeroDocumento)
      case '4': // Carnet de Extranjería
        return validarCE(numeroDocumento)
      case '7': // Pasaporte
        return validarPasaporte(numeroDocumento)
      default:
        return { valido: true } // Para otros tipos, asumir válido
    }
  }

  // Validaciones de contacto
  const validarEmail = (email: string): { valido: boolean; mensaje?: string } => {
    if (!email) {
      return { valido: true } // Email es opcional
    }

    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/
    if (!emailRegex.test(email)) {
      return { valido: false, mensaje: 'El formato del email no es válido' }
    }

    if (email.length > 100) {
      return { valido: false, mensaje: 'El email no puede tener más de 100 caracteres' }
    }

    return { valido: true }
  }

  const validarTelefono = (telefono: string): { valido: boolean; mensaje?: string } => {
    if (!telefono) {
      return { valido: true } // Teléfono es opcional
    }

    // Remover espacios y caracteres especiales
    const telefonoLimpio = telefono.replace(/\D/g, '')

    if (telefonoLimpio.length < 7 || telefonoLimpio.length > 15) {
      return { valido: false, mensaje: 'El teléfono debe tener entre 7 y 15 dígitos' }
    }

    return { valido: true }
  }

  // Validaciones de texto
  const validarTextoRequerido = (texto: string, campo: string, minLength: number = 1, maxLength: number = 255): { valido: boolean; mensaje?: string } => {
    if (!texto || !texto.trim()) {
      return { valido: false, mensaje: `${campo} es requerido` }
    }

    const textoLimpio = texto.trim()

    if (textoLimpio.length < minLength) {
      return { valido: false, mensaje: `${campo} debe tener al menos ${minLength} caracteres` }
    }

    if (textoLimpio.length > maxLength) {
      return { valido: false, mensaje: `${campo} no puede tener más de ${maxLength} caracteres` }
    }

    return { valido: true }
  }

  const validarTextoOpcional = (texto: string, campo: string, maxLength: number = 255): { valido: boolean; mensaje?: string } => {
    if (!texto) {
      return { valido: true }
    }

    if (texto.length > maxLength) {
      return { valido: false, mensaje: `${campo} no puede tener más de ${maxLength} caracteres` }
    }

    return { valido: true }
  }

  // Validaciones numéricas
  const validarNumeroPositivo = (numero: number | string, campo: string): { valido: boolean; mensaje?: string } => {
    const num = typeof numero === 'string' ? parseFloat(numero) : numero

    if (isNaN(num)) {
      return { valido: false, mensaje: `${campo} debe ser un número válido` }
    }

    if (num < 0) {
      return { valido: false, mensaje: `${campo} debe ser un número positivo` }
    }

    return { valido: true }
  }

  const validarNumeroEntero = (numero: number | string, campo: string): { valido: boolean; mensaje?: string } => {
    const num = typeof numero === 'string' ? parseInt(numero) : numero

    if (isNaN(num)) {
      return { valido: false, mensaje: `${campo} debe ser un número válido` }
    }

    if (!Number.isInteger(num)) {
      return { valido: false, mensaje: `${campo} debe ser un número entero` }
    }

    return { valido: true }
  }

  const validarRango = (numero: number | string, campo: string, min: number, max: number): { valido: boolean; mensaje?: string } => {
    const num = typeof numero === 'string' ? parseFloat(numero) : numero

    if (isNaN(num)) {
      return { valido: false, mensaje: `${campo} debe ser un número válido` }
    }

    if (num < min || num > max) {
      return { valido: false, mensaje: `${campo} debe estar entre ${min} y ${max}` }
    }

    return { valido: true }
  }

  // Validaciones de fecha
  const validarFecha = (fecha: string | Date, campo: string): { valido: boolean; mensaje?: string } => {
    if (!fecha) {
      return { valido: false, mensaje: `${campo} es requerida` }
    }

    const fechaObj = typeof fecha === 'string' ? new Date(fecha) : fecha

    if (isNaN(fechaObj.getTime())) {
      return { valido: false, mensaje: `${campo} no es una fecha válida` }
    }

    return { valido: true }
  }

  const validarFechaNoFutura = (fecha: string | Date, campo: string): { valido: boolean; mensaje?: string } => {
    const validacionFecha = validarFecha(fecha, campo)
    if (!validacionFecha.valido) {
      return validacionFecha
    }

    const fechaObj = typeof fecha === 'string' ? new Date(fecha) : fecha
    const hoy = new Date()
    hoy.setHours(23, 59, 59, 999) // Fin del día actual

    if (fechaObj > hoy) {
      return { valido: false, mensaje: `${campo} no puede ser una fecha futura` }
    }

    return { valido: true }
  }

  const validarFechaNoPasada = (fecha: string | Date, campo: string): { valido: boolean; mensaje?: string } => {
    const validacionFecha = validarFecha(fecha, campo)
    if (!validacionFecha.valido) {
      return validacionFecha
    }

    const fechaObj = typeof fecha === 'string' ? new Date(fecha) : fecha
    const hoy = new Date()
    hoy.setHours(0, 0, 0, 0) // Inicio del día actual

    if (fechaObj < hoy) {
      return { valido: false, mensaje: `${campo} no puede ser una fecha pasada` }
    }

    return { valido: true }
  }

  // Validar formulario completo
  const validarFormulario = (validaciones: Array<{ valido: boolean; mensaje?: string; campo?: string }>): boolean => {
    errores.value = {}
    let formularioValido = true

    validaciones.forEach((validacion, index) => {
      if (!validacion.valido) {
        formularioValido = false
        const campo = validacion.campo || `campo_${index}`
        errores.value[campo] = validacion.mensaje || 'Campo inválido'
      }
    })

    return formularioValido
  }

  // Limpiar errores
  const limpiarErrores = () => {
    errores.value = {}
  }

  const limpiarError = (campo: string) => {
    delete errores.value[campo]
  }

  // Obtener error de campo
  const obtenerError = (campo: string): string | undefined => {
    return errores.value[campo]
  }

  const tieneError = (campo: string): boolean => {
    return !!errores.value[campo]
  }

  // Utilidades
  const formatearDocumento = (tipoDocumento: string, numeroDocumento: string): string => {
    if (!numeroDocumento) return ''

    switch (tipoDocumento) {
      case '1': // DNI
        return numeroDocumento.replace(/\D/g, '').substring(0, 8)
      case '6': // RUC
        return numeroDocumento.replace(/\D/g, '').substring(0, 11)
      default:
        return numeroDocumento.trim().toUpperCase()
    }
  }

  const formatearTelefono = (telefono: string): string => {
    if (!telefono) return ''
    const telefonoLimpio = telefono.replace(/\D/g, '')
    
    // Formato para teléfonos peruanos
    if (telefonoLimpio.length === 9 && telefonoLimpio.startsWith('9')) {
      return `${telefonoLimpio.substring(0, 3)} ${telefonoLimpio.substring(3, 6)} ${telefonoLimpio.substring(6)}`
    }
    
    return telefonoLimpio
  }

  return {
    // Estado
    errores: readonly(errores),

    // Validaciones de documentos
    validarDNI,
    validarRUC,
    validarCE,
    validarPasaporte,
    validarDocumento,

    // Validaciones de contacto
    validarEmail,
    validarTelefono,

    // Validaciones de texto
    validarTextoRequerido,
    validarTextoOpcional,

    // Validaciones numéricas
    validarNumeroPositivo,
    validarNumeroEntero,
    validarRango,

    // Validaciones de fecha
    validarFecha,
    validarFechaNoFutura,
    validarFechaNoPasada,

    // Validación de formularios
    validarFormulario,

    // Manejo de errores
    limpiarErrores,
    limpiarError,
    obtenerError,
    tieneError,

    // Utilidades
    formatearDocumento,
    formatearTelefono
  }
}