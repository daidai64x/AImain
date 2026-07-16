<template>
  <div class="ai-tools-page">
    <!-- AI工具卡片区域 -->
    <div class="ai-tools-section">
      <div class="section-header">
        <i class="el-icon-data-board"></i>
        <span>AIPPT助手</span>
      </div>
      <div class="ai-tools-grid six-col">
        <div 
          v-for="(tool, index) in aiTools" 
          :key="index"
          class="ai-tool-card"
          @click="selectTool(tool)"
          :class="{ active: selectedTool?.name === tool.name }"
        >
          <div class="tool-icon-wrapper">
            <img :src="tool.icon" :alt="tool.name" class="tool-icon-img" />
          </div>
          <div class="tool-info">
            <div class="tool-name">{{ tool.name }}</div>
            <div class="tool-desc">{{ tool.desc }}</div>
          </div>
        </div>
      </div>
    </div>

    <!-- 工具对比表格 -->
    <div class="tools-table-section">
      <div class="section-header">
        <i class="el-icon-s-data"></i>
        <span>工具对比</span>
      </div>
      <div class="table-container">
        <table class="tools-table">
          <thead>
            <tr>
              <th>工具</th>
              <th>开发商</th>
              <th>核心优势</th>
              <th>适用场景</th>
              <th>上手难度</th>
            </tr>
          </thead>
          <tbody>
            <tr>
              <td>百度文库PPT</td>
              <td>百度</td>
              <td>GenFlow3.0大模型、18亿文档资源、全模态生成</td>
              <td>技术分享、商务汇报、学术答辩</td>
              <td>★☆☆☆☆</td>
            </tr>
            <tr>
              <td>Kimi PPT</td>
              <td>月之暗面</td>
              <td>长文本理解强、一键生成、专业排版</td>
              <td>长文档转PPT、学术汇报、技术分享</td>
              <td>★☆☆☆☆</td>
            </tr>
            <tr>
              <td>ChatPPT</td>
              <td>-</td>
              <td>对话式生成、支持语音输入、智能排版</td>
              <td>快速制作、语音交互、智能排版</td>
              <td>★★☆☆☆</td>
            </tr>
            <tr>
              <td>Canva可画</td>
              <td>Canva</td>
              <td>设计素材丰富、拖拽式编辑、团队协作</td>
              <td>创意设计、品牌宣传、社交媒体</td>
              <td>★★★☆☆</td>
            </tr>
            <tr>
              <td>讯飞智文</td>
              <td>科大讯飞</td>
              <td>语音转PPT、智能配图、多语言支持</td>
              <td>语音输入、多语言演示、智能配图</td>
              <td>★★☆☆☆</td>
            </tr>
            <tr>
              <td>豆包PPT</td>
              <td>字节跳动</td>
              <td>主题输入一键生成、文档转PPT、演讲逐字稿</td>
              <td>快速出稿、内容框架、日常演示</td>
              <td>★☆☆☆☆</td>
            </tr>
          </tbody>
        </table>
      </div>
    </div>
  </div>
</template>

<script>
export default {
  name: 'AIPPT',
  data() {
    return {
      selectedTool: null,
      aiTools: [
        {
          name: '百度文库PPT',
          desc: 'GenFlow3.0大模型，18亿文档资源支撑',
          icon: require('@/assets/images/tools/百度文库.png'),
          gradient: 'linear-gradient(135deg, #667eea 0%, #764ba2 100%)',
          url: 'https://wenku.baidu.com'
        },
        {
          name: 'Kimi PPT',
          desc: '长文本理解强，一键生成专业PPT',
          icon: require('@/assets/images/tools/kimi.png'),
          gradient: 'linear-gradient(135deg, #f093fb 0%, #f5576c 100%)',
          url: 'https://kimi.moonshot.cn/'
        },
        {
          name: 'ChatPPT',
          desc: '对话式生成，支持语音输入，智能排版',
          icon: require('@/assets/images/tools/ChatPPT.png'),
          gradient: 'linear-gradient(135deg, #4facfe 0%, #00f2fe 100%)',
          url: 'https://www.chat-ppt.com/'
        },
        {
          name: 'Canva可画',
          desc: '设计素材丰富，拖拽式编辑，团队协作',
          icon: require('@/assets/images/tools/可画.png'),
          gradient: 'linear-gradient(135deg, #43e97b 0%, #38f9d7 100%)',
          url: 'https://www.canva.cn/'
        },
        {
          name: '讯飞智文',
          desc: '语音转PPT，智能配图，多语言支持',
          icon: require('@/assets/images/tools/讯飞智文.png'),
          gradient: 'linear-gradient(135deg, #fa709a 0%, #fee140 100%)',
          url: 'https://zhiwen.xfyun.cn/'
        },
        {
          name: '豆包PPT',
          desc: '字节跳动出品，主题输入一键生成',
          icon: require('@/assets/images/tools/豆包.png'),
          gradient: 'linear-gradient(135deg, #a8edea 0%, #fed6e3 100%)',
          url: 'https://www.doubao.com/chat/'
        }
      ]
    }
  },
  methods: {
    selectTool(tool) {
      this.selectedTool = tool
      if (tool.url) {
        window.open(tool.url, '_blank')
      }
    }
  }
}
</script>

