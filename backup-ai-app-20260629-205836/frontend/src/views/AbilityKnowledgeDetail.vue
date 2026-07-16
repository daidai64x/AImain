<template>
  <div class="ability-knowledge-page">
    <div class="detail-hero" :class="current.module">
      <div class="hero-inner">
        <el-button class="back-btn" icon="el-icon-arrow-left" @click="goBack">{{ backLabel }}</el-button>
        <div class="crumbs">
          <span>{{ abilityMeta.course }}</span>
          <i class="el-icon-arrow-right"></i>
          <span>{{ abilityMeta.title }}</span>
          <i class="el-icon-arrow-right"></i>
          <span>{{ current.title }}</span>
        </div>
      </div>
    </div>

    <div class="detail-wrap">
      <main class="detail-main">
        <section class="title-card">
          <span class="type-pill" :class="current.module">
            <i :class="current.icon"></i>
            {{ current.type }}
          </span>
          <h1>{{ current.title }}</h1>
          <p>{{ current.subtitle }}</p>
        </section>

        <section class="content-card">
          <div class="section-title">
            <i class="el-icon-reading"></i>
            <h3>内容介绍</h3>
          </div>
          <div class="article-body">
            <h2>{{ current.question }}</h2>
            <p>{{ current.intro }}</p>
            <h3>{{ current.compareTitle }}</h3>
            <div class="compare-table">
              <div v-for="item in current.compare" :key="item.label">
                <strong><i class="el-icon-check"></i>{{ item.label }}</strong>
                <span>{{ item.value }}</span>
              </div>
            </div>
            <h3>学习重点</h3>
            <ul class="study-list">
              <li v-for="point in current.points" :key="point">{{ point }}</li>
            </ul>
          </div>
        </section>

        <section class="content-card">
          <div class="section-title">
            <i class="el-icon-link"></i>
            <h3>{{ current.resourceSectionTitle }}</h3>
          </div>
          <div class="resource-list">
            <button v-for="resource in current.resources" :key="resource.title" class="resource-card" @click="openResource(resource)">
              <i :class="resource.icon"></i>
              <div>
                <strong>{{ resource.title }}</strong>
                <p>{{ resource.desc }}</p>
              </div>
              <i class="el-icon-arrow-right"></i>
            </button>
          </div>
        </section>
      </main>

      <aside class="detail-side">
        <section class="side-card">
          <div class="section-title">
            <i class="el-icon-info"></i>
            <h3>学习信息</h3>
          </div>
          <div class="info-row">
            <span>难度等级</span>
            <el-tag size="small" type="success">{{ current.level }}</el-tag>
          </div>
          <div class="info-row">
            <span>资源类型</span>
            <el-tag size="small">{{ current.type }}</el-tag>
          </div>
          <div class="info-row">
            <span>预计时长</span>
            <strong>{{ current.minutes }} 分钟</strong>
          </div>
          <div class="info-row">
            <span>学习状态</span>
            <el-tag size="small" :type="learned ? 'success' : 'info'">{{ learned ? '已学习' : '未学习' }}</el-tag>
          </div>
        </section>

        <section class="side-card action-card">
          <el-button type="primary" :icon="learned ? 'el-icon-check' : 'el-icon-edit'" @click="markLearned">
            {{ learned ? '已标记完成' : '标记为已学' }}
          </el-button>
          <el-button icon="el-icon-chat-dot-round" @click="openAiDialog">AI助教答疑</el-button>
          <el-button type="success" icon="el-icon-upload2" @click="openSubmitDialog">贡献资源</el-button>
        </section>

        <section class="side-card">
          <div class="section-title">
            <i class="el-icon-connection"></i>
            <h3>{{ relatedTitle }}</h3>
          </div>
          <button v-for="item in relatedNodes" :key="item.key" class="related-item" @click="goToNode(item.key)">
            <i :class="item.icon"></i>
            <span>{{ item.title }}</span>
          </button>
        </section>
      </aside>
    </div>

    <el-dialog title="AI助教答疑" :visible.sync="aiDialogVisible" width="560px">
      <div class="ai-dialog">
        <div class="ai-question">
          <i class="el-icon-chat-dot-round"></i>
          <div>
            <strong>{{ current.title }} 可以怎么学？</strong>
            <p>{{ aiAnswer }}</p>
          </div>
        </div>
        <el-input v-model="aiQuestion" type="textarea" :rows="4" placeholder="输入你想问的问题，例如：这个知识点和机器学习有什么关系？" />
      </div>
      <span slot="footer">
        <el-button @click="aiDialogVisible = false">关闭</el-button>
        <el-button type="primary" @click="askAi">发送问题</el-button>
      </span>
    </el-dialog>

    <el-dialog title="贡献学习资源" :visible.sync="submitDialogVisible" width="620px">
      <el-form :model="submissionForm" label-width="86px">
        <el-form-item label="资源标题">
          <el-input v-model="submissionForm.title" placeholder="例如：半结构化数据案例讲义" />
        </el-form-item>
        <el-form-item label="资源链接">
          <el-input v-model="submissionForm.url" placeholder="粘贴 PPT、文档、视频或网页链接" />
        </el-form-item>
        <el-form-item label="资源说明">
          <el-input v-model="submissionForm.desc" type="textarea" :rows="4" placeholder="说明这个资源适合用来学习什么内容" />
        </el-form-item>
      </el-form>
      <span slot="footer">
        <el-button @click="submitDialogVisible = false">取消</el-button>
        <el-button type="success" @click="submitResource">提交</el-button>
      </span>
    </el-dialog>
  </div>
