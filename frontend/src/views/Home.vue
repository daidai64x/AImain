<template>
  <div class="dashboard">
    <div class="main-content">
      <div class="left-section">
        <div class="assessment-card">
          <div class="card-header">
            <i class="el-icon-data-analysis"></i>
            <span>能力评测</span>
            <el-button type="text" @click="$router.push('/assessment')">查看详情</el-button>
          </div>
          <div class="card-body">
            <div v-if="!isLoggedIn" class="login-prompt">
              <i class="el-icon-user"></i>
              <p>登录后查看你的能力评测</p>
              <el-button type="primary" size="small" @click="$router.push('/login')">立即登录</el-button>
            </div>
            <div v-else class="assessment-content">
              <div class="radar-panel">
                <div class="score-strip">
                  <div>
                    <span class="score-label">综合得分</span>
                    <strong>{{ averageScore }}</strong>
                  </div>
                  <div>
                    <span class="score-label">全站排名</span>
                    <strong>#{{ userRanking?.overallRank || '-' }}</strong>
                  </div>
                  <div>
                    <span class="score-label">超过用户</span>
                    <strong>{{ percentile }}%</strong>
                  </div>
                </div>
                <div class="radar-container">
                  <div ref="radarChart" class="radar-chart"></div>
                </div>
              </div>
              <div class="category-scores">
                <div 
                  v-for="category in displayedCategories" 
                  :key="category.id" 
                  class="category-item"
                  :class="{ active: selectedAbility && selectedAbility.id === category.id }"
                  @click="selectAbility(category)"
                >
                  <div class="category-name">
                    <i :class="getCategoryIcon(category)" :style="{ color: category.color }"></i>
                    {{ category.name }}
                  </div>
                  <el-progress 
                    :percentage="getCategoryPercentage(category)" 
                    :color="category.color"
                    :stroke-width="8"
                  ></el-progress>
                </div>
              </div>
              <div v-if="selectedAbility" class="ability-detail">
                <div class="ability-detail-header">
                  <div>
                    <div class="ability-title">{{ selectedAbility.name }}</div>
                    <div class="ability-code">{{ selectedAbility.code }}</div>
                  </div>
                  <el-button type="text" @click.stop="clearSelectedAbility">查看全部</el-button>
                </div>
                <p class="ability-desc">{{ selectedAbility.description || '暂无说明' }}</p>
                <div class="ability-metrics">
                  <div>
                    <span>当前得分</span>
                    <strong>{{ getCategoryPercentage(selectedAbility) }}</strong>
                  </div>
                  <div>
                    <span>能力等级</span>
                    <strong>{{ selectedAbility.level || getAbilityLevel(selectedAbility) }}</strong>
                  </div>
                  <div>
                    <span>测试题量</span>
                    <strong>3</strong>
                  </div>
                </div>
                <el-button type="primary" size="small" @click.stop="goToTest(selectedAbility)">
                  进入专项测试
                </el-button>
              </div>
              <div class="test-entry">
                <el-button type="primary" size="small" @click.stop="startGeneralTest">
                  <i class="el-icon-edit"></i> 开始能力测试
                </el-button>
              </div>
            </div>
          </div>
        </div>

        <div class="ranking-card">
          <div class="card-header">
            <i class="el-icon-trophy"></i>
            <span>排行榜</span>
          </div>
          <div class="card-body">
            <div class="ranking-list">
              <div 
                v-for="(item, index) in topRankings" 
                :key="item.id" 
                class="ranking-item"
              >
                <div class="rank-badge" :class="getRankBadgeClass(index)">
                  {{ index < 3 ? ['🥇', '🥈', '🥉'][index] : index + 1 }}
                </div>
                <div class="user-avatar">
                  <el-avatar :size="32" :src="item.avatar">{{ item.userName?.charAt(0) }}</el-avatar>
                </div>
                <div class="user-info">
                  <span class="user-name">{{ item.userName }}</span>
                </div>
                <div class="user-score">{{ item.totalScore }}</div>
              </div>
            </div>
          </div>
        </div>
      </div>

      <div class="right-section">
        <div class="section-card ai-section">
          <div class="card-header">
            <i class="el-icon-cpu"></i>
            <span>AI智能体</span>
          </div>
          <div class="card-body ai-tools">
            <div 
              v-for="(item, index) in aiTools" 
              :key="index"
              class="ai-tool-item"
              @click="handleAIToolClick(item)"
            >
              <div class="ai-tool-icon" :style="{ background: item.gradient }">
                <i :class="item.icon"></i>
              </div>
              <div class="ai-tool-info">
                <div class="ai-tool-name">{{ item.name }}</div>
                <div class="ai-tool-desc">{{ item.desc }}</div>
              </div>
            </div>
          </div>
        </div>

        <div class="section-card">
          <div class="card-header">
            <i class="el-icon-trophy"></i>
            <span>学科竞赛</span>
            <el-button type="text" @click="$router.push('/competition')">查看全部</el-button>
          </div>
          <div class="card-body competition-body">
            <div 
              v-for="(item, index) in competitions" 
              :key="item.id || index"
              class="competition-item"
              @click="goToCompetition(item.id)"
            >
              <div class="competition-badge" :class="item.level">
                {{ item.level === 'national' ? '国家级' : item.level === 'provincial' ? '省级' : '校级' }}
              </div>
              <div class="competition-info">
                <div class="competition-name">{{ item.name }}</div>
                <div class="competition-time">
                  <i class="el-icon-time"></i>
                  {{ formatDate(item.competitionStart) }}
                </div>
              </div>
            </div>
          </div>
        </div>

        <div class="section-card">
          <div class="card-header">
            <i class="el-icon-data-line"></i>
            <span>学习统计</span>
          </div>
          <div class="card-body stats-body">
            <div class="stat-item">
              <div class="stat-value">{{ stats.knowledgePoints }}</div>
              <div class="stat-label">已学知识点</div>
            </div>
            <div class="stat-item">
              <div class="stat-value">{{ stats.codeRuns }}</div>
              <div class="stat-label">代码运行次数</div>
            </div>
            <div class="stat-item">
              <div class="stat-value">{{ stats.studyHours }}</div>
              <div class="stat-label">学习时长(h)</div>
            </div>
            <div class="stat-item">
              <div class="stat-value">{{ stats.quizScore }}</div>
              <div class="stat-label">测验平均分</div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
