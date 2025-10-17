module.exports = {
  apps: [
    {
      name: 'apphsma',
      script: '.output/server/index.mjs',
      cwd: '/home/hsmaqp/',
      instances: 1,
      exec_mode: 'fork',

      // Variables de entorno para producción
      env_production: {
        NODE_ENV: 'production',
        PORT: 3001,
        HOST: '127.0.0.1',

        // Base de datos
        DB_HOST: 'localhost',
        DB_PORT: 3306,
        DB_USER: 'hsmaqp',
        DB_PASSWORD: '3JZ0c738fKg6u9mQ0fbhgMSo0',
        DB_NAME: 'hsmaqp',

        // JWT - Usar la misma clave que en desarrollo
        JWT_SECRET: '6eafd968cac5336853c9e7ff2eb4675918285fe00283ea282a90f0501bd335c373e25edff2bb10f4cd5ea771e83e584b2b94bda704db92c242b9adff2cf8699a',
        JWT_EXPIRES_IN: '24h',
        JWT_REMEMBER_EXPIRES_IN: '30d',

        // Aplicación
        APP_URL: 'https://hsmaqp.com',

        // Email Configuration (opcional)
        EMAIL_PROVIDER: 'resend',
        EMAIL_FROM: 'sistemas@roomstudio.pe',
        RESEND_API_KEY: 're_Fe7HXesZ_Gt8j8ScKATVDmLs2bgyNigxt',
        
        NUXT_PUBLIC_BASE_URL: 'https://hsmaqp.com',

        // Configuración de Nitro para producción
        NITRO_PORT: 3001,
        NITRO_HOST: '127.0.0.1'
      },

      // Configuración de logs
      log_file: '/home/hsmaqp/logs/app-hsmaqp.log',
      error_file: '/home/hsmaqp/logs/app-hsmaqp-error.log',
      out_file: '/home/hsmaqp/logs/app-hsmaqp-out.log',
      log_date_format: 'YYYY-MM-DD HH:mm:ss Z',

      // Configuración de reinicio automático
      watch: false,
      ignore_watch: ['node_modules', 'logs'],
      max_memory_restart: '500M',

      // Configuración de reinicio en caso de errores
      restart_delay: 4000,
      max_restarts: 10,
      min_uptime: '10s',

      // Variables de entorno por defecto
      env: {
        NODE_ENV: 'production',
        PORT: 3001,
        HOST: '127.0.0.1'
      }
    }
  ],

  // Configuración de deploy (opcional)
  deploy: {
    production: {
      user: 'hsmaqp',
      host: 'hsmaqp.com',
      ref: 'origin/main',
      repo: 'git@github.com:tu-usuario/tu-repo.git',
      path: '/home/hsmaqp/public_html',
      'post-deploy': 'npm install && npm run build && pm2 reload ecosystem.config.js --env production'
    }
  }
}