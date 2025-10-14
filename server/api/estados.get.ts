import { readFile } from 'fs/promises'
import { resolve } from 'path'

export default async (event) => {
  const path = resolve(process.cwd(), 'public', 'estados.json')
  try {
    const raw = await readFile(path, 'utf-8')
    const data = JSON.parse(raw)
    return { success: true, data }
  } catch (err: any) {
    return { success: false, message: err?.message || 'Error reading estados' }
  }
}
