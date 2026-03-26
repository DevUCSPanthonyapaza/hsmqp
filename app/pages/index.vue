<template>
  <div class="landing-container">
    <!-- Fondo -->
    <div class="background-image"></div>
    
    <!-- Capa de superposición morada -->
    <div class="overlay"></div>
    
    <!-- Contenido principal -->
    <div class="content">
      <header class="header">
        <div class="logo-section">
          <div class="logo-frame">
            <img 
              src="/assets/img/escudo_hsma.png" 
              alt="Escudo Hermandad Señor de los Milagros"
              class="logo"
            />
          </div>
          <div class="title-section">
            <h1 class="main-title">
              <span class="title-line">Hermandad del</span>
              <span class="title-line highlight">Señor de los Milagros</span>
              <span class="title-line">de Arequipa</span>
            </h1>
            <p class="subtitle">Tradición, fe y devoción desde 1950</p>
          </div>
        </div>
      </header>

      <main class="main-content">
        <div class="welcome-section">
          <div class="welcome-card">
            <h2 class="welcome-title">
              <span class="welcome-icon">✨</span>
              Bienvenido
            </h2>
            <p class="welcome-text">
              Sistema administrativo de la Hermandad del Señor de los Milagros de Arequipa.
              Accede al panel de administración para gestionar las actividades de nuestra hermandad.
            </p>
            
            <div class="features">
              <div class="feature">
                <span class="feature-icon">📊</span>
                <span class="feature-text">Gestión administrativa</span>
              </div>
              <div class="feature">
                <span class="feature-icon">👥</span>
                <span class="feature-text">Control de miembros</span>
              </div>
              <div class="feature">
                <span class="feature-icon">💰</span>
                <span class="feature-text">Administración financiera</span>
              </div>
              <div class="feature">
                <span class="feature-icon">📅</span>
                <span class="feature-text">Calendario de eventos</span>
              </div>
            </div>
          </div>
        </div>

        <div class="access-section">
          <div class="access-card">
            <div class="access-icon">
              <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor">
                <path d="M18 8h-1V6c0-2.76-2.24-5-5-5S7 3.24 7 6v2H6c-1.1 0-2 .9-2 2v10c0 1.1.9 2 2 2h12c1.1 0 2-.9 2-2V10c0-1.1-.9-2-2-2zm-6 9c-1.1 0-2-.9-2-2s.9-2 2-2 2 .9 2 2-.9 2-2 2zm3.1-9H8.9V6c0-1.71 1.39-3.1 3.1-3.1 1.71 0 3.1 1.39 3.1 3.1v2z"/>
              </svg>
            </div>
            
            <h3 class="access-title">Acceso al Sistema</h3>
            <p class="access-description">
              Accede con tus credenciales para entrar al panel administrativo de la hermandad.
            </p>
            
            <button 
              @click="goToLogin" 
              class="login-button"
            >
              <span class="button-icon">
                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor">
                  <path d="M10.09 15.59L11.5 17l5-5-5-5-1.41 1.41L12.67 11H3v2h9.67l-2.58 2.59zM19 3H5c-1.11 0-2 .9-2 2v4h2V5h14v14H5v-4H3v4c0 1.1.89 2 2 2h14c1.1 0 2-.9 2-2V5c0-1.1-.9-2-2-2z"/>
                </svg>
              </span>
              <span class="button-text">Iniciar Sesión</span>
            </button>
            
            <p class="access-note">
              ¿Problemas para acceder? Contacta al soporte técnico.
            </p>
          </div>
        </div>
      </main>

      <footer class="footer">
        <div class="footer-content">
          <div class="footer-info">
            <p class="footer-text">© 2025 Hermandad del Señor de los Milagros de Arequipa</p>
            <p class="footer-text">Todos los derechos reservados</p>
            <p class="footer-text">
              <span class="footer-icon">📞</span>
              Soporte Técnico: 947 375 986
            </p>
          </div>
          
          <div class="footer-credits">
            <p class="credits-text">Desarrollado por <strong>GOBY Agencia Digital</strong></p>
            <p class="credits-text">Desarrollador Principal: <strong>Anthony Jhon Apaza Chambi</strong></p>
            <p class="credits-text">
              <span class="contact-icon">📱</span>
              Contacto: +51 939 127 033
            </p>
          </div>
        </div>
      </footer>
    </div>
  </div>
