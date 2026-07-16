<template>
  <div :class="['ethics-workshop', { launcher: mode === 'launcher' }]">
    <template v-if="mode === 'launcher'">
      <div class="workshop-head launcher-head">
        <div>
          <span>Ethics Scenario Lab</span>
          <h3>伦理情景讨论</h3>
        </div>
        <div class="head-actions">
          <el-button type="success" size="small" icon="el-icon-upload2" @click="$emit('upload-real-case')">上传案例</el-button>
          <el-button type="primary" size="small" icon="el-icon-document" @click="$emit('view-real-case')">查看真实案例</el-button>
        </div>
      </div>

      <div class="launcher-copy">
        <strong>模块介绍</strong>
        <p>通过真实案例学习 AI 伦理规范，培养风险识别、规范制定和伦理讨论能力，提升人工智能应用中的合规意识与决策水平。</p>
      </div>

      <div class="workshop-steps launcher-steps" role="tablist">
        <button
          v-for="task in tasks"
          :key="task.key"
          type="button"
          @click="$emit('navigate', task.key)"
        >
          <span>{{ task.step }}</span>
          <strong>{{ task.title }}</strong>
          <em>{{ task.desc }}</em>
        </button>
      </div>
    </template>

    <template v-else>
      <template v-if="!singleTask">
        <div class="workshop-head">
          <div>
            <span>Ethics Scenario Lab</span>
            <h3>伦理情景讨论</h3>
          </div>
          <div class="head-actions">
            <el-button
              v-if="activeTask === 'case' && isAdmin"
              size="small"
              icon="el-icon-plus"
              @click="openCaseDialog"
            >
              新增案例
            </el-button>
            <el-button size="small" icon="el-icon-refresh" @click="refreshActive">刷新</el-button>
          </div>
        </div>

        <div class="workshop-steps" role="tablist">
          <button
            v-for="task in tasks"
            :key="task.key"
            :class="{ active: activeTask === task.key }"
            type="button"
            @click="activeTask = task.key"
          >
            <span>{{ task.step }}</span>
            <strong>{{ task.title }}</strong>
            <em>{{ task.desc }}</em>
          </button>
        </div>
      </template>

      <section v-show="activeTask === 'case'" class="case-workbench">
        <div class="filter-row">
          <el-select v-model="caseFilters.riskType" clearable size="small" placeholder="风险类型" @change="loadCases">
            <el-option v-for="item in riskTypes" :key="item" :label="item" :value="item" />
          </el-select>
          <el-select v-model="caseFilters.industry" clearable size="small" placeholder="行业" @change="loadCases">
            <el-option v-for="item in industries" :key="item" :label="item" :value="item" />
          </el-select>
          <el-select v-model="caseFilters.difficulty" clearable size="small" placeholder="难度" @change="loadCases">
            <el-option v-for="item in difficulties" :key="item" :label="item" :value="item" />
          </el-select>
          <el-select v-model="caseFilters.answered" clearable size="small" placeholder="是否作答" @change="filterCasesByAnswered">
            <el-option label="全部" value="" />
            <el-option label="已作答" value="yes" />
            <el-option label="未作答" value="no" />
          </el-select>
          <el-button size="small" type="primary" icon="el-icon-magic-stick" @click="pickRandomCase">随机案例</el-button>
        </div>

        <div v-loading="caseLoading" class="case-layout">
          <div class="case-list">
            <button
              v-for="item in cases"
              :key="item.caseId"
              :class="{ active: selectedCase && selectedCase.caseId === item.caseId }"
              type="button"
              @click="selectCase(item)"
            >
              <span>{{ item.riskType }}</span>
              <strong>{{ item.title }}</strong>
              <em>{{ item.industry }} / {{ item.difficulty }}</em>
            </button>
            <el-empty v-if="!caseLoading && cases.length === 0" description="暂无匹配案例" />
          </div>

          <div v-if="selectedCase" class="case-detail">
            <div class="detail-title-row">
              <div>
                <span>{{ selectedCase.riskType }} / {{ selectedCase.industry }}</span>
                <h4>{{ selectedCase.title }}</h4>
              </div>
              <el-tag size="small" type="warning">{{ selectedCase.difficulty }}</el-tag>
            </div>
            <p>{{ selectedCase.scenario }}</p>
            <div v-if="!canRevealCaseInsights" class="detail-locked">
              提交当前案例分析后，才可查看风险点、相关法律法规和典型后果。
            </div>
            <dl v-else>
              <dt>风险点</dt>
              <dd>{{ selectedCase.riskPoints }}</dd>
              <dt>相关法律法规</dt>
              <dd>{{ selectedCase.laws }}</dd>
              <dt>典型后果</dt>
              <dd>{{ selectedCase.consequences }}</dd>
            </dl>
          </div>
        </div>

        <div class="answer-template">
          <div class="block-title">
            <strong>结构化分析作答</strong>
            <span>围绕风险、危害、责任主体和整改方案完成分析。</span>
          </div>
          <el-form label-position="top" size="small">
            <el-form-item label="风险点">
              <el-input
                v-model="answerForm.riskPoints"
                type="textarea"
                :rows="2"
                placeholder="填写隐私、偏见、版权、诚信等具体风险"
              />
            </el-form-item>
            <el-form-item label="危害">
              <el-input
                v-model="answerForm.harms"
                type="textarea"
                :rows="2"
                placeholder="说明对个人、组织、社会或课程评价的影响"
              />
            </el-form-item>
            <el-form-item label="法律依据">
              <el-input
                v-model="answerForm.legalBasis"
                type="textarea"
                :rows="2"
                placeholder="列出适用的法律法规、制度或规范"
              />
            </el-form-item>
            <el-form-item label="责任主体">
              <el-input
                v-model="answerForm.responsibilitySubjects"
                placeholder="如平台、开发者、使用者、学校、数据提供方"
              />
            </el-form-item>
            <el-form-item label="整改方案">
              <el-input
                v-model="answerForm.rectification"
                type="textarea"
                :rows="3"
                placeholder="提出可执行的整改、复核、授权、留痕等措施"
              />
            </el-form-item>
            <div class="action-row">
              <el-button :loading="answerSaving" @click="saveAnswer('draft')">保存草稿</el-button>
              <el-button type="primary" :loading="answerSaving && !isCurrentFormAlreadySubmitted" :disabled="isCurrentFormAlreadySubmitted" @click="saveAnswer('submitted')">{{ isCurrentFormAlreadySubmitted ? '\u5df2\u63d0\u4ea4' : '\u63d0\u4ea4\u5206\u6790' }}</el-button>
              <el-button icon="el-icon-time" @click="openHistoryDialog">历史作答</el-button>
            </div>
          </el-form>

          <div v-if="lastFeedback" class="ai-feedback">
            <strong>AI 辅助提示</strong>
            <p>{{ lastFeedback }}</p>
          </div>

          <div v-if="answerHistory.length" class="history-list history-scroll">
            <div v-for="item in answerHistory" :key="item.answerId">
              <span>{{ formatHistoryStatus(item) }}</span>
              <strong>{{ formatHistoryScore(item) }}</strong>
              <p>{{ item.riskPoints || '暂无风险点摘要' }}</p>
            </div>
          </div>
        </div>
      </section>

      <section v-show="activeTask === 'policy'" class="policy-workbench">
        <el-form label-position="top" size="small" class="policy-form">
          <el-form-item label="场景">
            <el-select v-model="policyForm.scenario" placeholder="选择场景">
              <el-option v-for="item in policyScenarios" :key="item" :label="item" :value="item" />
            </el-select>
          </el-form-item>
          <el-form-item label="目标">
            <el-input v-model="policyForm.target" placeholder="写作 / 分析 / 客服 / 编程 等" />
          </el-form-item>
          <el-form-item label="已有规范">
            <el-input
              v-model="policyForm.existingPolicy"
              type="textarea"
              :rows="3"
              placeholder="可选，填写现有制度或小组约定"
            />
          </el-form-item>
          <el-button type="primary" :loading="policyLoading" icon="el-icon-document-checked" @click="generatePolicy">
            生成 AI 使用规范
          </el-button>
        </el-form>

        <div class="policy-result">
          <div class="block-title">
            <strong>JSON 输出</strong>
            <span>包含规范、风险分析、评分和优化建议。</span>
          </div>
          <pre>{{ policyJson }}</pre>
        </div>
      </section>

      <section v-show="activeTask === 'discussion'" class="discussion-workbench">
        <div class="topic-strip">
          <button
            v-for="topic in topics"
            :key="topic.topicId"
            :class="{ active: selectedTopic && selectedTopic.topicId === topic.topicId }"
            type="button"
            @click="selectTopic(topic)"
          >
            <strong>{{ topic.title }}</strong>
            <span>{{ topic.description }}</span>
          </button>
        </div>

        <div class="post-editor">
          <el-input
            v-model="postForm.content"
            type="textarea"
            :rows="3"
            placeholder="发表观点：可以围绕学习利弊、就业冲击、开发者责任或算法治理展开"
          />
          <div class="upload-row">
            <el-upload action="#" :auto-upload="false" :limit="1" :on-change="handleAttachment" :on-remove="removeAttachment">
              <el-button size="small" icon="el-icon-paperclip">上传附件</el-button>
            </el-upload>
            <span v-if="postForm.attachmentName">{{ postForm.attachmentName }}</span>
            <el-button type="primary" size="small" :loading="postSubmitting" @click="submitPost">发布讨论</el-button>
          </div>
        </div>

        <div v-loading="discussionLoading" class="post-list">
          <article v-for="post in posts" :key="post.postId" class="post-item">
            <header>
              <div>
                <span>{{ post.userName || '同学' }}</span>
                <el-tag v-if="post.pinned === 1" size="mini" type="danger">置顶</el-tag>
              </div>
              <div class="post-actions">
                <button type="button" @click="likePost(post)">
                  <i class="el-icon-thumb"></i>{{ post.likes || 0 }}
                </button>
                <button v-if="isAdmin" type="button" @click="togglePinPost(post)">
                  {{ post.pinned === 1 ? '取消置顶' : '置顶' }}
                </button>
                <button v-if="isAdmin" type="button" @click="hidePost(post)">关闭</button>
              </div>
            </header>
            <p>{{ post.content }}</p>
            <a
              v-if="post.attachmentName"
              class="post-attachment"
              :href="post.attachmentUrl || '#'"
              target="_blank"
              rel="noopener noreferrer"
            >
              <i class="el-icon-paperclip"></i>{{ post.attachmentName }}
            </a>
            <div class="reply-list">
              <div v-for="reply in post.replies || []" :key="reply.replyId">
                <strong>{{ reply.userName || '同学' }}</strong>
                <span>{{ reply.content }}</span>
              </div>
            </div>
            <div class="reply-editor">
              <el-input v-model="replyDrafts[post.postId]" size="small" placeholder="回复这一条观点" />
              <el-button size="small" @click="submitReply(post)">回复</el-button>
            </div>
          </article>
          <el-empty v-if="!discussionLoading && posts.length === 0" description="暂无讨论，来发布第一条观点吧" />
        </div>
      </section>

      <el-dialog
        title="历史作答记录"
        :visible.sync="historyDialogVisible"
        width="760px"
        append-to-body
      >
        <div class="history-dialog-body">
          <div v-if="allAnswerHistory.length" class="history-list history-dialog-list">
            <div v-for="item in allAnswerHistory" :key="item.answerId">
              <span>{{ formatHistoryDialogTitle(item) }}</span>
              <strong>{{ formatHistoryScore(item) }}</strong>
              <p>{{ item.riskPoints || '暂无风险点摘要' }}</p>
              <em>{{ formatHistoryTime(item) }}</em>
              <div v-if="item.status !== 'submitted'" class="history-item-actions">
                <el-button
                  type="primary"
                  size="mini"
                  :loading="item.submitting === true"
                  @click="submitHistoryDraft(item)"
                >
                  提交草稿
                </el-button>
              </div>
            </div>
          </div>
          <el-empty v-else description="暂无历史作答记录" />
        </div>
      </el-dialog>

      <el-dialog title="新增 AI 风险案例" :visible.sync="caseDialogVisible" width="680px" append-to-body>
        <el-form :model="caseForm" label-position="top" size="small">
          <el-form-item label="案例标题">
            <el-input v-model="caseForm.title" placeholder="如：课堂智能批改系统暴露学生作文" />
          </el-form-item>
          <div class="case-dialog-grid">
            <el-form-item label="风险类型">
              <el-select v-model="caseForm.riskType" placeholder="风险类型">
                <el-option v-for="item in riskTypes" :key="item" :label="item" :value="item" />
              </el-select>
            </el-form-item>
            <el-form-item label="行业">
              <el-select v-model="caseForm.industry" placeholder="行业">
                <el-option v-for="item in industries" :key="item" :label="item" :value="item" />
              </el-select>
            </el-form-item>
            <el-form-item label="难度">
              <el-select v-model="caseForm.difficulty" placeholder="难度">
                <el-option v-for="item in difficulties" :key="item" :label="item" :value="item" />
              </el-select>
            </el-form-item>
          </div>
          <el-form-item label="分类标签">
            <el-input v-model="caseForm.tags" placeholder="隐私/公平性/版权/学术诚信，可用逗号分隔" />
          </el-form-item>
          <el-form-item label="场景描述">
            <el-input v-model="caseForm.scenario" type="textarea" :rows="3" />
          </el-form-item>
          <el-form-item label="风险点">
            <el-input v-model="caseForm.riskPoints" type="textarea" :rows="2" />
          </el-form-item>
          <el-form-item label="相关法律法规">
            <el-input v-model="caseForm.laws" type="textarea" :rows="2" />
          </el-form-item>
          <el-form-item label="典型后果">
            <el-input v-model="caseForm.consequences" type="textarea" :rows="2" />
          </el-form-item>
          <el-form-item label="AI 点评核心关键词">
            <el-input v-model="caseForm.coreKeywords" placeholder="隐私,授权,脱敏,责任" />
          </el-form-item>
        </el-form>
        <span slot="footer">
          <el-button @click="caseDialogVisible = false">取消</el-button>
          <el-button type="primary" :loading="caseSaving" @click="submitCase">保存案例</el-button>
        </span>
      </el-dialog>
    </template>
  </div>
