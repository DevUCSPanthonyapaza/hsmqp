<template>
  <div>
    <NuxtRouteAnnouncer />
    <AuthInitializer>
      <NuxtLayout>
        <NuxtPage />
      </NuxtLayout>
    </AuthInitializer>
    <!-- Global Toast Notifications -->
    <Toast />
  </div>
</template>

<script setup lang="ts">
import Toast from '~/components/ui/Toast.vue';
</script>