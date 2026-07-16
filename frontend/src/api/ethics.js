import request from './request'

let bannerCache = null

export async function getBanners(options = {}) {
  const { force = false } = options
  if (!force && bannerCache) {
    return bannerCache
  }

  try {
    const res = await request.get('/ethics/banners')
    const success = res && (res.code === 0 || res.code === 200)
    bannerCache = success && Array.isArray(res.data) ? res.data : []
    return bannerCache
  } catch (error) {
    console.error('Failed to load ethics banners:', error)
    bannerCache = []
    return bannerCache
  }
}

export function clearBannerCache() {
  bannerCache = null
}

export function getEthicsCases(params = {}) {
  return request.get('/ethics/cases', { params })
}

export function getRandomEthicsCase(params = {}) {
  return request.get('/ethics/cases/random', { params })
}

export function saveEthicsAnswer(data) {
  return request.post('/ethics/answers', data)
}

export function getEthicsAnswerHistory(params = {}) {
  return request.get('/ethics/answers/history', { params })
}

export function getEthicsAnswerReviews() {
  return request.get('/ethics/admin/answers')
}

export function reviewEthicsAnswer(id, data) {
  return request.post(`/ethics/admin/answers/${id}/review`, data)
}

export function saveEthicsCase(data) {
  return request.post('/ethics/admin/cases', data)
}

export function generateEthicsPolicy(data) {
  return request.post('/ethics/policy/generate', data)
}

export function getDiscussionTopics() {
  return request.get('/ethics/discussions/topics')
}

export function getDiscussionPosts(topicId) {
  return request.get('/ethics/discussions/posts', { params: { topicId } })
}

export function createDiscussionPost(data) {
  return request.post('/ethics/discussions/posts', data)
}

export function createDiscussionReply(postId, data) {
  return request.post(`/ethics/discussions/posts/${postId}/replies`, data)
}

export function uploadDiscussionAttachment(file) {
  const formData = new FormData()
  formData.append('file', file)
  return request.post('/ethics/discussions/attachments', formData, {
    headers: { 'Content-Type': 'multipart/form-data' }
  })
}

export function likeDiscussionPost(postId) {
  return request.post(`/ethics/discussions/posts/${postId}/like`)
}

export function pinDiscussionPost(postId, pinned = 1) {
  return request.post(`/ethics/admin/discussions/posts/${postId}/pin`, { pinned })
}

export function closeDiscussionPost(postId) {
  return request.post(`/ethics/admin/discussions/posts/${postId}/close`)
}
