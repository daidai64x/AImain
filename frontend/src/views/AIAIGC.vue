<template>
  <div class="tool-detail-page">
    <div class="tool-header">
      <div class="header-bg"></div>
      <div class="header-content">
        <div class="tool-main-info">
          <div class="tool-icon-large">
            <img :src="require('@/assets/images/tools/AIGC优化助手.png')" alt="AIGC优化助手" class="tool-avatar">
          </div>
          <div class="tool-text-info">
            <div class="tool-badges">
              <span class="badge badge-primary">写作智能体</span>
              <span class="badge badge-warning">论文改写</span>
              <span class="badge badge-success">降AIGC</span>
            </div>
            <h1 class="tool-title">{{ tool.name }}</h1>
            <p class="tool-slogan">{{ tool.slogan }}</p>
            <p class="tool-desc">{{ tool.desc }}</p>
            <div class="author-info">
              <div class="author-row">
                <span class="author-label">姓名：</span>
                <span class="author-value">{{ tool.author }}</span>
              </div>
              <div class="author-row">
                <span class="author-label">班级：</span>
                <span class="author-value">{{ tool.className }}</span>
              </div>
            </div>
            <div class="tool-tags">
              <span v-for="tag in tags" :key="tag" class="tag">{{ tag }}</span>
            </div>
            <button class="visit-btn" @click="visitTool">
              <span>访问智能体</span>
              <i class="el-icon-arrow-right"></i>
            </button>
          </div>
        </div>
      </div>
    </div>

    <div class="features-section">
      <div class="feature-card" v-for="feature in features" :key="feature.title">
        <div class="feature-icon" :style="{ background: feature.gradient }">
          <i :class="feature.icon"></i>
        </div>
        <div class="feature-info">
          <div class="feature-title">{{ feature.title }}</div>
          <div class="feature-desc">{{ feature.desc }}</div>
        </div>
      </div>
    </div>

    <div class="intro-section">
      <h2 class="section-title">功能简述</h2>
      <div class="content-card intro-content">
        <p>{{ tool.desc }}</p>
        <p>它可以读取用户上传的文本或文档，自动识别标题、参考文献、数据、术语和图表说明等需要保留的内容，在不改变事实和核心观点的前提下，对正文进行自然化改写。系统会优先处理机械连接词、宣传腔、模板句、过度顺滑的AI表达和重复句式，让文字更接近学生或团队真实修改后的表达。</p>
        <p>与普通润色工具不同，它不是简单替换同义词，而是结合知识库中的写作规则、用户常用表达、禁用词和改写样例，为不同片段匹配合适的改写策略。对于论文类内容，它会保护参考文献、DOI、作者信息、基金项目、图题、表题和专业术语；对于项目材料，它会尽量保留原有结构、数据和技术路线，只调整表达方式。</p>
      </div>
    </div>

    <div class="features-detail-section">
      <h2 class="section-title">主要能力</h2>
      <div class="content-card">
        <ul class="feature-list">
          <li><strong>自然化改写：</strong>在不改变事实和核心观点的前提下，对正文进行自然化改写，减少AI写作痕迹。</li>
          <li><strong>内容保护：</strong>自动识别并保护标题、参考文献、数据、术语、图表说明等需要保留的内容。</li>
          <li><strong>策略匹配：</strong>结合知识库中的写作规则、用户常用表达、禁用词和改写样例，为不同片段匹配合适的改写策略。</li>
          <li><strong>论文保护：</strong>保护参考文献、DOI、作者信息、基金项目、图题、表题和专业术语。</li>
          <li><strong>项目材料优化：</strong>保留原有结构、数据和技术路线，只调整表达方式。</li>
        </ul>
      </div>
    </div>

    <div class="usage-section">
      <h2 class="section-title">推荐示例问题</h2>
      <div class="example-questions">
        <div class="question-item" v-for="question in exampleQuestions" :key="question">
          <i class="el-icon-chat-dot-round"></i>
          <span>{{ question }}</span>
        </div>
      </div>
    </div>

    <div class="scenarios-section">
      <h2 class="section-title">适用场景</h2>
      <div class="content-card">
        <ul class="scenarios-list">
          <li v-for="scenario in scenarios" :key="scenario">
            <i class="el-icon-check"></i>
            <span>{{ scenario }}</span>
          </li>
        </ul>
      </div>
    </div>

    <div class="config-section">
      <h2 class="section-title">能力配置</h2>
      <div class="content-card config-grid">
        <div class="config-item">
          <span class="config-label">所属分类</span>
          <span class="config-value">写作</span>
        </div>
        <div class="config-item">
          <span class="config-label">已启用能力</span>
          <span class="config-value">联网搜索、文件解析</span>
        </div>
        <div class="config-item full">
          <span class="config-label">关联知识库</span>
          <span class="config-value">已配置中文写作知识库，用户可以上传AI率低的论文，自定义需求，然后将自己AI率高的文章，模仿写作逻辑、连词习惯进行改写，但不用参考文章的数据和关键词，从而达到AIGC率降低。</span>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
