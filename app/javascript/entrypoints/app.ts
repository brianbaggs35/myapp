import { createApp } from "vue"
import App from "../vue/App.vue"
import router from "../vue/router"
import { createPinia } from "pinia"

const app = createApp(App)

app.use(router)
app.use(createPinia())

app.mount("#app")
