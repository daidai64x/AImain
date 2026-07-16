<template>
  <div class="tech-page">
    <div class="page-header">
      <div class="header-copy">
        <span class="eyebrow">TECH FRONTIER</span>
        <h2>前沿技术</h2>
        <p>自动同步后台已发布技术文章，聚焦生成式 AI、大模型、多模态、智能体和可信 AI。</p>
      </div>
      <div class="header-tools">
        <el-input
          v-model="keyword"
          placeholder="搜索技术、标签或应用场景"
          prefix-icon="el-icon-search"
          clearable
          class="search-input"
        />
        <div class="refresh-row"><el-button size="small" type="primary" icon="el-icon-refresh" :loading="refreshing" @click="loadArticles(false)">刷新文章</el-button></div>
      </div>
    </div>

    <div class="category-tabs">
      <button
        v-for="category in categoryOptions"
        :key="category"
        type="button"
        :class="{ active: currentCategory === category }"
        @click="currentCategory = category"
      >
        {{ category }}
      </button>
    </div>

    <div class="tech-layout">
      <div class="featured-card">
        <span class="featured-label">本周关注</span>
        <h3>{{ featuredTitle }}</h3>
        <p>{{ featuredSummary }}</p>
        <div class="featured-tags">
          <span>Agent</span>
          <span>RAG</span>
          <span>多模态</span>
          <span>可信 AI</span>
        </div>
      </div>

      <div class="trend-panel">
        <h3>学习观察点</h3>
        <div v-for="item in trendNotes" :key="item.title" class="trend-item">
          <i :class="item.icon"></i>
          <div>
            <strong>{{ item.title }}</strong>
            <p>{{ item.desc }}</p>
          </div>
        </div>
      </div>
    </div>

    <div v-loading="loading" class="article-section">
      <div class="section-head">
        <div>
          <h3>技术动态</h3>
          </div>
        <span>{{ filteredArticles.length }} 篇</span>
      </div>

      <div v-if="filteredArticles.length" class="article-grid">
        <div
          v-for="article in filteredArticles"
          :key="article.id"
          class="article-card"
          @click="showDetail(article)"
        >
                    <div class="article-body">
            <div class="article-top">
              <span class="article-category">{{ article.category }}</span>
              <span class="article-level">{{ article.level }}</span>
            </div>
            <h3>{{ article.title }}</h3>
            <p>{{ article.summary }}</p>
            <div class="tag-row">
              <span v-for="tag in article.tags" :key="tag">{{ tag }}</span>
            </div>
            <div class="article-footer">
              <span><i class="el-icon-time"></i> {{ article.readingTime }}</span>
              <span><i class="el-icon-view"></i> {{ article.views }}</span>
              <span><i class="el-icon-date"></i> {{ todayText }}</span>
            </div>
          </div>
        </div>
      </div>

      <el-empty v-else description="暂无匹配的技术文章" />
    </div>

    <el-dialog
      :visible.sync="detailVisible"
      :title="activeArticle ? activeArticle.title : '技术详情'"
      width="760px"
      custom-class="tech-detail-dialog"
    >
      <div v-if="activeArticle" class="detail-content">
        <div class="detail-summary">
          <span>{{ activeArticle.category }}</span>
          <p>{{ activeArticle.summary }}</p>
        </div>
        <div v-if="activeArticle.content" class="detail-section">
          <h4>内容摘要</h4>
          <p class="article-content">{{ activeArticle.content }}</p>
        </div>
        <div class="detail-section">
          <h4>核心理解</h4>
          <ul>
            <li v-for="point in activeArticle.points" :key="point">{{ point }}</li>
          </ul>
        </div>
        <div class="detail-section">
          <h4>和课程章节的关系</h4>
          <p>{{ activeArticle.courseLink }}</p>
        </div>
        <div class="detail-actions">
          <el-button @click="detailVisible = false">关闭</el-button>
          <el-button type="primary" :disabled="!activeArticle.url" @click="openUrl(activeArticle.url)">
            查看延伸资料
            <i class="el-icon-top-right"></i>
          </el-button>
        </div>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import request from '@/api/request'

