<template>
  <div class="space-y-4">
    <div
      v-for="field in fields"
      :key="field.name"
      class="grid grid-cols-1 gap-2"
    >
      <label :for="field.name" class="text-sm font-medium text-gray-700">
        {{ field.label }}
        <span v-if="field.required" class="text-red-500">*</span>
      </label>
      
      <!-- Text Input -->
      <InputText
        v-if="field.type === 'text'"
        :id="field.name"
        v-model="field.value"
        :placeholder="field.label"
        :required="field.required"
        @input="handleUpdate(field.name, field.value)"
      />
      
      <!-- Number Input -->
      <InputNumber
        v-else-if="field.type === 'number'"
        :id="field.name"
        v-model="field.value"
        :placeholder="field.label"
        :required="field.required"
        @input="handleUpdate(field.name, field.value)"
      />
      
      <!-- Date Input -->
      <Calendar
        v-else-if="field.type === 'date'"
        :id="field.name"
        v-model="field.value"
        dateFormat="yy-mm-dd"
        :showIcon="true"
        :required="field.required"
        @date-select="handleUpdate(field.name, field.value)"
      />
      
      <!-- Select Input -->
      <Dropdown
        v-else-if="field.type === 'select'"
        :id="field.name"
        v-model="field.value"
        :options="field.options || []"
        :placeholder="'Seleccione ' + field.label"
        :required="field.required"
        @change="handleUpdate(field.name, field.value)"
      />
      
      <!-- Textarea -->
      <Textarea
        v-else-if="field.type === 'textarea'"
        :id="field.name"
        v-model="field.value"
        :placeholder="field.label"
        :required="field.required"
        :rows="4"
        @input="handleUpdate(field.name, field.value)"
      />
      
      <!-- Currency Input -->
      <InputNumber
        v-else-if="field.type === 'currency'"
        :id="field.name"
        v-model="field.value"
        mode="currency"
        currency="PEN"
        locale="es-PE"
        :required="field.required"
        @input="handleUpdate(field.name, field.value)"
      />
      
      <!-- Email Input -->
      <InputText
        v-else-if="field.type === 'email'"
        :id="field.name"
        v-model="field.value"
        type="email"
        :placeholder="field.label"
        :required="field.required"
        @input="handleUpdate(field.name, field.value)"
      />
      
      <!-- Default Text Input -->
      <InputText
        v-else
        :id="field.name"
        v-model="field.value"
        :placeholder="field.label"
        :required="field.required"
        @input="handleUpdate(field.name, field.value)"
      />
    </div>
  </div>
</template>

<script setup lang="ts">
interface Field {
  name: string;
  label: string;
  type: string;
  value: any;
  required?: boolean;
  options?: any[];
}

interface Props {
  fields: Field[];
}

const props = defineProps<Props>();

const emit = defineEmits<{
  update: [fieldName: string, value: any];
}>();

const handleUpdate = (fieldName: string, value: any) => {
  emit('update', fieldName, value);
};
</script>