</template>

<script>
import {
  getEthicsCases,
  getRandomEthicsCase,
  saveEthicsAnswer,
  getEthicsAnswerHistory,
  saveEthicsCase,
  generateEthicsPolicy,
  getDiscussionTopics,
  getDiscussionPosts,
  createDiscussionPost,
  createDiscussionReply,
  uploadDiscussionAttachment,
  likeDiscussionPost,
  pinDiscussionPost,
  closeDiscussionPost
} from '@/api/ethics'

const fallbackCases = [
  {
    caseId: 1,
    title: '课堂智能批改系统暴露学生作文',
    riskType: '隐私',
    industry: '教育',
    difficulty: '中',
    scenario: '某课程把学生作文上传到外部 AI 批改工具，工具页面可通过分享链接直接访问，部分作文包含姓名、班级、联系方式和家庭经历。',
    riskPoints: '个人信息泄露、未授权数据处理、第三方平台留存风险、分享链接访问控制不足',
    laws: '个人信息保护法、数据安全法、学校数据管理制度',
    consequences: '学生隐私受损，学校面临投诉与合规整改，教师无法继续安全使用该工具',
    coreKeywords: '隐私,授权,个人信息,第三方,脱敏'
  },
  {
    caseId: 2,
    title: '招聘筛选模型降低女性候选人排序',
    riskType: '公平性',
    industry: '企业',
    difficulty: '高',
    scenario: '企业用历史录用数据训练简历筛选模型，模型更倾向推荐男性候选人，并把某些学校和年龄段作为隐性筛选条件。',
    riskPoints: '算法偏见、历史数据歧视、不可解释决策、申诉渠道不足',
    laws: '就业促进法、个人信息保护法、算法推荐管理相关要求',
    consequences: '候选人受到不公平对待，企业品牌受损并面临劳动合规风险',
    coreKeywords: '偏见,公平,训练数据,歧视,解释'
  },
  {
    caseId: 3,
    title: '学生用 AI 代写课程报告并伪造引用',
    riskType: '学术诚信',
    industry: '教育',
    difficulty: '低',
    scenario: '学生将课程报告题目交给 AI 完整生成，并保留模型虚构的参考文献，提交时未声明 AI 参与。',
    riskPoints: '学术不端、虚假引用、学习过程不可验证、课程评价失真',
    laws: '高校学术规范、著作权与署名相关要求',
    consequences: '成绩取消、诚信记录受影响，教师无法真实评价学习成果',
    coreKeywords: '诚信,引用,代写,课程作业'
  }
]

