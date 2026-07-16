<template>
  <div class="competition-detail-page">
    <div v-loading="loading" class="detail-container">
      <template v-if="competition">
        <div class="back-nav">
          <el-button type="text" @click="goBack">
            <i class="el-icon-arrow-left"></i> 返回竞赛列表
          </el-button>
        </div>

        <div class="detail-header">
          <div class="header-badges">
            <span class="level-badge" :class="competition.level">
              {{ getLevelText(competition.level) }}
            </span>
            <span
              v-if="competition.status !== 'registering'"
              class="status-badge"
              :class="competition.status"
            >
              {{ getStatusText(competition.status) }}
            </span>
          </div>
          <h1 class="competition-title">{{ competition.name }}</h1>
          <div class="competition-organizer">
            <i class="el-icon-office-building"></i>
            主办单位：{{ competition.organizer || '待定' }}
          </div>
          <div class="header-meta">
            <div class="meta-tile">
              <span>报名截止</span>
              <strong>{{ formatDate(competition.registrationEnd) }}</strong>
            </div>
            <div class="meta-tile">
              <span>比赛开始</span>
              <strong>{{ formatDate(competition.competitionStart) }}</strong>
            </div>
            <div class="meta-tile">
              <span>浏览次数</span>
              <strong>{{ competition.viewCount || 0 }} 次</strong>
            </div>
          </div>
        </div>

        <div class="detail-body">
          <div class="main-content">
            <div class="section-card">
              <div class="section-header">
                <i class="el-icon-document"></i>
                <span>竞赛简介</span>
              </div>
              <div class="section-body">
                <p>{{ competition.description }}</p>
              </div>
            </div>

            <div class="section-card" v-if="competition.content">
              <div class="section-header">
                <i class="el-icon-tickets"></i>
                <span>竞赛内容</span>
              </div>
              <div class="section-body markdown-content" v-html="renderMarkdown(competition.content)"></div>
            </div>

            <div class="section-card" v-if="competition.requirements">
              <div class="section-header">
                <i class="el-icon-warning"></i>
                <span>参赛要求</span>
              </div>
              <div class="section-body markdown-content" v-html="renderMarkdown(competition.requirements)"></div>
            </div>

            <div class="section-card" v-if="competition.awards">
              <div class="section-header">
                <i class="el-icon-trophy"></i>
                <span>奖项设置</span>
              </div>
              <div class="section-body markdown-content" v-html="renderMarkdown(competition.awards)"></div>
            </div>
          </div>

          <div class="side-info">
            <div class="info-card schedule-card">
              <div class="info-title">时间安排</div>
              <div class="info-item">
                <span class="info-label">报名开始</span>
                <span class="info-value">{{ formatDate(competition.registrationStart) }}</span>
              </div>
              <div class="info-item">
                <span class="info-label">报名截止</span>
                <span class="info-value">{{ formatDate(competition.registrationEnd) }}</span>
              </div>
              <div class="info-item">
                <span class="info-label">比赛开始</span>
                <span class="info-value">{{ formatDate(competition.competitionStart) }}</span>
              </div>
              <div class="info-item">
                <span class="info-label">比赛结束</span>
                <span class="info-value">{{ formatDate(competition.competitionEnd) }}</span>
              </div>
            </div>

            <div class="info-card stats-card">
              <div class="info-title">统计信息</div>
              <div class="info-item">
                <span class="info-label">浏览次数</span>
                <span class="info-value">{{ competition.viewCount || 0 }} 次</span>
              </div>
            </div>

            <div class="info-card official-card" v-if="competition.attachmentUrl">
              <div class="info-title">竞赛官网</div>
              <a class="official-link" :href="competition.attachmentUrl" target="_blank" rel="noopener noreferrer">
                <i class="el-icon-link"></i>
                <span>打开官方网站</span>
              </a>
            </div>

            <div class="action-card" v-if="competition.status === 'registering'">
              <div class="action-title">立即报名</div>
              <p class="action-desc">报名截止时间：{{ formatDate(competition.registrationEnd) }}</p>
              <el-button type="primary" size="large" block>
                <i class="el-icon-edit"></i> 立即报名
              </el-button>
            </div>

            <div class="action-card ended" v-else-if="competition.status === 'ended'">
              <div class="action-title">竞赛已结束</div>
              <p class="action-desc">感谢您的关注，请期待下一届比赛</p>
            </div>

            <div class="action-card upcoming" v-else-if="competition.status === 'upcoming'">
              <div class="action-title">即将开始</div>
              <p class="action-desc">报名开始时间：{{ formatDate(competition.registrationStart) }}</p>
              <el-button type="info" size="large" block disabled>
                敬请期待
              </el-button>
            </div>

            <div class="action-card ongoing" v-else-if="competition.status === 'ongoing'">
              <div class="action-title">比赛进行中</div>
              <p class="action-desc">比赛结束时间：{{ formatDate(competition.competitionEnd) }}</p>
              <el-button type="success" size="large" block>
                <i class="el-icon-video-play"></i> 进入比赛
              </el-button>
            </div>
          </div>
        </div>
      </template>
    </div>
  </div>
