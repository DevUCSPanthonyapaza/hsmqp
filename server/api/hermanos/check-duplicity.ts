export default defineEventHandler(async (event) => {
  const query = getQuery(event)
  const { field, value } = query
  // Simulación: si el valor es "duplicado" devuelve true
  if (!field || !value) {
    return { is_duplicate: false }
  }
  if (value === 'duplicado') {
    return { is_duplicate: true }
  }
  return { is_duplicate: false }
})
