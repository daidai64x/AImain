<template>
  <div class="resource-list">
    <div class="page-header">
      <div>
        <h2>资源中心</h2>
        <p>围绕《人工智能导论》课程整理的课件、讲义与拓展阅读资料。</p>
      </div>
    </div>

    <div class="resource-section">
      <div class="section-header">
        <div>
          <h3>课程资料</h3>
          <p>每章提供 PPT 课件和 Word 讲义，方便课前预习与课后复盘。</p>
        </div>
        <span class="section-count">{{ courseResources.length }} 个文件</span>
      </div>

      <div v-if="loading" class="loading-container">
        <i class="el-icon-loading"></i>
      </div>

      <el-empty
        v-else-if="courseResourceGroups.length === 0"
        description="暂无课程资料"
      />

      <div v-else class="chapter-list">
        <div
          v-for="group in courseResourceGroups"
          :key="group.chapter"
          class="chapter-card"
        >
          <div class="chapter-info">
            <span class="chapter-index">{{ group.chapter }}</span>
            <div>
              <h4>{{ group.title }}</h4>
              <p>{{ getChapterSummary(group.title) }}</p>
            </div>
          </div>

          <div class="chapter-files">
            <button
              v-for="item in group.items"
              :key="item.id"
              class="file-pill"
              type="button"
              @click="downloadResource(item)"
            >
              <i :class="getFileIcon(item.fileType)"></i>
              <span>{{ getFileLabel(item) }}</span>
              <small>{{ formatFileSize(item.fileSize) }}</small>
            </button>
          </div>
        </div>
      </div>
    </div>

    <div class="resource-section external-section">
      <div class="section-header">
        <div>
          <h3>站外资料</h3>
          <p>精选适合配合《人工智能导论》学习的开放课程、实践教程和参考资料。</p>
        </div>
      </div>

      <div class="external-grid">
        <div
          v-for="item in externalResources"
          :key="item.title"
          class="external-card"
          @click="openExternalPreview(item)"
        >
          <div class="external-icon">
            <i :class="item.icon"></i>
          </div>
          <div class="external-content">
            <h4>{{ item.title }}</h4>
            <p>{{ item.description }}</p>
            <div class="external-tags">
              <span v-for="tag in item.tags" :key="tag">{{ tag }}</span>
            </div>
          </div>
          <i class="el-icon-arrow-right external-arrow"></i>
        </div>
      </div>
    </div>

    <el-dialog
      :visible.sync="previewVisible"
      :title="selectedExternal ? selectedExternal.title : '资料预览'"
      width="720px"
      class="external-preview-dialog"
    >
      <div v-if="selectedExternal" class="preview-body">
        <div class="preview-summary">
          <span class="preview-type">{{ selectedExternal.source }}</span>
          <h3>{{ selectedExternal.title }}</h3>
          <p>{{ selectedExternal.longSummary }}</p>
        </div>

        <div class="preview-block">
          <h4>适合学习的内容</h4>
          <ul>
            <li v-for="point in selectedExternal.highlights" :key="point">{{ point }}</li>
          </ul>
        </div>

        <div class="preview-block">
          <h4>建议使用方式</h4>
          <p>{{ selectedExternal.studyAdvice }}</p>
        </div>

        <div class="preview-target">
          <div>
            <strong>即将打开外部资料页面</strong>
            <span>{{ selectedExternal.url }}</span>
          </div>
          <el-button type="primary" @click="goExternal(selectedExternal)">
            前往页面
            <i class="el-icon-top-right"></i>
          </el-button>
        </div>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import api from '@/api'

