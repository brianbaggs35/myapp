<template>
  <div>
    <InputText v-model="email" placeholder="Email" />
    <Password v-model="password" placeholder="Password" />
    <Button label="Login" />
  </div>
</template>

<script setup lang="ts">
import { ref } from 'vue'

import InputText from 'primevue/inputtext'
import Password from 'primevue/password'
import Button from 'primevue/button'

const email = ref('')
const password = ref('')
</script>
