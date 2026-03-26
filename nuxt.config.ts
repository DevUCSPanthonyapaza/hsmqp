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
    '@nuxt/icon',
    '@vite-pwa/nuxt'
  ],

  // Configuración PWA optimizada para Sistema HSMAQP
  pwa: {
    registerType: 'autoUpdate',
    manifest: {
      name: 'Sistema HSMAQP',
      short_name: 'HSMAQP',
      description: 'Sistema de registro de asistencia por QR para eventos',
      theme_color: '#7c3aed',
      background_color: '#ffffff',
      display: 'standalone',
      orientation: 'portrait',
      start_url: '/',
      scope: '/',
      categories: ['business', 'productivity'],
      icons: [
        {
          src: 'pwa-64x64.png',
          sizes: '64x64',
          type: 'image/png'
        },
        {
          src: '/icon-192x192.png',
          sizes: '192x192',
          type: 'image/png',
          purpose: 'any'
        },
        {
          src: '/icon-512x512.png',
          sizes: '512x512',
          type: 'image/png',
          purpose: 'any'
        },
        {
          src: 'maskable-icon-512x512.png',
          sizes: '512x512',
          type: 'image/png',
          purpose: 'maskable'
        }
      ],
      shortcuts: [
        {
          name: 'Modo Scanner',
          short_name: 'Scanner',
          description: 'Abrir modo scanner para registrar asistencias',
          url: '/scanner',
          icons: [
            {
              src: 'icon-scanner.png',
              sizes: '96x96',
              type: 'image/png'
            }
          ]
        }
      ]
    },
    workbox: {
      maximumFileSizeToCacheInBytes: 8 * 1024 * 1024,
      globPatterns: ['**/*.{js,css,html,png,svg,ico}'],
      navigateFallback: null,
      runtimeCaching: [
        {
          urlPattern: /^https:\/\/fonts\.googleapis\.com\/.*/i,
          handler: 'CacheFirst',
          options: {
            cacheName: 'google-fonts-cache',
            expiration: {
              maxEntries: 10,
              maxAgeSeconds: 60 * 60 * 24 * 365 // 365 days
            },
            cacheableResponse: {
              statuses: [0, 200]
            }
          }
        },
        {
          urlPattern: /^https:\/\/fonts\.gstatic\.com\/.*/i,
          handler: 'CacheFirst',
          options: {
            cacheName: 'gstatic-fonts-cache',
            expiration: {
              maxEntries: 10,
              maxAgeSeconds: 60 * 60 * 24 * 365 // 365 days
            },
            cacheableResponse: {
              statuses: [0, 200]
            }
          }
        },
        {
          urlPattern: /\/api\/.*/i,
          handler: 'NetworkFirst',
          options: {
            cacheName: 'api-cache',
            networkTimeoutSeconds: 10,
            expiration: {
              maxEntries: 100,
              maxAgeSeconds: 60 * 5 // 5 minutes
            },
            cacheableResponse: {
              statuses: [0, 200]
            }
          }
        },
        {
          urlPattern: /\/scanner\/.*/i,
          handler: 'NetworkFirst',
          options: {
            cacheName: 'scanner-cache',
            networkTimeoutSeconds: 10,
            expiration: {
              maxEntries: 50,
              maxAgeSeconds: 60 * 60 * 24 // 24 hours
            }
          }
        }
      ]
    },
    client: {
      installPrompt: true,
      periodicSyncForUpdates: 3600 // 1 hour
    },
    devOptions: {
      enabled: true,
      type: 'module'
    }
  },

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

  // Configuración del servidor de desarrollo para Ngrok
  devServer: {
    host: '0.0.0.0', // Importante para Ngrok
    port: 3000
  },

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
    '/fotocheck/**': { ssr: false },  // Desactivar SSR para fotochecks (usa bibliotecas del navegador)
    '/scanner/**': { 
      ssr: false,
      prerender: false 
    }  // Optimizado para PWA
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
      baseUrl: process.env.NUXT_PUBLIC_BASE_URL || 'http://localhost:3000',
      // Agregar configuración PWA
      pwaEnabled: true,
      scannerMode: true
    }
  },

  // Configuración adicional para PWA
  app: {
    head: {
      title: 'Sistema Administrativo HSMAQP',
      meta: [
        { name: 'description', content: 'Sistema de registro de asistencia por QR' },
        { name: 'theme-color', content: '#7c3aed' },
        { name: 'apple-mobile-web-app-capable', content: 'yes' },
        { name: 'apple-mobile-web-app-status-bar-style', content: 'black-translucent' },
        { name: 'apple-mobile-web-app-title', content: 'HSMA Sistema' },
        { name: 'mobile-web-app-capable', content: 'yes' },
        { name: 'msapplication-TileColor', content: '#7c3aed' },
        { name: 'msapplication-config', content: '/icons/browserconfig.xml' },
        { name: 'viewport', content: 'width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no' }
      ],
      link: [
        { rel: 'icon', type: 'image/x-icon', href: '/favicon.ico' },
        { rel: 'apple-touch-icon', href: '/apple-touch-icon.png' },
        { rel: 'icon', type: 'image/svg+xml', href: '/icon.svg' },
        { rel: 'manifest', href: '/manifest.webmanifest' }
      ],
      htmlAttrs: {
        lang: 'es'
      }
    }
  }
})