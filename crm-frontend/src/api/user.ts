import { http } from '@/utils/request'
import type { LoginForm, LoginResponse, UserInfo } from '@/types/user'

export const loginApi = (data: LoginForm) => {
  return http.post<LoginResponse>('/auth/login', data)
}

export const logoutApi = () => {
  return http.post('/auth/logout')
}

export const getUserInfoApi = () => {
  return http.get<UserInfo>('/user/info')
}

export const updatePasswordApi = (data: { oldPassword: string; newPassword: string }) => {
  return http.put('/user/password', data)
}
