import { createRouter, createWebHistory } from 'vue-router'
import HomeView from '../views/HomeView.vue'
import Assessment from '../views/Assessment.vue'
import BrainTest from '../views/BrainTest.vue'

const router = createRouter({
  history: createWebHistory(import.meta.env.BASE_URL),
  routes: [
    {
      path: '/',
      name: 'home',
      component: HomeView
    },
    {
      path: '/assessment',
      name: 'assessment',
      component: Assessment
    },
    {
      path: '/brain-test',
      name: 'brain-test',
      component: BrainTest
    },
    {
      path: '/admin',
      name: 'admin',
      component: () => import('../views/AdminView.vue')
    }
  ]
})

export default router
