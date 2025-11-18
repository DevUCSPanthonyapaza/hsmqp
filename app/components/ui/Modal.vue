<template>
  <Teleport to="body">
    <Transition name="modal">
      <div
        v-if="modelValue"
        class="fixed inset-0 z-50 overflow-y-auto"
        @click="handleBackdropClick"
      >
        <!-- Backdrop -->
        <div class="fixed inset-0 bg-black transition-opacity" :class="backdropOpacity"></div>

        <!-- Modal Container -->
        <div class="flex min-h-full items-center justify-center p-4 text-center sm:p-0">
          <div
            ref="modalRef"
            :class="[
              'relative transform overflow-hidden rounded-xl bg-white text-left shadow-2xl transition-all',
              sizeClasses,
              fullscreenOnMobile && 'mobile-fullscreen'
            ]"
            role="dialog"
            :aria-modal="true"
            :aria-labelledby="titleId"
          >
            <!-- Header -->
            <div
              v-if="!hideHeader"
              class="sticky top-0 z-10 flex items-center justify-between border-b border-gray-200 bg-white px-6 py-4"
            >
              <div class="flex items-center gap-3">
                <component
                  v-if="icon"
                  :is="icon"
                  :class="['h-6 w-6', iconColor]"
                  aria-hidden="true"
                />
                <h3
                  :id="titleId"
                  class="text-xl font-bold text-gray-900"
                >
                  {{ title }}
                </h3>
              </div>
              <button
                v-if="!hideClose"
                @click="close"
                class="rounded-lg p-2 text-gray-400 transition-colors hover:bg-gray-100 hover:text-gray-600 focus:outline-none focus:ring-2 focus:ring-primary-500"
                aria-label="Cerrar modal"
              >
                <XMarkIcon class="h-6 w-6" aria-hidden="true" />
              </button>
            </div>

            <!-- Body -->
            <div
              :class="[
                'max-h-[calc(100vh-200px)] overflow-y-auto',
                noPadding ? '' : 'p-6'
              ]"
            >
              <slot></slot>
            </div>

            <!-- Footer -->
            <div
              v-if="!hideFooter || $slots.footer"
              class="sticky bottom-0 z-10 border-t border-gray-200 bg-gray-50 px-6 py-4"
            >
              <slot name="footer">
                <div class="flex justify-end gap-3">
                  <button
                    v-if="showCancelButton"
                    @click="cancel"
                    :disabled="loading"
                    class="rounded-lg border border-gray-300 px-4 py-2 font-medium text-gray-700 transition-colors hover:border-gray-400 hover:bg-gray-50 disabled:cursor-not-allowed disabled:opacity-50"
                  >
                    {{ cancelText }}
                  </button>
                  <button
                    v-if="showConfirmButton"
                    @click="confirm"
                    :disabled="loading || confirmDisabled"
                    :class="[
                      'inline-flex items-center gap-2 rounded-lg px-4 py-2 font-medium text-white transition-colors disabled:cursor-not-allowed disabled:opacity-50',
                      confirmButtonClass
                    ]"
                  >
                    <span
                      v-if="loading"
                      class="h-4 w-4 animate-spin rounded-full border-2 border-white border-t-transparent"
                    ></span>
                    {{ loading ? loadingText : confirmText }}
                  </button>
                </div>
              </slot>
            </div>
          </div>
        </div>
      </div>
    </Transition>
  </Teleport>
</template>

<script setup lang="ts">
import { XMarkIcon } from '@heroicons/vue/24/outline';
import type { Component } from 'vue';

interface Props {
  modelValue: boolean;
  title?: string;
  size?: 'sm' | 'md' | 'lg' | 'xl' | 'full';
  icon?: Component;
  iconColor?: string;
  hideHeader?: boolean;
  hideFooter?: boolean;
  hideClose?: boolean;
  noPadding?: boolean;
  closeOnBackdrop?: boolean;
  closeOnEscape?: boolean;
  fullscreenOnMobile?: boolean;
  showCancelButton?: boolean;
  showConfirmButton?: boolean;
  cancelText?: string;
  confirmText?: string;
  loadingText?: string;
  loading?: boolean;
  confirmDisabled?: boolean;
  confirmButtonClass?: string;
}

const props = withDefaults(defineProps<Props>(), {
  title: '',
  size: 'md',
  iconColor: 'text-primary-600',
  hideHeader: false,
  hideFooter: false,
  hideClose: false,
  noPadding: false,
  closeOnBackdrop: true,
  closeOnEscape: true,
  fullscreenOnMobile: true,
  showCancelButton: true,
  showConfirmButton: true,
  cancelText: 'Cancelar',
  confirmText: 'Confirmar',
  loadingText: 'Procesando...',
  loading: false,
  confirmDisabled: false,
  confirmButtonClass: 'bg-primary-600 hover:bg-primary-700 bg-purple-600 '
});

