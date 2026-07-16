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
  'safety-integrity': ['AI辅助边界', '明确课程作业中 AI 辅助、个人原创和学术诚信的边界。'],
  'app-prompt-design': ['提示词设计', '用清晰上下文、约束和示例提高 AI 输出质量。'],
  'app-tool-match': ['AI 工具匹配', '根据写作、编程、绘图、翻译等任务选择合适工具。'],
  'app-output-verify': ['AI 输出校验', '检查事实准确性、逻辑一致性和引用可靠性。'],
  'app-learning-flow': ['AI 辅助学习流程', '把 AI 工具融入预习、练习、复盘和项目制作。'],
  'app-genai-principle': ['生成式 AI 工作原理', '理解 AI 如何根据输入模式生成文本、图像和代码。'],
  'app-model-select': ['AI 模型差异与选择', '了解不同 AI 模型的能力边界、适用场景和局限。'],
  'app-io-format': ['AI 输入输出格式', '掌握各工具支持的文件类型、长度限制和处理方式。'],
  'app-human-ai-collab': ['人机协作思维模式', '理解人负责判断、AI 负责生成的基本协作框架。'],
  'app-task-decompose': ['问题拆解与任务分解', '将复杂学习任务拆分为 AI 可辅助执行的子任务。'],
  'app-iterate-optimize': ['多轮迭代优化策略', '通过追问、修正和细化来逐步优化 AI 输出质量。'],
  'app-quality-eval': ['AI 输出质量评估框架', '建立准确性、完整性、相关性三维评判标准。'],
  'app-multi-tool': ['多工具组合使用思路', '串联对话、绘图、文档等工具完成复杂工作流。'],
  'app-academic-integrity': ['AI 辅助与学术诚信边界', '明确课程作业中使用 AI 的合理范围与标注规范。'],
  'app-credibility': ['AI 信息可信度判断', '识别 AI 生成内容中的事实错误、逻辑漏洞和幻觉。'],
  'app-safety-awareness': ['AI 工具安全使用意识', '了解数据隐私保护、敏感信息回避的基本原则。'],
  'app-metacognition': ['AI 学习反思与元认知', '评估 AI 对自己学习效率、深度和自主性的影响。']
}

