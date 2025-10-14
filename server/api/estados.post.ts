import { readFile, writeFile } from 'fs/promises'
import { resolve } from 'path'

export default async (event) => {
  const body = await readBody(event)
  const valor = (body?.valor || '').toString().trim().toLowerCase()
  if (!valor) return { success: false, message: 'Valor requerido' }

  const path = resolve(process.cwd(), 'public', 'estados.json')
  try {
    const raw = await readFile(path, 'utf-8')
    const arr = JSON.parse(raw)
    if (!Array.isArray(arr)) throw new Error('Formato inválido')
    if (arr.includes(valor)) return { success: false, message: 'Estado ya existe' }
    arr.push(valor)
    await writeFile(path, JSON.stringify(arr, null, 2), 'utf-8')
    return { success: true, data: valor }
  } catch (err: any) {
    return { success: false, message: err?.message || 'Error escribiendo estados' }
  }
}