const emit = defineEmits<{
  'update:modelValue': [value: boolean];
  'confirm': [];
  'cancel': [];
  'close': [];
}>();

const modalRef = ref<HTMLElement | null>(null);
const titleId = `modal-title-${Math.random().toString(36).substr(2, 9)}`;

// Size classes
const sizeClasses = computed(() => {
  const sizes = {
    sm: 'sm:max-w-sm sm:w-full',
    md: 'sm:max-w-md sm:w-full',
    lg: 'sm:max-w-lg sm:w-full',
    xl: 'sm:max-w-2xl sm:w-full',
    full: 'sm:max-w-6xl sm:w-full'
  };
  return sizes[props.size];
});

// Backdrop opacity for animation
const backdropOpacity = computed(() => 
  props.modelValue ? 'bg-opacity-50' : 'bg-opacity-0'
);

// Close handlers
const close = () => {
  emit('update:modelValue', false);
  emit('close');
};

const confirm = () => {
  emit('confirm');
};

const cancel = () => {
  emit('cancel');
  close();
};

const handleBackdropClick = (e: MouseEvent) => {
  if (props.closeOnBackdrop && e.target === e.currentTarget) {
    close();
  }
};

// Keyboard handling
const handleEscape = (e: KeyboardEvent) => {
  if (props.closeOnEscape && e.key === 'Escape' && props.modelValue) {
    close();
  }
};

// Focus trap
const trapFocus = (e: KeyboardEvent) => {
  if (!props.modelValue || !modalRef.value) return;

  const focusableElements = modalRef.value.querySelectorAll(
    'button, [href], input, select, textarea, [tabindex]:not([tabindex="-1"])'
  );
  const firstElement = focusableElements[0] as HTMLElement;
  const lastElement = focusableElements[focusableElements.length - 1] as HTMLElement;

  if (e.key === 'Tab') {
    if (e.shiftKey && document.activeElement === firstElement) {
      e.preventDefault();
      lastElement?.focus();
    } else if (!e.shiftKey && document.activeElement === lastElement) {
      e.preventDefault();
      firstElement?.focus();
    }
  }
};

// Lifecycle
onMounted(() => {
  document.addEventListener('keydown', handleEscape);
  document.addEventListener('keydown', trapFocus);
});

onUnmounted(() => {
  document.removeEventListener('keydown', handleEscape);
  document.removeEventListener('keydown', trapFocus);
});

// Watch for modal open to prevent body scroll
watch(() => props.modelValue, (isOpen) => {
  if (isOpen) {
    document.body.style.overflow = 'hidden';
    // Focus first focusable element
    nextTick(() => {
      const firstFocusable = modalRef.value?.querySelector<HTMLElement>(
        'button, [href], input, select, textarea, [tabindex]:not([tabindex="-1"])'
      );
      firstFocusable?.focus();
    });
  } else {
    document.body.style.overflow = '';
  }
});
</script>

<style scoped>
/* Modal transitions */
.modal-enter-active,
.modal-leave-active {
  transition: opacity 0.3s ease;
}

.modal-enter-from,
.modal-leave-to {
  opacity: 0;
}

.modal-enter-active > div > div,
.modal-leave-active > div > div {
  transition: transform 0.3s ease, opacity 0.3s ease;
}

.modal-enter-from > div > div {
  transform: scale(0.95) translateY(20px);
  opacity: 0;
}

.modal-leave-to > div > div {
  transform: scale(0.95) translateY(20px);
  opacity: 0;
}

/* Mobile fullscreen */
@media (max-width: 640px) {
  .mobile-fullscreen {
    position: fixed;
    inset: 0;
    width: 100% !important;
    max-width: 100% !important;
    height: 100vh;
    margin: 0;
    border-radius: 0;
  }

  .mobile-fullscreen .max-h-\[calc\(100vh-200px\)\] {
    max-height: calc(100vh - 140px);
  }
}

/* Smooth scrolling */
.overflow-y-auto {
  scrollbar-width: thin;
  scrollbar-color: rgb(203 213 225) transparent;
}

.overflow-y-auto::-webkit-scrollbar {
  width: 6px;
}

.overflow-y-auto::-webkit-scrollbar-track {
  background: transparent;
}

.overflow-y-auto::-webkit-scrollbar-thumb {
  background-color: rgb(203 213 225);
  border-radius: 3px;
}

.overflow-y-auto::-webkit-scrollbar-thumb:hover {
  background-color: rgb(148 163 184);
}
</style>
