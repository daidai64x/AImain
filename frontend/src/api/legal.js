import request from './request'

export function getLegalPlatforms() {
  return request.get('/legal/platforms')
}

export function getLegalResources(params = {}) {
  return request.get('/legal/resources', { params })
}

export function analyzeLegalResource(data) {
  return request.post('/legal/analyze', data)
}