<style scoped>
.ai-tools-page {
  padding: 20px;
  background: #f5f7fa;
  min-height: calc(100vh - 60px);
}

.ai-tools-section {
  background: white;
  border-radius: 12px;
  padding: 20px;
  margin-bottom: 20px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.05);
}

.section-header {
  font-size: 18px;
  font-weight: 600;
  color: #303133;
  margin-bottom: 20px;
  display: flex;
  align-items: center;
  gap: 8px;
}

.section-header i {
  color: #409EFF;
}

.ai-tools-grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 16px;
}

.ai-tools-grid.six-col {
  grid-template-columns: repeat(6, 1fr);
  gap: 12px;
}

.ai-tool-card {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 16px;
  border-radius: 10px;
  background: #f5f7fa;
  cursor: pointer;
  transition: all 0.3s ease;
}

.six-col .ai-tool-card {
  flex-direction: column;
  align-items: center;
  text-align: center;
  padding: 20px 12px;
  gap: 10px;
}

.ai-tool-card:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.1);
}

.ai-tool-card.active {
  background: #ecf5ff;
  border: 1px solid #409EFF;
}

.tool-icon {
  width: 48px;
  height: 48px;
  border-radius: 12px;
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
}

.tool-icon-wrapper {
  width: 56px;
  height: 56px;
  border-radius: 14px;
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
  background: white;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
}

.six-col .tool-icon-wrapper {
  width: 64px;
  height: 64px;
  border-radius: 16px;
}

.tool-icon-img {
  width: 40px;
  height: 40px;
  object-fit: contain;
  border-radius: 8px;
}

.six-col .tool-icon-img {
  width: 48px;
  height: 48px;
}

.tool-info {
  flex: 1;
  min-width: 0;
}

.tool-name {
  font-size: 15px;
  font-weight: 600;
  color: #303133;
  margin-bottom: 4px;
}

.six-col .tool-name {
  font-size: 14px;
  margin-bottom: 6px;
}

.tool-desc {
  font-size: 12px;
  color: #909399;
  line-height: 1.4;
}

.six-col .tool-desc {
  font-size: 11px;
  line-height: 1.3;
}

/* 工具对比表格 */
.tools-table-section {
  background: white;
  border-radius: 12px;
  padding: 20px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.05);
}

.table-container {
  overflow-x: auto;
}

.tools-table {
  width: 100%;
  border-collapse: collapse;
  font-size: 14px;
}

.tools-table th {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  padding: 14px 16px;
  text-align: left;
  font-weight: 600;
}

.tools-table th:first-child {
  border-radius: 8px 0 0 0;
}

.tools-table th:last-child {
  border-radius: 0 8px 0 0;
}

.tools-table td {
  padding: 14px 16px;
  border-bottom: 1px solid #ebeef5;
  color: #606266;
}

.tools-table tbody tr:nth-child(even) {
  background: #f5f7fa;
}

.tools-table tbody tr:hover {
  background: #ecf5ff;
}

@media (max-width: 1200px) {
  .ai-tools-grid.six-col {
    grid-template-columns: repeat(3, 1fr);
  }
}

@media (max-width: 900px) {
  .ai-tools-grid {
    grid-template-columns: repeat(2, 1fr);
  }
  .ai-tools-grid.six-col {
    grid-template-columns: repeat(2, 1fr);
  }
}

@media (max-width: 600px) {
  .ai-tools-grid {
    grid-template-columns: 1fr;
  }
  .ai-tools-grid.six-col {
    grid-template-columns: 1fr;
  }
}
</style>
