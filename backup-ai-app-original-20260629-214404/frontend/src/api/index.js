import request from './request'
import { experiment, experimentAdmin } from './experiment'

export default {
  auth: {
    login: (data) => request.post('/auth/login', data),
    register: (data) => request.post('/auth/register', data),
    getUserInfo: () => request.get('/auth/info'),
    updateUserInfo: (data) => request.put('/auth/update', data),
    changePassword: (data) => request.post('/auth/change-password', data),
    bindEmail: (data) => request.post('/auth/bind-email', data),
    sendPasswordCode: (data) => request.post('/auth/password-code', data),
    resetPassword: (data) => request.post('/auth/reset-password', data)
  },

  knowledgeGraph: {
    getRoots: () => request.get('/kg/roots'),
    getBigModules: (rootId) => request.get('/kg/big-modules', { params: { rootId } }),
    getSmallModules: (bigModuleId) => request.get('/kg/small-modules', { params: { bigModuleId } }),
    getKnowledgePoints: (smallModuleId) => request.get('/kg/knowledge-points', { params: { smallModuleId } }),
    getSmallModuleDetail: (id) => request.get(`/kg/small-module/${id}`),
    getKnowledgePointDetail: (id) => request.get(`/kg/knowledge-point/${id}`),
    getGraphData: () => request.get('/kg/graph-data'),
    markAsLearned: (moduleId, knowledgePointId) => {
      const params = knowledgePointId ? { knowledgePointId } : {}
      return request.post(`/kg/mark-learned/${moduleId}`, null, { params })
    },
    markPointAsLearned: (pointId) => request.post(`/kg/knowledge-point/${pointId}/learn`),
    submitResource: (data) => request.post('/kg/resource-submission', data),
    getApprovedResources: (knowledgePointId) => request.get(`/kg/resource-submission/approved/${knowledgePointId}`),
    getPendingSubmissions: () => request.get('/kg/resource-submission/pending'),
    reviewResource: (id, status, comment) => request.post(`/kg/resource-submission/${id}/review`, null, {
      params: { status, comment }
    }),
    getPublicRoadmaps: () => request.get('/kg/roadmap/public'),
    getAllRoadmaps: () => request.get('/kg/roadmap/all'),
    getRoadmapById: (id) => request.get(`/kg/roadmap/${id}`),
    saveRoadmap: (data) => request.post('/kg/roadmap', data),
    updateRoadmap: (data) => request.put('/kg/roadmap', data),
    deleteRoadmap: (id) => request.delete(`/kg/roadmap/${id}`),
    saveTopic: (data) => request.post('/kg/roadmap/topic', data),
    updateTopic: (data) => request.put('/kg/roadmap/topic', data),
    deleteTopic: (id) => request.delete(`/kg/roadmap/topic/${id}`),
    saveItem: (data) => request.post('/kg/roadmap/item', data),
    updateItem: (data) => request.put('/kg/roadmap/item', data),
    deleteItem: (id) => request.delete(`/kg/roadmap/item/${id}`)
  },

  announcement: {
    getList: (page, size) => request.get('/announcement/list', { params: { page, size } }),
    getDetail: (id) => request.get(`/announcement/${id}`)
  },

  resource: {
    getList: (page, size, categoryId) => request.get('/resource/list', { params: { page, size, categoryId } }),
    download: (id) => `/api/resource/download/${id}`
  },

  code: {
    run: (data) => request.post('/code/run', data),
    save: (data) => request.post('/code/save', data),
    getRecords: () => request.get('/code/records'),
    getRecord: (id) => request.get(`/code/record/${id}`),
    deleteRecord: (id) => request.delete(`/code/record/${id}`)
  },

  chat: {
    send: (data) => request.post('/chat/send', data),
    getHistory: (sessionId) => request.get('/chat/history', { params: { sessionId } }),
    clearHistory: (sessionId) => request.delete('/chat/history', { params: { sessionId } })
  },

  quiz: {
    getList: () => request.get('/quiz/list'),
    getDetail: (id) => request.get(`/quiz/${id}`),
    getQuestions: (id) => request.get(`/quiz/${id}/questions`),
    submit: (id, answers) => request.post(`/quiz/${id}/submit`, answers),
    getRecords: () => request.get('/quiz/records'),
    getRecordDetail: (id) => request.get(`/quiz/record/${id}`)
  },

  progress: {
    getUserProgress: () => request.get('/progress/user')
  },

  assessment: {
    getOverview: () => request.get('/assessment/overview'),
    getCategories: () => request.get('/assessment/categories'),
    getCategoryItems: (id) => request.get(`/assessment/category/${id}/items`),
    getItems: () => request.get('/assessment/items'),
    getRadar: () => request.get('/assessment/radar'),
    getRanking: (period) => request.get('/assessment/ranking', { params: { period } }),
    getDetail: () => request.get('/assessment/detail'),
    refresh: () => request.post('/assessment/refresh')
  },

  admin: {
    getUsers: (page, size, keyword) => request.get('/admin/users', { params: { page, size, keyword } }),
    updateUserStatus: (id, status) => request.put(`/admin/user/${id}/status`, null, { params: { status } }),
    downloadUserImportTemplate: () => request.get('/admin/users/import-template', { responseType: 'blob' }),
    importUsers: (formData) => request.post('/admin/users/import', formData, {
      headers: { 'Content-Type': 'multipart/form-data' }
    }),
    
    getRoots: () => request.get('/admin/kg/roots'),
    addRoot: (data) => request.post('/admin/kg/root', data),
    updateRoot: (data) => request.put('/admin/kg/root', data),
    deleteRoot: (id) => request.delete(`/admin/kg/root/${id}`),
    
    getBigModules: (rootId) => request.get('/admin/kg/big-modules', { params: { rootId } }),
    addBigModule: (data) => request.post('/admin/kg/big-module', data),
    updateBigModule: (data) => request.put('/admin/kg/big-module', data),
    deleteBigModule: (id) => request.delete(`/admin/kg/big-module/${id}`),
    updateBigModuleOrder: (ids) => request.put('/admin/kg/big-modules/order', ids),
    
    getSmallModules: (bigModuleId) => request.get('/admin/kg/small-modules', { params: { bigModuleId } }),
    addSmallModule: (data) => request.post('/admin/kg/small-module', data),
    updateSmallModule: (data) => request.put('/admin/kg/small-module', data),
    deleteSmallModule: (id) => request.delete(`/admin/kg/small-module/${id}`),
    updateSmallModuleOrder: (ids) => request.put('/admin/kg/small-modules/order', ids),
    
    getKnowledgePoints: (smallModuleId) => request.get('/admin/kg/knowledge-points', { params: { smallModuleId } }),
    addKnowledgePoint: (data) => request.post('/admin/kg/knowledge-point', data),
    updateKnowledgePoint: (data) => request.put('/admin/kg/knowledge-point', data),
    deleteKnowledgePoint: (id) => request.delete(`/admin/kg/knowledge-point/${id}`),
    updateKnowledgePointOrder: (ids) => request.put('/admin/kg/knowledge-points/order', ids),
    
    getResources: (page, size) => request.get('/admin/resources', { params: { page, size } }),
    uploadResource: (formData) => request.post('/admin/resource', formData, {
      headers: { 'Content-Type': 'multipart/form-data' }
    }),
    deleteResource: (id) => request.delete(`/admin/resource/${id}`),
    
    getAnnouncements: (page, size) => request.get('/admin/announcements', { params: { page, size } }),
    addAnnouncement: (data) => request.post('/admin/announcement', data),
    updateAnnouncement: (data) => request.put('/admin/announcement', data),
    deleteAnnouncement: (id) => request.delete(`/admin/announcement/${id}`),
    
    getStatistics: () => request.get('/admin/statistics'),

    getShowcaseWorks: () => request.get('/showcase/admin-all'),
    addShowcaseWork: (data) => request.post('/showcase/admin-add', data),
    updateShowcaseWork: (id, data) => request.put(`/showcase/admin-update/${id}`, data),
    deleteShowcaseWork: (id) => request.delete(`/showcase/admin-delete/${id}`),
    updateShowcaseWorkSort: (id, sort) => request.put(`/showcase/admin-sort/${id}`, null, { params: { sort } }),
    updateShowcaseWorkStatus: (id, status) => request.put(`/showcase/admin-status/${id}`, null, { params: { status } }),
    getShowcaseFiles: (category) => request.get('/showcase/admin-list-files', { params: { category } }),
    isCarouselFull: () => request.get('/showcase/admin-carousel-full'),
    getShowcaseFilesInfo: (category) => request.get('/showcase/admin-real-files', { params: { category } }),
    deleteRealShowcaseFile: (categoryName, fileName) => request.post('/showcase/admin-delete-real-file', { categoryName, fileName }),
    getShowcaseFileCounts: () => request.get('/showcase/files/counts')
  },

  showcase: {
    getCarouselWorks: () => request.get('/showcase/carousel'),
    getAllShowcaseWorks: () => request.get('/showcase/all'),
    getShowcaseWorkDetail: (id) => request.get(`/showcase/detail/${id}`),
    getShowcaseWorksByCategory: (categoryName) => request.get('/showcase/by-category', { params: { categoryName } }),
    getLatestWorks: (limit) => request.get('/showcase/latest', { params: { limit } }),
    getShowcaseFileCounts: () => request.get('/showcase/files/counts'),
    studentUploadWork: (formData) => request.post('/showcase/student-upload', formData),
    getMyUploads: () => request.get('/showcase/my-uploads')
  },

  showcaseAdmin: {
    getCarouselWorksForAdmin: () => request.get('/showcase/admin-carousel-list'),
    getAllShowcaseWorksForAdmin: () => request.get('/showcase/admin-all'),
    getPendingReviewWorks: () => request.get('/showcase/admin-pending'),
    reviewApprove: (id) => request.post(`/showcase/admin-approve/${id}`),
    reviewReject: (id) => request.post(`/showcase/admin-reject/${id}`),
    addCarouselWork: (data) => request.post('/showcase/admin-add-carousel', data),
    updateCarouselWork: (id, data) => request.put(`/showcase/admin-update-carousel/${id}`, data),
    removeCarouselWork: (id) => request.delete(`/showcase/admin-remove-carousel/${id}`),
    moveWorkToShowcaseFolder: (id) => request.post(`/showcase/admin-move-to-showcase/${id}`),
    toggleCarousel: (id) => request.post(`/showcase/admin-toggle-carousel/${id}`)
  },

  appKnowledge: {
    getRandomPoints: (limit = 4) => request.get('/app-knowledge/random', { params: { limit } }),
    getAllPoints: () => request.get('/app-knowledge/all')
  },

  discussion: {
    getTopics: (categoryId, keyword) => request.get('/discussion/topics', { params: { categoryId, keyword } }),
    getTopicDetail: (id) => request.get(`/discussion/topic/${id}`),
    createTopic: (data) => request.post('/discussion/topic', data),
    getReplies: (topicId) => request.get(`/discussion/topic/${topicId}/replies`),
    createReply: (data) => request.post('/discussion/reply', data),
    getMyDiscussions: () => request.get('/discussion/my')
  },

  experiment,

  experimentAdmin,

  lawCase: {
    submitCase: (data) => request.post('/law-case/submit', data),
    getApprovedCases: () => request.get('/law-case/approved/all'),
    getPendingCases: () => request.get('/law-case/admin/pending'),
    getApprovedCaseSubmissions: () => request.get('/law-case/admin/approved'),
    getRejectedCases: () => request.get('/law-case/admin/rejected'),
    getStats: () => request.get('/law-case/admin/stats'),
    approveCase: (id, remark = '') => request.post(`/law-case/admin/approve/${id}`, null, { params: { remark } }),
    rejectCase: (id, remark = '') => request.post(`/law-case/admin/reject/${id}`, null, { params: { remark } })
  }
}

