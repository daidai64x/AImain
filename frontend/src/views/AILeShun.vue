<template>
  <div class="tool-detail-page">
    <!-- 工具头部信息 -->
    <div class="tool-header">
      <div class="header-bg"></div>
      <div class="header-content">
        <div class="tool-main-info">
          <div class="tool-icon-large">
            <img :src="require('@/assets/images/tools/乐瞬.png')" alt="乐瞬" class="tool-avatar">
          </div>
          <div class="tool-text-info">
            <div class="tool-badges">
              <span class="badge badge-primary">音乐助手</span>
              <span class="badge badge-success">免费使用</span>
            </div>
            <h1 class="tool-title">{{ aiTools[0].name }}</h1>
            <p class="tool-desc">{{ aiTools[0].desc }}</p>
            <div class="author-info">
              <div class="author-row">
                <span class="author-label">姓名：</span>
                <span class="author-value">黄泽睿</span>
              </div>
              <div class="author-row">
                <span class="author-label">班级：</span>
                <span class="author-value">2023级数据科学与大数据技术2班</span>
              </div>
            </div>
            <div class="tool-tags">
              <span class="tag">华语音乐查询</span>
              <span class="tag">场景化歌单推荐</span>
              <span class="tag">乐理知识科普</span>
              <span class="tag">歌手资料检索</span>
              <span class="tag">曲风解析科普</span>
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
        <div class="feature-icon" style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);">
          <i class="el-icon-user"></i>
        </div>
        <div class="feature-info">
          <h3>歌手信息查询</h3>
          <p>查询歌手详细资料、代表作品、音乐风格及成就荣誉</p>
        </div>
      </div>
      <div class="feature-card">
        <div class="feature-icon" style="background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);">
          <i class="el-icon-disc"></i>
        </div>
        <div class="feature-info">
          <h3>曲风特点解析</h3>
          <p>深入解析各种音乐风格特点，了解R&B、民谣、摇滚等曲风差异</p>
        </div>
      </div>
      <div class="feature-card">
        <div class="feature-icon" style="background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);">
          <i class="el-icon-music"></i>
        </div>
        <div class="feature-info">
          <h3>场景化歌单推荐</h3>
          <p>根据情绪、场景精准推荐歌曲，打造专属音乐清单</p>
        </div>
      </div>
      <div class="feature-card">
        <div class="feature-icon" style="background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%);">
          <i class="el-icon-book-open"></i>
        </div>
        <div class="feature-info">
          <h3>乐理知识科普</h3>
          <p>讲解基础乐理知识与唱歌技巧，提升音乐素养</p>
        </div>
      </div>
    </div>

    <!-- 工具介绍 -->
    <div class="intro-section">
      <h2 class="section-title">{{ aiTools[0].name }}是什么</h2>
      <div class="intro-content">
        <p>{{ aiTools[0].name }}是一款专注于华语音乐领域的智能助手，能够查询歌手信息、介绍歌曲与曲风特点、按情绪/场景推荐歌曲、讲解基础乐理与唱歌技巧、科普华语流行音乐发展历程。</p>
        <p>用户可咨询歌手介绍、歌曲推荐、音乐风格、唱歌技巧、华语乐坛历史等各类问题，回答准确、结构清晰、实用性强，可作为日常音乐查询、学习辅助、听歌推荐的一站式智能助手。</p>
      </div>
    </div>

    <!-- 主要功能 -->
    <div class="features-detail-section">
      <h2 class="section-title">{{ aiTools[0].name }}的主要功能</h2>
      <div class="content-card">
        <ul class="feature-list">
          <li><strong>歌手资料检索：</strong>查询歌手详细信息，包括代表作品、音乐风格、个人经历及成就荣誉。</li>
          <li><strong>歌曲与曲风介绍：</strong>深入解析歌曲背景、歌词含义、编曲特点及所属音乐风格。</li>
          <li><strong>场景化歌单推荐：</strong>根据情绪（开心、伤感、放松等）或场景（学习、运动、聚会等）智能推荐歌曲。</li>
          <li><strong>基础乐理讲解：</strong>介绍音乐理论基础知识，包括音程、和弦、节奏、调式等概念。</li>
          <li><strong>唱歌技巧指导：</strong>提供发声方法、气息控制、音准训练等唱歌技巧建议。</li>
          <li><strong>华语乐坛历史科普：</strong>介绍华语流行音乐发展历程，了解不同年代的音乐风格演变。</li>
          <li><strong>年代/风格/情绪精准推荐：</strong>支持按年代、风格、情绪进行精准歌单推荐。</li>
          <li><strong>音乐作业素材整理：</strong>辅助整理音乐相关作业素材，提供专业资料参考。</li>
        </ul>
      </div>
    </div>

    <!-- 推荐示例问题 -->
    <div class="usage-section">
      <h2 class="section-title">推荐示例问题</h2>
      <div class="content-card">
        <ul class="usage-list">
          <li><strong>推荐类似郑润泽风格的歌手</strong></li>
          <li><strong>推荐深夜伤感歌曲</strong></li>
          <li><strong>唱歌跑调怎么改善</strong></li>
          <li><strong>什么是R&B</strong></li>
          <li><strong>2020年后有哪些热门新生代歌曲</strong></li>
        </ul>
      </div>
    </div>

    <!-- 应用场景 -->
    <div class="scenarios-section">
      <h2 class="section-title">{{ aiTools[0].name }}的应用场景</h2>
      <div class="content-card">
        <ul class="scenarios-list">
          <li><strong>日常听歌选曲：</strong>根据心情或场景快速找到适合的歌曲，提升听歌体验。</li>
          <li><strong>乐理自学：</strong>学习音乐基础知识，了解乐理概念和唱歌技巧。</li>
          <li><strong>歌手与曲风资料查阅：</strong>深入了解喜欢的歌手和音乐风格的详细信息。</li>
          <li><strong>音乐作业素材整理：</strong>辅助完成音乐相关课程作业，获取专业资料参考。</li>
          <li><strong>社交聚会定制歌单：</strong>为聚会、派对等场合定制专属歌单，营造氛围。</li>
          <li><strong>音乐知识科普：</strong>了解华语乐坛发展历程，丰富音乐文化知识。</li>
          <li><strong>唱歌技巧提升：</strong>获取专业的唱歌技巧指导，提升演唱水平。</li>
          <li><strong>音乐风格探索：</strong>发现新的音乐风格和优秀作品，拓展音乐视野。</li>
        </ul>
      </div>
    </div>



  </div>
