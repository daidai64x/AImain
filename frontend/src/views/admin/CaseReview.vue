<template>
  <div class="case-review-page">
    <div class="page-header">
      <h2>真实案例审核与作答评分</h2>
      <p>统一处理学生上传的真实案例审核，以及 01 识别风险案例模块的分析作答评分。</p>
    </div>

    <el-row :gutter="20" class="stats-row">
      <el-col :span="8">
        <div class="stat-card stat-pending">
          <div class="stat-value">{{ stats.pending }}</div>
          <div class="stat-label">待审核真实案例</div>
        </div>
      </el-col>
      <el-col :span="8">
        <div class="stat-card stat-approved">
          <div class="stat-value">{{ stats.approved }}</div>
          <div class="stat-label">已通过真实案例</div>
        </div>
      </el-col>
      <el-col :span="8">
        <div class="stat-card stat-rejected">
          <div class="stat-value">{{ stats.rejected }}</div>
          <div class="stat-label">已驳回真实案例</div>
        </div>
      </el-col>
    </el-row>

    <el-tabs v-model="activeTab" type="border-card" @tab-click="loadList">
      <el-tab-pane label="待审核案例" name="pending" />
      <el-tab-pane label="已通过案例" name="approved" />
      <el-tab-pane label="已驳回案例" name="rejected" />
    </el-tabs>

    <div class="review-panel">
      <div v-if="loading" class="state-block">
        <i class="el-icon-loading"></i>
        <span>正在加载真实案例...</span>
      </div>
      <div v-else-if="list.length === 0" class="state-block">
        <i class="el-icon-document-checked"></i>
        <span>当前没有相关案例</span>
      </div>
      <div v-else class="submission-list">
        <article v-for="item in list" :key="item.id" class="submission-card">
          <header class="submission-header">
            <div>
              <h3>{{ item.title }}</h3>
              <div class="submission-meta">
                <el-tag size="small" type="warning">{{ formatLawKey(item.lawKey) }}</el-tag>
                <span><i class="el-icon-user"></i>{{ item.submitterName || ('用户 ' + item.submitterId) }}</span>
                <span><i class="el-icon-time"></i>{{ formatDate(item.createTime) }}</span>
              </div>
            </div>
            <el-tag
              size="small"
              :type="item.status === 1 ? 'success' : item.status === 2 ? 'danger' : 'info'"
            >
              {{ item.status === 1 ? '已通过' : item.status === 2 ? '已驳回' : '待审核' }}
            </el-tag>
          </header>

          <div v-if="item.description" class="content-block">
            <strong>案例说明</strong>
            <p>{{ item.description }}</p>
          </div>

          <div v-if="item.url" class="content-block">
            <strong>案例链接</strong>
            <el-link :href="item.url" target="_blank" type="primary">{{ item.url }}</el-link>
          </div>

          <div v-if="item.remark" class="content-block">
            <strong>审核备注</strong>
            <p>{{ item.remark }}</p>
          </div>

          <div v-if="activeTab === 'pending'" class="submission-actions">
            <el-button type="success" size="small" :loading="item._loading" @click="approveItem(item)">
              通过
            </el-button>
            <el-button type="danger" size="small" @click="showRejectDialog(item)">
              驳回
            </el-button>
          </div>
        </article>
      </div>
    </div>

    <section class="ethics-review-panel">
      <div class="ethics-panel-head">
        <div>
          <h3>用户案例分析打分</h3>
          <p>仅展示已提交的分析作答，学生端提交后需等待管理员审核评分后才公布分数。</p>
        </div>
        <div class="ethics-panel-actions">
          <el-button size="small" type="primary" icon="el-icon-plus" @click="showCreateCaseDialog">新增分析案例</el-button>
          <el-button size="small" icon="el-icon-refresh" @click="loadEthicsAnswers">刷新</el-button>
        </div>
      </div>

      <div v-if="ethicsLoading" class="state-block">
        <i class="el-icon-loading"></i>
        <span>正在加载作答记录...</span>
      </div>
      <div v-else-if="ethicsAnswers.length === 0" class="state-block">
        <i class="el-icon-document-checked"></i>
        <span>暂无待评分作答</span>
      </div>
      <div v-else class="ethics-review-list">
        <div class="ethics-review-tabs">
          <button type="button" :class="{ active: ethicsReviewTab === 'pending' }" @click="ethicsReviewTab = 'pending'">
            未评分
            <span>{{ pendingEthicsAnswers.length }}</span>
          </button>
          <button type="button" :class="{ active: ethicsReviewTab === 'reviewed' }" @click="ethicsReviewTab = 'reviewed'">
            已评分
            <span>{{ reviewedEthicsAnswers.length }}</span>
          </button>
        </div>

        <article v-for="item in filteredEthicsAnswers" :key="item.answerId" class="ethics-review-card">
          <header class="ethics-review-title">
            <div>
              <h4>{{ item.userName || '匿名用户' }}</h4>
              <p>案例 ID {{ item.caseId }} · {{ formatDate(item.updateTime || item.createTime) }}</p>
            </div>
            <el-tag :type="item.score == null ? 'warning' : 'success'" size="small">
              {{ item.score == null ? '待评分' : ('已评分 ' + item.score + ' 分') }}
            </el-tag>
          </header>

          <div class="ethics-answer-block">
            <strong>风险点</strong>
            <p>{{ item.riskPoints || '-' }}</p>
          </div>
          <div class="ethics-answer-block">
            <strong>危害</strong>
            <p>{{ item.harms || '-' }}</p>
          </div>
          <div class="ethics-answer-block">
            <strong>法律依据</strong>
            <p>{{ item.legalBasis || '-' }}</p>
          </div>
          <div class="ethics-answer-block">
            <strong>责任主体</strong>
            <p>{{ item.responsibilitySubjects || '-' }}</p>
          </div>
          <div class="ethics-answer-block">
            <strong>整改方案</strong>
            <p>{{ item.rectification || '-' }}</p>
          </div>
          <div v-if="item.aiFeedback" class="ethics-answer-block ethics-ai-feedback">
            <strong>AI 辅助提示</strong>
            <p>{{ item.aiFeedback }}</p>
          </div>

          <div class="ethics-review-actions">
            <el-input-number v-model="item.reviewScore" :min="0" :max="100" size="small" />
            <el-input v-model="item.reviewComment" size="small" placeholder="填写批注评语" />
            <el-button type="primary" size="small" :loading="item.reviewLoading" @click="submitEthicsReview(item)">
              提交评分
            </el-button>
          </div>
        </article>
        <div v-if="filteredEthicsAnswers.length === 0" class="state-block inline-state">
          <i class="el-icon-document-checked"></i>
          <span>{{ ethicsReviewTab === 'pending' ? '暂无未评分作答' : '暂无已评分作答' }}</span>
        </div>
      </div>
    </section>

    <el-dialog title="驳回真实案例" :visible.sync="rejectDialogVisible" width="420px">
      <el-input
        v-model="rejectRemark"
        type="textarea"
        :rows="4"
        placeholder="请填写驳回原因，方便学生修改后重新提交"
      />
      <span slot="footer">
        <el-button @click="rejectDialogVisible = false">取消</el-button>
        <el-button type="danger" :loading="rejecting" @click="rejectItem">确认驳回</el-button>
      </span>
    </el-dialog>

    <el-dialog title="新增分析案例" :visible.sync="createCaseVisible" width="640px" :close-on-click-modal="false">
      <div v-if="!generatedCase" class="create-case-step1">
        <p style="margin:0 0 16px;color:#64748b;">请选择案例属性，系统将自动生成一个结构化案例。</p>
        <el-form label-width="80px" size="small">
          <el-form-item label="风险类型">
            <el-select v-model="caseOptions.riskType" placeholder="请选择风险类型" style="width:100%">
              <el-option v-for="item in riskTypes" :key="item" :label="item" :value="item" />
            </el-select>
          </el-form-item>
          <el-form-item label="行业">
            <el-select v-model="caseOptions.industry" placeholder="请选择行业" style="width:100%">
              <el-option v-for="item in industries" :key="item" :label="item" :value="item" />
            </el-select>
          </el-form-item>
          <el-form-item label="难度">
            <el-select v-model="caseOptions.difficulty" placeholder="请选择难度" style="width:100%">
              <el-option v-for="item in difficulties" :key="item" :label="item" :value="item" />
            </el-select>
          </el-form-item>
        </el-form>
      </div>
      <div v-else class="create-case-step2">
        <el-alert title="案例已生成，您可以编辑后再发布" type="success" :closable="false" style="margin-bottom:16px" />
        <el-form label-position="top" size="small">
          <el-form-item label="案例标题">
            <el-input v-model="generatedCase.title" />
          </el-form-item>
          <el-row :gutter="12">
            <el-col :span="8">
              <el-form-item label="风险类型">
                <el-select v-model="generatedCase.riskType" style="width:100%">
                  <el-option v-for="item in riskTypes" :key="item" :label="item" :value="item" />
                </el-select>
              </el-form-item>
            </el-col>
            <el-col :span="8">
              <el-form-item label="行业">
                <el-select v-model="generatedCase.industry" style="width:100%">
                  <el-option v-for="item in industries" :key="item" :label="item" :value="item" />
                </el-select>
              </el-form-item>
            </el-col>
            <el-col :span="8">
              <el-form-item label="难度">
                <el-select v-model="generatedCase.difficulty" style="width:100%">
                  <el-option v-for="item in difficulties" :key="item" :label="item" :value="item" />
                </el-select>
              </el-form-item>
            </el-col>
          </el-row>
          <el-form-item label="分类标签">
            <el-input v-model="generatedCase.tags" placeholder="多个标签用逗号分隔" />
          </el-form-item>
          <el-form-item label="场景描述">
            <el-input v-model="generatedCase.scenario" type="textarea" :rows="3" />
          </el-form-item>
          <el-form-item label="风险点">
            <el-input v-model="generatedCase.riskPoints" type="textarea" :rows="2" />
          </el-form-item>
          <el-form-item label="涉及法律">
            <el-input v-model="generatedCase.laws" type="textarea" :rows="2" />
          </el-form-item>
          <el-form-item label="后果影响">
            <el-input v-model="generatedCase.consequences" type="textarea" :rows="2" />
          </el-form-item>
          <el-form-item label="核心关键词">
            <el-input v-model="generatedCase.coreKeywords" placeholder="多个关键词用逗号分隔" />
          </el-form-item>
        </el-form>
      </div>
      <span slot="footer">
        <el-button @click="closeCreateCaseDialog">取消</el-button>
        <el-button v-if="!generatedCase" type="primary" :loading="generating" @click="generateCase">生成案例</el-button>
        <el-button v-else type="primary" :loading="publishing" @click="publishCase">发布</el-button>
      </span>
    </el-dialog>
  </div>