</template>

<script>
const NODE_DATA = {
  'structured-data': ['结构化数据', '数据表、字段、主键、关系模型与 SQL 查询。'],
  'unstructured-data': ['非结构化数据', '文本、图像、音频、视频等没有固定表结构的数据。'],
  'semi-structured-data': ['半结构化数据', 'JSON、XML、日志等带有弱结构的数据组织形式。'],
  'data-source': ['数据获取', '从业务系统、开放数据集、传感器和网络平台采集样本。'],
  'data-labeling': ['数据标注', '为样本添加分类、边界框、实体、语义等监督信号。'],
  'data-cleaning': ['数据清洗', '处理缺失、重复、异常和噪声数据。'],
  'feature-engineering': ['特征工程', '将原始数据转换为模型更容易学习的表达。'],
  'machine-learning': ['机器学习', '让计算机从数据中学习规律并进行预测、分类或决策。'],
  'deep-learning': ['深度学习', '利用多层神经网络学习复杂特征表达。'],
  'generative-ai': ['生成式 AI', '通过大模型生成文本、图像、代码和多模态内容。'],
  'overfitting': ['过拟合泛化', '理解模型在训练集和新样本之间表现差异的原因。'],
  metrics: ['评价指标', '使用准确率、召回率、F1、AUC 等指标衡量模型效果。'],
  gpu: ['GPU 算力', '利用图形处理器进行大规模并行计算。'],
  tpu: ['TPU 芯片', '面向张量计算优化的人工智能专用芯片。'],
  'cloud-computing': ['云端计算', '使用云平台提供弹性训练、部署和服务能力。'],
  'edge-computing': ['边缘计算', '把模型部署到靠近数据产生的位置降低延迟。'],
  compression: ['模型压缩', '通过剪枝、量化、蒸馏等方法降低模型成本。'],
  parallel: ['并行推理', '通过批处理、流水线和多设备并行提升推理效率。'],
  'modeling-abstraction': ['建模问题定义', '把真实场景转化为分类、回归、聚类或推荐等可计算任务。'],
  'modeling-feature': ['数据与特征处理', '完成数据清洗、特征选择、样本划分和特征表达。'],
  'modeling-algorithm': ['模型选择与训练', '根据数据类型、任务目标和评价要求选择合适算法并完成训练。'],
  'modeling-evaluation': ['效果评估与优化', '使用准确率、召回率、误差和可解释性指标分析模型效果。'],
  'practice-case-analysis': ['AI案例拆解', '从问题、数据、模型、部署和评价五个角度分析一个智能应用案例。'],
  'practice-experiment': ['课程实验复现', '按照课程实验步骤复现模型流程，观察参数和指标变化。'],
  'practice-project': ['小项目开发', '把课程知识转化为可以展示、可以说明、可以评价的小型 AI 项目。'],
  'practice-debug': ['问题定位与改进', '分析实验失败、数据异常、模型效果不佳等问题并提出改进方案。'],
  'innovation-question': ['创新问题识别', '从专业学习、校园生活和行业场景中发现适合 AI 改进的问题。'],
  'innovation-design': ['智能方案构思', '围绕数据、模型、交互和评价设计一个可落地的智能方案。'],
  'innovation-research': ['技术趋势研读', '理解前沿技术与人工智能导论课程基础知识之间的联系。'],
  'innovation-pitch': ['创新方案路演', '清晰表达方案价值、技术路径、应用边界和潜在风险。'],
  'literacy-information': ['资料检索与判断', '判断 AI 学习资料的来源、可信度、时效性和课程相关性。'],
  'literacy-teamwork': ['小组分工协作', '在课题组任务中完成分工、协同、整合和成果共创。'],
  'literacy-critical': ['AI结果反思', '识别 AI 输出中的错误、偏见、不确定性和使用边界。'],
  'literacy-communication': ['学习成果表达', '用图表、文字和演示清楚表达 AI 学习成果。'],
  'application-prompt': ['提示词设计', '通过角色、任务、约束、示例和输出格式提升 AI 生成质量。'],
  'application-tool': ['AI工具匹配', '根据写作、编程、绘图、翻译和学习任务选择合适工具。'],
  'application-evaluation': ['AI输出校验', '从事实、逻辑、引用和适用性角度检查 AI 输出。'],
  'application-workflow': ['AI辅助学习流程', '把 AI 工具融入预习、练习、复盘和项目制作流程。'],
  'safety-privacy': ['数据隐私与授权', '理解个人信息、敏感数据和训练数据使用边界。'],
  'safety-bias': ['算法偏见识别', '分析数据来源和模型输出中可能存在的偏见风险。'],
  'safety-copyright': ['生成内容版权', '理解 AI 生成内容的引用、署名、版权和二次使用风险。'],
  'safety-integrity': ['AI辅助边界', '明确课程作业中 AI 辅助、个人原创和学术诚信的边界。']
}