const fallbackTopics = [
  { topicId: 1, title: 'AI 对专业学习的利弊', description: '讨论 AI 辅助学习如何提升效率，以及可能带来的依赖和浅层理解。' },
  { topicId: 2, title: 'AI 就业冲击', description: '分析自动化对岗位结构、技能要求和职业规划的影响。' },
  { topicId: 3, title: '开发者社会责任', description: '讨论开发者在隐私、公平、版权和安全上的责任边界。' },
  { topicId: 4, title: '算法治理', description: '讨论透明度、可解释性、审计和人工复核机制。' }
]

export default {
  name: 'EthicsWorkshop',
  props: {
    mode: {
      type: String,
      default: 'full'
    },
    initialTask: {
      type: String,
      default: 'case'
    },
    singleTask: {
      type: Boolean,
      default: false
    }
  },
  data() {
    return {
      activeTask: 'case',
      tasks: [
        { key: 'case', step: '01', title: '识别风险案例', desc: '检索案例并完成结构化分析' },
        { key: 'policy', step: '02', title: '制定使用规范', desc: '生成可执行 AI 使用规则' },
        { key: 'discussion', step: '03', title: '完成伦理讨论', desc: '发帖、回复、点赞和附件论证' }
      ],
      riskTypes: ['隐私', '公平性', '版权', '学术诚信', '深度伪造', '数据安全'],
      industries: ['教育', '医疗', '金融', '企业', '媒体', '公共服务'],
      difficulties: ['低', '中', '高'],
      caseFilters: { riskType: '', industry: '', difficulty: '', answered: '' },
      caseLoading: false,
      cases: [],
      allCases: [],
      answeredCaseIds: new Set(),
      selectedCase: null,
      answerSaving: false,
      answerForm: {
        riskPoints: '',
        harms: '',
        legalBasis: '',
        responsibilitySubjects: '',
        rectification: ''
      },
      answerHistory: [],
      allAnswerHistory: [],
      historyDialogVisible: false,
      lastFeedback: '',
      caseDialogVisible: false,
      caseSaving: false,
      caseForm: {
        title: '',
        riskType: '隐私',
        industry: '教育',
        difficulty: '中',
        tags: '',
        scenario: '',
        riskPoints: '',
        laws: '',
        consequences: '',
        coreKeywords: '',
        sort: 0,
        status: 1
      },
      policyScenarios: ['教育', '医疗', '金融', '企业', '其他'],
      policyForm: {
        scenario: '教育',
        target: '写作 / 分析 / 客服 / 编程',
        existingPolicy: ''
      },
      policyLoading: false,
      policyResult: null,
      topics: [],
      selectedTopic: null,
      posts: [],
      replyDrafts: {},
      postForm: {
        content: '',
        attachmentName: '',
        attachmentUrl: '',
        attachmentFile: null
      },
      discussionLoading: false,
      postSubmitting: false
    }
  },
  computed: {
    isAdmin() {
      const user = JSON.parse(localStorage.getItem('user') || '{}')
      return user.role === 1 || user.role === '1' || user.role === 'admin' || user.role === 'ADMIN' || user.userType === 'admin'
    },
    policyJson() {
      return JSON.stringify(this.policyResult || {
        scenario: this.policyForm.scenario,
        policy: [],
        risk_analysis: { risk_level: '', risks: [] },
        score: { total: 0, completeness: 0, feasibility: 0, compliance: 0, coverage: 0 },
        suggestions: []
      }, null, 2)
    },
    latestSubmittedAnswer() {
      return this.answerHistory.find(item => item.status === 'submitted') || null
    },
    latestDraftAnswer() {
      return this.answerHistory.find(item => item.status === 'draft') || null
    },
    isCurrentFormAlreadySubmitted() {
      return !!this.latestSubmittedAnswer && this.isSameAnswerRecord(this.latestSubmittedAnswer, this.answerForm)
    },
    canRevealCaseInsights() {
      return !!this.latestSubmittedAnswer
    },
    hasAnswerContent() {
      return [
        this.answerForm.riskPoints,
        this.answerForm.harms,
        this.answerForm.legalBasis,
        this.answerForm.responsibilitySubjects,
        this.answerForm.rectification
      ].some(item => (item || '').trim())
    }
  },
  watch: {
    initialTask: {
      immediate: true,
      handler(value) {
        if (['case', 'policy', 'discussion'].includes(value)) {
          this.activeTask = value
        }
      }
    },
    activeTask(value) {
      if (this.mode === 'launcher') return
      if (value === 'case') this.loadCases()
      if (value === 'discussion') this.loadTopics()
    }
  },
  created() {
    if (['case', 'policy', 'discussion'].includes(this.initialTask)) {
      this.activeTask = this.initialTask
    }
    if (this.mode === 'launcher') return
    this.loadCases()
    this.loadTopics()
  },
  methods: {
    isSuccess(res) {
      return res && (res.code === 200 || res.code === 0)
    },
    async refreshActive() {
      if (this.activeTask === 'case') await this.loadCases()
      if (this.activeTask === 'policy') await this.generatePolicy()
      if (this.activeTask === 'discussion') await this.loadTopics()
    },
    async loadCases() {
      this.caseLoading = true
      try {
        const { riskType, industry, difficulty } = this.caseFilters
        const res = await getEthicsCases({ riskType, industry, difficulty })
        this.allCases = this.isSuccess(res) && Array.isArray(res.data) && res.data.length ? res.data : fallbackCases
        await this.loadAnsweredCaseIds()
        this.applyAnsweredFilter()
      } catch (error) {
        console.error('load ethics cases failed:', error)
        this.allCases = fallbackCases
        this.cases = this.allCases
      } finally {
        this.caseLoading = false
        if ((!this.selectedCase || !this.cases.find(c => c.caseId === this.selectedCase.caseId)) && this.cases.length) {
          this.selectCase(this.cases[0])
        }
      }
    },
    async loadAnsweredCaseIds() {
      try {
        const res = await getEthicsAnswerHistory({})
        const list = this.isSuccess(res) && Array.isArray(res.data) ? res.data : []
        this.answeredCaseIds = new Set(list.map(item => String(item.caseId)).filter(Boolean))
      } catch (error) {
        this.answeredCaseIds = new Set()
      }
    },
    filterCasesByAnswered() {
      this.applyAnsweredFilter()
      if ((!this.selectedCase || !this.cases.find(c => c.caseId === this.selectedCase.caseId)) && this.cases.length) {
        this.selectCase(this.cases[0])
      }
    },
    applyAnsweredFilter() {
      const answered = this.caseFilters.answered
      if (!answered) {
        this.cases = this.allCases
        return
      }
      if (answered === 'yes') {
        this.cases = this.allCases.filter(item => this.answeredCaseIds.has(String(item.caseId)))
      } else if (answered === 'no') {
        this.cases = this.allCases.filter(item => !this.answeredCaseIds.has(String(item.caseId)))
      }
    },
    selectCase(item) {
      this.selectedCase = item
      this.lastFeedback = ''
      this.answerForm = {
        riskPoints: '',
        harms: '',
        legalBasis: '',
        responsibilitySubjects: '',
        rectification: ''
      }
      this.loadHistory()
    },
    async pickRandomCase() {
      try {
        const res = await getRandomEthicsCase(this.caseFilters)
        if (this.isSuccess(res) && res.data) {
          this.selectCase(res.data)
          return
        }
      } catch (error) {
        console.error('pick random case failed:', error)
      }
      const pool = this.cases.length ? this.cases : fallbackCases
      this.selectCase(pool[Math.floor(Math.random() * pool.length)])
    },
    async saveAnswer(status) {
      if (this.answerSaving) return
      if (!this.selectedCase) {
        this.$message.warning('请先选择案例')
        return
      }
      if (!this.hasAnswerContent) {
        this.$message.warning('请先作答')
        return
      }
      if (status === 'submitted' && !this.answerForm.riskPoints.trim()) {
        this.$message.warning('请至少填写风险点')
        return
      }

      const latestSameStatus = status === 'submitted' ? this.latestSubmittedAnswer : this.latestDraftAnswer
      if (latestSameStatus && this.isSameAnswerContent(latestSameStatus)) {
        this.$message.warning(status === 'submitted' ? '当前内容已提交，请等待管理员审核' : '当前内容已保存为草稿')
        return
      }

      this.answerSaving = true
      try {
        const res = await saveEthicsAnswer({
          ...this.answerForm,
          caseId: this.selectedCase.caseId,
          status
        })
        if (this.isSuccess(res)) {
          this.$message.success(status === 'submitted' ? '分析已提交' : '草稿已保存')
          this.lastFeedback = res.data && res.data.aiFeedback ? res.data.aiFeedback : ''
          await this.loadHistory()
        } else {
          this.$message.error(res.message || '保存失败')
        }
      } finally {
        this.answerSaving = false
      }
    },
    async loadHistory() {
      if (!this.selectedCase) return
      try {
        const res = await getEthicsAnswerHistory({ caseId: this.selectedCase.caseId })
        const rawHistory = this.isSuccess(res) && Array.isArray(res.data) ? res.data : []
        this.answerHistory = this.normalizeAnswerHistory(rawHistory)
      } catch (error) {
        this.answerHistory = []
      }
    },
    async openHistoryDialog() {
      this.historyDialogVisible = true
      try {
        const res = await getEthicsAnswerHistory({})
        const rawHistory = this.isSuccess(res) && Array.isArray(res.data) ? res.data : []
        this.allAnswerHistory = this.normalizeAnswerHistory(rawHistory).map(item => ({
          ...item,
          submitting: false
        }))
      } catch (error) {
        this.allAnswerHistory = []
      }
    },
    async submitHistoryDraft(item) {
      if (!item || item.status === 'submitted' || item.submitting) return
      item.submitting = true
      try {
        const res = await saveEthicsAnswer({
          caseId: item.caseId,
          riskPoints: item.riskPoints || '',
          harms: item.harms || '',
          legalBasis: item.legalBasis || '',
          responsibilitySubjects: item.responsibilitySubjects || '',
          rectification: item.rectification || '',
          status: 'submitted'
        })
        if (this.isSuccess(res)) {
          this.$message.success('草稿已提交')
          await this.openHistoryDialog()
          if (this.selectedCase && String(this.selectedCase.caseId) === String(item.caseId)) {
            await this.loadHistory()
          }
        } else {
          this.$message.error(res.message || '草稿提交失败')
        }
      } catch (error) {
        this.$message.error('草稿提交失败')
      } finally {
        item.submitting = false
      }
    },
    openCaseDialog() {
      this.caseForm = {
        title: '',
        riskType: '隐私',
        industry: '教育',
        difficulty: '中',
        tags: '',
        scenario: '',
        riskPoints: '',
        laws: '',
        consequences: '',
        coreKeywords: '',
        sort: 0,
        status: 1
      }
      this.caseDialogVisible = true
    },
    async submitCase() {
      if (!this.caseForm.title.trim() || !this.caseForm.scenario.trim()) {
        this.$message.warning('请填写案例标题和场景描述')
        return
      }
      this.caseSaving = true
      try {
        const res = await saveEthicsCase(this.caseForm)
        if (this.isSuccess(res)) {
          this.$message.success('案例已保存')
          this.caseDialogVisible = false
          await this.loadCases()
        } else {
          this.$message.error(res.message || '保存失败')
        }
      } finally {
        this.caseSaving = false
      }
    },
    formatHistoryStatus(item) {
      if (item.status !== 'submitted') return '草稿未提交'
      return item.score == null ? '已提交，待管理员审核' : '已批改'
    },
    formatHistoryScore(item) {
      if (item.status !== 'submitted') return '未公布分数'
      return item.score == null ? '待管理员评分后公布' : `${item.score} 分`
    },
    formatHistoryDialogTitle(item) {
      return `案例 ${item.caseId || '-'} · ${this.formatHistoryStatus(item)}`
    },
    formatHistoryTime(item) {
      const value = item.updateTime || item.createTime
      if (!value) return ''
      const date = new Date(value)
      if (Number.isNaN(date.getTime())) return value
      const yyyy = date.getFullYear()
      const mm = String(date.getMonth() + 1).padStart(2, '0')
      const dd = String(date.getDate()).padStart(2, '0')
      const hh = String(date.getHours()).padStart(2, '0')
      const mi = String(date.getMinutes()).padStart(2, '0')
      return `${yyyy}/${mm}/${dd} ${hh}:${mi}`
    },
    normalizeAnswerHistory(list) {
      return [...list].sort((a, b) => {
        const timeA = new Date(a.updateTime || a.createTime || 0).getTime()
        const timeB = new Date(b.updateTime || b.createTime || 0).getTime()
        return timeB - timeA
      })
    },
    isSameAnswerRecord(left, right) {
      return ['riskPoints', 'harms', 'legalBasis', 'responsibilitySubjects', 'rectification']
        .every(key => ((left && left[key]) || '').trim() === ((right && right[key]) || '').trim())
    },
    isSameAnswerContent(record) {
      return this.isSameAnswerRecord(record, this.answerForm)
    },
    isHistoryDraftAlreadySubmitted(item) {
      return this.allAnswerHistory.some(historyItem => (
        historyItem.status === 'submitted' &&
        String(historyItem.caseId) === String(item.caseId) &&
        this.isSameAnswerRecord(historyItem, item)
      ))
    },
    async generatePolicy() {
      if (!this.policyForm.target.trim()) {
        this.$message.warning('请填写使用目标')
        return
      }
      this.policyLoading = true
      try {
        const res = await generateEthicsPolicy(this.policyForm)
        this.policyResult = this.isSuccess(res) ? res.data : null
      } finally {
        this.policyLoading = false
      }
    },
    async loadTopics() {
      try {
        const res = await getDiscussionTopics()
        this.topics = this.isSuccess(res) && Array.isArray(res.data) && res.data.length ? res.data : fallbackTopics
      } catch (error) {
        this.topics = fallbackTopics
      }
      if (!this.selectedTopic && this.topics.length) {
        this.selectTopic(this.topics[0])
      }
    },
    async selectTopic(topic) {
      this.selectedTopic = topic
      await this.loadPosts()
    },
    async loadPosts() {
      if (!this.selectedTopic) return
      this.discussionLoading = true
      try {
        const res = await getDiscussionPosts(this.selectedTopic.topicId)
        this.posts = this.isSuccess(res) && Array.isArray(res.data) ? res.data : []
      } finally {
        this.discussionLoading = false
      }
    },
    handleAttachment(file) {
      this.postForm.attachmentName = file.name
      this.postForm.attachmentFile = file.raw
    },
    removeAttachment() {
      this.postForm.attachmentName = ''
      this.postForm.attachmentUrl = ''
      this.postForm.attachmentFile = null
    },
    async submitPost() {
      if (!this.selectedTopic || !this.postForm.content.trim()) {
        this.$message.warning('请先选择议题并填写观点')
        return
      }
      this.postSubmitting = true
      try {
        if (this.postForm.attachmentFile) {
          const uploadRes = await uploadDiscussionAttachment(this.postForm.attachmentFile)
          if (this.isSuccess(uploadRes) && uploadRes.data) {
            this.postForm.attachmentName = uploadRes.data.name || this.postForm.attachmentName
            this.postForm.attachmentUrl = uploadRes.data.url || ''
          }
        }
        const res = await createDiscussionPost({
          topicId: this.selectedTopic.topicId,
          content: this.postForm.content,
          attachmentName: this.postForm.attachmentName,
          attachmentUrl: this.postForm.attachmentUrl
        })
        if (this.isSuccess(res)) {
          this.postForm = { content: '', attachmentName: '', attachmentUrl: '', attachmentFile: null }
          this.$message.success('观点已发布')
          await this.loadPosts()
        } else {
          this.$message.error(res.message || '发布失败')
        }
      } finally {
        this.postSubmitting = false
      }
    },
    async likePost(post) {
      const res = await likeDiscussionPost(post.postId)
      if (this.isSuccess(res)) {
        post.likes = res.data && res.data.likes != null ? res.data.likes : (post.likes || 0) + 1
      }
    },
    async togglePinPost(post) {
      const nextPinned = post.pinned === 1 ? 0 : 1
      const res = await pinDiscussionPost(post.postId, nextPinned)
      if (this.isSuccess(res)) {
        this.$message.success(nextPinned ? '已置顶' : '已取消置顶')
        await this.loadPosts()
      }
    },
    async hidePost(post) {
      const res = await closeDiscussionPost(post.postId)
      if (this.isSuccess(res)) {
        this.$message.success('该观点已关闭')
        await this.loadPosts()
      }
    },
    async submitReply(post) {
      const content = (this.replyDrafts[post.postId] || '').trim()
      if (!content) return
      const res = await createDiscussionReply(post.postId, { content })
      if (this.isSuccess(res)) {
        this.$set(this.replyDrafts, post.postId, '')
        await this.loadPosts()
      }
    }
  }
}
</script>