const EXTERNAL_RESOURCES = [
  {
    title: 'CS50’s Introduction to Artificial Intelligence with Python',
    source: 'Harvard OpenCourseWare',
    url: 'https://cs50.harvard.edu/ai/',
    icon: 'el-icon-cpu',
    description: '从搜索、知识表示、机器学习到神经网络，配合 Python 项目练习。',
    tags: ['课程', '实践', 'Python'],
    longSummary: '这是一门偏实践的人工智能入门课程，用一系列小项目把搜索算法、推理、优化、机器学习和神经网络串起来。',
    highlights: ['搜索与博弈算法实现', '知识表示与逻辑推理案例', '机器学习与神经网络项目练习'],
    studyAdvice: '建议配合第 2 章到第 4 章学习，先看课内资料建立概念，再挑一个项目动手复现。'
  },
  {
    title: 'Google Machine Learning Crash Course',
    source: 'Google Developers',
    url: 'https://developers.google.com/machine-learning/crash-course',
    icon: 'el-icon-data-analysis',
    description: '面向初学者的机器学习速成课程，包含交互练习和核心概念说明。',
    tags: ['机器学习', '交互练习'],
    longSummary: '围绕监督学习、特征工程、模型评估和神经网络等主题展开，适合补强机器学习基础与训练直觉。',
    highlights: ['训练集与验证集', '特征处理与数据划分', '神经网络基础概念'],
    studyAdvice: '建议配合第 3 章学习，重点关注训练、评估、过拟合和指标选择。'
  },
  {
    title: 'Elements of AI',
    source: 'University of Helsinki',
    url: 'https://www.elementsofai.com/',
    icon: 'el-icon-reading',
    description: '面向大众的人工智能导论课程，适合建立整体认知和应用视角。',
    tags: ['导论', '应用', '伦理'],
    longSummary: '用较低门槛解释人工智能是什么、机器学习如何工作、AI 能解决什么问题以及它带来的社会影响。',
    highlights: ['AI 基本概念与应用场景', '机器学习的直觉理解', 'AI 社会影响与伦理讨论'],
    studyAdvice: '建议配合第 1 章和第 8 章学习，用来补充案例和讨论材料。'
  },
  {
    title: 'DeepLearning.AI Short Courses',
    source: 'DeepLearning.AI',
    url: 'https://www.deeplearning.ai/short-courses/',
    icon: 'el-icon-connection',
    description: '覆盖生成式 AI、大模型应用和工具实践的短课程合集。',
    tags: ['大模型', '生成式 AI', '应用'],
    longSummary: '更偏向生成式 AI 和大模型应用实践，适合在掌握基础概念后继续了解提示工程、RAG 和智能体等方向。',
    highlights: ['生成式 AI 应用范式', '提示词设计与工具链', 'RAG 与智能体进阶主题'],
    studyAdvice: '建议配合第 7 章学习，优先选择与课程项目相关的 1 到 2 个短课程。'
  }
]

const CHAPTER_SUMMARIES = {
  '人工智能概述': '理解 AI 的发展脉络、核心概念和主要应用场景。',
  '知识表示与搜索': '掌握状态空间、搜索策略和基础推理方式。',
  '机器学习基础': '梳理数据、模型、训练与评估之间的基本关系。',
  '深度学习与神经网络': '认识神经网络结构、训练过程和典型应用。',
  '自然语言处理': '了解文本表示、语言模型和人机语言交互。',
  '计算机视觉': '学习图像理解、特征提取和视觉任务流程。',
  '生成式AI与大模型': '聚焦大模型、提示词设计和生成式应用实践。',
  'AI伦理安全与应用实践': '讨论可信 AI、隐私安全和负责任应用。'
}