export default {
  name: 'TechArticles',
  data() {
    return {
      keyword: '',
      currentCategory: '全部',
      loading: false,
      refreshing: false,
      lastUpdated: '',
      detailVisible: false,
      activeArticle: null,
      autoRefreshTimer: null,
      categories: [],
      trendNotes: [
        { title: '从模型到系统', desc: '关注 RAG、工具调用、工作流和评估，而不只看模型参数。', icon: 'el-icon-set-up' },
        { title: '从单模态到多模态', desc: '文字、图像、音频和视频正在进入统一理解与生成框架。', icon: 'el-icon-picture-outline' },
        { title: '从演示到可信落地', desc: '真实应用更看重安全、成本、可解释和可维护。', icon: 'el-icon-lock' }
      ],
      articles: [],
      fallbackArticles: [
        {
          id: 'fallback-1',
          category: '大模型',
          level: '重点',
          title: 'RAG：让大模型连接课程资料和专业知识库',
          summary: 'RAG 通过检索外部知识再生成回答，适合做课程问答、资料助手和竞赛项目知识库。',
          tags: ['RAG', '知识库', '课程问答'],
          readingTime: '8 分钟',
          views: 128,
          url: 'https://www.deeplearning.ai/short-courses/',
          points: ['把资料切分、向量化并建立索引', '用户提问时先检索相关片段', '把检索结果交给模型生成可追溯回答'],
          courseLink: '对应生成式 AI 与大模型，也能和资源中心里的课程 PPT/Word 结合。',
        },
        {
          id: 'fallback-2',
          category: '智能体',
          level: '进阶',
          title: 'AI Agent：从问答助手到自动完成任务',
          summary: '智能体强调目标分解、工具调用、记忆和反馈，适合理解当前 AI 应用开发的新范式。',
          tags: ['Agent', '工具调用', '自动化'],
          readingTime: '10 分钟',
          views: 96,
          url: 'https://www.deeplearning.ai/short-courses/',
          points: ['把复杂目标拆成可执行步骤', '按需调用搜索、代码、数据库等工具', '通过结果反馈修正下一步行动'],
          courseLink: '对应搜索、规划和大模型应用开发的综合知识。',
        },
        {
          id: 'fallback-3',
          category: 'AI安全',
          level: '必看',
          title: '可信 AI：隐私、偏见和大模型幻觉',
          summary: 'AI 系统落地必须考虑安全边界，包括数据隐私、生成内容可靠性和算法公平性。',
          tags: ['AI伦理', '安全', '幻觉'],
          readingTime: '9 分钟',
          views: 101,
          url: 'https://www.elementsofai.com/',
          points: ['避免泄露敏感数据和个人隐私', '识别数据偏见导致的不公平结果', '对生成内容进行事实校验和人工复核'],
          courseLink: '对应 AI 伦理安全与应用实践。',
        }
      ]
    }
  },
  computed: {
    categoryOptions() {
      const dynamicCategories = this.categories.length
        ? this.categories
        : [...new Set(this.articles.map(item => item.category))]
      return ['全部', ...dynamicCategories.filter(Boolean)]
    },
    filteredArticles() {
      const keyword = this.keyword.trim().toLowerCase()
      return this.articles.filter(article => {
        const matchCategory = this.currentCategory === '全部' || article.category === this.currentCategory
        const text = [article.title, article.summary, article.category, ...article.tags].join(' ').toLowerCase()
        return matchCategory && (!keyword || text.includes(keyword))
      })
    },
    featuredTitle() {
      return this.articles[0]?.title || '大模型应用正在从“能聊天”走向“能完成任务”'
    },
    featuredSummary() {
      return this.articles[0]?.summary || '课程学习时可以重点观察三条线：模型能力、应用架构、可信安全。把它们连起来，才能从会用工具走向会设计系统。'
    },
    todayText() {
      const now = new Date()
      return now.getFullYear() + '-' + String(now.getMonth() + 1).padStart(2, '0') + '-' + String(now.getDate()).padStart(2, '0')
    }
  },
  mounted() {
    this.loadArticles(false)
    this.autoRefreshTimer = setInterval(() => {
      this.loadArticles(true)
    }, 5 * 60 * 1000)
  },
  beforeDestroy() {
    if (this.autoRefreshTimer) {
      clearInterval(this.autoRefreshTimer)
    }
  },
  methods: {
    async loadArticles(silent = false) {
      if (silent) {
        this.refreshing = true
      } else {
        this.loading = true
      }

      try {
        const [articleRes, categoryRes] = await Promise.all([
          request.get('/tech/list'),
          request.get('/tech/categories')
        ])

        const list = Array.isArray(articleRes?.data) ? articleRes.data : []
        this.articles = list.length ? list.map(item => this.normalizeArticle(item)) : []
        this.categories = Array.isArray(categoryRes?.data) ? categoryRes.data : []
        this.lastUpdated = new Date().toLocaleString('zh-CN', { hour12: false })
      } catch (error) {
        this.articles = this.articles.length ? this.articles : []
        if (!silent) {
          this.$message.warning('前沿技术暂时无法连接后端')
        }
      } finally {
        this.loading = false
        this.refreshing = false
      }
    },
    normalizeArticle(article) {
      const content = article.content || ''
      const tags = this.parseTags(article.tags)
      return {
        id: article.id,
        category: article.category || '前沿技术',
        level: article.isTop ? '置顶' : '更新',
        title: article.title || '未命名技术文章',
        summary: article.summary || this.extractSummary(content),
        content,
        tags,
        readingTime: this.estimateReadingTime(content || article.summary),
        views: article.viewCount || 0,
        url: article.sourceUrl || '',
        points: this.extractPoints(content, article.summary),
        courseLink: this.inferCourseLink(article.category, tags),
        publishText: this.formatDate(article.publishTime || article.updateTime || article.createTime)
      }
    },
    parseTags(tags) {
      if (Array.isArray(tags)) return tags
      if (!tags) return []
      return String(tags)
        .split(/[,，;；\s]+/)
        .map(item => item.trim())
        .filter(Boolean)
        .slice(0, 5)
    },
    extractSummary(content) {
      if (!content) return '这是一篇面向人工智能导论课程学习的前沿技术资料。'
      return content.replace(/\s+/g, ' ').slice(0, 90) + (content.length > 90 ? '...' : '')
    },
    extractPoints(content, summary) {
      const source = content || summary || ''
      const sentences = source
        .split(/[。！？\n]/)
        .map(item => item.trim())
        .filter(item => item.length > 8)
        .slice(0, 4)
      return sentences.length ? sentences : ['理解技术核心概念', '分析典型应用场景', '思考它和课程知识的关系']
    },
    estimateReadingTime(text) {
      const length = (text || '').length
      return `${Math.max(3, Math.ceil(length / 450))} 分钟`
    },
    inferCourseLink(category, tags) {
      const text = [category, ...tags].join(' ')
      if (/大模型|生成式|AIGC|GPT|DeepSeek/i.test(text)) return '对应大语言模型、生成式人工智能和提示词工程相关章节。'
      if (/智能体|Agent|工具调用/i.test(text)) return '对应智能体、搜索规划、工具调用和应用系统设计。'
      if (/安全|伦理|可信|隐私/i.test(text)) return '对应人工智能伦理、安全治理和可信应用实践。'
      if (/机器学习|深度学习|模型|算法/i.test(text)) return '对应机器学习、深度学习和模型评估相关章节。'
      return '可作为人工智能导论课程的延伸阅读，用来连接理论学习与真实技术动态。'
    },
    formatDate(value) {
      if (!value) return ''
      const date = new Date(value)
      if (Number.isNaN(date.getTime())) return String(value).slice(0, 10)
      return `${date.getFullYear()}-${String(date.getMonth() + 1).padStart(2, '0')}-${String(date.getDate()).padStart(2, '0')}`
    },
    showDetail(article) {
      this.activeArticle = article
      this.detailVisible = true
    },
    openUrl(url) {
      if (!url) return
      window.open(url, '_blank', 'noopener,noreferrer')
    }
  }
}
</script>