</template>

<script>
export default {
  name: 'AILeShun',
  data() {
    return {
      aiTools: [
        {
          name: '乐瞬',
          desc: '一站式华语音乐智能助手，提供歌手查询、歌曲推荐、乐理科普等服务',
          gradient: 'linear-gradient(135deg, #667eea 0%, #764ba2 100%)',
          url: 'https://www.coze.cn/s/Jt2d1BJz-1E/'
        }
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
  min-height: calc(100vh - 60px);
  background: #f5f7fa;
}

/* 工具头部 */
.tool-header {
  position: relative;
  overflow: hidden;
}

.header-bg {
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  height: 200px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
}

.header-content {
  position: relative;
  max-width: 1200px;
  margin: 0 auto;
  padding: 40px 20px;
}

.tool-main-info {
  display: flex;
  gap: 30px;
  background: white;
  padding: 30px;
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

.icon-img {
  width: 60%;
  height: 60%;
  object-fit: contain;
}

.tool-text-info {
  flex: 1;
}

.tool-badges {
  display: flex;
  gap: 8px;
  margin-bottom: 12px;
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

.tool-tags {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
  margin-bottom: 20px;
}

.tag {
  padding: 6px 14px;
  background: #f5f7fa;
  border-radius: 4px;
  font-size: 12px;
  color: #606266;
}

.visit-btn {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  padding: 12px 24px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  border: none;
  border-radius: 8px;
  font-size: 14px;
  font-weight: 500;
  cursor: pointer;
  transition: transform 0.2s;
}

.visit-btn:hover {
  transform: translateY(-2px);
}

/* 功能特性 */
.features-section {
  max-width: 1200px;
  margin: -30px auto 40px;
  padding: 0 20px;
  position: relative;
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
  gap: 20px;
}

.feature-card {
  display: flex;
  gap: 16px;
  padding: 20px;
  background: white;
  border-radius: 12px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.08);
}

.feature-icon {
  width: 50px;
  height: 50px;
  border-radius: 12px;
  display: flex;
  align-items: center;
  justify-content: center;
  color: white;
  font-size: 24px;
  flex-shrink: 0;
}

.feature-info h3 {
  margin: 0 0 8px;
  font-size: 16px;
  color: #303133;
}

.feature-info p {
  margin: 0;
  font-size: 13px;
  color: #606266;
  line-height: 1.5;
}

/* 通用内容区块 */
.intro-section,
.features-detail-section,
.usage-section,
.pricing-section,
.scenarios-section {
  max-width: 1200px;
  margin: 0 auto 40px;
  padding: 0 20px;
}

.section-title {
  font-size: 20px;
  color: #303133;
  margin: 0 0 20px;
  padding-left: 12px;
  border-left: 4px solid #667eea;
}

.content-card {
  background: white;
  border-radius: 12px;
  padding: 24px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.08);
}

.intro-content {
  line-height: 1.8;
  color: #606266;
}

.intro-content p {
  margin: 0 0 16px;
}

.intro-content p:last-child {
  margin-bottom: 0;
}

/* 功能列表 */
.feature-list,
.usage-list,
.scenarios-list {
  margin: 0;
  padding-left: 20px;
}

.feature-list li,
.usage-list li,
.scenarios-list li {
  margin: 0 0 12px;
  color: #606266;
  line-height: 1.6;
}

.feature-list li:last-child,
.usage-list li:last-child,
.scenarios-list li:last-child {
  margin-bottom: 0;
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
  
  .visit-btn {
    display: block;
    text-align: center;
    justify-content: center;
  }
}
</style>