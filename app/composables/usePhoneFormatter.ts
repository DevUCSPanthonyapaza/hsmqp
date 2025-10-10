// Composable para formatear números de teléfono
export const usePhoneFormatter = () => {
  
  // Formatear número de teléfono para mostrar
  const formatPhoneDisplay = (phone: string): string => {
    if (!phone) return ''
    
    // Limpiar el número (solo dígitos)
    const cleaned = phone.replace(/\D/g, '')
    
    // Formatear según la longitud
    if (cleaned.length === 9) {
      // Celular peruano: 999 999 999
      return cleaned.replace(/(\d{3})(\d{3})(\d{3})/, '$1 $2 $3')
    } else if (cleaned.length === 7) {
      // Teléfono fijo: 999-9999
      return cleaned.replace(/(\d{3})(\d{4})/, '$1-$2')
    } else if (cleaned.length === 8) {
      // Teléfono fijo con código de área: 99-999999
      return cleaned.replace(/(\d{2})(\d{6})/, '$1-$2')
    }
    
    return cleaned
  }
  
  // Limpiar número para envío al servidor
  const cleanPhoneForSubmit = (phone: string): string => {
    if (!phone) return ''
    return phone.replace(/\D/g, '')
  }
  
  // Validar formato de teléfono
  const validatePhone = (phone: string, type: 'telefono' | 'celular' = 'telefono'): boolean => {
    if (!phone) return true // Opcional
    
    const cleaned = cleanPhoneForSubmit(phone)
    
    if (type === 'celular') {
      // Celular peruano: 9 dígitos, debe empezar con 9
      return cleaned.length === 9 && cleaned.startsWith('9')
    } else {
      // Teléfono fijo: 7-8 dígitos
      return cleaned.length >= 7 && cleaned.length <= 8
    }
  }
  
  // Formatear mientras el usuario escribe
  const formatPhoneInput = (value: string, type: 'telefono' | 'celular' = 'telefono'): string => {
    const cleaned = value.replace(/\D/g, '')
    
    if (type === 'celular') {
      // Limitar a 9 dígitos para celular
      const limited = cleaned.slice(0, 9)
      if (limited.length >= 6) {
        return limited.replace(/(\d{3})(\d{3})(\d{0,3})/, '$1 $2 $3').trim()
      } else if (limited.length >= 3) {
        return limited.replace(/(\d{3})(\d{0,3})/, '$1 $2').trim()
      }
      return limited
    } else {
      // Limitar a 8 dígitos para teléfono fijo
      const limited = cleaned.slice(0, 8)
      if (limited.length >= 4) {
        return limited.replace(/(\d{2,3})(\d{0,6})/, '$1-$2').replace(/-$/, '')
      }
      return limited
    }
  }
  
  // Obtener placeholder según el tipo
  const getPhonePlaceholder = (type: 'telefono' | 'celular' = 'telefono'): string => {
    return type === 'celular' ? '999 999 999' : '999-9999'
  }
  
  // Obtener mensaje de error
  const getPhoneErrorMessage = (type: 'telefono' | 'celular' = 'telefono'): string => {
    return type === 'celular' 
      ? 'Celular debe tener 9 dígitos y empezar con 9'
      : 'Teléfono debe tener entre 7 y 8 dígitos'
  }
  
  return {
    formatPhoneDisplay,
    cleanPhoneForSubmit,
    validatePhone,
    formatPhoneInput,
    getPhonePlaceholder,
    getPhoneErrorMessage
  }
}