</template>

<script setup lang="ts">
const { isLoggedIn, initAuth } = useAuth()
const router = useRouter()

// Inicializar auth y redirigir si ya está autenticado
onMounted(() => {
  initAuth()
})

watchEffect(() => {
  if (isLoggedIn?.value) {
    router.push('/dashboard')
  }
})

const goToLogin = () => {
  router.push('/login')
}
</script>

<style scoped>
.landing-container {
  min-height: 100vh;
  position: relative;
  display: flex;
  flex-direction: column;
  overflow: hidden;
}

.background-image {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background-image: url('/assets/img/iglesia.jpg');
  background-size: cover;
  background-position: center;
  background-repeat: no-repeat;
  z-index: 1;
  filter: brightness(0.8);
}

.overlay {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: linear-gradient(
    135deg,
    rgba(93, 29, 102, 0.9) 0%,
    rgba(55, 18, 61, 0.85) 50%,
    rgba(93, 29, 102, 0.8) 100%
  );
  z-index: 2;
}

.content {
  position: relative;
  z-index: 3;
  flex: 1;
  display: flex;
  flex-direction: column;
  padding: 2rem;
  max-width: 1400px;
  margin: 0 auto;
  width: 100%;
}

/* Header */
.header {
  margin-bottom: 3rem;
}

.logo-section {
  display: flex;
  align-items: center;
  gap: 2rem;
  flex-wrap: wrap;
}

.logo-frame {
  width: 120px;
  height: 120px;
  border: 4px solid #FFBE09;
  border-radius: 50%;
  padding: 12px;
  background: rgba(255, 190, 9, 0.1);
  box-shadow: 
    0 0 25px rgba(255, 190, 9, 0.4),
    inset 0 0 20px rgba(255, 190, 9, 0.1);
  backdrop-filter: blur(10px);
}

.logo {
  width: 100%;
  height: 100%;
  border-radius: 50%;
  object-fit: cover;
}

.title-section {
  flex: 1;
}

.main-title {
  color: white;
  font-size: 2.5rem;
  font-weight: 800;
  line-height: 1.2;
  margin-bottom: 0.5rem;
  text-shadow: 0 2px 10px rgba(0, 0, 0, 0.3);
}

.title-line {
  display: block;
}

