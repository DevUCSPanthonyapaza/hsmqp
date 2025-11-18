import { defineNuxtPlugin } from '#app';
import PrimeVue from 'primevue/config';
import Button from 'primevue/button';
import Card from 'primevue/card';
import DataTable from 'primevue/datatable';
import Column from 'primevue/column';
import Badge from 'primevue/badge';
import ProgressSpinner from 'primevue/progressspinner';
import Chip from 'primevue/chip';
import ProgressBar from 'primevue/progressbar';
import InputText from 'primevue/inputtext' // ← Agregar esto
import Textarea from 'primevue/textarea'   // ← Agregar esto (por si acaso)
import Dropdown from 'primevue/dropdown'   // ← Agregar esto (por si acaso)

import Dialog from 'primevue/dialog'
import Toast from 'primevue/toast'
import ToastService from 'primevue/toastservice'
import Paginator from 'primevue/paginator'      // ← Agregar esto
import Calendar from 'primevue/calendar'        // ← Agregar esto
import MultiSelect from 'primevue/multiselect'  // ← Agregar esto

export default defineNuxtPlugin(nuxtApp => {
  nuxtApp.vueApp.use(PrimeVue, {
    ripple: true,
    inputStyle: 'filled'
  });

  // Componentes globales
  nuxtApp.vueApp.component('Button', Button);
  nuxtApp.vueApp.component('Card', Card);
  nuxtApp.vueApp.component('DataTable', DataTable);
  nuxtApp.vueApp.component('Column', Column);
  nuxtApp.vueApp.component('Badge', Badge);
  nuxtApp.vueApp.component('ProgressSpinner', ProgressSpinner);
  nuxtApp.vueApp.component('Chip', Chip);
  nuxtApp.vueApp.component('ProgressBar', ProgressBar);
  nuxtApp.vueApp.component('InputText', InputText);
  nuxtApp.vueApp.component('Textarea', Textarea);
  nuxtApp.vueApp.component('Dropdown', Dropdown);
  nuxtApp.vueApp.component('Dialog', Dialog);
  nuxtApp.vueApp.component('Toast', Toast);
  nuxtApp.vueApp.component('Paginator', Paginator);
  nuxtApp.vueApp.component('Calendar', Calendar);
  nuxtApp.vueApp.component('MultiSelect', MultiSelect);

  // Servicios
  nuxtApp.vueApp.use(ToastService);
});