</template>

<script>
import api from '@/api'
import { getEthicsAnswerReviews, reviewEthicsAnswer, saveEthicsCase } from '@/api/ethics'

export default {
  name: 'CaseReview',
  data() {
    return {
      activeTab: 'pending',
      loading: false,
      list: [],
      stats: {
        pending: 0,
        approved: 0,
        rejected: 0
      },
      rejectDialogVisible: false,
      rejectRemark: '',
      rejecting: false,
      currentItem: null,
      ethicsLoading: false,
      ethicsAnswers: [],
      ethicsReviewTab: 'pending',
      createCaseVisible: false,
      generating: false,
      publishing: false,
      generatedCase: null,
      caseOptions: {
        riskType: '',
        industry: '',
        difficulty: ''
      },
      riskTypes: ['隐私', '公平性', '版权', '学术诚信', '深度伪造', '数据安全'],
      industries: ['教育', '医疗', '金融', '企业', '媒体', '公共服务'],
      difficulties: ['低', '中', '高']
    }
  },
  computed: {
    pendingEthicsAnswers() {
      return this.ethicsAnswers.filter(item => item.score == null)
    },
    reviewedEthicsAnswers() {
      return this.ethicsAnswers.filter(item => item.score != null)
    },
    filteredEthicsAnswers() {
      return this.ethicsReviewTab === 'reviewed' ? this.reviewedEthicsAnswers : this.pendingEthicsAnswers
    }
  },
  mounted() {
    this.loadStats()
    this.loadList()
    this.loadEthicsAnswers()
  },
  methods: {
    isSuccess(res) {
      return res && (res.code === 200 || res.code === 0)
    },
    formatLawKey(lawKey) {
      const map = {
        'real-case': '真实案例',
        privacy: '隐私保护',
        'data-security': '数据安全',
        'cyber-security': '网络安全',
        copyright: '版权合规'
      }
      return map[lawKey] || lawKey || '真实案例'
    },
    async loadStats() {
      try {
        const res = await api.lawCase.getStats()
        if (this.isSuccess(res)) {
          this.stats = res.data || this.stats
        }
      } catch (error) {
        console.error('load law case stats failed:', error)
      }
    },
    async loadList() {
      this.loading = true
      try {
        let res
        if (this.activeTab === 'pending') {
          res = await api.lawCase.getPendingCases()
        } else if (this.activeTab === 'approved') {
          res = await api.lawCase.getApprovedCaseSubmissions()
        } else {
          res = await api.lawCase.getRejectedCases()
        }
        this.list = this.isSuccess(res) && Array.isArray(res.data)
          ? res.data.map(item => ({ ...item, _loading: false }))
          : []
      } catch (error) {
        console.error('load law case list failed:', error)
        this.list = []
        this.$message.error('真实案例列表加载失败')
      } finally {
        this.loading = false
      }
    },
    async approveItem(item) {
      item._loading = true
      try {
        const res = await api.lawCase.approveCase(item.id, '')
        if (this.isSuccess(res)) {
          this.$message.success('案例已审核通过')
          await Promise.all([this.loadStats(), this.loadList()])
        } else {
          this.$message.error(res.message || '审核失败')
        }
      } catch (error) {
        this.$message.error('审核失败')
      } finally {
        item._loading = false
      }
    },
    showRejectDialog(item) {
      this.currentItem = item
      this.rejectRemark = ''
      this.rejectDialogVisible = true
    },
    async rejectItem() {
      if (!this.currentItem) return
      this.rejecting = true
      try {
        const res = await api.lawCase.rejectCase(this.currentItem.id, this.rejectRemark)
        if (this.isSuccess(res)) {
          this.$message.success('案例已驳回')
          this.rejectDialogVisible = false
          await Promise.all([this.loadStats(), this.loadList()])
        } else {
          this.$message.error(res.message || '驳回失败')
        }
      } catch (error) {
        this.$message.error('驳回失败')
      } finally {
        this.rejecting = false
      }
    },
    async loadEthicsAnswers() {
      this.ethicsLoading = true
      try {
        const res = await getEthicsAnswerReviews()
        const list = this.isSuccess(res) && Array.isArray(res.data) ? res.data : []
        this.ethicsAnswers = list.map(item => ({
          ...item,
          reviewScore: item.score == null ? 85 : item.score,
          reviewComment: item.comment || '',
          reviewLoading: false
        }))
      } catch (error) {
        console.error('load ethics answers failed:', error)
        this.ethicsAnswers = []
        this.$message.error('作答记录加载失败')
      } finally {
        this.ethicsLoading = false
      }
    },
    async submitEthicsReview(item) {
      item.reviewLoading = true
      try {
        const res = await reviewEthicsAnswer(item.answerId, {
          score: item.reviewScore,
          comment: item.reviewComment
        })
        if (this.isSuccess(res)) {
          item.score = item.reviewScore
          item.comment = item.reviewComment
          this.$message.success('评分已提交')
        } else {
          this.$message.error(res.message || '评分失败')
        }
      } catch (error) {
        this.$message.error('评分失败')
      } finally {
        item.reviewLoading = false
      }
    },
    formatDate(value) {
      if (!value) return '-'
      const date = new Date(value)
      if (Number.isNaN(date.getTime())) return value
      const yyyy = date.getFullYear()
      const mm = String(date.getMonth() + 1).padStart(2, '0')
      const dd = String(date.getDate()).padStart(2, '0')
      const hh = String(date.getHours()).padStart(2, '0')
      const mi = String(date.getMinutes()).padStart(2, '0')
      return `${yyyy}/${mm}/${dd} ${hh}:${mi}`
    },
    showCreateCaseDialog() {
      this.createCaseVisible = true
      this.generatedCase = null
      this.caseOptions = { riskType: '', industry: '', difficulty: '' }
    },
    closeCreateCaseDialog() {
      this.createCaseVisible = false
      this.generatedCase = null
    },
    generateCase() {
      const { riskType, industry, difficulty } = this.caseOptions
      if (!riskType || !industry || !difficulty) {
        this.$message.warning('请完整选择风险类型、行业和难度')
        return
      }
      this.generating = true
      setTimeout(() => {
        this.generatedCase = this.buildCaseContent(riskType, industry, difficulty)
        this.generating = false
      }, 600)
    },
    buildCaseContent(riskType, industry, difficulty) {
      const templates = {
        '隐私': {
          titles: {
            '教育': '课堂智能批改系统暴露学生作文隐私',
            '医疗': 'AI问诊平台泄露患者病历信息',
            '金融': '信贷风控模型违规采集用户通讯录',
            '企业': '员工行为监控系统过度收集个人数据',
            '媒体': '个性化推荐算法泄露用户浏览偏好',
            '公共服务': '政务AI助手未授权调用市民生物信息'
          },
          scenarios: {
            '教育': '某教育机构部署AI作文批改系统，系统自动将学生作文上传至云端进行分析。由于系统未对学生姓名、学号等敏感信息进行脱敏处理，导致大量学生个人信息及作文内容被第三方爬取并在网络上公开传播。',
            '医疗': '某互联网医疗平台使用AI辅助问诊，患者在平台填写的病史、检查结果、用药记录等敏感信息被系统以明文形式存储。平台数据库安全防护不足，导致数十万条患者病历信息泄露并在暗网出售。',
            '金融': '某消费金融公司为训练风控模型，在未经用户明确同意的情况下，通过App静默采集用户通讯录、通话记录、短信内容等敏感信息。大量用户的社交关系数据被模型训练使用，并用于关联授信决策。',
            '企业': '某科技企业部署基于AI的员工行为监控系统，通过电脑摄像头、键盘记录、邮件内容分析等手段，全天候收集员工个人数据。系统甚至记录了员工在非工作时间的电脑使用情况，严重侵犯员工隐私权。',
            '媒体': '某新闻资讯平台使用个性化推荐算法，系统通过分析用户的阅读历史、停留时长、点击行为等，建立了极为详细的用户兴趣画像。该画像数据在未经用户同意的情况下被共享给广告合作伙伴，导致用户收到大量精准但令人不安的广告推送。',
            '公共服务': '某城市政务服务大厅引入AI人脸识别系统用于业务办理。系统在用户未被告知的情况下，将采集的人脸数据用于其他场景的身份核验，并将数据存储在缺乏有效防护的本地服务器中。'
          },
          riskPoints: '未经充分告知和授权收集敏感个人信息；数据存储和传输过程缺乏有效加密和脱敏措施；第三方共享机制不透明，用户无法有效控制自身数据的使用范围。',
          laws: '《个人信息保护法》第13条（告知-同意原则）、第28条（敏感个人信息处理规则）；《网络安全法》第40条（网络运营者信息保护义务）。',
          consequences: '个人信息大规模泄露，受害者面临电信诈骗、精准营销骚扰、人格尊严受损等风险；企业面临行政处罚、用户集体诉讼和品牌信任危机。'
        },
        '公平性': {
          titles: {
            '教育': 'AI招生系统对特定地区考生设置隐性门槛',
            '医疗': '疾病预测模型对少数族裔群体准确率显著偏低',
            '金融': '算法信贷审批对女性申请人设置更高利率',
            '企业': '智能招聘系统过滤特定年龄段求职者简历',
            '媒体': '内容审核算法对特定方言视频误判率过高',
            '公共服务': '社会保障资格审核算法排斥灵活就业群体'
          },
          scenarios: {
            '教育': '某知名高校引入AI辅助招生系统，系统基于历年录取数据训练。由于历史数据中存在对农村地区、非重点中学学生的隐性偏见，模型学会了将"学校所在地区GDP""学校类型"等作为重要预测特征，导致农村考生录取概率系统性低于城市考生。',
            '医疗': '某医院部署基于深度学习的心脏病风险预测模型，模型在白人患者数据上训练充分，但在非裔、亚裔患者群体上的训练样本严重不足。临床实践中，该模型对非裔患者的心肌梗死风险持续低估，导致延误治疗。',
            '金融': '某互联网银行使用机器学习模型进行信贷审批和利率定价。模型从历史数据中学到了"女性借款人平均收入较低"的统计关联，在控制其他变量后，仍对女性申请人给出显著更高的利率报价。',
            '企业': '某大型企业引入AI简历筛选系统，系统基于历史录用数据训练。由于公司历史上35岁以上员工占比较低，模型将"年龄"作为负向特征，系统性地降低了中年求职者的简历通过概率。',
            '媒体': '某短视频平台的内容审核算法主要基于普通话语料训练。平台用户上传的大量方言（如粤语、闽南语、西南官话）视频被算法错误识别为"违规内容"，导致特定方言区创作者的账号被频繁限流或封禁。',
            '公共服务': '某城市使用算法审核公租房申请资格，系统将"连续稳定社保缴纳记录"作为核心准入条件。由于灵活就业者、新业态从业者（如网约车司机、外卖骑手）的社保缴纳记录不连续，该群体被系统性排斥在保障范围之外。'
          },
          riskPoints: '训练数据存在历史偏见，模型继承了人类社会固有的歧视性模式；特征工程无意中引入了代理变量（如邮政编码代理种族、学校类型代理家庭背景）；模型缺乏对公平性指标的系统性评估和监控机制。',
          laws: '《个人信息保护法》第24条（自动化决策的公平性义务）；《民法典》第109条（平等权保护）；相关法律对反就业歧视、反消费歧视的规定。',
          consequences: '特定群体遭受系统性不公平待遇，社会不平等被技术放大；企业面临歧视诉讼、监管调查和公众舆论危机；算法信任受损，影响技术普惠价值的实现。'
        },
        '版权': {
          titles: {
            '教育': 'AI教案生成工具未经授权使用名师授课内容',
            '医疗': '医学影像AI训练数据集包含大量未授权病例图片',
            '金融': '智能研报系统直接引用分析师原创观点未标注',
            '企业': 'AI设计工具盗用设计师原创素材生成商用图案',
            '媒体': 'AI新闻写作平台洗稿原创报道规避版权审查',
            '公共服务': '政府AI宣传系统使用未授权摄影师城市风光图'
          },
          scenarios: {
            '教育': '某在线教育平台推出AI教案生成工具，用户输入课程主题后系统自动生成完整教案。经调查，该工具在训练阶段抓取了大量知名教师的公开课视频、博客文章和出版教材内容，未经原作者授权即将其纳入训练数据并用于生成相似内容。',
            '医疗': '某医学影像诊断AI公司在构建训练数据集时，从互联网公开渠道下载了大量医学影像图片，包括放射科医生个人博客分享的典型病例、医学期刊论文中的配图等。这些图片的使用未获得原作者或患者的授权。',
            '金融': '某金融科技公司开发的智能研报生成系统，在撰写行业分析报告时，系统自动从多家券商的研究报告中提取核心观点、数据图表和预测结论，但未对引用内容进行明确标注，导致原创分析师的智力成果被隐性挪用。',
            '企业': '某电商平台推出AI图案设计工具，商家输入关键词即可获得商用图案。多位设计师发现，该工具生成的图案与其原创设计高度相似，经技术溯源发现平台在训练阶段未经授权使用了设计师上传至社交媒体的作品。',
            '媒体': '某自媒体平台使用AI新闻写作工具批量生成热点文章。该工具通过改写、同义替换、段落重组等方式"洗稿"原创新闻报道，规避了简单的文本查重机制，但核心事实框架和叙事结构仍与原文高度一致。',
            '公共服务': '某城市宣传部门使用AI图像生成系统制作城市形象宣传海报。系统在生成背景图时，直接使用了当地摄影师发布在社交平台上的城市风光摄影作品，且未标注来源或获得授权。'
          },
          riskPoints: '模型训练阶段大规模未经授权使用受版权保护的作品；生成内容与原作品在表达形式上构成实质性相似；平台未建立有效的版权审查和授权管理机制；用户对AI生成内容的版权归属缺乏清晰认知。',
          laws: '《著作权法》第3条（作品定义）、第24条（合理使用）、第52条（侵权责任）；《民法典》第123条（知识产权客体）。',
          consequences: '原创作者的经济利益和署名权受损，创作积极性受挫；平台面临版权侵权诉讼、行政处罚和行业声誉损失；公众对AI创作合法性的信任下降。'
        },
        '学术诚信': {
          titles: {
            '教育': '大学生使用AI代写毕业论文通过查重检测',
            '医疗': '科研人员使用AI伪造实验数据发表SCI论文',
            '金融': '分析师使用AI编造调研数据撰写行业报告',
            '企业': '工程师使用AI生成虚假测试报告通过验收',
            '媒体': '记者使用AI捏造采访内容制造热点新闻',
            '公共服务': '公职人员使用AI杜撰政策评估数据应付检查'
          },
          scenarios: {
            '教育': '某高校多名学生在撰写毕业论文时，使用大型语言模型直接生成论文的文献综述、研究方法和结论部分。学生对AI输出内容仅进行少量修改和格式调整，即提交至查重系统。由于AI生成文本的原创性较高，传统查重系统未能有效识别。',
            '医疗': '某医学院研究生在导师压力下，使用AI工具生成了部分实验数据。AI根据输入的实验设计和预期结果，生成了符合统计学规律的虚假数据集，并据此撰写了SCI论文。审稿人和期刊编辑未能识别数据异常。',
            '金融': '某证券研究所分析师为赶制行业深度报告，使用AI工具根据公开信息和历史数据"推演"了部分关键调研数据，包括市场份额、增长率预测等。这些数据在报告中呈现为实地调研结果，误导了投资者决策。',
            '企业': '某软件外包公司为证明系统性能达标，使用AI工具生成了压力测试报告中的部分性能数据。AI根据系统规格书和行业基准，生成了看似合理但实际未经真实测试验证的数据，导致客户在后续使用中发现了严重性能问题。',
            '媒体': '某自媒体记者为追求流量，使用AI工具生成了一篇关于某社会热点事件的"深度调查报道"。报道中包含了大量捏造的采访对话、当事人陈述和数据引用，在社交媒体上引发广泛传播后才被证实为虚假内容。',
            '公共服务': '某基层政府部门在准备年度政策评估报告时，使用AI工具根据政策文件和历史数据"补充"了部分实施效果数据。这些数据在后续上级审计中被发现与实际监测数据存在显著偏差。'
          },
          riskPoints: 'AI生成内容的真实性和准确性缺乏有效验证机制；学术和职业评价体系对AI辅助创作的边界规定不明确；传统检测工具难以识别高质量的AI生成虚假内容；使用者对AI输出的过度信任导致缺乏必要的人工复核。',
          laws: '《学位法》第37条（学术不端处理）；《科学技术进步法》第67条（科研诚信）；《刑法》第280条之一（伪造、变造、买卖国家机关公文、证件、印章罪相关精神）。',
          consequences: '学术声誉和职业信誉严重受损，学位被撤销或职业资格被取消；相关决策基于错误信息导致实际损失；公众对学术研究和专业服务的信任度下降。'
        },
        '深度伪造': {
          titles: {
            '教育': '深度伪造校长讲话视频传播虚假招生政策',
            '医疗': 'AI伪造专家会诊视频推销虚假保健品',
            '金融': '深度伪造CEO发言视频操纵公司股价',
            '企业': 'AI合成竞争对手高管言论破坏商业信誉',
            '媒体': '伪造政府官员讲话视频煽动社会对立',
            '公共服务': '深度伪造执法人员视频误导公众认知'
          },
          scenarios: {
            '教育': '某高考前夕，一段"某重点高中校长宣布扩招政策"的视频在家长群中广泛传播。经调查，该视频系使用深度伪造技术制作，视频中校长的面部表情、口型与声音均由AI合成，内容纯属虚构，导致大量考生家长基于错误信息调整志愿填报策略。',
            '医疗': '某短视频平台上出现大量"三甲医院专家推荐某保健品"的视频内容。这些视频使用深度伪造技术将专家的真实访谈片段与虚假推荐内容拼接合成，专家实际上从未推荐过相关产品，但逼真的视频使大量老年患者上当受骗。',
            '金融': '某上市公司股价出现异常波动，起因是一段"公司CEO在内部会议上宣布重大利好"的视频在投资者社群传播。该视频使用深度伪造技术合成，CEO的面部表情和声音高度逼真。部分投资者在未能核实真伪的情况下大量买入，造成投资损失。',
            '企业': '某科技公司发布的新产品发布会上，竞争对手利用深度伪造技术制作了该公司CTO"承认产品存在重大安全漏洞"的视频，并通过水军账号在社交媒体扩散。该视频对公司产品口碑造成了短期冲击。',
            '媒体': '某社会敏感事件发生后，网络上出现多段"政府官员表态"的视频，内容涉及对事件的定性和处理决定。这些视频使用深度伪造技术制作，与政府的真实立场相悖，但在情绪激动的网民中被大量转发，加剧了社会对立。',
            '公共服务': '某交通执法事件中，一段"执法人员承认程序违规"的视频在社交媒体上传播。该视频使用深度伪造技术篡改了原始执法记录仪画面，将执法人员的正常执法对话替换为虚假"认错"内容，误导了公众对事件的认知。'
          },
          riskPoints: '深度伪造技术的使用门槛持续降低，普通用户即可制作高逼真度的虚假音视频；现有内容审核系统对深度伪造内容的识别能力不足；深度伪造内容的传播速度远超辟谣速度，造成"真相跑不过谣言"的困境。',
          laws: '《刑法》第291条之一（编造、故意传播虚假信息罪）；《网络安全法》第12条（禁止传播虚假信息）；《民法典》第1019条（肖像权保护）；《互联网信息服务深度合成管理规定》。',
          consequences: '个人名誉和社会信任严重受损；金融市场、公共决策和社会稳定受到冲击；公众对音视频证据的真实性产生普遍怀疑，侵蚀社会信任基础。'
        },
        '数据安全': {
          titles: {
            '教育': '智慧校园平台被入侵导致师生数据批量泄露',
            '医疗': '医院PACS系统漏洞导致患者影像数据外泄',
            '金融': '量化交易系统API密钥泄露引发异常交易',
            '企业': '供应链协同平台遭勒索病毒攻击数据被加密',
            '媒体': '用户行为分析数据库配置错误公开暴露',
            '公共服务': '政务数据交换平台接口未授权访问遭爬取'
          },
          scenarios: {
            '教育': '某市智慧教育平台统一管理全市中小学生的学籍信息、成绩数据、家庭住址和家长联系方式。平台存在未修复的SQL注入漏洞，攻击者利用该漏洞批量导出数十万条师生敏感信息并在暗网出售。',
            '医疗': '某三甲医院医学影像存档与通信系统（PACS）的存储服务器配置了公网访问权限且未设置有效的身份验证机制。安全研究人员发现该服务器可通过互联网直接访问，其中存储的数百万张患者CT、MRI影像可被任意下载。',
            '金融': '某量化投资团队将交易系统的API密钥硬编码在开源代码库中并上传至GitHub。密钥被自动化爬虫程序扫描发现后，攻击者在交易时段使用该密钥执行了大量异常交易指令，造成显著交易损失。',
            '企业': '某制造业企业的供应链协同平台遭受勒索病毒攻击，平台中存储的供应商报价、采购合同、设计图纸等核心商业数据被加密。攻击者要求支付高额赎金，企业被迫中断供应链协作数周。',
            '媒体': '某内容平台的用户行为分析数据库（Elasticsearch）因配置错误，未设置访问密码即暴露在互联网上。安全研究者发现该数据库包含数亿条用户的阅读历史、搜索记录、兴趣标签等敏感行为数据。',
            '公共服务': '某省级政务数据交换平台提供数据查询接口供各部门调用，但接口缺乏有效的访问控制和频率限制。某技术爱好者发现可通过遍历参数批量获取平台中的企业注册信息、行政处罚记录等政务数据。'
          },
          riskPoints: '系统存在已知但未及时修复的安全漏洞；数据库和存储服务的访问控制配置不当；密钥和凭证管理不规范，敏感信息硬编码或明文存储；缺乏有效的数据安全监测和应急响应机制。',
          laws: '《数据安全法》第27条（数据安全保护义务）、第29条（风险监测与应急处置）；《网络安全法》第21条（网络安全等级保护制度）；《个人信息保护法》第51条（个人信息处理者安全保障义务）。',
          consequences: '大规模敏感数据泄露，受害者面临电信诈骗、身份冒用、精准诈骗等风险；关键业务系统中断，造成直接经济损失；企业面临行政处罚、监管调查和集体诉讼；国家安全相关数据外泄可能危及公共利益。'
        }
      }
      const t = templates[riskType]
      const scenarioText = t.scenarios[industry] || t.scenarios['教育']
      const titleText = t.titles[industry] || t.titles['教育']
      const tagMap = {
        '隐私': '个人信息保护,数据脱敏,知情同意',
        '公平性': '算法偏见,数据公平,平等权',
        '版权': '著作权侵权,训练数据授权,AIGC版权',
        '学术诚信': '学术不端,数据造假,AI代写',
        '深度伪造': '虚假信息,肖像权,音视频伪造',
        '数据安全': '数据泄露,系统漏洞,勒索病毒'
      }
      const kwMap = {
        '隐私': '个人信息,敏感数据,隐私计算,最小必要原则',
        '公平性': '算法公平,代表性偏见,公平性评估,平等保护',
        '版权': '作品授权,合理使用,实质性相似,侵权责任',
        '学术诚信': '学术规范,数据真实性,AI辅助边界,检测机制',
        '深度伪造': '深度合成,虚假信息识别,技术检测,平台责任',
        '数据安全': '数据分级,访问控制,加密存储,安全审计'
      }
      return {
        title: titleText,
        riskType,
        industry,
        difficulty,
        tags: tagMap[riskType] || '',
        scenario: scenarioText,
        riskPoints: t.riskPoints,
        laws: t.laws,
        consequences: t.consequences,
        coreKeywords: kwMap[riskType] || ''
      }
    },
    async publishCase() {
      if (!this.generatedCase.title) {
        this.$message.warning('请填写案例标题')
        return
      }
      this.publishing = true
      try {
        const res = await saveEthicsCase(this.generatedCase)
        if (res && (res.code === 200 || res.code === 0)) {
          this.$message.success('案例已发布成功')
          this.closeCreateCaseDialog()
        } else {
          this.$message.error(res.message || '发布失败')
        }
      } catch (error) {
        this.$message.error('发布失败')
      } finally {
        this.publishing = false
      }
    }
  }
}
</script>

