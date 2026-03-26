<template>
  <div class="login-container">
    <!-- Fondo con imagen -->
    <div class="background-image"></div>
    
    <!-- Capa morada con transparencia -->
    <div class="purple-overlay"></div>
    
    <!-- Contenido del formulario -->
    <div class="login-content ">
      <div class="logo-section">
        <div class="golden-frame">
          <img 
            src="/assets/img/escudo_hsma.png" 
            alt="Hermandad Señor de los Milagros"
            class="logo-image"
          />
        </div>
        <h1 class="login-title">Iniciar Sesión</h1>
        <p class="login-subtitle">Ingresa tus credenciales para acceder</p>
      </div>

      <form class="login-form" @submit.prevent="handleLogin">
        <div class="form-group">
          <label for="username" class="form-label">Usuario o Email</label>
          <input
            id="username"
            v-model="form.username"
            type="text"
            required
            class="form-input"
            placeholder="Ingresa tu usuario o email"
          />
        </div>

        <div class="form-group">
          <label for="password" class="form-label">Contraseña</label>
          <input
            id="password"
            v-model="form.password"
            type="password"
            required
            class="form-input"
            placeholder="Ingresa tu contraseña"
          />
        </div>

        <div class="remember-section">
          <input
            id="remember-me"
            v-model="form.rememberMe"
            type="checkbox"
            class="remember-checkbox"
          />
          <label for="remember-me" class="remember-label">
            Recordarme (30 días)
          </label>
        </div>

        <div v-if="error" class="error-message">
          {{ error }}
        </div>

        <button
          type="submit"
          :disabled="loading"
          class="login-button"
        >
          <span v-if="loading">Iniciando sesión...</span>
          <span v-else>Iniciar Sesión</span>
        </button>

        <div class="register-link">
          <NuxtLink to="/register" class="link-text">
            ¿No tienes cuenta? Regístrate aquí
          </NuxtLink>
        </div>
      </form>

      <div class="footer">
        <p>Hecho por GOBY Agencia Digital.</p>
        <p>©2025 Hermandad Señor de los Milagros - Todos los derechos reservados</p>
        <p>Soporte Técnico - 947 375 986</p>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
  definePageMeta({
  middleware: 'guest'
})

const { login } = useAuth()
const router = useRouter()

const form = reactive({
  username: '',
  password: '',
  rememberMe: false
})

const loading = ref(false)
const error = ref('')

const handleLogin = async () => {
  if (loading.value) return
  
  loading.value = true
  error.value = ''

  try {
    const response = await login(form)
    
    if (response.success) {
      await nextTick()
      
      // Redirección basada en el rol del usuario
      const userRole = response.user?.role?.name
      
      switch (userRole) {
        case 'Superadministrador':
        case 'Mayordomo':
          await router.push('/dashboard')
          break
        case 'Tesorero':
          await router.push('/ingresos')
          break
        case 'Secretaria':
          await router.push('/secretaria/activos')
          break
        case 'Fiscalizador':
          await router.push('/fiscalizacion')
          break
        default:
          // Por defecto ir al dashboard
          await router.push('/dashboard')
      }
    } else {
      error.value = response.message
    }
  } catch (err) {
    error.value = 'Error de conexión'
  } finally {
    loading.value = false
  }
}
</script>

<style scoped>
.login-container {
  min-height: 100vh;
  position: relative;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 20px;
}

.background-image {
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background-image: url('/assets/img/iglesia.jpg');
  background-size: cover;
  background-position: center;
  background-repeat: no-repeat;
  z-index: 1;
}

.purple-overlay {
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background-color: rgba(93, 29, 102, 0.8); /* #5D1D66 con transparencia */
  z-index: 2;
}

.login-content {
  position: relative;
  z-index: 3;
  max-width: 400px;
  width: 100%;
  background: rgba(255, 255, 255, 0.4);
  backdrop-filter: blur(5px);
  border-radius: 20px;
  padding: 40px 30px;
  border: 1px solid rgba(255, 190, 9, 0.3);
  box-shadow: 0 0 30px rgba(255, 190, 9, 0.2);
}

.logo-section {
  text-align: center;
  margin-bottom: 30px;
}

.golden-frame {
  width: 100px;
  height: 100px;
  margin: 0 auto 20px;
  border: 3px solid #FFBE09;
  border-radius: 50%;
  padding: 8px;
  background: rgba(255, 190, 9, 0.1);
  box-shadow: 
    0 0 20px #FFBE09,
    0 0 40px rgba(255, 190, 9, 0.3);
}

.logo-image {
  width: 100%;
  height: 100%;
  border-radius: 50%;
  object-fit: cover;
}

.login-title {
  color: #FFBE09;
  font-size: 28px;
  font-weight: bold;
  margin-bottom: 8px;
  text-shadow: 0 0 10px rgba(255, 190, 9, 0.5);
}

.login-subtitle {
  color: #E9D5FF;
  font-size: 14px;
}

.login-form {
  space-y: 24px;
}

.form-group {
  margin-bottom: 20px;
}

.form-label {
  display: block;
  color: #333;
  font-size: 14px;
  font-weight: 500;
  margin-bottom: 8px;
}

.form-input {
  width: 100%;
  padding: 12px 16px;
  background: rgba(255, 255, 255, 0.3);
  border: 1px solid rgba(255, 190, 9, 0.3);
  border-radius: 8px;
  color: #333;
  font-size: 14px;
  transition: all 0.3s ease;
}

.form-input::placeholder {
  color: rgba(255, 255, 255, 0.6);
}

.form-input:focus {
  outline: none;
  border-color: #FFBE09;
  box-shadow: 0 0 0 3px rgba(255, 190, 9, 0.2);
}

.remember-section {
  display: flex;
  align-items: center;
  margin-bottom: 20px;
}

.remember-checkbox {
  width: 16px;
  height: 16px;
  margin-right: 8px;
  accent-color: #FFBE09;
}

.remember-label {
  color: #E9D5FF;
  font-size: 14px;
}

.error-message {
  background: rgba(239, 68, 68, 0.2);
  border: 1px solid rgba(239, 68, 68, 0.5);
  color: #FECACA;
  padding: 12px;
  border-radius: 8px;
  margin-bottom: 20px;
  font-size: 14px;
}

.login-button {
  width: 100%;
  padding: 14px;
  background: linear-gradient(135deg, #FFBE09, #FFD700);
  color: #37123D;
  border: none;
  border-radius: 8px;
  font-size: 16px;
  font-weight: bold;
  cursor: pointer;
  transition: all 0.3s ease;
  margin-bottom: 20px;
}

.login-button:hover:not(:disabled) {
  transform: translateY(-2px);
  box-shadow: 0 10px 20px rgba(255, 190, 9, 0.3);
}

.login-button:disabled {
  opacity: 0.6;
  cursor: not-allowed;
}

.register-link {
  text-align: center;
  padding-top: 20px;
  border-top: 1px solid rgba(255, 255, 255, 0.2);
}

.link-text {
  color: #FFBE09;
  text-decoration: none;
  font-size: 14px;
  transition: color 0.3s ease;
}

.link-text:hover {
  color: #FFD700;
}

.footer {
  margin-top: 30px;
  text-align: center;
  color: rgba(255, 255, 255, 0.7);
  font-size: 12px;
  line-height: 1.4;
}

.footer p {
  margin: 2px 0;
}
</style>