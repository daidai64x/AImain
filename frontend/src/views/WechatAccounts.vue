<template>
  <div class="wechat-page">
    <div class="page-header">
      <div>
        <h2>微信公众号推荐</h2>
        <p>精选适合人工智能导论课程学习的公众号，用来补充技术资讯、案例阅读和项目灵感。</p>
      </div>
      <el-input
        v-model="keyword"
        placeholder="搜索公众号、方向或关键词"
        prefix-icon="el-icon-search"
        clearable
        class="search-input"
      />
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

    <div class="content-layout">
      <div class="accounts-grid">
        <div
          v-for="account in filteredAccounts"
          :key="account.id"
          class="account-card"
          @click="showDetail(account)"
        >
          <div class="account-header">
            <div class="avatar" :style="{ background: account.color }">
              <i class="el-icon-chat-dot-round"></i>
            </div>
            <div>
              <h3>{{ account.name }}</h3>
              <p>微信号：{{ account.accountId }}</p>
            </div>
          </div>

          <p class="account-desc">{{ account.description }}</p>

          <div class="tag-row">
            <span v-for="tag in account.tags" :key="tag">{{ tag }}</span>
          </div>

          <div class="card-footer">
            <span class="category">{{ account.category }}</span>
            <span><i class="el-icon-star-on"></i> {{ account.recommendScore }}</span>
          </div>
        </div>
      </div>

      <aside class="follow-panel">
        <h3>使用建议</h3>
        <div class="tip-item">
          <i class="el-icon-reading"></i>
          <div>
            <strong>先看课程章节</strong>
            <p>公众号适合补充案例，不建议替代教材和课程资料。</p>
          </div>
        </div>
        <div class="tip-item">
          <i class="el-icon-notebook-2"></i>
          <div>
            <strong>建立阅读笔记</strong>
            <p>记录技术名词、应用场景、风险边界和可做项目。</p>
          </div>
        </div>
        <div class="tip-item">
          <i class="el-icon-warning-outline"></i>
          <div>
            <strong>辨别信息质量</strong>
            <p>优先看有来源、有实验、有代码或有清晰案例的文章。</p>
          </div>
        </div>
      </aside>
    </div>

    <el-dialog
      :visible.sync="detailVisible"
      :title="activeAccount ? activeAccount.name : '公众号详情'"
      width="620px"
    >
      <div v-if="activeAccount" class="detail-content">
        <div class="detail-hero">
          <div class="avatar large" :style="{ background: activeAccount.color }">
            <i class="el-icon-chat-dot-round"></i>
          </div>
          <div>
            <h3>{{ activeAccount.name }}</h3>
            <p>微信号：{{ activeAccount.accountId }}</p>
            <span>{{ activeAccount.category }}</span>
          </div>
        </div>

        <div class="detail-section">
          <h4>推荐理由</h4>
          <p>{{ activeAccount.reason }}</p>
        </div>

        <div class="detail-section">
          <h4>适合阅读的内容</h4>
          <ul>
            <li v-for="item in activeAccount.goodFor" :key="item">{{ item }}</li>
          </ul>
        </div>

        <div class="follow-box">
          <i class="el-icon-search"></i>
          <div>
            <strong>关注方式</strong>
            <p>打开微信，搜索公众号名称或微信号：{{ activeAccount.accountId }}</p>
          </div>
        </div>
      </div>
    </el-dialog>
  </div>
</template>

