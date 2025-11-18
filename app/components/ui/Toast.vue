<template>
  <Teleport to="body">
    <div class="fixed top-4 right-4 z-50 space-y-3 max-w-sm w-full" aria-live="polite">
      <TransitionGroup
        enter-active-class="transform transition duration-300 ease-out"
        enter-from-class="translate-x-full opacity-0"
        enter-to-class="translate-x-0 opacity-100"
        leave-active-class="transform transition duration-200 ease-in"
        leave-from-class="translate-x-0 opacity-100"
        leave-to-class="translate-x-full opacity-0"
      >
        <div
          v-for="toast in toasts"
          :key="toast.id"
          :class="[
            'rounded-lg shadow-lg p-4 flex items-start gap-3 border-l-4',
            toastClasses[toast.type]
          ]"
          role="alert"
        >
          <!-- Icon -->
          <div class="flex-shrink-0">
            <component
              :is="toastIcons[toast.type]"
              :class="['w-6 h-6', toastIconClasses[toast.type]]"
              aria-hidden="true"
            />
          </div>

          <!-- Content -->
          <div class="flex-1 min-w-0">
            <p class="text-sm font-semibold" :class="toastTextClasses[toast.type]">
              {{ toast.title }}
            </p>
            <p v-if="toast.message" class="text-sm mt-1 text-gray-700">
              {{ toast.message }}
            </p>
          </div>

          <!-- Close button -->
          <button
            @click="dismiss(toast.id)"
            class="flex-shrink-0 text-gray-400 hover:text-gray-600 transition-colors"
            :aria-label="`Cerrar notificación: ${toast.title}`"
          >
            <XMarkIcon class="w-5 h-5" aria-hidden="true" />
          </button>
        </div>
      </TransitionGroup>
    </div>
  </Teleport>
</template>

<script setup lang="ts">
import { useToast } from '~/composables/useToast';
import {
  CheckCircleIcon,
  ExclamationTriangleIcon,
  XCircleIcon,
  InformationCircleIcon,
  XMarkIcon,
} from '@heroicons/vue/24/outline';

const { toasts, dismiss } = useToast();

const toastClasses = {
  success: 'bg-success-50 border-success-500',
  error: 'bg-danger-50 border-danger-500',
  warning: 'bg-warning-50 border-warning-500',
  info: 'bg-primary-50 border-primary-500',
};

const toastIconClasses = {
  success: 'text-success-600',
  error: 'text-danger-600',
  warning: 'text-warning-600',
  info: 'text-primary-600',
};

const toastTextClasses = {
  success: 'text-success-900',
  error: 'text-danger-900',
  warning: 'text-warning-900',
  info: 'text-primary-900',
};

const toastIcons = {
  success: CheckCircleIcon,
  error: XCircleIcon,
  warning: ExclamationTriangleIcon,
  info: InformationCircleIcon,
};
</script>
