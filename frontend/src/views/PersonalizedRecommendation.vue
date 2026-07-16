<template>
  <div class="algorithm-page recommend-page" v-loading="loading">
    <section class="hero-card recommend-hero">
      <div class="hero-copy">
        <p class="eyebrow">RECOMMENDATION ALGORITHM</p>
        <h1>个性化算法推荐</h1>
        <p>根据真实六维能力分数、知识点标签、资源难度和学习进度，计算每个学习资源的推荐分。</p>
      </div>
      <div class="hero-actions">
        <el-button type="primary" icon="el-icon-refresh" @click="loadAbilityScores">同步最新分数</el-button>
        <el-button icon="el-icon-pie-chart" @click="$router.push('/ability-cluster')">查看能力聚类</el-button>
      </div>
    </section>

    <section class="glass-panel formula-panel">
      <div class="formula-copy">
        <span class="formula-icon"><i class="el-icon-data-analysis"></i></span>
        <div>
          <h2>推荐评分公式</h2>
          <p>能力越薄弱、知识点越匹配、难度越合适，资源越靠前。</p>
        </div>
      </div>
      <div class="formula-box">Score = 0.45×能力缺口 + 0.30×标签匹配 + 0.15×难度适配 + 0.10×进度权重</div>
    </section>

    <div class="recommend-layout">
      <aside class="glass-panel learner-card">
        <h2>当前画像</h2>
        <div class="weak-focus">
          <span>优先补强维度</span>
          <strong>{{ weakestAbility.name }}</strong>
          <p>{{ weakestAbility.description }}</p>
        </div>
        <button
          v-for="item in abilityProfile"
          :key="item.id"
          type="button"
          class="ability-mini"
          :class="{ active: activeAbilityId === item.id }"
          @click="activeAbilityId = item.id"
        >
          <span><i :class="item.icon" :style="{ color: item.color }"></i>{{ item.name }}</span>
          <b :style="{ color: item.color }">{{ item.score }}</b>
        </button>
      </aside>

      <main class="glass-panel resource-panel">
        <div class="panel-head">
          <div>
            <h2>推荐学习资源</h2>
            <p>点击卡片进入学习，点击“推荐依据”查看算法解释。</p>
          </div>
          <el-radio-group v-model="activeType" size="small">
            <el-radio-button label="全部"></el-radio-button>
            <el-radio-button label="PPT"></el-radio-button>
            <el-radio-button label="视频"></el-radio-button>
            <el-radio-button label="测验"></el-radio-button>
          </el-radio-group>
        </div>

        <div class="resource-list">
          <article
            v-for="item in filteredRecommendations"
            :key="item.id"
            class="resource-card"
            @click="goResource(item)"
          >
            <div class="score-ribbon" :style="{ background: item.color }">
              <strong>{{ item.score }}</strong>
              <span>推荐分</span>
            </div>
            <div class="resource-icon" :style="{ color: item.color, background: hexToRgba(item.color, 0.12) }">
              <i :class="item.icon"></i>
            </div>
            <div class="resource-main">
              <div class="resource-title-row">
                <el-tag size="mini" :type="item.tagType">{{ item.type }}</el-tag>
                <span>{{ abilityName(item.abilityId) }}</span>
              </div>
              <h3>{{ item.title }}</h3>
              <p>{{ item.desc }}</p>
              <div class="resource-tags">
                <span v-for="tag in item.tags" :key="tag">{{ tag }}</span>
              </div>
              <div class="resource-buttons" @click.stop>
                <el-button type="primary" size="small" @click="goResource(item)">开始学习</el-button>
                <el-button size="small" @click="explain(item)">推荐依据</el-button>
              </div>
            </div>
          </article>
        </div>
      </main>
    </div>
  </div>
</template>

<script>
import api from '@/api'

const defaultAbilities = [
  { id: 1, name: '专业知识能力', description: 'AI基础理论、算法原理', icon: 'el-icon-reading', color: '#409EFF', score: 60 },
  { id: 2, name: '实践应用能力', description: '解决实际问题能力', icon: 'el-icon-s-platform', color: '#67C23A', score: 60 },
  { id: 3, name: '高阶创新能力', description: '创新思维与复杂问题', icon: 'el-icon-magic-stick', color: '#E6A23C', score: 60 },
  { id: 4, name: '算法建模能力', description: '问题抽象与模型评价', icon: 'el-icon-data-analysis', color: '#F56C6C', score: 60 },
  { id: 5, name: 'AI应用能力', description: 'AI工具解决实际问题', icon: 'el-icon-cpu', color: '#909399', score: 60 },
  { id: 6, name: 'AI安全与伦理', description: 'AI安全风险与伦理', icon: 'el-icon-warning', color: '#b37feb', score: 60 }
]

