<template>
  <div class="login-container">

    <Card class="login-card">

      <template #title>
        Sign In
      </template>

      <template #content>
        <div class="field">
          <label for="email">Email</label>
          <InputText v-model="email" class="w-full" />
        </div>

        <div class="field">
          <label for="password">Password</label>
          <Password v-model="password" toggleMask class="w-full" />

        </div>

        <Button
          label="Login"
          class="w-full mt-3"
          :loading="loading"
          @click="submit"
        />
      </template>

    </Card>

  </div>
</template>

<script setup lang="ts">
import { ref } from "vue"
import { useRouter } from "vue-router"

import Card from "primevue/card"
import InputText from "primevue/inputtext"
import Password from "primevue/password"
import Button from "primevue/button"

import { login } from "../api/client"

const email = ref("")
const password = ref("")
const loading = ref(false)

const router = useRouter()

const submit = async () => {
  loading.value = true

  const res = await login(email.value, password.value)

  loading.value = false

  if (res.success) {
    localStorage.setItem("auth", "true")
    router.push("/")
  }
}
</script>

<style scoped>
.login-container {
  display: flex;
  justify-content: center;
  align-items: center;
  height: 100vh;
  background: #f4f4f4;
}

.login-card {
  width: 400px;
}
</style>