<style scoped>
.case-review-page {
  display: grid;
  gap: 20px;
}

.page-header h2 {
  margin: 0 0 8px;
  color: #1f2d3d;
  font-size: 26px;
}

.page-header p {
  margin: 0;
  color: #64748b;
}

.stats-row {
  margin: 0;
}

.stat-card,
.review-panel,
.ethics-review-panel {
  border: 1px solid #ebeef5;
  border-radius: 12px;
  background: #fff;
  box-shadow: 0 8px 24px rgba(15, 23, 42, 0.05);
}

.stat-card {
  padding: 22px;
  text-align: center;
  border-top: 3px solid #dcdfe6;
}

.stat-pending {
  border-top-color: #e6a23c;
}

.stat-approved {
  border-top-color: #67c23a;
}

.stat-rejected {
  border-top-color: #f56c6c;
}

.stat-value {
  color: #1f2d3d;
  font-size: 34px;
  font-weight: 700;
  line-height: 1;
}

.stat-label {
  margin-top: 10px;
  color: #64748b;
  font-size: 14px;
}

.review-panel {
  padding: 18px 20px;
}

.state-block {
  display: grid;
  place-items: center;
  gap: 10px;
  min-height: 180px;
  color: #94a3b8;
}

.state-block i {
  font-size: 36px;
}

