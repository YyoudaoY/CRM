import { defineStore } from 'pinia'
import { ref } from 'vue'
import { RouteRecordRaw } from 'vue-router'
import * as ElementPlusIconsVue from '@element-plus/icons-vue'

export interface MenuRoute {
  path: string
  name: string
  component?: () => Promise<any>
  meta?: {
    title: string
    icon?: string
    requiresAuth?: boolean
  }
  children?: MenuRoute[]
}

export const usePermissionStore = defineStore('permission', () => {
  const routes = ref<RouteRecordRaw[]>([])
  const hasLoadedRoutes = ref(false)

  const iconMap: Record<string, string> = {}
  Object.keys(ElementPlusIconsVue).forEach(key => {
    iconMap[key] = key
  })

  function generateRoutes() {
    hasLoadedRoutes.value = true
    // 模拟动态路由，实际应该从后端获取
    const dynamicRoutes: RouteRecordRaw[] = [
      // 动态路由将在这里添加
    ]
    routes.value = dynamicRoutes
    return Promise.resolve(dynamicRoutes)
  }

  function resetRoutes() {
    routes.value = []
    hasLoadedRoutes.value = false
  }

  return {
    routes,
    hasLoadedRoutes,
    generateRoutes,
    resetRoutes
  }
})
