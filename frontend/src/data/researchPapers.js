const base = '/research-papers'

const researchPapers = [
  {
    id: 'liu-zhou-2023',
    title: 'AICSIP2026 人工智能方向论文录用成果',
    author: '刘斯漩、周钰',
    className: '2023级 计科',
    field: '课程科研论文',
    categoryKey: 'course-practice',
    status: '已发布论文',
    statusType: 'published',
    publishTime: '2026/6/1 19:54:37',
    abstract: '围绕人工智能课程学习中的问题建模、算法分析与应用表达形成科研论文成果，并获得 AICSIP2026 录用通知。',
    keywords: ['课程科研', '论文录用', '人工智能应用'],
    cover: `${base}/liu-zhou-2023/cover.png`,
    files: [
      { label: '录用通知', type: 'pdf', url: `${base}/liu-zhou-2023/acceptance.pdf` }
    ],
    sections: [
      { title: '成果亮点', text: '该成果体现了学生从课程学习到科研表达的迁移能力，能够把课堂知识转化为可投稿、可评审的研究成果。' },
      { title: '展示价值', text: '适合作为高阶创新能力中“问题发现、方案论证、成果表达”的代表案例。' }
    ]
  },
  {
    id: 'lu-2022',
    title: 'OECE2025 人工智能方向论文成果',
    author: '卢妍霏',
    className: '2022级 计科',
    field: 'AI 教育应用',
    categoryKey: 'ai-education',
    status: '已发布论文',
    statusType: 'published',
    publishTime: '2026/6/1 19:42:08',
    abstract: '围绕人工智能技术在课程学习、知识理解与综合应用中的实践价值展开研究，并形成公开论文成果。',
    keywords: ['OECE2025', '人工智能导论', '学习应用'],
    cover: `${base}/lu-2022/cover.png`,
    files: [
      { label: '论文正文', type: 'pdf', url: `${base}/lu-2022/paper.pdf` },
      { label: '期刊封面', type: 'image', url: `${base}/lu-2022/cover.jpg` }
    ],
    sections: [
      { title: '研究内容', text: '论文关注人工智能课程知识在真实学习场景中的应用，强调理论理解、案例分析和综合表达。' },
      { title: '创新体现', text: '以课程知识为基础，进一步讨论技术工具对学习过程、学习效率和能力培养的支撑作用。' }
    ]
  },
  {
    id: 'tang-2022',
    title: '基于机器学习算法的肺炎类病毒预测系统',
    author: '唐婷娜',
    className: '2022级 计科',
    field: '大模型应用',
    categoryKey: 'large-model',
    status: '已发布论文',
    statusType: 'published',
    publishTime: '2026/6/1 19:36:44',
    abstract: '结合机器学习算法与医学数据分析思路，完成肺炎类病毒预测系统相关论文与软件著作权成果。',
    keywords: ['机器学习', '医学预测', '软件著作权'],
    cover: `${base}/tang-2022/cover.png`,
    files: [
      { label: '论文正文', type: 'pdf', url: `${base}/tang-2022/paper.pdf` },
      { label: '期刊封面', type: 'image', url: `${base}/tang-2022/cover.jpg` },
      { label: '软著证明', type: 'image', url: `${base}/tang-2022/software.png` }
    ],
    sections: [
      { title: '研究内容', text: '该成果将机器学习算法用于医学辅助判断场景，体现数据处理、模型训练和预测评估的完整流程。' },
      { title: '应用意义', text: '从课程知识出发连接真实行业需求，具有较强的工程落地意识和创新应用价值。' }
    ]
  },
  {
    id: 'li-shao-2021',
    title: 'Exploring Indexing and Slicing in NumPy Arrays',
    author: '李洋洋、邵悦',
    className: '2021级 计科',
    field: '学习分析',
    categoryKey: 'learning-analytics',
    status: '已发布论文',
    statusType: 'published',
    publishTime: '2026/6/1 19:40:28',
    abstract: '围绕 NumPy 数组索引与切片机制展开论文研究，并提供检索报告作为成果佐证。',
    keywords: ['NumPy', '数据处理', '检索报告'],
    cover: `${base}/li-shao-2021/cover.png`,
    files: [
      { label: '论文正文', type: 'pdf', url: `${base}/li-shao-2021/paper.pdf` },
      { label: '检索报告', type: 'pdf', url: `${base}/li-shao-2021/index-report.pdf` }
    ],
    sections: [
      { title: '研究内容', text: '论文聚焦 Python 科学计算中基础但关键的数据操作能力，体现从编程实践到论文表达的过程。' },
      { title: '课程关联', text: '与人工智能导论中的数据表示、数据处理和模型输入环节密切相关。' }
    ]
  },
  {
    id: 'lijin-2018',
    title: '基于 TSP 问题的遗传算法和蚁群算法研究',
    author: '李金',
    className: '2018级 计科',
    field: '课程实践',
    categoryKey: 'course-practice',
    status: '已发布论文',
    statusType: 'published',
    publishTime: '2026/6/1 19:59:41',
    abstract: '以旅行商问题为典型优化任务，对遗传算法与蚁群算法进行对比研究，论文引用量达到 16 次。',
    keywords: ['TSP', '遗传算法', '蚁群算法'],
    cover: `${base}/lijin-2018/cover.png`,
    files: [
      { label: '论文正文', type: 'pdf', url: `${base}/lijin-2018/paper.pdf` },
      { label: '引用量证明', type: 'docx', url: `${base}/lijin-2018/citations.docx` }
    ],
    sections: [
      { title: '研究内容', text: '该论文围绕智能优化算法展开，比较不同算法在组合优化问题中的建模思路和求解表现。' },
      { title: '成果价值', text: '论文具有较好的持续影响力，可作为算法建模能力和科研表达能力的展示案例。' }
    ]
  },
  {
    id: 'zheng-2019',
    title: 'Intelligent Sprinkler Irrigation System Based on K-Means Algorithm',
    author: '郑凌潇',
    className: '2019级 计科',
    field: 'AI 伦理',
    categoryKey: 'ai-ethics',
    status: '已发布论文',
    statusType: 'published',
    publishTime: '2026/6/1 19:47:36',
    abstract: '基于 K-Means 算法设计智能喷灌系统，并形成 EI 检索、发明专利和软件著作权等多项成果。',
    keywords: ['K-Means', '智能农业', 'EI 检索'],
    cover: `${base}/zheng-2019/cover.png`,
    files: [
      { label: '论文正文', type: 'pdf', url: `${base}/zheng-2019/paper.pdf` },
      { label: 'EI 检索记录', type: 'pdf', url: `${base}/zheng-2019/ei-indexation.pdf` },
      { label: '发明专利证书', type: 'pdf', url: `${base}/zheng-2019/patent.pdf` },
      { label: '软著证明', type: 'pdf', url: `${base}/zheng-2019/software.pdf` }
    ],
    sections: [
      { title: '研究内容', text: '论文将聚类算法应用于农业喷灌系统，体现人工智能技术在行业场景中的工程化应用。' },
      { title: '综合成果', text: '同时具备论文、检索、专利和软著证明，适合作为高阶创新能力的综合展示案例。' }
    ]
  }
]

export default researchPapers