const MODULES = {
  data: { name: '数据', icon: 'el-icon-coin', color: 'data' },
  model: { name: '模型', icon: 'el-icon-cpu', color: 'model' },
  compute: { name: '算力', icon: 'el-icon-monitor', color: 'compute' },
  practice: { name: '实践应用能力', icon: 'el-icon-s-tools', color: 'practice' },
  innovation: { name: '高阶创新能力', icon: 'el-icon-s-promotion', color: 'innovation' },
  literacy: { name: '算法建模能力', icon: 'el-icon-data-analysis', color: 'literacy' },
  application: { name: 'AI应用能力', icon: 'el-icon-cpu', color: 'application' },
  safety: { name: 'AI安全与伦理', icon: 'el-icon-warning', color: 'safety' }
}

const ABILITY_META = {
  1: {
    title: '专业知识能力',
    course: '人工智能知识树',
    back: '返回知识树',
    related: '相关知识点'
  },
  2: {
    title: '实践应用能力',
    course: '项目工坊',
    back: '返回实践工坊',
    related: '同类实践任务',
    resourceTitle: '实践资料',
    intro: '这个页面用于支撑课程实验、案例复现和小项目开发，重点不是背概念，而是把人工智能导论里的知识落到一个可以运行、可以展示、可以复盘的实践任务里。',
    compareTitle: '实践应用的任务拆解',
    compare: [
      { label: '任务目标', value: '明确要解决的问题、输入数据和最终展示成果。' },
      { label: '过程证据', value: '保留实验步骤、参数变化、结果截图和问题记录。' },
      { label: '反思改进', value: '说明失败原因、优化思路和下一次实践计划。' }
    ],
    points: ['能把课程概念转化为实验步骤', '能记录并解释实践过程', '能根据结果提出改进方向', '能完成小组项目展示']
  },
  3: {
    title: '高阶创新能力',
    course: '创新孵化画布',
    back: '返回创新画布',
    related: '相关创新模块',
    resourceTitle: '创新支撑材料',
    intro: '这个页面服务于创新选题和竞赛方案构思，重点是从真实问题出发，结合人工智能技术形成有价值、有边界、可说明的智能方案。',
    compareTitle: '创新能力的形成路径',
    compare: [
      { label: '问题洞察', value: '发现值得用 AI 改进的学习、专业或社会场景。' },
      { label: '方案构思', value: '组织数据、模型、交互、评价和风险说明。' },
      { label: '价值表达', value: '讲清楚方案为什么有用、怎样落地、哪里需要谨慎。' }
    ],
    points: ['能提出清晰的问题假设', '能设计 AI 解决方案结构', '能结合前沿技术说明依据', '能完成创新方案路演']
  },
  4: {
    title: '算法建模能力',
    course: '算法建模工坊',
    back: '返回建模工坊',
    related: '相关建模任务',
    resourceTitle: '建模训练材料',
    intro: '这个页面用于训练学生把真实问题抽象成可计算任务，完成数据理解、算法选择、模型训练、效果评价和参数优化，强调从问题到模型的完整建模思路。',
    compareTitle: '算法建模的观察维度',
    compare: [
      { label: '问题抽象', value: '把课程案例或真实场景转化为分类、回归、聚类等可建模任务。' },
      { label: '算法选择', value: '根据数据规模、特征类型和任务目标选择合适的机器学习算法。' },
      { label: '模型评价', value: '使用准确率、召回率、误差或可解释性指标分析模型效果。' }
    ],
    points: ['能定义清晰的建模目标', '能完成特征整理和算法选择', '能解释训练结果和评价指标', '能提出模型优化思路']
  },
  5: {
    title: 'AI应用能力',
    course: 'AI工具工作台',
    back: '返回工具工作台',
    related: '相关工具流程',
    resourceTitle: '工具使用材料',
    intro: '这个页面用于训练学生合理使用 AI 工具辅助课程学习和项目制作，强调任务定义、工具选择、提示词设计、人工校验和结果应用。',
    compareTitle: 'AI 应用的工作流',
    compare: [
      { label: '输入任务', value: '先明确学习目标、输出要求和限制条件。' },
      { label: '工具协作', value: '选择合适工具，通过提示词引导生成初稿或方案。' },
      { label: '人工校验', value: '检查事实、逻辑、引用和适用边界后再使用。' }
    ],
    points: ['能设计有效提示词', '能为不同任务匹配 AI 工具', '能校验 AI 输出质量', '能把 AI 融入学习流程']
  },
  6: {
    title: 'AI安全与伦理',
    course: '风险审查台',
    back: '返回风险审查台',
    related: '相关风险议题',
    resourceTitle: '伦理案例材料',
    intro: '这个页面用于训练学生在使用 AI 时识别风险、判断边界和承担责任，关注隐私、偏见、版权、学术诚信与社会影响。',
    compareTitle: '安全伦理的判断框架',
    compare: [
      { label: '风险识别', value: '判断是否涉及个人信息、偏见、误导、版权或不当使用。' },
      { label: '边界判断', value: '区分 AI 辅助、个人原创、引用标注和禁止行为。' },
      { label: '责任表达', value: '说明选择某种 AI 使用方式的理由和可能后果。' }
    ],
    points: ['能识别 AI 使用风险', '能说明隐私和版权边界', '能判断算法偏见问题', '能遵守课程学术诚信要求']
  }
}