<style scoped>
.tech-page {
  height: calc(100vh - 100px);
  overflow-y: auto;
  padding: 20px;
  background: #f3f6fb;
}

.page-header,
.tech-layout,
.category-tabs,
.article-section {
  margin-bottom: 18px;
}

.page-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 24px;
  background: linear-gradient(135deg, #ffffff 0%, #f7fbff 100%);
  border: 1px solid #e8eef6;
  border-radius: 10px;
  padding: 22px 24px;
}

.header-copy {
  min-width: 0;
}

.eyebrow {
  color: #409EFF;
  font-size: 12px;
  font-weight: 800;
  letter-spacing: 0;
}

.page-header h2 {
  margin: 6px 0 0;
  color: #1f2937;
  font-size: 24px;
}

.page-header p {
  margin: 8px 0 0;
  color: #697386;
}

.header-tools {
  display: flex;
  flex-direction: column;
  align-items: flex-end;
  gap: 10px;
}

.search-input {
  width: 340px;
}

.refresh-row {
  display: flex;
  align-items: center;
  justify-content: flex-end;
  flex-wrap: wrap;
  gap: 10px;
  font-size: 13px;
  color: #8a94a6;
}

.category-tabs {
  display: flex;
  flex-wrap: wrap;
  gap: 10px;
}

