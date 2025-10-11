<template>
  <div
    class="min-h-screen w-full bg-cover bg-center bg-no-repeat flex items-center justify-center"
    style="background-image: url('/assets/img/iglesia.jpg');"
  >
    <h1 class="text-white text-3xl md:text-5xl font-extrabold text-center drop-shadow-lg">
      Hermandad del Señor de los Milagros de Arequipa
    </h1>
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
</script>