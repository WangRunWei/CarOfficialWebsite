import { createRouter, createWebHistory } from 'vue-router'

const router = createRouter({
  history: createWebHistory(import.meta.env.BASE_URL),
  routes: [
    {
      path: '/',
      name: 'home',
      component: () => import('@/views/website/HomeView.vue'),
      meta: { title: '首页' }
    },
    {
      path: '/cars',
      name: 'cars',
      component: () => import('@/views/website/CarListView.vue'),
      meta: { title: '所有车型' }
    },
    {
      path: '/cars/:id',
      name: 'carDetail',
      component: () => import('@/views/website/CarDetailView.vue'),
      meta: { title: '车型详情' }
    },
    {
      path: '/technology',
      name: 'technology',
      component: () => import('@/views/website/TechnologyView.vue'),
      meta: { title: '核心技术' }
    },
    {
      path: '/factory',
      name: 'factory',
      component: () => import('@/views/website/FactoryView.vue'),
      meta: { title: '汽车工厂' }
    },
    {
      path: '/service',
      name: 'service',
      component: () => import('@/views/website/ServiceView.vue'),
      meta: { title: '服务介绍' }
    },
    {
      path: '/login',
      name: 'login',
      component: () => import('@/views/website/LoginView.vue'),
      meta: { title: '登录' }
    },
    {
      path: '/register',
      name: 'register',
      component: () => import('@/views/website/RegisterView.vue'),
      meta: { title: '注册' }
    },
    {
      path: '/admin',
      name: 'admin',
      component: () => import('@/views/admin/AdminLayout.vue'),
      meta: { title: '后台管理' },
      children: [
        {
          path: '',
          redirect: '/admin/dashboard'
        },
        {
          path: 'dashboard',
          name: 'dashboard',
          component: () => import('@/views/admin/DashboardView.vue'),
          meta: { title: '仪表盘' }
        },
        {
          path: 'cars',
          name: 'adminCars',
          component: () => import('@/views/admin/CarManageView.vue'),
          meta: { title: '车型管理' }
        },
        {
          path: 'articles',
          name: 'adminArticles',
          component: () => import('@/views/admin/ArticleManageView.vue'),
          meta: { title: '文章管理' }
        }
      ]
    }
  ]
})

export default router
