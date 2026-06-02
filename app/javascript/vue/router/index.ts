import { createRouter, createWebHistory } from "vue-router"

import Login from "../pages/Login.vue"
import Dashboard from "../pages/Dashboard.vue"

const routes = [
  { path: "/login", component: Login },
  { path: "/", component: Dashboard, meta: { requiresAuth: true } }
]

const router = createRouter({
  history: createWebHistory(),
  routes
})

// auth guard
router.beforeEach((to, from, next) => {
  const loggedIn = localStorage.getItem("auth") === "true"

  if (to.meta.requiresAuth && !loggedIn) {
    next("/login")
  } else {
    next()
  }
})

export default router
