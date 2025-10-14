import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const cols = await executeQuery("SHOW COLUMNS FROM colegiado_instrumentos LIKE 'tipo_instrumento'")
    if (Array.isArray(cols) && cols.length > 0) {
      const typeStr = (cols[0] as any).Type as string
      const enumMatch = typeStr.match(/^enum\((.*)\)$/i)
      if (enumMatch) {
        const raw = enumMatch[1]
        const options = raw.split(',').map(s => s.trim().replace(/^'/, '').replace(/'$/, ''))
        return { success: true, data: options }
      }
    }
  } catch (err: any) {
    console.warn('No se pudo obtener enum de DB para tipo_instrumento:', err?.message || err)
  }

  // Fallback
  return { success: true, data: ['Metales', 'Maderas', 'Percusión'] }
})