.category-tabs button {
  border: 1px solid #dbe6f5;
  background: #fff;
  color: #606b7b;
  border-radius: 6px;
  padding: 9px 14px;
  cursor: pointer;
  transition: all 0.2s;
}

.category-tabs button.active,
.category-tabs button:hover {
  border-color: #409EFF;
  color: #409EFF;
  background: #ecf5ff;
  font-weight: 700;
}

.tech-layout {
  display: grid;
  grid-template-columns: minmax(0, 1fr) 360px;
  gap: 18px;
}

.featured-card,
.trend-panel,
.article-card,
.article-section {
  background: #fff;
  border: 1px solid #e8eef6;
  border-radius: 10px;
  box-shadow: 0 8px 24px rgba(31, 45, 61, 0.04);
}

.featured-card {
  padding: 26px;
}

.featured-label,
.article-category,
.article-level {
  display: inline-flex;
  border-radius: 6px;
  padding: 5px 8px;
  font-size: 12px;
  font-weight: 700;
}

.featured-label {
  background: #ecf5ff;
  color: #409EFF;
}

.featured-card h3 {
  margin: 16px 0 10px;
  font-size: 24px;
  color: #1f2937;
}

.featured-card p,
.trend-item p,
.article-card p {
  color: #606b7b;
  line-height: 1.7;
}

.featured-tags,
.tag-row {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
}

.featured-tags span,
.tag-row span {
  background: #f2f6fb;
  color: #6b778c;
  border-radius: 5px;
  padding: 4px 8px;
  font-size: 12px;
}

.trend-panel {
  padding: 20px;
}

.trend-panel h3 {
  margin: 0 0 14px;
}

.trend-item {
  display: grid;
  grid-template-columns: 36px 1fr;
  gap: 12px;
  padding: 12px 0;
  border-top: 1px solid #edf1f7;
}

.trend-item i {
  color: #409EFF;
  font-size: 24px;
}

.trend-item strong {
  color: #1f2937;
}

.trend-item p {
  margin: 4px 0 0;
  font-size: 13px;
}

.article-section {
  padding: 18px;
}

.section-head {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  gap: 16px;
  margin-bottom: 14px;
}

.section-head h3 {
  margin: 0;
  color: #1f2937;
}

.section-head p {
  margin: 6px 0 0;
  color: #8a94a6;
  font-size: 13px;
}

.section-head span {
  color: #409EFF;
  font-weight: 800;
}

.article-grid {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  gap: 14px;
}

.article-card {
  overflow: hidden;
  padding: 0;
  cursor: pointer;
  transition: all 0.2s;
}

.article-card:hover {
  transform: translateY(-2px);
  border-color: #409EFF;
}

.article-body {
  flex: 1;
  padding: 20px;
}

.article-top {
  display: flex;
  justify-content: space-between;
  gap: 10px;
}

.article-category {
  background: #ecf5ff;
  color: #409EFF;
}

.article-level {
  background: #fdf6ec;
  color: #e6a23c;
}

.article-card h3 {
  margin: 14px 0 8px;
  color: #1f2937;
}

.article-footer {
  display: flex;
  flex-wrap: wrap;
  gap: 16px;
  margin-top: 14px;
  color: #8a94a6;
  font-size: 13px;
}

.detail-summary {
  background: #f6f9fd;
  border: 1px solid #e8eef6;
  border-radius: 8px;
  padding: 16px;
}

.detail-summary span {
  color: #409EFF;
  font-weight: 700;
}

.detail-section {
  margin-top: 18px;
}

.detail-section h4 {
  margin: 0 0 10px;
}

.detail-section li,
.detail-section p {
  color: #4b5563;
  line-height: 1.8;
}

.article-content {
  white-space: pre-line;
}

.detail-actions {
  margin-top: 20px;
  text-align: right;
}

@media (max-width: 980px) {
  .page-header,
  .tech-layout {
    grid-template-columns: 1fr;
    flex-direction: column;
    align-items: stretch;
  }

  .header-tools {
    align-items: stretch;
  }

  .search-input {
    width: 100%;
  }

  .article-grid {
    grid-template-columns: 1fr;
  }
}
</style>