<script>
export default {
  name: 'WechatAccounts',
  data() {
    return {
      keyword: '',
      currentCategory: '全部',
      detailVisible: false,
      activeAccount: null,
      accounts: [
        {
          id: 1,
          name: '机器之心',
          accountId: 'almosthuman2014',
          category: 'AI资讯',
          color: '#409EFF',
          recommendScore: '9.6',
          description: '关注人工智能研究、产业动态和论文解读，适合了解 AI 前沿进展。',
          tags: ['论文解读', '产业动态', '大模型'],
          reason: '内容覆盖面广，适合用来追踪人工智能领域的重要研究和行业变化。',
          goodFor: ['了解大模型、多模态、强化学习等研究动态', '积累课程展示和讨论案例', '训练阅读技术新闻的判断能力']
        },
        {
          id: 2,
          name: '量子位',
          accountId: 'QbitAI',
          category: 'AI资讯',
          color: '#36b37e',
          recommendScore: '9.4',
          description: '以通俗方式报道 AI、机器人、自动驾驶和科技产业热点。',
          tags: ['科技热点', '应用案例', '产业观察'],
          reason: '表达相对易读，适合初学者快速理解一个技术热点的大致背景。',
          goodFor: ['补充课堂案例', '了解 AI 产品和产业落地', '为学科竞赛寻找选题灵感']
        },
        {
          id: 3,
          name: 'PaperWeekly',
          accountId: 'paperweekly',
          category: '论文学习',
          color: '#7c3aed',
          recommendScore: '9.2',
          description: '聚焦论文推荐、研究综述和学术交流，适合进阶阅读。',
          tags: ['论文', '研究', '综述'],
          reason: '适合已经有一定基础后，用来拓展论文阅读能力和研究视野。',
          goodFor: ['寻找课程报告参考论文', '学习论文摘要和方法结构', '了解研究方向的演进']
        },
        {
          id: 4,
          name: 'Datawhale',
          accountId: 'Datawhale',
          category: '学习社区',
          color: '#e6a23c',
          recommendScore: '9.5',
          description: '开源学习组织，提供机器学习、数据分析和大模型实践教程。',
          tags: ['开源教程', '实践项目', '学习路线'],
          reason: '实践资料较多，适合把课程知识转化成代码练习和项目作品。',
          goodFor: ['机器学习和数据分析入门', '参加组队学习活动', '积累项目实践经验']
        },
        {
          id: 5,
          name: '微软研究院AI头条',
          accountId: 'MSRAsia',
          category: '研究机构',
          color: '#f56c6c',
          recommendScore: '9.1',
          description: '来自研究机构的技术文章、讲座信息和研究成果分享。',
          tags: ['研究机构', '讲座', '技术文章'],
          reason: '内容质量稳定，适合了解学术研究和产业研究之间的连接。',
          goodFor: ['了解研究机构的 AI 工作方式', '寻找讲座和公开课资源', '拓展科研方向认知']
        },
        {
          id: 6,
          name: 'AI科技评论',
          accountId: 'aitechtalk',
          category: '行业观察',
          color: '#00a3c4',
          recommendScore: '8.9',
          description: '关注 AI 技术、产品、创业和产业趋势。',
          tags: ['产品', '创业', '趋势'],
          reason: '适合从技术之外理解 AI 产品如何商业化和落地。',
          goodFor: ['创新创业竞赛选题', '理解 AI 产品价值', '补充行业案例']
        }
      ]
    }
  },
  computed: {
    categoryOptions() {
      return ['全部', ...new Set(this.accounts.map(item => item.category))]
    },
    filteredAccounts() {
      const keyword = this.keyword.trim().toLowerCase()
      return this.accounts.filter(account => {
        const matchCategory = this.currentCategory === '全部' || account.category === this.currentCategory
        const text = [account.name, account.accountId, account.category, account.description, ...account.tags].join(' ').toLowerCase()
        return matchCategory && (!keyword || text.includes(keyword))
      })
    }
  },
  methods: {
    showDetail(account) {
      this.activeAccount = account
      this.detailVisible = true
    }
  }
}
</script>

<style scoped>
.wechat-page {
  height: calc(100vh - 100px);
  overflow-y: auto;
  padding: 20px;
  background: #f3f6fb;
}

.page-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 20px;
  background: #fff;
  border: 1px solid #e8eef6;
  border-radius: 10px;
  padding: 22px 24px;
  margin-bottom: 18px;
}

.page-header h2 {
  margin: 0;
  color: #1f2937;
  font-size: 24px;
}

