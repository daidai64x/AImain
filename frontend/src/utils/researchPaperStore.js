import researchPapers from '@/data/researchPapers'

const SUBMISSION_KEY = 'ai_research_paper_submissions'

export const paperCategoryLabels = {
  'course-practice': '课程科研论文',
  'ai-education': 'AI 教育应用',
  'learning-analytics': '学习分析',
  'large-model': '大模型应用',
  'ai-ethics': 'AI 伦理'
}

function readJson(key, fallback = []) {
  try {
    return JSON.parse(localStorage.getItem(key) || JSON.stringify(fallback))
  } catch (error) {
    return fallback
  }
}

function writeJson(key, value) {
  localStorage.setItem(key, JSON.stringify(value))
}

function formatTime(date = new Date()) {
  const pad = n => String(n).padStart(2, '0')
  return `${date.getFullYear()}/${date.getMonth() + 1}/${date.getDate()} ${pad(date.getHours())}:${pad(date.getMinutes())}:${pad(date.getSeconds())}`
}

export function getPaperSubmissions() {
  return readJson(SUBMISSION_KEY).map(item => ({
    keywords: [],
    sections: [],
    files: [],
    ...item
  }))
}

export function savePaperSubmissions(list) {
  writeJson(SUBMISSION_KEY, list)
}

export function addPaperSubmission(form) {
  const categoryLabel = paperCategoryLabels[form.researchCategory] || '课程科研论文'
  const file = form.file || {}
  const item = {
    id: `paper-upload-${Date.now()}`,
    title: form.title,
    author: form.author,
    className: form.className,
    field: categoryLabel,
    categoryKey: form.researchCategory || 'course-practice',
    status: '待审核',
    statusType: 'pending',
    reviewStatus: 'pending',
    submitTime: formatTime(),
    publishTime: '',
    abstract: form.description,
    description: form.description,
    keywords: [categoryLabel, '学生提交', '待审核'],
    cover: '',
    fileName: file.name || '论文附件',
    fileSize: file.size || 0,
    files: [
      {
        label: file.name || '论文附件',
        type: /\.pdf$/i.test(file.name || '') ? 'pdf' : 'docx',
        url: ''
      }
    ],
    sections: [
      { title: '研究简介', text: form.description },
      { title: '审核说明', text: '该论文由学生提交，管理员审核通过后会进入高阶创新能力展示区。' }
    ],
    rejectReason: '',
    reviewTime: ''
  }
  const list = getPaperSubmissions()
  list.unshift(item)
  savePaperSubmissions(list)
  return item
}

export function approvePaperSubmission(id) {
  const list = getPaperSubmissions()
  const next = list.map(item => {
    if (item.id !== id) return item
    return {
      ...item,
      status: '已发布论文',
      statusType: 'published',
      reviewStatus: 'approved',
      publishTime: item.publishTime || formatTime(),
      reviewTime: formatTime(),
      rejectReason: '',
      keywords: Array.from(new Set([...(item.keywords || []), '审核通过']))
    }
  })
  savePaperSubmissions(next)
  return next.find(item => item.id === id)
}

export function rejectPaperSubmission(id, reason) {
  const list = getPaperSubmissions()
  const next = list.map(item => {
    if (item.id !== id) return item
    return {
      ...item,
      status: '已驳回',
      statusType: 'rejected',
      reviewStatus: 'rejected',
      rejectReason: reason || '论文信息或附件需要补充完善',
      reviewTime: formatTime()
    }
  })
  savePaperSubmissions(next)
  return next.find(item => item.id === id)
}

export function deletePaperSubmission(id) {
  savePaperSubmissions(getPaperSubmissions().filter(item => item.id !== id))
}

export function getApprovedUploadedPapers() {
  return getPaperSubmissions()
    .filter(item => item.reviewStatus === 'approved')
    .map(item => ({
      ...item,
      source: 'student-upload'
    }))
}

export function getPublishedResearchPapers() {
  return [
    ...researchPapers.map(item => ({ ...item, source: 'built-in' })),
    ...getApprovedUploadedPapers()
  ]
}

export function getPaperReviewStats() {
  const submissions = getPaperSubmissions()
  return {
    pending: submissions.filter(item => item.reviewStatus === 'pending').length,
    approved: submissions.filter(item => item.reviewStatus === 'approved').length,
    rejected: submissions.filter(item => item.reviewStatus === 'rejected').length,
    published: researchPapers.length + submissions.filter(item => item.reviewStatus === 'approved').length
  }
}