const APP_KNOWLEDGE_DETAIL = {
  'app-prompt-design': {
    question: '如何设计有效的提示词来提高 AI 输出质量？',
    intro: '提示词设计是使用 AI 工具最核心的技能。好的提示词能让 AI 准确理解你的意图，输出高质量的结果；差的提示词则会导致答非所问、内容空洞或格式混乱。本模块将帮助你掌握提示词的结构化设计方法，学会用上下文、约束条件和示例来引导 AI 生成你真正需要的内容。',
    compareTitle: '提示词设计的核心要素',
    compare: [
      { label: '明确上下文', value: '告诉 AI 你是谁、任务背景是什么、目标受众是谁。例如："我是一名人工智能专业大一学生，需要写一份关于卷积神经网络的课程报告。"' },
      { label: '设定约束', value: '规定输出格式、长度、风格和禁止内容。例如："用 300 字以内、分 3 个要点、避免专业术语堆砌。"' },
      { label: '提供示例', value: '给出期望输出的样本，让 AI 模仿格式和风格。例如："参考以下格式：概念定义 → 工作原理 → 应用场景。"' },
      { label: '迭代优化', value: '根据首次输出逐步调整提示词，补充遗漏条件或修正偏差方向。' }
    ],
    points: ['能写出包含上下文、约束和示例的结构化提示词', '能根据 AI 输出反向优化提示词', '能区分模糊指令和精确指令的效果差异', '能为不同任务类型设计不同的提示词模板'],
    level: '基础',
    minutes: 35
  },
  'app-tool-match': {
    question: '如何根据任务类型选择最合适的 AI 工具？',
    intro: '不同 AI 工具有不同的擅长领域：ChatGPT 适合对话和文本生成，Midjourney 擅长图像创作，GitHub Copilot 专注代码辅助，DeepL 精于翻译。选错工具不仅浪费时间，还可能得到质量远低于预期的结果。本模块帮助你建立"任务→工具"的匹配思维，避免用锤子拧螺丝。',
    compareTitle: '常见任务与工具匹配',
    compare: [
      { label: '文本写作', value: '长文生成用 ChatGPT/Claude，短文案用文心一言，学术润色用 Grammarly+AI，翻译用 DeepL。' },
      { label: '编程开发', value: '代码补全用 GitHub Copilot，调试分析用 ChatGPT，项目架构用 Claude，算法题解用 LeetCode AI。' },
      { label: '图像创作', value: '写实图片用 Midjourney/DALL-E，插画用 Stable Diffusion，PPT 配图用 通义万相，Logo 用 Looka。' },
      { label: '学习辅助', value: '概念解释用 ChatGPT，知识图谱用 Kimi，论文阅读用 ChatPDF，笔记整理用 Notion AI。' }
    ],
    points: ['能列举至少 5 类常见 AI 工具及其适用场景', '能为给定任务选择最合适的工具组合', '能说明同一任务用不同工具的优劣对比', '能判断何时该用 AI、何时该用传统方法'],
    level: '基础',
    minutes: 30
  },
  'app-output-verify': {
    question: '如何系统校验 AI 输出的事实准确性和逻辑一致性？',
    intro: 'AI 生成的内容看起来流畅专业，但可能包含事实错误、逻辑漏洞或编造的引用。直接使用未经验证的 AI 输出，轻则闹笑话，重则造成学术不端或决策失误。本模块教你建立"先质疑、再验证、后使用"的校验习惯，掌握事实核查、逻辑审查和引用验证的具体方法。',
    compareTitle: 'AI 输出校验的三维框架',
    compare: [
      { label: '事实准确性', value: '核查数据、日期、人名、事件是否可被权威来源证实。AI 编造的"事实"往往细节丰富但来源不明。' },
      { label: '逻辑一致性', value: '检查论证是否自洽、因果是否成立、结论是否由前提推出。AI 可能在长文本中前后矛盾。' },
      { label: '引用可靠性', value: '验证 AI 给出的论文引用、网址链接、书籍名称是否真实存在。AI 经常编造看似合理的假引用。' }
    ],
    points: ['能识别 AI 输出中常见的事实错误和编造引用', '能用交叉验证法核查 AI 给出的关键信息', '能检查 AI 论证的逻辑链条是否完整自洽', '能建立"不盲信、必验证"的使用习惯'],
    level: '进阶',
    minutes: 35
  },
  'app-learning-flow': {
    question: '如何把 AI 工具系统地融入学习全流程？',
    intro: '很多同学用 AI 只停留在"问一道题"的层面，没有发挥 AI 在学习全流程中的价值。实际上，AI 可以在预习、听课、练习、复盘和项目制作每个环节发挥作用——前提是你知道每个环节该让 AI 做什么、不该让它做什么。本模块帮你构建"AI 辅助学习流程"的完整框架。',
    compareTitle: 'AI 辅助学习的四个环节',
    compare: [
      { label: '预习阶段', value: '用 AI 生成知识框架和概念预览，建立对即将学习内容的整体认知地图，而非直接要答案。' },
      { label: '练习阶段', value: '让 AI 出类似题目、解释错题原因、提供多种解题思路，把被动刷题变成主动思考。' },
      { label: '复盘阶段', value: '用 AI 帮你总结学习盲点、梳理知识关联、生成思维导图，形成结构化的知识体系。' },
      { label: '项目制作', value: '用 AI 辅助方案设计、代码生成、文档撰写和演示准备，但核心思路和最终审核由人完成。' }
    ],
    points: ['能在预习环节用 AI 建立知识框架而非直接抄答案', '能在练习环节用 AI 拓展思路而非替代思考', '能在复盘环节用 AI 发现知识盲点', '能在项目制作中合理分配人与 AI 的职责'],
    level: '基础',
    minutes: 30
  },
  'app-genai-principle': {
    question: '生成式 AI 是如何根据输入生成文本、图像和代码的？',
    intro: '理解生成式 AI 的工作原理，是合理使用 AI 工具的认知基础。你不需要掌握底层算法细节，但需要知道：AI 不是"搜索答案"，而是"预测下一个最可能的内容"；它不理解语义，但学会了语言模式；它的输出受训练数据和时间截断的限制。理解这些，你就能更好地设计输入、评估输出、避免误用。',
    compareTitle: '生成式 AI 的核心机制',
    compare: [
      { label: '文本生成', value: '大语言模型通过预测"下一个最可能的词"逐字生成文本，本质是概率计算而非知识检索，因此会"一本正经地胡说"。' },
      { label: '图像生成', value: '扩散模型从纯噪声逐步去噪生成图像，通过文本-图像对齐理解提示词含义，输出是"创作"而非"搜索"。' },
      { label: '代码生成', value: '代码模型在海量代码语料上训练，能理解编程模式和上下文，但不运行代码，可能生成语法正确但逻辑有误的代码。' }
    ],
    points: ['能解释"预测下一个词"的生成机制', '能说明 AI 为什么会生成看似合理但错误的内容', '能区分 AI 生成与搜索引擎检索的本质区别', '能理解训练数据和时间截断对 AI 能力的影响'],
    level: '基础',
    minutes: 30
  },
  'app-model-select': {
    question: '不同 AI 模型有什么差异？如何选择合适的模型？',
    intro: '市面上的 AI 模型各有侧重：GPT-4 擅长复杂推理和长文本，Claude 在安全性和长上下文方面突出，Gemini 多模态能力强，国产模型在中文场景有优势。选模型不是"越贵越好"，而是要看任务需求、成本预算和数据隐私要求。本模块帮你建立模型选择的方法论。',
    compareTitle: '主流 AI 模型对比维度',
    compare: [
      { label: '能力边界', value: 'GPT-4 综合能力强但价格高，GPT-3.5 速度快但推理弱；Claude 长文本好但生态少；开源模型可本地部署但效果有限。' },
      { label: '适用场景', value: '复杂推理选 GPT-4，长文档分析选 Claude，中文写作选文心/通义，代码辅助选 Copilot，图像生成选 Midjourney。' },
      { label: '局限认知', value: '所有模型都有知识截止日期，都可能产生幻觉，都不擅长精确计算和实时信息，都无法保证引用真实性。' }
    ],
    points: ['能列举至少 5 个主流 AI 模型及其核心优势', '能根据任务需求选择最合适的模型', '能说明不同模型在相同提示词下的输出差异', '能识别模型能力边界，避免超出范围的期望'],
    level: '基础',
    minutes: 30
  },
  'app-io-format': {
    question: '各 AI 工具支持什么输入输出格式？有什么限制？',
    intro: '不同 AI 工具对输入输出的格式、长度和类型有不同限制：有的只接受纯文本，有的能处理图片和文件；有的输出上限 2000 字，有的支持超长上下文；有的能生成图片和表格，有的只能输出纯文本。了解这些限制，能帮你避免"输入被截断"或"输出不完整"的问题，提高使用效率。',
    compareTitle: '输入输出格式要点',
    compare: [
      { label: '输入类型', value: '纯文本（ChatGPT 对话）、图片+文本（GPT-4V）、文件上传（Kimi/ChatPDF）、代码上下文（Copilot）。' },
      { label: '长度限制', value: 'GPT-3.5 约 4K token，GPT-4 约 8K-128K，Claude 约 100K-200K；超长输入会被截断或摘要。' },
      { label: '输出格式', value: 'Markdown 文本、代码块、表格、JSON 结构化数据；部分工具支持图片输出（DALL-E）、PPT 生成（Gamma）。' }
    ],
    points: ['能根据任务选择合适的输入方式（文本/图片/文件）', '能预估输入长度是否超出模型上下文窗口', '能指定输出格式（表格/列表/JSON）获得结构化结果', '能处理输出被截断时的续写策略'],
    level: '入门',
    minutes: 25
  },
  'app-human-ai-collab': {
    question: '人和 AI 应该如何分工协作？',
    intro: '人机协作不是"让 AI 做所有事"，也不是"完全自己来"，而是建立"人负责判断和决策、AI 负责生成和执行"的协作框架。理解这个基本分工，你就能在学习和项目中合理使用 AI：让它做它擅长的事（快速生成、信息整理、模式识别），你做你擅长的事（价值判断、创意构思、质量把关）。',
    compareTitle: '人机协作的分工框架',
    compare: [
      { label: '人负责判断', value: '确定目标和标准、评估输出质量、做出最终决策、承担结果责任。AI 不能替你判断"这个答案对不对"。' },
      { label: 'AI 负责生成', value: '快速产出初稿、整理信息、提供多种方案、执行重复性工作。AI 是"超级助手"而非"决策者"。' },
      { label: '协作模式', value: '人提出需求 → AI 生成初稿 → 人审核修改 → AI 优化迭代 → 人确认定稿。每一轮都由人把关质量。' }
    ],
    points: ['能区分"人该做的事"和"AI 该做的事"', '能建立"AI 生成、人审核"的协作流程', '能说明为什么 AI 不能替代人的判断责任', '能在项目中实践人机协作的工作模式'],
    level: '基础',
    minutes: 30
  },
  'app-task-decompose': {
    question: '如何将复杂任务拆解为 AI 可辅助执行的子任务？',
    intro: '面对一个复杂的学习任务（如"写一份 AI 课程调研报告"），直接把整个任务丢给 AI 往往效果很差。正确做法是先将大任务拆解为多个小而明确的子任务（确定主题→搜集资料→整理大纲→逐节撰写→统稿润色），然后针对每个子任务设计专门的提示词，逐步完成。本模块教你掌握任务拆解的方法论。',
    compareTitle: '任务拆解的方法与示例',
    compare: [
      { label: '拆解原则', value: '每个子任务目标单一、输入输出明确、可独立验证。例如"搜集资料"拆为"列出 5 篇相关论文"和"提取每篇核心观点"。' },
      { label: '拆解示例', value: '写报告→选题定位→文献检索→大纲设计→分节撰写→图表制作→统稿润色→格式检查，每步给 AI 明确指令。' },
      { label: '常见误区', value: '拆得太粗（AI 输出不可控）、拆得太细（效率低）、子任务之间逻辑断裂（结果拼不起来）。' }
    ],
    points: ['能将复杂任务拆解为 3-7 个明确的子任务', '能为每个子任务设计独立的提示词', '能确保子任务之间的逻辑衔接和结果一致性', '能根据 AI 输出质量动态调整拆解粒度'],
    level: '进阶',
    minutes: 35
  },
  'app-iterate-optimize': {
    question: '如何通过多轮迭代优化 AI 输出质量？',
    intro: '第一次提问很少能得到完美结果。高质量的 AI 输出通常来自 2-5 轮的迭代：追问细节、修正方向、补充约束、调整格式。很多同学只问一次就放弃或直接使用，这是对 AI 能力的浪费。本模块教你掌握多轮迭代的策略，把"差不多"的输出变成"真正好用"的结果。',
    compareTitle: '多轮迭代的策略',
    compare: [
      { label: '追问深化', value: '对 AI 输出中的模糊点追问："你提到的「深度学习」具体指哪些算法？请举例说明。"' },
      { label: '修正方向', value: '指出偏差并重新引导："这个解释太学术了，请用大一学生能懂的语言重新说明。"' },
      { label: '补充约束', value: '增加遗漏的条件："再补充一点：需要包含至少 2 个实际应用案例，每个案例不超过 50 字。"' },
      { label: '格式调整', value: '改变输出形式："把上面的内容整理成表格，按「概念-原理-应用」三列排列。"' }
    ],
    points: ['能通过追问让 AI 输出从笼统变为具体', '能通过修正指令纠正 AI 输出方向偏差', '能通过补充约束提升 AI 输出的针对性', '能在 3-5 轮迭代内获得满意结果'],
    level: '进阶',
    minutes: 30
  },
  'app-quality-eval': {
    question: '如何建立 AI 输出质量的三维评判标准？',
    intro: '评估 AI 输出不能只看"写得通不通顺"，而要从准确性、完整性和相关性三个维度系统评判。一个表面流畅但事实有误的回答，比一个语法粗糙但内容正确的回答更危险。本模块帮你建立三维评判框架，让你能快速判断 AI 输出是否可用、哪里需要修改。',
    compareTitle: 'AI 输出质量三维评判',
    compare: [
      { label: '准确性', value: '事实是否正确？数据是否可查证？引用是否真实？技术术语使用是否准确？这是最基本也是最重要的维度。' },
      { label: '完整性', value: '是否覆盖了问题的所有方面？有无遗漏关键信息？论证链条是否完整？结论是否由前提充分推出？' },
      { label: '相关性', value: '输出是否紧扣提问意图？有无跑题或添加无关内容？格式和风格是否符合要求？信息密度是否足够？' }
    ],
    points: ['能用三维框架系统评估 AI 输出质量', '能快速识别 AI 输出中的事实错误和逻辑漏洞', '能判断输出是否完整覆盖了问题要求', '能根据评估结果制定具体的修改策略'],
    level: '进阶',
    minutes: 35
  },
  'app-multi-tool': {
    question: '如何串联多个 AI 工具完成复杂工作流？',
    intro: '单一 AI 工具的能力有限，但把多个工具串联起来，就能完成远超单个工具的复杂任务。例如：用 ChatGPT 生成大纲→用 Kimi 阅读长文档提取要点→用 Midjourney 生成配图→用 Gamma 制作 PPT。本模块教你掌握多工具组合的思路和方法，构建高效的 AI 工作流。',
    compareTitle: '多工具组合的典型工作流',
    compare: [
      { label: '内容创作流', value: 'ChatGPT 生成文案初稿 → DeepL 翻译多语言版本 → Midjourney 生成配图 → Canva AI 排版设计。' },
      { label: '学术研究流', value: 'Kimi/ChatPDF 阅读论文 → ChatGPT 提取要点和对比 → Notion AI 整理笔记 → Gamma 生成汇报 PPT。' },
      { label: '编程开发流', value: 'ChatGPT 分析需求 → Copilot 生成代码框架 → ChatGPT 编写测试用例 → Copilot 辅助调试优化。' }
    ],
    points: ['能设计至少 2 种多工具组合工作流', '能说明不同工具在组合中各自的角色', '能处理工具间数据传递的格式兼容问题', '能评估组合工作流相比单工具的效率提升'],
    level: '进阶',
    minutes: 35
  },
  'app-academic-integrity': {
    question: '课程作业中使用 AI 的合理范围和标注规范是什么？',
    intro: 'AI 辅助学习与学术不端之间的界限需要清晰界定。合理使用 AI 工具提升学习效率是值得鼓励的，但把 AI 生成的内容当作自己的原创提交则是学术不端。本模块帮你明确课程中 AI 使用的合理范围、必须标注的场景和标注方式，让你既能善用 AI 又不触碰诚信红线。',
    compareTitle: 'AI 辅助与学术诚信的边界',
    compare: [
      { label: '合理使用', value: '用 AI 解释概念、提供思路、检查语法、生成练习题、辅助理解文献——AI 是学习工具，输出用于理解而非提交。' },
      { label: '需要标注', value: '作业中引用了 AI 生成的段落、数据或代码时，必须标注"本部分由 AI 辅助生成"并说明人工修改内容。' },
      { label: '禁止行为', value: '直接提交 AI 生成的完整作业、用 AI 代写论文核心章节、伪造 AI 给出的引用来源、隐瞒 AI 使用事实。' }
    ],
    points: ['能区分 AI 辅助学习与学术不端的边界', '能按规范标注作业中 AI 辅助的部分', '能说明"用 AI 学习"和"用 AI 替代"的本质区别', '能自觉遵守课程 AI 使用规范'],
    level: '基础',
    minutes: 25
  },
  'app-credibility': {
    question: '如何识别 AI 生成内容中的事实错误、逻辑漏洞和幻觉？',
    intro: 'AI 幻觉（Hallucination）是生成式 AI 最危险的缺陷：它会用自信的语气说出完全错误的内容，编造不存在的论文、虚构的历史事件、看似合理但错误的技术解释。如果不具备识别能力，你很可能被"听起来很对"的错误信息误导。本模块教你识别 AI 幻觉的常见模式和验证方法。',
    compareTitle: 'AI 幻觉的识别与验证',
    compare: [
      { label: '事实幻觉', value: 'AI 编造具体数据、日期、人名、事件。特征：细节丰富但无法查证。对策：用搜索引擎或权威来源交叉验证。' },
      { label: '引用幻觉', value: 'AI 编造论文标题、作者、DOI。特征：格式规范但实际不存在。对策：在 Google Scholar 或知网搜索确认。' },
      { label: '逻辑幻觉', value: 'AI 在长文本中前后矛盾、因果倒置或循环论证。特征：局部合理但整体不自洽。对策：通读全文检查逻辑链。' }
    ],
    points: ['能识别 AI 输出中"细节丰富但无法查证"的危险信号', '能用交叉验证法核查 AI 给出的关键事实', '能检查 AI 长文本输出的逻辑一致性', '能建立"先怀疑、再验证"的信息消费习惯'],
    level: '进阶',
    minutes: 30
  },
  'app-safety-awareness': {
    question: '使用 AI 工具时如何保护数据隐私和回避敏感信息？',
    intro: '使用 AI 工具时，你输入的内容可能被用于模型训练或存储在服务器上。如果不注意隐私保护，可能泄露个人信息、学校数据或商业机密。本模块帮你了解 AI 工具的数据处理方式，掌握隐私保护的基本原则，养成安全使用 AI 的习惯。',
    compareTitle: 'AI 工具安全使用原则',
    compare: [
      { label: '数据隐私', value: '不要输入身份证号、密码、银行卡号等敏感信息；学校内部文件不要上传到公共 AI 平台；了解工具的隐私政策和数据保留期限。' },
      { label: '敏感信息回避', value: '避免让 AI 处理涉及他人隐私的数据；不输入可能涉及商业机密的内容；政治敏感话题需格外谨慎。' },
      { label: '安全习惯', value: '使用前检查工具是否支持数据不训练选项；定期清理对话历史；重要数据使用本地部署或企业版工具。' }
    ],
    points: ['能识别不应输入 AI 工具的敏感信息类型', '能说明公共 AI 平台的数据处理风险', '能采取基本措施保护个人和学校数据隐私', '能选择更安全的 AI 工具使用方式'],
    level: '基础',
    minutes: 25
  },
  'app-metacognition': {
    question: '如何评估 AI 对自己学习效率、深度和自主性的影响？',
    intro: '使用 AI 工具能提升学习效率，但也可能让你产生依赖，削弱独立思考能力。关键不在于"用不用 AI"，而在于你是否清楚 AI 对你学习的影响——哪些方面帮助了你，哪些方面可能让你变懒了。本模块引导你建立 AI 使用的元认知反思，确保 AI 是你学习的"加速器"而非"拐杖"。',
    compareTitle: 'AI 学习影响的反思维度',
    compare: [
      { label: '效率评估', value: 'AI 确实节省了时间，但节省的时间你用来做什么了？是深入思考还是做更多表面任务？效率提升不等于学习提升。' },
      { label: '深度评估', value: '用 AI 后你是否还能脱离 AI 独立完成同类任务？如果离开 AI 就不会做，说明理解深度不够，AI 成了替代而非辅助。' },
      { label: '自主性评估', value: '你是先自己思考再问 AI，还是直接问 AI？是否越来越难以忍受"自己想"的过程？自主性下降是过度依赖的信号。' }
    ],
    points: ['能定期反思 AI 使用对自己学习效率的真实影响', '能判断自己是否对 AI 产生了思维依赖', '能在"用 AI"和"独立思考"之间找到平衡点', '能制定个人 AI 使用策略避免能力退化'],
    level: '进阶',
    minutes: 30
  }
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
    course: 'AI工具知识点',
    back: '返回知识点',
    related: '相关工具知识点',
    resourceTitle: '工具学习材料',
    intro: '这个页面用于训练学生合理使用 AI 工具辅助课程学习和项目制作，涵盖提示词设计、工具匹配、输出校验、学习流程整合，以及生成式 AI 原理、模型选择、人机协作、多轮优化、质量评估、学术诚信和安全使用等核心知识点。',
    compareTitle: 'AI 工具知识体系',
    compare: [
      { label: '核心思维', value: '掌握提示词设计、工具匹配、输出校验和学习流程整合的基本方法。' },
      { label: '认知理解', value: '理解生成式 AI 原理、模型差异、输入输出格式和人机协作框架。' },
      { label: '方法策略', value: '学会问题拆解、多轮迭代、质量评估和多工具组合的进阶策略。' },
      { label: '规范素养', value: '遵守学术诚信、可信度判断、安全使用和元认知反思的规范要求。' }
    ],
    points: ['能设计有效提示词并匹配合适工具', '能理解 AI 工作原理并合理选择模型', '能校验 AI 输出质量并迭代优化', '能遵守 AI 使用规范和学术诚信要求']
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
  'app-prompt-design': 'application',
  'app-tool-match': 'application',
  'app-output-verify': 'application',
  'app-learning-flow': 'application',
  'app-genai-principle': 'application',
  'app-model-select': 'application',
  'app-io-format': 'application',
  'app-human-ai-collab': 'application',
  'app-task-decompose': 'application',
  'app-iterate-optimize': 'application',
  'app-quality-eval': 'application',
  'app-multi-tool': 'application',
  'app-academic-integrity': 'application',
  'app-credibility': 'application',
  'app-safety-awareness': 'application',
  'app-metacognition': 'application',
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
      const appDetail = APP_KNOWLEDGE_DETAIL[this.nodeKey]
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
      if (appDetail) {
        return {
          key: this.nodeKey,
          module: this.moduleKey,
          icon: MODULES[this.moduleKey].icon,
          title,
          subtitle: desc,
          type: typeMap[this.moduleKey] || '学习资源',
          level: appDetail.level || levelMap[this.moduleKey] || '基础',
          minutes: appDetail.minutes || minuteMap[this.moduleKey] || 30,
          question: appDetail.question,
          intro: appDetail.intro,
          compareTitle: appDetail.compareTitle,
          compare: appDetail.compare,
          points: appDetail.points,
          resourceSectionTitle: this.abilityMeta.resourceTitle || '学习资源',
          resources: [
            { title: `${title} PPT`, desc: '知识点演示与课堂任务说明', icon: 'el-icon-data-board', kind: 'ppt', url: '#/resources' },
            { title: `${title} DOCX`, desc: '知识点讲义与阅读材料', icon: 'el-icon-document', kind: 'docx', url: '#/resources' },
            { title: `${title} 视频`, desc: '场景案例、操作演示或讨论引导', icon: 'el-icon-video-play', kind: 'video', url: 'https://www.elementsofai.com/' }
          ]
        }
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


