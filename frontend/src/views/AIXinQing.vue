<template>
  <div class="tool-detail-page">
    <div class="tool-header">
      <div class="header-bg"></div>
      <div class="header-content">
        <div class="tool-main-info">
          <div class="tool-icon-large">
            <img :src="require('@/assets/images/tools/心晴伙伴.png')" alt="心晴伙伴" class="tool-avatar">
          </div>
          <div class="tool-text-info">
            <div class="tool-badges">
              <span class="badge badge-primary">教育智能体</span>
              <span class="badge badge-warning">心理支持</span>
              <span class="badge badge-success">免费使用</span>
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
        <p>“心晴伙伴”是一款面向初中生的情绪陪伴型智能体。它通过自然、轻松的多轮对话倾听学生的烦恼，识别焦虑、学业压力、人际矛盾、家庭困扰、抑郁倾向和积极情绪等心理状态，并评估危机等级。</p>
        <p>智能体会以渐进、无强迫的方式获取班级和姓名；当聊天自然结束，或已获得完整身份信息后，调用 save_emotion_to_feishu 工作流，将日期、班级、姓名、心理状态、具体事由和危机等级写入飞书多维表格，为教师开展心理关怀、跟进与干预提供结构化参考。</p>
      </div>
    </div>

    <div class="features-detail-section">
      <h2 class="section-title">主要能力</h2>
      <div class="content-card">
        <ul class="feature-list">
          <li><strong>情绪陪伴：</strong>通过温和、多轮的对话倾听学生烦恼，提供不强迫、不评判的陪伴体验。</li>
          <li><strong>心理状态识别：</strong>识别焦虑、学业压力、人际矛盾、家庭困扰、抑郁倾向和积极情绪等状态。</li>
          <li><strong>危机等级评估：</strong>结合对话内容评估风险等级，辅助教师判断后续关注与干预优先级。</li>
          <li><strong>身份信息补充：</strong>以自然渐进的方式获取班级和姓名，尽量降低学生倾诉时的压力。</li>
          <li><strong>飞书记录：</strong>通过 save_emotion_to_feishu 工作流，将结构化情绪记录写入飞书多维表格。</li>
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
          <span class="config-value">教育</span>
        </div>
        <div class="config-item">
          <span class="config-label">已启用能力</span>
          <span class="config-value">代码执行</span>
        </div>
        <div class="config-item full">
          <span class="config-label">关联能力</span>
          <span class="config-value">飞书多维表格；save_emotion_to_feishu 工作流（含大模型情绪分类、危机等级评估、Python 数据结构化及 add_records 写入节点）</span>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
export default {
  name: 'AIXinQing',
  data() {
    return {
      tool: {
        name: '心晴伙伴',
        slogan: '懂你的情绪，温柔陪伴每一天',
        desc: '面向初中生的情绪陪伴型智能体，支持心理状态识别、风险评估与飞书结构化记录。',
        author: '杨萍萍',
        className: '2023级计算机科学与技术1班',
        url: 'https://www.coze.cn/store/agent/7638484856066408483?bot_id=true'
      },
      tags: ['情绪陪伴', '心理支持', '风险识别', '学生关怀', '飞书记录'],
      features: [
        {
          title: '自然倾听',
          desc: '用轻松的多轮对话陪学生说出烦恼，减少倾诉压力。',
          icon: 'el-icon-chat-line-round',
          gradient: 'linear-gradient(135deg, #36d1dc 0%, #5b86e5 100%)'
        },
        {
          title: '状态识别',
          desc: '识别焦虑、学业压力、人际矛盾、家庭困扰和积极情绪。',
          icon: 'el-icon-data-analysis',
          gradient: 'linear-gradient(135deg, #ff9a9e 0%, #fecfef 100%)'
        },
        {
          title: '风险评估',
          desc: '评估危机等级，为教师后续跟进提供参考。',
          icon: 'el-icon-warning-outline',
          gradient: 'linear-gradient(135deg, #f2994a 0%, #f2c94c 100%)'
        },
        {
          title: '飞书记录',
          desc: '将日期、班级、姓名、心理状态、事由和危机等级写入表格。',
          icon: 'el-icon-document-checked',
          gradient: 'linear-gradient(135deg, #43e97b 0%, #38f9d7 100%)'
        }
      ],
      exampleQuestions: [
        '最近考试压力特别大，我总担心自己考不好，怎么办？',
        '我和好朋友闹矛盾了，心里很难受，可以陪我聊聊吗？',
        '最近总觉得很累，什么都不想做，也提不起兴趣。',
        '家里最近经常吵架，我不知道该怎么面对。',
        '今天发生了一件很开心的事，我想和你分享！'
      ],
      scenarios: [
        '初中生日常情绪倾诉',
        '考试与学习压力疏导',
        '同伴关系和家庭矛盾陪伴',
        '校园心理健康初步筛查',
        '班主任或心理教师的学生状态统计与后续跟进'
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
  background: linear-gradient(135deg, #36d1dc 0%, #5b86e5 100%);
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
  box-shadow: 0 8px 24px rgba(91, 134, 229, 0.18);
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
  color: #2f7f93;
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
  color: #2f7f93;
  font-size: 14px;
}

.author-value {
  color: #2f7f93;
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
  background: linear-gradient(135deg, #36d1dc 0%, #5b86e5 100%);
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
  box-shadow: 0 8px 20px rgba(91, 134, 229, 0.35);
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
  border-left: 4px solid #36d1dc;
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
  color: #36d1dc;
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

  .author-row {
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