.page-header p {
  margin: 8px 0 0;
  color: #697386;
}

.search-input {
  width: 320px;
}

.category-tabs {
  display: flex;
  flex-wrap: wrap;
  gap: 10px;
  margin-bottom: 18px;
}

.category-tabs button {
  border: 1px solid #dbe6f5;
  background: #fff;
  color: #606b7b;
  border-radius: 6px;
  padding: 9px 14px;
  cursor: pointer;
}

.category-tabs button.active {
  border-color: #409EFF;
  color: #409EFF;
  background: #ecf5ff;
  font-weight: 700;
}

.content-layout {
  display: grid;
  grid-template-columns: minmax(0, 1fr) 320px;
  gap: 18px;
}

.accounts-grid {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  gap: 14px;
}

.account-card,
.follow-panel {
  background: #fff;
  border: 1px solid #e8eef6;
  border-radius: 10px;
  box-shadow: 0 8px 24px rgba(31, 45, 61, 0.04);
}

.account-card {
  padding: 20px;
  cursor: pointer;
  transition: all 0.2s;
}

.account-card:hover {
  transform: translateY(-2px);
  border-color: #409EFF;
}

.account-header,
.detail-hero,
.tip-item {
  display: flex;
  gap: 14px;
}

.avatar {
  width: 48px;
  height: 48px;
  border-radius: 10px;
  display: flex;
  align-items: center;
  justify-content: center;
  color: #fff;
  font-size: 24px;
  flex: 0 0 auto;
}

.avatar.large {
  width: 68px;
  height: 68px;
  font-size: 32px;
}

.account-header h3 {
  margin: 0;
  color: #1f2937;
}

.account-header p,
.account-desc,
.tip-item p,
.detail-section p,
.detail-section li,
.follow-box p {
  color: #606b7b;
  line-height: 1.7;
}

.account-header p,
.account-desc {
  margin: 6px 0 0;
}

.tag-row {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
  margin-top: 14px;
}

.tag-row span,
.category {
  background: #f2f6fb;
  color: #6b778c;
  border-radius: 5px;
  padding: 4px 8px;
  font-size: 12px;
}

.card-footer {
  display: flex;
  justify-content: space-between;
  margin-top: 16px;
  padding-top: 14px;
  border-top: 1px solid #edf1f7;
  color: #8a94a6;
}

.follow-panel {
  padding: 20px;
  align-self: start;
}

.follow-panel h3 {
  margin: 0 0 14px;
  color: #1f2937;
}

.tip-item {
  padding: 14px 0;
  border-top: 1px solid #edf1f7;
}

.tip-item i {
  color: #409EFF;
  font-size: 24px;
}

.tip-item strong {
  color: #1f2937;
}

.tip-item p {
  margin: 4px 0 0;
  font-size: 13px;
}

.detail-hero {
  align-items: center;
  padding: 16px;
  border-radius: 8px;
  background: #f6f9fd;
  border: 1px solid #e8eef6;
}

.detail-hero h3 {
  margin: 0;
}

.detail-hero p {
  margin: 6px 0;
  color: #606b7b;
}

.detail-hero span {
  color: #409EFF;
  font-weight: 700;
}

.detail-section {
  margin-top: 18px;
}

.detail-section h4 {
  margin: 0 0 10px;
  color: #1f2937;
}

.follow-box {
  display: grid;
  grid-template-columns: 40px 1fr;
  gap: 12px;
  margin-top: 20px;
  padding: 16px;
  border-radius: 8px;
  background: #ecf5ff;
}

.follow-box i {
  color: #409EFF;
  font-size: 26px;
}

.follow-box strong {
  color: #1f2937;
}

.follow-box p {
  margin: 4px 0 0;
}

@media (max-width: 1000px) {
  .page-header,
  .content-layout {
    grid-template-columns: 1fr;
    flex-direction: column;
    align-items: stretch;
  }

  .search-input {
    width: 100%;
  }

  .accounts-grid {
    grid-template-columns: 1fr;
  }
}
</style>
