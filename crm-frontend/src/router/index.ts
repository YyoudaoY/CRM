import { createRouter, createWebHistory, RouteRecordRaw } from 'vue-router'
import { useUserStore } from '@/stores/user'
import { usePermissionStore } from '@/stores/permission'

const routes: RouteRecordRaw[] = [
  {
    path: '/login',
    name: 'Login',
    component: () => import('@/views/system/Login.vue'),
    meta: { title: '登录', requiresAuth: false }
  },
  {
    path: '/',
    name: 'Layout',
    component: () => import('@/layouts/MainLayout.vue'),
    redirect: '/dashboard',
    meta: { requiresAuth: true },
    children: [
      {
        path: '/dashboard',
        name: 'Dashboard',
        component: () => import('@/views/dashboard/Dashboard.vue'),
        meta: { title: '工作台', icon: 'House', requiresAuth: true }
      },
      {
        path: '/system',
        name: 'System',
        meta: { title: '系统管理', icon: 'Setting', requiresAuth: true },
        children: [
          {
            path: '/system/users',
            name: 'Users',
            component: () => import('@/views/system/Users.vue'),
            meta: { title: '用户管理', requiresAuth: true }
          },
          {
            path: '/system/roles',
            name: 'Roles',
            component: () => import('@/views/system/Roles.vue'),
            meta: { title: '角色管理', requiresAuth: true }
          },
          {
            path: '/system/dictionaries',
            name: 'Dictionaries',
            component: () => import('@/views/system/Dictionaries.vue'),
            meta: { title: '数据字典', requiresAuth: true }
          }
        ]
      }
    ]
  }
]

const router = createRouter({
  history: createWebHistory(),
  routes
})

// 路由守卫
router.beforeEach(async (to, from, next) => {
  const userStore = useUserStore()
  const permissionStore = usePermissionStore()
  const token = userStore.token

  if (to.meta.requiresAuth !== false) {
    if (!token) {
      next('/login')
      return
    }

    // 如果还没有加载动态路由，则加载
    if (!permissionStore.hasLoadedRoutes) {
      try {
        await permissionStore.generateRoutes()
        // 添加动态路由
        permissionStore.routes.forEach(route => {
          router.addRoute('Layout', route)
        })
        next({ ...to, replace: true })
      } catch (error) {
        userStore.logout()
        next('/login')
      }
    }
  } else {
    if (token && to.path === '/login') {
      next('/dashboard')
    } else {
      next()
    }
  }
})

export default router
