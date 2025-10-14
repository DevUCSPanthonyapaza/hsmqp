import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const correlativos = await executeQuery(`SELECT id, valor, tipo FROM correlativos`)
    if (Array.isArray(correlativos) && correlativos.length > 0) {
      return {
        success: true,
        data: correlativos.map((c: any) => ({ id: c.id, valor: c.valor, tipo: c.tipo }))
      }
    }
  } catch (err) {
    // tabla no existe o error en la consulta -> fallback
    console.warn('correlativos query failed, using fallback:', err?.message || err)
  }

  return {
    success: true,
    data: [
      { id: '1', valor: 'HSM', tipo: 'prefijo' },
      { id: '2', valor: 'A', tipo: 'sufijo' },
      { id: '3', valor: 'B', tipo: 'sufijo' }
    ]
  }
})
