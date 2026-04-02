import { http } from '@/utils/request'
import type { ApiResponse, PageResult } from '@/types/common'

export interface Customer {
  id: number
  name: string
  company: string
  industry: string
  scale: string
  status: string
  level: string
  source: string
  ownerId: number
  address: string
  website: string
  remark: string
  createdAt: string
  updatedAt: string
}

export const getCustomerListApi = (params: any) => {
  return http.get<PageResult<Customer>>('/customers', params)
}

export const getCustomerDetailApi = (id: number) => {
  return http.get<Customer>(`/customers/${id}`)
}

export const createCustomerApi = (data: Customer) => {
  return http.post('/customers', data)
}

export const updateCustomerApi = (id: number, data: Customer) => {
  return http.put(`/customers/${id}`, data)
}

export const deleteCustomerApi = (id: number) => {
  return http.delete(`/customers/${id}`)
}

export const checkNameExistsApi = (name: string) => {
  return http.get('/customers/check/name', { name })
}

export const checkCompanyExistsApi = (company: string) => {
  return http.get('/customers/check/company', { company })
}
