<template>
  <div class="algorithm-page cluster-page" v-loading="loading">
    <section class="hero-card cluster-hero">
      <div class="hero-copy">
        <p class="eyebrow">K-MEANS CLUSTERING</p>
        <h1>能力聚类</h1>
        <p>读取首页同一套六维能力分数，把学生画像映射到不同学习类型，用于解释“学生现在更像哪一类学习者”。</p>
      </div>
      <div class="hero-score" @click="openCluster(currentCluster)">
        <span>当前类型</span>
        <strong>{{ currentCluster.name }}</strong>
        <small>点击查看聚类依据</small>
      </div>
    </section>

    <section class="glass-panel profile-panel">
      <div class="panel-head">
        <div>
          <h2>六维能力画像</h2>
          <p>分数与首页能力雷达图保持一致，测试后会同步变化。</p>
        </div>
        <el-button type="primary" size="small" icon="el-icon-edit-outline" @click="$router.push('/assessment')">去能力评测</el-button>
      </div>
      <div class="ability-grid">
        <button
          v-for="item in abilityProfile"
          :key="item.id"
          class="ability-chip"
          type="button"
          @click="focusAbility(item)"
        >
          <span class="chip-icon" :style="{ color: item.color, background: hexToRgba(item.color, 0.12) }">
            <i :class="item.icon"></i>
          </span>
          <span class="chip-main">
            <b>{{ item.name }}</b>
            <em>{{ item.description }}</em>
          </span>
          <span class="chip-score" :style="{ color: item.color }">{{ item.score }}</span>
          <span class="chip-track"><i :style="{ width: item.score + '%', background: item.color }"></i></span>
        </button>
      </div>
    </section>

    <div class="cluster-layout">
      <section class="glass-panel">
        <div class="panel-head">
          <div>
            <h2>学生类型聚类</h2>
            <p>点击任一聚类卡片，可以查看当前画像到该中心的距离和适配建议。</p>
          </div>
          <el-tag type="success">欧氏距离</el-tag>
        </div>
        <div class="cluster-map">
          <button
            v-for="cluster in scoredClusters"
            :key="cluster.id"
            type="button"
            class="cluster-node"
            :class="{ active: cluster.id === currentCluster.id }"
            @click="openCluster(cluster)"
          >
            <span class="node-icon" :style="{ background: cluster.color }"><i :class="cluster.icon"></i></span>
            <span class="node-copy">
              <b>{{ cluster.name }}</b>
              <em>{{ cluster.desc }}</em>
            </span>
            <span class="node-data">
              <strong>{{ cluster.distance }}</strong>
              <small>距离</small>
            </span>
          </button>
        </div>
      </section>

      <aside class="glass-panel algorithm-side">
        <h2>算法怎么用在项目里</h2>
        <div class="formula-box">d(x,c)=√Σ(xᵢ-cᵢ)²</div>
        <div class="mini-steps">
          <div v-for="(step, index) in steps" :key="step">
            <span>{{ index + 1 }}</span>
            <p>{{ step }}</p>
          </div>
        </div>
        <el-button class="wide-btn" type="primary" @click="$router.push('/recommendation')">查看个性化推荐</el-button>
      </aside>
    </div>

    <el-dialog :visible.sync="clusterDialogVisible" width="640px" :append-to-body="true" custom-class="algorithm-dialog">
      <template slot="title">
        <span>{{ selectedCluster.name }}</span>
      </template>
      <div v-if="selectedCluster.id" class="dialog-body">
        <p class="dialog-desc">{{ selectedCluster.detail }}</p>
        <div class="center-bars">
          <div v-for="(score, index) in selectedCluster.centroid" :key="index" class="center-row">
            <span>{{ abilityProfile[index] && abilityProfile[index].name }}</span>
            <div><i :style="{ width: score + '%', background: abilityProfile[index] && abilityProfile[index].color }"></i></div>
            <b>{{ score }}</b>
          </div>
        </div>
        <div class="dialog-actions">
          <el-button type="primary" @click="$router.push('/test')">进入专项测试</el-button>
          <el-button @click="$router.push('/recommendation')">查看推荐资源</el-button>
        </div>
      </div>
    </el-dialog>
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
  name: 'AbilityCluster',
  data() {
    return {
      loading: false,
      abilityProfile: defaultAbilities,
      selectedCluster: {},
      clusterDialogVisible: false,
      clusters: [
        { id: 1, name: '均衡发展型', color: '#409EFF', icon: 'el-icon-s-grid', centroid: [62, 62, 62, 62, 62, 62], desc: '六维能力比较平衡，适合推进综合项目。', detail: '这一类学生各能力之间差距不大，推荐进入跨章节综合任务，通过项目把知识、实践和表达串起来。' },
        { id: 2, name: '实践补强型', color: '#67C23A', icon: 'el-icon-s-tools', centroid: [66, 48, 58, 60, 54, 62], desc: '理论基础尚可，工程实践和工具使用偏弱。', detail: '这一类学生需要更多上手机会，例如 Python 实验、API 调用、模型部署和课程小项目。' },
        { id: 3, name: '算法提升型', color: '#E6A23C', icon: 'el-icon-set-up', centroid: [58, 56, 54, 60, 52, 62], desc: '需要补齐算法建模、数据处理和推理理解。', detail: '这一类学生适合先补聚类、分类、推荐等算法思想，再通过可解释实验巩固。' },
        { id: 4, name: '创新表达型', color: '#8b5cf6', icon: 'el-icon-s-promotion', centroid: [68, 58, 76, 70, 64, 72], desc: '创新和表达能力较突出，适合论文与作品展示。', detail: '这一类学生可以把课程学习转化为论文、竞赛作品或展示型成果，继续强化研究表达。' }
      ],
      steps: ['读取六维分数', '构造学生能力向量', '计算聚类中心距离', '输出学习类型和建议']
    }
  },
  computed: {
    vector() {
      return this.abilityProfile.map(item => Number(item.score || 60))
    },
    scoredClusters() {
      return this.clusters.map(cluster => ({
        ...cluster,
        distance: this.distance(cluster.centroid).toFixed(2)
      })).sort((a, b) => Number(a.distance) - Number(b.distance))
    },
    currentCluster() {
      return this.scoredClusters[0] || this.clusters[0]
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
      } catch (error) {
        this.abilityProfile = defaultAbilities
      } finally {
        this.loading = false
      }
    },
    distance(centroid) {
      const sum = centroid.reduce((total, value, index) => total + Math.pow(this.vector[index] - value, 2), 0)
      return Math.sqrt(sum)
    },
    openCluster(cluster) {
      this.selectedCluster = cluster
      this.clusterDialogVisible = true
    },
    focusAbility(item) {
      this.$alert(`当前「${item.name}」得分为 ${item.score} 分。${item.description}。你可以进入能力评测或个性化推荐查看下一步学习建议。`, item.name, {
        confirmButtonText: '去专项测试',
        callback: action => {
          if (action === 'confirm') {
            this.$router.push({ path: '/test', query: { categoryId: item.id, categoryName: item.name } })
          }
        }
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
.cluster-hero { background: linear-gradient(135deg, #3b82f6, #7064e9 52%, #21b07a); color: #fff; }
.eyebrow { margin: 0 0 10px; letter-spacing: 3px; font-weight: 800; opacity: .78; }
h1 { margin: 0 0 12px; font-size: 40px; }
.hero-copy p { max-width: 780px; margin: 0; font-size: 17px; line-height: 1.8; opacity: .94; }
.hero-score { width: 190px; height: 150px; border-radius: 22px; background: rgba(255,255,255,.18); border: 1px solid rgba(255,255,255,.32); display: flex; flex-direction: column; justify-content: center; align-items: center; cursor: pointer; transition: .2s; }
.hero-score:hover { transform: translateY(-4px); background: rgba(255,255,255,.24); }
.hero-score span, .hero-score small { opacity: .86; }
.hero-score strong { margin: 12px 0 8px; font-size: 25px; }
.glass-panel { margin-top: 22px; border: 1px solid #e4edf8; background: rgba(255,255,255,.96); border-radius: 16px; padding: 24px; box-shadow: 0 14px 34px rgba(17, 36, 72, .07); }
.panel-head { display: flex; justify-content: space-between; align-items: center; gap: 16px; margin-bottom: 18px; }
.panel-head h2, .algorithm-side h2 { margin: 0 0 8px; font-size: 23px; }
.panel-head p { margin: 0; color: #78879b; }
.ability-grid { display: grid; grid-template-columns: repeat(3, minmax(0, 1fr)); gap: 14px; }
.ability-chip { border: 1px solid #e4edf8; background: #fbfdff; border-radius: 14px; padding: 16px; display: grid; grid-template-columns: 42px 1fr auto; grid-template-rows: auto 8px; gap: 10px 12px; align-items: center; text-align: left; cursor: pointer; transition: .18s; }
.ability-chip:hover { transform: translateY(-3px); box-shadow: 0 12px 28px rgba(64, 105, 180, .12); border-color: #b8d9ff; }
.chip-icon { width: 42px; height: 42px; border-radius: 12px; display: flex; align-items: center; justify-content: center; font-size: 21px; }
.chip-main b { display: block; font-size: 16px; }
.chip-main em { display: block; margin-top: 4px; color: #8793a6; font-style: normal; font-size: 12px; }
.chip-score { font-size: 24px; font-weight: 800; }
.chip-track { grid-column: 1 / -1; height: 8px; border-radius: 99px; background: #eef3f9; overflow: hidden; }
.chip-track i { display: block; height: 100%; border-radius: inherit; }
.cluster-layout { display: grid; grid-template-columns: minmax(0, 1fr) 360px; gap: 22px; }
.cluster-map { display: grid; grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 16px; }
.cluster-node { border: 1px solid #e4edf8; background: #fff; border-radius: 16px; padding: 18px; display: grid; grid-template-columns: 54px 1fr 72px; gap: 14px; align-items: center; text-align: left; cursor: pointer; transition: .2s; }
.cluster-node:hover, .cluster-node.active { transform: translateY(-3px); border-color: #409EFF; box-shadow: 0 14px 30px rgba(64,158,255,.16); }
.node-icon { width: 54px; height: 54px; border-radius: 16px; color: #fff; display: flex; align-items: center; justify-content: center; font-size: 24px; }
.node-copy b { display: block; font-size: 18px; margin-bottom: 6px; }
.node-copy em { color: #6b7890; font-style: normal; line-height: 1.6; }
.node-data { text-align: center; color: #8290a3; }
.node-data strong { display: block; color: #17233d; font-size: 22px; }
.formula-box { padding: 18px; border-radius: 14px; background: #f1f6ff; color: #3167d8; font-weight: 900; text-align: center; margin: 16px 0; }
.mini-steps div { display: flex; gap: 12px; margin: 14px 0; align-items: flex-start; }
.mini-steps span { width: 28px; height: 28px; border-radius: 50%; background: #409EFF; color: #fff; display: flex; align-items: center; justify-content: center; font-weight: 800; flex: 0 0 auto; }
.mini-steps p { margin: 3px 0 0; color: #607086; }
.wide-btn { width: 100%; margin-top: 12px; }
.dialog-desc { color: #53657d; line-height: 1.8; margin-top: 0; }
.center-row { display: grid; grid-template-columns: 110px 1fr 42px; gap: 12px; align-items: center; margin: 12px 0; }
.center-row div { height: 10px; border-radius: 99px; background: #edf2f8; overflow: hidden; }
.center-row i { display: block; height: 100%; border-radius: inherit; }
.dialog-actions { margin-top: 18px; text-align: right; }
@media (max-width: 1180px) { .ability-grid, .cluster-map, .cluster-layout { grid-template-columns: 1fr; } .hero-card, .panel-head { flex-direction: column; align-items: flex-start; } }
</style>