export default {
  name: 'PersonalizedRecommendation',
  data() {
    return {
      loading: false,
      activeType: '全部',
      activeAbilityId: 0,
      abilityProfile: defaultAbilities,
      resources: [
        { id: 1, title: 'AI基础知识复盘：数据、模型与算力', type: 'PPT', abilityId: 1, difficulty: 58, progressWeight: 76, tags: ['基础概念', '课程PPT', '知识体系'], icon: 'el-icon-document', color: '#409EFF', tagType: '', route: '/resources', desc: '适合补齐人工智能导论课程的核心概念框架。' },
        { id: 2, title: 'Python 小实验：数据清洗与特征工程', type: '视频', abilityId: 2, difficulty: 56, progressWeight: 90, tags: ['实验任务', '数据清洗', '特征工程'], icon: 'el-icon-video-play', color: '#67C23A', tagType: 'success', route: '/ability/2', desc: '通过可操作任务提升实践应用能力。' },
        { id: 3, title: '课程论文选题与创新表达案例', type: '案例', abilityId: 3, difficulty: 66, progressWeight: 72, tags: ['论文展示', '创新选题', '成果表达'], icon: 'el-icon-medal', color: '#E6A23C', tagType: 'warning', route: '/showcase', desc: '把课程问题转化为论文或作品展示的参考案例。' },
        { id: 4, title: '算法建模流程与模型评价清单', type: 'PPT', abilityId: 4, difficulty: 54, progressWeight: 68, tags: ['问题建模', '算法选择', '模型评价'], icon: 'el-icon-data-analysis', color: '#F56C6C', tagType: 'danger', route: '/resources', desc: '用于训练从问题抽象、特征工程到模型评价的完整算法建模流程。' },
        { id: 5, title: '生成式 AI 工具综合应用训练', type: '测验', abilityId: 5, difficulty: 60, progressWeight: 84, tags: ['AI工具', '应用场景', '在线测验'], icon: 'el-icon-cpu', color: '#909399', tagType: 'info', route: '/quizzes', desc: '围绕 AI 应用能力进行工具选择、提示词和结果判断训练。' },
        { id: 6, title: 'AI伦理与安全案例辨析', type: '测验', abilityId: 6, difficulty: 52, progressWeight: 80, tags: ['隐私保护', '算法偏见', '伦理风险'], icon: 'el-icon-warning-outline', color: '#b37feb', tagType: '', route: '/quizzes', desc: '通过案例题辨析人工智能应用的边界与风险。' }
      ]
    }
  },
  computed: {
    weakestAbility() {
      return this.abilityProfile.reduce((weakest, item) => item.score < weakest.score ? item : weakest, this.abilityProfile[0])
    },
    scoredResources() {
      return this.resources.map(resource => {
        const ability = this.abilityProfile.find(item => item.id === resource.abilityId) || defaultAbilities[0]
        const gapScore = 100 - Number(ability.score || 60)
        const tagScore = Math.min(100, resource.tags.length * 22)
        const difficultyScore = Math.max(0, 100 - Math.abs(resource.difficulty - Number(ability.score || 60)))
        const score = gapScore * 0.45 + tagScore * 0.30 + difficultyScore * 0.15 + resource.progressWeight * 0.10
        return { ...resource, score: Math.round(score), abilityScore: ability.score }
      }).sort((a, b) => b.score - a.score)
    },
    filteredRecommendations() {
      return this.scoredResources.filter(item => {
        const typeMatched = this.activeType === '全部' || item.type === this.activeType
        const abilityMatched = !this.activeAbilityId || item.abilityId === this.activeAbilityId
        return typeMatched && abilityMatched
      })
    }
  },
  created() {
    this.loadAbilityScores()
  },
  methods: {
    async loadAbilityScores() {
      this.loading = true
      try {
        const res = await api.assessment.getOverview()
        const categories = res?.data?.assessment?.categories || []
        this.abilityProfile = defaultAbilities.map(base => {
          const real = categories.find(item => item.id === base.id || item.name === base.name)
          return { ...real, ...base, score: Math.round(Number(real?.score ?? base.score)) }
        })
        this.activeAbilityId = this.weakestAbility.id
      } catch (error) {
        this.abilityProfile = defaultAbilities
        this.activeAbilityId = this.weakestAbility.id
      } finally {
        this.loading = false
      }
    },
    abilityName(id) {
      return this.abilityProfile.find(item => item.id === id)?.name || '能力维度'
    },
    goResource(item) {
      this.$router.push(item.route)
    },
    explain(item) {
      const ability = this.abilityProfile.find(profile => profile.id === item.abilityId)
      this.$alert(`当前「${ability.name}」为 ${ability.score} 分，该资源与 ${item.tags.join('、')} 相关。推荐分由能力缺口、标签匹配、难度适配和进度权重共同计算。`, '推荐依据', {
        confirmButtonText: '知道了'
      })
    },
    hexToRgba(hex, alpha) {
      const normalized = hex.replace('#', '')
      if (normalized.length !== 6) return `rgba(64, 158, 255, ${alpha})`
      const bigint = parseInt(normalized, 16)
      const r = (bigint >> 16) & 255
      const g = (bigint >> 8) & 255
      const b = bigint & 255
      return `rgba(${r}, ${g}, ${b}, ${alpha})`
    }
  }
}
</script>

