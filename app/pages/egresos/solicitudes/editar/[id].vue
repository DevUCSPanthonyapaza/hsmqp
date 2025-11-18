<template>
  <div>
    <!-- Esta página solo redirige -->
  </div>
</template>

<script lang="ts" setup>
// Configuración de ruta
const route = useRoute()
const id = route.params.id

// Redirigir a la página de detalle con modo edición
onMounted(() => {
  navigateTo(`/egresos/solicitudes/${id}?edit=true`)
})
</script>