<template>
  <div class="tool-detail-page">
    <!-- 工具头部信息 -->
    <div class="tool-header">
      <div class="header-bg"></div>
      <div class="header-content">
        <div class="tool-main-info">
          <div class="tool-icon-large">
            <img :src="require('@/assets/images/tools/校园助手.png')" alt="校园助手" class="tool-avatar">
          </div>
          <div class="tool-text-info">
            <div class="tool-badges">
              <span class="badge badge-primary">教育助手</span>
              <span class="badge badge-success">免费使用</span>
            </div>
            <h1 class="tool-title">{{ aiTools[0].name }}</h1>
            <p class="tool-desc">{{ aiTools[0].desc }}</p>
            <div class="author-info">
              <div class="author-row">
                <span class="author-label">姓名：</span>
                <span class="author-value">贾高叶</span>
              </div>
              <div class="author-row">
                <span class="author-label">班级：</span>
                <span class="author-value">2023级智能科学与技术3班</span>
              </div>
            </div>
            <div class="tool-tags">
              <span class="tag">知识问答</span>
              <span class="tag">校园助手</span>
              <span class="tag">语音交互</span>
              <span class="tag">联网搜索</span>
              <span class="tag">文件解析</span>
            </div>
            <button class="visit-btn" @click="visitTool">
              <span>访问智能体</span>
              <i class="el-icon-arrow-right"></i>
            </button>
          </div>
        </div>
      </div>
    </div>

    <!-- 功能特性 -->
    <div class="features-section">
      <div class="feature-card">
        <div class="feature-icon" style="background: linear-gradient(135deg, #11998e 0%, #38ef7d 100%);">
          <i class="el-icon-reading"></i>
        </div>
        <div class="feature-info">
          <div class="feature-title">教学规范问答</div>
          <div class="feature-desc">基于《教学规范》知识库，解答学籍、考试、请假等校园教学问题</div>
        </div>
      </div>
      <div class="feature-card">
        <div class="feature-icon" style="background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);">
          <i class="el-icon-news"></i>
        </div>
        <div class="feature-info">
          <div class="feature-title">校园新闻搜索</div>
          <div class="feature-desc">支持联网搜索校园新闻，获取最新校园资讯动态</div>
        </div>
      </div>
      <div class="feature-card">
        <div class="feature-icon" style="background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);">
          <i class="el-icon-suitcase"></i>
        </div>
        <div class="feature-info">
          <div class="feature-title">职业规划建议</div>
          <div class="feature-desc">提供个性化的职业规划建议，助力未来发展</div>
        </div>
      </div>
      <div class="feature-card">
        <div class="feature-icon" style="background: linear-gradient(135deg, #fa709a 0%, #fee140 100%);">
          <i class="el-icon-microphone"></i>
        </div>
        <div class="feature-info">
          <div class="feature-title">语音交互</div>
          <div class="feature-desc">支持语音输入和语音播报，交互更便捷</div>
        </div>
      </div>
    </div>

    <!-- 工具介绍 -->
    <div class="intro-section">
      <h2 class="section-title">{{ aiTools[0].name }}是什么</h2>
      <div class="intro-content">
        <p>{{ aiTools[0].name }}是一款专注于校园服务的智能助手，基于教学规范知识库回答学籍、考试、请假等校园问题；支持联网搜索校园新闻；可提供职业规划建议。</p>
        <p>适用于在校师生日常咨询校园教学规范、校园资讯、职业规划等场景，让校园生活更加便捷高效。</p>
      </div>
    </div>

    <!-- 主要功能列表 -->
    <div class="features-detail-section">
      <h2 class="section-title">主要功能</h2>
      <div class="features-list">
        <div class="feature-item">
          <i class="el-icon-reading"></i>
          <div class="feature-item-info">
            <div class="feature-item-title">教学规范问答</div>
            <div class="feature-item-desc">基于《教学规范》知识库，精准解答学籍管理、考试安排、请假手续等教学相关问题</div>
          </div>
        </div>
        <div class="feature-item">
          <i class="el-icon-news"></i>
          <div class="feature-item-info">
            <div class="feature-item-title">校园新闻搜索</div>
            <div class="feature-item-desc">联网搜索最新校园新闻，涵盖学校活动、学生动态、教师发展等多方面资讯</div>
          </div>
        </div>
        <div class="feature-item">
          <i class="el-icon-suitcase"></i>
          <div class="feature-item-info">
            <div class="feature-item-title">职业规划建议</div>
            <div class="feature-item-desc">根据个人情况提供职业规划建议，助力学生未来发展</div>
          </div>
        </div>
        <div class="feature-item">
          <i class="el-icon-document-checked"></i>
          <div class="feature-item-info">
            <div class="feature-item-title">文件解析</div>
            <div class="feature-item-desc">支持解析校园相关文件，快速获取关键信息</div>
          </div>
        </div>
        <div class="feature-item">
          <i class="el-icon-microphone"></i>
          <div class="feature-item-info">
            <div class="feature-item-title">语音交互</div>
            <div class="feature-item-desc">支持语音输入和语音播报，提供更便捷的交互体验</div>
          </div>
        </div>
      </div>
    </div>

    <!-- 推荐示例问题 -->
    <div class="usage-section">
      <h2 class="section-title">推荐示例问题</h2>
      <div class="usage-content">
        <div class="example-questions">
          <div class="question-item" v-for="(question, index) in exampleQuestions" :key="index">
            <i class="el-icon-question"></i>
            <span>{{ question }}</span>
          </div>
        </div>
      </div>
    </div>

    <!-- 适用场景 -->
    <div class="scenarios-section">
      <h2 class="section-title">适用场景</h2>
      <div class="scenarios-content">
        <ul class="scenarios-list">
          <li><i class="el-icon-check"></i><strong>教学规范咨询：</strong>查询学籍管理、考试安排、请假手续等教学规范相关问题</li>
          <li><i class="el-icon-check"></i><strong>校园资讯获取：</strong>了解最新校园新闻、学校活动、通知公告等动态</li>
          <li><i class="el-icon-check"></i><strong>职业规划指导：</strong>获取个性化的职业发展建议和规划指导</li>
          <li><i class="el-icon-check"></i><strong>文件内容解析：</strong>快速解析校园文件，提取关键信息</li>
          <li><i class="el-icon-check"></i><strong>日常校园问答：</strong>解答师生在校园生活中遇到的各类问题</li>
        </ul>
      </div>
    </div>

  </div>
