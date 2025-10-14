# 🚀 INICIO RÁPIDO - Pruebas de QR

## Para probar QR desde tu celular AHORA:

### Opción 1: Automática (Recomendada)
```bash
npm run dev:ngrok
```
Cuando veas la URL de ngrok, **copia** esa URL y sigue con el Paso 2.

### Paso 2: Actualizar .env
```bash
# Edita el archivo .env y cambia:
NUXT_PUBLIC_BASE_URL=https://TU-URL-DE-NGROK.ngrok-free.app
```

### Paso 3: Reiniciar
```bash
# Detén el servidor (Ctrl+C) y vuelve a ejecutar:
npm run dev
```

### Paso 4: ¡Probar!
1. Abre: http://localhost:3000/fotocheck/776
2. Escanea el QR con tu celular
3. ✅ ¡Deberías ver el fotocheck en tu celular!

---

## Verificar qué URL está usando:
```bash
npm run check:qr
```

---

## Para producción (después del commit):
```bash
# En el servidor, actualizar .env:
NUXT_PUBLIC_BASE_URL=https://hsmaqp.com

# Luego:
npm run build
pm2 restart nuxt-auth-app
```

---

📖 **Guía completa**: Ver `GUIA_QR.md`