const KEY_MODULE = {
  'structured-data': 'data',
  'unstructured-data': 'data',
  'semi-structured-data': 'data',
  'data-source': 'data',
  'data-labeling': 'data',
  'data-cleaning': 'data',
  'feature-engineering': 'data',
  'machine-learning': 'model',
  'deep-learning': 'model',
  'generative-ai': 'model',
  'overfitting': 'model',
  metrics: 'model',
  gpu: 'compute',
  tpu: 'compute',
  'cloud-computing': 'compute',
  'edge-computing': 'compute',
  compression: 'compute',
  parallel: 'compute',
  'modeling-abstraction': 'literacy',
  'modeling-feature': 'literacy',
  'modeling-algorithm': 'literacy',
  'modeling-evaluation': 'literacy',
  'practice-case-analysis': 'practice',
  'practice-experiment': 'practice',
  'practice-project': 'practice',
  'practice-debug': 'practice',
  'innovation-question': 'innovation',
  'innovation-design': 'innovation',
  'innovation-research': 'innovation',
  'innovation-pitch': 'innovation',
  'literacy-information': 'literacy',
  'literacy-teamwork': 'literacy',
  'literacy-critical': 'literacy',
  'literacy-communication': 'literacy',
  'application-prompt': 'application',
  'application-tool': 'application',
  'application-evaluation': 'application',
  'application-workflow': 'application',
  'safety-privacy': 'safety',
  'safety-bias': 'safety',
  'safety-copyright': 'safety',
  'safety-integrity': 'safety'
}

