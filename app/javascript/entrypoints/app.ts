import { createApp } from "vue"
import PrimeVue from "primevue/config"

import Button from "primevue/button"
import InputText from "primevue/inputtext"
import Password from "primevue/password"

import App from "../vue/App.vue"
import router from "../vue/router"

const app = createApp(App)

app.use(router)
app.use(PrimeVue)

// optional global components (cleaner UX)
app.component("Button", Button)
app.component("InputText", InputText)
app.component("Password", Password)

app.mount("#app")