<style scoped>
.algorithm-page { padding: 24px; color: #17233d; }
.hero-card { border-radius: 18px; padding: 34px 38px; display: flex; justify-content: space-between; align-items: center; gap: 24px; box-shadow: 0 18px 45px rgba(68, 93, 170, .18); }
.recommend-hero { background: linear-gradient(135deg, #4f7cff, #8957e5 48%, #f97316); color: #fff; }
.eyebrow { margin: 0 0 10px; letter-spacing: 3px; font-weight: 800; opacity: .78; }
h1 { margin: 0 0 12px; font-size: 40px; }
.hero-copy p { max-width: 780px; margin: 0; font-size: 17px; line-height: 1.8; opacity: .94; }
.hero-actions { display: flex; gap: 10px; flex-wrap: wrap; justify-content: flex-end; }
.glass-panel { margin-top: 22px; border: 1px solid #e4edf8; background: rgba(255,255,255,.96); border-radius: 16px; padding: 24px; box-shadow: 0 14px 34px rgba(17, 36, 72, .07); }
.formula-panel { display: grid; grid-template-columns: 320px 1fr; gap: 24px; align-items: center; }
.formula-copy { display: flex; gap: 14px; align-items: center; }
.formula-icon { width: 48px; height: 48px; border-radius: 14px; background: #eef5ff; color: #409EFF; display: flex; align-items: center; justify-content: center; font-size: 24px; }
h2 { margin: 0 0 8px; font-size: 23px; }
.formula-copy p, .panel-head p { margin: 0; color: #78879b; }
.formula-box { padding: 18px; border-radius: 14px; background: #f7f9ff; font-weight: 900; color: #3159c9; text-align: center; }
.recommend-layout { display: grid; grid-template-columns: 330px minmax(0, 1fr); gap: 22px; }
.weak-focus { padding: 20px; border-radius: 16px; background: linear-gradient(135deg, #fff7ed, #f4f0ff); border: 1px solid #f2ddff; margin-bottom: 16px; }
.weak-focus span { color: #8b5cf6; font-weight: 800; }
.weak-focus strong { display: block; margin: 10px 0; font-size: 25px; }
.weak-focus p { margin: 0; color: #6b7890; line-height: 1.7; }
.ability-mini { width: 100%; border: 1px solid #e4edf8; border-radius: 12px; background: #fff; padding: 13px 14px; margin-top: 10px; display: flex; justify-content: space-between; align-items: center; cursor: pointer; transition: .18s; }
.ability-mini:hover, .ability-mini.active { border-color: #409EFF; background: #f3f8ff; transform: translateX(3px); }
.ability-mini span { display: flex; align-items: center; gap: 8px; font-weight: 700; }
.ability-mini b { font-size: 18px; }
.panel-head { display: flex; align-items: center; justify-content: space-between; gap: 16px; margin-bottom: 18px; }
.resource-list { display: grid; grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 16px; }
.resource-card { position: relative; border: 1px solid #e4edf8; border-radius: 16px; background: #fbfdff; padding: 20px; display: grid; grid-template-columns: 58px 1fr; gap: 16px; cursor: pointer; overflow: hidden; transition: .2s; }
.resource-card:hover { transform: translateY(-4px); box-shadow: 0 16px 34px rgba(64,105,180,.14); border-color: #b8d9ff; }
.score-ribbon { position: absolute; right: 0; top: 0; color: #fff; padding: 8px 14px; border-bottom-left-radius: 14px; display: flex; gap: 6px; align-items: baseline; }
.score-ribbon strong { font-size: 22px; }
.score-ribbon span { font-size: 12px; }
.resource-icon { width: 58px; height: 58px; border-radius: 16px; display: flex; align-items: center; justify-content: center; font-size: 25px; }
.resource-title-row { display: flex; gap: 10px; align-items: center; color: #718096; font-size: 13px; padding-right: 76px; }
.resource-main h3 { margin: 12px 0 8px; font-size: 20px; }
.resource-main p { margin: 0; color: #607086; line-height: 1.7; }
.resource-tags { display: flex; flex-wrap: wrap; gap: 8px; margin: 14px 0; }
.resource-tags span { padding: 5px 10px; border-radius: 999px; background: #eef5ff; color: #3159c9; font-size: 12px; font-weight: 700; }
.resource-buttons { display: flex; gap: 10px; }
@media (max-width: 1180px) { .formula-panel, .recommend-layout, .resource-list { grid-template-columns: 1fr; } .hero-card, .panel-head { flex-direction: column; align-items: flex-start; } }
</style>