export default {
  name: 'AIAIGC',
  data() {
    return {
      tool: {
        name: '文痕优化助手',
        slogan: '让论文和项目材料保留原意，同时写得更像真人认真改过',
        desc: '一款面向论文、课程作业、项目申报书和竞赛材料的中文写作改写智能体。',
        author: '梅坤',
        className: '2023级计算机科学与技术1班',
        url: 'https://writen.cn'
      },
      tags: ['论文改写', '降AIGC', '知识库写作', '自然化改写', '学术润色'],
      features: [
        {
          title: '自然化改写',
          desc: '在不改变原意的前提下，减少AI写作痕迹，让文字更像真人认真改过。',
          icon: 'el-icon-edit',
          gradient: 'linear-gradient(135deg, #667eea 0%, #764ba2 100%)'
        },
        {
          title: '内容保护',
          desc: '自动识别并保护参考文献、数据、术语、图表说明等关键内容。',
          icon: 'el-icon-document-checked',
          gradient: 'linear-gradient(135deg, #36d1dc 0%, #5b86e5 100%)'
        },
        {
          title: '策略匹配',
          desc: '结合知识库写作规则、用户表达习惯，为不同片段匹配合适改写策略。',
          icon: 'el-icon-s-operation',
          gradient: 'linear-gradient(135deg, #f2994a 0%, #f2c94c 100%)'
        },
        {
          title: '降AIGC率',
          desc: '模仿上传的低AI率论文写作逻辑和连词习惯，降低AIGC检测率。',
          icon: 'el-icon-magic-stick',
          gradient: 'linear-gradient(135deg, #43e97b 0%, #38f9d7 100%)'
        }
      ],
      exampleQuestions: [
        '请帮我把这段论文内容改得更自然一些，保留原意、数据和专业术语，减少AI写作痕迹。',
        '我上传了一份课程论文，请帮我识别其中模板化、宣传腔和机械连接词比较明显的段落，并进行改写。',
        '请按照我的知识库写作习惯优化这段项目申报书，不要改变事实和技术路线。',
        '这段内容AIGC味道比较重，请在不扩写、不编造引用的前提下进行中等强度降痕处理。',
        '请帮我保留参考文献、标题编号、图表说明和数据，只改正文表达。'
      ],
      scenarios: [
        '论文初稿、课程论文、毕业设计说明书的自然化改写',
        '项目申报书、竞赛材料、创新创业计划书的表达优化',
        '已有AI辅助写作文本的降模板感、降宣传腔处理',
        '需要保留专业术语、数据和参考文献格式的学术文本润色',
        '个人写作习惯沉淀：把常用表达、禁用表达和优秀改写样例加入知识库，后续改写时自动参考'
      ]
    }
  },
  methods: {
    visitTool() {
      window.open(this.tool.url, '_blank')
    }
  }
}
</script>

<style scoped>
.tool-detail-page {
  min-height: 100vh;
  background: #f5f7fa;
}

.tool-header {
  position: relative;
  padding: 40px 0;
  overflow: hidden;
}

.header-bg {
  position: absolute;
  inset: 0;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  opacity: 0.12;
}

.header-content {
  position: relative;
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px;
}

.tool-main-info {
  display: flex;
  gap: 24px;
  align-items: flex-start;
  background: white;
  padding: 32px;
  border-radius: 16px;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
}

.tool-icon-large {
  width: 104px;
  height: 104px;
  border-radius: 20px;
  overflow: hidden;
  flex-shrink: 0;
  box-shadow: 0 8px 24px rgba(102, 126, 234, 0.18);
}