.submission-list,
.ethics-review-list {
  display: grid;
  gap: 16px;
}

.ethics-review-tabs {
  display: flex;
  gap: 12px;
}

.ethics-review-tabs button {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  padding: 10px 16px;
  border: 1px solid #dbe5f0;
  border-radius: 999px;
  background: #fff;
  color: #64748b;
  cursor: pointer;
  transition: all 0.2s ease;
}

.ethics-review-tabs button span {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  min-width: 24px;
  height: 24px;
  padding: 0 8px;
  border-radius: 999px;
  background: #eef2f7;
  color: #1f2d3d;
  font-size: 12px;
  font-weight: 700;
}

.ethics-review-tabs button.active {
  border-color: #409eff;
  background: #ecf5ff;
  color: #409eff;
}

.submission-card,
.ethics-review-card {
  padding: 18px;
  border: 1px solid #edf2f7;
  border-radius: 12px;
  background: #fffdf9;
}

.submission-header,
.ethics-review-title,
.submission-actions,
.ethics-review-actions,
.ethics-panel-head {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 12px;
}

.submission-header {
  align-items: flex-start;
}

.submission-header h3,
.ethics-review-title h4 {
  margin: 0 0 8px;
  color: #1f2d3d;
}

.submission-meta {
  display: flex;
  flex-wrap: wrap;
  gap: 12px;
  color: #64748b;
  font-size: 13px;
}