export default {
  name: 'ResourceList',
  data() {
    return {
      loading: true,
      resources: [],
      currentPage: 1,
      pageSize: 50,
      total: 0,
      previewVisible: false,
      selectedExternal: null,
      externalResources: EXTERNAL_RESOURCES
    }
  },
  computed: {
    courseResources() {
      return this.resources.filter(item => {
        const type = String(item.fileType || '').toLowerCase()
        if (!['ppt', 'pptx', 'doc', 'docx'].includes(type)) return false

        const text = `${item.title || ''} ${item.fileName || ''}`.toLowerCase()
        return /^第\d+章/.test(item.title || '') || text.includes('ai_intro_ch')
      })
    },
    courseResourceGroups() {
      const groups = {}

      this.courseResources.forEach(item => {
        const meta = this.parseChapterMeta(item)
        const chapter = meta ? `第${meta.chapterNo}章` : '课程资料'
        const title = meta ? meta.chapterTitle : (item.title || item.fileName || '课程资料')

        if (!groups[chapter]) {
          groups[chapter] = { chapter, title, items: [] }
        }
        groups[chapter].items.push(item)
      })

      return Object.values(groups)
        .map(group => ({
          ...group,
          items: group.items.sort((a, b) => this.getTypeWeight(a.fileType) - this.getTypeWeight(b.fileType))
        }))
        .sort((a, b) => this.getChapterNumber(a.chapter) - this.getChapterNumber(b.chapter))
    }
  },
  mounted() {
    this.loadResources()
  },
  methods: {
    async loadResources() {
      this.loading = true
      try {
        const res = await api.resource.getList(this.currentPage, this.pageSize)
        if (res.code === 200) {
          this.resources = res.data.records || []
          this.total = res.data.total || 0
        }
      } catch (error) {
        console.error('加载资源失败:', error)
        this.$message.error('资源加载失败，请稍后重试')
      } finally {
        this.loading = false
      }
    },
    parseChapterMeta(item) {
      const title = String(item.title || '')
      const fileName = String(item.fileName || '')

      let match = title.match(/^第(\d+)章\s+(.+?)\s+(PPT|Word讲义)$/)
      if (match) {
        return {
          chapterNo: Number(match[1]),
          chapterTitle: match[2]
        }
      }

      match = fileName.match(/^ai_intro_ch(\d{2})_(.+?)(?:_讲义)?\.(ppt|pptx|doc|docx)$/i)
      if (match) {
        return {
          chapterNo: Number(match[1]),
          chapterTitle: match[2]
        }
      }

      return null
    },
    downloadResource(item) {
      window.open(api.resource.download(item.id), '_blank')
    },
    openExternalPreview(item) {
      this.selectedExternal = item
      this.previewVisible = true
    },
    goExternal(item) {
      window.open(item.url, '_blank', 'noopener,noreferrer')
    },
    getFileIcon(type) {
      const icons = {
        ppt: 'el-icon-data-board',
        pptx: 'el-icon-data-board',
        doc: 'el-icon-document',
        docx: 'el-icon-document'
      }
      return icons[String(type || '').toLowerCase()] || 'el-icon-document'
    },
    getFileLabel(item) {
      const type = String(item.fileType || '').toLowerCase()
      if (type === 'ppt' || type === 'pptx') return 'PPT课件'
      if (type === 'doc' || type === 'docx') return 'Word讲义'
      return item.fileType ? String(item.fileType).toUpperCase() : '资料'
    },
    getTypeWeight(type) {
      const lower = String(type || '').toLowerCase()
      return lower.includes('ppt') ? 1 : 2
    },
    getChapterNumber(chapter) {
      const match = String(chapter || '').match(/第(\d+)章/)
      return match ? Number(match[1]) : 999
    },
    getChapterSummary(title) {
      return CHAPTER_SUMMARIES[title] || '课程章节配套资料。'
    },
    formatFileSize(bytes) {
      if (!bytes) return '0 B'
      const units = ['B', 'KB', 'MB', 'GB']
      let size = Number(bytes)
      let index = 0
      while (size >= 1024 && index < units.length - 1) {
        size /= 1024
        index++
      }
      return `${size.toFixed(1)} ${units[index]}`
    }
  }
}
</script>

<style scoped>
.resource-list {
  height: calc(100vh - 100px);
  min-height: 0;
  overflow-y: auto;
  overflow-x: hidden;
  padding-bottom: 28px;
  padding-right: 4px;
}

.page-header {
  margin-bottom: 18px;
}

.page-header h2 {
  margin: 0;
  font-size: 24px;
  color: #1f2d3d;
}

.page-header p,
.section-header p {
  margin: 8px 0 0;
  color: #7a8494;
  font-size: 14px;
}

.resource-section {
  background: #fff;
  border-radius: 20px;
  padding: 28px 30px;
  box-shadow: 0 14px 34px rgba(15, 23, 42, 0.06);
  margin-bottom: 28px;
}

.section-header {
  display: flex;
  align-items: flex-start;
  justify-content: space-between;
  gap: 20px;
  margin-bottom: 24px;
}

.section-header h3 {
  margin: 0;
  font-size: 20px;
  color: #1f2d3d;
}

.section-count {
  min-width: 92px;
  padding: 8px 14px;
  border-radius: 12px;
  background: #eef5ff;
  color: #3b82f6;
  text-align: center;
  font-weight: 600;
}