</template>

<script>
export default {
  name: 'AICampus',
  data() {
    return {
      aiTools: [
        {
          name: '校园助手',
          desc: '帮你解答校园教学、新闻和职业规划问题',
          gradient: 'linear-gradient(135deg, #11998e 0%, #38ef7d 100%)',
          url: 'https://agent.xfyun.cn/chat?sharekey=0c282c33006c07f7ab7b27e59a865461&botId=5287259'
        }
      ],
      exampleQuestions: [
        '不能按期入学怎么办',
        '校园新闻有哪些',
        '怎么办理请假手续'
      ]
    }
  },
  methods: {
    visitTool() {
      window.open(this.aiTools[0].url, '_blank')
    }
  }
}
</script>

<style scoped>
.tool-detail-page {
  min-height: 100vh;
  background: #f5f7fa;
}

/* 工具头部 */
.tool-header {
  position: relative;
  padding: 40px 0;
  overflow: hidden;
}

.header-bg {
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  opacity: 0.1;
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
  width: 100px;
  height: 100px;
  border-radius: 20px;
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
  overflow: hidden;
}

.tool-avatar {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.tool-text-info {
  flex: 1;
}

.tool-badges {
  display: flex;
  gap: 8px;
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

.badge-success {
  background: #f6ffed;
  color: #52c41a;
}

.tool-title {
  font-size: 32px;
  color: #303133;
  margin: 0 0 12px;
}

.tool-desc {
  color: #606266;
  font-size: 14px;
  margin: 0 0 16px;
  line-height: 1.6;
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

.tool-tags {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
  margin-bottom: 20px;
}

.tag {
  padding: 6px 14px;
  background: #f5f7fa;
  border-radius: 20px;
  font-size: 13px;
  color: #606266;
}

.visit-btn {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  padding: 12px 28px;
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
  box-shadow: 0 8px 20px rgba(102, 126, 234, 0.4);
}

/* 功能特性 */
.features-section {
  max-width: 1200px;
  margin: 0 auto 40px;
  padding: 0 20px;
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 20px;
}

.feature-card {
  background: white;
  padding: 24px;
  border-radius: 12px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.08);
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
  line-height: 1.5;
}

/* 通用内容区块 */
.intro-section,
.features-detail-section,
.usage-section,
.scenarios-section {
  max-width: 1200px;
  margin: 0 auto 40px;
  padding: 0 20px;
}

.section-title {
  font-size: 20px;
  font-weight: 600;
  color: #303133;
  margin-bottom: 20px;
  padding-left: 12px;
  border-left: 4px solid #667eea;
}

.intro-content {
  background: white;
  padding: 24px;
  border-radius: 12px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.08);
}

.intro-content p {
  color: #606266;
  line-height: 1.8;
  margin: 0 0 12px;
}

.intro-content p:last-child {
  margin-bottom: 0;
}

/* 功能列表 */
.features-list {
  display: grid;
  gap: 16px;
}

.feature-item {
  display: flex;
  gap: 16px;
  align-items: flex-start;
  background: white;
  padding: 20px;
  border-radius: 12px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.08);
}

.feature-item > i {
  font-size: 24px;
  color: #667eea;
  margin-top: 2px;
}

.feature-item-title {
  font-size: 15px;
  font-weight: 600;
  color: #303133;
  margin-bottom: 6px;
}

.feature-item-desc {
  font-size: 13px;
  color: #909399;
  line-height: 1.5;
}

/* 示例问题 */
.example-questions {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 12px;
}

.question-item {
  display: flex;
  align-items: center;
  gap: 10px;
  padding: 16px 20px;
  background: white;
  border-radius: 10px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.08);
  color: #606266;
  font-size: 14px;
}

.question-item i {
  color: #667eea;
  font-size: 18px;
}

/* 适用场景 */
.scenarios-content {
  background: white;
  padding: 24px;
  border-radius: 12px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.08);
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

.scenarios-list li i {
  color: #52c41a;
  font-size: 16px;
  margin-top: 2px;
}

.scenarios-list li strong {
  color: #303133;
}

/* 响应式 */
@media (max-width: 768px) {
  .tool-main-info {
    flex-direction: column;
    text-align: center;
  }

  .tool-icon-large {
    margin: 0 auto;
  }

  .tool-badges {
    justify-content: center;
  }

  .tool-tags {
    justify-content: center;
  }

  .author-info {
    text-align: center;
  }

  .author-row {
    justify-content: center;
  }

  .features-section {
    grid-template-columns: 1fr;
  }
}
</style>
