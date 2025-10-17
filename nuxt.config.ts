import tailwindcss from "@tailwindcss/vite";
// https://nuxt.com/docs/api/configuration/nuxt-config

export default defineNuxtConfig({
  compatibilityDate: '2025-07-15',
  devtools: { enabled: true },
  css: ['~/assets/css/main.css'],
  ssr: true,
  modules: [
    '@nuxt/icon'
  ],
  vite: {
    plugins: [
      tailwindcss(),
    ],
    server: {
      hmr: {
        clientPort: 3000
      }
    }
  },

  //devServer: {
  //  host: '0.0.0.0',
  //  port: 3000
  //},

  // Configuración de rutas para evitar hidratación en páginas autenticadas
  routeRules: {
    '/dashboard': { ssr: false },
    '/profile': { ssr: false },
    '/admin/**': { ssr: false },
    '/fotocheck/**': { ssr: false }  // Desactivar SSR para fotochecks (usa bibliotecas del navegador)
  },

  runtimeConfig: {
    // Variables privadas del servidor
    dbHost: process.env.DB_HOST,
    dbPort: process.env.DB_PORT,
    dbUser: process.env.DB_USER,
    dbPassword: process.env.DB_PASSWORD,
    dbName: process.env.DB_NAME,
    jwtSecret: process.env.JWT_SECRET,
    jwtExpiresIn: process.env.JWT_EXPIRES_IN,
    jwtRememberExpiresIn: process.env.JWT_REMEMBER_EXPIRES_IN,

    // Variables públicas del cliente
    public: {
      appUrl: process.env.APP_URL,
      baseUrl: process.env.NUXT_PUBLIC_BASE_URL || 'http://localhost:3000'
    }
  }
})
