<template>
  <div class="fotocheck-page">
    <div class="header">
      <h1>Generador de Fotochecks - HSMA</h1>
      <p>Crea credenciales para el personal del hospital</p>
    </div>
    
    <ClientOnly>
      <FotocheckGenerator />
      <template #fallback>
        <div class="loading">
          <p>Cargando generador de fotochecks...</p>
        </div>
      </template>
    </ClientOnly>
  </div>
</template>

<script setup>
// Nuxt importa automáticamente los componentes de la carpeta components
</script>

<style scoped>
.fotocheck-page {
  padding: 20px;
  max-width: 1400px;
  margin: 0 auto;
}

.header {
  text-align: center;
  margin-bottom: 30px;
  padding: 20px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  border-radius: 10px;
}

.header h1 {
  margin: 0;
  font-size: 2.5rem;
}

.header p {
  margin: 10px 0 0 0;
  font-size: 1.1rem;
  opacity: 0.9;
}

.loading {
  text-align: center;
  padding: 50px;
  font-size: 18px;
  color: #666;
}
</style>