.submission-meta i {
  margin-right: 4px;
}

.content-block,
.ethics-answer-block {
  margin-top: 14px;
}

.content-block strong,
.ethics-answer-block strong {
  display: block;
  margin-bottom: 6px;
  color: #94a3b8;
  font-size: 13px;
}

.content-block p,
.ethics-answer-block p {
  margin: 0;
  color: #334155;
  line-height: 1.75;
}

.submission-actions,
.ethics-review-actions {
  margin-top: 18px;
  justify-content: flex-end;
}

.ethics-review-panel {
  padding: 20px;
}

.ethics-panel-head {
  margin-bottom: 18px;
  align-items: flex-start;
}

.ethics-panel-actions {
  display: flex;
  align-items: center;
  gap: 10px;
  flex-shrink: 0;
}

.create-case-step1,
.create-case-step2 {
  max-height: 520px;
  overflow-y: auto;
}

.ethics-panel-head h3 {
  margin: 0 0 8px;
  color: #1f2d3d;
  font-size: 22px;
}

.ethics-panel-head p,
.ethics-review-title p {
  margin: 0;
  color: #64748b;
}

.ethics-ai-feedback {
  padding: 12px 14px;
  border-radius: 10px;
  background: #fff7ed;
}

.inline-state {
  min-height: 120px;
}

@media (max-width: 900px) {
  .submission-header,
  .ethics-review-title,
  .ethics-panel-head,
  .submission-actions,
  .ethics-review-actions {
    flex-direction: column;
    align-items: stretch;
  }

  .ethics-review-tabs {
    flex-direction: column;
  }
}
</style>
