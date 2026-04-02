export interface ApiResponse<T = any> {
  code: number
  message: string
  data: T
}

export interface PageParams {
  page: number
  pageSize: number
}

export interface PageResult<T> {
  records: T[]
  total: number
  page: number
  pageSize: number
}

export interface DictItem {
  id: number
  dictType: string
  dictLabel: string
  dictValue: string
  dictSort: number
  status: number
  remark?: string
}

export interface RouteMeta {
  title?: string
  icon?: string
  requiresAuth?: boolean
  hidden?: boolean
  roles?: string[]
}
