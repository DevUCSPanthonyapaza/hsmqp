import tailwindcss from "@tailwindcss/vite";
// https://nuxt.com/docs/api/configuration/nuxt-config

export default defineNuxtConfig({
  compatibilityDate: '2025-07-15',
  devtools: { enabled: true },
  css: ['~/assets/css/main.css', 'material-icons/iconfont/material-icons.css'],
  ssr: false,
  build: {
    transpile: ['fabric', 'mysql2']
  },
  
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
    },
    optimizeDeps: {
      include: ['fabric']
    },
    define: {
      'process.client': true,
      'global': 'globalThis'
    }
  },

  //devServer: {
  //  host: '0.0.0.0',
  //  port: 3000
  //},

  // Configuración de Nitro para mysql2
   nitro: {
    externals: {
      external: ['mysql2']
    },
    esbuild: {
      options: {
        target: 'esnext'
      }
    }
  },

  // Configuración de rutas para evitar hidratación en páginas autenticadas
  routeRules: {
    '/dashboard': { ssr: false },
    '/profile': { ssr: false },
    '/admin/**': { ssr: false },
    '/fotocheck/**': { ssr: false }  // Desactivar SSR para fotochecks (usa bibliotecas del navegador)
  },

  components: [
    {
      path: '~/components',
      pathPrefix: false, // Esto permite importar sin prefijos
    },
    {
      path: '~/components/secretaria',
      pathPrefix: false, // Esto permite importar componentes de secretaria directamente
    },
    { path: '~/components/ingresos', prefix: 'Ingresos' },
    { path: '~/components/egresos', prefix: 'Egresos' }
  ],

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
