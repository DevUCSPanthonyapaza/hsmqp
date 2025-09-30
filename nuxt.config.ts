import tailwindcss from "@tailwindcss/vite";
// https://nuxt.com/docs/api/configuration/nuxt-config

export default defineNuxtConfig({
  compatibilityDate: '2025-07-15',
  devtools: { enabled: false },
  css: ['~/assets/css/main.css'],
  ssr: true,
  modules: [
    '@nuxt/icon'
  ],
  vite: {
    plugins: [
      tailwindcss(),
    ]
  },

  // Configuración de rutas para evitar hidratación en páginas autenticadas
  routeRules: {
    '/dashboard': { ssr: false },
    '/profile': { ssr: false },
    '/admin/**': { ssr: false }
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
      appUrl: process.env.APP_URL
    }
  }
})