import * as echarts from 'echarts'
import api from '@/api'
import request from '@/api/request'

export default {
  name: 'Home',
  data() {
    return {
      isLoggedIn: false,
      radarData: [],
      categories: [],
      userRanking: null,
      topRankings: [],
      averageScore: 0,
      radarChart: null,
      selectedAbility: null,
      competitions: [],
      aiTools: [
        { name: '在线代码运行', desc: '支持Python/Java在线编程', icon: 'el-icon-edit', gradient: 'linear-gradient(135deg, #667eea 0%, #764ba2 100%)', route: '/code' },
        { name: 'AI课程助教', desc: '智能问答解惑', icon: 'el-icon-service', gradient: 'linear-gradient(135deg, #f093fb 0%, #f5576c 100%)', route: '/ai-tutor' },
        { name: 'AI图像生成', desc: '文字描述生成图像', icon: 'el-icon-picture', gradient: 'linear-gradient(135deg, #4facfe 0%, #00f2fe 100%)', route: '/ai-image' },
        { name: 'AI文档助手', desc: '智能文档分析总结', icon: 'el-icon-document', gradient: 'linear-gradient(135deg, #43e97b 0%, #38f9d7 100%)', route: '/ai-doc' },
        { name: 'AI翻译助手', desc: '多语言智能翻译', icon: 'el-icon-s-management', gradient: 'linear-gradient(135deg, #fa709a 0%, #fee140 100%)', route: '/ai-translate' },
        { name: 'AI代码助手', desc: '代码补全与优化', icon: 'el-icon-s-platform', gradient: 'linear-gradient(135deg, #a8edea 0%, #fed6e3 100%)', route: '/ai-code' }
      ],
      stats: {
        knowledgePoints: 0,
        codeRuns: 0,
        studyHours: 0,
        quizScore: 0
      }
    }
  },
  computed: {
    scoreGradient() {
      const score = this.averageScore
      if (score >= 90) return 'linear-gradient(135deg, #667eea 0%, #764ba2 100%)'
      if (score >= 80) return 'linear-gradient(135deg, #11998e 0%, #38ef7d 100%)'
      if (score >= 70) return 'linear-gradient(135deg, #F2994A 0%, #F2C94C 100%)'
      if (score >= 60) return 'linear-gradient(135deg, #eb3349 0%, #f45c43 100%)'
      return 'linear-gradient(135deg, #606c88 0%, #3f4c6b 100%)'
    },
    percentile() {
      if (!this.userRanking || !this.userRanking.totalUsers) return 0
      return Math.max(0, 100 - Math.round((this.userRanking.overallRank / this.userRanking.totalUsers) * 100))
    },
    displayedCategories() {
      return this.selectedAbility ? [this.selectedAbility] : this.categories
    }
  },
  mounted() {
    this.checkLogin()
    this.loadStats()
    this.loadCompetitions()
    window.addEventListener('resize', this.handleResize)
  },
  beforeDestroy() {
    window.removeEventListener('resize', this.handleResize)
    if (this.radarChart) {
      this.radarChart.dispose()
    }
  },
  methods: {
    checkLogin() {
      const token = localStorage.getItem('token')
      this.isLoggedIn = !!token
      this.loadAssessment()
    },
    async loadAssessment() {
      try {
        const res = await api.assessment.getOverview()
        if (res && res.code === 200) {
          this.radarData = (res.data?.radarData || []).map(this.standardizeAbility)
          this.categories = (res.data?.assessment?.categories || []).map(this.standardizeAbility)
          this.userRanking = res.data?.ranking?.userRanking
          this.topRankings = res.data?.ranking?.topRankings || []
          this.averageScore = Math.round(res.data?.assessment?.averageScore || 0)
          if (this.selectedAbility) {
            const fresh = this.categories.find(item => item.id === this.selectedAbility.id || item.code === this.selectedAbility.code)
            this.selectedAbility = fresh || null
          }
          
          if (this.radarData.length === 0 && this.categories.length === 0) {
            this.showDefaultData()
          }
        } else {
          this.showDefaultData()
        }
      } catch (error) {
        console.log('加载评测数据失败，使用默认数据', error)
        this.showDefaultData()
      }
      
      this.$nextTick(() => {
        this.initRadarChart()
      })
    },
    showDefaultData() {
      this.radarData = []
      this.categories = [
        { id: 1, name: '专业知识能力', icon: 'el-icon-reading', color: '#409EFF', score: 60 },
        { id: 2, name: '实践应用能力', icon: 'el-icon-s-platform', color: '#67C23A', score: 60 },
        { id: 3, name: '高阶创新能力', icon: 'el-icon-magic-stick', color: '#E6A23C', score: 60 },
        { id: 4, name: '算法建模能力', icon: 'el-icon-data-analysis', color: '#F56C6C', score: 60 },
        { id: 5, name: 'AI应用能力', icon: 'el-icon-cpu', color: '#909399', score: 60 },
        { id: 6, name: 'AI安全与伦理', icon: 'el-icon-warning', color: '#b37feb', score: 60 }
      ]
      this.topRankings = [
        { id: 1, userName: '张三', totalScore: 92 },
        { id: 2, userName: '李四', totalScore: 88 },
        { id: 3, userName: '王五', totalScore: 85 },
        { id: 4, userName: '赵六', totalScore: 82 },
        { id: 5, userName: '钱七', totalScore: 78 }
      ]
    },
    initRadarChart() {
      this.$nextTick(() => {
        if (!this.$refs.radarChart) {
          console.log('radarChart ref not found, retrying...')
          setTimeout(() => this.initRadarChart(), 100)
          return
        }

        if (this.radarChart) {
          this.radarChart.dispose()
        }

        this.radarChart = echarts.init(this.$refs.radarChart)

        let indicator = []
        let values = []

        const chartData = this.selectedAbility
          ? this.radarData.filter(item => item.name === this.selectedAbility.name || item.code === this.selectedAbility.code)
          : this.radarData
        const categoryData = this.selectedAbility ? [this.selectedAbility] : this.categories

        if (chartData && chartData.length > 0) {
          indicator = chartData.map(item => ({
            name: item.name,
            max: item.max || 100
          }))
          values = chartData.map(item => {
            const val = item.value
            if (val === null || val === undefined) return 0
            return typeof val === 'number' ? val : parseFloat(val) || 0
          })
        } else if (categoryData && categoryData.length > 0) {
          indicator = categoryData.map(cat => ({
            name: cat.name,
            max: 100
          }))
          values = categoryData.map(cat => cat.score || 0)
        }

        if (indicator.length === 0) {
          console.log('No radar data to display')
          return
        }

        console.log('Radar chart data:', { indicator, values })

      const selectedScore = values.length > 0 ? Math.round(values[0]) : this.getCategoryPercentage(this.selectedAbility || {})
      const selectedColor = this.selectedAbility?.color || '#409EFF'
      const option = this.selectedAbility ? {
        tooltip: {
          formatter: `${this.selectedAbility.name}<br/>当前得分：${selectedScore}`
        },
        series: [{
          type: 'gauge',
          min: 0,
          max: 100,
          radius: '86%',
          startAngle: 210,
          endAngle: -30,
          progress: {
            show: true,
            width: 14,
            itemStyle: {
              color: selectedColor
            }
          },
          axisLine: {
            lineStyle: {
              width: 14,
              color: [[1, '#edf2f7']]
            }
          },
          axisTick: { show: false },
          splitLine: {
            distance: -18,
            length: 8,
            lineStyle: {
              color: '#c0c4cc',
              width: 2
            }
          },
          axisLabel: {
            distance: -4,
            color: '#909399',
            fontSize: 10
          },
          pointer: {
            icon: 'roundRect',
            length: '56%',
            width: 7,
            itemStyle: {
              color: selectedColor
            }
          },
          anchor: {
            show: true,
            showAbove: true,
            size: 14,
            itemStyle: {
              color: selectedColor
            }
          },
          title: {
            offsetCenter: [0, '48%'],
            color: '#303133',
            fontSize: 13,
            fontWeight: 600
          },
          detail: {
            valueAnimation: true,
            formatter: '{value}',
            offsetCenter: [0, '24%'],
            color: selectedColor,
            fontSize: 34,
            fontWeight: 700
          },
          data: [{
            value: selectedScore,
            name: this.selectedAbility.name
          }]
        }]
      } : {
        tooltip: {
          trigger: 'item'
        },
        radar: {
          indicator: indicator,
          radius: '60%',
          axisName: {
            color: '#303133',
            fontSize: 10
          },
          splitArea: {
            areaStyle: {
              color: ['rgba(64, 158, 255, 0.1)', 'rgba(64, 158, 255, 0.05)']
            }
          }
        },
        series: [{
          type: 'radar',
          data: [{
            value: values,
            name: '能力值',
            symbol: 'circle',
            symbolSize: 6,
            lineStyle: {
              width: 2,
              color: '#409EFF'
            },
            areaStyle: {
              color: 'rgba(64, 158, 255, 0.3)'
            },
            itemStyle: {
              color: '#409EFF'
            }
          }]
        }]
      }

      this.radarChart.setOption(option)
      this.radarChart.on('click', (params) => {
        const name = params.name || params?.event?.target?.style?.text
        if (name) {
          this.selectAbilityByName(name)
        }
      })
      this.radarChart.getZr().on('click', (event) => {
        if (this.selectedAbility || !this.categories.length) return
        const rect = this.$refs.radarChart.getBoundingClientRect()
        const centerX = rect.width / 2
        const centerY = rect.height / 2
        const dx = event.offsetX - centerX
        const dy = event.offsetY - centerY
        const distance = Math.sqrt(dx * dx + dy * dy)
        if (distance < 24) return
        const angle = (Math.atan2(-dy, dx) * 180 / Math.PI + 360) % 360
        const count = this.categories.length
        const index = Math.round(((90 - angle + 360) % 360) / (360 / count)) % count
        this.selectAbility(this.categories[index])
      })
      })
    },
    handleResize() {
      if (this.radarChart) {
        this.radarChart.resize()
      }
    },
    standardizeAbility(item = {}) {
      const standards = {
        1: { name: '专业知识能力', icon: 'el-icon-reading', color: '#409EFF' },
        2: { name: '实践应用能力', icon: 'el-icon-s-platform', color: '#67C23A' },
        3: { name: '高阶创新能力', icon: 'el-icon-magic-stick', color: '#E6A23C' },
        4: { name: '算法建模能力', icon: 'el-icon-data-analysis', color: '#F56C6C' },
        5: { name: 'AI应用能力', icon: 'el-icon-cpu', color: '#909399' },
        6: { name: 'AI安全与伦理', icon: 'el-icon-warning', color: '#b37feb' }
      }
      const nameMap = {
        'AI基础认知': 1,
        '专业知识能力': 1,
        '工程实践能力': 2,
        '实践应用能力': 2,
        '创新应用能力': 3,
        '高阶创新能力': 3,
        '数据分析能力': 4,
        '综合素养能力': 4,
        '算法建模能力': 4,
        'AI应用能力': 5,
        '安全伦理意识': 6,
        'AI安全与伦理': 6
      }
      const codeMap = {
        professional_knowledge: 1,
        ai_basic: 1,
        practical_application: 2,
        engineering_practice: 2,
        advanced_innovation: 3,
        innovation_application: 3,
        comprehensive_quality: 4,
        data_analysis: 4,
        algorithm_modeling: 4,
        ai_application: 5,
        ai_ethics: 6,
        safety_ethics: 6
      }
      const id = Number(item.id || item.categoryId || nameMap[item.name] || codeMap[item.code])
      return standards[id] ? { ...item, ...standards[id], id: item.id || id } : item
    },
    getCategoryPercentage(category) {
      if (!category.score) return 0
      return Math.round(category.score)
    },
    getCategoryIcon(category = {}) {
      const text = `${category.name || ''}${category.code || ''}`
      if (text.includes('基础') || text.includes('认知')) return 'el-icon-cpu'
      if (text.includes('算法') || text.includes('建模')) return 'el-icon-s-operation'
      if (text.includes('创新') || text.includes('应用')) return 'el-icon-magic-stick'
      if (text.includes('数据') || text.includes('分析')) return 'el-icon-data-analysis'
      if (text.includes('工程') || text.includes('实践')) return 'el-icon-setting'
      if (text.includes('安全') || text.includes('伦理')) return 'el-icon-lock'
      if (category.icon && category.icon !== 'el-icon-s-tools') return category.icon
      return 'el-icon-reading'
    },
    getAbilityLevel(category) {
      const score = this.getCategoryPercentage(category)
      if (score >= 85) return '优秀'
      if (score >= 70) return '良好'
      if (score >= 60) return '合格'
      return '待提升'
    },
    selectAbility(category) {
      this.selectedAbility = category
      this.$nextTick(() => this.initRadarChart())
    },
    selectAbilityByName(name) {
      const category = this.categories.find(item => item.name === name)
      if (category) {
        this.selectAbility(category)
      }
    },
    clearSelectedAbility() {
      this.selectedAbility = null
      this.$nextTick(() => this.initRadarChart())
    },
    startGeneralTest() {
      const category = this.selectedAbility || this.categories[0]
      if (category) {
        this.goToTest(category)
        return
      }
      this.$router.push('/assessment')
    },
    getRankBadgeClass(index) {
      if (index === 0) return 'gold'
      if (index === 1) return 'silver'
      if (index === 2) return 'bronze'
      return 'normal'
    },
    goToTest(category) {
      this.$router.push({
        path: '/test',
        query: {
          categoryId: category.id,
          categoryName: category.name
        }
      })
    },
    handleAIToolClick(item) {
      if (item.route) {
        const authRequiredRoutes = ['/code', '/ai-tutor', '/ai-image', '/ai-doc', '/ai-translate', '/ai-code']
        if (authRequiredRoutes.includes(item.route)) {
          const token = localStorage.getItem('token')
          if (!token) {
            this.$message.warning('请先登录')
            this.$router.push('/login?redirect=' + item.route)
            return
          }
          this.$router.push(item.route)
        } else {
          this.$message.info('功能开发中，敬请期待')
        }
      }
    },
    async loadStats() {
      try {
        const res = await api.progress.getUserProgress()
        if (res && res.code === 200) {
          this.stats = {
            knowledgePoints: res.data?.completedPoints || 0,
            codeRuns: res.data?.codeRuns || 0,
            studyHours: Math.floor((res.data?.totalStudyTime || 0) / 60),
            quizScore: res.data?.avgScore || 0
          }
        } else {
          this.showDefaultStats()
        }
      } catch (error) {
        console.log('加载统计数据失败，使用默认数据')
        this.showDefaultStats()
      }
    },
    showDefaultStats() {
      this.stats = {
        knowledgePoints: 0,
        codeRuns: 0,
        studyHours: 0,
        quizScore: 0
      }
    },
    async loadCompetitions() {
      try {
        const res = await request.get('/competition/list', { params: { pageSize: 4 } })
        if (res.code === 200) {
          this.competitions = res.data.slice(0, 4)
        }
      } catch (error) {
        console.log('加载竞赛数据失败')
      }
    },
    goToCompetition(id) {
      if (id) {
        this.$router.push(`/competition/${id}`)
      } else {
        this.$router.push('/competition')
      }
    },
    formatDate(dateStr) {
      if (!dateStr) return '待定'
      const date = new Date(dateStr)
      return `${date.getFullYear()}年${date.getMonth() + 1}月`
    }
  }
}
</script>