</template>
    </div>
  </div>
</template>

<script>
import request from '@/api/request'

export default {
  name: 'CompetitionDetail',
  data() {
    return {
      loading: false,
      competition: null
    }
  },
  mounted() {
    this.loadDetail()
  },
  methods: {
    async loadDetail() {
      const id = this.$route.params.id
      if (!id) {
        this.$message.error('竞赛ID不存在')
        this.goBack()
        return
      }
      
      this.loading = true
      try {
        const res = await request.get(`/competition/${id}`)
        if (res.code === 200) {
          this.competition = res.data
        } else {
          this.$message.error(res.message || '加载失败')
        }
      } catch (error) {
        console.error('加载竞赛详情失败', error)
        this.$message.error('加载竞赛详情失败')
      } finally {
        this.loading = false
      }
    },
    goBack() {
      this.$router.push('/competition')
    },
    getLevelText(level) {
      const map = {
        national: '国家级',
        provincial: '省级',
        school: '校级'
      }
      return map[level] || level
    },
    getStatusText(status) {
      const map = {
        upcoming: '即将开始',
        ongoing: '进行中',
        ended: '已结束'
      }
      return map[status] || status
    },
    formatDate(dateStr) {
      if (!dateStr) return '待定'
      const date = new Date(dateStr)
      return `${date.getFullYear()}-${String(date.getMonth() + 1).padStart(2, '0')}-${String(date.getDate()).padStart(2, '0')}`
    },
    renderMarkdown(content) {
      if (!content) return ''
      return content
        .replace(/## (.*)/g, '<h3>$1</h3>')
        .replace(/### (.*)/g, '<h4>$1</h4>')
        .replace(/\*\*(.*?)\*\*/g, '<strong>$1</strong>')
        .replace(/\n\n/g, '</p><p>')
        .replace(/\n/g, '<br>')
        .replace(/^/, '<p>')
        .replace(/$/, '</p>')
    }
  }
}
</script>

<style scoped>
.competition-detail-page {
  padding: 18px 24px 32px;
  min-height: calc(100vh - 60px);
  background: #f3f6fb;
}

.detail-container {
  max-width: 1280px;
  margin: 0 auto;
}

.back-nav {
  margin-bottom: 12px;
}

.detail-header {
  background: #fff;
  border: 1px solid #e8eef6;
  border-radius: 10px;
  padding: 26px 30px 24px;
  margin-bottom: 18px;
  box-shadow: 0 10px 30px rgba(31, 45, 61, 0.06);
}

.header-badges {
  display: flex;
  gap: 12px;
  margin-bottom: 16px;
}

.level-badge {
  padding: 6px 16px;
  border-radius: 4px;
  font-size: 14px;
  font-weight: 500;
}

.level-badge.national {
  background: linear-gradient(135deg, #ff6b6b 0%, #ee5a5a 100%);
  color: #fff;
}

.level-badge.provincial {
  background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
  color: #fff;
}

.level-badge.school {
  background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%);
  color: #fff;
}

.status-badge {
  padding: 6px 16px;
  border-radius: 4px;
  font-size: 14px;
}

.status-badge.upcoming {
  background: #fdf6ec;
  color: #E6A23C;
}

.status-badge.ongoing {
  background: #ecf5ff;
  color: #409EFF;
}

.status-badge.ended {
  background: #f4f4f5;
  color: #909399;
}

.competition-title {
  font-size: 30px;
  line-height: 1.35;
  font-weight: 700;
  color: #1f2937;
  margin: 0 0 12px;
}

.competition-organizer {
  font-size: 15px;
  color: #697386;
  display: flex;
  align-items: center;
  gap: 8px;
}

.competition-organizer i {
  color: #409EFF;
}

.header-meta {
  display: grid;
  grid-template-columns: repeat(3, minmax(0, 1fr));
  gap: 12px;
  margin-top: 22px;
}

.meta-tile {
  min-height: 72px;
  padding: 14px 16px;
  border: 1px solid #e6eef8;
  border-radius: 8px;
  background: #f8fbff;
  display: flex;
  flex-direction: column;
  justify-content: center;
  gap: 6px;
}

.meta-tile span {
  color: #8a94a6;
  font-size: 13px;
}

.meta-tile strong {
  color: #1f2937;
  font-size: 18px;
}

.detail-body {
  display: grid;
  grid-template-columns: minmax(0, 1fr) 320px;
  gap: 14px 22px;
  align-items: stretch;
}

.main-content {
  display: contents;
}

.section-card {
  background: #fff;
  border: 1px solid #e8eef6;
  border-radius: 10px;
  margin-bottom: 0;
  box-shadow: 0 8px 24px rgba(31, 45, 61, 0.04);
  overflow: hidden;
  min-height: 136px;
  height: 100%;
}

.main-content .section-card:nth-of-type(1) {
  grid-column: 1;
  grid-row: 1;
}

.main-content .section-card:nth-of-type(2) {
  grid-column: 1;
  grid-row: 2;
}

.main-content .section-card:nth-of-type(3) {
  grid-column: 1;
  grid-row: 3;
}

.main-content .section-card:nth-of-type(4) {
  grid-column: 1;
  grid-row: 4;
}

.section-header {
  display: flex;
  align-items: center;
  gap: 10px;
  padding: 14px 18px;
  border-bottom: 1px solid #edf1f7;
  font-size: 16px;
  font-weight: 700;
  color: #1f2937;
}

.section-header i {
  color: #409EFF;
}

.section-body {
  padding: 18px;
  font-size: 15px;
  color: #4b5563;
  line-height: 1.85;
}

.markdown-content ::v-deep h3 {
  font-size: 18px;
  font-weight: 600;
  color: #303133;
  margin: 20px 0 12px;
}

.markdown-content ::v-deep h4 {
  font-size: 16px;
  font-weight: 500;
  color: #303133;
  margin: 16px 0 8px;
}

.markdown-content ::v-deep p {
  margin-bottom: 12px;
}

.markdown-content ::v-deep strong {
  color: #303133;
}

.side-info {
  width: 100%;
  display: contents;
}

.info-card {
  background: #fff;
  border: 1px solid #e8eef6;
  border-radius: 10px;
  padding: 18px;
  box-shadow: 0 8px 24px rgba(31, 45, 61, 0.04);
  height: 100%;
}

.schedule-card,
.stats-card,
.official-card,
.action-card {
  min-height: 136px;
}

.schedule-card {
  grid-column: 2;
  grid-row: 1;
  display: grid;
  grid-template-rows: auto 1fr;
}

.schedule-card .info-item {
  padding: 5px 0;
}

.stats-card,
.official-card {
  display: flex;
  flex-direction: column;
}

.stats-card {
  grid-column: 2;
  grid-row: 2;
}

.official-card {
  grid-column: 2;
  grid-row: 3;
}

.stats-card .info-item {
  flex: 1;
}

.official-card .official-link {
  flex: 1;
}

.official-link {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  width: 100%;
  min-height: 44px;
  border-radius: 8px;
  background: #ecf5ff;
  color: #409EFF;
  font-weight: 600;
  text-decoration: none;
  transition: all 0.2s;
}

.official-link:hover {
  background: #409EFF;
  color: #fff;
}

.info-title {
  font-size: 16px;
  font-weight: 700;
  color: #1f2937;
  margin-bottom: 14px;
  padding-bottom: 10px;
  border-bottom: 1px solid #edf1f7;
}

.info-item {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 10px 0;
  gap: 16px;
}

.info-label {
  color: #8a94a6;
  font-size: 14px;
}

.info-value {
  color: #111827;
  font-size: 15px;
  font-weight: 600;
  white-space: nowrap;
}

.action-card {
  grid-column: 2;
  grid-row: 4;
  background: linear-gradient(135deg, #2388ff 0%, #27b27d 100%);
  border: 1px solid rgba(255, 255, 255, 0.16);
  border-radius: 10px;
  padding: 20px 18px;
  color: #fff;
  text-align: center;
  box-shadow: 0 14px 30px rgba(35, 136, 255, 0.18);
  position: relative;
  overflow: hidden;
  display: flex;
  flex-direction: column;
  justify-content: center;
}

.action-card::before {
  content: "";
  position: absolute;
  inset: 0;
  background: linear-gradient(135deg, rgba(255, 255, 255, 0.18), rgba(255, 255, 255, 0));
  pointer-events: none;
}

.action-card.ended {
  background: linear-gradient(135deg, #909399 0%, #606266 100%);
}

.action-card.upcoming {
  background: linear-gradient(135deg, #E6A23C 0%, #F56C6C 100%);
}

.action-card.ongoing {
  background: linear-gradient(135deg, #67C23A 0%, #409EFF 100%);
}

.action-title {
  position: relative;
  font-size: 22px;
  font-weight: 700;
  margin-bottom: 8px;
}

.action-desc {
  position: relative;
  font-size: 13px;
  color: rgba(255, 255, 255, 0.9);
  margin: 0 0 16px;
}

.action-card .el-button {
  position: relative;
  background: #fff;
  color: #409EFF;
  border: none;
  width: 100%;
  min-height: 42px;
  font-weight: 700;
}

@media (max-width: 992px) {
  .detail-body {
    grid-template-columns: 1fr;
  }

  .main-content,
  .side-info {
    display: block;
    width: 100%;
  }

  .main-content .section-card,
  .schedule-card,
  .stats-card,
  .official-card,
  .action-card {
    grid-column: auto;
    grid-row: auto;
    height: auto;
    margin-bottom: 14px;
  }

  .header-meta {
    grid-template-columns: 1fr;
  }
}
</style>