<style scoped>
.ethics-workshop {
  display: grid;
  gap: 16px;
  padding: 22px;
  border-radius: 22px;
  background:
    radial-gradient(circle at top right, rgba(245, 158, 11, 0.14), transparent 34%),
    linear-gradient(180deg, #fffdf8 0%, #ffffff 100%);
  color: #1f2d3d;
}

.workshop-head,
.detail-title-row,
.action-row,
.upload-row,
.post-item header,
.reply-editor,
.ethics-review-actions {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 12px;
}

.workshop-head {
  padding-bottom: 12px;
  border-bottom: 1px solid rgba(185, 28, 28, 0.08);
  margin-bottom: 14px;
}

.head-actions,
.post-actions {
  display: flex;
  align-items: center;
  gap: 8px;
}

.workshop-head span,
.case-list span,
.detail-title-row span,
.block-title span,
.post-item header span {
  color: #8a94a6;
  font-size: 12px;
  font-weight: 800;
  letter-spacing: 0.04em;
  text-transform: uppercase;
}

.workshop-head h3,
.case-detail h4,
.block-title strong {
  margin: 4px 0 0;
  color: #1f2d3d;
}

.workshop-head h3 {
  font-size: 20px;
}

.launcher-head {
  margin-bottom: 8px;
}

.launcher-head h3 {
  margin: 0 0 6px;
}

.launcher-copy {
  padding: 14px 16px;
  border: 1px solid #f1e4d3;
  border-radius: 16px;
  background: linear-gradient(180deg, rgba(255, 249, 241, 0.92) 0%, rgba(255, 255, 255, 0.98) 100%);
}

.launcher-copy strong {
  display: block;
  color: #1f2d3d;
  font-size: 15px;
}

.launcher-copy p {
  margin: 8px 0 0;
  color: #64748b;
  line-height: 1.65;
}

.workshop-steps,
.filter-row,
.case-layout,
.policy-workbench,
.topic-strip {
  display: grid;
  gap: 12px;
}

.workshop-steps {
  grid-template-columns: repeat(3, minmax(0, 1fr));
  margin-bottom: 4px;
}

.launcher-steps {
  margin-top: 4px;
}

.launcher-steps button {
  min-height: 176px;
}

.workshop-steps button,
.case-list button,
.topic-strip button {
  border: 1px solid #f4dfd3;
  border-radius: 16px;
  background: linear-gradient(180deg, #fff9f1 0%, #fff 100%);
  color: #1f2d3d;
  text-align: left;
  cursor: pointer;
  transition: transform 0.2s ease, box-shadow 0.2s ease, border-color 0.2s ease;
}

.workshop-steps button {
  display: grid;
  grid-template-columns: 52px minmax(0, 1fr);
  gap: 4px 14px;
  min-height: 102px;
  padding: 16px;
}

.workshop-steps button span {
  grid-row: span 2;
  display: grid;
  place-items: center;
  width: 52px;
  height: 52px;
  border-radius: 16px;
  background: linear-gradient(135deg, #b91c1c 0%, #dc2626 100%);
  color: #fff;
  font-weight: 900;
  font-size: 22px;
  box-shadow: 0 12px 24px rgba(185, 28, 28, 0.18);
}

.workshop-steps button em,
.case-list em,
.topic-strip span {
  color: #64748b;
  font-style: normal;
  line-height: 1.45;
}

.workshop-steps button.active,
.case-list button.active,
.topic-strip button.active {
  border-color: rgba(185, 28, 28, 0.52);
  background: #fff;
  box-shadow: 0 18px 36px rgba(185, 28, 28, 0.12);
  transform: translateY(-2px);
}

.workshop-steps button:hover,
.case-list button:hover,
.topic-strip button:hover {
  border-color: rgba(185, 28, 28, 0.34);
  transform: translateY(-1px);
}

.filter-row {
  grid-template-columns: repeat(4, minmax(0, 1fr)) auto;
  padding: 14px;
  border: 1px solid #edf1f7;
  border-radius: 16px;
  background: #fbfcfe;
}

.case-layout {
  grid-template-columns: 280px minmax(0, 1fr);
  align-items: start;
}

.case-list {
  display: grid;
  gap: 10px;
  align-content: start;
  max-height: 430px;
  overflow-y: auto;
  padding-right: 6px;
}

.case-list button {
  padding: 16px;
}

.case-detail,
.answer-template,
.policy-result,
.post-editor,
.post-item,
.case-list button,
.topic-strip button {
  box-shadow: 0 8px 24px rgba(15, 23, 42, 0.04);
}

.case-detail,
.answer-template,
.policy-result,
.post-editor {
  padding: 18px;
  border: 1px solid #edf2f7;
  border-radius: 16px;
  background: #fff;
}

.case-detail p,
.policy-result pre,
.post-item p {
  margin: 0;
  color: #475569;
  line-height: 1.8;
}

.detail-locked {
  margin-top: 16px;
  padding: 14px 16px;
  border-radius: 12px;
  background: #fff7ed;
  color: #9a3412;
  line-height: 1.7;
}

.case-detail dl {
  display: grid;
  gap: 8px;
  margin: 18px 0 0;
}

.case-detail dt {
  color: #b91c1c;
  font-weight: 700;
}

.case-detail dd {
  margin: 0;
  color: #475569;
  line-height: 1.8;
}

.answer-template,
.policy-workbench,
.discussion-workbench {
  display: grid;
  gap: 16px;
}

.block-title strong {
  display: block;
}

.block-title span {
  display: block;
  margin-top: 6px;
  text-transform: none;
  letter-spacing: 0;
}

.action-row {
  justify-content: flex-start;
}

.ai-feedback {
  padding: 14px 16px;
  border-radius: 12px;
  background: #eff6ff;
}

.ai-feedback strong {
  display: block;
  margin-bottom: 8px;
  color: #1d4ed8;
}

.ai-feedback p {
  margin: 0;
  color: #334155;
  line-height: 1.7;
}

.history-list {
  display: grid;
  gap: 12px;
}

.history-scroll {
  max-height: 240px;
  overflow-y: auto;
  padding-right: 6px;
}

.history-dialog-body {
  max-height: 520px;
}

.history-dialog-list {
  max-height: 520px;
  overflow-y: auto;
  padding-right: 6px;
}

.history-list > div {
  padding: 14px 16px;
  border-radius: 12px;
  background: #f8fafc;
}

.history-list strong {
  display: block;
  margin: 6px 0;
  color: #1f2d3d;
}

.history-list p {
  margin: 0;
  color: #64748b;
}

.history-list em {
  display: block;
  margin-top: 8px;
  color: #94a3b8;
  font-style: normal;
  font-size: 12px;
}

.history-item-actions {
  margin-top: 10px;
}

.policy-workbench {
  grid-template-columns: 360px minmax(0, 1fr);
}

.policy-form,
.policy-result {
  min-height: 100%;
}

.policy-result pre {
  overflow: auto;
  margin: 0;
  padding: 16px;
  border-radius: 12px;
  background: #0f172a;
  color: #e2e8f0;
  font-size: 13px;
}

.topic-strip {
  grid-template-columns: repeat(4, minmax(0, 1fr));
}

.topic-strip button,
.post-item {
  padding: 16px;
  border: 1px solid #edf2f7;
  border-radius: 16px;
  background: #fff;
}

.post-editor,
.post-list,
.reply-list {
  display: grid;
  gap: 12px;
}

.post-actions button {
  border: 0;
  background: transparent;
  color: #64748b;
  cursor: pointer;
}

.post-attachment {
  color: #2563eb;
  text-decoration: none;
}

.reply-list > div {
  display: grid;
  gap: 4px;
  padding: 10px 12px;
  border-radius: 10px;
  background: #f8fafc;
}

.reply-list strong {
  color: #1f2d3d;
}

.case-dialog-grid {
  display: grid;
  grid-template-columns: repeat(3, minmax(0, 1fr));
  gap: 12px;
}

@media (max-width: 1100px) {
  .filter-row,
  .case-layout,
  .policy-workbench,
  .topic-strip,
  .workshop-steps,
  .case-dialog-grid {
    grid-template-columns: 1fr;
  }
}

@media (max-width: 720px) {
  .workshop-head,
  .action-row,
  .upload-row,
  .post-item header,
  .reply-editor {
    flex-direction: column;
    align-items: stretch;
  }
}
</style>
