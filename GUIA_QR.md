# 📱 Guía de Pruebas de QR Code - Sistema HSMA

## 🎯 Objetivo
Probar la funcionalidad de códigos QR para fotochecks localmente y en producción.

---

## 🧪 MODO 1: Pruebas Locales (Desarrollo)

### Opción A: Prueba Manual con ngrok

#### Paso 1: Iniciar el servidor
```bash
npm run dev
```

#### Paso 2: En otra terminal, iniciar ngrok
```bash
ngrok http 3000
```

#### Paso 3: Copiar la URL de ngrok
Verás algo como:
```
Forwarding  https://abc123.ngrok-free.app -> http://localhost:3000
```

#### Paso 4: Actualizar el archivo `.env`
```bash
NUXT_PUBLIC_BASE_URL=https://abc123.ngrok-free.app
```

#### Paso 5: Reiniciar el servidor
```bash
# Detener con Ctrl+C y volver a ejecutar
npm run dev
```

#### Paso 6: Probar
1. Ve a: `http://localhost:3000/fotocheck/776` (o cualquier ID)
2. El QR ahora apunta a: `https://abc123.ngrok-free.app/fotocheck/776`
3. Escanea el QR con tu celular
4. ✅ Deberías ver el fotocheck en tu celular

---

### Opción B: Script Automático (Más Fácil)

```bash
npm run dev:ngrok
```

Luego sigue los pasos 3-6 de la Opción A.

---

## 🚀 MODO 2: Producción (hsmaqp.com)

### Cuando tu jefe haga el commit y despliegue:

#### Paso 1: Actualizar `.env` en el servidor
```bash
NUXT_PUBLIC_BASE_URL=https://hsmaqp.com
```

#### Paso 2: Reconstruir la aplicación
```bash
npm run build
pm2 restart nuxt-auth-app
```

#### Paso 3: Probar
1. Ve a: `https://hsmaqp.com/fotocheck/776`
2. El QR apunta a: `https://hsmaqp.com/fotocheck/776`
3. Escanea desde cualquier celular
4. ✅ Funcionará en producción

---

## 🔍 Verificación

### Cómo saber si está funcionando:

1. **En la consola del navegador**, verás:
   ```
   🔗 QR URL generada: https://abc123.ngrok-free.app/fotocheck/776
   ```

2. **Al escanear el QR**, deberías:
   - Ver la página de fotocheck en tu celular
   - Sin necesidad de estar en la misma red WiFi
   - Con todas las funciones (exportar PDF, etc.)

---

## ⚠️ Notas Importantes

### Para Desarrollo Local:
- ✅ Usa ngrok para pruebas desde celular
- ✅ La URL de ngrok cambia cada vez que reinicias ngrok
- ✅ Debes actualizar `.env` cada vez con la nueva URL
- ✅ Gratis pero con límite de conexiones

### Para Producción:
- ✅ Usa `https://hsmaqp.com`
- ✅ Es permanente, no cambia
- ✅ Sin límites de conexiones
- ✅ Más rápido y confiable

---

## 🐛 Solución de Problemas

### El QR no funciona desde el celular:
1. Verifica que ngrok esté ejecutándose
2. Confirma que `.env` tiene la URL correcta de ngrok
3. Reinicia el servidor después de cambiar `.env`
4. Verifica en la consola qué URL se está generando

### Error "ERR_NGROK_3200":
- Significa que ngrok alcanzó el límite gratuito
- Espera unos minutos o crea otra cuenta

### El QR apunta a localhost:
- `.env` no se actualizó correctamente
- Reinicia el servidor

---

## 📝 Flujo de Trabajo Recomendado

```
┌─────────────────────────────────────────────────────────┐
│  DESARROLLO LOCAL (TÚ)                                  │
├─────────────────────────────────────────────────────────┤
│  1. npm run dev:ngrok                                   │
│  2. Copiar URL de ngrok                                 │
│  3. Actualizar NUXT_PUBLIC_BASE_URL en .env            │
│  4. Reiniciar servidor                                  │
│  5. Probar QR desde celular                            │
│  6. ✅ Confirmar que funciona                           │
│  7. Hacer commit del código                             │
└─────────────────────────────────────────────────────────┘
                          ↓
┌─────────────────────────────────────────────────────────┐
│  PRODUCCIÓN (JEFE)                                      │
├─────────────────────────────────────────────────────────┤
│  1. Pull del código                                     │
│  2. Actualizar .env con https://hsmaqp.com             │
│  3. npm run build                                       │
│  4. pm2 restart                                         │
│  5. ✅ QR funcionando en producción                     │
└─────────────────────────────────────────────────────────┘
```

---

## 🎯 Comandos Rápidos

```bash
# Desarrollo normal (sin QR desde celular)
npm run dev

# Desarrollo con ngrok (QR desde celular)
npm run dev:ngrok

# Solo ngrok (si ya tienes npm run dev corriendo)
ngrok http 3000

# Ver qué URL está usando el QR (en navegador, consola)
# Busca: "🔗 QR URL generada:"
```

---

## ✅ Checklist de Pruebas

### Antes de Commit:
- [ ] QR funciona localmente con ngrok
- [ ] QR abre la página correcta del fotocheck
- [ ] Exportar PDF funciona desde celular
- [ ] Exportar PNG funciona desde celular
- [ ] Código limpio sin console.log innecesarios
- [ ] `.env` tiene instrucciones claras

### Después del Deploy:
- [ ] QR funciona en producción (https://hsmaqp.com)
- [ ] QR abre correctamente desde cualquier celular
- [ ] Todas las funciones de exportación funcionan
- [ ] No hay errores en la consola del servidor

---

**🔗 Más info sobre ngrok:** https://ngrok.com/docs
