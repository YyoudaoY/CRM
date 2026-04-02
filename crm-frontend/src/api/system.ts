import { http } from '@/utils/request'

export const getUserListApi = (params: any) => {
  return http.get('/system/users', params)
}

export const getUserDetailApi = (id: number) => {
  return http.get(`/system/users/${id}`)
}

export const createUserApi = (data: any) => {
  return http.post('/system/users', data)
}

export const updateUserApi = (id: number, data: any) => {
  return http.put(`/system/users/${id}`, data)
}

export const deleteUserApi = (id: number) => {
  return http.delete(`/system/users/${id}`)
}

export const resetPasswordApi = (id: number) => {
  return http.put(`/system/users/${id}/password`)
}

export const toggleUserStatusApi = (id: number, status: number) => {
  return http.put(`/system/users/${id}/status`, { status })
}