.tool-avatar {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.tool-text-info {
  flex: 1;
}

.tool-badges,
.tool-tags {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
}

.tool-badges {
  margin-bottom: 12px;
}

.badge {
  padding: 4px 12px;
  border-radius: 20px;
  font-size: 12px;
  font-weight: 500;
}

.badge-primary {
  background: #e6f7ff;
  color: #1890ff;
}

.badge-warning {
  background: #fff7e6;
  color: #d46b08;
}

.badge-success {
  background: #f6ffed;
  color: #52c41a;
}

.tool-title {
  font-size: 32px;
  color: #303133;
  margin: 0 0 8px;
}

.tool-slogan {
  color: #667eea;
  font-size: 16px;
  font-weight: 600;
  margin: 0 0 12px;
}

.tool-desc {
  color: #606266;
  font-size: 14px;
  line-height: 1.7;
  margin: 0 0 16px;
}

.author-info {
  margin-bottom: 16px;
}

.author-row {
  display: flex;
  align-items: center;
  gap: 8px;
  margin-bottom: 4px;
}

.author-row:last-child {
  margin-bottom: 0;
}

.author-label {
  color: #667eea;
  font-size: 14px;
}

.author-value {
  color: #667eea;
  font-size: 14px;
  font-weight: 500;
}

.tag {
  padding: 6px 14px;
  background: #f5f7fa;
  border-radius: 20px;
  color: #606266;
  font-size: 13px;
}

.visit-btn {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  padding: 12px 28px;
  margin-top: 20px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  border: none;
  border-radius: 8px;
  font-size: 15px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.3s;
}

.visit-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 8px 20px rgba(102, 126, 234, 0.35);
}

.features-section,
.intro-section,
.features-detail-section,
.usage-section,
.scenarios-section,
.config-section {
  max-width: 1200px;
  margin: 0 auto 40px;
  padding: 0 20px;
}

.features-section {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 20px;
}

.feature-card,
.content-card,
.question-item {
  background: white;
  border-radius: 12px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.08);
}

.feature-card {
  padding: 24px;
  transition: all 0.3s;
}

.feature-card:hover {
  transform: translateY(-4px);
  box-shadow: 0 8px 24px rgba(0, 0, 0, 0.12);
}

.feature-icon {
  width: 48px;
  height: 48px;
  border-radius: 12px;
  display: flex;
  align-items: center;
  justify-content: center;
  color: white;
  font-size: 24px;
  margin-bottom: 16px;
}

.feature-title {
  font-size: 16px;
  font-weight: 600;
  color: #303133;
  margin-bottom: 8px;
}

.feature-desc {
  font-size: 13px;
  color: #909399;
  line-height: 1.6;
}

.section-title {
  font-size: 20px;
  font-weight: 600;
  color: #303133;
  margin-bottom: 20px;
  padding-left: 12px;
  border-left: 4px solid #667eea;
}

.content-card {
  padding: 24px;
}

.intro-content p {
  color: #606266;
  line-height: 1.8;
  margin: 0 0 12px;
}

.intro-content p:last-child {
  margin-bottom: 0;
}

.feature-list {
  margin: 0;
  padding-left: 20px;
}

.feature-list li {
  color: #606266;
  line-height: 1.7;
  margin-bottom: 12px;
}

.feature-list li:last-child {
  margin-bottom: 0;
}

.feature-list strong {
  color: #303133;
}

.example-questions {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 12px;
}

.question-item {
  display: flex;
  align-items: flex-start;
  gap: 10px;
  padding: 16px 20px;
  color: #606266;
  font-size: 14px;
  line-height: 1.6;
}

.question-item i {
  color: #667eea;
  font-size: 18px;
  margin-top: 2px;
}

.scenarios-list {
  list-style: none;
  padding: 0;
  margin: 0;
}

.scenarios-list li {
  display: flex;
  align-items: flex-start;
  gap: 10px;
  padding: 12px 0;
  border-bottom: 1px solid #f0f0f0;
  color: #606266;
  line-height: 1.6;
}

.scenarios-list li:last-child {
  border-bottom: none;
}

.scenarios-list i {
  color: #52c41a;
  margin-top: 3px;
}

.config-grid {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  gap: 16px;
}

.config-item {
  display: flex;
  flex-direction: column;
  gap: 8px;
  padding: 16px;
  background: #f8fafc;
  border-radius: 8px;
}

.config-item.full {
  grid-column: 1 / -1;
}

.config-label {
  color: #909399;
  font-size: 13px;
}

.config-value {
  color: #303133;
  font-size: 14px;
  line-height: 1.6;
}

@media (max-width: 768px) {
  .tool-main-info {
    flex-direction: column;
    text-align: center;
  }

  .tool-icon-large {
    margin: 0 auto;
  }

  .tool-badges,
  .tool-tags {
    justify-content: center;
  }

  .features-section,
  .example-questions,
  .config-grid {
    grid-template-columns: 1fr;
  }

  .visit-btn {
    width: 100%;
    justify-content: center;
  }
}
</style>
