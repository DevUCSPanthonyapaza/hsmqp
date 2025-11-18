// Utilidades para manejo de fechas
export function formatDate(date: Date | string, format: string = 'YYYY-MM-DD'): string {
  const d = new Date(date)
  
  if (isNaN(d.getTime())) {
    throw new Error('Fecha inválida')
  }

  const year = d.getFullYear()
  const month = String(d.getMonth() + 1).padStart(2, '0')
  const day = String(d.getDate()).padStart(2, '0')
  const hours = String(d.getHours()).padStart(2, '0')
  const minutes = String(d.getMinutes()).padStart(2, '0')
  const seconds = String(d.getSeconds()).padStart(2, '0')

  return format
    .replace('YYYY', year.toString())
    .replace('MM', month)
    .replace('DD', day)
    .replace('HH', hours)
    .replace('mm', minutes)
    .replace('ss', seconds)
}

export function getCurrentDate(): string {
  return formatDate(new Date())
}

export function getCurrentDateTime(): string {
  return formatDate(new Date(), 'YYYY-MM-DD HH:mm:ss')
}

export function addDays(date: Date, days: number): Date {
  const result = new Date(date)
  result.setDate(result.getDate() + days)
  return result
}

export function addMonths(date: Date, months: number): Date {
  const result = new Date(date)
  result.setMonth(result.getMonth() + months)
  return result
}

export function isAfter(date1: Date, date2: Date): boolean {
  return date1.getTime() > date2.getTime()
}

export function isBefore(date1: Date, date2: Date): boolean {
  return date1.getTime() < date2.getTime()
}

export function differenceInDays(date1: Date, date2: Date): number {
  const diffTime = Math.abs(date2.getTime() - date1.getTime())
  return Math.ceil(diffTime / (1000 * 60 * 60 * 24))
}

export function startOfDay(date: Date): Date {
  const result = new Date(date)
  result.setHours(0, 0, 0, 0)
  return result
}

export function endOfDay(date: Date): Date {
  const result = new Date(date)
  result.setHours(23, 59, 59, 999)
  return result
}

export function parseDate(dateString: string): Date {
  const date = new Date(dateString)
  if (isNaN(date.getTime())) {
    throw new Error(`No se pudo parsear la fecha: ${dateString}`)
  }
  return date
}

export default {
  formatDate,
  getCurrentDate,
  getCurrentDateTime,
  addDays,
  addMonths,
  isAfter,
  isBefore,
  differenceInDays,
  startOfDay,
  endOfDay,
  parseDate
}