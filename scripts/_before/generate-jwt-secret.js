#!/usr/bin/env node

// Script para generar claves JWT seguras
// Uso: node scripts/generate-jwt-secret.js

import crypto from 'crypto'

console.log('🔐 Generador de claves JWT seguras\n')

// Generar diferentes longitudes
const lengths = [32, 64, 128]

lengths.forEach(length => {
  const secret = crypto.randomBytes(length).toString('hex')
  console.log(`📏 ${length} bytes (${secret.length} caracteres):`)
  console.log(`JWT_SECRET=${secret}`)
  console.log('')
})

console.log('💡 Recomendaciones:')
console.log('   • Usa mínimo 64 bytes para producción')
console.log('   • Nunca compartas esta clave públicamente')
console.log('   • Usa una clave diferente para cada entorno (dev, staging, prod)')
console.log('   • Guarda la clave en un gestor de secretos en producción')
console.log('')
console.log('🔄 Para generar una nueva clave rápidamente:')
console.log('   node -e "console.log(require(\'crypto\').randomBytes(64).toString(\'hex\'))"')