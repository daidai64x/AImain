import axios from 'axios'
import { Message } from 'element-ui'
import router from '@/router'

const request = axios.create({
  baseURL: '/api',
  timeout: 30000
})

request.interceptors.request.use(
  config => {
    const token = localStorage.getItem('token')
    if (token) {
      config.headers['Authorization'] = `Bearer ${token}`
    }
    return config
  },
  error => {
    return Promise.reject(error)
  }
)

request.interceptors.response.use(
  response => {
    return response.data
  },
  error => {
    if (error.response) {
      const { status, data } = error.response
      if (status === 401) {
        localStorage.removeItem('token')
        localStorage.removeItem('user')
        Message.error('登录已过期，请重新登录')
        if (router.currentRoute.path !== '/login') {
          router.push('/login')
        }
      } else if (status === 403) {
        const message = data?.message || '无权限访问'
        Message.error(message)
        if (message === '请先绑定QQ邮箱' && router.currentRoute.path !== '/bind-email-required') {
          router.push('/bind-email-required?redirect=' + encodeURIComponent(router.currentRoute.fullPath))
        }
      } else {
        Message.error(data?.message || '请求失败')
      }
    } else {
      Message.error('网络错误')
    }
    return Promise.reject(error)
  }
)

export default request