.loading-container {
  min-height: 180px;
  display: flex;
  align-items: center;
  justify-content: center;
  color: #3b82f6;
  font-size: 28px;
}

.chapter-list {
  display: grid;
  gap: 18px;
}

.chapter-card {
  border: 1px solid #edf2f7;
  border-radius: 18px;
  padding: 20px 22px;
  background: linear-gradient(180deg, #ffffff 0%, #f8fbff 100%);
}

.chapter-info {
  display: flex;
  align-items: flex-start;
  gap: 16px;
  margin-bottom: 16px;
}

.chapter-index {
  flex: 0 0 auto;
  min-width: 76px;
  height: 38px;
  border-radius: 12px;
  background: #e8f0ff;
  color: #2563eb;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  font-weight: 700;
}

.chapter-info h4 {
  margin: 0 0 6px;
  font-size: 18px;
  color: #1f2d3d;
}

.chapter-info p {
  margin: 0;
  color: #7a8494;
  line-height: 1.6;
}

.chapter-files {
  display: flex;
  flex-wrap: wrap;
  gap: 12px;
}

.file-pill {
  border: none;
  border-radius: 14px;
  padding: 12px 16px;
  background: #f4f8ff;
  color: #2b3a55;
  cursor: pointer;
  display: inline-flex;
  align-items: center;
  gap: 10px;
  transition: transform 0.2s ease, box-shadow 0.2s ease, background 0.2s ease;
}

.file-pill:hover {
  transform: translateY(-1px);
  background: #eaf2ff;
  box-shadow: 0 10px 22px rgba(59, 130, 246, 0.14);
}

.file-pill i {
  color: #3b82f6;
  font-size: 18px;
}

.file-pill span {
  font-weight: 600;
}

.file-pill small {
  color: #7a8494;
}

.external-grid {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  gap: 18px;
}

.external-card {
  display: flex;
  align-items: flex-start;
  gap: 16px;
  border: 1px solid #edf2f7;
  border-radius: 18px;
  padding: 20px;
  cursor: pointer;
  transition: transform 0.2s ease, box-shadow 0.2s ease;
}

.external-card:hover {
  transform: translateY(-2px);
  box-shadow: 0 14px 30px rgba(15, 23, 42, 0.08);
}

.external-icon {
  width: 52px;
  height: 52px;
  border-radius: 16px;
  background: #eef5ff;
  color: #2563eb;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 24px;
}

.external-content {
  flex: 1;
}

.external-content h4 {
  margin: 0 0 8px;
  color: #1f2d3d;
}

.external-content p {
  margin: 0;
  color: #6b7280;
  line-height: 1.6;
}

.external-tags {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
  margin-top: 12px;
}

.external-tags span {
  padding: 4px 10px;
  border-radius: 999px;
  background: #f3f4f6;
  color: #4b5563;
  font-size: 12px;
}

.external-arrow {
  color: #94a3b8;
  margin-top: 4px;
}

.preview-body {
  display: grid;
  gap: 18px;
}

.preview-summary,
.preview-block,
.preview-target {
  border: 1px solid #edf2f7;
  border-radius: 18px;
  padding: 18px 20px;
  background: #fff;
}

.preview-type {
  display: inline-block;
  margin-bottom: 10px;
  color: #2563eb;
  font-weight: 600;
}

.preview-summary h3,
.preview-block h4 {
  margin: 0 0 10px;
  color: #1f2d3d;
}

.preview-summary p,
.preview-block p,
.preview-block li,
.preview-target span {
  color: #6b7280;
  line-height: 1.7;
}

.preview-block ul {
  margin: 0;
  padding-left: 18px;
}

.preview-target {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 16px;
}

.preview-target strong {
  display: block;
  margin-bottom: 6px;
  color: #1f2d3d;
}

@media (max-width: 900px) {
  .resource-section {
    padding: 22px 18px;
  }

  .section-header,
  .preview-target {
    flex-direction: column;
    align-items: stretch;
  }

  .external-grid {
    grid-template-columns: 1fr;
  }

  .chapter-files {
    flex-direction: column;
  }

  .file-pill {
    justify-content: space-between;
  }
}
</style>