.highlight {
  color: #FFBE09;
  font-size: 3rem;
  background: linear-gradient(45deg, #FFBE09, #FFD700);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
  text-shadow: 0 0 30px rgba(255, 190, 9, 0.3);
}

.subtitle {
  color: rgba(255, 255, 255, 0.8);
  font-size: 1.1rem;
  font-style: italic;
  margin-top: 0.5rem;
}

/* Main Content */
.main-content {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 3rem;
  flex: 1;
  margin: 2rem 0;
}

@media (max-width: 1024px) {
  .main-content {
    grid-template-columns: 1fr;
    gap: 2rem;
  }
}

/* Welcome Section */
.welcome-card {
  background: rgba(255, 255, 255, 0.1);
  backdrop-filter: blur(20px);
  border-radius: 20px;
  padding: 2.5rem;
  border: 1px solid rgba(255, 190, 9, 0.2);
  box-shadow: 
    0 10px 30px rgba(0, 0, 0, 0.2),
    0 0 40px rgba(255, 190, 9, 0.1);
  height: 100%;
}

.welcome-title {
  color: #FFBE09;
  font-size: 2rem;
  font-weight: 700;
  margin-bottom: 1.5rem;
  display: flex;
  align-items: center;
  gap: 0.75rem;
}

.welcome-icon {
  font-size: 1.5rem;
}

.welcome-text {
  color: rgba(255, 255, 255, 0.9);
  font-size: 1.1rem;
  line-height: 1.6;
  margin-bottom: 2rem;
}

.features {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: 1rem;
  margin-top: 2rem;
}

@media (max-width: 768px) {
  .features {
    grid-template-columns: 1fr;
  }
}

.feature {
  display: flex;
  align-items: center;
  gap: 0.75rem;
  padding: 0.75rem;
  background: rgba(255, 255, 255, 0.05);
  border-radius: 10px;
  border: 1px solid rgba(255, 190, 9, 0.1);
  transition: all 0.3s ease;
}

.feature:hover {
  background: rgba(255, 190, 9, 0.1);
  transform: translateY(-2px);
}

.feature-icon {
  font-size: 1.25rem;
  color: #FFBE09;
}

.feature-text {
  color: rgba(255, 255, 255, 0.9);
  font-size: 0.9rem;
}

/* Access Section */
.access-card {
  background: rgba(255, 255, 255, 0.15);
  backdrop-filter: blur(20px);
  border-radius: 20px;
  padding: 3rem;
  text-align: center;
  border: 2px solid rgba(255, 190, 9, 0.3);
  box-shadow: 
    0 15px 35px rgba(0, 0, 0, 0.3),
    0 0 50px rgba(255, 190, 9, 0.2);
  display: flex;
  flex-direction: column;
  align-items: center;
  height: 100%;
  justify-content: center;
}

.access-icon {
  width: 80px;
  height: 80px;
  background: linear-gradient(135deg, #FFBE09, #FFD700);
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  margin-bottom: 1.5rem;
  box-shadow: 0 10px 20px rgba(255, 190, 9, 0.3);
}

.access-icon svg {
  width: 40px;
  height: 40px;
  color: #37123D;
}

.access-title {
  color: #FFBE09;
  font-size: 1.75rem;
  font-weight: 700;
  margin-bottom: 1rem;
  text-shadow: 0 0 20px rgba(255, 190, 9, 0.3);
}

.access-description {
  color: rgba(255, 255, 255, 0.9);
  font-size: 1rem;
  line-height: 1.5;
  margin-bottom: 2rem;
  max-width: 300px;
}

.login-button {
  background: linear-gradient(135deg, #FFBE09, #FFD700);
  color: #37123D;
  border: none;
  border-radius: 12px;
  padding: 1rem 2.5rem;
  font-size: 1.1rem;
  font-weight: 700;
  cursor: pointer;
  display: flex;
  align-items: center;
  gap: 0.75rem;
  transition: all 0.3s ease;
  margin: 1.5rem 0;
  box-shadow: 0 10px 20px rgba(255, 190, 9, 0.3);
}

.login-button:hover {
  transform: translateY(-3px);
  box-shadow: 
    0 15px 30px rgba(255, 190, 9, 0.4),
    0 0 40px rgba(255, 190, 9, 0.2);
}

.login-button:active {
  transform: translateY(-1px);
}

.button-icon {
  display: flex;
  align-items: center;
}

.button-icon svg {
  width: 20px;
  height: 20px;
}

.access-note {
  color: rgba(255, 255, 255, 0.7);
  font-size: 0.9rem;
  margin-top: 1rem;
}

/* Footer */
.footer {
  margin-top: 3rem;
  padding-top: 2rem;
  border-top: 1px solid rgba(255, 255, 255, 0.1);
}

.footer-content {
  display: flex;
  justify-content: space-between;
  align-items: center;
  flex-wrap: wrap;
  gap: 1.5rem;
}

@media (max-width: 768px) {
  .footer-content {
    flex-direction: column;
    text-align: center;
  }
}

.footer-text {
  color: rgba(255, 255, 255, 0.7);
  font-size: 0.9rem;
  margin: 0.25rem 0;
}

.footer-icon {
  margin-right: 0.5rem;
  color: #FFBE09;
}

.credits-text {
  color: rgba(255, 255, 255, 0.5);
  font-size: 0.85rem;
  margin: 0.25rem 0;
  text-align: right;
}

@media (max-width: 768px) {
  .credits-text {
    text-align: center;
  }
}

/* Responsive */
@media (max-width: 640px) {
  .content {
    padding: 1rem;
  }
  
  .main-title {
    font-size: 1.75rem;
  }
  
  .highlight {
    font-size: 2rem;
  }
  
  .welcome-card,
  .access-card {
    padding: 1.5rem;
  }
  
  .logo-section {
    justify-content: center;
    text-align: center;
  }
}
</style>