<style scoped>
.dashboard {
  padding: 20px;
  background: #f5f7fa;
  min-height: calc(100vh - 60px);
}

.main-content {
  display: flex;
  gap: 20px;
}

.left-section {
  flex: 1;
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.right-section {
  width: 380px;
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.section-card,
.assessment-card,
.ranking-card {
  background: white;
  border-radius: 12px;
  overflow: hidden;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.05);
}

.card-header {
  padding: 16px 20px;
  border-bottom: 1px solid #ebeef5;
  font-size: 16px;
  font-weight: 600;
  color: #303133;
  display: flex;
  align-items: center;
  gap: 8px;
}

.card-header i {
  color: #409EFF;
}

.card-header .el-button {
  margin-left: auto;
}

.card-body {
  padding: 16px;
}

.login-prompt {
  text-align: center;
  padding: 40px 20px;
  color: #909399;
}

.login-prompt i {
  font-size: 48px;
  margin-bottom: 16px;
}

.login-prompt p {
  margin-bottom: 16px;
}

.assessment-content {
  display: grid;
  grid-template-columns: minmax(0, 1fr);
  gap: 16px;
  align-items: stretch;
}

.radar-panel {
  display: grid;
  grid-template-columns: minmax(0, 1fr) 150px;
  gap: 14px;
  align-items: start;
}

.score-strip {
  order: 2;
  display: grid;
  gap: 10px;
  padding: 12px;
  border: 1px solid #edf1f7;
  border-radius: 8px;
  background: #f8fbff;
}

.score-strip div {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 10px;
}

.score-strip strong {
  color: #409EFF;
  font-size: 18px;
}

.radar-container {
  display: flex;
  justify-content: center;
  min-width: 0;
}

.radar-chart {
  width: min(520px, 100%);
  height: 400px;
}

.score-overview {
  display: none;
  flex-direction: column;
  justify-content: center;
  align-items: center;
  gap: 14px;
  padding: 22px 18px;
  background: linear-gradient(180deg, #f8fbff 0%, #f5f7fa 100%);
  border: 1px solid #edf1f7;
  border-radius: 8px;
}

.score-item {
  text-align: center;
}

.score-circle {
  width: 80px;
  height: 80px;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  color: white;
  margin-bottom: 8px;
}

.score-value {
  font-size: 24px;
  font-weight: bold;
}

.score-label {
  font-size: 12px;
  color: #909399;
}

.rank-info {
  flex: 1;
  display: flex;
  gap: 24px;
}

.rank-item {
  text-align: center;
}

.rank-num {
  display: block;
  font-size: 20px;
  font-weight: 600;
  color: #409EFF;
}

.rank-text {
  font-size: 12px;
  color: #909399;
}

.category-scores {
  grid-column: 1 / -1;
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  gap: 10px 14px;
}

.category-item {
  display: flex;
  align-items: center;
  gap: 12px;
  min-width: 0;
}

.category-name {
  width: 140px;
  font-size: 13px;
  color: #606266;
  display: flex;
  align-items: center;
  gap: 6px;
}

.category-name i {
  font-size: 16px;
}

.category-item .el-progress {
  flex: 1;
}

.category-item {
  cursor: pointer;
  padding: 8px;
  border-radius: 8px;
  transition: background 0.3s;
}

.category-item:hover,
.category-item.active {
  background: #f5f7fa;
}

.ability-detail {
  grid-column: 1 / -1;
  padding: 18px;
  border: 1px solid #dbeafe;
  border-radius: 8px;
  background: #f8fbff;
}

.ability-detail-header {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  gap: 12px;
}

.ability-title {
  font-size: 15px;
  font-weight: 600;
  color: #303133;
}

.ability-code {
  margin-top: 2px;
  font-size: 12px;
  color: #909399;
}

.ability-desc {
  margin: 10px 0;
  color: #606266;
  line-height: 1.6;
}

.ability-metrics {
  display: grid;
  grid-template-columns: repeat(3, minmax(0, 1fr));
  gap: 12px;
  margin: 12px 0;
}

.ability-metrics div {
  padding: 8px;
  border-radius: 6px;
  background: white;
}

.ability-metrics span {
  display: block;
  font-size: 12px;
  color: #909399;
  margin-bottom: 4px;
}

.ability-metrics strong {
  font-size: 18px;
  color: #303133;
}

.test-entry {
  text-align: center;
  padding-top: 12px;
  border-top: 1px solid #ebeef5;
  margin-top: 12px;
}

.ranking-list {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.ranking-item {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 8px 12px;
  border-radius: 8px;
  transition: background 0.3s;
}

.ranking-item:hover {
  background: #f5f7fa;
}

.rank-badge {
  width: 28px;
  height: 28px;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 14px;
  font-weight: bold;
}

.rank-badge.gold { background: linear-gradient(135deg, #FFD700, #FFA500); }
.rank-badge.silver { background: linear-gradient(135deg, #C0C0C0, #A0A0A0); }
.rank-badge.bronze { background: linear-gradient(135deg, #CD7F32, #8B4513); }
.rank-badge.normal { background: #f4f4f5; color: #909399; font-size: 12px; }

.user-info {
  flex: 1;
}

.user-name {
  font-size: 14px;
  color: #303133;
}

.user-score {
  font-size: 16px;
  font-weight: 600;
  color: #409EFF;
}

.competition-body {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: 12px;
}

.competition-item {
  padding: 12px;
  background: #f5f7fa;
  border-radius: 8px;
}

.competition-badge {
  display: inline-block;
  padding: 2px 8px;
  border-radius: 4px;
  font-size: 12px;
  margin-bottom: 8px;
}

.competition-badge.national {
  background: #fef0f0;
  color: #f56c6c;
}

.competition-badge.provincial {
  background: #ecf5ff;
  color: #409eff;
}

.competition-name {
  font-size: 13px;
  font-weight: 500;
  color: #303133;
  line-height: 1.4;
}

.competition-time {
  font-size: 12px;
  color: #909399;
  margin-top: 6px;
  display: flex;
  align-items: center;
  gap: 4px;
}

.ai-tools {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: 12px;
}

.ai-tool-item {
  padding: 14px;
  border-radius: 10px;
  background: #f5f7fa;
  cursor: pointer;
  transition: transform 0.3s, box-shadow 0.3s;
}

.ai-tool-item:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}

.ai-tool-icon {
  width: 40px;
  height: 40px;
  border-radius: 10px;
  display: flex;
  align-items: center;
  justify-content: center;
  color: white;
  font-size: 18px;
  margin-bottom: 10px;
}

.ai-tool-name {
  font-size: 14px;
  font-weight: 500;
  color: #303133;
}

.ai-tool-desc {
  font-size: 12px;
  color: #909399;
  margin-top: 4px;
}

.stats-body {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: 16px;
  text-align: center;
}

.stat-item {
  padding: 16px;
  background: #f5f7fa;
  border-radius: 8px;
}

.stat-value {
  font-size: 28px;
  font-weight: 600;
  color: #409EFF;
}

.stat-label {
  font-size: 12px;
  color: #909399;
  margin-top: 4px;
}

@media (max-width: 1200px) {
  .main-content {
    flex-direction: column;
  }
  
  .right-section {
    width: 100%;
  }
  
  .competition-body {
    grid-template-columns: 1fr;
  }

  .assessment-content {
    grid-template-columns: 1fr;
  }

  .radar-panel {
    grid-template-columns: 1fr;
  }

  .score-strip {
    order: -1;
    grid-template-columns: repeat(3, minmax(0, 1fr));
  }

  .radar-chart {
    height: 340px;
  }
}

@media (max-width: 768px) {
  .ai-tools {
    grid-template-columns: 1fr;
  }

  .category-scores {
    grid-template-columns: 1fr;
  }

  .category-name {
    width: 128px;
  }

  .score-strip {
    grid-template-columns: 1fr;
  }
  
  .score-overview {
    flex-direction: column;
  }

  .radar-chart {
    height: 300px;
  }
  
  .rank-info {
    width: 100%;
    justify-content: space-around;
  }

  .ability-metrics {
    grid-template-columns: 1fr;
  }
}
</style>





