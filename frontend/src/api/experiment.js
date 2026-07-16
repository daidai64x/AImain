import request from './request'

export const experiment = {
  getAssignments: (category) => request.get('/experiment/assignments', { params: category ? { category } : {} }),
  getSummary: () => request.get('/experiment/summary'),
  getSubmission: (assignmentId) => request.get(`/experiment/submission/${assignmentId}`),
  submit: (assignmentId, formData) => request.post(`/experiment/submission/${assignmentId}`, formData, {
    headers: { 'Content-Type': 'multipart/form-data' }
  })
}

export const experimentAdmin = {
  getAssignments: () => request.get('/experiment/admin/assignments'),
  getSubmissions: (params) => request.get('/experiment/admin/submissions', { params }),
  grade: (id, score, comment) => request.post(`/experiment/admin/submission/${id}/grade`, null, {
    params: { score, comment }
  }),
  reject: (id, comment) => request.post(`/experiment/admin/submission/${id}/reject`, null, {
    params: { comment }
  }),
  deleteSubmission: (id) => request.post(`/experiment/admin/submission/${id}/delete`)
}

export default {
  experiment,
  experimentAdmin
}