export default {
  name: 'AbilityKnowledgeDetail',
  data() {
    return {
      learned: false,
      aiDialogVisible: false,
      submitDialogVisible: false,
      aiQuestion: '',
      aiAnswer: '',
      submissionForm: {
        title: '',
        url: '',
        desc: ''
      }
    }
  },
  computed: {
    categoryId() {
      return Number(this.$route.params.id || 1)
    },
    abilityMeta() {
      return ABILITY_META[this.categoryId] || ABILITY_META[1]
    },
    backLabel() {
      return this.abilityMeta.back
    },
    relatedTitle() {
      return this.abilityMeta.related
    },
    isProfessionalDetail() {
      return this.categoryId === 1
    },
    nodeKey() {
      return this.$route.params.key
    },
    moduleKey() {
      return KEY_MODULE[this.nodeKey] || 'model'
    },
    moduleName() {
      return MODULES[this.moduleKey].name
    },
    current() {
      const fallback = ['机器学习', '理解人工智能核心知识点。']
      const [title, desc] = NODE_DATA[this.nodeKey] || fallback
      const typeMap = {
        data: '技术文档',
        model: '技术文档',
        compute: '实践资源',
        practice: '实践任务',
        innovation: '创新训练',
        literacy: '建模任务',
        application: '工具实践',
        safety: '伦理案例'
      }
      const levelMap = {
        data: '入门',
        model: '基础',
        compute: '基础',
        practice: '进阶',
        innovation: '进阶',
        literacy: '基础',
        application: '基础',
        safety: '基础'
      }
      const minuteMap = {
        data: 30,
        model: 30,
        compute: 25,
        practice: 35,
        innovation: 35,
        literacy: 25,
        application: 30,
        safety: 25
      }
      return {
        key: this.nodeKey,
        module: this.moduleKey,
        icon: MODULES[this.moduleKey].icon,
        title,
        subtitle: desc,
        type: typeMap[this.moduleKey] || '学习资源',
        level: levelMap[this.moduleKey] || '基础',
        minutes: minuteMap[this.moduleKey] || 30,
        question: this.isProfessionalDetail ? `什么是${title}` : `${title}训练目标`,
        intro: this.isProfessionalDetail
          ? `${title}是人工智能学习体系中的重要知识点。学习时要先理解概念边界，再结合课程案例、实验任务和真实应用场景，把抽象知识转化为可操作的方法。`
          : `${this.abilityMeta.intro} 当前模块聚焦“${title}”：${desc}`,
        compareTitle: this.isProfessionalDetail ? `${title}的核心理解` : this.abilityMeta.compareTitle,
        compare: this.isProfessionalDetail
          ? [
              { label: '概念', value: desc },
              { label: '应用', value: '服务于模型训练、系统部署、智能应用或工程实践。' },
              { label: '学习方式', value: '建议结合 PPT、文档、案例和视频进行分层学习。' }
            ]
          : this.abilityMeta.compare,
        points: this.isProfessionalDetail
          ? [
              `掌握${title}的基本概念和典型应用场景`,
              '理解它在“数据 + 模型 + 算力”体系中的位置',
              '能结合课程案例说明它解决什么问题',
              '完成对应资料学习后进行能力测试巩固'
            ]
          : this.abilityMeta.points,
        resourceSectionTitle: this.abilityMeta.resourceTitle || '学习资源',
        resources: [
          { title: `${title} PPT`, desc: this.isProfessionalDetail ? '课程配套演示资料' : '能力训练演示与课堂任务说明', icon: 'el-icon-data-board', kind: 'ppt', url: '#/resources' },
          { title: `${title} DOCX`, desc: this.isProfessionalDetail ? '知识点讲义与阅读材料' : '能力训练记录表与评价说明', icon: 'el-icon-document', kind: 'docx', url: '#/resources' },
          { title: `${title} 视频`, desc: this.isProfessionalDetail ? '推荐学习视频与案例讲解' : '场景案例、操作演示或讨论引导', icon: 'el-icon-video-play', kind: 'video', url: 'https://www.elementsofai.com/' }
        ]
      }
    },
    relatedNodes() {
      return Object.keys(KEY_MODULE)
        .filter(key => key !== this.nodeKey && KEY_MODULE[key] === this.moduleKey)
        .slice(0, 5)
        .map(key => ({
          key,
          title: NODE_DATA[key][0],
          icon: MODULES[KEY_MODULE[key]].icon
        }))
    }
  },
  watch: {
    nodeKey() {
      this.learned = localStorage.getItem(`ability_leaf_learned_${this.nodeKey}`) === '1'
    }
  },
  mounted() {
    this.learned = localStorage.getItem(`ability_leaf_learned_${this.nodeKey}`) === '1'
  },
  methods: {
    goBack() {
      this.$router.push(`/ability/${this.$route.params.id || 1}`)
    },
    goToNode(key) {
      this.$router.push(`/ability/${this.$route.params.id || 1}/knowledge/${key}`)
    },
    markLearned() {
      this.learned = true
      localStorage.setItem(`ability_leaf_learned_${this.nodeKey}`, '1')
      this.$message.success('已标记为已学')
    },
    openResource(resource) {
      if (resource.kind === 'video') {
        window.open(resource.url, '_blank', 'noopener,noreferrer')
        return
      }
      this.$router.push('/resources')
    },
    openAiDialog() {
      this.aiAnswer = `建议先看 ${this.current.title} 的概念，再对照课程 PPT 和案例理解它在实际系统中的作用，最后通过测试题检查是否真正掌握。`
      this.aiQuestion = ''
      this.aiDialogVisible = true
    },
    askAi() {
      if (!this.aiQuestion.trim()) {
        this.$message.warning('先输入一个问题')
        return
      }
      this.aiAnswer = `关于“${this.aiQuestion.trim()}”，可以从定义、应用场景、与其他知识点的关系三个角度理解。当前知识点是 ${this.current.title}，重点是：${this.current.points[0]}。`
      this.$message.success('AI助教已回复')
    },
    openSubmitDialog() {
      this.submissionForm = {
        title: `${this.current.title} 学习资料`,
        url: '',
        desc: ''
      }
      this.submitDialogVisible = true
    },
    submitResource() {
      if (!this.submissionForm.title.trim()) {
        this.$message.warning('请填写资源标题')
        return
      }
      this.submitDialogVisible = false
      this.$message.success('资源已提交，等待管理员审核')
    }
  }
}
</script>

<style scoped>
.ability-knowledge-page {
  min-height: calc(100vh - 60px);
  background: #eef3f8;
}

.detail-hero {
  padding: 16px 24px;
  background: linear-gradient(135deg, #ee0979 0%, #ff6a00 100%);
}

.detail-hero.data { background: linear-gradient(135deg, #1685d9 0%, #42a5f5 100%); }
.detail-hero.model { background: linear-gradient(135deg, #ee0979 0%, #ff6a00 100%); }
.detail-hero.compute { background: linear-gradient(135deg, #11998e 0%, #38ef7d 100%); }
.detail-hero.practice { background: linear-gradient(135deg, #2563eb 0%, #16a34a 100%); }
.detail-hero.innovation { background: linear-gradient(135deg, #7c3aed 0%, #f97316 100%); }
.detail-hero.literacy { background: linear-gradient(135deg, #334155 0%, #38bdf8 100%); }
.detail-hero.application { background: linear-gradient(135deg, #0f766e 0%, #22c55e 100%); }
.detail-hero.safety { background: linear-gradient(135deg, #b91c1c 0%, #f59e0b 100%); }

.hero-inner {
  display: flex;
  align-items: center;
  gap: 20px;
  max-width: 1280px;
  margin: 0 auto;
}

.back-btn {
  border: 0;
  background: rgba(255, 255, 255, 0.18);
  color: #fff;
}

.crumbs {
  display: flex;
  align-items: center;
  gap: 8px;
  color: rgba(255, 255, 255, 0.9);
}

.detail-wrap {
  display: grid;
  grid-template-columns: minmax(0, 1fr) 300px;
  gap: 24px;
  max-width: 1180px;
  margin: 0 auto;
  padding: 26px 24px 42px;
}

.detail-main,
.detail-side {
  display: grid;
  gap: 18px;
}

.title-card,
.content-card,
.side-card {
  border-radius: 8px;
  background: #fff;
  box-shadow: 0 10px 28px rgba(31, 45, 61, 0.08);
}

.title-card {
  padding: 34px 36px;
}

.type-pill {
  display: inline-flex;
  align-items: center;
  gap: 6px;
  margin-bottom: 16px;
  padding: 6px 12px;
  border-radius: 999px;
  color: #fff;
  font-size: 12px;
}

.type-pill.data { background: #1685d9; }
.type-pill.model { background: #ee6b00; }
.type-pill.compute { background: #14914a; }
.type-pill.practice { background: #2563eb; }
.type-pill.innovation { background: #7c3aed; }
.type-pill.literacy { background: #334155; }
.type-pill.application { background: #0f766e; }
.type-pill.safety { background: #b91c1c; }

.title-card h1 {
  margin: 0 0 12px;
  color: #1f2d3d;
  font-size: 30px;
}

.title-card p {
  margin: 0;
  color: #6b7a8c;
}

.content-card,
.side-card {
  padding: 20px;
}

.section-title {
  display: flex;
  align-items: center;
  gap: 10px;
  margin-bottom: 18px;
  padding-bottom: 12px;
  border-bottom: 1px solid #e8eef5;
}

.section-title i {
  color: #409eff;
}

.section-title h3 {
  margin: 0;
  color: #1f2d3d;
}

.article-body {
  color: #334155;
  line-height: 1.85;
}

.article-body h2 {
  margin: 0 0 14px;
  color: #1f2d3d;
  font-size: 24px;
}

.article-body h3 {
  margin: 24px 0 12px;
  color: #1f2d3d;
  font-size: 18px;
}

.article-body p {
  margin: 0;
}

.compare-table {
  display: grid;
  grid-template-columns: repeat(3, minmax(0, 1fr));
  gap: 12px;
}

.compare-table div {
  min-height: 112px;
  padding: 16px;
  border: 1px solid #e5edf5;
  border-radius: 8px;
  background: linear-gradient(180deg, #f8fbff 0%, #fff 100%);
}

.compare-table strong,
.compare-table span {
  display: block;
}

.compare-table strong {
  display: flex;
  align-items: center;
  gap: 6px;
  color: #1f2d3d;
  font-size: 15px;
}

.compare-table strong i {
  color: #409eff;
}

.compare-table span {
  margin-top: 8px;
  color: #64748b;
}

.study-list {
  display: grid;
  gap: 8px;
  margin: 0;
  padding: 0;
  list-style: none;
}

.study-list li {
  position: relative;
  padding-left: 20px;
  color: #334155;
}

.study-list li::before {
  content: "";
  position: absolute;
  left: 0;
  top: 0.72em;
  width: 7px;
  height: 7px;
  border-radius: 50%;
  background: #409eff;
}

.resource-list {
  display: grid;
  grid-template-columns: repeat(3, minmax(0, 1fr));
  gap: 14px;
}

.resource-card {
  display: flex;
  align-items: center;
  gap: 12px;
  min-height: 94px;
  padding: 16px;
  border: 1px solid #e5edf5;
  border-radius: 8px;
  background: #fff;
  color: inherit;
  text-align: left;
  cursor: pointer;
  transition: transform 0.18s ease, border-color 0.18s ease, box-shadow 0.18s ease, background 0.18s ease;
}

.resource-card:hover {
  transform: translateY(-2px);
  border-color: #409eff;
  background: #f7fbff;
  box-shadow: 0 10px 22px rgba(31, 45, 61, 0.1);
}

.resource-card > i:first-child {
  display: grid;
  place-items: center;
  width: 42px;
  height: 42px;
  border-radius: 8px;
  background: #eef6ff;
  color: #409eff;
  font-size: 22px;
}

.resource-card strong,
.resource-card p {
  display: block;
  margin: 0;
}

.resource-card p {
  margin-top: 6px;
  color: #7b8794;
  font-size: 12px;
}

.info-row {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 12px 0;
  border-bottom: 1px solid #eef2f7;
  color: #7b8794;
}

.info-row:last-child {
  border-bottom: 0;
}

.info-row strong {
  color: #1f2d3d;
}

.action-card {
  display: grid;
  gap: 12px;
}

.action-card .el-button {
  width: 100%;
  height: 42px;
  margin-left: 0;
}

.related-item {
  display: flex;
  align-items: center;
  gap: 10px;
  width: 100%;
  margin-bottom: 8px;
  padding: 12px;
  border: 0;
  border-radius: 6px;
  background: #f8fafc;
  color: #475569;
  text-align: left;
  cursor: pointer;
}

.related-item:hover {
  color: #409eff;
  background: #ecf5ff;
}

.ai-dialog {
  display: grid;
  gap: 16px;
}

.ai-question {
  display: flex;
  gap: 12px;
  padding: 16px;
  border-radius: 8px;
  background: #f5f9ff;
  color: #334155;
  line-height: 1.7;
}

.ai-question > i {
  color: #409eff;
  font-size: 22px;
}

.ai-question strong,
.ai-question p {
  display: block;
  margin: 0;
}

.ai-question p {
  margin-top: 6px;
  color: #64748b;
}

@media (max-width: 1000px) {
  .detail-wrap {
    grid-template-columns: 1fr;
  }

  .resource-list,
  .compare-table {
    grid-template-columns: 1fr;
  }
}
</style>


